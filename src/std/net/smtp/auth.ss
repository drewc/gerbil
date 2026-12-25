;;; -*- Gerbil -*-
;;; © gerbil contributors
;;; SMTP authentication (RFC 4954)
(import :std/error
        :std/io
        :std/crypto/hmac
        :std/encoding/base64
        :std/encoding/hex
        :std/net/ssl
        ./interface
        ./session)
(export smtp-authenticate)

;; The strongest first. PLAIN and LOGIN show the password to whoever can read
;; the connection.
(def supported-mechanisms '("CRAM-MD5" "PLAIN" "LOGIN"))

(def (smtp-authenticate (smtp : SMTP)
                        (user : :string)
                        (password : :string)
                        mechanism: (mechanism :? :string := #f)
                        plaintext: (plaintext? : :boolean := #f))
  => (List :string)
  ;; PLAIN separates its fields with NUL. Never name the value in the error.
  (when (or (string-index user #\nul) (string-index password #\nul))
    (raise-bad-argument smtp-authenticate "SMTP credentials without NUL" user))
  (let* ((offered (offered-mechanisms smtp))
         (secure? (or plaintext? (is-TLS? (smtp.socket))))
         (usable
          (filter (lambda (name)
                    (and (member name offered)
                         (or (not mechanism) (string-ci=? name mechanism))))
                  supported-mechanisms))
         (chosen
          (find (lambda (name) (or secure? (equal? name "CRAM-MD5"))) usable)))
    (cond
     ((not chosen)
      (raise-io-error smtp-authenticate
                      (if (null? usable)
                        "SMTP server offers no supported authentication mechanism"
                        "Refusing to send a password without TLS")
                      offered))
     ((equal? chosen "CRAM-MD5") (authenticate-cram-md5 smtp user password))
     ((equal? chosen "PLAIN") (authenticate-plain smtp user password))
     (else (authenticate-login smtp user password)))))

(def (offered-mechanisms (smtp : SMTP))
  => (List :string)
  (let loop ((rest (smtp.keywords)) (result []))
    (match rest
      ([] result)
      ([line . rest]
       (match (string-split (string-upcase line) #\space)
         (["AUTH" . names] (loop rest (append result names)))
         (else (loop rest result)))))))

(def (authenticate-plain (smtp : SMTP) (user : :string) (password : :string))
  => (List :string)
  (exchange smtp
            (string-append "AUTH PLAIN "
                           (encode (string-append "\0" user "\0" password)))
            "235"))

(def (authenticate-login (smtp : SMTP) (user : :string) (password : :string))
  => (List :string)
  (exchange smtp "AUTH LOGIN" "334")
  (exchange smtp (encode user) "334")
  (exchange smtp (encode password) "235"))

;; RFC 2195
(def (authenticate-cram-md5 (smtp : SMTP) (user : :string) (password : :string))
  => (List :string)
  (let* ((line (car (exchange smtp "AUTH CRAM-MD5" "334")))
         (challenge (base64-substring->u8vector line 4 (string-length line)))
         (digest (hmac-md5 (string->utf8 password) challenge)))
    (exchange smtp (encode (string-append user " " (hex-encode digest))) "235")))

(def (exchange (smtp : SMTP) (line : :string) (code : :string))
  => (List :string)
  (smtp.send-command line)
  (let (reply (smtp.read-lines))
    ;; A 334 leaves the server waiting for a response, even if the mechanism
    ;; expected a final status. Validate LOGIN prompts as well as CRAM-MD5.
    (when (and (pair? reply) (string-prefix? "334" (car reply)))
      (unless (and (equal? code "334")
                   (null? (cdr reply))
                   (string-prefix? "334 " (car reply))
                   (base64-decoded-length (car reply) 4))
        (cancel-authentication! smtp)
        (raise-io-error smtp-authenticate "Invalid SMTP authentication challenge")))
    (smtp-expect reply code)))

;; RFC 4954 section 4. Consume the cancellation reply before reusing the
;; connection. If the exchange cannot be ended, close the session.
(def (cancel-authentication! (smtp : SMTP))
  => :void
  (try
   (smtp.send-command "*")
   (smtp-expect (smtp.read-lines) "501")
   (catch (e)
     (ignore-errors (smtp.close))
     (raise e))))

(def (encode (text : :string))
  => :string
  (base64-encode (string->utf8 text)))
