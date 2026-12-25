;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; ban handlers: clients refused for a time, banned by hand or for strikes
(import
  :std/error
  :std/io
  :std/io/tempfile
  :std/log
  :std/net/address
  :std/net/http/server
  :std/net/http/server/handlers/ban
  :std/net/http/server/handlers/rate-limit
  :std/os/shared-memory
  :std/test
  :std/time/timeout)
(export
  ban-test)

(def (with-memory proc (opener open-ban-memory))
  (call-with-temporary-file-name
   "gerbil-ban-test-"
   (lambda (path)
     (let (m (opener path))
       (try (proc m path)
            (finally (close-shared-memory! m)))))))

;; the client is the X-Who field, so one connection plays several
(def (who (req : Request))
  (or (assget "X-Who" (Request-headers req)) ""))

;; a server: bans (strikes counted) in front of a rate limit of 2 a second
(def (with-banning-server exercise)
  (with-memory
   (lambda (bans _)
     (with-memory
      (lambda (strikes _)
        (let* ((log (stderr-log-sink))
               (ok (new-closure-handler
                    (lambda (req (res : ResponseHandler))
                      (res.write! OK '(("Content-Type" . "text/plain")) (string->utf8 "ok")))))
               (limited (new-rate-limit-handler ok events: 2 window: 1 key: who))
               (server
                (new-http-server
                 (ServerConfig
                  mux: (new-static-mux rest: ""
                                       (new-ban-handler limited bans: bans strikes: strikes
                                                        limit: 3 window: 60 time: 2 key: who))
                  log: log
                  listen: ["inet4:127.0.0.1:20015"]))))
          (LogSink-set-level! log ERROR)
          (try
           (Server-start! server)
           (let (client (tcp-connect (InetAddress localhost4 20015) (IOTimeout 2)))
             (try
              (Socket-set-input-timeout! client (timeout->deadline (IOTimeout 5)))
              (Socket-set-output-timeout! client (timeout->deadline (IOTimeout 5)))
              (exercise bans
                        (open-buffered-reader (StreamSocket-reader client))
                        (open-buffered-writer (StreamSocket-writer client)))
              (finally (Socket-close client))))
           (finally (Server-stop! server)))))
      open-rate-limit-memory))))

;; the status, the body read and dropped
(def (ask (reader : BufferedReader) (writer : BufferedWriter) (client : :string))
  (writer.write-string-utf8
   (string-append "GET / HTTP/1.1\r\nHost: localhost\r\nX-Who: " client "\r\n\r\n"))
  (writer.flush)
  (let* ((lines (string-split (read-head reader) #\newline))
         (field (find (cut string-prefix? "Content-Length: " <>) lines))
         (length (if field (string->number (substring field 16 (fx1- (string-length field)))) 0)))
    (when (fx> length 0)
      (reader.read (make-u8vector length) 0 length length))
    (substring (car lines) 9 12)))

(def (read-head (reader : BufferedReader))
  (let loop ((bytes []))
    (let (byte (reader.read-u8))
      (when (eof-object? byte) (error "response ended before its head did"))
      (let (bytes (cons byte bytes))
        (if (and (fx>= (length bytes) 4) (equal? (list (car bytes) (cadr bytes) (caddr bytes) (cadddr bytes)) '(10 13 10 13)))
          (utf8->string (list->u8vector (reverse bytes)))
          (loop bytes))))))

(def ban-test
  (test-suite "ban handlers"
    (test-case "a ban lasts its time; unban ends it"
      (with-memory
       (lambda (m _)
         (let (now (##current-time-point))
           (check (client-banned m "1.2.3.4" now: now) => 0)
           (check (ban-client! m "1.2.3.4" 60 now: now) => #t)
           (check (<= 59 (client-banned m "1.2.3.4" now: now) 61) => #t)
           (check (client-banned m "1.2.3.5" now: now) => 0)
           (check (ban-count m now: now) => 1)
           ;; a shorter ban leaves the longer one
           (check (ban-client! m "1.2.3.4" 5 now: now) => #t)
           (check (<= 59 (client-banned m "1.2.3.4" now: now)) => #t)
           ;; a longer one replaces it
           (ban-client! m "1.2.3.4" 120 now: now)
           (check (<= 119 (client-banned m "1.2.3.4" now: now)) => #t)
           (check (client-banned m "1.2.3.4" now: (+ now 200.)) => 0)
           (check (unban-client! m "1.2.3.4" now: now) => #t)
           (check (unban-client! m "1.2.3.4" now: now) => #f)
           (check (client-banned m "1.2.3.4" now: now) => 0)
           (check (ban-count m now: now) => 0)))))
    (test-case "two mappings of one table ban together"
      (with-memory
       (lambda (m path)
         (let (other (open-shared-memory path))
           (ban-client! m "10.0.0.1" 30)
           (check (> (client-banned other "10.0.0.1") 0) => #t)
           (unban-client! other "10.0.0.1")
           (check (client-banned m "10.0.0.1") => 0)
           (close-shared-memory! other)))))
    (test-case "a full table bans no more until bans end"
      (with-memory
       (lambda (m _)
         (let (now (##current-time-point))
           (check (map (lambda (k) (ban-client! m (number->string k) 10 now: now)) [1 2 3 4])
                  => [#t #t #t #t])
           (check (ban-client! m "5" 10 now: now) => #f)
           (check (ban-count m now: now) => 4)
           ;; once they have ended, their slots are free
           (check (ban-client! m "5" 10 now: (+ now 20.)) => #t)
           (check (> (client-banned m "5" now: (+ now 20.)) 0) => #t)))
       (lambda (path) (open-ban-memory path slots: 4))))
    (test-case "a table opened again keeps its bans; other slots are refused"
      (with-memory
       (lambda (m path)
         (ban-client! m "10.0.0.2" 30)
         (let (again (open-ban-memory path slots: 16))
           (check (> (client-banned again "10.0.0.2") 0) => #t)
           (close-shared-memory! again))
         (check-exception (open-ban-memory path slots: 8) ContractViolation?)
         (check-exception (open-ban-memory path slots: 32) ContractViolation?)
         (check (> (client-banned m "10.0.0.2") 0) => #t))
       (lambda (path) (open-ban-memory path slots: 16))))
    (test-case "only a ban table is taken"
      (with-memory
       (lambda (m _)
         (check-exception (new-ban-handler (new-closure-handler void) bans: m) ContractViolation?))
       open-rate-limit-memory))
    (test-case "strikes: takes only a rate limit's memory"
      (with-memory
       (lambda (bans _)
         (with-memory
          (lambda (other _)
            (check-exception (new-ban-handler (new-closure-handler void) bans: bans strikes: other)
                             ContractViolation?))
          open-ban-memory)
         (with-memory
          (lambda (plain _)
            (check-exception (new-ban-handler (new-closure-handler void) bans: bans strikes: plain)
                             ContractViolation?))
          (lambda (path) (open-shared-memory path cells: 6)))
         (with-memory
          (lambda (strikes _)
            (check (RequestHandler? (new-ban-handler (new-closure-handler void)
                                                     bans: bans strikes: strikes))
                   => #t))
          open-rate-limit-memory))))
    (test-case "a strike counted late never undoes newer ones"
      ;; an answer timed at 100 that finishes after two at 120: 10-second
      ;; windows, so 100's window shares its cell with 120's
      (with-memory
       (lambda (m _)
         (check (map (cut rate-memory-count! m "late" 10. <>) [120. 120. 100. 120.])
                => [1. 2. 0. 3.]))
       open-rate-limit-memory))
    (test-case "refused too often, a client is banned, others aren't; the ban ends"
      (with-banning-server
       (lambda (bans reader writer)
         (check (map (lambda (_) (ask reader writer "a")) [1 2 3 4 5])
                => ["200" "200" "429" "429" "429"])
         (check (ask reader writer "a") => "403")
         (check (> (client-banned bans "a") 0) => #t)
         (check (ask reader writer "b") => "200")
         (thread-sleep! 3.05)
         (check (ask reader writer "a") => "200"))))
    (test-case "a ban made by hand refuses at once"
      (with-banning-server
       (lambda (bans reader writer)
         (check (ask reader writer "c") => "200")
         (ban-client! bans "c" 60)
         (check (ask reader writer "c") => "403")
         (unban-client! bans "c")
         (check (ask reader writer "c") => "200"))))
    (test-case "a ban table and a rate limit's memory refuse each other, and stay as they were"
      ;; the same size, 6 cells: only the kind tells them apart
      (with-memory
       (lambda (m path)
         (ban-client! m "10.0.0.3" 30)
         (check-exception (open-rate-limit-memory path slots: 1) ContractViolation?)
         (check-exception (open-rate-limit-memory path slots: 64) ContractViolation?)
         (check (ban-memory? m) => #t)
         (check (> (client-banned m "10.0.0.3") 0) => #t)
         (check (file-info-size (file-info path)) => 48))
       (lambda (path) (open-ban-memory path slots: 3)))
      (with-memory
       (lambda (m path)
         (let (now (##current-time-point))
           (check (rate-memory-count! m "d" 60. now) => 1.)
           (check-exception (open-ban-memory path slots: 3) ContractViolation?)
           (check-exception (open-ban-memory path slots: 64) ContractViolation?)
           (check (rate-memory-count! m "d" 60. now) => 2.)
           (check (file-info-size (file-info path)) => 48)))
       (lambda (path) (open-rate-limit-memory path slots: 1))))
    (test-case "processes opening a new table at once set it up once"
      (call-with-temporary-file-name
       "gerbil-ban-test-"
       (lambda (path)
         ;; each bans its own client, then counts the bans: a table set up again
         ;; after the other's ban would lose it
         (let* ((open-at
                 (lambda (client)
                   (open-process
                    [path: (path-expand "~~bin/gxi") stderr-redirection: #t
                     arguments: ["-e" "(import :std/net/http/server/handlers/ban)"
                                 "-e" (object->string
                                       `(let (m (open-ban-memory ,path slots: 64))
                                          (ban-client! m ,client 60)
                                          (thread-sleep! 2)
                                          (displayln (ban-count m))))]])))
                (ps (map open-at ["10.0.1.1" "10.0.1.2" "10.0.1.3"])))
           (for-each (lambda (p) (input-port-timeout-set! p 60)) ps)
           (check (map read-line ps) => ["3" "3" "3"])
           (check (map (lambda (p) (let (status (process-status p)) (close-port p) status)) ps) => [0 0 0])))))))
