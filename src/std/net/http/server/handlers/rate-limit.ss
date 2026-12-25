;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; rate limit handlers: at most so many requests from one client in any
;;; window of time, the others refused with 429 before the handler they guard.
(import :std/error
        :std/interface
        :std/net/address
        :std/os/shared-memory
        :std/string/stringer
        ../interface
        ../status)
(export new-rate-limit-handler
        open-rate-limit-memory
        rate-limit-memory?
        rate-memory-count!
        rate-hash
        request-client-ip)

;; Each client has the times of its requests in the last window, oldest
;; first, in a ring that grows as it is used, to `events` at most: a request is
;; let through while fewer than `events` are in the window. The memory is the
;; client's own traffic, not the limit.
(defstruct rate-ring
  ((times :- :f64vector)
   (start :- :fixnum)
   (count :- :fixnum))
  final: #t)

(defstruct rate-limit-handler
  ((next    :- RequestHandler)
   (events  :- :fixnum)
   (window  :- :flonum)
   (key     :- :procedure)
   (clients :- StringTable)
   (mutex   :- :t)
   (swept   :- :flonum))
  final: #t)

;; the address the request came from, without its port
(def (request-client-ip (req : Request))
  => :string
  (let (client (Request-client req))
    (if (InetAddress? client)
      (to-string (InetAddress-net client))
      "")))

;; next: the handler guarded. events in window seconds from one client; the
;; client is (key request), a string: the request's address by default, a
;; front's header when the front is trusted.
;; shared: a shared memory from open-rate-limit-memory, for copies of a server
;; on one port that count together (below); without it the count is this
;; process's own, and exact.
(def (new-rate-limit-handler (next : RequestHandler)
                             events: (events 300)
                             window: (window 10)
                             key: (key request-client-ip)
                             shared: (shared #f))
  => RequestHandler
  (unless (and (fixnum? events) (fx> events 0) (fx< events rate-count-limit))
    (raise-bad-argument new-rate-limit-handler "a positive number of events" events))
  (unless (and (real? window) (> window 0))
    (raise-bad-argument new-rate-limit-handler "a positive window in seconds" window))
  (cond
   ((not shared)
    (RequestHandler
     (rate-limit-handler next events (exact->inexact window) key
                         (make-hash-table-string) (make-mutex 'rate-limit)
                         (##current-time-point))))
   ((rate-limit-memory? shared)
    (RequestHandler
     (rate-shared-handler next events (exact->inexact window) key shared
                          (rate-memory-slots shared))))
   (else
    (raise-bad-argument new-rate-limit-handler "a rate limit's shared memory" shared))))

;; drop the times no longer in the window
(def (rate-ring-expire! (ring : rate-ring) (since : :flonum))
  => :void
  (let* ((times ring.times)
         (size (f64vector-length times)))
    (let loop ()
      (when (and (fx> ring.count 0)
                 (fl<= (f64vector-ref times ring.start) since))
        (set! ring.start (fxmodulo (fx1+ ring.start) size))
        (set! ring.count (fx1- ring.count))
        (loop)))))

;; add `now` at the end, growing the ring (doubling, to `limit`) when full
(def (rate-ring-add! (ring : rate-ring) (now : :flonum) (limit : :fixnum))
  => :void
  (let* ((times ring.times)
         (size (f64vector-length times)))
    (when (fx= ring.count size)
      (let (more (make-f64vector (fxmin limit (fx* 2 size)) 0.))
        (let loop ((k 0))
          (when (fx< k ring.count)
            (f64vector-set! more k (f64vector-ref times (fxmodulo (fx+ ring.start k) size)))
            (loop (fx1+ k))))
        (set! ring.times more)
        (set! ring.start 0)))
    (let (times ring.times)
      (f64vector-set! times
                      (fxmodulo (fx+ ring.start ring.count) (f64vector-length times))
                      now)
      (set! ring.count (fx1+ ring.count)))))

;; Seconds until `client` may ask again; 0. when this request is let through
;; (and counted). Called with the mutex held.
(def (rate-limit-wait! (self : rate-limit-handler) (client : :string) (now : :flonum))
  => :flonum
  (when (fl> (fl- now self.swept) self.window)
    (rate-limit-sweep! self now))
  (let (ring (or (self.clients.ref client #f)
                 (let (ring (rate-ring (make-f64vector (fxmin self.events 8) 0.) 0 0))
                   (self.clients.set! client ring)
                   ring)))
    (using (ring ring : rate-ring)
      (rate-ring-expire! ring (fl- now self.window))
      (if (fx< ring.count self.events)
        (begin
          (rate-ring-add! ring now self.events)
          0.)
        (fl- (fl+ (f64vector-ref ring.times ring.start) self.window) now)))))

;; forget the clients with no request in the last window
(def (rate-limit-sweep! (self : rate-limit-handler) (now : :flonum))
  => :void
  (let (idle [])
    (self.clients.for-each
     (lambda (client ring)
       (using (ring ring : rate-ring)
         (rate-ring-expire! ring (fl- now self.window))
         (when (fxzero? ring.count)
           (set! idle (cons client idle))))))
    (for-each (lambda (client) (self.clients.delete! client)) idle)
    (set! self.swept now)))

(implement RequestHandler rate-limit-handler
  (handle-request!
   (lambda (self req res)
     (let* ((client (self.key req))
            (now (##current-time-point))
            (wait (begin
                    (mutex-lock! self.mutex)
                    ;; released whatever happens inside, or every later
                    ;; request would wait on an abandoned mutex
                    (unwind-protect
                      (rate-limit-wait! self client now)
                      (mutex-unlock! self.mutex)))))
       (if (> wait 0.)
         (ResponseHandler-write!
          res Too-Many-Requests
          [["Retry-After" (number->string (max 1 (inexact->exact (ceiling wait)))) ...]
           ["Content-Type" . "text/plain"]]
          (string->utf8 "too many requests\n"))
         (RequestHandler-handle-request! self.next req res))))))

;;; Shared counts. Copies of a server on one port (each its own process) count
;;; each client together in a shared memory, without locks. Each client has two
;;; counters, the current window's and the previous one's; the estimate is the
;;; previous count weighted by the part of it still in the sliding window, plus
;;; the current count. A counter is one cell: the window's number (28 bits)
;;; above its count (32 bits), changed by compare-and-swap. The counters are in
;;; two tables, each indexed by its own hash of the client, and the smaller of
;;; the two counts is the client's: two clients share both cells only if both
;;; hashes collide, and a collision can only count a client too high, never too
;;; low (a count-min sketch).
;;; Layout: cell 0 the magic, cell 1 the slots per table, then the two tables,
;;; slots of two cells (the windows alternate between them).

(def rate-memory-magic #x5261746531)     ; "Rate1"
(def rate-count-limit #x100000000)       ; 2^32
(def rate-window-mask #xfffffff)         ; 28 bits

;; Create (or open) the shared memory at path, for slots clients per table:
;; 16384 slots is 512 KB. Made once, by the process that starts the copies;
;; they open it with open-shared-memory and pass it as shared:. A memory
;; already made keeps its counts. A file that is not a rate limit's memory, or
;; one made with other slots, is refused and left as it is (the copies using it
;; would count in other cells): remove its file first. The file is set up once,
;; while open-shared-memory holds its lock, however many processes open it at once.
(def (open-rate-limit-memory (path : :string) slots: (slots : :fixnum := 16384))
  => shared-memory
  (unless (fx> slots 0)
    (raise-bad-argument open-rate-limit-memory "a positive number of slots" slots))
  (open-shared-memory
   path cells: (fx+ 2 (fx* 4 slots)) grow: #f
   setup: (lambda (m new?)
            (cond
             (new?
              (shared-memory-set! m 1 slots)
              (shared-memory-set! m 0 rate-memory-magic))
             ((not (rate-memory-slots m))
              (raise-bad-argument open-rate-limit-memory "a rate limit's memory at the path" path))
             ((not (fx= (shared-memory-ref m 1) slots))
              (raise-bad-argument open-rate-limit-memory "the slots the memory was made with"
                                  slots (shared-memory-ref m 1)))))))

;; a shared memory that open-rate-limit-memory made: what the shared rate
;; limit and the ban handler's strikes: take
(def (rate-limit-memory? m)
  => :boolean
  (and (shared-memory? m) (rate-memory-slots m) #t))

;; its slots per table, or #f when it isn't a rate limit's
(def (rate-memory-slots (m : shared-memory))
  => :t
  (and (fx>= (shared-memory-length m) 2)
       (fx= (shared-memory-ref m 0) rate-memory-magic)
       (let (slots (shared-memory-ref m 1))
         (and (fx> slots 0)
              (fx= (shared-memory-length m) (fx+ 2 (fx* 4 slots)))
              slots))))

(defstruct rate-shared-handler
  ((next   :- RequestHandler)
   (events :- :fixnum)
   (window :- :flonum)
   (key    :- :procedure)
   (memory :- shared-memory)
   (slots  :- :fixnum))
  final: #t)

;; FNV-1a over the string's characters, 32 bits, from basis
(def (rate-hash (s : :string) (basis : :fixnum))
  => :fixnum
  (let ((n (string-length s)))
    (let loop ((k 0 :- :fixnum) (h basis :- :fixnum))
      (if (fx< k n)
        (loop (fx+ k 1)
              (fxand (fx* (fxxor h (char->integer (string-ref s k))) 16777619)
                     #xffffffff))
        h))))

;; the first cell of the client's slot in table t (0 or 1)
(def (rate-slot (slots : :fixnum) (t : :fixnum) (client : :string))
  => :fixnum
  (let (h (rate-hash client (if (fxzero? t) 2166136261 3735928559)))
    (fx+ 2 (fx* 2 (fx+ (fx* t slots) (fxmodulo h slots))))))

;; the count of window w in the slot at cell i
(def (rate-count (m : shared-memory) (i : :fixnum) (w : :fixnum))
  => :fixnum
  (let (v (shared-memory-ref m (fx+ i (fxand w 1))))
    (if (fx= (fxarithmetic-shift-right v 32) w)
      (fxand v #xffffffff)
      0)))

;; whether window a is later than window b, the windows counted modulo 2^28
(def (rate-window-later? (a : :fixnum) (b : :fixnum))
  => :boolean
  (let (d (fxand (fx- a b) rate-window-mask))
    (and (fx> d 0) (fx< d (fxarithmetic-shift-right rate-window-mask 1)))))

;; Count one more in window w of the slot at cell i. A count that comes late,
;; for a window older than the cell's, is dropped: it never replaces a later
;; window's count (an answer timed before newer ones finished after them).
(def (rate-count! (m : shared-memory) (i : :fixnum) (w : :fixnum))
  => :void
  (let ((cell (fx+ i (fxand w 1))))
    (let loop ()
      (let* ((v (shared-memory-ref m cell))
             (vw (fxarithmetic-shift-right v 32)))
        (unless (and (not (fxzero? v)) (rate-window-later? vw w))
          (let (new (if (fx= vw w)
                      (if (fx< (fxand v #xffffffff) #xffffffff) (fx+ v 1) v)
                      (fxior (fxarithmetic-shift-left w 32) 1)))
            (unless (shared-memory-cas! m cell v new)
              (loop))))))))

;; Seconds until `client` may ask again; 0. when this request is let through
;; (and counted).
(def (rate-shared-wait! (self : rate-shared-handler) (client : :string) (now : :flonum))
  => :flonum
  (let* ((m self.memory)
         (window self.window)
         (t (fl/ now window))
         (start (flfloor t))
         (f (fl- t start))
         (w (fxand (:- (##flonum->fixnum start) :fixnum) rate-window-mask))
         (pw (fxand (fx- w 1) rate-window-mask))
         (i0 (rate-slot self.slots 0 client))
         (i1 (rate-slot self.slots 1 client))
         (cur (fxmin (rate-count m i0 w) (rate-count m i1 w)))
         (prev (fxmin (rate-count m i0 pw) (rate-count m i1 pw)))
         (events (fixnum->flonum self.events))
         (estimate (fl+ (fl* (fixnum->flonum prev) (fl- 1. f)) (fixnum->flonum cur))))
    (cond
     ((fl< estimate events)
      (rate-count! m i0 w)
      (rate-count! m i1 w)
      0.)
     ((fx>= cur self.events)
      ;; the next window, where this one's count fades: cur·(1 - g) < events
      (fl* window (fl+ (fl- 1. f) (flmax 0. (fl- 1. (fl/ events (fixnum->flonum cur)))))))
     (else
      ;; later in this window: prev·(1 - g) + cur < events
      (flmax .001 (fl* window (fl- (fl- 1. (fl/ (fl- events (fixnum->flonum cur)) (fixnum->flonum prev))) f)))))))

;; Count one event of client's in a rate limit's shared memory, for counts
;; other than requests (a ban's strikes); the estimate in the sliding window
;; of `window` seconds, this one included.
(def (rate-memory-count! (m : shared-memory) (client : :string) (window : :flonum) (now : :flonum))
  => :flonum
  (let (slots (rate-memory-slots m))
    (unless slots
      (raise-bad-argument rate-memory-count! "a rate limit's shared memory" (shared-memory-path m)))
    (let* ((slots (:- slots :fixnum))
           (t (fl/ now window))
           (start (flfloor t))
           (f (fl- t start))
           (w (fxand (:- (##flonum->fixnum start) :fixnum) rate-window-mask))
           (pw (fxand (fx- w 1) rate-window-mask))
           (i0 (rate-slot slots 0 client))
           (i1 (rate-slot slots 1 client)))
      (rate-count! m i0 w)
      (rate-count! m i1 w)
      (fl+ (fl* (fixnum->flonum (fxmin (rate-count m i0 pw) (rate-count m i1 pw))) (fl- 1. f))
           (fixnum->flonum (fxmin (rate-count m i0 w) (rate-count m i1 w)))))))

(implement RequestHandler rate-shared-handler
  (handle-request!
   (lambda (self req res)
     (let (wait (rate-shared-wait! self (self.key req) (##current-time-point)))
       (if (fl> wait 0.)
         (ResponseHandler-write!
          res Too-Many-Requests
          [["Retry-After" (number->string (max 1 (inexact->exact (ceiling wait)))) ...]
           ["Content-Type" . "text/plain"]]
          (string->utf8 "too many requests\n"))
         (RequestHandler-handle-request! self.next req res))))))
