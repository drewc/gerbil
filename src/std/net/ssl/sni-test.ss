;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Server names (SNI): a server context answers each name with its own certificate
(import :std/crypto/pkey
        :std/error
        :std/ffi
        :std/io
        :std/net/address
        :std/net/ssl
        (only-in :std/net/ssl/libssl
                 make-self-signed-tls-context
                 X509_get_common_name
                 TLS1_3_VERSION)
        :std/misc/process
        :std/test
        :std/time/timeout)
(export sni-test)

;; The self-signed contexts verify a certificate on both peers, and the
;; client checks the server's against the name it asks for.
(def (call-with-sni-server (proc : :procedure))
  => :void
  (using (key (generate-ed25519-key) :- PrivKey)
    (let* ((context (lambda ((name : :string))
                      (check-pointer call-with-sni-server
                                     (make-self-signed-tls-context key.key name))))
           (default (context "*.d.test"))
           (named   [(context "a.test") (context "exact.wild.test") (context "*.wild.test")])
           (client  (context "client.test")))
      (ssl-context-add-server-name! default "a.test" (car named))
      ;; the wildcard added last is first in the table: the exact name must
      ;; still win over it
      (ssl-context-add-server-name! default "exact.wild.test" (cadr named))
      (ssl-context-add-server-name! default "*.wild.test" (caddr named))
      (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") default)
                       :- ServerSocket)
        (let (server
              (spawn
               (lambda ()
                 (let loop ()
                   (when (try
                          (let (sock (listener.accept))
                            (try
                             (Writer-write (StreamSocket-writer sock) (string->utf8 "ok"))
                             (finally (ignore-errors (StreamSocket-close sock)))))
                          #t
                          (catch (e) (not (Closed? e))))
                     (loop))))))
          (unwind-protect
            (proc (listener.address) client)
            (listener.close)
            (ignore-errors (thread-join! server))
            (for-each foreign-release! [default client . named])
            (foreign-release! key.key)))))))

;; The name on the certificate the server answered `host` with.
(def (certificate-for (address : :t) (client : :t) (host : :string))
  => :string
  (let (sock (ssl-connect address timeout: (timeout->deadline 5)
                          context: client host: host))
    (try
     (using (sock sock :- StreamSocket)
       (let (buf (make-u8vector 2))
         (Reader-read (sock.reader) buf)
         (X509_get_common_name (TLS-peer-certificate sock))))
     (finally (ignore-errors (StreamSocket-close sock))))))

;; a certificate for the names, made with openssl in dir: (cert-path . key-path)
(def (make-certificate dir name names)
  (let ((key (path-expand (string-append name ".key") dir))
        (cert (path-expand (string-append name ".pem") dir)))
    (invoke "openssl" ["req" "-x509" "-newkey" "ec" "-pkeyopt" "ec_paramgen_curve:P-256"
                       "-nodes" "-keyout" key "-out" cert "-days" "1"
                       "-subj" (string-append "/CN=" name)
                       "-addext" (string-append "subjectAltName=" names)]
            stdout-redirection: #t stderr-redirection: #t)
    (cons cert key)))

(def (call-with-directory (proc : :procedure))
  (let (dir (make-temporary-file-name "sni-test"))
    (create-directory* dir)
    (unwind-protect (proc dir) (delete-file-or-directory dir #t))))

(def sni-test
  (test-suite "TLS server names (SNI)"
    (test-case "each name gets its certificate; others the default"
      (call-with-sni-server
       (lambda (address client)
         (check (certificate-for address client "a.test") => "a.test")
         (check (certificate-for address client "A.Test") => "a.test")
         (check (certificate-for address client "x.wild.test") => "*.wild.test")
         (check (certificate-for address client "exact.wild.test") => "exact.wild.test")
         (check (certificate-for address client "x.d.test") => "*.d.test")
         ;; a wildcard stands for one label: the default answers, and its
         ;; certificate is not for this name
         (check-exception (certificate-for address client "y.x.wild.test") true))))
    (test-case "a certificate's names: its DNS names, else its common name"
      (using (key (generate-ed25519-key) :- PrivKey)
        (let (ctx (make-self-signed-tls-context key.key "one.test"))
          (check (ssl-context-certificate-names ctx) => ["one.test"])
          (foreign-release! ctx)
          (foreign-release! key.key)))
      (call-with-directory
       (lambda (dir)
         (let* ((files (make-certificate dir "b.test" "DNS:b.test,DNS:*.c.test,IP:127.0.0.1"))
                (ctx (make-server-ssl-context (car files) (cdr files))))
           (check (ssl-context-certificate-names ctx) => ["b.test" "*.c.test"])
           (foreign-release! ctx)))))
    (test-case "no context, or one that could not be made: an error, not a crash"
      (check-exception (ssl-context-certificate-names #f) ContractViolation?)
      (check-exception (ssl-context-add-server-name! #f "x.test" #f) ContractViolation?)
      (call-with-directory
       (lambda (dir)
         (let ((files (make-certificate dir "e.test" "DNS:e.test"))
               (missing (path-expand "missing.pem" dir))
               (garbage (path-expand "garbage.pem" dir)))
           (call-with-output-file garbage (cut display "not a certificate" <>))
           (check-exception (make-server-ssl-context missing (cdr files)) io-error?)
           (check-exception (make-server-ssl-context (car files) missing) io-error?)
           (check-exception (make-server-ssl-context garbage (cdr files)) io-error?)
           (let (ctx (make-server-ssl-context (car files) (cdr files)))
             (check-exception (ssl-context-add-server-name! ctx "x.test" #f) ContractViolation?)
             (foreign-release! ctx))))))
    (test-case "a certificate with many names: every one of them"
      ;; 1500 names of 19 bytes, past any fixed buffer of 16 KiB
      (call-with-directory
       (lambda (dir)
         (let* ((names (let loop ((i 1500) (names []))
                         (if (fxzero? i) names
                             (loop (fx1- i)
                                   (cons (string-append "n" (number->string (+ 10000 i)) ".many.test")
                                         names)))))
                (files (make-certificate dir "many.test"
                                         (string-join (map (cut string-append "DNS:" <>) names) ",")))
                (ctx (make-server-ssl-context (car files) (cdr files))))
           (check (ssl-context-certificate-names ctx) => names)
           (foreign-release! ctx)))))
    (test-case "a named context must keep the listener's policy"
      (call-with-directory
       (lambda (dir)
         (let* ((files (make-certificate dir "p.test" "DNS:p.test"))
                (listener (make-server-ssl-context (car files) (cdr files)))
                (same (make-server-ssl-context (car files) (cdr files)))
                ;; other protocol versions
                (newer (make-server-ssl-context (car files) (cdr files) TLS1_3_VERSION)))
           (ssl-context-add-server-name! listener "same.test" same)
           (check-exception (ssl-context-add-server-name! listener "newer.test" newer) true)
           ;; another verification of clients (and versions): a self-signed
           ;; context verifies its peer
           (using (key (generate-ed25519-key) :- PrivKey)
             (let (verifying (make-self-signed-tls-context key.key "v.test"))
               (check-exception (ssl-context-add-server-name! listener "v.test" verifying) true)
               (foreign-release! verifying)
               (foreign-release! key.key)))
           (for-each foreign-release! [listener same newer])))))
    (test-case "a context cannot name itself"
      (using (key (generate-ed25519-key) :- PrivKey)
        (let (ctx (make-self-signed-tls-context key.key "self.test"))
          (check-exception (ssl-context-add-server-name! ctx "self.test" ctx) true)
          (foreign-release! ctx)
          (foreign-release! key.key))))))
