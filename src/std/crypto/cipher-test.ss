(import :std/test
        :std/io
        :std/encoding/hex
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

;; GCM test vectors from McGrew and Viega, "The Galois/Counter Mode of
;; Operation": test cases 2, 4 and 16.
(def gcm-vectors
  [[make-Cipher::aes-128-gcm
    "00000000000000000000000000000000" "000000000000000000000000" #f
    "00000000000000000000000000000000"
    "0388dace60b6a392f328c2b971b2fe78" "ab6e47d42cec13bdf53a67b21257bddf"]
   [make-Cipher::aes-128-gcm
    "feffe9928665731c6d6a8f9467308308" "cafebabefacedbaddecaf888"
    "feedfacedeadbeeffeedfacedeadbeefabaddad2"
    "d9313225f88406e5a55909c5aff5269a86a7a9531534f7da2e4c303d8a318a721c3c0c95956809532fcf0e2449a6b525b16aedf5aa0de657ba637b39"
    "42831ec2217774244b7221b784d0d49ce3aa212f2c02a4e035c17e2329aca12e21d514b25466931c7d8f6a5aac84aa051ba30b396a0aac973d58e091"
    "5bc94fbc3221a5db94fae95ae7121a47"]
   [make-Cipher::aes-256-gcm
    "feffe9928665731c6d6a8f9467308308feffe9928665731c6d6a8f9467308308"
    "cafebabefacedbaddecaf888"
    "feedfacedeadbeeffeedfacedeadbeefabaddad2"
    "d9313225f88406e5a55909c5aff5269a86a7a9531534f7da2e4c303d8a318a721c3c0c95956809532fcf0e2449a6b525b16aedf5aa0de657ba637b39"
    "522dc1f099567d07f47f37a32a84427d643a8cdcbfe5c0c97598a2bd2555d1aa8cb08e48590dbb3da7b08b1056828838c5f61e6393ba7a0abcc9f662"
    "76fc6ece0f4e1768cddf8853bb2d551b"]])

(def (check-gcm-vector vector)
  (with ([cipher key iv aad plain ciphertext tag] vector)
    (let ((key (hex-decode key))
          (iv (hex-decode iv))
          (aad (and aad (hex-decode aad)))
          (plain (hex-decode plain)))
      (let ((values out out-tag) (aead-encrypt (cipher) key iv plain aad: aad))
        (check (hex-encode out) => ciphertext)
        (check (hex-encode out-tag) => tag)
        (check (aead-decrypt (cipher) key iv out out-tag aad: aad) => plain)))))

(def (flip-first-bit bytes)
  (let (copy (u8vector-copy bytes))
    (u8vector-set! copy 0 (bitwise-xor (u8vector-ref copy 0) 1))
    copy))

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
    (test-case "AEAD: GCM test vectors"
      (for-each check-gcm-vector gcm-vectors))
    (test-case "AEAD: round trip, short tags and refused forgeries"
      (let* ((key (random-bytes 32))
             (iv (random-bytes 12))
             (aad (string->utf8 "header"))
             (plain (string->utf8 plaintext)))
        (let ((values out tag) (aead-encrypt (Cipher::aes-256-gcm) key iv plain aad: aad))
          (check (u8vector-length tag) => 16)
          (check (aead-decrypt (Cipher::aes-256-gcm) key iv out tag aad: aad) => plain)
          (check-exception (aead-decrypt (Cipher::aes-256-gcm) key iv out (flip-first-bit tag) aad: aad)
                           error?)
          (check-exception (aead-decrypt (Cipher::aes-256-gcm) key iv (flip-first-bit out) tag aad: aad)
                           error?)
          (check-exception (aead-decrypt (Cipher::aes-256-gcm) key iv out tag aad: (flip-first-bit aad))
                           error?)
          (check-exception (aead-decrypt (Cipher::aes-256-gcm) key iv out tag)
                           error?))
        (let* ((key (random-bytes 16))
               ((values out tag) (aead-encrypt (Cipher::aes-128-gcm) key iv plain tag-length: 12)))
          (check (u8vector-length tag) => 12)
          (check (aead-decrypt (Cipher::aes-128-gcm) key iv out tag tag-length: 12) => plain)
          (check-exception (aead-decrypt (Cipher::aes-128-gcm) key iv out tag)
                           contract-violation-error?)
          (check-exception (aead-decrypt (Cipher::aes-128-gcm) key iv out tag tag-length: 13)
                           contract-violation-error?)
          (let ((ctx (Cipher::aes-128-gcm))
                (buf (make-u8vector (+ 1 (u8vector-length out)))))
            (decrypt-init! ctx key iv)
            (let (n (decrypt-update! ctx buf 0 out))
              (check-exception (aead-decrypt-final! ctx tag buf n) contract-violation-error?)
              (check (aead-decrypt-final! ctx tag buf n 12) => 0)
              (check (subu8vector buf 0 n) => plain))))
        (let ((values out tag) (aead-encrypt (Cipher::aes-128-gcm) (u8vector-copy key 0 16) iv (u8vector)))
          (check out => (u8vector))
          (check (aead-decrypt (Cipher::aes-128-gcm) (u8vector-copy key 0 16) iv out tag) => (u8vector)))))
    (test-case "AEAD: non-AEAD ciphers and bad tag lengths are refused"
      (let ((key (random-bytes 16)) (iv (random-bytes 16)))
        (check-exception (aead-encrypt (Cipher::aes-128-cbc) key iv (u8vector 1 2 3))
                         contract-violation-error?))
      (check-exception (aead-encrypt (Cipher::aes-128-gcm) (random-bytes 16) (random-bytes 12)
                                     (u8vector 1) tag-length: 11)
                       contract-violation-error?)
      (check-exception (aead-encrypt (Cipher::aes-128-gcm) (random-bytes 16) (random-bytes 12)
                                     (u8vector 1) tag-length: 17)
                       contract-violation-error?))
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
