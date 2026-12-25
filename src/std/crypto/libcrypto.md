# Native crypto bindings

The native crypto modules call libcrypto through these FFI bindings.
Application code can use the typed operations in the parent package, which
handle conversion and native resource lifetimes.

Applications usually enter through the [digest](digest.md),
[cipher](cipher.md) or [public key](pkey.md) modules. This layer is useful
when tracing how a Gerbil value becomes a native argument.

```scheme
(import :std/crypto/libcrypto)
```

## Exports

| Binding | Purpose |
| --- | --- |
| [Native constants](#native-constants) | Identify public-key algorithms and key types in OpenSSL. |
| [`def-C-thunk/guard`](#def-c-thunkguard) | Define a foreign thunk that returns a null pointer when disabled. |
| [`BN?`](#bn) | Test whether the value represents an OpenSSL big integer. |
| [`BN_bin2bn`](#bn_bin2bn) | Import an unsigned big-endian byte string into an OpenSSL big integer. |
| [`BN_bn2bin`](#bn_bn2bin) | Copy the magnitude into the destination in big-endian order and return the number of bytes written. |
| [`BN_num_bytes`](#bn_num_bytes) | Return the number of bytes needed to store the magnitude. |
| [`CRYPTO_memcmp`](#crypto_memcmp) | Compare two byte vectors for equality. |
| [`ENGINE?`](#engine) | Test whether the value represents an OpenSSL engine. |
| [`ERR_error_string`](#err_error_string) | Render the diagnostic associated with an OpenSSL error code. |
| [`ERR_func_error_string`](#err_func_error_string) | Return `#f`: OpenSSL 3 error codes have no function component. |
| [`ERR_get_error`](#err_get_error) | Remove and return the oldest error code in the current thread's queue, or zero if empty. |
| [`ERR_lib_error_string`](#err_lib_error_string) | Look up the library component of an error code. |
| [`ERR_peek_last_error`](#err_peek_last_error) | Inspect the most recent error code without removing it from the queue. |
| [`ERR_reason_error_string`](#err_reason_error_string) | Return the reason text associated with the error code. |
| [`EVP_aes_128_cbc`](#evp_aes_128_cbc) | Return the cipher descriptor for AES-128-CBC. |
| [`EVP_aes_128_ccm`](#evp_aes_128_ccm) | Return the cipher descriptor for AES-128-CCM. |
| [`EVP_aes_128_cfb`](#evp_aes_128_cfb) | Return the cipher descriptor for AES-128-CFB. |
| [`EVP_aes_128_ctr`](#evp_aes_128_ctr) | Return the cipher descriptor for AES-128-CTR. |
| [`EVP_aes_128_ecb`](#evp_aes_128_ecb) | Return the cipher descriptor for AES-128-ECB. |
| [`EVP_aes_128_gcm`](#evp_aes_128_gcm) | Return the cipher descriptor for AES-128-GCM. |
| [`EVP_aes_128_ofb`](#evp_aes_128_ofb) | Return the cipher descriptor for AES-128-OFB. |
| [`EVP_aes_128_xts`](#evp_aes_128_xts) | Return the cipher descriptor for AES-128-XTS. |
| [`EVP_aes_192_cbc`](#evp_aes_192_cbc) | Return the cipher descriptor for AES-192-CBC. |
| [`EVP_aes_192_ccm`](#evp_aes_192_ccm) | Return the cipher descriptor for AES-192-CCM. |
| [`EVP_aes_192_cfb`](#evp_aes_192_cfb) | Return the cipher descriptor for AES-192-CFB. |
| [`EVP_aes_192_ctr`](#evp_aes_192_ctr) | Return the cipher descriptor for AES-192-CTR. |
| [`EVP_aes_192_ecb`](#evp_aes_192_ecb) | Return the cipher descriptor for AES-192-ECB. |
| [`EVP_aes_192_gcm`](#evp_aes_192_gcm) | Return the cipher descriptor for AES-192-GCM. |
| [`EVP_aes_192_ofb`](#evp_aes_192_ofb) | Return the cipher descriptor for AES-192-OFB. |
| [`EVP_aes_256_cbc`](#evp_aes_256_cbc) | Return the cipher descriptor for AES-256-CBC. |
| [`EVP_aes_256_ccm`](#evp_aes_256_ccm) | Return the cipher descriptor for AES-256-CCM. |
| [`EVP_aes_256_cfb`](#evp_aes_256_cfb) | Return the cipher descriptor for AES-256-CFB. |
| [`EVP_aes_256_ctr`](#evp_aes_256_ctr) | Return the cipher descriptor for AES-256-CTR. |
| [`EVP_aes_256_ecb`](#evp_aes_256_ecb) | Return the cipher descriptor for AES-256-ECB. |
| [`EVP_aes_256_gcm`](#evp_aes_256_gcm) | Return the cipher descriptor for AES-256-GCM. |
| [`EVP_aes_256_ofb`](#evp_aes_256_ofb) | Return the cipher descriptor for AES-256-OFB. |
| [`EVP_aes_256_xts`](#evp_aes_256_xts) | Return the cipher descriptor for AES-256-XTS. |
| [`EVP_bf_cbc`](#evp_bf_cbc) | Return the cipher descriptor for Blowfish-CBC. |
| [`EVP_bf_cfb`](#evp_bf_cfb) | Return the cipher descriptor for Blowfish-CFB. |
| [`EVP_bf_ecb`](#evp_bf_ecb) | Return the cipher descriptor for Blowfish-ECB. |
| [`EVP_bf_ofb`](#evp_bf_ofb) | Return the cipher descriptor for Blowfish-OFB. |
| [`EVP_blake2b512`](#evp_blake2b512) | Native digest descriptor, subject to availability |
| [`EVP_blake2s256`](#evp_blake2s256) | Native digest descriptor, subject to availability |
| [`EVP_camellia_128_cbc`](#evp_camellia_128_cbc) | Return the cipher descriptor for Camellia-128-CBC. |
| [`EVP_camellia_128_cfb`](#evp_camellia_128_cfb) | Return the cipher descriptor for Camellia-128-CFB. |
| [`EVP_camellia_128_ecb`](#evp_camellia_128_ecb) | Return the cipher descriptor for Camellia-128-ECB. |
| [`EVP_camellia_128_ofb`](#evp_camellia_128_ofb) | Return the cipher descriptor for Camellia-128-OFB. |
| [`EVP_camellia_192_cbc`](#evp_camellia_192_cbc) | Return the cipher descriptor for Camellia-192-CBC. |
| [`EVP_camellia_192_cfb`](#evp_camellia_192_cfb) | Return the cipher descriptor for Camellia-192-CFB. |
| [`EVP_camellia_192_ecb`](#evp_camellia_192_ecb) | Return the cipher descriptor for Camellia-192-ECB. |
| [`EVP_camellia_192_ofb`](#evp_camellia_192_ofb) | Return the cipher descriptor for Camellia-192-OFB. |
| [`EVP_camellia_256_cbc`](#evp_camellia_256_cbc) | Return the cipher descriptor for Camellia-256-CBC. |
| [`EVP_camellia_256_cfb`](#evp_camellia_256_cfb) | Return the cipher descriptor for Camellia-256-CFB. |
| [`EVP_camellia_256_ecb`](#evp_camellia_256_ecb) | Return the cipher descriptor for Camellia-256-ECB. |
| [`EVP_camellia_256_ofb`](#evp_camellia_256_ofb) | Return the cipher descriptor for Camellia-256-OFB. |
| [`EVP_cast5_cbc`](#evp_cast5_cbc) | Return the cipher descriptor for CAST5-CBC. |
| [`EVP_cast5_cfb`](#evp_cast5_cfb) | Return the cipher descriptor for CAST5-CFB. |
| [`EVP_cast5_ecb`](#evp_cast5_ecb) | Return the cipher descriptor for CAST5-ECB. |
| [`EVP_cast5_ofb`](#evp_cast5_ofb) | Return the cipher descriptor for CAST5-OFB. |
| [`EVP_CIPHER?`](#evp_cipher) | Test whether the value represents a cipher algorithm. |
| [`EVP_CIPHER_block_size`](#evp_cipher_block_size) | Return the block size in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_CTX?`](#evp_cipher_ctx) | Test whether the value represents a cipher context. |
| [`EVP_CIPHER_CTX_block_size`](#evp_cipher_ctx_block_size) | Return the block size in bytes for the current context. |
| [`EVP_CIPHER_CTX_cipher`](#evp_cipher_ctx_cipher) | Return the cipher selected for this context. |
| [`EVP_CIPHER_CTX_copy`](#evp_cipher_ctx_copy) | Copy the state of the second cipher context into the first. |
| [`EVP_CIPHER_CTX_create`](#evp_cipher_ctx_create) | Allocate a fresh cipher context for subsequent initialization. |
| [`EVP_CIPHER_CTX_iv_length`](#evp_cipher_ctx_iv_length) | Return the initialization vector length in bytes for the current context. |
| [`EVP_CIPHER_CTX_key_length`](#evp_cipher_ctx_key_length) | Return the key length in bytes for the current context. |
| [`EVP_CIPHER_CTX_nid`](#evp_cipher_ctx_nid) | Return the numeric algorithm identifier for the current context. |
| [`EVP_CIPHER_iv_length`](#evp_cipher_iv_length) | Return the initialization vector length in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_key_length`](#evp_cipher_key_length) | Return the key length in bytes for the algorithm descriptor. |
| [`EVP_CIPHER_name`](#evp_cipher_name) | Return the name associated with the cipher descriptor. |
| [`EVP_CIPHER_nid`](#evp_cipher_nid) | Return the numeric algorithm identifier for the algorithm descriptor. |
| [`EVP_DecryptFinal`](#evp_decryptfinal) | Finish decryption and write any remaining bytes at the given output offset. |
| [`EVP_DecryptInit`](#evp_decryptinit) | Initialize the context for decryption with the cipher, key and initialization vector. |
| [`EVP_DecryptUpdate`](#evp_decryptupdate) | Decrypt the selected input range into the destination starting at the supplied offset. |
| [`EVP_DigestFinal`](#evp_digestfinal) | Finish the digest calculation and write the result into the output buffer. |
| [`EVP_DigestFinalXOF`](#evp_digestfinalxof) | Finish an XOF digest, filling the whole output buffer. |
| [`EVP_DigestInit`](#evp_digestinit) | Initialize the context with the selected digest algorithm. |
| [`EVP_DigestSign`](#evp_digestsign) | Sign the supplied message using the initialized context and fill the signature buffer. |
| [`EVP_DigestSignInit`](#evp_digestsigninit) | Prepare the digest context for signing with the given key. |
| [`EVP_DigestSignRange`](#evp_digestsignrange) | Sign only the selected message range, writing the signature to the output buffer. |
| [`EVP_DigestUpdate`](#evp_digestupdate) | Add the selected input bytes to the running digest. |
| [`EVP_DigestVerify`](#evp_digestverify) | Check the signature against the supplied message and return the backend status. |
| [`EVP_DigestVerifyInit`](#evp_digestverifyinit) | Prepare the context for signature verification with the supplied key. |
| [`EVP_DigestVerifyRange`](#evp_digestverifyrange) | Check the signature against only the selected range of the message. |
| [`EVP_EncryptFinal`](#evp_encryptfinal) | Finish encryption and write any remaining bytes at the given output offset. |
| [`EVP_EncryptInit`](#evp_encryptinit) | Initialize the context for encryption with the cipher, key and initialization vector. |
| [`EVP_EncryptUpdate`](#evp_encryptupdate) | Encrypt the selected input range into the destination starting at the supplied offset. |
| [`EVP_get_cipherbyname`](#evp_get_cipherbyname) | Look up a cipher descriptor by name. |
| [`EVP_get_cipherbynid`](#evp_get_cipherbynid) | Look up a cipher descriptor by numeric identifier. |
| [`EVP_get_digestbyname`](#evp_get_digestbyname) | Look up a digest descriptor by name. |
| [`EVP_get_digestbynid`](#evp_get_digestbynid) | Look up a digest descriptor by numeric identifier. |
| [`EVP_keccak256`](#evp_keccak256) | Native digest descriptor, subject to availability |
| [`EVP_md5`](#evp_md5) | Native digest descriptor, subject to availability |
| [`EVP_MD?`](#evp_md) | Test whether the value represents a digest algorithm. |
| [`EVP_MD_block_size`](#evp_md_block_size) | Return the block size in bytes for the algorithm descriptor. |
| [`EVP_MD_CTX?`](#evp_md_ctx) | Test whether the value represents a digest context. |
| [`EVP_MD_CTX_block_size`](#evp_md_ctx_block_size) | Return the block size in bytes for the current context. |
| [`EVP_MD_CTX_copy`](#evp_md_ctx_copy) | Copy the current digest state from the second context into the first. |
| [`EVP_MD_CTX_md`](#evp_md_ctx_md) | Return the digest algorithm associated with this context. |
| [`EVP_MD_CTX_new`](#evp_md_ctx_new) | Allocate a fresh digest context for subsequent initialization. |
| [`EVP_MD_CTX_set_pkey_ctx`](#evp_md_ctx_set_pkey_ctx) | Associate a public-key operation context with this digest context. |
| [`EVP_MD_CTX_size`](#evp_md_ctx_size) | Return the digest output size in bytes for the current context. |
| [`EVP_MD_CTX_type`](#evp_md_ctx_type) | Return the numeric identifier of the digest in use. |
| [`EVP_MD_name`](#evp_md_name) | Return the digest algorithm's name. |
| [`EVP_MD_pkey_type`](#evp_md_pkey_type) | Return the identifier for the public-key signature algorithm associated with the digest. |
| [`EVP_MD_size`](#evp_md_size) | Return the digest output size in bytes for the algorithm descriptor. |
| [`EVP_MD_type`](#evp_md_type) | Return the numeric identifier of the digest algorithm. |
| [`EVP_MD_usable`](#evp_md_usable) | Test whether a loaded provider implements the digest. |
| [`EVP_MD_xof`](#evp_md_xof) | Test whether the digest is an extendable-output function. |
| [`EVP_PKEY?`](#evp_pkey) | Test whether the value represents a public-key object. |
| [`EVP_PKEY_CTX?`](#evp_pkey_ctx) | Test whether the value represents a public-key operation context. |
| [`EVP_PKEY_CTX_dup`](#evp_pkey_ctx_dup) | Duplicate a public-key context with its current settings. |
| [`EVP_PKEY_CTX_new`](#evp_pkey_ctx_new) | Create a public-key operation context for an existing key. |
| [`EVP_PKEY_CTX_new_id`](#evp_pkey_ctx_new_id) | Create a public-key operation context for a numeric algorithm identifier. |
| [`EVP_PKEY_CTX_set1_pbe_pass`](#evp_pkey_ctx_set1_pbe_pass) | Copy the password bytes into the derivation context. |
| [`EVP_PKEY_CTX_set1_scrypt_salt`](#evp_pkey_ctx_set1_scrypt_salt) | Copy the salt bytes into the scrypt context. |
| [`EVP_PKEY_CTX_set_scrypt_maxmem_bytes`](#evp_pkey_ctx_set_scrypt_maxmem_bytes) | Set the scrypt memory limit in bytes for this context. |
| [`EVP_PKEY_CTX_set_scrypt_N`](#evp_pkey_ctx_set_scrypt_n) | Set the scrypt cost parameter `N` on this context. |
| [`EVP_PKEY_CTX_set_scrypt_p`](#evp_pkey_ctx_set_scrypt_p) | Set the scrypt parallelization parameter `p`. |
| [`EVP_PKEY_CTX_set_scrypt_r`](#evp_pkey_ctx_set_scrypt_r) | Set the scrypt block size parameter `r`. |
| [`EVP_PKEY_derive`](#evp_pkey_derive) | Run the configured derivation and place the resulting bytes in the destination. |
| [`EVP_PKEY_derive_init`](#evp_pkey_derive_init) | Initialize the public-key context for key derivation. |
| [`EVP_PKEY_get_raw_private_key`](#evp_pkey_get_raw_private_key) | Export the raw private key into the supplied buffer or query its size with `#f`. |
| [`EVP_PKEY_get_raw_public_key`](#evp_pkey_get_raw_public_key) | Export the raw public key into the supplied buffer or query its size with `#f`. |
| [`EVP_PKEY_keygen`](#evp_pkey_keygen) | Generate and return a key using the initialized context. |
| [`EVP_PKEY_keygen_init`](#evp_pkey_keygen_init) | Prepare the context for key generation. |
| [`EVP_PKEY_new_raw_private_key`](#evp_pkey_new_raw_private_key) | Create a key handle from raw private key bytes for the named algorithm identifier. |
| [`EVP_PKEY_new_raw_public_key`](#evp_pkey_new_raw_public_key) | Create a key handle from raw public key bytes for the named algorithm identifier. |
| [`EVP_PKEY_type`](#evp_pkey_type) | Return the base algorithm identifier for the key. |
| [`EVP_rc4`](#evp_rc4) | Return the cipher descriptor for RC4. |
| [`EVP_ripemd160`](#evp_ripemd160) | Native digest descriptor, subject to availability |
| [`EVP_sha1`](#evp_sha1) | Return the digest descriptor for SHA1. |
| [`EVP_sha224`](#evp_sha224) | Return the digest descriptor for SHA224. |
| [`EVP_sha256`](#evp_sha256) | Return the digest descriptor for SHA256. |
| [`EVP_sha384`](#evp_sha384) | Return the digest descriptor for SHA384. |
| [`EVP_sha3_224`](#evp_sha3_224) | Return the digest descriptor for SHA3-224. |
| [`EVP_sha3_256`](#evp_sha3_256) | Return the digest descriptor for SHA3-256. |
| [`EVP_sha3_384`](#evp_sha3_384) | Return the digest descriptor for SHA3-384. |
| [`EVP_sha3_512`](#evp_sha3_512) | Return the digest descriptor for SHA3-512. |
| [`EVP_sha512`](#evp_sha512) | Return the digest descriptor for SHA512. |
| [`EVP_shake128`](#evp_shake128) | Return the digest descriptor for SHAKE128. |
| [`EVP_shake256`](#evp_shake256) | Return the digest descriptor for SHAKE256. |
| [`EVP_whirlpool`](#evp_whirlpool) | Native digest descriptor, subject to availability |
| [`HMAC`](#hmac) | Write the authentication code for a byte range to a buffer. |
| [`HMAC_CTX?`](#hmac_ctx) | Test whether the value represents an incremental HMAC context. |
| [`HMAC_CTX_new`](#hmac_ctx_new) | Allocate a context for computing a message authentication code incrementally. |
| [`HMAC_Final`](#hmac_final) | Finish the current computation and store the authentication code in the output buffer. |
| [`HMAC_Init`](#hmac_init) | Initialize a context with the key and digest algorithm. |
| [`HMAC_Update`](#hmac_update) | Add the selected input bytes to the current computation. |
| [`OPENSSL_cleanse`](#openssl_cleanse) | Overwrite the contents of the supplied byte vector in place. |
| [`RAND_bytes`](#rand_bytes) | Fill the destination with random bytes and return the generator status. |
| [`RAND_priv_bytes`](#rand_priv_bytes) | Fill the destination using the backend's private random byte generator and return its status. |
| [`scrypt_job?`](#scrypt_job) | Recognize a native derivation job. |
| [`scrypt_job_error`](#scrypt_job_error) | Read the worker's error code. |
| [`scrypt_job_output`](#scrypt_job_output) | Copy the result and clear the native buffer. |
| [`scrypt_job_state`](#scrypt_job_state) | Poll a job. |
| [`scrypt_pool_inherited?`](#scrypt_pool_inherited) | Detect a pool inherited across a fork. |
| [`scrypt_start`](#scrypt_start) | Submit a derivation to the native pool. |

See also [Cryptography](../crypto.md).

## Reference

### Constants

#### Native constants

`EVP_PKEY_CMAC`, `EVP_PKEY_DH`, `EVP_PKEY_DHX`, `EVP_PKEY_DSA`,
`EVP_PKEY_DSA1`, `EVP_PKEY_DSA2`, `EVP_PKEY_DSA3`, `EVP_PKEY_DSA4`,
`EVP_PKEY_EC`, `EVP_PKEY_ED25519`, `EVP_PKEY_ED448`, `EVP_PKEY_HKDF`,
`EVP_PKEY_HMAC`, `EVP_PKEY_NONE`, `EVP_PKEY_POLY1305`, `EVP_PKEY_RSA`,
`EVP_PKEY_RSA2`, `EVP_PKEY_RSA_PSS`, `EVP_PKEY_SCRYPT`, `EVP_PKEY_SIPHASH`,
`EVP_PKEY_SM2`, `EVP_PKEY_TLS1_PRF`, `EVP_PKEY_X25519`, `EVP_PKEY_X448`.

### Macros

#### def-C-thunk/guard

```scheme def
(def-C-thunk/guard name return guard)
```

Define a zero-argument foreign procedure whose C implementation returns a null
pointer when the build guard is false.

### Procedures

#### BN?

```scheme def
(BN? value)
```

Test whether the value represents an OpenSSL big integer.

#### BN_bin2bn

```scheme def
(def-C-lambda BN_bin2bn (scheme-object int int) BN*)
```

Import an unsigned big-endian byte string into an OpenSSL big integer.

#### BN_bn2bin

```scheme def
(def-C-lambda BN_bn2bin (BN* scheme-object) int)
(def (BN_bn2bin %BN* %scheme-object) => :integer)
```

Wraps OpenSSL `BN_bn2bin`. Writes the magnitude of the `BN*` handle in
big-endian order to the start of the byte vector and returns the number of
bytes written. The sign is not stored. The vector must have room for
[BN_num_bytes](#bn_num_bytes) bytes; the binding does not check its length.

#### BN_num_bytes

```scheme def
(def-C-lambda BN_num_bytes (BN*) int)
(def (BN_num_bytes arg) => :integer)
```

Wraps the OpenSSL `BN_num_bytes` macro. The argument is a `BN*` handle.
Returns the number of bytes `BN_bn2bin` writes for its magnitude, which is
`0` for zero.

#### CRYPTO_memcmp

```scheme def
(def-C-lambda CRYPTO_memcmp (scheme-object scheme-object) int)
(def (CRYPTO_memcmp %scheme-object %scheme-object) => :integer)
```

Compares two byte vectors with OpenSSL `CRYPTO_memcmp`, whose running
time depends on the length and not on the contents. Returns `0` when the
vectors are equal. Vectors of different lengths return `1` without a
comparison. A nonzero result gives no ordering. Both arguments must be
u8vectors; the binding does not check them.

```scheme
(CRYPTO_memcmp (u8vector 1 2) (u8vector 1 2)) ; => 0
(CRYPTO_memcmp (u8vector 1 2) (u8vector 1 3)) ; => 1
(CRYPTO_memcmp (u8vector 1 2) (u8vector 1))   ; => 1
```

#### ENGINE?

```scheme def
(ENGINE? value)
```

Test whether the value represents an OpenSSL engine.

#### ERR_error_string

```scheme def
(def-C-lambda ERR_error_string (unsigned-long) char-string)
```

Render the diagnostic associated with an OpenSSL error code.

#### ERR_func_error_string

```scheme def
(def-C-lambda ERR_func_error_string (unsigned-long) char-string "ffi_ERR_func_error_string")
```

Return `#f`, as OpenSSL 3 error codes have no function component. With LibreSSL, look it up.

#### ERR_get_error

```scheme def
(def-C-lambda ERR_get_error () unsigned-long)
(def (ERR_get_error) => :integer)
```

Wraps OpenSSL `ERR_get_error`. Removes the oldest error code from the
calling thread's error queue and returns it, or `0` when the queue is empty.
[raise-libcrypto-error](error.md#raise-libcrypto-error) takes its error code
from this call. Pass the code to `ERR_reason_error_string` and the other
lookup procedures for text.

#### ERR_lib_error_string

```scheme def
(def-C-lambda ERR_lib_error_string (unsigned-long) char-string)
```

Look up the library component of an error code.

#### ERR_peek_last_error

```scheme def
(def-C-lambda ERR_peek_last_error () unsigned-long)
(def (ERR_peek_last_error) => :integer)
```

Wraps OpenSSL `ERR_peek_last_error`. Returns the most recent error code in
the calling thread's queue without removing it, or `0` when the queue is
empty.

#### ERR_reason_error_string

```scheme def
(def-C-lambda ERR_reason_error_string (unsigned-long) char-string)
```

Return the reason text associated with the error code.

#### EVP_aes_128_cbc

```scheme def
(def-C-lambda EVP_aes_128_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-CBC.

#### EVP_aes_128_ccm

```scheme def
(def-C-lambda EVP_aes_128_ccm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-CCM.

#### EVP_aes_128_cfb

```scheme def
(def-C-lambda EVP_aes_128_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-CFB.

#### EVP_aes_128_ctr

```scheme def
(def-C-lambda EVP_aes_128_ctr () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-CTR.

#### EVP_aes_128_ecb

```scheme def
(def-C-lambda EVP_aes_128_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-ECB.

#### EVP_aes_128_gcm

```scheme def
(def-C-lambda EVP_aes_128_gcm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-GCM.

#### EVP_aes_128_ofb

```scheme def
(def-C-lambda EVP_aes_128_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-OFB.

#### EVP_aes_128_xts

```scheme def
(def-C-lambda EVP_aes_128_xts () EVP_CIPHER*)
```

Return the cipher descriptor for AES-128-XTS.

#### EVP_aes_192_cbc

```scheme def
(def-C-lambda EVP_aes_192_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-CBC.

#### EVP_aes_192_ccm

```scheme def
(def-C-lambda EVP_aes_192_ccm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-CCM.

#### EVP_aes_192_cfb

```scheme def
(def-C-lambda EVP_aes_192_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-CFB.

#### EVP_aes_192_ctr

```scheme def
(def-C-lambda EVP_aes_192_ctr () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-CTR.

#### EVP_aes_192_ecb

```scheme def
(def-C-lambda EVP_aes_192_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-ECB.

#### EVP_aes_192_gcm

```scheme def
(def-C-lambda EVP_aes_192_gcm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-GCM.

#### EVP_aes_192_ofb

```scheme def
(def-C-lambda EVP_aes_192_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-192-OFB.

#### EVP_aes_256_cbc

```scheme def
(def-C-lambda EVP_aes_256_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-CBC.

#### EVP_aes_256_ccm

```scheme def
(def-C-lambda EVP_aes_256_ccm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-CCM.

#### EVP_aes_256_cfb

```scheme def
(def-C-lambda EVP_aes_256_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-CFB.

#### EVP_aes_256_ctr

```scheme def
(def-C-lambda EVP_aes_256_ctr () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-CTR.

#### EVP_aes_256_ecb

```scheme def
(def-C-lambda EVP_aes_256_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-ECB.

#### EVP_aes_256_gcm

```scheme def
(def-C-lambda EVP_aes_256_gcm () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-GCM.

#### EVP_aes_256_ofb

```scheme def
(def-C-lambda EVP_aes_256_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-OFB.

#### EVP_aes_256_xts

```scheme def
(def-C-lambda EVP_aes_256_xts () EVP_CIPHER*)
```

Return the cipher descriptor for AES-256-XTS.

#### EVP_bf_cbc

```scheme def
(def-C-lambda EVP_bf_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for Blowfish-CBC.

#### EVP_bf_cfb

```scheme def
(def-C-lambda EVP_bf_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for Blowfish-CFB.

#### EVP_bf_ecb

```scheme def
(def-C-lambda EVP_bf_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for Blowfish-ECB.

#### EVP_bf_ofb

```scheme def
(def-C-lambda EVP_bf_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for Blowfish-OFB.

#### EVP_blake2b512

```scheme def
(EVP_blake2b512)
```

Return the digest descriptor for BLAKE2B512 when available in this build.

#### EVP_blake2s256

```scheme def
(EVP_blake2s256)
```

Return the digest descriptor for BLAKE2S256 when available in this build.

#### EVP_camellia_128_cbc

```scheme def
(def-C-lambda EVP_camellia_128_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-128-CBC.

#### EVP_camellia_128_cfb

```scheme def
(def-C-lambda EVP_camellia_128_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-128-CFB.

#### EVP_camellia_128_ecb

```scheme def
(def-C-lambda EVP_camellia_128_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-128-ECB.

#### EVP_camellia_128_ofb

```scheme def
(def-C-lambda EVP_camellia_128_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-128-OFB.

#### EVP_camellia_192_cbc

```scheme def
(def-C-lambda EVP_camellia_192_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-192-CBC.

#### EVP_camellia_192_cfb

```scheme def
(def-C-lambda EVP_camellia_192_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-192-CFB.

#### EVP_camellia_192_ecb

```scheme def
(def-C-lambda EVP_camellia_192_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-192-ECB.

#### EVP_camellia_192_ofb

```scheme def
(def-C-lambda EVP_camellia_192_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-192-OFB.

#### EVP_camellia_256_cbc

```scheme def
(def-C-lambda EVP_camellia_256_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-256-CBC.

#### EVP_camellia_256_cfb

```scheme def
(def-C-lambda EVP_camellia_256_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-256-CFB.

#### EVP_camellia_256_ecb

```scheme def
(def-C-lambda EVP_camellia_256_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-256-ECB.

#### EVP_camellia_256_ofb

```scheme def
(def-C-lambda EVP_camellia_256_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for Camellia-256-OFB.

#### EVP_cast5_cbc

```scheme def
(def-C-lambda EVP_cast5_cbc () EVP_CIPHER*)
```

Return the cipher descriptor for CAST5-CBC.

#### EVP_cast5_cfb

```scheme def
(def-C-lambda EVP_cast5_cfb () EVP_CIPHER*)
```

Return the cipher descriptor for CAST5-CFB.

#### EVP_cast5_ecb

```scheme def
(def-C-lambda EVP_cast5_ecb () EVP_CIPHER*)
```

Return the cipher descriptor for CAST5-ECB.

#### EVP_cast5_ofb

```scheme def
(def-C-lambda EVP_cast5_ofb () EVP_CIPHER*)
```

Return the cipher descriptor for CAST5-OFB.

#### EVP_CIPHER?

```scheme def
(EVP_CIPHER? value)
```

Test whether the value represents a cipher algorithm.

#### EVP_CIPHER_block_size

```scheme def
(def-C-lambda EVP_CIPHER_block_size (EVP_CIPHER*) int)
(def (EVP_CIPHER_block_size arg) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_block_size` on an `EVP_CIPHER*` descriptor.
Returns the block size in bytes, `1` for stream ciphers and modes. Use
[cipher-block-size](cipher.md#cipher-block-size) from Gerbil code.

#### EVP_CIPHER_CTX?

```scheme def
(EVP_CIPHER_CTX? value)
```

Test whether the value represents a cipher context.

#### EVP_CIPHER_CTX_block_size

```scheme def
(def-C-lambda EVP_CIPHER_CTX_block_size (EVP_CIPHER_CTX*) int)
(def (EVP_CIPHER_CTX_block_size arg) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_CTX_block_size` on an `EVP_CIPHER_CTX*`. Returns
the block size in bytes of the cipher the context was initialized with.

#### EVP_CIPHER_CTX_cipher

```scheme def
(def-C-lambda EVP_CIPHER_CTX_cipher (EVP_CIPHER_CTX*) EVP_CIPHER*)
```

Return the cipher selected for this context.

#### EVP_CIPHER_CTX_copy

```scheme def
(def-C-lambda EVP_CIPHER_CTX_copy (EVP_CIPHER_CTX* EVP_CIPHER_CTX*) int)
(def (EVP_CIPHER_CTX_copy %EVP_CIPHER_CTX* %EVP_CIPHER_CTX*) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_CTX_copy`. Copies the state of the second
context into the first, which must already be allocated, for example with
[EVP_CIPHER_CTX_create](#evp_cipher_ctx_create). Returns `1` on success and
`0` on failure. [cipher-copy](cipher.md#cipher-copy) uses it.

#### EVP_CIPHER_CTX_create

```scheme def
(def-C-lambda EVP_CIPHER_CTX_create () EVP_CIPHER_CTX*)
```

Allocate a fresh cipher context for subsequent initialization.

#### EVP_CIPHER_CTX_iv_length

```scheme def
(def-C-lambda EVP_CIPHER_CTX_iv_length (EVP_CIPHER_CTX*) int)
(def (EVP_CIPHER_CTX_iv_length arg) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_CTX_iv_length` on an `EVP_CIPHER_CTX*`. Returns
the initialization vector length in bytes for the context's cipher.

#### EVP_CIPHER_CTX_key_length

```scheme def
(def-C-lambda EVP_CIPHER_CTX_key_length (EVP_CIPHER_CTX*) int)
(def (EVP_CIPHER_CTX_key_length arg) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_CTX_key_length` on an `EVP_CIPHER_CTX*`. Returns
the key length in bytes for the context's cipher.

#### EVP_CIPHER_CTX_nid

```scheme def
(def-C-lambda EVP_CIPHER_CTX_nid (EVP_CIPHER_CTX*) int)
(def (EVP_CIPHER_CTX_nid arg) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_CTX_nid` on an `EVP_CIPHER_CTX*`. Returns the
numeric identifier of the context's cipher.

#### EVP_CIPHER_iv_length

```scheme def
(def-C-lambda EVP_CIPHER_iv_length (EVP_CIPHER*) int)
(def (EVP_CIPHER_iv_length arg) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_iv_length` on an `EVP_CIPHER*` descriptor.
Returns the default initialization vector length in bytes, `0` when the
cipher uses none. Use [cipher-iv-length](cipher.md#cipher-iv-length) from
Gerbil code.

#### EVP_CIPHER_key_length

```scheme def
(def-C-lambda EVP_CIPHER_key_length (EVP_CIPHER*) int)
(def (EVP_CIPHER_key_length arg) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_key_length` on an `EVP_CIPHER*` descriptor.
Returns the default key length in bytes. Use
[cipher-key-length](cipher.md#cipher-key-length) from Gerbil code.

#### EVP_CIPHER_name

```scheme def
(def-C-lambda EVP_CIPHER_name (EVP_CIPHER*) char-string)
```

Return the name associated with the cipher descriptor.

#### EVP_CIPHER_nid

```scheme def
(def-C-lambda EVP_CIPHER_nid (EVP_CIPHER*) int)
(def (EVP_CIPHER_nid arg) => :integer)
```

Wraps OpenSSL `EVP_CIPHER_nid` on an `EVP_CIPHER*` descriptor. Returns the
OpenSSL numeric identifier of the algorithm, which
[EVP_get_cipherbynid](#evp_get_cipherbynid) accepts.

#### EVP_DecryptFinal

```scheme def
(def-C-lambda EVP_DecryptFinal (EVP_CIPHER_CTX* scheme-object int) int)
(def (EVP_DecryptFinal %EVP_CIPHER_CTX* %scheme-object %int) => :integer)
```

Calls OpenSSL `EVP_DecryptFinal_ex`. Writes the remaining plaintext to the
output vector at the offset and returns the number of bytes written, or
`-1` on failure, which includes bad padding. The context is not freed. Use
[decrypt-final!](cipher.md#decrypt-final).

#### EVP_DecryptInit

```scheme def
(def-C-lambda EVP_DecryptInit (EVP_CIPHER_CTX* EVP_CIPHER* scheme-object scheme-object) int)
(def (EVP_DecryptInit %EVP_CIPHER_CTX* %EVP_CIPHER* %scheme-object %scheme-object) => :integer)
```

Calls OpenSSL `EVP_DecryptInit_ex` with no engine. The arguments are the
context, the cipher descriptor, the key and the initialization vector, both
byte vectors whose lengths must match the cipher. Returns `1` on success and
`0` on failure. Use [decrypt-init!](cipher.md#decrypt-init).

#### EVP_DecryptUpdate

```scheme def
(def-C-lambda EVP_DecryptUpdate (EVP_CIPHER_CTX* scheme-object int scheme-object int int) int)
(def (EVP_DecryptUpdate %EVP_CIPHER_CTX* %scheme-object %int %scheme-object %int %int) => :integer)
```

Calls OpenSSL `EVP_DecryptUpdate`. The arguments are the context, the
output vector and the offset to write at, then the input vector and the
`start` and `end` of the range to decrypt. Returns the number of bytes
written, or `-1` on failure. A block cipher can emit up to one block more
than the input; the binding checks no bounds. Use
[decrypt-update!](cipher.md#decrypt-update).

#### EVP_DigestFinal

```scheme def
(def-C-lambda EVP_DigestFinal (EVP_MD_CTX* scheme-object) int)
(def (EVP_DigestFinal %EVP_MD_CTX* %scheme-object) => :integer)
```

Calls OpenSSL `EVP_DigestFinal_ex` and writes the digest to the start of
the byte vector, which must hold [EVP_MD_CTX_size](#evp_md_ctx_size) bytes.
Returns `1` on success and `0` on failure. The context cannot be updated
again until it is reinitialized. Use [digest-final!](digest.md#digest-final).

#### EVP_DigestFinalXOF

```scheme def
(def-C-lambda EVP_DigestFinalXOF (EVP_MD_CTX* scheme-object) int)
(def (EVP_DigestFinalXOF %EVP_MD_CTX* %scheme-object) => :integer)
```

Calls OpenSSL `EVP_DigestFinalXOF` and fills the whole byte vector with the
output of an extendable-output digest, such as SHAKE, whatever its length.
Returns `1` on success and `0` on failure; a digest that isn't an XOF fails.
The context cannot be updated again until it is reinitialized. Use
[digest-final!](digest.md#digest-final).

#### EVP_DigestInit

```scheme def
(def-C-lambda EVP_DigestInit (EVP_MD_CTX* EVP_MD*) int)
(def (EVP_DigestInit %EVP_MD_CTX* %EVP_MD*) => :integer)
```

Calls OpenSSL `EVP_DigestInit_ex` with no engine. Sets up the `EVP_MD_CTX*`
to hash with the `EVP_MD*` algorithm. Returns `1` on success and `0` on
failure. The [Digest](digest.md#digest) constructors call it.

#### EVP_DigestSign

```scheme def
(def-C-lambda EVP_DigestSign (EVP_MD_CTX* scheme-object scheme-object) int)
(def (EVP_DigestSign %EVP_MD_CTX* %scheme-object %scheme-object) => :integer)
```

Calls OpenSSL `EVP_DigestSign` on the whole message vector, the third
argument. It writes the signature to the second argument, whose length is
the space available. Returns the signature length, or `0` on failure,
including a buffer that is too small. Initialize the context with
[EVP_DigestSignInit](#evp_digestsigninit) first. Use
[digest-sign!](pkey.md#digest-sign).

#### EVP_DigestSignInit

```scheme def
(def-C-lambda EVP_DigestSignInit (EVP_MD_CTX* EVP_PKEY*) int)
(def (EVP_DigestSignInit %EVP_MD_CTX* %EVP_PKEY*) => :integer)
```

Calls OpenSSL `EVP_DigestSignInit` with the key and no digest, engine or
public-key context, which suits algorithms such as Ed25519 that sign the
message directly. Returns `1` on success and `0` or a negative value on
failure.

#### EVP_DigestSignRange

```scheme def
(def-C-lambda EVP_DigestSignRange (EVP_MD_CTX* scheme-object scheme-object unsigned-long unsigned-long) int)
(def (EVP_DigestSignRange %EVP_MD_CTX* %scheme-object %scheme-object %unsigned-long %unsigned-long) => :integer)
```

Like [EVP_DigestSign](#evp_digestsign), but signs the message bytes from
`start` up to but excluding `end`. Returns the signature length, or `0` when
the range is invalid or signing fails. The signature vector is not
shrunk. Use [digest-sign-range!](pkey.md#digest-sign-range).

#### EVP_DigestUpdate

```scheme def
(def-C-lambda EVP_DigestUpdate (EVP_MD_CTX* scheme-object int int) int)
(def (EVP_DigestUpdate %EVP_MD_CTX* %scheme-object %int %int) => :integer)
```

Calls OpenSSL `EVP_DigestUpdate` on the bytes of the vector from `start` up
to but excluding `end`. Returns `1` on success and `0` on failure. The
binding checks no bounds. Use [digest-update!](digest.md#digest-update).

#### EVP_DigestVerify

```scheme def
(def-C-lambda EVP_DigestVerify (EVP_MD_CTX* scheme-object scheme-object) int)
(def (EVP_DigestVerify %EVP_MD_CTX* %scheme-object %scheme-object) => :integer)
```

Calls OpenSSL `EVP_DigestVerify` with the whole signature vector, the
second argument, and the whole message vector, the third. Returns `1` when
the signature is valid, `0` when it is not, and a negative value on other
errors. Initialize the context with
[EVP_DigestVerifyInit](#evp_digestverifyinit) first. Use
[digest-verify!](pkey.md#digest-verify).

#### EVP_DigestVerifyInit

```scheme def
(def-C-lambda EVP_DigestVerifyInit (EVP_MD_CTX* EVP_PKEY*) int)
(def (EVP_DigestVerifyInit %EVP_MD_CTX* %EVP_PKEY*) => :integer)
```

Calls OpenSSL `EVP_DigestVerifyInit` with the key and no digest, engine or
public-key context. Returns `1` on success and `0` or a negative value on
failure.

#### EVP_DigestVerifyRange

```scheme def
(def-C-lambda EVP_DigestVerifyRange (EVP_MD_CTX* scheme-object unsigned-long unsigned-long scheme-object unsigned-long unsigned-long) int)
(def (EVP_DigestVerifyRange %EVP_MD_CTX* %scheme-object %unsigned-long %unsigned-long %scheme-object %unsigned-long %unsigned-long) => :integer)
```

Like [EVP_DigestVerify](#evp_digestverify), on ranges. The arguments are
the context, the signature vector with its `start` and `end`, then the
message vector with its `start` and `end`. Returns `-1` when either range
is invalid, and otherwise the result of `EVP_DigestVerify`. Use
[digest-verify-range!](pkey.md#digest-verify-range).

#### EVP_EncryptFinal

```scheme def
(def-C-lambda EVP_EncryptFinal (EVP_CIPHER_CTX* scheme-object int) int)
(def (EVP_EncryptFinal %EVP_CIPHER_CTX* %scheme-object %int) => :integer)
```

Calls OpenSSL `EVP_EncryptFinal_ex`. Writes the last block, including any
padding, to the output vector at the offset. Returns the number of bytes
written, at most one block, or `-1` on failure. The context is not freed.
Use [encrypt-final!](cipher.md#encrypt-final).

#### EVP_EncryptInit

```scheme def
(def-C-lambda EVP_EncryptInit (EVP_CIPHER_CTX* EVP_CIPHER* scheme-object scheme-object) int)
(def (EVP_EncryptInit %EVP_CIPHER_CTX* %EVP_CIPHER* %scheme-object %scheme-object) => :integer)
```

Calls OpenSSL `EVP_EncryptInit_ex` with no engine. The arguments are the
context, the cipher descriptor, the key and the initialization vector, both
byte vectors. The binding passes only their data, so their lengths must
match the cipher's key and IV lengths. Returns `1` on success and `0` on
failure. Use [encrypt-init!](cipher.md#encrypt-init), which checks the
lengths.

#### EVP_EncryptUpdate

```scheme def
(def-C-lambda EVP_EncryptUpdate (EVP_CIPHER_CTX* scheme-object int scheme-object int int) int)
(def (EVP_EncryptUpdate %EVP_CIPHER_CTX* %scheme-object %int %scheme-object %int %int) => :integer)
```

Calls OpenSSL `EVP_EncryptUpdate`. The arguments are the context, the
output vector and the offset to write at, then the input vector and the
`start` and `end` of the range to encrypt. Returns the number of bytes
written, or `-1` on failure. The output needs room for the input length
plus the block size minus one; the binding checks no bounds. Use
[encrypt-update!](cipher.md#encrypt-update).

#### EVP_get_cipherbyname

```scheme def
(def-C-lambda EVP_get_cipherbyname (char-string) EVP_CIPHER*)
```

Look up a cipher descriptor by name.

#### EVP_get_cipherbynid

```scheme def
(def-C-lambda EVP_get_cipherbynid (int) EVP_CIPHER*)
```

Look up a cipher descriptor by numeric identifier.

#### EVP_get_digestbyname

```scheme def
(def-C-lambda EVP_get_digestbyname (char-string) EVP_MD*)
```

Look up a digest descriptor by name.

#### EVP_get_digestbynid

```scheme def
(def-C-lambda EVP_get_digestbynid (int) EVP_MD*)
```

Look up a digest descriptor by numeric identifier.

#### EVP_keccak256

```scheme def
(EVP_keccak256)
```

Return `#f`. The backend currently provides no Keccak-256 descriptor through this
binding.

#### EVP_md5

```scheme def
(EVP_md5)
```

Return the digest descriptor for MD5.

#### EVP_MD?

```scheme def
(EVP_MD? value)
```

Test whether the value represents a digest algorithm.

#### EVP_MD_block_size

```scheme def
(def-C-lambda EVP_MD_block_size (EVP_MD*) int)
(def (EVP_MD_block_size arg) => :integer)
```

Wraps OpenSSL `EVP_MD_block_size` on an `EVP_MD*` descriptor. Returns the
block size of the hash in bytes, for example `64` for SHA-256.

#### EVP_MD_CTX?

```scheme def
(EVP_MD_CTX? value)
```

Test whether the value represents a digest context.

#### EVP_MD_CTX_block_size

```scheme def
(def-C-lambda EVP_MD_CTX_block_size (EVP_MD_CTX*) int)
(def (EVP_MD_CTX_block_size arg) => :integer)
```

Wraps OpenSSL `EVP_MD_CTX_block_size` on an `EVP_MD_CTX*`. Returns the
block size in bytes of the context's digest.

#### EVP_MD_CTX_copy

```scheme def
(def-C-lambda EVP_MD_CTX_copy (EVP_MD_CTX* EVP_MD_CTX*) int)
(def (EVP_MD_CTX_copy %EVP_MD_CTX* %EVP_MD_CTX*) => :integer)
```

Calls OpenSSL `EVP_MD_CTX_copy_ex`. Copies the digest state of the second
context into the first, which must already be allocated, for example with
[EVP_MD_CTX_new](#evp_md_ctx_new). Returns `1` on success and `0` on
failure. Use [digest-copy](digest.md#digest-copy).

#### EVP_MD_CTX_md

```scheme def
(def-C-lambda EVP_MD_CTX_md (EVP_MD_CTX*) EVP_MD* "ffi_EVP_MD_CTX_md")
```

Return the digest algorithm associated with this context.

#### EVP_MD_CTX_new

```scheme def
(def-C-lambda EVP_MD_CTX_new () EVP_MD_CTX*)
```

Allocate a fresh digest context for subsequent initialization.

#### EVP_MD_CTX_set_pkey_ctx

```scheme def
(def-C-lambda EVP_MD_CTX_set_pkey_ctx (EVP_MD_CTX* EVP_PKEY_CTX*) void)
```

Associate a public-key operation context with this digest context.

#### EVP_MD_CTX_size

```scheme def
(def-C-lambda EVP_MD_CTX_size (EVP_MD_CTX*) int)
(def (EVP_MD_CTX_size arg) => :integer)
```

Wraps OpenSSL `EVP_MD_CTX_size` on an `EVP_MD_CTX*`. Returns the output
size in bytes of the context's digest. For the extendable-output SHAKE
algorithms the current OpenSSL returns `-1`.

#### EVP_MD_CTX_type

```scheme def
(def-C-lambda EVP_MD_CTX_type (EVP_MD_CTX*) int)
(def (EVP_MD_CTX_type arg) => :integer)
```

Wraps OpenSSL `EVP_MD_CTX_type` on an `EVP_MD_CTX*`. Returns the numeric
identifier of the context's digest.

#### EVP_MD_name

```scheme def
(def-C-lambda EVP_MD_name (EVP_MD*) char-string)
```

Return the name associated with this digest descriptor.

#### EVP_MD_pkey_type

```scheme def
(def-C-lambda EVP_MD_pkey_type (EVP_MD*) int)
(def (EVP_MD_pkey_type arg) => :integer)
```

Wraps OpenSSL `EVP_MD_pkey_type` on an `EVP_MD*` descriptor. Returns the
numeric identifier of the public-key signature algorithm associated with
the digest.

#### EVP_MD_size

```scheme def
(def-C-lambda EVP_MD_size (EVP_MD*) int)
(def (EVP_MD_size arg) => :integer)
```

Wraps OpenSSL `EVP_MD_size` on an `EVP_MD*` descriptor. Returns the output
size in bytes, for example `32` for SHA-256. Use
[digest-size](digest.md#digest-size) from Gerbil code.

#### EVP_MD_type

```scheme def
(def-C-lambda EVP_MD_type (EVP_MD*) int)
(def (EVP_MD_type arg) => :integer)
```

Wraps OpenSSL `EVP_MD_type` on an `EVP_MD*` descriptor. Returns the
algorithm's numeric identifier, which
[EVP_get_digestbynid](#evp_get_digestbynid) accepts.

#### EVP_MD_usable

```scheme def
(def-C-lambda EVP_MD_usable (EVP_MD*) bool)
(def (EVP_MD_usable %EVP_MD*) => :boolean)
```

Return `#t` when a digest context can be initialized with the descriptor.
OpenSSL 3 returns descriptors for digests, such as whirlpool, that only the
legacy provider implements; without that provider loaded they can't be used.
The probe keeps its errors out of OpenSSL's error queue.
[`Digest::NAME-available?`](digest.md#one-shot-digests) uses it.

```scheme
> (EVP_MD_usable (EVP_sha256))
#t
> (EVP_MD_usable (EVP_whirlpool)) ; no legacy provider
#f
```

#### EVP_MD_xof

```scheme def
(def-C-lambda EVP_MD_xof (EVP_MD*) bool)
(def (EVP_MD_xof %EVP_MD*) => :boolean)
```

Return `#t` when the descriptor has OpenSSL's `EVP_MD_FLAG_XOF`, that is, when
it is an extendable-output function such as SHAKE, whose output is finished
with [EVP_DigestFinalXOF](#evp_digestfinalxof) at any length.

```scheme
> (EVP_MD_xof (EVP_shake128))
#t
> (EVP_MD_xof (EVP_sha256))
#f
```

#### EVP_PKEY?

```scheme def
(EVP_PKEY? value)
```

Test whether the value represents a public-key object.

#### EVP_PKEY_CTX?

```scheme def
(EVP_PKEY_CTX? value)
```

Test whether the value represents a public-key operation context.

#### EVP_PKEY_CTX_dup

```scheme def
(def-C-lambda EVP_PKEY_CTX_dup (EVP_PKEY_CTX*) EVP_PKEY_CTX*)
```

Duplicate a public-key context with its current settings.

#### EVP_PKEY_CTX_new

```scheme def
(def-C-lambda EVP_PKEY_CTX_new (EVP_PKEY* ENGINE*) EVP_PKEY_CTX*)
```

Create a public-key operation context for an existing key.

#### EVP_PKEY_CTX_new_id

```scheme def
(def-C-lambda EVP_PKEY_CTX_new_id (int ENGINE*) EVP_PKEY_CTX*)
```

Create a public-key operation context for a numeric algorithm identifier.

#### EVP_PKEY_CTX_set1_pbe_pass

```scheme def
(def-C-lambda EVP_PKEY_CTX_set1_pbe_pass (EVP_PKEY_CTX* scheme-object) int)
(def (EVP_PKEY_CTX_set1_pbe_pass %EVP_PKEY_CTX* %scheme-object) => :integer)
```

Calls OpenSSL `EVP_PKEY_CTX_set1_pbe_pass` with the whole byte vector as
the password. OpenSSL keeps its own copy. Returns a positive value on
success, and `0` or a negative value on failure.

#### EVP_PKEY_CTX_set1_scrypt_salt

```scheme def
(def-C-lambda EVP_PKEY_CTX_set1_scrypt_salt (EVP_PKEY_CTX* scheme-object) int)
(def (EVP_PKEY_CTX_set1_scrypt_salt %EVP_PKEY_CTX* %scheme-object) => :integer)
```

Calls OpenSSL `EVP_PKEY_CTX_set1_scrypt_salt` with the whole byte vector as
the salt. OpenSSL keeps its own copy. Returns a positive value on success,
and `0` or a negative value on failure.

#### EVP_PKEY_CTX_set_scrypt_maxmem_bytes

```scheme def
(def-C-lambda EVP_PKEY_CTX_set_scrypt_maxmem_bytes (EVP_PKEY_CTX* unsigned-int64) int)
(def (EVP_PKEY_CTX_set_scrypt_maxmem_bytes arg arg) => :integer)
```

Wraps OpenSSL `EVP_PKEY_CTX_set_scrypt_maxmem_bytes`. The arguments are
an `EVP_PKEY_CTX*` and the memory limit in bytes as an unsigned 64-bit
integer. Derivation fails when the parameters need more memory than this.
Returns a positive value on success, and `0` or a negative value on
failure.

#### EVP_PKEY_CTX_set_scrypt_N

```scheme def
(def-C-lambda EVP_PKEY_CTX_set_scrypt_N (EVP_PKEY_CTX* unsigned-int64) int)
(def (EVP_PKEY_CTX_set_scrypt_N arg arg) => :integer)
```

Wraps OpenSSL `EVP_PKEY_CTX_set_scrypt_N`. The arguments are an
`EVP_PKEY_CTX*` and the cost parameter `N` as an unsigned 64-bit integer.
Returns a positive value on success, and `0` or a negative value when
OpenSSL rejects the value.

#### EVP_PKEY_CTX_set_scrypt_p

```scheme def
(def-C-lambda EVP_PKEY_CTX_set_scrypt_p (EVP_PKEY_CTX* unsigned-int64) int)
(def (EVP_PKEY_CTX_set_scrypt_p arg arg) => :integer)
```

Wraps OpenSSL `EVP_PKEY_CTX_set_scrypt_p`. The arguments are an
`EVP_PKEY_CTX*` and the parallelization parameter `p` as an unsigned 64-bit
integer. Returns a positive value on success, and `0` or a negative value
on failure.

#### EVP_PKEY_CTX_set_scrypt_r

```scheme def
(def-C-lambda EVP_PKEY_CTX_set_scrypt_r (EVP_PKEY_CTX* unsigned-int64) int)
(def (EVP_PKEY_CTX_set_scrypt_r arg arg) => :integer)
```

Wraps OpenSSL `EVP_PKEY_CTX_set_scrypt_r`. The arguments are an
`EVP_PKEY_CTX*` and the block size parameter `r` as an unsigned 64-bit
integer. Returns a positive value on success, and `0` or a negative value
on failure.

#### EVP_PKEY_derive

```scheme def
(def-C-lambda EVP_PKEY_derive (EVP_PKEY_CTX* scheme-object) int)
(def (EVP_PKEY_derive %EVP_PKEY_CTX* %scheme-object) => :integer)
```

Calls OpenSSL `EVP_PKEY_derive` and writes the result to the start of the
byte vector, asking for as many bytes as it holds. Returns the number of
bytes derived, or OpenSSL's result, `0` or negative, on failure. Use
[scrypt](kdf.md#scrypt).

#### EVP_PKEY_derive_init

```scheme def
(def-C-lambda EVP_PKEY_derive_init (EVP_PKEY_CTX*) int)
(def (EVP_PKEY_derive_init arg) => :integer)
```

Wraps OpenSSL `EVP_PKEY_derive_init` on an `EVP_PKEY_CTX*`. Returns `1` on
success, and `0` or a negative value on failure. [scrypt](kdf.md#scrypt)
calls it on a context from `(EVP_PKEY_CTX_new_id EVP_PKEY_SCRYPT #f)`.

#### EVP_PKEY_get_raw_private_key

```scheme def
(def-C-lambda EVP_PKEY_get_raw_private_key (EVP_PKEY* scheme-object) int)
(def (EVP_PKEY_get_raw_private_key %EVP_PKEY* %scheme-object) => :integer)
```

Calls OpenSSL `EVP_PKEY_get_raw_private_key`. Pass `#f` to get the length
of the raw key. Pass a byte vector to copy the key into its start; its
length is the space available. Returns the key length, or `0` on failure,
including algorithms without a raw form and a buffer that is too small. Use
[private-key->private-bytes](pkey.md#private-key-private-bytes).

#### EVP_PKEY_get_raw_public_key

```scheme def
(def-C-lambda EVP_PKEY_get_raw_public_key (EVP_PKEY* scheme-object) int)
(def (EVP_PKEY_get_raw_public_key %EVP_PKEY* %scheme-object) => :integer)
```

Calls OpenSSL `EVP_PKEY_get_raw_public_key`. Pass `#f` to get the length
of the raw key, or a byte vector to copy the key into its start. Returns the
key length, or `0` on failure. Use
[public-key->bytes](pkey.md#public-key-bytes) or
[private-key->public-bytes](pkey.md#private-key-public-bytes).

```scheme
(import :std/crypto/pkey)
(EVP_PKEY_get_raw_public_key (PrivKey-key (generate-ed25519-key)) #f) ; => 32
```

#### EVP_PKEY_keygen

```scheme def
(def-C-lambda EVP_PKEY_keygen (EVP_PKEY_CTX*) EVP_PKEY*)
```

Generate and return a key using the initialized context.

#### EVP_PKEY_keygen_init

```scheme def
(def-C-lambda EVP_PKEY_keygen_init (EVP_PKEY_CTX*) int)
(def (EVP_PKEY_keygen_init arg) => :integer)
```

Wraps OpenSSL `EVP_PKEY_keygen_init` on an `EVP_PKEY_CTX*`. Returns `1` on
success, and `0` or a negative value on failure; `-2` means the algorithm
does not support the operation. Follow it with
[EVP_PKEY_keygen](#evp_pkey_keygen). Use
[generate-ed25519-key](pkey.md#generate-ed25519-key).

#### EVP_PKEY_new_raw_private_key

```scheme def
(def-C-lambda EVP_PKEY_new_raw_private_key (int ENGINE* scheme-object) EVP_PKEY*)
```

Create a key handle from raw private key bytes for the named algorithm identifier.

#### EVP_PKEY_new_raw_public_key

```scheme def
(def-C-lambda EVP_PKEY_new_raw_public_key (int ENGINE* scheme-object) EVP_PKEY*)
```

Create a key handle from raw public key bytes for the named algorithm identifier.

#### EVP_PKEY_type

```scheme def
(def-C-lambda EVP_PKEY_type (EVP_PKEY*) int)
(def (EVP_PKEY_type %EVP_PKEY*) => :integer)
```

Calls OpenSSL `EVP_PKEY_get_base_id`. Returns the key's base algorithm
identifier, one of the [native constants](#native-constants) such as
`EVP_PKEY_ED25519`.

#### EVP_rc4

```scheme def
(def-C-lambda EVP_rc4 () EVP_CIPHER*)
```

Return the cipher descriptor for RC4.

#### EVP_ripemd160

```scheme def
(EVP_ripemd160)
```

Return the digest descriptor for RIPEMD160 when available in this build.

#### EVP_sha1

```scheme def
(def-C-lambda EVP_sha1 () EVP_MD*)
```

Return the digest descriptor for SHA1.

#### EVP_sha224

```scheme def
(def-C-lambda EVP_sha224 () EVP_MD*)
```

Return the digest descriptor for SHA224.

#### EVP_sha256

```scheme def
(def-C-lambda EVP_sha256 () EVP_MD*)
```

Return the digest descriptor for SHA256.

#### EVP_sha384

```scheme def
(def-C-lambda EVP_sha384 () EVP_MD*)
```

Return the digest descriptor for SHA384.

#### EVP_sha3_224

```scheme def
(def-C-lambda EVP_sha3_224 () EVP_MD*)
```

Return the digest descriptor for SHA3-224.

#### EVP_sha3_256

```scheme def
(def-C-lambda EVP_sha3_256 () EVP_MD*)
```

Return the digest descriptor for SHA3-256.

#### EVP_sha3_384

```scheme def
(def-C-lambda EVP_sha3_384 () EVP_MD*)
```

Return the digest descriptor for SHA3-384.

#### EVP_sha3_512

```scheme def
(def-C-lambda EVP_sha3_512 () EVP_MD*)
```

Return the digest descriptor for SHA3-512.

#### EVP_sha512

```scheme def
(def-C-lambda EVP_sha512 () EVP_MD*)
```

Return the digest descriptor for SHA512.

#### EVP_shake128

```scheme def
(def-C-lambda EVP_shake128 () EVP_MD*)
```

Return the digest descriptor for SHAKE128.

#### EVP_shake256

```scheme def
(def-C-lambda EVP_shake256 () EVP_MD*)
```

Return the digest descriptor for SHAKE256.

#### EVP_whirlpool

```scheme def
(EVP_whirlpool)
```

Return the digest descriptor for WHIRLPOOL when available in this build.

#### HMAC

```scheme def
(def-C-lambda HMAC (EVP_MD* scheme-object scheme-object int int scheme-object) int)
(def (HMAC %EVP_MD* %scheme-object %scheme-object %int %int %scheme-object) => :integer)
```

Calls OpenSSL `HMAC`. The arguments are the digest descriptor, the key
vector, the message vector with the `start` and `end` of the range to
authenticate, and the output vector. The whole key is used. The output
must hold [EVP_MD_size](#evp_md_size) bytes. Returns `1` on success and `0`
on failure. Use [hmac-digest](hmac.md#hmac-digest).

#### HMAC_CTX?

```scheme def
(HMAC_CTX? value)
```

Test whether the value represents an incremental HMAC context.

#### HMAC_CTX_new

```scheme def
(def-C-lambda HMAC_CTX_new () HMAC_CTX* "ffi_HMAC_CTX_new")
```

Allocate a context for computing a message authentication code incrementally. With OpenSSL 3 it is an `EVP_MAC` context for HMAC; with LibreSSL, an `HMAC_CTX`.

#### HMAC_Final

```scheme def
(def-C-lambda HMAC_Final (HMAC_CTX* scheme-object) int)
(def (HMAC_Final %HMAC_CTX* %scheme-object) => :integer)
```

Calls OpenSSL `HMAC_Final` and writes the code to the start of the byte
vector, which must hold the digest size. Returns `1` on success and `0` on
failure.

#### HMAC_Init

```scheme def
(def-C-lambda HMAC_Init (HMAC_CTX* scheme-object EVP_MD*) int)
(def (HMAC_Init %HMAC_CTX* %scheme-object %EVP_MD*) => :integer)
```

Calls OpenSSL `HMAC_Init_ex` with no engine. Sets up the `HMAC_CTX*` with
the whole key vector and the digest descriptor. Returns `1` on success and
`0` on failure. OpenSSL 3 deprecates the `HMAC_CTX` interface.

#### HMAC_Update

```scheme def
(def-C-lambda HMAC_Update (HMAC_CTX* scheme-object int int) int)
(def (HMAC_Update %HMAC_CTX* %scheme-object %int %int) => :integer)
```

Calls OpenSSL `HMAC_Update` on the bytes of the vector from `start` up to
but excluding `end`. Returns `1` on success and `0` on failure. The binding
checks no bounds.

#### OPENSSL_cleanse

```scheme def
(def-C-lambda OPENSSL_cleanse (scheme-object) void)
```

Overwrite the contents of the supplied byte vector in place.

#### RAND_bytes

```scheme def
(def-C-lambda RAND_bytes (scheme-object) int)
(def (RAND_bytes %scheme-object) => :integer)
```

Calls OpenSSL `RAND_bytes` to fill the whole byte vector with random
bytes from the public generator. Returns `1` on success, and `0` or `-1` on
failure. Use [random-bytes!](random.md#random-bytes-destructive).

#### RAND_priv_bytes

```scheme def
(def-C-lambda RAND_priv_bytes (scheme-object unsigned-int) int)
(def (RAND_priv_bytes %scheme-object %unsigned-int) => :integer)
```

Calls OpenSSL `RAND_priv_bytes_ex` with the default library context to
fill the whole byte vector from the private generator, meant for secret
values. The second argument is the minimum security strength in bits that
the generator must provide. Returns `1` on success, and `0` or `-1` on failure.
Use [random-bytes](random.md#random-bytes).

#### scrypt_job?

```scheme def
(scrypt_job? value)
```

Recognize the foreign pointer returned by [scrypt_start](#scrypt_start).

#### scrypt_job_error

```scheme def
(def-C-lambda scrypt_job_error (scrypt_job*) unsigned-long)
(def (scrypt_job_error %scrypt_job*) => :integer)
```

Return the OpenSSL error code that the worker took with `ERR_get_error`
when the job failed, and `0` otherwise. The worker clears its own error
queue, so this is the only record of the failure. Pass it to
[LibCryptoError](error.md#libcryptoerror) as [scrypt](kdf.md#scrypt) does.

#### scrypt_job_output

```scheme def
(def-C-lambda scrypt_job_output (scrypt_job* scheme-object) scheme-object)
```

After success, pass a byte vector of the requested output size. The call
copies the result, clears the native output buffer and returns the byte count.

#### scrypt_job_state

```scheme def
(def-C-lambda scrypt_job_state (scrypt_job*) int)
(def (scrypt_job_state %scrypt_job*) => :integer)
```

Return `0` while the job is queued or running, `1` when it succeeded and
`-1` when it failed. The read does not block; wait for the notification
descriptor passed to [scrypt_start](#scrypt_start) before polling again.

#### scrypt_pool_inherited?

```scheme def
(def-C-lambda scrypt_pool_inherited? () bool)
(def (scrypt_pool_inherited?) => :boolean)
```

Return `#t` when the calling process is not the one that first used the
worker pool, which happens in a child after `fork`. The child has the
pool's state but none of its threads, so [scrypt_start](#scrypt_start)
refuses jobs there. [scrypt](kdf.md#scrypt) checks this to report the
cause.

#### scrypt_start

```scheme def
(def-C-lambda scrypt_start (scheme-object scheme-object unsigned-long unsigned-int64 unsigned-int64
                            unsigned-int64 unsigned-int64 int int)
  scrypt_job*)
```

The arguments are the passphrase and salt byte vectors, output size, `N`,
`r`, `p`, memory limit, notification file descriptor and worker count.
On success the worker owns the descriptor and closes it after signaling
completion. On failure the caller retains it. Use [scrypt](kdf.md#scrypt)
to manage the pipe, wait for the worker and release the job.
