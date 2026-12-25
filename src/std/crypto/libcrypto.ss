;;; -*- Gerbil -*-
;;; © vyzo
;;; libcrypto FFI
(import :std/ffi)
(export #t)

(C-ffi-macrology)
(C-include "<openssl/crypto.h>"
           "<openssl/kdf.h>"
           "<openssl/evp.h>"
           "<openssl/err.h>"
           "<openssl/dh.h>"
           "<openssl/bn.h>"
           "<openssl/hmac.h>"
           "<openssl/rand.h>")
(C-declare #<<END-C
#if (OPENSSL_VERSION_MAJOR < 3)
#  error "OpenSSL v3 required"
#endif

#if defined (LIBRESSL_VERSION_NUMBER) && (LIBRESSL_VERSION_NUMBER < 0x3070000fL)
#  error "LibreSSL v3.7.0 or later required"
#endif

/* error strings */
__thread char openssl_error_buf[256];
static char *ffi_openssl_error_string(unsigned long err)
{
 ERR_error_string_n(err, openssl_error_buf, sizeof(openssl_error_buf));
 return openssl_error_buf;
}

/* digests */
/* OpenSSL 3 has no function component in error codes, and renames EVP_MD_CTX_md */
static const char *ffi_ERR_func_error_string (unsigned long err)
{
#ifdef LIBRESSL_VERSION_NUMBER
  return ERR_func_error_string (err);
#else
  return NULL;
#endif
}

static EVP_MD *ffi_EVP_MD_CTX_md (EVP_MD_CTX *ctx)
{
#ifdef LIBRESSL_VERSION_NUMBER
  return (EVP_MD*) EVP_MD_CTX_md (ctx);
#else
  return (EVP_MD*) EVP_MD_CTX_get0_md (ctx);
#endif
}

static ___SCMOBJ ffi_release_EVP_MD_CTX (void *ptr)
{
  EVP_MD_CTX_free ((EVP_MD_CTX*)ptr);
  return ___FIX (___NO_ERR);
}

static int ffi_EVP_DigestInit (EVP_MD_CTX *ctx, EVP_MD *type) {
  return EVP_DigestInit_ex (ctx, type, NULL);
}

static int ffi_EVP_DigestUpdate (EVP_MD_CTX *ctx, ___SCMOBJ bytes, int start, int end)
{
  return EVP_DigestUpdate (ctx, U8_DATA (bytes) + start, end - start);
}

static int ffi_EVP_DigestFinal (EVP_MD_CTX *ctx, ___SCMOBJ bytes)
{
  return EVP_DigestFinal_ex (ctx, U8_DATA (bytes), NULL);
}

/* whether the digest initializes under the current providers: OpenSSL 3 has
   descriptors for digests, such as whirlpool, that only the legacy provider implements.
   The mark keeps the probe's errors out of the queue. */
static int ffi_EVP_MD_usable (const EVP_MD *md)
{
  EVP_MD_CTX *ctx = EVP_MD_CTX_new ();
  int ok;
  if (ctx == NULL) return 0;
  ERR_set_mark ();
  ok = EVP_DigestInit_ex (ctx, md, NULL) == 1;
  ERR_pop_to_mark ();
  EVP_MD_CTX_free (ctx);
  return ok;
}

/* an XOF, such as SHAKE, writes as many bytes as the vector has */
static int ffi_EVP_DigestFinalXOF (EVP_MD_CTX *ctx, ___SCMOBJ bytes)
{
  return EVP_DigestFinalXOF (ctx, U8_DATA (bytes), U8_LEN (bytes));
}

/* ciphers */

/* like EVP_MD_CTX_create, no EVP_CIPHER_CTX_create available */
static EVP_CIPHER_CTX *ffi_create_EVP_CIPHER_CTX ()
{
  EVP_CIPHER_CTX *ctx = EVP_CIPHER_CTX_new ();
  if (ctx) {
    EVP_CIPHER_CTX_init (ctx);
  }
  return ctx;
}

/* like EVP_MD_CTX_destroy, no EVP_CIPHER_CTX_destroy available */
static ___SCMOBJ ffi_release_EVP_CIPHER_CTX (void *ptr)
{
  EVP_CIPHER_CTX_cleanup ((EVP_CIPHER_CTX*) ptr);
  EVP_CIPHER_CTX_free ((EVP_CIPHER_CTX*)ptr);
  return ___FIX (___NO_ERR);
}

static int ffi_EVP_EncryptInit (EVP_CIPHER_CTX *ctx, EVP_CIPHER *type,
                                ___SCMOBJ key, ___SCMOBJ iv)
{
  return EVP_EncryptInit_ex (ctx, type, NULL, U8_DATA (key), U8_DATA (iv));
}

static int ffi_EVP_EncryptUpdate (EVP_CIPHER_CTX *ctx,
                                  ___SCMOBJ out, int out_start,
                                  ___SCMOBJ in, int start, int end)
{
  int r, olen;
  r = EVP_EncryptUpdate (ctx, U8_DATA (out) + out_start, &olen,
                         U8_DATA (in) + start, end - start);
  if (r) {
    return olen;
  } else {
    return -1;
  }
}

static int ffi_EVP_EncryptFinal (EVP_CIPHER_CTX *ctx, ___SCMOBJ out, int start)
{
  int r, olen;
  r = EVP_EncryptFinal_ex (ctx, U8_DATA (out) + start, &olen);
  if (r) {
    return olen;
  } else {
    return -1;
  }
}

static int ffi_EVP_DecryptInit (EVP_CIPHER_CTX *ctx, EVP_CIPHER *type,
                                ___SCMOBJ key, ___SCMOBJ iv)
{
  return EVP_DecryptInit_ex (ctx, type, NULL, U8_DATA (key), U8_DATA (iv));
}

static int ffi_EVP_DecryptUpdate (EVP_CIPHER_CTX *ctx,
                                  ___SCMOBJ out, int out_start,
                                  ___SCMOBJ in, int start, int end)
{
  int r, olen;
  r = EVP_DecryptUpdate (ctx, U8_DATA (out) + out_start, &olen,
                         U8_DATA (in) + start, end - start);
  if (r) {
    return olen;
  } else {
    return -1;
  }
}

static int ffi_EVP_DecryptFinal (EVP_CIPHER_CTX *ctx, ___SCMOBJ out, int start)
{
  int r, olen;
  r = EVP_DecryptFinal_ex (ctx, U8_DATA (out) + start, &olen);
  if (r) {
    return olen;
  } else {
    return -1;
  }
}

/* AEAD ciphers whose tag is read after and set before finalization;
   CCM is excluded because it needs the message length up front. */
static int ffi_EVP_CIPHER_aead_p (EVP_CIPHER *type)
{
  return (EVP_CIPHER_flags (type) & EVP_CIPH_FLAG_AEAD_CIPHER)
    && EVP_CIPHER_mode (type) != EVP_CIPH_CCM_MODE;
}

/* additional authenticated data: an update without output */
static int ffi_EVP_CipherUpdateAAD (EVP_CIPHER_CTX *ctx,
                                    ___SCMOBJ in, int start, int end)
{
  int olen;
  if (EVP_CipherUpdate (ctx, NULL, &olen, U8_DATA (in) + start, end - start)) {
    return olen;
  } else {
    return -1;
  }
}

static int ffi_EVP_CIPHER_CTX_get_tag (EVP_CIPHER_CTX *ctx, ___SCMOBJ tag)
{
  return EVP_CIPHER_CTX_ctrl (ctx, EVP_CTRL_AEAD_GET_TAG,
                              U8_LEN (tag), U8_DATA (tag));
}

static int ffi_EVP_CIPHER_CTX_set_tag (EVP_CIPHER_CTX *ctx, ___SCMOBJ tag)
{
  return EVP_CIPHER_CTX_ctrl (ctx, EVP_CTRL_AEAD_SET_TAG,
                              U8_LEN (tag), U8_DATA (tag));
}

/* hmac: OpenSSL 3 deprecates HMAC_CTX for EVP_MAC, which LibreSSL lacks */
#ifdef LIBRESSL_VERSION_NUMBER
typedef HMAC_CTX ffi_HMAC_CTX;

static ffi_HMAC_CTX *ffi_HMAC_CTX_new (void)
{
  return HMAC_CTX_new ();
}

static ___SCMOBJ ffi_release_HMAC_CTX (void *ptr)
{
  HMAC_CTX_free ((HMAC_CTX*) ptr);
  return ___FIX (___NO_ERR);
}

static int ffi_HMAC_Init (ffi_HMAC_CTX *ctx, ___SCMOBJ key, EVP_MD *type)
{
  return HMAC_Init_ex (ctx, U8_DATA (key), U8_LEN (key), type, NULL);
}

static int ffi_HMAC_Update (ffi_HMAC_CTX *ctx, ___SCMOBJ bytes, int start, int end)
{
  return HMAC_Update (ctx, U8_DATA (bytes) + start, end - start);
}

static int ffi_HMAC_Final (ffi_HMAC_CTX *ctx, ___SCMOBJ bytes)
{
  return HMAC_Final (ctx, U8_DATA (bytes), NULL);
}
#else
#include <openssl/core_names.h>
#include <openssl/params.h>
typedef EVP_MAC_CTX ffi_HMAC_CTX;

static ffi_HMAC_CTX *ffi_HMAC_CTX_new (void)
{
  EVP_MAC *mac = EVP_MAC_fetch (NULL, OSSL_MAC_NAME_HMAC, NULL);
  EVP_MAC_CTX *ctx = mac ? EVP_MAC_CTX_new (mac) : NULL;
  /* the context holds its own reference to the algorithm */
  EVP_MAC_free (mac);
  return ctx;
}

static ___SCMOBJ ffi_release_HMAC_CTX (void *ptr)
{
  EVP_MAC_CTX_free ((EVP_MAC_CTX*) ptr);
  return ___FIX (___NO_ERR);
}

static int ffi_HMAC_Init (ffi_HMAC_CTX *ctx, ___SCMOBJ key, EVP_MD *type)
{
  OSSL_PARAM params[2];
  params[0] = OSSL_PARAM_construct_utf8_string (OSSL_MAC_PARAM_DIGEST,
                                                (char*) EVP_MD_get0_name (type), 0);
  params[1] = OSSL_PARAM_construct_end ();
  return EVP_MAC_init (ctx, U8_DATA (key), U8_LEN (key), params);
}

static int ffi_HMAC_Update (ffi_HMAC_CTX *ctx, ___SCMOBJ bytes, int start, int end)
{
  return EVP_MAC_update (ctx, U8_DATA (bytes) + start, end - start);
}

static int ffi_HMAC_Final (ffi_HMAC_CTX *ctx, ___SCMOBJ bytes)
{
  size_t len;
  return EVP_MAC_final (ctx, U8_DATA (bytes), &len, U8_LEN (bytes));
}
#endif

static int ffi_HMAC (EVP_MD *type, ___SCMOBJ key, ___SCMOBJ bytes, int start, int end, ___SCMOBJ digest)
{
  return HMAC (type, U8_DATA (key), U8_LEN (key), U8_DATA (bytes) + start, end - start, U8_DATA (digest), NULL) != NULL;
}

/* bn */
static ___SCMOBJ ffi_BN_free (void *bn)
{
 BN_free ((BIGNUM *)bn);
 return ___FIX (___NO_ERR);
}

static BIGNUM *ffi_BN_bin2bn (___SCMOBJ data, int start, int end)
{
  return BN_bin2bn (U8_DATA (data) + start, end -start, NULL);
}

static int ffi_BN_bn2bin (BIGNUM *bn, ___SCMOBJ data)
{
 return BN_bn2bin (bn, U8_DATA (data));
}

/* pkey */
#ifndef ___GERBIL_FFI_RELEASE_PKEY
#define ___GERBIL_FFI_RELEASE_PKEY
static ___SCMOBJ ffi_release_EVP_PKEY (void *ptr)
{
  EVP_PKEY_free ((EVP_PKEY*)ptr);
  return ___FIX (___NO_ERR);
}
#endif

static ___SCMOBJ ffi_release_EVP_PKEY_CTX (void *ptr)
{
  EVP_PKEY_CTX_free ((EVP_PKEY_CTX*)ptr);
  return ___FIX (___NO_ERR);
}

static EVP_PKEY* ffi_EVP_PKEY_keygen (EVP_PKEY_CTX* ctx)
{
  EVP_PKEY* pkey = NULL;
  if (EVP_PKEY_keygen(ctx, &pkey) == 1) {
    return pkey;
  } else {
    return NULL;
  }
}

static EVP_PKEY *ffi_EVP_PKEY_new_raw_private_key (int type, ENGINE* e, ___SCMOBJ o)
{
  return EVP_PKEY_new_raw_private_key(type, e, U8_DATA(o), (size_t)U8_LEN(o));
}
static EVP_PKEY *ffi_EVP_PKEY_new_raw_public_key (int type, ENGINE* e, ___SCMOBJ o)
{
  return EVP_PKEY_new_raw_public_key(type, e, U8_DATA(o), (size_t)U8_LEN(o));
}
static int ffi_EVP_PKEY_get_raw_private_key (EVP_PKEY* pkey, ___SCMOBJ o)
{
  size_t len = 0;
  if ((void*)o == (void*)___FAL) {
    return EVP_PKEY_get_raw_private_key(pkey, NULL, &len) ? (int)len : 0;
  } else {
    len = U8_LEN(o);
    return EVP_PKEY_get_raw_private_key(pkey, U8_DATA(o), &len) ? (int)len : 0;
  }
}
static int ffi_EVP_PKEY_get_raw_public_key (EVP_PKEY* pkey, ___SCMOBJ o)
{
  size_t len = 0;
  if ((void*)o == (void*)___FAL) {
    return EVP_PKEY_get_raw_public_key(pkey, NULL, &len) ? (int)len : 0;
  } else {
    len = U8_LEN(o);
    return EVP_PKEY_get_raw_public_key(pkey, U8_DATA(o), &len) ? (int)len : 0;
  }
}
static int ffi_EVP_DigestSign(EVP_MD_CTX *ctx, ___SCMOBJ sig, ___SCMOBJ tbs)
{
  size_t siglen = U8_LEN(sig);
  return EVP_DigestSign(ctx, U8_DATA(sig), &siglen, U8_DATA(tbs), U8_LEN(tbs)) ? siglen : 0;
}
static int ffi_EVP_DigestVerify(EVP_MD_CTX *ctx, ___SCMOBJ sig, ___SCMOBJ tbs)
{
  return EVP_DigestVerify(ctx, U8_DATA(sig), U8_LEN(sig), U8_DATA(tbs), U8_LEN(tbs));
}

/* Range variants preserve caller-owned buffers and never shrink signatures. */
static int ffi_EVP_DigestSignRange(EVP_MD_CTX *ctx, ___SCMOBJ sig, ___SCMOBJ tbs,
                                  unsigned long start, unsigned long end)
{
  size_t siglen = U8_LEN(sig);
  if (start > end || end > (unsigned long)U8_LEN(tbs)) return 0;
  return EVP_DigestSign(ctx, U8_DATA(sig), &siglen,
                        U8_DATA(tbs) + start, end - start) == 1 ? (int)siglen : 0;
}
static int ffi_EVP_DigestVerifyRange(EVP_MD_CTX *ctx, ___SCMOBJ sig,
                                    unsigned long sigstart, unsigned long sigend,
                                    ___SCMOBJ tbs, unsigned long start, unsigned long end)
{
  if (start > end || end > (unsigned long)U8_LEN(tbs) ||
      sigstart > sigend || sigend > (unsigned long)U8_LEN(sig)) return -1;
  return EVP_DigestVerify(ctx, U8_DATA(sig) + sigstart, sigend - sigstart,
                          U8_DATA(tbs) + start, end - start);
}

static int ffi_EVP_DigestSignInit(EVP_MD_CTX *ctx, EVP_PKEY *pkey)
{
 return EVP_DigestSignInit(ctx, NULL, NULL, NULL, pkey);
}

static int ffi_EVP_DigestVerifyInit(EVP_MD_CTX *ctx, EVP_PKEY *pkey)
{
 return EVP_DigestVerifyInit(ctx, NULL, NULL, NULL, pkey);
}

static int ffi_EVP_PKEY_CTX_set1_pbe_pass(EVP_PKEY_CTX *ctx, ___SCMOBJ pass)
{
 return EVP_PKEY_CTX_set1_pbe_pass(ctx, U8_DATA(pass), U8_LEN(pass));
}

static int ffi_EVP_PKEY_CTX_set1_scrypt_salt(EVP_PKEY_CTX *ctx, ___SCMOBJ salt)
{
 return EVP_PKEY_CTX_set1_scrypt_salt(ctx, U8_DATA(salt), U8_LEN(salt));
}

/* scrypt on worker threads, so that the Gambit threads keep running. A job has copies of
 * the passphrase and the salt, as the heap moves, and two references: one for the worker,
 * and one for the Scheme object. The worker writes a byte to fd when the job is done.
 * Up to `target` workers take jobs from a queue; they start on first use, and the ones over
 * the target exit. */
#include <pthread.h>
#include <signal.h>
#include <unistd.h>
#include <errno.h>
#include <string.h>

typedef struct ffi_scrypt_job {
 struct ffi_scrypt_job *next;   /* in the queue */
 int refs;
 int state;                     /* 0 until it is done, 1 when it worked, -1 when it failed */
 int fd;
 unsigned long error;
 uint64_t N, r, p, maxmem;
 unsigned char *pass, *salt, *out;
 size_t passlen, saltlen, outlen, size;
} ffi_scrypt_job;

static struct {
 pthread_mutex_t mx;
 pthread_cond_t cv;
 struct ffi_scrypt_job *head, *tail;
 int target, running, idle;
} ffi_scrypt_pool = { PTHREAD_MUTEX_INITIALIZER, PTHREAD_COND_INITIALIZER, NULL, NULL, 0, 0, 0 };

static void ffi_scrypt_job_unref(struct ffi_scrypt_job *job)
{
 if (__atomic_sub_fetch(&job->refs, 1, __ATOMIC_ACQ_REL) == 0) {
  OPENSSL_clear_free(job->pass, job->passlen + 1);
  OPENSSL_clear_free(job->salt, job->saltlen + 1);
  OPENSSL_clear_free(job->out, job->size + 1);
  free(job);
 }
}

static ___SCMOBJ ffi_release_scrypt_job(void *ptr)
{
 ffi_scrypt_job_unref((struct ffi_scrypt_job *)ptr);
 return ___FIX(___NO_ERR);
}

static void ffi_scrypt_run(struct ffi_scrypt_job *job)
{
 EVP_PKEY_CTX *pctx = EVP_PKEY_CTX_new_id(EVP_PKEY_SCRYPT, NULL);
 size_t outlen = job->size;
 int ok = pctx
  && EVP_PKEY_derive_init(pctx) > 0
  && EVP_PKEY_CTX_set1_pbe_pass(pctx, job->pass, job->passlen) > 0
  && EVP_PKEY_CTX_set1_scrypt_salt(pctx, job->salt, job->saltlen) > 0
  && EVP_PKEY_CTX_set_scrypt_N(pctx, job->N) > 0
  && EVP_PKEY_CTX_set_scrypt_r(pctx, job->r) > 0
  && EVP_PKEY_CTX_set_scrypt_p(pctx, job->p) > 0
  && (job->maxmem == 0 || EVP_PKEY_CTX_set_scrypt_maxmem_bytes(pctx, job->maxmem) > 0)
  && EVP_PKEY_derive(pctx, job->out, &outlen) > 0;
 if (ok) {
  job->outlen = outlen;
 } else {
  job->error = ERR_get_error();
  OPENSSL_cleanse(job->out, job->size);
 }
 EVP_PKEY_CTX_free(pctx);
 ERR_clear_error();
 __atomic_store_n(&job->state, ok ? 1 : -1, __ATOMIC_RELEASE);
 char byte = 0;
 while (write(job->fd, &byte, 1) < 0 && errno == EINTR);
 close(job->fd);
 ffi_scrypt_job_unref(job);
}

static void *ffi_scrypt_worker(void *arg)
{
 (void)arg;
 pthread_mutex_lock(&ffi_scrypt_pool.mx);
 for (;;) {
  if (ffi_scrypt_pool.running > ffi_scrypt_pool.target) break;
  struct ffi_scrypt_job *job = ffi_scrypt_pool.head;
  if (!job) {
   ffi_scrypt_pool.idle++;
   pthread_cond_wait(&ffi_scrypt_pool.cv, &ffi_scrypt_pool.mx);
   ffi_scrypt_pool.idle--;
   continue;
  }
  ffi_scrypt_pool.head = job->next;
  if (!ffi_scrypt_pool.head) ffi_scrypt_pool.tail = NULL;
  pthread_mutex_unlock(&ffi_scrypt_pool.mx);
  ffi_scrypt_run(job);
  pthread_mutex_lock(&ffi_scrypt_pool.mx);
 }
 ffi_scrypt_pool.running--;
 pthread_mutex_unlock(&ffi_scrypt_pool.mx);
 OPENSSL_thread_stop();
 return NULL;
}

/* Only fork followed by exec is supported once the pool is in use. A child
 * inherits the queue and pipes, but none of the threads that own them.
 * Reject submissions before touching the inherited mutex. */
static pthread_once_t ffi_scrypt_once = PTHREAD_ONCE_INIT;
static pid_t ffi_scrypt_owner;
static void ffi_scrypt_init(void)
{
 ffi_scrypt_owner = getpid();
}

static int ffi_scrypt_pool_inherited(void)
{
 pthread_once(&ffi_scrypt_once, ffi_scrypt_init);
 return ffi_scrypt_owner != getpid();
}

/* with the lock; => 0 or an error of pthread_create */
static int ffi_scrypt_spawn_worker(void)
{
 /* The signals of the process are for the Gambit thread, such as its timer. */
 sigset_t all, old;
 sigfillset(&all);
 pthread_attr_t attr;
 pthread_t thread;
 int err = pthread_attr_init(&attr);
 if (err != 0) return err;
 pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED);
 pthread_sigmask(SIG_SETMASK, &all, &old);
 err = pthread_create(&thread, &attr, ffi_scrypt_worker, NULL);
 pthread_sigmask(SIG_SETMASK, &old, NULL);
 pthread_attr_destroy(&attr);
 if (err == 0) ffi_scrypt_pool.running++;
 return err;
}

/* Queue a job for up to `workers` worker threads. NULL if it couldn't; then fd is still the
 * caller's. */
static struct ffi_scrypt_job *ffi_scrypt_start(___SCMOBJ pass, ___SCMOBJ salt, size_t size,
                                               uint64_t N, uint64_t r, uint64_t p,
                                               uint64_t maxmem, int fd, int workers)
{
 if (ffi_scrypt_pool_inherited()) return NULL;
 struct ffi_scrypt_job *job = calloc(1, sizeof(*job));
 if (!job) return NULL;
 job->passlen = U8_LEN(pass);
 job->saltlen = U8_LEN(salt);
 job->size = size;
 job->pass = OPENSSL_malloc(job->passlen + 1);
 job->salt = OPENSSL_malloc(job->saltlen + 1);
 job->out = OPENSSL_zalloc(size + 1);
 if (!job->pass || !job->salt || !job->out) {
  job->refs = 1;
  ffi_scrypt_job_unref(job);
  return NULL;
 }
 memcpy(job->pass, U8_DATA(pass), job->passlen);
 memcpy(job->salt, U8_DATA(salt), job->saltlen);
 job->N = N; job->r = r; job->p = p; job->maxmem = maxmem;
 job->fd = fd;
 job->refs = 2;

 pthread_mutex_lock(&ffi_scrypt_pool.mx);
 int fewer = workers < ffi_scrypt_pool.target;
 ffi_scrypt_pool.target = workers;
 if (ffi_scrypt_pool.idle == 0 && ffi_scrypt_pool.running < workers
     && ffi_scrypt_spawn_worker() != 0 && ffi_scrypt_pool.running == 0) {
  pthread_mutex_unlock(&ffi_scrypt_pool.mx);
  job->refs = 1;
  ffi_scrypt_job_unref(job);
  return NULL;
 }
 if (ffi_scrypt_pool.tail) ffi_scrypt_pool.tail->next = job;
 else ffi_scrypt_pool.head = job;
 ffi_scrypt_pool.tail = job;
 /* the ones over the target wake up to exit */
 if (fewer) pthread_cond_broadcast(&ffi_scrypt_pool.cv);
 else pthread_cond_signal(&ffi_scrypt_pool.cv);
 pthread_mutex_unlock(&ffi_scrypt_pool.mx);
 return job;
}

static int ffi_scrypt_job_state(struct ffi_scrypt_job *job)
{
 return __atomic_load_n(&job->state, __ATOMIC_ACQUIRE);
}

static unsigned long ffi_scrypt_job_error(struct ffi_scrypt_job *job)
{
 return job->error;
}

static ___SCMOBJ ffi_scrypt_job_output(struct ffi_scrypt_job *job, ___SCMOBJ output)
{
 memcpy(U8_DATA(output), job->out, job->outlen);
 OPENSSL_cleanse(job->out, job->size);
 return ___FIX(job->outlen);
}

static int ffi_EVP_PKEY_derive(EVP_PKEY_CTX *ctx, ___SCMOBJ output)
{
 size_t outlen = U8_LEN(output);
 int r = EVP_PKEY_derive(ctx, U8_DATA(output), &outlen);
 if (r > 0) {
  return (int)outlen;
 }
 return r;
}

/* randomness */
static int ffi_RAND_bytes (___SCMOBJ bytes)
{
  return RAND_bytes (U8_DATA (bytes), U8_LEN(bytes));
}

static int ffi_RAND_priv_bytes (___SCMOBJ bytes, unsigned strength)
{
  return RAND_priv_bytes_ex (NULL, U8_DATA (bytes), U8_LEN(bytes), strength);
}


END-C
)

