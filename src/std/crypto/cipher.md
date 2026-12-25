# Cipher contexts

## Overview

The cipher module operates on byte vectors, regions of caller-owned
buffers and [I/O streams](../io.md). The context holds the state of a
single operation. Backend support varies by build.

For streamed input, carry the context across successive reads and finish the
operation once the input ends. The read buffer may be reused while the context
retains the state it needs between chunks.

```scheme
(import :std/crypto/cipher)
```

### Inspecting a context

```scheme
(def c (Cipher::aes-256-cbc))
(cipher-key-length c)    ; => 32
(cipher-iv-length c)     ; => 16
(cipher-block-size c)    ; => 16
```

These are byte counts. For a streaming operation initialize once, update
once per nonempty input region and finalize once. Each update returns
the number of bytes produced, which can differ from the input length.
Reserve room in the output vector for the final block. A successful
finalization releases the context.

### Generated constructors

`Cipher::aes-128-cbc`, for example, combines an algorithm, key size and
mode. The C module declares AES with 128, 192 and 256 bits and modes
`ecb`, `cbc`, `cfb`, `ofb`, `ctr`, `ccm` and `gcm`, plus `xts` for 128 and
256. Camellia has the same three sizes and the first four modes. CAST5
and Blowfish use names such as `Cipher::cast5-cbc` and `Cipher::bf-cbc`.
The module also declares `Cipher::rc4`. The JavaScript target declares
the three AES sizes with `ecb`, `cbc` and `ctr`.

