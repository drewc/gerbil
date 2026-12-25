;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; rate limit handlers: so many requests per client in a window, then 429
(import
  :std/error
  :std/io
  :std/log
  :std/io/tempfile
  :std/net/address
  :std/net/http/server
  :std/net/http/server/handlers/rate-limit
  :std/os/shared-memory
  :std/test
  :std/time/timeout)
(export
  rate-limit-test)

(def limit-address (InetAddress localhost4 20013))
(def limit-listen-address "inet4:127.0.0.1:20013")

;; the client is the X-Who field, so one connection plays several
(def (who (req : Request))
  (or (assget "X-Who" (Request-headers req)) ""))

(def (limited-server events shared port)
  (let* ((log (stderr-log-sink))
         (ok (new-closure-handler
              (lambda (req (res : ResponseHandler))
                (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "ok"))))))
    (LogSink-set-level! log ERROR)
    (new-http-server
     (ServerConfig
      mux: (new-static-mux rest: "" (new-rate-limit-handler ok events: events window: 1 key: who shared: shared))
      log: log
      listen: [(string-append "inet4:127.0.0.1:" (number->string port))]))))

(def (with-client port exercise)
  (let (client (tcp-connect (InetAddress localhost4 port) (IOTimeout 2)))
    (try
     (Socket-set-input-timeout! client (timeout->deadline (IOTimeout 5)))
     (Socket-set-output-timeout! client (timeout->deadline (IOTimeout 5)))
     (exercise (open-buffered-reader (StreamSocket-reader client))
               (open-buffered-writer (StreamSocket-writer client)))
     (finally (Socket-close client)))))

