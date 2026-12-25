(import :std/test
        :std/io
        ./cipher
        ./random)
(export cipher-test)

(def plaintext
  "the quick brown fox jumped over the fence")

(defrule (encrypt-decrypt cipher plaintext)
  (let* ((c (cipher))
         (plain-bytes (string->utf8 plaintext))
         (key (random-bytes (cipher-key-length c)))
         (iv  (random-bytes (cipher-iv-length  c))))
    (check (decrypt (cipher) key iv (encrypt c key iv plain-bytes))
           => plain-bytes)))

(defrule (io-encrypt-decrypt cipher plaintext)
  (let* ((c (cipher))
         (plain-bytes (string->utf8 plaintext))
         (key (random-bytes (cipher-key-length c)))
         (iv  (random-bytes (cipher-iv-length  c))))
    (let ((r (open-buffered-reader plain-bytes))
          (w (open-buffered-writer #f)))
      (io-encrypt! r w c key iv)
      (let* ((b (get-memory-output-u8vector w))
             (r (open-buffered-reader b))
             (w (open-buffered-writer #f)))
        (io-decrypt! r w (cipher) key iv)
        (let (b (get-memory-output-u8vector w))
          (check-equal? b plain-bytes))))))

(def cipher-test
  (test-suite "cipher"
    (test-case "encrypt-decrypt"
      (encrypt-decrypt Cipher::aes-128-cfb plaintext)
      (encrypt-decrypt Cipher::aes-192-cfb plaintext)
      (encrypt-decrypt Cipher::aes-256-cfb plaintext)
      )
    (test-case "output capacity is checked before native cipher writes"
      (let* ((key (make-u8vector 16 0))
             (iv (make-u8vector 16 0))
             (plain (make-u8vector 16 42))
             (encrypted (encrypt (Cipher::aes-128-cbc) key iv plain)))
        (for-each
         (lambda (decrypt?)
           (let* ((cipher (Cipher::aes-128-cbc))
                  (input (if decrypt? encrypted plain))
                  (init! (if decrypt? decrypt-init! encrypt-init!))
                  (update! (if decrypt? decrypt-update! encrypt-update!))
                  (final! (if decrypt? decrypt-final! encrypt-final!))
                  (required (+ (u8vector-length input) (if decrypt? 16 15)))
                  (short (make-u8vector required 165))
                  (output (make-u8vector (+ required 32) 0)))
             (init! cipher key iv)
             ;; Nonzero offset leaves one byte less than required.
             (check-exception (update! cipher short 1 input) error?)
             (check short => (make-u8vector required 165))
             ;; Rejection must not mutate the cipher's buffered state either.
             (let ((n (update! cipher output 0 input))
                   (tail (make-u8vector 16 165)))
               (check-exception (final! cipher tail 1) error?)
               (check tail => (make-u8vector 16 165))
               (let (end (+ n (final! cipher output n)))
                 (check (subu8vector output 0 end) => (if decrypt? plain encrypted))))))
         '(#f #t))))
    (test-case "stream cipher updates accept exact output capacity"
      (let* ((cipher (Cipher::aes-128-ctr))
             (key (make-u8vector 16 0))
             (iv (make-u8vector 16 0))
             (input (make-u8vector 16 42))
             (output (make-u8vector 16)))
        (encrypt-init! cipher key iv)
        (check (encrypt-update! cipher output 0 input) => 16)
        (check (encrypt-final! cipher (make-u8vector 1)) => 0)))
    (test-case "empty input"
      (encrypt-decrypt Cipher::aes-128-cbc "")
      (encrypt-decrypt Cipher::aes-128-ctr "")
      (io-encrypt-decrypt Cipher::aes-128-cbc "")
      (let* ((cipher (Cipher::aes-128-ctr))
             (key (random-bytes 16))
             (iv (random-bytes 16)))
        (encrypt-init! cipher key iv)
        (check (encrypt-update! cipher (make-u8vector 16) 0 (u8vector 1 2 3) 3) => 0)))
    (test-case "io"
      (io-encrypt-decrypt Cipher::aes-128-cfb plaintext)
      (io-encrypt-decrypt Cipher::aes-192-cfb plaintext)
      (io-encrypt-decrypt Cipher::aes-256-cfb plaintext)
      )))
