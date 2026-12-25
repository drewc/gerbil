;;; -*- Gerbil -*-
;;; © vyzo
;;; libcrypto digests
(import :std/error
        :std/io
        :std/io/bio/cache
        ./error)
(cond-expand
  (,(compilation-target? C)
   (import :std/ffi
           ./libcrypto))
  (,(compilation-target? js)
   (import ./evp)))
(export #t)

(defstruct Cipher
  ((type :- :foreign)  ; EVP_CIPHER?
   (ctx  :- :foreign)) ; EVP_CIPHER_CTX?
  constructor: :init!
  transparent: #f)

(defmethod {:init! Cipher}
  (lambda (self (type :~ EVP_CIPHER? :- :foreign))
    (let (ctx (check-pointer Cipher:::init! (EVP_CIPHER_CTX_create)))
      (set! self.type type)
      (set! self.ctx ctx))))

(def (cipher-name cipher)
  => :string
  (: (cond
      ((Cipher? cipher)
       (EVP_CIPHER_name (Cipher-type cipher)))
      ((EVP_CIPHER? cipher)
       (EVP_CIPHER_name cipher))
      (else
       (raise-bad-argument cipher-name "cipher or cipher context" cipher)))
     :string))

(def (cipher-block-size cipher)
  => :fixnum
  (: (cond
      ((Cipher? cipher)
       (EVP_CIPHER_block_size (Cipher-type cipher)))
      ((EVP_CIPHER? cipher)
       (EVP_CIPHER_block_size cipher))
      (else
       (raise-bad-argument cipher-block-size "cipher or cipher context" cipher)))
     :fixnum))

(def (cipher-key-length cipher)
  => :fixnum
  (: (cond
      ((Cipher? cipher)
       (EVP_CIPHER_key_length (Cipher-type cipher)))
      ((EVP_CIPHER? cipher)
       (EVP_CIPHER_key_length cipher))
      (else
       (raise-bad-argument cipher-key-length "cipher or cipher context" cipher)))
     :fixnum))

(def (cipher-iv-length cipher)
  => :fixnum
  (: (cond
      ((Cipher? cipher)
       (EVP_CIPHER_iv_length (Cipher-type cipher)))
      ((EVP_CIPHER? cipher)
       (EVP_CIPHER_iv_length cipher))
      (else
       (raise-bad-argument cipher-iv-length "cipher or cipher context" cipher)))
     :fixnum))

(def (cipher-copy (cipher : Cipher))
  => Cipher
  (let* ((ctx (cipher-context cipher))
         (copy (make-instance (object-class cipher)) :- Cipher))
    (with-libcrypto-error cipher-copy
      (EVP_CIPHER_CTX_copy (Cipher-ctx copy) ctx))
    copy))

(def (cipher-context (cipher : Cipher))
  => :foreign
  (cond
   ((Cipher-ctx cipher))
   (else
    (raise-contract-violation cipher-context "finalized context" cipher))))

(def (check-cipher-key+iv-length! (cipher : Cipher)
                                  (key    : :u8vector)
                                  (iv     : :u8vector))
  => :void
  (unless (fx= (cipher-key-length cipher)
               (u8vector-length key))
    (raise-bad-argument check-cipher-key+iv-length!  "key length mismatch" cipher key))
  (unless (fx= (cipher-iv-length cipher)
               (u8vector-length iv))
    (raise-bad-argument check-cipher-key+iv-length! "iv length mismatch" cipher iv)))

(defrule (cipher-init! cipher key iv EVP-init)
  (begin
    (check-cipher-key+iv-length! cipher key iv)
    (with-libcrypto-error cipher-init!
      (EVP-init (cipher-context cipher) (Cipher-type cipher) key iv))))

;; Reject undersized output before OpenSSL can write through a raw pointer.
;; Required sizes use generic arithmetic so validation cannot overflow.
(def (check-cipher-output! (out : :u8vector)
                           (start : :fixnum)
                           (required : :integer))
  => :void
  (unless (<= required (- (u8vector-length out) start))
    (raise-bad-argument check-cipher-output! "insufficient cipher output capacity"
                        required: required available: (- (u8vector-length out) start))))

(defrule (cipher-update! cipher
                         out out-start
                         in in-start in-end
                         EVP-update)
  (: (with-libcrypto-error cipher-update!
       (EVP-update (cipher-context cipher)
                   out out-start
                   in in-start in-end)
       (? (not negative?)))
     :fixnum))

(defrule (cipher-final! cipher out out-start EVP-final)
  (: (let* ((_ (check-cipher-output! out out-start (cipher-block-size cipher)))
            (ctx (cipher-context cipher))
            (result
             (with-libcrypto-error cipher-final!
               (EVP-final ctx out out-start)
               (? (not negative?)))))
       (set! (Cipher-ctx cipher) #f)
       (foreign-release! ctx)
       result)
     :fixnum))

(def (encrypt-init! (cipher   : Cipher)
                    (key      : :u8vector)
                    (iv       : :u8vector))
  => :void
  (cipher-init! cipher key iv
                EVP_EncryptInit))

(def (encrypt-update! (cipher     : Cipher)
                      (out        : :u8vector)
                      (out-start  :~ (in-range? 0 (u8vector-length out))
                                  :- :fixnum)
                      (in         : :u8vector)
                      (in-start   :~ (in-range-inclusive? 0 (u8vector-length in))
                                  :- :fixnum := 0)
                      (in-end     :~ (in-range-inclusive? in-start (u8vector-length in))
                                  :- :fixnum := (u8vector-length in)))
  => :fixnum
  ;; EVP encryption needs input length + block size - 1 bytes.
  (check-cipher-output! out out-start
                        (+ (- in-end in-start) (- (cipher-block-size cipher) 1)))
  (cipher-update! cipher out out-start in in-start in-end
                  EVP_EncryptUpdate))

(def (encrypt-final! (cipher     : Cipher)
                     (out        : :u8vector)
                     (out-start  :~ (in-range? 0 (u8vector-length out))
                                 :- :fixnum := 0))
  => :fixnum
  (cipher-final! cipher out out-start
                 EVP_EncryptFinal))

(def (decrypt-init! (cipher   : Cipher)
                    (key      : :u8vector)
                    (iv       : :u8vector))
  => :void
  (cipher-init! cipher key iv
                EVP_DecryptInit))

(def (decrypt-update! (cipher     : Cipher)
                      (out        : :u8vector)
                      (out-start  :~ (in-range? 0 (u8vector-length out))
                                  :- :fixnum)
                      (in         : :u8vector)
                      (in-start   :~ (in-range-inclusive? 0 (u8vector-length in))
                                  :- :fixnum := 0)
                      (in-end     :~ (in-range-inclusive? in-start (u8vector-length in))
                                  :- :fixnum := (u8vector-length in)))
  => :fixnum
  ;; Decryption may also emit a buffered block; stream ciphers need only n.
  (let (block-size (cipher-block-size cipher))
    (check-cipher-output! out out-start
                          (+ (- in-end in-start) (if (fx= block-size 1) 0 block-size))))
  (cipher-update! cipher out out-start in in-start in-end
                  EVP_DecryptUpdate))

(def (decrypt-final! (cipher     : Cipher)
                     (out        : :u8vector)
                     (out-start  :~ (in-range? 0 (u8vector-length out))
                                 :- :fixnum := 0))
  => :fixnum
  (cipher-final! cipher out out-start
                 EVP_DecryptFinal))

;;; AEAD: additional authenticated data and authentication tags
(cond-expand
  (,(compilation-target? C)
   (def (check-aead-cipher! where (cipher : Cipher))
     => :void
     (unless (EVP_CIPHER_aead? (Cipher-type cipher))
       (raise-bad-argument where "AEAD cipher (GCM)" cipher)))

   (def (check-aead-tag-length! where (len : :fixnum))
     => :void
     (unless (and (fx<= 12 len) (fx<= len 16))
       (raise-bad-argument where "tag length between 12 and 16" len)))

   (def (cipher-release! (cipher : Cipher))
     => :void
     (let (ctx (cipher-context cipher))
       (set! (Cipher-ctx cipher) #f)
       (foreign-release! ctx)))

   ;; Feed additional authenticated data after init and before any update.
   (def (cipher-aad! (cipher    : Cipher)
                     (in        : :u8vector)
                     (in-start  :~ (in-range? 0 (u8vector-length in))
                                :- :fixnum := 0)
                     (in-end    :~ (in-range-inclusive? in-start (u8vector-length in))
                                :- :fixnum := (u8vector-length in)))
     => :void
     (check-aead-cipher! cipher-aad! cipher)
     (with-libcrypto-error cipher-aad!
       (EVP_CipherUpdateAAD (cipher-context cipher) in in-start in-end)
       (? (not negative?)))
     (void))

   ;; Finalize an AEAD encryption; returns the output length and the tag.
   (def (aead-encrypt-final! (cipher     : Cipher)
                             (out        : :u8vector)
                             (out-start  :~ (in-range? 0 (u8vector-length out))
                                         :- :fixnum := 0)
                             (tag-length : :fixnum := 16))
     (check-aead-cipher! aead-encrypt-final! cipher)
     (check-aead-tag-length! aead-encrypt-final! tag-length)
     (check-cipher-output! out out-start (cipher-block-size cipher))
     (let* ((ctx (cipher-context cipher))
            (result
             (with-libcrypto-error aead-encrypt-final!
               (EVP_EncryptFinal ctx out out-start)
               (? (not negative?))))
            (tag (make-u8vector tag-length)))
       (with-libcrypto-error aead-encrypt-final!
         (EVP_CIPHER_CTX_get_tag ctx tag))
       (cipher-release! cipher)
       (values result tag)))

   ;; Finalize an AEAD decryption, checking the tag; returns the output length.
   ;; Output from earlier updates is unauthenticated until this returns.
   (def (aead-decrypt-final! (cipher     : Cipher)
                             (tag        : :u8vector)
                             (out        : :u8vector)
                             (out-start  :~ (in-range? 0 (u8vector-length out))
                                         :- :fixnum := 0)
                             (tag-length : :fixnum := 16))
     => :fixnum
     (check-aead-cipher! aead-decrypt-final! cipher)
     (check-aead-tag-length! aead-decrypt-final! tag-length)
     (unless (= (u8vector-length tag) tag-length)
       (raise-bad-argument aead-decrypt-final! "expected tag length" (u8vector-length tag)))
     (check-cipher-output! out out-start (cipher-block-size cipher))
     (let (ctx (cipher-context cipher))
       (with-libcrypto-error aead-decrypt-final!
         (EVP_CIPHER_CTX_set_tag ctx tag))
       (let (result (EVP_DecryptFinal ctx out out-start))
         (cipher-release! cipher)
         (if (fx< result 0)
           (error "AEAD authentication failed" cipher)
           (: result :fixnum)))))

   (def (check-aad where aad)
     => :void
     (unless (or (not aad) (u8vector? aad))
       (raise-bad-argument where "u8vector or #f" aad)))

   ;; Encrypt with an AEAD cipher; returns the ciphertext and the tag.
   (def (aead-encrypt (cipher : Cipher)
                      (key    : :u8vector)
                      (iv     : :u8vector)
                      (in     : :u8vector)
                      aad: (aad #f)
                      tag-length: (tag-length : :fixnum := 16))
     (check-aead-cipher! aead-encrypt cipher)
     (check-aad aead-encrypt aad)
     (encrypt-init! cipher key iv)
     (when aad (cipher-aad! cipher aad))
     (let* ((len (u8vector-length in))
            (buflen (fx+ len (fx* 2 (cipher-block-size cipher))))
            (buf (make-u8vector buflen))
            (ulen (if (fx= len 0) 0 (encrypt-update! cipher buf 0 in 0 len))))
       (let ((values flen tag) (aead-encrypt-final! cipher buf ulen tag-length))
         (let (olen (fx+ ulen flen))
           (when (fx< olen buflen)
             (u8vector-shrink! buf olen))
           (values buf tag)))))

   ;; Decrypt and authenticate with an AEAD cipher; returns the plaintext,
   ;; or raises an error when the tag or the data does not authenticate.
   (def (aead-decrypt (cipher : Cipher)
                      (key    : :u8vector)
                      (iv     : :u8vector)
                      (in     : :u8vector)
                      (tag    : :u8vector)
                      aad: (aad #f)
                      tag-length: (tag-length : :fixnum := 16))
     => :u8vector
     (check-aead-cipher! aead-decrypt cipher)
     (check-aad aead-decrypt aad)
     (decrypt-init! cipher key iv)
     (when aad (cipher-aad! cipher aad))
     (let* ((len (u8vector-length in))
            (buflen (fx+ len (fx* 2 (cipher-block-size cipher))))
            (buf (make-u8vector buflen))
            (ulen (if (fx= len 0) 0 (decrypt-update! cipher buf 0 in 0 len)))
            (flen (aead-decrypt-final! cipher tag buf ulen tag-length))
            (olen (fx+ ulen flen)))
       (when (fx< olen buflen)
         (u8vector-shrink! buf olen))
       buf)))
  (else))

(defrule (do-cipher! cipher key iv
                     bytes start end
                     cipher-init!
                     cipher-update!
                     cipher-final!)
   (let* ((len (fx- end start))
          (buflen (fx+ len (fx* 2 (cipher-block-size cipher))))
          (buf (make-u8vector buflen)))
     (cipher-init! cipher key iv)
     (let* ((ulen (cipher-update! cipher buf 0 bytes start end))
            (flen (cipher-final! cipher buf ulen))
            (olen (fx+ ulen flen)))
       (when (fx< olen buflen)
         (u8vector-shrink! buf olen))
       buf)))

(def (encrypt (cipher : Cipher)
              (key    : :u8vector)
              (iv     : :u8vector)
              (in     : :u8vector))
  => :u8vector
  (do-cipher! cipher key iv in 0 (u8vector-length in)
              encrypt-init!
              encrypt-update!
              encrypt-final!))

(def (decrypt (cipher : Cipher)
              (key    : :u8vector)
              (iv     : :u8vector)
              (in     : :u8vector))
  => :u8vector
  (do-cipher! cipher key iv in 0 (u8vector-length in)
              decrypt-init!
              decrypt-update!
              decrypt-final!))

(defrule (do-cipher-io! reader writer
                        cipher key iv
                        cipher-init!
                        cipher-update!
                        cipher-final!)
  (begin
    (cipher-init! cipher key iv)
    (let ((input-buffer  (buffer-cache.get default-buffer-size))
          (output-buffer (buffer-cache.get default-buffer-size))
          (buffer-end    (fx- default-buffer-size (fx* 2 (cipher-block-size cipher)))))
      (let loop ((count 0 :- :fixnum))
        => :fixnum
        (let (rd (Reader-read reader input-buffer 0 buffer-end))
          (if (fx= rd 0)
            (let (wr (cipher-final! cipher output-buffer 0))
              (Writer-write writer output-buffer 0 wr)
              (buffer-cache.put! input-buffer)
              (buffer-cache.put! output-buffer)
              (fx+ count wr))
            (let (wr (cipher-update! cipher
                                     output-buffer 0
                                     input-buffer 0 rd))
              (Writer-write writer output-buffer 0 wr)
              (loop (fx+ count wr)))))))))

(def (io-encrypt! (reader : Reader)
                  (writer : Writer)
                  (cipher : Cipher)
                  (key    : :u8vector)
                  (iv     : :u8vector))
  => :fixnum
  (do-cipher-io! reader writer
                 cipher key iv
                 encrypt-init!
                 encrypt-update!
                 encrypt-final!))

(def (io-decrypt! (reader : Reader)
                  (writer : Writer)
                  (cipher : Cipher)
                  (key    : :u8vector)
                  (iv     : :u8vector))
  => :fixnum
  (do-cipher-io! reader writer
                 cipher key iv
                 decrypt-init!
                 decrypt-update!
                 decrypt-final!))

(defsyntax-case defcipher ()
  ((_ name len mode)
   (let ((len  (stx-e #'len))
         (mode (stx-e #'mode)))
     (with-syntax ((evp-cipher
                    (cond
                     (len (stx-identifier #'name "EVP_" #'name "_" len "_" mode))
                     (mode (stx-identifier #'name "EVP_" #'name "_" mode))
                     (else
                      (stx-identifier #'name "EVP_" #'name))))
                   (klass
                    (cond
                     (len (stx-identifier #'name "Cipher::" #'name "-" len "-" mode))
                     (mode (stx-identifier #'name "Cipher::" #'name "-" mode))
                     (else
                      (stx-identifier #'name "Cipher::" #'name)))))
       (with-identifier (::init! ,::init!)
         #'(begin
             (defstruct (klass Cipher) ())
             (defmethod {:init! klass}
               (lambda (self)
                 (let* ((type (evp-cipher))
                        (ctx (check-pointer Cipher:::init! (EVP_CIPHER_CTX_create))))
                   (set! (Cipher-type self) type)
                   (set! (Cipher-ctx self) ctx))))))))))

(defrules defcipher* ()
  ((_ name len (mode ...))
   (begin (defcipher name len mode) ...))
  ((_ name (mode ...))
   (begin (defcipher name #f mode) ...))
  ((_ name)
   (defcipher name #f #f)))

(cond-expand
  (,(compilation-target? C)
   (defcipher* aes 128 (ecb cbc cfb ofb ctr ccm gcm xts))
   (defcipher* aes 192 (ecb cbc cfb ofb ctr ccm gcm))
   (defcipher* aes 256 (ecb cbc cfb ofb ctr ccm gcm xts))
   (defcipher* camellia 128 (ecb cbc cfb ofb))
   (defcipher* camellia 192 (ecb cbc cfb ofb))
   (defcipher* camellia 256 (ecb cbc cfb ofb))
   (defcipher* cast5 (ecb cbc cfb ofb))
   (defcipher* bf (ecb cbc cfb ofb))
   (defcipher* rc4))
  (,(compilation-target? js)
   (defcipher* aes 128 (ecb cbc cfb ofb ctr))
   (defcipher* aes 192 (ecb cbc cfb ofb ctr))
   (defcipher* aes 256 (ecb cbc cfb ofb ctr))))