These are low-level bindings. [`encrypt`](#encrypt) and
[`decrypt`](#decrypt) don't handle authentication tags, so a GCM
decryption through them fails at finalization. Use the AEAD calls below
for GCM.

### Authenticated encryption

On the C target, the GCM ciphers authenticate the ciphertext and optional
additional data (AAD) with a tag. [`aead-encrypt`](#aead-encrypt) returns the
ciphertext and the tag; [`aead-decrypt`](#aead-decrypt) takes both, with the
same AAD, and raises an error if anything was changed. Never reuse an IV
with the same key. CCM is not supported: it needs the message length before
any data.

The default tag length is 16 bytes. If your protocol specifies a shorter
tag, set the same length on encryption and decryption. Choose a fixed
length of 12 to 16 bytes for each key. The receiver checks the length
against this setting before accepting the tag.

```scheme
(import :std/crypto/cipher :std/encoding/hex)

(def key (make-u8vector 16 0))
(def iv (make-u8vector 12 0))
(def plain (make-u8vector 16 0))

(defvalues (ciphertext tag) (aead-encrypt (Cipher::aes-128-gcm) key iv plain))
(hex-encode ciphertext) ;; => "0388dace60b6a392f328c2b971b2fe78"
(hex-encode tag)        ;; => "ab6e47d42cec13bdf53a67b21257bddf"
(equal? (aead-decrypt (Cipher::aes-128-gcm) key iv ciphertext tag) plain) ;; => #t
```

The incremental form calls [`cipher-aad!`](#cipher-aad) after init and before
any update, then finishes with [`aead-encrypt-final!`](#aead-encrypt-final) or
[`aead-decrypt-final!`](#aead-decrypt-final). Plaintext that updates write
during a decryption is not authenticated until the final call returns.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Cipher`](#cipher), [`Cipher?`](#cipher), [`make-Cipher`](#cipher) | Represent backend state. |
| [`defcipher`](#defcipher), [`defcipher*`](#defcipher) | Generate cipher types. |
| [`aead-decrypt`](#aead-decrypt) | Decrypt and authenticate a byte vector. |
| [`aead-decrypt-final!`](#aead-decrypt-final) | Check the tag and finish decryption. |
| [`aead-encrypt`](#aead-encrypt) | Encrypt a byte vector and return its tag. |
| [`aead-encrypt-final!`](#aead-encrypt-final) | Finish encryption and read the tag. |
| [`check-aad`](#check-aad) | Validate optional AAD. |
| [`check-aead-cipher!`](#check-aead-cipher) | Require an AEAD cipher. |
| [`check-aead-tag-length!`](#check-aead-tag-length) | Validate a tag length. |
| [`check-cipher-key+iv-length!`](#check-cipher-keyiv-length) | Validate input lengths. |
| [`check-cipher-output!`](#check-cipher-output) | Check remaining capacity. |
| [`cipher-aad!`](#cipher-aad) | Add authenticated data. |
| [`cipher-block-size`](#cipher-block-size) | Size a block. |
| [`cipher-context`](#cipher-context) | Borrow a live handle. |
| [`cipher-copy`](#cipher-copy) | Duplicate current state. |
| [`cipher-iv-length`](#cipher-iv-length) | Size the initialization vector. |
| [`cipher-key-length`](#cipher-key-length) | Size the key. |
| [`cipher-name`](#cipher-name) | Read the algorithm name. |
| [`cipher-release!`](#cipher-release) | Release the context. |
| [`decrypt`](#decrypt) | Decrypt a byte vector. |
| [`decrypt-final!`](#decrypt-final) | Finish decryption. |
| [`decrypt-init!`](#decrypt-init) | Initialize decryption. |
| [`decrypt-update!`](#decrypt-update) | Process ciphertext. |
| [`encrypt`](#encrypt) | Encrypt a byte vector. |
| [`encrypt-final!`](#encrypt-final) | Finish encryption. |
| [`encrypt-init!`](#encrypt-init) | Initialize encryption. |
| [`encrypt-update!`](#encrypt-update) | Process plaintext. |
| [`io-decrypt!`](#io-decrypt) | Decrypt from a reader to a writer. |
| [`io-encrypt!`](#io-encrypt) | Encrypt from a reader to a writer. |

## Reference

### Types and templates

#### Cipher

```scheme def
(defstruct Cipher
  ((type :- :foreign)  ; EVP_CIPHER?
   (ctx  :- :foreign)) ; EVP_CIPHER_CTX?
  constructor: :init!
  transparent: #f)
```

```scheme def
(Cipher type)
```

The base constructor accepts a backend cipher descriptor. The generated concrete constructors take no arguments.

### Macros

#### defcipher

```scheme def
(defcipher name len mode)
(defcipher* name len (mode ...))
```

The module uses these macros to define the concrete constructors listed above from backend algorithm names.

### Procedures

#### aead-decrypt

```scheme def
(def (aead-decrypt (cipher : Cipher)
                   (key    : :u8vector)
                   (iv     : :u8vector)
                   (in     : :u8vector)
                   (tag    : :u8vector)
                   aad: (aad #f)
                   tag-length: (tag-length : :fixnum := 16))
  => :u8vector)
```

Decrypt `in` with an AEAD cipher, checking `tag` and the optional AAD, and
return the plaintext. Raise an error with the message "AEAD authentication
failed" when the ciphertext, tag or AAD doesn't match; no plaintext is
returned then. The operation finalizes the supplied cipher.

#### aead-decrypt-final!

```scheme def
(def (aead-decrypt-final! (cipher     : Cipher)
                          (tag        : :u8vector)
                          (out        : :u8vector)
                          (out-start  :~ (in-range? 0 (u8vector-length out))
                                      :- :fixnum := 0)
                          (tag-length : :fixnum := 16))
  => :fixnum)
```

Require exactly `tag-length` bytes, finish the decryption and release the
context. Return the number of bytes written, or raise an error with the message
"AEAD authentication failed" when the data doesn't authenticate. Reserve one
block at the output offset.

#### aead-encrypt

```scheme def
(def (aead-encrypt (cipher : Cipher)
                   (key    : :u8vector)
                   (iv     : :u8vector)
                   (in     : :u8vector)
                   aad: (aad #f)
                   tag-length: (tag-length : :fixnum := 16)))
```

Encrypt `in` with an AEAD cipher, authenticating the optional AAD byte vector,
and return two values: the ciphertext and a tag of `tag-length` bytes, 12 to 16.
Keep the default of 16 unless a protocol says otherwise. The operation finalizes
the supplied cipher.

#### aead-encrypt-final!

```scheme def
(def (aead-encrypt-final! (cipher     : Cipher)
                          (out        : :u8vector)
                          (out-start  :~ (in-range? 0 (u8vector-length out))
                                      :- :fixnum := 0)
                          (tag-length : :fixnum := 16)))
```

Finish the encryption, read a tag of `tag-length` bytes and release the context.
Return two values: the number of bytes written and the tag.

#### check-aad

```scheme def
(def (check-aad where aad)
  => :void)
```

Raise a bad-argument error from `where` unless `aad` is a byte vector or `#f`.

#### check-aead-cipher!

```scheme def
(def (check-aead-cipher! where (cipher : Cipher))
  => :void)
```

Raise a bad-argument error from `where` unless the cipher is an AEAD cipher
whose tag is handled at finalization, such as GCM.

#### check-aead-tag-length!

```scheme def
(def (check-aead-tag-length! where (len : :fixnum))
  => :void)
```

Raise a bad-argument error from `where` unless `len` is between 12 and 16.

#### check-cipher-key+iv-length!

```scheme def
(def (check-cipher-key+iv-length! (cipher : Cipher)
                                  (key    : :u8vector)
                                  (iv     : :u8vector))
  => :void)
```

Reject either buffer if its length differs from the size reported by the cipher.

#### check-cipher-output!

```scheme def
(def (check-cipher-output! (out : :u8vector)
                           (start : :fixnum)
                           (required : :integer))
  => :void)
```

Raise a bad argument error if fewer than `required` bytes remain from `start`.

#### cipher-aad!

```scheme def
(def (cipher-aad! (cipher    : Cipher)
                  (in        : :u8vector)
                  (in-start  :~ (in-range? 0 (u8vector-length in))
                             :- :fixnum := 0)
                  (in-end    :~ (in-range-inclusive? in-start (u8vector-length in))
                             :- :fixnum := (u8vector-length in)))
  => :void)
```

Add a region of additional authenticated data to an initialized AEAD context.
Call it before any update; it may be called more than once. Decryption must
pass the same bytes.

#### cipher-block-size

```scheme def
(def (cipher-block-size cipher)
  => :fixnum)
```

Return the block size in bytes. Use this when sizing update and finalization buffers.

#### cipher-context

```scheme def
(def (cipher-context (cipher : Cipher))
  => :foreign)
```

Return the underlying foreign context. Access after finalization raises a contract violation.

#### cipher-copy

```scheme def
(def (cipher-copy (cipher : Cipher))
  => Cipher)
```

Copy the backend state into a fresh instance of the same class. The context must still be live.

#### cipher-iv-length

```scheme def
(def (cipher-iv-length cipher)
  => :fixnum)
```

Return the required length in bytes, possibly zero.

#### cipher-key-length

```scheme def
(def (cipher-key-length cipher)
  => :fixnum)
```

Return the exact byte length expected at initialization.

#### cipher-name

```scheme def
(def (cipher-name cipher)
  => :string)
```

Return the backend name for a cipher or descriptor.

#### cipher-release!

```scheme def
(def (cipher-release! (cipher : Cipher))
  => :void)
```

Release the context's backend state. Later operations on the cipher raise a
contract violation, as they do after finalization.

#### decrypt

```scheme def
(def (decrypt (cipher : Cipher)
              (key    : :u8vector)
              (iv     : :u8vector)
              (in     : :u8vector))
  => :u8vector)
```

Process all input bytes and return a newly allocated vector trimmed to the produced length. The operation finalizes the supplied cipher.

#### decrypt-final!

```scheme def
(def (decrypt-final! (cipher     : Cipher)
                     (out        : :u8vector)
                     (out-start  :~ (in-range? 0 (u8vector-length out))
                                 :- :fixnum := 0))
  => :fixnum)
```

Reserve at least one block at the output offset. Write remaining bytes, return their count and release the context on success.

#### decrypt-init!

```scheme def
(def (decrypt-init! (cipher   : Cipher)
                    (key      : :u8vector)
                    (iv       : :u8vector))
  => :void)
```

Check the key and IV lengths and initialize the context for subsequent updates.

#### decrypt-update!

```scheme def
(def (decrypt-update! (cipher     : Cipher)
                      (out        : :u8vector)
                      (out-start  :~ (in-range? 0 (u8vector-length out))
                                  :- :fixnum)
                      (in         : :u8vector)
                      (in-start   :~ (in-range-inclusive? 0 (u8vector-length in))
                                  :- :fixnum := 0)
                      (in-end     :~ (in-range-inclusive? in-start (u8vector-length in))
                                  :- :fixnum := (u8vector-length in)))
  => :fixnum)
```

Allow `n` bytes for a block size of one and `n + block-size` otherwise. Return the number written. The input end is exclusive.

#### encrypt

```scheme def
(def (encrypt (cipher : Cipher)
              (key    : :u8vector)
              (iv     : :u8vector)
              (in     : :u8vector))
  => :u8vector)
```

Process all input bytes and return a newly allocated vector trimmed to the produced length. The operation finalizes the supplied cipher.

#### encrypt-final!

```scheme def
(def (encrypt-final! (cipher     : Cipher)
                     (out        : :u8vector)
                     (out-start  :~ (in-range? 0 (u8vector-length out))
                                 :- :fixnum := 0))
  => :fixnum)
```

Reserve at least one block at the output offset. Write remaining bytes, return their count and release the context on success.

#### encrypt-init!

```scheme def
(def (encrypt-init! (cipher   : Cipher)
                    (key      : :u8vector)
                    (iv       : :u8vector))
  => :void)
```

Check the key and IV lengths and initialize the context for subsequent updates.

#### encrypt-update!

```scheme def
(def (encrypt-update! (cipher     : Cipher)
                      (out        : :u8vector)
                      (out-start  :~ (in-range? 0 (u8vector-length out))
                                  :- :fixnum)
                      (in         : :u8vector)
                      (in-start   :~ (in-range-inclusive? 0 (u8vector-length in))
                                  :- :fixnum := 0)
                      (in-end     :~ (in-range-inclusive? in-start (u8vector-length in))
                                  :- :fixnum := (u8vector-length in)))
  => :fixnum)
```

For `n` input bytes, leave room for at least `n + block-size − 1` bytes at `out-start`. Return the number written. The input end is exclusive.

#### io-decrypt!

```scheme def
(def (io-decrypt! (reader : Reader)
                  (writer : Writer)
                  (cipher : Cipher)
                  (key    : :u8vector)
                  (iv     : :u8vector))
  => :fixnum)
```

Read through end of input, finalize and return the output byte count. The caller remains responsible for flushing and closing the streams.

#### io-encrypt!

```scheme def
(def (io-encrypt! (reader : Reader)
                  (writer : Writer)
                  (cipher : Cipher)
                  (key    : :u8vector)
                  (iv     : :u8vector))
  => :fixnum)
```

Read through end of input, finalize and return the output byte count. The caller remains responsible for flushing and closing the streams.