;; error handling
(def-C-lambda ERR_get_error () unsigned-long)
(def-C-lambda ERR_peek_last_error () unsigned-long)
(def-C-lambda ERR_lib_error_string (unsigned-long) char-string)
(def-C-lambda ERR_func_error_string (unsigned-long) char-string "ffi_ERR_func_error_string")
(def-C-lambda ERR_reason_error_string (unsigned-long) char-string)
(def-C-lambda ERR_error_string (unsigned-long) char-string "ffi_openssl_error_string")

;;; Memory
;; These raw byte-vector bindings require validated u8vector arguments.
(def-C-lambda CRYPTO_memcmp (scheme-object scheme-object) int
  "___result = U8_LEN(___arg1) == U8_LEN(___arg2) ? CRYPTO_memcmp(U8_DATA(___arg1), U8_DATA(___arg2), U8_LEN(___arg1)) : 1;")
(def-C-lambda OPENSSL_cleanse (scheme-object) void
  "OPENSSL_cleanse(U8_DATA(___arg1), U8_LEN(___arg1));")

;;; Engines
(def-C-type/pointer ENGINE)

;;; Message Digests
(def-C-type/pointer EVP_MD)
(def-C-type/pointer EVP_MD_CTX release: "ffi_release_EVP_MD_CTX")

