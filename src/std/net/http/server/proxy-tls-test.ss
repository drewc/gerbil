;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; the reverse proxy behind TLS: a client that leaves in the middle of an answer is nothing to report
(import :std/crypto/pkey
        :std/error
        :std/ffi
        :std/io
        :std/log
        :std/net/address
        :std/net/http/server
        :std/net/ssl
        (only-in :std/net/ssl/error ssl-connection-lost?)
        (only-in :std/net/ssl/libssl make-self-signed-tls-context)
        (only-in :std/os/error EPIPE)
        :std/test
        :std/time/timeout)
(export proxy-tls-test)

(def upstream-address "inet4:127.0.0.1:20023")
(def proxy-address "inet4:127.0.0.1:20024")

;; The server behind: an answer much larger than the sockets' buffers, so that the client leaves before its end
(def (large-answer (req : Request) (res : ResponseHandler))
  (let (part (make-u8vector 65536 97))
    (ignore-errors
     (using (out (res.begin! OK []) : BufferedWriter)
       (let loop ((n 0))
         (when (fx< n 1024)
           (out.write part)
           (out.flush)
           (loop (fx1+ n))))
       (out.close)))))

;; what the proxy did with one request whose client reads the head and leaves: 'quiet, or what it raised
(def (outcome-of-leaving)
  (using (key (generate-ed25519-key) :- PrivKey)
    (let* ((context (lambda ((name : :string))
                      (check-pointer outcome-of-leaving (make-self-signed-tls-context key.key name))))
           (server-context (context "localhost"))
           (client-context (context "client.test"))
           (proxy (new-proxy-handler upstream-address))
           (outcome (make-mutex 'outcome))
           (done (make-condition-variable 'outcome))
           (server
            (lambda (address handler)
              (new-http-server
               (ServerConfig log: (stderr-log-sink)
                             listen: [address]
                             mux: (new-static-mux rest: "" (new-closure-handler handler))))))
           (behind (server upstream-address large-answer))
           (front
            (server [ssl: (string->address proxy-address) server-context]
                    (lambda (req res)
                      (let (result (try (RequestHandler-handle-request! proxy req res) 'quiet
                                        (catch (e) e)))
                        (mutex-lock! outcome)
                        (mutex-specific-set! outcome result)
                        (condition-variable-signal! done)
                        (mutex-unlock! outcome))))))
      (mutex-specific-set! outcome #f)
      (Server-start! behind)
      (Server-start! front)
      (unwind-protect
        (begin
          (using (sock (ssl-connect (string->address proxy-address) timeout: (timeout->deadline 5)
                                    context: client-context host: "localhost")
                       :- StreamSocket)
            (let ((w (open-buffered-writer (sock.writer))) (r (open-buffered-reader (sock.reader))))
              (w.write-string-utf8 "GET / HTTP/1.1\r\nHost: localhost\r\n\r\n")
              (w.flush)
              (check (r.read-line-utf8 '(#\return #\newline)) => "HTTP/1.1 200 OK"))
            (sock.close))
          (mutex-lock! outcome)
          (let wait ()
            (or (mutex-specific outcome)
                (if (mutex-unlock! outcome done 10)
                  (begin (mutex-lock! outcome) (wait))
                  'no-end))))
        (Server-stop! front)
        (Server-stop! behind)
        (for-each foreign-release! [server-context client-context key.key])))))

;; as raise-ssl-error makes them: the result, SSL_get_error's code, and OpenSSL's last error
(def (tls-failure code last)
  (SSLError "SSL error" irritants: ['ssl-socket-send "" [-1 code last]]))

(def proxy-tls-test
  (test-suite "reverse proxy handler behind TLS"
    (test-case "a client that leaves in the middle of an answer is nothing to report"
      (check (outcome-of-leaving) => 'quiet))
    (test-case "a lost connection told from the other failures of TLS"
      (check (ssl-connection-lost? (tls-failure 5 (+ #x80000000 EPIPE))) => #t)
      ;; another error of the system, the protocol's, and errors that aren't TLS's
      (check (ssl-connection-lost? (tls-failure 5 (+ #x80000000 9))) => #f)
      (check (ssl-connection-lost? (tls-failure 5 0)) => #f)
      (check (ssl-connection-lost? (tls-failure 1 EPIPE)) => #f)
      (check (ssl-connection-lost? (IOError "SSL error" irritants: [])) => #f)
      (check (ssl-connection-lost? 'something) => #f))))
