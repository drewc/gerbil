;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; A server context that issues certificates, against OpenSSL's own client, which verifies each with the root
(import :std/error
        :std/ffi
        :std/io
        :std/misc/ports
        :std/misc/process
        :std/net/address
        :std/net/ssl
        :std/net/ssl/authority
        :std/test
        :std/time/timeout)
(export authority-test)

(def (call-with-directory (proc : :procedure))
  (let (dir (make-temporary-file-name "authority-test"))
    (create-directory* dir)
    (unwind-protect (proc dir) (delete-file-or-directory dir #t))))

;; what openssl printed, and its exit status
(def (openssl . args)
  => :values
  (let* ((status #f)
         (output (run-process ["openssl" args ...]
                              stdin-redirection: #t
                              stderr-redirection: #t
                              coprocess: (lambda (process)
                                           (close-output-port process)
                                           (read-all-as-string process))
                              check-status: (lambda (code _) (set! status (arithmetic-shift code -8))))))
    (values output status)))

;; a server on the context, which answers nothing and lets the client close: the handshake is all there is to see
(def (call-with-server context (proc : :procedure))
  (using (listener (ssl-listen (string->address "inet4:127.0.0.1:0") context) :- ServerSocket)
    (let (server
          (spawn
           (lambda ()
             (let loop ()
               (when (try
                      (let (sock (listener.accept))
                        (ignore-errors (Reader-read (StreamSocket-reader sock) (make-u8vector 1)))
                        (ignore-errors (StreamSocket-close sock)))
                      #t
                      (catch (e) (not (Closed? e))))
                 (loop))))))
      (unwind-protect
        (proc (listener.address))
        (listener.close)
        (ignore-errors (thread-join! server))))))

;; what follows the first c in str
(def (substring-after str c)
  (substring str (fx1+ (string-index str c)) (string-length str)))

;; the certificate a client gets, in PEM, when it verifies with the root; else #f
(def (certificate-from address root . options)
  (let-values (((output status)
                (apply openssl "s_client" "-connect"
                       ;; without its inet4:
                       (substring-after (address->string address) #\:)
                       "-CAfile" root "-verify_return_error" options)))
    (let ((start (string-contains output "-----BEGIN CERTIFICATE-----"))
          (end (string-contains output "-----END CERTIFICATE-----")))
      (and (eqv? status 0) start end (substring output start end)))))

(def (certificate-for address root name)
  (certificate-from address root "-servername" name "-verify_hostname" name))

;; one more name asked for, by a client that verifies nothing
(def (ask-for address name)
  (let (sock (ssl-connect address timeout: (timeout->deadline 5)
                          context: (insecure-client-ssl-context) host: name))
    (ignore-errors (StreamSocket-close sock))))

(def (io-error-message thunk)
  (try (thunk) #f (catch (io-error? e) (Error-message e))))

(def (call-with-authority (proc : :procedure))
  (call-with-directory
   (lambda (dir)
     (let ((root (path-expand "root.crt" dir)) (key (path-expand "root.key" dir)))
       (make-certificate-authority! root key)
       (proc dir root key)))))

(def authority-test
  (test-suite "a certificate authority, and the context that issues"
    (test-case "each name gets a certificate that the root verifies"
      (call-with-authority
       (lambda (dir root key)
         (call-with-server (make-issuing-ssl-context root key)
           (lambda (address)
             (let (one (certificate-for address root "one.test"))
               (check (string? one) => #t)
               ;; kept for the name, in any case
               (check (certificate-for address root "one.test") => one)
               (check (certificate-from address root "-servername" "ONE.test") => one)
               (check (equal? (certificate-for address root "a.b.two.test") one) => #f)
               ;; it is for that name alone
               (check (certificate-from address root "-servername" "one.test"
                                        "-verify_hostname" "two.test")
                      => #f)
               ;; and to those who don't trust this authority it says nothing
               (make-certificate-authority! (path-expand "other.crt" dir) (path-expand "other.key" dir))
               (check (certificate-for address (path-expand "other.crt" dir) "one.test") => #f)))))))
    (test-case "an existing P-256 authority can issue for a P-384 server"
      (call-with-directory
       (lambda (dir)
         (let ((root (path-expand "root.crt" dir)) (key (path-expand "root.key" dir)))
           (invoke "openssl" ["req" "-x509" "-newkey" "ec" "-pkeyopt" "ec_paramgen_curve:P-256"
                              "-nodes" "-keyout" key "-out" root "-days" "1" "-subj" "/CN=Existing"
                              "-addext" "basicConstraints=critical,CA:TRUE"])
           (call-with-server (make-issuing-ssl-context root key)
             (lambda (address)
               (for-each
                (lambda (protocol)
                  (check (string? (certificate-from address root protocol "-servername" "one.test"
                                                     "-verify_hostname" "one.test"))
                         => #t))
                ["-tls1_2" "-tls1_3"])))))))
    (test-case "a client that names no one gets a certificate for the address"
      (call-with-authority
       (lambda (dir root key)
         (call-with-server (make-issuing-ssl-context root key)
           (lambda (address)
             (check (string? (certificate-from address root "-noservername" "-verify_ip" "127.0.0.1")) => #t)
             (check (certificate-from address root "-noservername" "-verify_ip" "127.0.0.2") => #f))))))
    (test-case "the certificate is a server's, for a week"
      (call-with-authority
       (lambda (dir root key)
         (call-with-server (make-issuing-ssl-context root key)
           (lambda (address)
             (let (path (path-expand "leaf.crt" dir))
               (call-with-output-file path
                 (cut display (string-append (certificate-for address root "one.test")
                                             "-----END CERTIFICATE-----\n") <>))
               (let-values (((text status) (openssl "x509" "-in" path "-noout" "-text")))
                 (check status => 0)
                 (for-each (lambda (part) (check (and (string-contains text part) part) => part))
                           ["secp384r1" "ecdsa-with-SHA384" "CA:FALSE" "TLS Web Server Authentication" "Digital Signature" "DNS:one.test"]))
               (let-values (((_ status) (openssl "x509" "-in" path "-noout" "-checkend" "600000")))
                 (check status => 0))
               (let-values (((_ status) (openssl "x509" "-in" path "-noout" "-checkend" "610000")))
                 (check status => 1))
               (let-values (((_ status) (openssl "verify" "-x509_strict" "-purpose" "sslserver"
                                                 "-CAfile" root path)))
                 (check status => 0))))))))
    (test-case "a name that is not one gets no certificate"
      (call-with-authority
       (lambda (dir root key)
         (call-with-server (make-issuing-ssl-context root key)
           (lambda (address)
             (for-each
              (lambda (name)
                (check (certificate-from address root "-servername" name) => #f))
              ["a..test" ".test" "*.test" "a b.test" "-a.test" "a-.test" "a.test/x"
               (string-append (make-string 64 #\a) ".test")])
             ;; and the next client is served
             (check (string? (certificate-for address root "a_b.x-y.test")) => #t))))))
    (test-case "a name with a certificate of its own keeps it"
      (call-with-authority
       (lambda (dir root key)
         (let ((cert (path-expand "own.pem" dir)) (own-key (path-expand "own.key" dir))
               (context (make-issuing-ssl-context root key)))
           (openssl "req" "-x509" "-newkey" "ec" "-pkeyopt" "ec_paramgen_curve:P-256" "-nodes"
                    "-keyout" own-key "-out" cert "-days" "1" "-subj" "/CN=own.test"
                    "-addext" "subjectAltName=DNS:own.test")
           (ssl-context-add-server-name! context "own.test" (make-server-ssl-context cert own-key))
           (call-with-server context
             (lambda (address)
               (check (string? (certificate-for address cert "own.test")) => #t)
               (check (certificate-for address root "own.test") => #f)
               (check (string? (certificate-for address root "other.test")) => #t)))))))
    (test-case "however many names are asked for, the last 256 are kept"
      (call-with-authority
       (lambda (dir root key)
         (call-with-server (make-issuing-ssl-context root key)
           (lambda (address)
             (let* ((first (certificate-for address root "first.test"))
                    (second (certificate-for address root "second.test"))
                    (ask (lambda (from to)
                           (let loop ((i from))
                             (when (fx< i to)
                               (ask-for address (string-append "n" (number->string i) ".test"))
                               (loop (fx1+ i)))))))
               (ask 0 200)
               (check (certificate-for address root "first.test") => first)
               ;; second is now the one unused the longest, and with 54 more there are 256
               (ask 200 254)
               (check (certificate-for address root "first.test") => first)
               (ask 254 300)
               (check (certificate-for address root "first.test") => first)
               (check (equal? (certificate-for address root "second.test") second) => #f)))))))
    (test-case "the authority's files: the key its owner's alone, and neither ever replaced"
      (call-with-authority
       (lambda (dir root key)
         (check (bitwise-and (file-info-mode (file-info key)) #o777) => #o600)
         (let ((root-text (read-file-string root)) (key-text (read-file-string key)))
           (check-exception (make-certificate-authority! root key) io-error?)
           (check-exception (make-certificate-authority! (path-expand "new.crt" dir) key) io-error?)
           (check (file-exists? (path-expand "new.crt" dir)) => #f)
           ;; a certificate that can't be written leaves no key behind
           (check-exception (make-certificate-authority! root (path-expand "new.key" dir)) io-error?)
           (check (file-exists? (path-expand "new.key" dir)) => #f)
           (check (read-file-string root) => root-text)
           (check (read-file-string key) => key-text))
         (let-values (((text status) (openssl "x509" "-in" root "-noout" "-text")))
           (check status => 0)
           (for-each (lambda (part) (check (and (string-contains text part) part) => part))
                     ["secp384r1" "ecdsa-with-SHA384" "CA:TRUE, pathlen:0" "Certificate Sign" "Gerbil local authority"])))))
    (test-case "the issuer refuses authorities outside their validity interval"
      (call-with-authority
       (lambda (dir root key)
         ;; Use openssl ca for explicit validity dates on OpenSSL 3.0.
         (def (file name) (path-expand name dir))
         (def (check-dates name start end message)
           (invoke "openssl" ["req" "-new" "-key" key "-subj" (string-append "/CN=" name)
                              "-out" (file "request")])
           (invoke "openssl" ["ca" "-batch" "-selfsign" "-config" (file "ca.conf")
                              "-keyfile" key "-outdir" dir "-in" (file "request")
                              "-startdate" start "-enddate" end "-out" (file name)]
                   stderr-redirection: #t)
           (let (err (io-error-message (cut make-issuing-ssl-context (file name) key)))
             (check (and err (string-contains err message) message) => message)))
         (call-with-output-file (file "index") void)
         (call-with-output-file (file "serial") (cut display "01\n" <>))
         (call-with-output-file (file "ca.conf")
           (cut display (string-append "[ca]\ndefault_ca = test\n[test]\n"
                                       "database = " (file "index") "\nserial = " (file "serial") "\n"
                                       "default_md = sha384\npolicy = names\nx509_extensions = root\n"
                                       "[names]\ncommonName = supplied\n"
                                       "[root]\nbasicConstraints = critical,CA:TRUE\n") <>))
         (check-dates "future" "20980101000000Z" "20990101000000Z" "not yet valid")
         (check-dates "expired" "20200101000000Z" "20210101000000Z" "expired"))))
    (test-case "an authority that can't be used is refused as the context is made"
      (call-with-authority
       (lambda (dir root key)
         (let ((other (path-expand "other.crt" dir)) (other-key (path-expand "other.key" dir))
               (leaf (path-expand "leaf.crt" dir)) (leaf-key (path-expand "leaf.key" dir))
               (refused (lambda (root key part)
                          (let (message (io-error-message (cut make-issuing-ssl-context root key)))
                            (check (and message (string-contains message part) part) => part)))))
           (make-certificate-authority! other other-key)
           (refused root other-key "is not its certificate's")
           (refused (path-expand "none.crt" dir) key "cannot read the authority's certificate")
           (refused root (path-expand "none.key" dir) "cannot read the authority's key")
           (refused key key "cannot read the authority's certificate")
           (openssl "req" "-x509" "-newkey" "ec" "-pkeyopt" "ec_paramgen_curve:P-256" "-nodes"
                    "-keyout" leaf-key "-out" leaf "-days" "1" "-subj" "/CN=leaf"
                    "-addext" "basicConstraints=critical,CA:FALSE")
           (refused leaf leaf-key "not an authority's certificate")))))))
