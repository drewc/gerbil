;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; reverse proxy handler: a Gerbil server behind, raw wire in front
(import
  :std/error
  :std/io
  :std/log
  :std/net/address
  :std/net/http/server
  :std/net/url
  :std/test
  :std/time/timeout)
(export
  proxy-test)

(def upstream-address "inet4:127.0.0.1:20025")
(def proxy-address (InetAddress localhost4 20026))
(def proxy-listen-address "inet4:127.0.0.1:20026")

(def (body-of (req : Request))
  (let ((reader (Request-body req)) (buffer (make-u8vector 4096)))
    (let loop ((chunks []))
      (let (n (BufferedReader-read reader buffer 0 4096 0))
        (if (fxzero? n)
          (apply u8vector-append (reverse chunks))
          (loop (cons (subu8vector buffer 0 n) chunks)))))))

(def (field (req : Request) name)
  (let (h (assoc name (Request-headers req))) (if h (cdr h) "")))

;; how many requests the server behind has had on /record
(def recorded 0)

;; written on the connection itself, past the server's framing
(def (send-raw! (res : ResponseHandler) (wire : :string) (hold 0))
  (using (ctx (res.proxy!) : RequestContext)
    (ctx.writer.write (string->utf8 wire))
    (ctx.writer.flush)
    ;; a server behind that keeps its connection open after its answer
    (when (> hold 0) (thread-sleep! hold))
    (ctx.sock.close)))

;; the Content-Length fields of /length's answers, by the query
(def length-fields
  '(("absent" . "")
    ("plus" . "Content-Length: +3\r\n")
    ("hex" . "Content-Length: #x3\r\n")
    ("exponent" . "Content-Length: 3e0\r\n")
    ("list" . "Content-Length: 3, 3\r\n")
    ("conflict" . "Content-Length: 3\r\nContent-Length: 4\r\n")
    ("huge" . "Content-Length: 99999999999999999999999\r\n")))

