;;; -*- Gerbil -*-
;;; © vyzo
;;; SSL errors
(export #t)
(import :std/error
        :std/os/error
        ./libssl)
(cond-expand
  (,(compilation-target? C)
   (import (only-in :std/ffi raise-allocation-error)
           :std/crypto/libcrypto))
  (,(compilation-target? js)
   (import (only-in :std/crypto/evp raise-allocation-error))))

(defrule (with-ssl-result (proc arg ...))
  (let (result (proc arg ...))
    (cond
     ((fixnum? result)
      (if (fx> result 0)
        (void)
        (raise-ssl-error proc result)))
     ((char? result) result)
     (else
      (raise-ssl-error proc result)))))

(deferror-class (SSLError IOError) () ssl-error?)
(deferror-class (SSLHandshakeError SSLError) ())

;; Negotiation failure is a stage distinction, not proof of peer fault. Keep
;; the native result (including SSL_get_error and the error queue code) intact.
(defraise/context (raise-ssl-handshake-error where result)
  (SSLHandshakeError "SSL handshake failed" irritants: [result]))

(def (ssl-local-error? (result : :t))
  => :boolean
  (match result
    ;; Recognize the allocation-failure sentinel from older native bindings.
    (#f #t)
    ([_ code last] (SSL_error_is_local code last))
    (else #f)))

;; Whether an SSLError is the other end's going: a system call failed because the connection was reset or closed, which a
;; plain socket reports as an OSError with EPIPE or ECONNRESET. OpenSSL gives the errno with its flag for system errors.
(def (ssl-connection-lost? e)
  => :boolean
  (and (SSLError? e)
       (match (Error-irritants e)
         ([_ _ [_ 5 (? exact-integer? last)]]   ; SSL_ERROR_SYSCALL
          (and (memv (- last #x80000000) [EPIPE ECONNRESET]) #t))
         (else #f))))

(defrule (raise-ssl-error where result)
  (let (errstr
        (match result
          (#f (raise-allocation-error where 'SSL-error-result))
          ((? fixnum? result)
           (ERR_error_string result))
          ([_ _ last]
           (ERR_error_string last))
          (else "unknown error")))
    (raise (SSLError "SSL error" irritants: ['where errstr result] where: (exception-context where)))))