(def-C-lambda EVP_MD_CTX_new () EVP_MD_CTX*)
(def-C-lambda EVP_DigestInit (EVP_MD_CTX* EVP_MD*) int "ffi_EVP_DigestInit")
(def-C-lambda EVP_DigestUpdate (EVP_MD_CTX* scheme-object int int) int "ffi_EVP_DigestUpdate")
(def-C-lambda EVP_DigestFinal (EVP_MD_CTX* scheme-object) int "ffi_EVP_DigestFinal")
(def-C-lambda EVP_DigestFinalXOF (EVP_MD_CTX* scheme-object) int "ffi_EVP_DigestFinalXOF")
(def-C-lambda EVP_MD_CTX_copy (EVP_MD_CTX* EVP_MD_CTX*) int "EVP_MD_CTX_copy_ex")

(defsyntax-case def-C-thunk/guard ()
  ((_ name return guard)
   (let ((name-str (symbol->string (stx-e #'name)))
         (guard-str (stx-e #'guard)))
     (with-syntax ((c-code
                    (string-append "\n"
                                   "#if " guard-str "\n"
                                   "___result = " name-str "();\n"
                                   "#else \n"
                                   "___result = NULL;\n"
                                   "#endif\n")))
       #'(def-C-lambda name () return c-code)))))

(def-C-thunk/guard EVP_md5 EVP_MD* "!defined(OPENSSL_NO_MD5)")
(def-C-lambda EVP_sha1 () EVP_MD*)
(def-C-lambda EVP_sha224 () EVP_MD*)
(def-C-lambda EVP_sha256 () EVP_MD*)
(def-C-lambda EVP_sha384 () EVP_MD*)
(def-C-lambda EVP_sha512 () EVP_MD*)
(def-C-thunk/guard EVP_ripemd160 EVP_MD* "!defined(OPENSSL_NO_RMD160)")
(def-C-thunk/guard EVP_whirlpool EVP_MD* "!defined(OPENSSL_NO_WHIRLPOOL)")
(def-C-thunk/guard EVP_blake2b512 EVP_MD* "!defined(OPENSSL_NO_BLAKE2)")
(def-C-thunk/guard EVP_blake2s256 EVP_MD* "!defined(OPENSSL_NO_BLAKE2)")
(def-C-lambda EVP_sha3_224 () EVP_MD*)
(def-C-lambda EVP_sha3_256 () EVP_MD*)
(def-C-lambda EVP_sha3_384 () EVP_MD*)
(def-C-lambda EVP_sha3_512 () EVP_MD*)
(def-C-lambda EVP_shake128 () EVP_MD*)
(def-C-lambda EVP_shake256 () EVP_MD*)
(def-C-thunk/guard EVP_keccak256 EVP_MD* "0") ;; still not available as of 3.0.10

(def-C-lambda EVP_MD_type (EVP_MD*) int)
(def-C-lambda EVP_MD_pkey_type (EVP_MD*) int)
(def-C-lambda EVP_MD_size (EVP_MD*) int)
(def-C-lambda EVP_MD_block_size (EVP_MD*) int)
(def-C-lambda EVP_MD_name (EVP_MD*) char-string)
(def-C-lambda EVP_MD_usable (EVP_MD*) bool "ffi_EVP_MD_usable")
(def-C-lambda EVP_MD_xof (EVP_MD*) bool
  "___return ((EVP_MD_flags (___arg1) & EVP_MD_FLAG_XOF) != 0);")

(def-C-lambda EVP_MD_CTX_md (EVP_MD_CTX*) EVP_MD* "ffi_EVP_MD_CTX_md")
(def-C-lambda EVP_MD_CTX_type (EVP_MD_CTX*) int)
(def-C-lambda EVP_MD_CTX_size (EVP_MD_CTX*) int)
(def-C-lambda EVP_MD_CTX_block_size (EVP_MD_CTX*) int)

(def-C-lambda EVP_get_digestbyname (char-string) EVP_MD*)
(def-C-lambda EVP_get_digestbynid (int) EVP_MD*)

;;; Ciphers

(def-C-type/pointer EVP_CIPHER)
(def-C-type/pointer EVP_CIPHER_CTX release: "ffi_release_EVP_CIPHER_CTX")

(def-C-lambda EVP_CIPHER_CTX_create () EVP_CIPHER_CTX* "ffi_create_EVP_CIPHER_CTX")
(def-C-lambda EVP_EncryptInit (EVP_CIPHER_CTX* EVP_CIPHER* scheme-object scheme-object) int "ffi_EVP_EncryptInit")
(def-C-lambda EVP_EncryptUpdate (EVP_CIPHER_CTX* scheme-object int scheme-object int int) int "ffi_EVP_EncryptUpdate")
(def-C-lambda EVP_EncryptFinal (EVP_CIPHER_CTX* scheme-object int) int "ffi_EVP_EncryptFinal")
(def-C-lambda EVP_DecryptInit (EVP_CIPHER_CTX* EVP_CIPHER* scheme-object scheme-object) int "ffi_EVP_DecryptInit")
(def-C-lambda EVP_DecryptUpdate (EVP_CIPHER_CTX* scheme-object int scheme-object int int) int "ffi_EVP_DecryptUpdate")
(def-C-lambda EVP_DecryptFinal (EVP_CIPHER_CTX* scheme-object int) int "ffi_EVP_DecryptFinal")
(def-C-lambda EVP_CIPHER_CTX_copy (EVP_CIPHER_CTX* EVP_CIPHER_CTX*) int "EVP_CIPHER_CTX_copy")
(def-C-lambda EVP_CIPHER_aead? (EVP_CIPHER*) bool "ffi_EVP_CIPHER_aead_p")
(def-C-lambda EVP_CipherUpdateAAD (EVP_CIPHER_CTX* scheme-object int int) int "ffi_EVP_CipherUpdateAAD")
(def-C-lambda EVP_CIPHER_CTX_get_tag (EVP_CIPHER_CTX* scheme-object) int "ffi_EVP_CIPHER_CTX_get_tag")
(def-C-lambda EVP_CIPHER_CTX_set_tag (EVP_CIPHER_CTX* scheme-object) int "ffi_EVP_CIPHER_CTX_set_tag")

(def-C-lambda EVP_rc4 () EVP_CIPHER*)

(def-C-lambda EVP_aes_128_ecb () EVP_CIPHER*)
(def-C-lambda EVP_aes_128_cbc () EVP_CIPHER*)
(def-C-lambda EVP_aes_128_cfb () EVP_CIPHER*)
(def-C-lambda EVP_aes_128_ofb () EVP_CIPHER*)
(def-C-lambda EVP_aes_128_ctr () EVP_CIPHER*)
(def-C-lambda EVP_aes_128_ccm () EVP_CIPHER*)
(def-C-lambda EVP_aes_128_gcm () EVP_CIPHER*)
(def-C-lambda EVP_aes_128_xts () EVP_CIPHER*)

(def-C-lambda EVP_aes_192_ecb () EVP_CIPHER*)
(def-C-lambda EVP_aes_192_cbc () EVP_CIPHER*)
(def-C-lambda EVP_aes_192_cfb () EVP_CIPHER*)
(def-C-lambda EVP_aes_192_ofb () EVP_CIPHER*)
(def-C-lambda EVP_aes_192_ctr () EVP_CIPHER*)
(def-C-lambda EVP_aes_192_ccm () EVP_CIPHER*)
(def-C-lambda EVP_aes_192_gcm () EVP_CIPHER*)

(def-C-lambda EVP_aes_256_ecb () EVP_CIPHER*)
(def-C-lambda EVP_aes_256_cbc () EVP_CIPHER*)
(def-C-lambda EVP_aes_256_cfb () EVP_CIPHER*)
(def-C-lambda EVP_aes_256_ofb () EVP_CIPHER*)
(def-C-lambda EVP_aes_256_ctr () EVP_CIPHER*)
(def-C-lambda EVP_aes_256_ccm () EVP_CIPHER*)
(def-C-lambda EVP_aes_256_gcm () EVP_CIPHER*)
(def-C-lambda EVP_aes_256_xts () EVP_CIPHER*)

(def-C-lambda EVP_camellia_128_ecb () EVP_CIPHER*)
(def-C-lambda EVP_camellia_128_cbc () EVP_CIPHER*)
(def-C-lambda EVP_camellia_128_cfb () EVP_CIPHER*)
(def-C-lambda EVP_camellia_128_ofb () EVP_CIPHER*)

(def-C-lambda EVP_camellia_192_ecb () EVP_CIPHER*)
(def-C-lambda EVP_camellia_192_cbc () EVP_CIPHER*)
(def-C-lambda EVP_camellia_192_cfb () EVP_CIPHER*)
(def-C-lambda EVP_camellia_192_ofb () EVP_CIPHER*)

(def-C-lambda EVP_camellia_256_ecb () EVP_CIPHER*)
(def-C-lambda EVP_camellia_256_cbc () EVP_CIPHER*)
(def-C-lambda EVP_camellia_256_cfb () EVP_CIPHER*)
(def-C-lambda EVP_camellia_256_ofb () EVP_CIPHER*)

(def-C-lambda EVP_cast5_ecb () EVP_CIPHER*)
(def-C-lambda EVP_cast5_cbc () EVP_CIPHER*)
(def-C-lambda EVP_cast5_cfb () EVP_CIPHER*)
(def-C-lambda EVP_cast5_ofb () EVP_CIPHER*)

(def-C-lambda EVP_bf_ecb () EVP_CIPHER*)
(def-C-lambda EVP_bf_cbc () EVP_CIPHER*)
(def-C-lambda EVP_bf_cfb () EVP_CIPHER*)
(def-C-lambda EVP_bf_ofb () EVP_CIPHER*)

(def-C-lambda EVP_CIPHER_nid (EVP_CIPHER*) int)
(def-C-lambda EVP_CIPHER_block_size (EVP_CIPHER*) int)
(def-C-lambda EVP_CIPHER_key_length (EVP_CIPHER*) int)
(def-C-lambda EVP_CIPHER_iv_length (EVP_CIPHER*) int)
(def-C-lambda EVP_CIPHER_name (EVP_CIPHER*) char-string)

(def-C-lambda EVP_CIPHER_CTX_cipher (EVP_CIPHER_CTX*) EVP_CIPHER*)
(def-C-lambda EVP_CIPHER_CTX_nid (EVP_CIPHER_CTX*) int)
(def-C-lambda EVP_CIPHER_CTX_block_size (EVP_CIPHER_CTX*) int)
(def-C-lambda EVP_CIPHER_CTX_key_length (EVP_CIPHER_CTX*) int)
(def-C-lambda EVP_CIPHER_CTX_iv_length (EVP_CIPHER_CTX*) int)

(def-C-lambda EVP_get_cipherbyname (char-string) EVP_CIPHER*)
(def-C-lambda EVP_get_cipherbynid (int) EVP_CIPHER*)

;;; HMAC

(def-C-type/pointer HMAC_CTX "ffi_HMAC_CTX" release: "ffi_release_HMAC_CTX")

(def-C-lambda HMAC_CTX_new () HMAC_CTX* "ffi_HMAC_CTX_new")
(def-C-lambda HMAC_Init (HMAC_CTX* scheme-object EVP_MD*) int "ffi_HMAC_Init")
(def-C-lambda HMAC_Update (HMAC_CTX* scheme-object int int) int "ffi_HMAC_Update")
(def-C-lambda HMAC_Final (HMAC_CTX* scheme-object) int "ffi_HMAC_Final")
(def-C-lambda HMAC (EVP_MD* scheme-object scheme-object int int scheme-object) int "ffi_HMAC")

;;; BN
(def-C-type/pointer BN "BIGNUM" release: "ffi_BN_free")

(def-C-lambda BN_num_bytes (BN*) int)
(def-C-lambda BN_bin2bn (scheme-object int int) BN* "ffi_BN_bin2bn")
(def-C-lambda BN_bn2bin (BN* scheme-object) int "ffi_BN_bn2bin")

;;; PKEY
(def-C-type/pointer EVP_PKEY release: "ffi_release_EVP_PKEY")
(def-C-type/pointer EVP_PKEY_CTX release: "ffi_release_EVP_PKEY_CTX")

(def-C-const* EVP_PKEY_NONE EVP_PKEY_RSA EVP_PKEY_RSA2 EVP_PKEY_DSA EVP_PKEY_DSA1 EVP_PKEY_DSA2 EVP_PKEY_DSA3 EVP_PKEY_DSA4 EVP_PKEY_DH EVP_PKEY_EC EVP_PKEY_HMAC EVP_PKEY_DHX EVP_PKEY_CMAC EVP_PKEY_TLS1_PRF EVP_PKEY_HKDF EVP_PKEY_RSA_PSS EVP_PKEY_SM2 EVP_PKEY_SCRYPT EVP_PKEY_SIPHASH EVP_PKEY_POLY1305 EVP_PKEY_X25519 EVP_PKEY_ED25519 EVP_PKEY_X448 EVP_PKEY_ED448)

(def-C-lambda EVP_PKEY_CTX_new (EVP_PKEY* ENGINE*) EVP_PKEY_CTX*)
(def-C-lambda EVP_PKEY_CTX_new_id (int ENGINE*) EVP_PKEY_CTX*)
(def-C-lambda EVP_PKEY_CTX_dup (EVP_PKEY_CTX*) EVP_PKEY_CTX*)
(def-C-lambda EVP_PKEY_keygen_init (EVP_PKEY_CTX*) int)
(def-C-lambda EVP_PKEY_keygen (EVP_PKEY_CTX*) EVP_PKEY* "ffi_EVP_PKEY_keygen")
(def-C-lambda EVP_PKEY_new_raw_private_key (int ENGINE* scheme-object) EVP_PKEY* "ffi_EVP_PKEY_new_raw_private_key")
(def-C-lambda EVP_PKEY_new_raw_public_key (int ENGINE* scheme-object) EVP_PKEY* "ffi_EVP_PKEY_new_raw_public_key")
(def-C-lambda EVP_PKEY_get_raw_private_key (EVP_PKEY* scheme-object) int "ffi_EVP_PKEY_get_raw_private_key")
(def-C-lambda EVP_PKEY_get_raw_public_key (EVP_PKEY* scheme-object) int "ffi_EVP_PKEY_get_raw_public_key")
(def-C-lambda EVP_PKEY_type (EVP_PKEY*) int "EVP_PKEY_get_base_id")

(def-C-lambda EVP_DigestSignInit (EVP_MD_CTX* EVP_PKEY*) int "ffi_EVP_DigestSignInit")
(def-C-lambda EVP_DigestSign (EVP_MD_CTX* scheme-object scheme-object) int "ffi_EVP_DigestSign")
(def-C-lambda EVP_DigestVerifyInit (EVP_MD_CTX* EVP_PKEY*) int "ffi_EVP_DigestVerifyInit")
(def-C-lambda EVP_DigestVerify (EVP_MD_CTX* scheme-object scheme-object) int "ffi_EVP_DigestVerify")
(def-C-lambda EVP_DigestSignRange (EVP_MD_CTX* scheme-object scheme-object unsigned-long unsigned-long)
  int "ffi_EVP_DigestSignRange")
(def-C-lambda EVP_DigestVerifyRange (EVP_MD_CTX* scheme-object unsigned-long unsigned-long scheme-object unsigned-long unsigned-long)
  int "ffi_EVP_DigestVerifyRange")

(def-C-lambda EVP_PKEY_derive_init (EVP_PKEY_CTX*) int)
(def-C-lambda EVP_PKEY_CTX_set1_pbe_pass (EVP_PKEY_CTX* scheme-object) int "ffi_EVP_PKEY_CTX_set1_pbe_pass")
(def-C-lambda EVP_PKEY_CTX_set1_scrypt_salt (EVP_PKEY_CTX* scheme-object) int "ffi_EVP_PKEY_CTX_set1_scrypt_salt")
(def-C-lambda EVP_PKEY_CTX_set_scrypt_N (EVP_PKEY_CTX* unsigned-int64) int)
(def-C-lambda EVP_PKEY_CTX_set_scrypt_r (EVP_PKEY_CTX* unsigned-int64) int)
(def-C-lambda EVP_PKEY_CTX_set_scrypt_p (EVP_PKEY_CTX* unsigned-int64) int)
(def-C-lambda EVP_PKEY_CTX_set_scrypt_maxmem_bytes (EVP_PKEY_CTX* unsigned-int64) int)
(def-C-lambda EVP_PKEY_derive (EVP_PKEY_CTX* scheme-object) int "ffi_EVP_PKEY_derive")

(def-C-type/pointer scrypt_job "ffi_scrypt_job" release: "ffi_release_scrypt_job")
(def-C-lambda scrypt_pool_inherited? () bool "ffi_scrypt_pool_inherited")
(def-C-lambda scrypt_start (scheme-object scheme-object unsigned-long unsigned-int64 unsigned-int64
                            unsigned-int64 unsigned-int64 int int)
  scrypt_job* "ffi_scrypt_start")
(def-C-lambda scrypt_job_state (scrypt_job*) int "ffi_scrypt_job_state")
(def-C-lambda scrypt_job_error (scrypt_job*) unsigned-long "ffi_scrypt_job_error")
(def-C-lambda scrypt_job_output (scrypt_job* scheme-object) scheme-object "ffi_scrypt_job_output")

(def-C-lambda EVP_MD_CTX_set_pkey_ctx (EVP_MD_CTX* EVP_PKEY_CTX*) void)

;;; randomness
(def-C-lambda RAND_bytes (scheme-object) int "ffi_RAND_bytes")
(def-C-lambda RAND_priv_bytes (scheme-object unsigned-int) int "ffi_RAND_priv_bytes")