;; The server behind: each path one behavior
(def (upstream-handler (req : Request) (res : ResponseHandler))
  (let (path (URL-path (Request-url req)))
    (cond
     ((equal? path "/record")
      ;; done, then the connection closed before any answer
      (set! recorded (fx1+ recorded))
      (send-raw! res ""))
     ((equal? path "/length")
      ;; an answer framed by the Content-Length the query names, the connection kept open
      (send-raw! res (string-append "HTTP/1.1 200 OK\r\n"
                                    (cdr (assoc (URL-query (Request-url req)) length-fields))
                                    "\r\nabc")
                 1))
     ((equal? path "/cut")
      ;; a head and one chunk, then the connection closed before the last chunk
      (send-raw! res "HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n3\r\nabc\r\n"))
     ((equal? path "/early")
      ;; a refusal after the first byte of an upload, the rest never read
      (BufferedReader-read-u8 (Request-body req))
      (res.write! Request-Entity-Too-Large '(("Connection" . "close")) (string->utf8 "too large")))
     ((equal? path "/who")
      ;; what the proxy said about the client
      (res.write! OK '(("Content-Type" . "text/plain"))
                  (string->utf8 (string-append (field req "X-Forwarded-For") "|"
                                               (field req "X-Forwarded-Proto") "|"
                                               (field req "X-Forwarded-Host") "|"
                                               (field req "Host") "|"
                                               (field req "Proxy-Authorization") "|"
                                               (if (URL-query (Request-url req)) (URL-query (Request-url req)) "")))))
     ((equal? path "/echo")
      (res.write! OK '(("Content-Type" . "application/octet-stream")) (body-of req)))
     ((equal? path "/port")
      ;; the proxy's end of its connection here: the same while it is kept
      (res.write! OK '() (string->utf8 (number->string (InetAddress-port (Request-client req))))))
     ((equal? path "/stream")
      (using (out (res.begin! OK '(("Content-Type" . "text/event-stream"))) : BufferedWriter)
        (out.write-string-utf8 "one\n")
        (out.flush)
        (out.write-string-utf8 "two\n")
        (out.close)))
     ((equal? path "/slow")
      (thread-sleep! 2)
      (res.write! OK '() (string->utf8 "late")))
     ((equal? path "/socket")
      ;; a switched connection that echoes what it is sent
      (using (ctx (res.upgrade! '(("Upgrade" . "test"))) : RequestContext)
        (let (byte (ctx.reader.read-u8))
          (unless (eof-object? byte)
            (ctx.writer.write-u8 byte)
            (ctx.writer.flush)))
        (ctx.sock.close)))
     (else
      (res.write! Not-Found '() (string->utf8 "nothing here"))))))

(def (with-proxy exercise (upstream? #t) (upstream-idle #f))
  (let* ((log (stderr-log-sink))
         (upstream
          (new-http-server
           (ServerConfig
            mux: (new-static-mux rest: "" (new-closure-handler upstream-handler))
            log: log
            listen: [upstream-address]
            idle-timeout: upstream-idle)))
         (proxy
          (new-http-server
           (ServerConfig
            mux: (new-static-mux rest: "" (new-proxy-handler upstream-address
                                                             response-timeout: (IOTimeout 1)
                                                             max-body: 16))
            log: log
            listen: [proxy-listen-address]))))
    (try
     (LogSink-set-level! log ERROR)
     (when upstream? (Server-start! upstream))
     (Server-start! proxy)
     (let (client (tcp-connect proxy-address (IOTimeout 2)))
       (try
        (Socket-set-input-timeout! client (timeout->deadline (IOTimeout 8)))
        (Socket-set-output-timeout! client (timeout->deadline (IOTimeout 8)))
        (exercise (open-buffered-reader (StreamSocket-reader client))
                  (open-buffered-writer (StreamSocket-writer client)))
        (finally (Socket-close client))))
     (finally
      (Server-stop! proxy)
      (when upstream? (Server-stop! upstream))))))

(def (send! (writer : BufferedWriter) (wire : :string))
  (writer.write-string-utf8 wire)
  (writer.flush))

(def (read-head (reader : BufferedReader))
  (let loop ((bytes []))
    (let (byte (reader.read-u8))
      (when (eof-object? byte) (error "response ended before its head did"))
      (let (bytes (cons byte bytes))
        (if (and (fx>= (length bytes) 4)
                 (equal? (list (car bytes) (cadr bytes) (caddr bytes) (cadddr bytes)) '(10 13 10 13)))
          (utf8->string (list->u8vector (reverse bytes)))
          (loop bytes))))))

(def (read-n (reader : BufferedReader) n)
  (let (bytes (make-u8vector n))
    (reader.read bytes 0 n n)
    (utf8->string bytes)))

(def (read-line-crlf (reader : BufferedReader))
  (let loop ((chars []))
    (let (byte (reader.read-u8))
      (cond
       ((eof-object? byte) (error "the body ended early"))
       ((eqv? byte 13) (reader.read-u8) (list->string (reverse chars)))
       (else (loop (cons (integer->char byte) chars)))))))

;; a chunked body's content, through its last chunk
(def (read-chunked (reader : BufferedReader))
  (let loop ((parts []))
    (let (n (string->number (read-line-crlf reader) 16))
      (if (fxzero? n)
        (begin (read-line-crlf reader) (apply string-append (reverse parts)))
        (let (part (read-n reader n))
          (read-line-crlf reader)
          (loop (cons part parts)))))))

;; a chunked body's content until its last chunk or the connection's end,
;; and whether the last chunk came
(def (read-chunks-to-end (reader : BufferedReader))
  (let loop ((parts []))
    (if (eof-object? (reader.peek-u8))
      (values (apply string-append (reverse parts)) #f)
      (let (n (string->number (read-line-crlf reader) 16))
        (if (fxzero? n)
          (values (apply string-append (reverse parts)) #t)
          (let (part (read-n reader n))
            (read-line-crlf reader)
            (loop (cons part parts))))))))

(def (has-line? head line)
  (and (member (string-append line "\r") (string-split head #\newline)) #t))

(def (status-of head) (substring head 9 12))

;; the body of a counted answer whose head has just been read
(def (counted-body (reader : BufferedReader) head)
  (let* ((line (find (cut string-prefix? "Content-Length: " <>) (string-split head #\newline)))
         (n (string->number (substring line 16 (fx1- (string-length line))))))
    (read-n reader n)))

(def (port-of (reader : BufferedReader) (writer : BufferedWriter))
  (send! writer "GET /port HTTP/1.1\r\nHost: x\r\n\r\n")
  (counted-body reader (read-head reader)))

(def proxy-test
  (test-suite "reverse proxy handler"
    (test-case "the connection behind is kept between requests, after chunks too"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (let (port (port-of reader writer))
           (check (port-of reader writer) => port)
           (send! writer "GET /stream HTTP/1.1\r\nHost: x\r\n\r\n")
           (read-head reader)
           (check (read-chunked reader) => "one\ntwo\n")
           (check (port-of reader writer) => port)))))
    (test-case "a kept connection the server behind closed is replaced, the request not lost"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (let (port (port-of reader writer))
           ;; the server behind closes its idle connections after half a second
           (thread-sleep! 1)
           (let (again (port-of reader writer))
             (check (string->number again) ? fixnum?)
             (check (equal? again port) => #f))))
       #t (IOTimeout .5)))
    (test-case "an empty POST is sent once, even when the server behind closes without answering"
      (set! recorded 0)
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         ;; a kept connection, which a POST must not take: it would be sent again
         (port-of reader writer)
         (send! writer "POST /record HTTP/1.1\r\nHost: x\r\nContent-Length: 0\r\n\r\n")
         (check (status-of (read-head reader)) => "502")
         (check recorded => 1))))
    (test-case "the server behind hears who asked, and the client's own forwarding fields are replaced"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer (string-append "GET /who?a=1&b=%2F HTTP/1.1\r\nHost: example.test\r\n"
                                      "X-Forwarded-For: 6.6.6.6\r\nProxy-Authorization: secret\r\n\r\n"))
         (let* ((head (read-head reader))
                (expected "127.0.0.1|http|example.test|example.test||a=1&b=%2F"))
           (check (status-of head) => "200")
           (check (has-line? head (string-append "Content-Length: " (number->string (string-length expected)))) => #t)
           (check (read-n reader (string-length expected)) => expected)))))
    (test-case "bodies go up counted or in chunks, and the connection is kept"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "POST /echo HTTP/1.1\r\nHost: x\r\nContent-Length: 5\r\n\r\nhello")
         (check (status-of (read-head reader)) => "200")
         (check (read-n reader 5) => "hello")
         (send! writer "POST /echo HTTP/1.1\r\nHost: x\r\nTransfer-Encoding: chunked\r\nConnection: close\r\n\r\n3\r\nabc\r\n2\r\nde\r\n0\r\n\r\n")
         (let (head (read-head reader))
           (check (status-of head) => "200")
           (check (has-line? head "Content-Length: 5") => #t))
         (check (read-n reader 5) => "abcde"))))
    (test-case "a streamed answer comes back in chunks"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /stream HTTP/1.1\r\nHost: x\r\n\r\n")
         (let (head (read-head reader))
           (check (status-of head) => "200")
           (check (has-line? head "Transfer-Encoding: chunked") => #t)
           (check (has-line? head "Content-Type: text/event-stream") => #t))
         ;; the chunks may be cut otherwise: their content is what counts
         (check (read-chunked reader) => "one\ntwo\n"))))
    (test-case "an answer cut short in its chunks is cut short for the client, without a last chunk"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /cut HTTP/1.1\r\nHost: x\r\n\r\n")
         (let (head (read-head reader))
           (check (status-of head) => "200")
           (check (has-line? head "Transfer-Encoding: chunked") => #t))
         (let ((values content whole?) (read-chunks-to-end reader))
           (check content => "abc")
           (check whole? => #f)))))
    (test-case "an answer whose Content-Length is invalid or disagrees is a 502, not relayed"
      (for-each
       (lambda (kind)
         (with-proxy
          (lambda ((reader : BufferedReader) (writer : BufferedWriter))
            (send! writer (string-append "GET /length?" kind " HTTP/1.1\r\nHost: x\r\n\r\n"))
            (check (status-of (read-head reader)) => "502"))))
       '("plus" "hex" "exponent" "list" "conflict" "huge")))
    (test-case "an answer without a Content-Length runs to the connection's end"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /length?absent HTTP/1.1\r\nHost: x\r\n\r\n")
         (let (head (read-head reader))
           (check (status-of head) => "200")
           (check (has-line? head "Transfer-Encoding: chunked") => #t))
         (let ((values content whole?) (read-chunks-to-end reader))
           (check content => "abc")
           (check whole? => #t)))))
    (test-case "an answer before the end of an upload ends the client's connection after it"
      (for-each
       (lambda (connection)
         (with-proxy
          (lambda ((reader : BufferedReader) (writer : BufferedWriter))
            ;; one byte of ten, and no more
            (send! writer (string-append "POST /early HTTP/1.1\r\nHost: x\r\nContent-Length: 10\r\n"
                                         connection "\r\nx"))
            (let (head (read-head reader))
              (check (status-of head) => "413")
              (check (counted-body reader head) => "too large"))
            (check (eof-object? (reader.read-u8)) => #t))))
       '("Connection: close\r\n" "")))
    (test-case "HEAD and a missing page pass as they are"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "HEAD /echo HTTP/1.1\r\nHost: x\r\n\r\n")
         (check (status-of (read-head reader)) => "200")
         ;; a HEAD answer keeps the length the server behind gave
         (send! writer "HEAD /none HTTP/1.1\r\nHost: x\r\n\r\n")
         (let (head (read-head reader))
           (check (status-of head) => "404")
           (check (has-line? head "Content-Length: 12") => #t))
         (send! writer "GET /none HTTP/1.1\r\nHost: x\r\n\r\n")
         (check (status-of (read-head reader)) => "404")
         (check (read-n reader 12) => "nothing here"))))
    (test-case "a body over the limit is refused with 413, counted or in chunks"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "POST /echo HTTP/1.1\r\nHost: x\r\nContent-Length: 17\r\n\r\n")
         (check (status-of (read-head reader)) => "413")))
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "POST /echo HTTP/1.1\r\nHost: x\r\nTransfer-Encoding: chunked\r\n\r\n11\r\n12345678901234567\r\n0\r\n\r\n")
         (check (status-of (read-head reader)) => "413"))))
    (test-case "no server behind is 502, a slow one 504"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /who HTTP/1.1\r\nHost: x\r\n\r\n")
         (check (status-of (read-head reader)) => "502"))
       #f)
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /slow HTTP/1.1\r\nHost: x\r\n\r\n")
         (check (status-of (read-head reader)) => "504"))))
    (test-case "an upgrade switches both connections and carries bytes both ways"
      (with-proxy
       (lambda ((reader : BufferedReader) (writer : BufferedWriter))
         (send! writer "GET /socket HTTP/1.1\r\nHost: x\r\nConnection: Upgrade\r\nUpgrade: test\r\n\r\n")
         (let (head (read-head reader))
           (check (status-of head) => "101")
           (check (has-line? head "Upgrade: test") => #t))
         (send! writer "!")
         (check (read-n reader 1) => "!"))))))
