;;; © Gerbil contributors
;;; :std/crypto/libcrypto tests for the bindings that OpenSSL 3 deprecates

(import :std/test
        :std/encoding/hex
        ./libcrypto
        ./hmac)
(export libcrypto-test)

;; RFC 4231 test cases 1 and 2, HMAC-SHA-256
(def hmac-vectors
  [[(make-u8vector 20 #x0b) "Hi There"
    "b0344c61d8db38535ca8afceaf0bf12b881dc200c9833da726e9376c2e32cff7"]
   [(string->utf8 "Jefe") "what do ya want for nothing?"
    "5bdcc146bf60754e6a042426089575c75a003f089d2739839dec58b964ec3843"]])

;; HMAC through the incremental context, the message given in two parts
(def (hmac-incremental md key bytes)
  (let ((ctx (HMAC_CTX_new))
        (digest (make-u8vector (EVP_MD_size md)))
        (half (quotient (u8vector-length bytes) 2)))
    (check (HMAC_Init ctx key md) => 1)
    (check (HMAC_Update ctx bytes 0 half) => 1)
    (check (HMAC_Update ctx bytes half (u8vector-length bytes)) => 1)
    (check (HMAC_Final ctx digest) => 1)
    digest))

(def libcrypto-test
  (test-suite "libcrypto"
    (test-case "incremental HMAC matches RFC 4231 and the one-shot HMAC"
      (for-each
        (lambda (vector)
          (let* ((key (car vector))
                 (bytes (string->utf8 (cadr vector)))
                 (expected (caddr vector)))
            (check (hex-encode (hmac-incremental (EVP_sha256) key bytes)) => expected)
            (check (hex-encode (hmac-sha256 key bytes)) => expected)))
        hmac-vectors)
      ;; an empty key and message, and another digest
      (check (hmac-incremental (EVP_sha1) (u8vector) (u8vector))
             => (hmac-sha1 (u8vector) (u8vector))))

    (test-case "a digest context reports its digest"
      (let (ctx (EVP_MD_CTX_new))
        (check (EVP_DigestInit ctx (EVP_sha256)) => 1)
        (check (EVP_MD_type (EVP_MD_CTX_md ctx)) => (EVP_MD_type (EVP_sha256)))))

    (test-case "error codes have no function component"
      (check (ERR_func_error_string 0) => #f))))
