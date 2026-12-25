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

These are low-level bindings. The byte-vector calls below have no
arguments for additional authenticated data or authentication tags.

## Exports

| Binding | Purpose |
| --- | --- |
| [`Cipher`](#cipher), [`Cipher?`](#cipher), [`make-Cipher`](#cipher) | Represent backend state. |
| [`defcipher`](#defcipher), [`defcipher*`](#defcipher) | Generate cipher types. |
| [`check-cipher-key+iv-length!`](#check-cipher-keyiv-length) | Validate input lengths. |
| [`check-cipher-output!`](#check-cipher-output) | Check remaining capacity. |
| [`cipher-block-size`](#cipher-block-size) | Size a block. |
| [`cipher-context`](#cipher-context) | Borrow a live handle. |
| [`cipher-copy`](#cipher-copy) | Duplicate current state. |
| [`cipher-iv-length`](#cipher-iv-length) | Size the initialization vector. |
| [`cipher-key-length`](#cipher-key-length) | Size the key. |
| [`cipher-name`](#cipher-name) | Read the algorithm name. |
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
