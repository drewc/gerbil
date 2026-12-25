;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; ban handlers: clients refused, for a time, before the handler they guard;
;;; banned by hand or for being refused too often (by a rate limit, a firewall).
;;; The bans are in a shared memory, so copies of a server on one port ban
;;; together: a client banned by one is banned by all at once.
(import :std/error
        :std/interface
        :std/os/shared-memory
        ../interface
        ../status
        ./rate-limit)
(export new-ban-handler
        open-ban-memory
        ban-memory?
        ban-client!
        unban-client!
        client-banned
        ban-count)

;;; The table: cell 0 the magic, cell 1 its slots, cell 2 its epoch (the second
;;; it was made, so times fit in 28 bits: 8 years), then a cell a slot: a
;;; client's fingerprint (32 bits, never 0) above the second its ban ends,
;;; counted from the epoch (28 bits); 0 is a free slot, and so is a ban that has
;;; ended. A client's slot is one of `probe` from its own hash on: open
;;; addressing, each change one compare-and-swap. The table never grows: a
;;; full one bans no more until bans end (ban-client! answers #f).

(def ban-memory-magic #x42616e31)        ; "Ban1"
(def ban-time-mask #xfffffff)            ; 28 bits
(def ban-probe 8)

;; Create (or open) the ban table at path, for slots clients (8 bytes each).
;; A table already made keeps its bans. A file that is not a ban table, or one
;; made with other slots, is refused and left as it is (the servers using it
;; would look in other cells): remove its file first. The file is set up once,
;; while open-shared-memory holds its lock, however many processes open it at once.
(def (open-ban-memory (path : :string) slots: (slots : :fixnum := 4096))
  => shared-memory
  (unless (fx> slots 0)
    (raise-bad-argument open-ban-memory "a positive number of slots" slots))
  (open-shared-memory
   path cells: (fx+ 3 slots) grow: #f
   setup: (lambda (m new?)
            (cond
             (new?
              (shared-memory-set! m 1 slots)
              (shared-memory-set! m 2 (:- (##flonum->fixnum (flfloor (##current-time-point))) :fixnum))
              (shared-memory-set! m 0 ban-memory-magic))
             ((not (ban-memory? m))
              (raise-bad-argument open-ban-memory "a ban table at the path" path))
             ((not (fx= (shared-memory-ref m 1) slots))
              (raise-bad-argument open-ban-memory "the slots the table was made with"
                                  slots (shared-memory-ref m 1)))))))

;; a ban table, as open-ban-memory makes it
(def (ban-memory? (m : shared-memory))
  => :boolean
  (and (fx>= (shared-memory-length m) 4)
       (fx= (shared-memory-ref m 0) ban-memory-magic)
       (let (slots (shared-memory-ref m 1))
         (and (fx> slots 0) (fx= (shared-memory-length m) (fx+ 3 slots))))))

(def (check-ban-memory! (who : :symbol) (m : shared-memory))
  => :void
  (unless (ban-memory? m)
    (raise-bad-argument who "a ban table" (shared-memory-path m))))

;; seconds from the table's epoch, rounded up
(def (ban-clock (m : shared-memory) (now : :flonum))
  => :fixnum
  (fx- (:- (##flonum->fixnum (flceiling now)) :fixnum) (shared-memory-ref m 2)))

(def (ban-fingerprint (client : :string))
  => :fixnum
  (let (h (rate-hash client 2166136261))
    (if (fxzero? h) 1 h)))

(def (ban-first-slot (m : shared-memory) (client : :string))
  => :fixnum
  (fxmodulo (rate-hash client 3735928559) (shared-memory-ref m 1)))

;; the cell of the k-th slot from the first
(def (ban-cell (m : shared-memory) (first : :fixnum) (k : :fixnum))
  => :fixnum
  (fx+ 3 (fxmodulo (fx+ first k) (shared-memory-ref m 1))))

(def (ban-until (v : :fixnum)) => :fixnum (fxand v ban-time-mask))
(def (ban-owner (v : :fixnum)) => :fixnum (fxarithmetic-shift-right v 28))

;; Ban client for seconds from now (a longer ban already there stays). #t when
;; banned, #f when the table had no room.
(def (ban-client! (m : shared-memory) (client : :string) (seconds : :real)
                  now: (now : :flonum := (##current-time-point)))
  => :boolean
  (check-ban-memory! 'ban-client! m)
  (let* ((clock (ban-clock m now))
         (until (fxmin ban-time-mask (fx+ clock (:- (##flonum->fixnum (flceiling (exact->inexact seconds))) :fixnum))))
         (fp (ban-fingerprint client))
         (entry (fxior (fxarithmetic-shift-left fp 28) until))
         (first (ban-first-slot m client)))
    (if (let retry ((tries 0 :- :fixnum))
          ;; the client's own slot if it has one, else the first free
          (let loop ((k 0 :- :fixnum) (free #f))
            (if (fx< k ban-probe)
              (let* ((i (ban-cell m first k))
                     (v (shared-memory-ref m i)))
                (cond
                 ((and (fx= (ban-owner v) fp) (fx> (ban-until v) clock))
                  (or (fx>= (ban-until v) until)
                      (shared-memory-cas! m i v entry)
                      (and (fx< tries 16) (retry (fx+ tries 1)))))
                 ((and (not free) (fx<= (ban-until v) clock))
                  (loop (fx+ k 1) (cons i v)))
                 (else (loop (fx+ k 1) free))))
              (cond
               ((not free) #f)
               ((shared-memory-cas! m (car free) (cdr free) entry) #t)
               ((fx< tries 16) (retry (fx+ tries 1)))
               (else #f)))))
        #t #f)))

;; End client's ban; #t when it had one.
(def (unban-client! (m : shared-memory) (client : :string)
                    now: (now : :flonum := (##current-time-point)))
  => :boolean
  (check-ban-memory! 'unban-client! m)
  (let ((clock (ban-clock m now))
        (fp (ban-fingerprint client))
        (first (ban-first-slot m client)))
    (if (let loop ((k 0 :- :fixnum) (found #f))
          (if (fx< k ban-probe)
            (let* ((i (ban-cell m first k))
                   (v (shared-memory-ref m i)))
              (if (and (fx= (ban-owner v) fp) (fx> (ban-until v) clock) (shared-memory-cas! m i v 0))
                (loop (fx+ k 1) #t)
                (loop (fx+ k 1) found)))
            found))
        #t #f)))

;; Seconds left of client's ban; 0 when it has none.
(def (client-banned (m : shared-memory) (client : :string)
                    now: (now : :flonum := (##current-time-point)))
  => :fixnum
  (check-ban-memory! 'client-banned m)
  (let ((clock (ban-clock m now))
        (fp (ban-fingerprint client))
        (first (ban-first-slot m client)))
    (let loop ((k 0 :- :fixnum))
      (if (fx< k ban-probe)
        (let (v (shared-memory-ref m (ban-cell m first k)))
          (if (and (fx= (ban-owner v) fp) (fx> (ban-until v) clock))
            (fx- (ban-until v) clock)
            (loop (fx+ k 1))))
        0))))

;; the clients banned now
(def (ban-count (m : shared-memory) now: (now : :flonum := (##current-time-point)))
  => :fixnum
  (check-ban-memory! 'ban-count m)
  (let ((clock (ban-clock m now))
        (end (shared-memory-length m)))
    (let loop ((i 3 :- :fixnum) (n 0 :- :fixnum))
      (if (fx< i end)
        (loop (fx+ i 1) (if (fx> (ban-until (shared-memory-ref m i)) clock) (fx+ n 1) n))
        n))))

(defstruct ban-handler
  ((next    :- RequestHandler)
   (bans    :- shared-memory)
   (strikes :- (Maybe shared-memory))
   (limit   :- :fixnum)
   (window  :- :flonum)
   (time    :- :flonum)
   (key     :- :procedure)
   (strike? :- :procedure))
  final: #t)

;; next: the handler guarded. bans: the ban table (open-ban-memory); a banned
;; client is answered 403 with Retry-After. key: the client, as for the rate
;; limit. strikes: a rate limit's shared memory (open-rate-limit-memory) where
;; refusals are counted; with it, a client whose answers were refused `limit`
;; times in `window` seconds (strike? of the status: 403 and 429) is banned for
;; `time` seconds. Without, only bans made by hand (ban-client!) are kept.
(def (new-ban-handler (next : RequestHandler)
                      bans: bans
                      strikes: (strikes #f)
                      limit: (limit 20)
                      window: (window 60)
                      time: (time 600)
                      key: (key request-client-ip)
                      strike?: (strike? (lambda (code) (or (fx= code 403) (fx= code 429)))))
  => RequestHandler
  (unless (and (shared-memory? bans) (ban-memory? bans))
    (raise-bad-argument new-ban-handler "a ban table" bans))
  (unless (or (not strikes) (rate-limit-memory? strikes))
    (raise-bad-argument new-ban-handler "a rate limit's shared memory" strikes))
  (unless (and (fixnum? limit) (fx> limit 0))
    (raise-bad-argument new-ban-handler "a positive number of refusals" limit))
  (unless (and (real? window) (> window 0) (real? time) (> time 0))
    (raise-bad-argument new-ban-handler "positive seconds" window time))
  (RequestHandler
   (ban-handler next bans strikes limit (exact->inexact window) (exact->inexact time) key strike?)))

(implement RequestHandler ban-handler
  (handle-request!
   (lambda (self req res)
     (let* ((client (self.key req))
            (now (##current-time-point))
            (left (client-banned self.bans client now: now)))
       (if (fx> left 0)
         (ResponseHandler-write!
          res Forbidden
          [["Retry-After" (number->string left) ...] ["Content-Type" . "text/plain"]]
          (string->utf8 "banned\n"))
         (begin
           (RequestHandler-handle-request! self.next req res)
           (let (strikes self.strikes)
             (when (and strikes (self.strike? (ResponseHandler-status res)))
               ;; the time of the answer, not of the request: a slow one
               ;; would count in a past window, and a short ban end early
               (let (now (##current-time-point))
                 (when (fl>= (rate-memory-count! strikes client self.window now)
                             (fixnum->flonum self.limit))
                   (ban-client! self.bans client self.time now: now)))))))))))