(def (with-limited-server exercise (events 3) (shared #f))
  (let (server (limited-server events shared 20013))
    (try
     (Server-start! server)
     (with-client 20013 exercise)
     (finally (Server-stop! server)))))

;; two servers, as two copies of one would be, each with its own mapping of the
;; same shared memory; exercise gets a reader and a writer for each
(def (with-two-shared-servers exercise (events 3))
  (call-with-temporary-file-name
   "gerbil-rate-limit-test-"
   (lambda (path)
     (let* ((first (open-rate-limit-memory path slots: 64))
            (second (open-shared-memory path))
            (a (limited-server events first 20013))
            (b (limited-server events second 20014)))
       (try
        (Server-start! a)
        (Server-start! b)
        (with-client 20013
          (lambda (ra wa)
            (with-client 20014
              (lambda (rb wb) (exercise ra wa rb wb)))))
        (finally
         (Server-stop! a)
         (Server-stop! b)
         (close-shared-memory! first)
         (close-shared-memory! second)))))))

;; the head's lines (each ending in CR), the body read and dropped
(def (ask (reader : BufferedReader) (writer : BufferedWriter) (client : :string))
  (writer.write-string-utf8
   (string-append "GET / HTTP/1.1\r\nHost: localhost\r\nX-Who: " client "\r\n\r\n"))
  (writer.flush)
  (let* ((lines (string-split (read-head reader) #\newline))
         (field (find (cut string-prefix? "Content-Length: " <>) lines))
         (length (if field (string->number (substring field 16 (fx1- (string-length field)))) 0)))
    (when (fx> length 0)
      (reader.read (make-u8vector length) 0 length length))
    lines))

;; the head through CRLFCRLF
(def (read-head (reader : BufferedReader))
  (let loop ((bytes []))
    (let (byte (reader.read-u8))
      (when (eof-object? byte) (error "response ended before its head did"))
      (let (bytes (cons byte bytes))
        (if (and (fx>= (length bytes) 4) (equal? (list (car bytes) (cadr bytes) (caddr bytes) (cadddr bytes)) '(10 13 10 13)))
          (utf8->string (list->u8vector (reverse bytes)))
          (loop bytes))))))

(def (status-of lines)
  (substring (car lines) 9 12))

(def rate-limit-test
  (test-suite "rate limit handlers"
    (test-case "so many in the window, then 429 until the window has passed"
      (with-limited-server
       (lambda (reader writer)
         (check (map (lambda (_) (status-of (ask reader writer "a"))) [1 2 3]) => ["200" "200" "200"])
         (let (refused (ask reader writer "a"))
           (check (status-of refused) => "429")
           (check (and (member "Retry-After: 1\r" refused) #t) => #t))
         ;; another client is counted apart
         (check (status-of (ask reader writer "b")) => "200")
         (thread-sleep! 1.05)
         (check (status-of (ask reader writer "a")) => "200"))))
    (test-case "the window slides: a refused request is not counted"
      (with-limited-server
       (lambda (reader writer)
         (for-each (lambda (_) (ask reader writer "c")) [1 2 3])
         (check (status-of (ask reader writer "c")) => "429")
         (check (status-of (ask reader writer "c")) => "429")
         (thread-sleep! 1.05)
         (check (map (lambda (_) (status-of (ask reader writer "c"))) [1 2 3]) => ["200" "200" "200"])
         (check (status-of (ask reader writer "c")) => "429"))))
    (test-case "a ring grows past its first size, to the limit"
      (with-limited-server
       (lambda (reader writer)
         (check (map (lambda (_) (status-of (ask reader writer "d"))) (iota 20))
                => (make-list 20 "200"))
         (check (status-of (ask reader writer "d")) => "429"))
       20))
    (test-case "a huge limit costs only what is used"
      (with-limited-server
       (lambda (reader writer)
         (check (map (lambda (_) (status-of (ask reader writer "e"))) (iota 20))
                => (make-list 20 "200")))
       1000000000))
    (test-case "shared: copies on one memory count each client together"
      (with-two-shared-servers
       (lambda (ra wa rb wb)
         (check (status-of (ask ra wa "a")) => "200")
         (check (status-of (ask rb wb "a")) => "200")
         (check (status-of (ask ra wa "a")) => "200")
         (let (refused (ask rb wb "a"))
           (check (status-of refused) => "429")
           (check (and (member "Retry-After: 1\r" refused) #t) => #t))
         (check (status-of (ask ra wa "a")) => "429")
         ;; another client is counted apart, on either copy
         (check (status-of (ask rb wb "b")) => "200")
         ;; two windows on, the old counts are gone
         (thread-sleep! 2.05)
         (check (map (lambda (_) (status-of (ask ra wa "a"))) [1 2 3]) => ["200" "200" "200"])
         (check (status-of (ask rb wb "a")) => "429"))))
    (test-case "shared: the previous window counts for the part of it still in the window"
      (with-two-shared-servers
       (lambda (ra wa rb wb)
         ;; start at the beginning of a window, so the next one is a second away
         (thread-sleep! (- 1.02 (let (t (##current-time-point)) (- t (floor t)))))
         (check (map (lambda (_) (status-of (ask ra wa "c"))) (iota 10)) => (make-list 10 "200"))
         (check (status-of (ask rb wb "c")) => "429")
         ;; 0.45 into the next window, 5.5 of the 10 still count: 5 more, not 6
         (thread-sleep! (- 1.45 (let (t (##current-time-point)) (- t (floor t)))))
         (check (map (lambda (_) (status-of (ask rb wb "c"))) (iota 5)) => (make-list 5 "200"))
         (check (status-of (ask ra wa "c")) => "429"))
       10))
    (test-case "shared: only a rate limit's memory is taken"
      (call-with-temporary-file-name
       "gerbil-rate-limit-test-"
       (lambda (path)
         (let (m (open-shared-memory path cells: 16))
           (check-exception (new-rate-limit-handler (new-closure-handler void) shared: m) ContractViolation?)
           (close-shared-memory! m)))))
    (test-case "shared: a memory opened again keeps its counts; other slots are refused"
      (call-with-temporary-file-name
       "gerbil-rate-limit-test-"
       (lambda (path)
         (let* ((m (open-rate-limit-memory path slots: 64))
                (now (##current-time-point)))
           (rate-memory-count! m "d" 60. now)
           (let (again (open-rate-limit-memory path slots: 64))
             (check (rate-memory-count! again "d" 60. now) => 2.)
             (close-shared-memory! again))
           (check-exception (open-rate-limit-memory path slots: 32) ContractViolation?)
           (check-exception (open-rate-limit-memory path slots: 128) ContractViolation?)
           ;; the first mapping still counts in its own cells
           (check (rate-memory-count! m "d" 60. now) => 3.)
           (close-shared-memory! m)))))))
