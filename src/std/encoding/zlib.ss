;;; -*- Gerbil -*-
;;; © vyzo
;;; zlib ffi and io interfaces
(export DeflateWriter
        DeflateWriter?
        DeflateWriter::t
        DeflateWriter::interface
        make-DeflateWriter
        is-DeflateWriter?
        try-DeflateWriter
        DeflateWriter-write
        DeflateWriter-close
        DeflateWriter-flush
        open-inflate-reader
        open-deflate-writer
        open-deflate-gz-writer
        compress
        compress-gz
        uncompress
        crc32)
(import :std/error
        :std/interface
        :std/io/interface/base
        :std/io/interface/bio
        :std/io/bio/api
        :std/io/bio/cache
        :std/io/bio/buffer
        :std/io/util)
(cond-expand
  (,(compilation-target? C)
   (import :std/ffi))
  (,(compilation-target? js)))

;; A persistent compressed stream; flush publishes bytes without ending the stream.
(interface (DeflateWriter Writer)
  (flush) => :void)

(defstruct zlib-stream
  ((zstream :- :foreign)
   (buffer  :- :u8vector)
   (lo      :- :fixnum)
   (hi      :- :fixnum)
   (closed? :- :boolean))
  transparent: #f)

(defstruct (zlib-writer zlib-stream)
  ((writer   :- Writer)
   (buffered :? BufferedWriter)
   (flush    :- :fixnum)))

(defstruct (zlib-buffered-writer zlib-stream)
  ((writer :- BufferedWriter)))

(defstruct (zlib-reader zlib-stream)
  ((reader :- Reader)
   (strict :- :boolean)))

(deferror-class ZLibError () zlib-error?)
(defraise/context (raise-zlib-error where message irritants ...)
  (ZLibError message irritants: [irritants ...]))

(defsyntax-case with-zlib-error ()
  ((_ (prim zs arg ...) ok ...)
   (with-syntax ((($arg ...) (gentemps #'(arg ...))))
     #'(let (($arg arg) ...)
         (let (result (prim zs $arg ...))
           (if (or (fx= result ok) ...)
             result
             (raise-zlib-error where (z_stream_msg zs) result 'prim zs $arg ...)))))))

(def (__open-deflate (zstream :- :foreign)
                     (writer  :- Writer)
                     (buffer-size :- :fixnum)
                     (flush :- :fixnum))
  => Writer
  ;; zlib requires more than six output bytes to avoid repeated sync markers.
  (let (buffer (buffer-cache.get (fxmax 7 buffer-size)))
    (Writer
     (zlib-writer zstream buffer 0 (u8vector-length buffer) #f
                  writer
                  (try-BufferedWriter writer)
                  flush))))

(def (__open-inflate (zstream :- :foreign)
                     (reader  :- Reader)
                     (buffer-size :- :fixnum)
                     (strict? :- :boolean))
  => Reader
  (let (buffer (buffer-cache.get buffer-size))
    (Reader
     (zlib-reader zstream buffer 0 0 #f
                  reader strict?))))

(def (open-deflate-writer (writer      : Writer)
                          (buffer-size : :fixnum := default-buffer-size)
                          gzip:        (gzip?       : :boolean := #f)
                          raw:         (raw?        : :boolean := #f)
                          compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION)
                          flush:       (flush?      : :boolean := #f))
  => Writer
  (when (fx< buffer-size 0)
    (raise-bad-argument open-deflate-writer "nonnegative buffer size" buffer-size))
  (when (and gzip? raw?)
    (raise-bad-argument open-deflate-writer "gzip: or raw:, not both" gzip? raw?))
  (let (zstream (check-pointer open-deflate-writer (make_z_stream)))
    (cond
     (gzip? (with-zlib-error (deflateInit_gz zstream compression) Z_OK))
     (raw? (with-zlib-error (deflateInit_raw zstream compression) Z_OK))
     (else (with-zlib-error (deflateInit zstream compression) Z_OK)))
    (with-catch
     (lambda (e)
       (deflateEnd zstream)
       (foreign-release! zstream)
       (raise e))
     (lambda ()
       (__open-deflate zstream writer buffer-size
                       (if flush? Z_SYNC_FLUSH Z_NO_FLUSH))))))

(def (open-deflate-gz-writer (writer      : Writer)
                             (buffer-size : :fixnum := default-buffer-size)
                             compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION)
                             flush:       (flush?      : :boolean := #f))
  => Writer
  (open-deflate-writer writer buffer-size
                       gzip: #t
                       compression: compression
                       flush: flush?))

(def (open-inflate-reader (reader : Reader)
                          (buffer-size : :fixnum := default-buffer-size)
                          strict: (strict? : :boolean := #f)
                          raw:    (raw?    : :boolean := #f))
  => Reader
  (when (fx< buffer-size 0)
    (raise-bad-argument open-inflate-reader "nonnegative buffer size" buffer-size))
  (let (zstream (check-pointer open-inflate-reader (make_z_stream)))
    (if raw?
      (with-zlib-error (inflateInit_raw zstream) Z_OK)
      (with-zlib-error (inflateInit zstream) Z_OK))
    (with-catch
     (lambda (e)
       (inflateEnd zstream)
       (foreign-release! zstream)
       (raise e))
     (lambda ()
       (__open-inflate zstream reader buffer-size strict?)))))

(def (compress (data : :u8vector)
               gzip:        (gzip? : :boolean := #f)
               raw:         (raw?  : :boolean := #f)
               compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION))
  => :u8vector
  (let (output-buffer (open-buffered-writer #f (u8vector-length data)))
    (using (writer (open-deflate-writer output-buffer
                                        gzip: gzip?
                                        raw: raw?
                                        compression: compression)
                   : Writer)
      (writer.write data)
      (buffer-detach! writer))
    (get-memory-output-u8vector output-buffer)))

;; same compression algorithm as compress (LZ77) but different
;; wrapping.  evolutionary gzip came to existence coz compress
;; was patented, long time ago.
(def (compress-gz (data : :u8vector)
                  compression: (compression : :fixnum := Z_DEFAULT_COMPRESSION))
  => :u8vector
  (compress data gzip: #t compression: compression))

(def (uncompress (data : :u8vector)
                  raw: (raw? : :boolean := #f))
  => :u8vector
  (let (input-buffer (open-buffered-reader data))
    (using (reader (open-inflate-reader input-buffer raw: raw?) : Reader)
      (let (result (with-catch
                   (lambda (e)
                     (ignore-errors (reader.close))
                     (raise e))
                   (lambda () (read-all-from-reader reader))))
        (reader.close)
        result))))

;; CRC-32 as in gzip and zip; pass the last result as crc to continue it.
(def (crc32 data (crc 0) (start 0) (end #f))
  (let* ((bytes (if (string? data) (string->bytes data) data))
         (end (or end (and (u8vector? bytes) (u8vector-length bytes)))))
    (unless (u8vector? bytes)
      (raise-bad-argument crc32 "u8vector or string" data))
    (unless (and (exact-integer? crc) (<= 0 crc #xffffffff))
      (raise-bad-argument crc32 "CRC-32 between 0 and #xffffffff" crc))
    (unless (and (fixnum? start) (fixnum? end)
                 (fx<= 0 start) (fx<= start end) (fx<= end (u8vector-length bytes)))
      (raise-bad-argument crc32 "range in the data" start end))
    (__crc32 crc bytes start end)))

(defsyntax-case do-close ()
  ((_ self fini ...)
   (with-identifiers ((self.closed? #'self #'self ".closed?")
                      (self.zstream #'self #'self ".zstream")
                      (self.buffer #'self #'self ".buffer"))
     #'(unless self.closed?
         (set! self.closed? #t)
         fini ...
         (foreign-release! self.zstream)
         (set! self.zstream #f)
         (buffer-cache.put! self.buffer)
         (set! self.buffer #f)))))

(defsyntax-case check-closed!()
  ((_ where self)
   (with-identifier (self.closed? #'self #'self ".closed?")
     #'(when self.closed?
         (raise-io-closed where "zlib stream have been closed")))))

(def (zlib-read (self   : zlib-reader)
                (output : :u8vector)
                (start  : :fixnum)
                (end    : :fixnum)
                (need   : :fixnum))
  => :fixnum
  (check-closed! zlib-read self)
  (: (let/cc return
       (let loop ((start start :- :fixnum)
                  (need  need  :- :fixnum)
                  (count 0     :- :fixnum))
         (unless (fx< start end)
           (return count))
         ;; Drain pending output even with no compressed input, before fetching
         ;; more. Consuming a header or sync marker need not produce any output.
         (let* ((want   (fx- end start))
                (have   (fx- self.hi self.lo))
                (icount (z_stream_total_in self.zstream))
                (ocount (z_stream_total_out self.zstream))
                (result (with-zlib-error
                         (inflate self.zstream
                                  output start want
                                  self.buffer self.lo have
                                  Z_SYNC_FLUSH)
                         Z_OK Z_STREAM_END Z_BUF_ERROR))
                (read   (fx- (z_stream_total_in self.zstream) icount))
                (wrote  (fx- (z_stream_total_out self.zstream) ocount))
                (remain (z_stream_avail_in self.zstream)))
           (set! self.lo (fx+ self.lo read))
           (cond
             ((or (fx= result Z_OK) (fx= result Z_BUF_ERROR))
              (cond
               ((and (fx= remain 0) (fx> (fx+ count wrote) 0) (fx>= wrote need))
                ;; A successful read is nonempty and meets the requested minimum.
                (fx+ count wrote))
               ((and (fxzero? read) (fxzero? wrote))
                (unless (fxzero? remain)
                  (raise-zlib-error zlib-read "inflate made no progress with input available" result))
                (set! self.lo 0)
                (set! self.hi 0)
                (let (rd (self.reader.read self.buffer))
                  (cond
                   ((fxzero? rd)
                    ;; Preserve tolerant EOF for unfinished sync-flushed streams,
                    ;; but never silently return fewer bytes than need.
                    (if (or self.strict (fx> need 0))
                      (raise-premature-end-of-input zlib-read)
                      count))
                   (else
                    (set! self.hi rd)
                    (loop start need count)))))
               (else
               (loop (fx+ start wrote)
                     (fx- need wrote)
                     (fx+ count wrote)))))
            ((fx= result Z_STREAM_END)
             (let ((need  (fx- need wrote))
                   (count (fx+ count wrote)))
               (if (fx> need 0)
                 (raise-premature-end-of-input zlib-read)
                 count)))
            (else
             (BUG zlib-read "unexpected inflate result" result))))))
     :fixnum))

(def (zlib-write (self  : zlib-writer)
                 (input : :u8vector)
                 (start : :fixnum)
                 (end   : :fixnum))
  => :fixnum
  (check-closed! zlib-write self)
  (if (fx= start end)
    0
    (zlib-write-aux self input start end self.flush)))

;; Continue even after consuming the input when the output buffer was full.
;; Only a no-input, no-output Z_BUF_ERROR is normal completion.
(def (zlib-write-aux (self  : zlib-writer)
                     (input : :u8vector)
                     (start : :fixnum)
                     (end   : :fixnum)
                     (flush : :fixnum))
  => :fixnum
  (: (let loop ((start start :- :fixnum)
               (count 0     :- :fixnum))
       (let* ((want   (fx- end start))
              (icount (z_stream_total_in self.zstream))
              (ocount (z_stream_total_out self.zstream))
              (result (with-zlib-error
                       (deflate self.zstream
                         self.buffer 0 self.hi
                         input start want
                         flush)
                       Z_OK Z_BUF_ERROR))
              (read   (fx- (z_stream_total_in self.zstream) icount))
              (wrote  (fx- (z_stream_total_out self.zstream) ocount))
              (remain (z_stream_avail_out self.zstream)))
         (cond
          ((fx= result Z_OK)
           (when (fx> wrote 0)
             (self.writer.write self.buffer 0 wrote))
           (if (fx= remain 0)
             (loop (fx+ start read) (fx+ count read))
             (fx+ count read)))
          ((and (fx= result Z_BUF_ERROR)
                (fx= want 0) (fx= read 0) (fx= wrote 0))
           count)
          (else
           (raise-zlib-error zlib-write-aux (z_stream_msg self.zstream) result)))))
     :fixnum))

;; Flush the compressor first, then publish any downstream buffered output.
(def (zlib-write-flush (self : zlib-writer))
  => :void
  (check-closed! zlib-write-flush self)
  (zlib-write-aux self '#u8() 0 0 Z_SYNC_FLUSH)
  (when self.buffered
    (self.buffered.flush)))

(def (zlib-write-finish (self : zlib-writer))
  => :void
  (let again ()
    (let* ((ocount (z_stream_total_out self.zstream))
           (result (with-zlib-error
                    (deflate self.zstream
                      self.buffer 0 self.hi
                      '#u8() 0 0
                      Z_FINISH)
                    Z_OK Z_STREAM_END))
           (wrote  (fx- (z_stream_total_out self.zstream) ocount)))
      (when (fx> wrote 0)
        (self.writer.write self.buffer 0 wrote)
        (again))))
  (when self.buffered
    (self.buffered.flush)))

;; Retire before finishing; writer calls must not escape their continuation.
;; Preserve finishing exceptions (even raised #f) through ordinary cleanup
;; failures. Failure to report an error is not suppressed.
(def (zlib-write-close (self   : zlib-writer)
                       (close? : :boolean))
  => :void
  (unless self.closed?
    (set! self.closed? #t)
    (unwind-protect!
      (zlib-write-finish self)
      (unwind-protect!
        (when close?
          (ignore-errors (self.writer.close)))
        (unwind-protect!
          (report-errors
            (with-zlib-error (deflateEnd self.zstream) Z_OK))
          (foreign-release! self.zstream)
          (set! self.zstream #f)
          (buffer-cache.put! self.buffer)
          (set! self.buffer #f))))))

(implement
  (Closer
   (zlib-reader
    (close
     (lambda (self)
       (do-close self
                 (ignore-errors (self.reader.close))
                 (report-errors
                  (with-zlib-error (inflateEnd self.zstream)
                                   Z_OK))))))
   (zlib-writer
    (close
     (lambda (self)
       (zlib-write-close self #t)))))
  (Reader
   (zlib-reader
    (read __zlib-read)))
  (Writer
   (zlib-writer
    (write __zlib-write)))
  (DetachableBuffer
   (zlib-writer
    (detach!
     (lambda (self)
       (zlib-write-close self #f))))))

(implement DeflateWriter zlib-writer
  (flush __zlib-write-flush))

(cond-expand
  (,(compilation-target? C)
(C-ffi-macrology)
(C-include "<stdlib.h>"
           "<string.h>"
           "<zlib.h>")

(C-declare #<<END-C
static z_stream *ffi_zlib_make_z_stream ()
{
 z_stream *zs = (z_stream *)malloc (sizeof (z_stream));
 if (zs) {
  memset (zs, 0, sizeof (z_stream));
 }
 return zs;
}

static int ffi_zlib_inflate (z_stream *zs, ___SCMOBJ dest, int dstart, int dcount, ___SCMOBJ src, int start, int count, int flush)
{
 zs->next_out = U8_DATA (dest) + dstart;
 zs->avail_out = dcount;
 zs->next_in = U8_DATA (src) + start;
 zs->avail_in = count;
 return inflate (zs, flush);
}

static int ffi_zlib_deflate (z_stream* zs, ___SCMOBJ dest, int dstart, int dcount, ___SCMOBJ src, int start, int count, int flush)
{
 zs->next_out = U8_DATA (dest) + dstart;
 zs->avail_out = dcount;
 zs->next_in = U8_DATA (src) + start;
 zs->avail_in = count;
 return deflate (zs, flush);
}
END-C
)

(def-C-const*
  Z_OK
  Z_BUF_ERROR
  Z_STREAM_ERROR
  Z_STREAM_END
  Z_NEED_DICT
  Z_NO_COMPRESSION
  Z_BEST_SPEED
  Z_BEST_COMPRESSION
  Z_DEFAULT_COMPRESSION
  Z_FINISH
  Z_NO_FLUSH
  Z_SYNC_FLUSH
  Z_BLOCK
  Z_TREES)

(def-C-type/pointer z_stream release: "ffi_free")

(def-C-lambda make_z_stream () z_stream*
  "ffi_zlib_make_z_stream")

(def-C-lambda z_stream_total_in (z_stream*) unsigned-long
  "___return (___arg1->total_in);")
(def-C-lambda z_stream_total_out (z_stream*) unsigned-long
  "___return (___arg1->total_out);")
(def-C-lambda z_stream_avail_in (z_stream*) unsigned-long
  "___return (___arg1->avail_in);")
(def-C-lambda z_stream_avail_out (z_stream*) unsigned-long
  "___return (___arg1->avail_out);")
(def-C-lambda z_stream_msg (z_stream*) char-string
  "___return (___arg1->msg);")

(def-C-lambda inflateInit (z_stream*) int
  "___return (inflateInit2 (___arg1, MAX_WBITS + 32));")
(def-C-lambda inflateInit_raw (z_stream*) int
  "___return (inflateInit2 (___arg1, -MAX_WBITS));")
(def-C-lambda inflate (z_stream* scheme-object int int scheme-object int int int) int
  "ffi_zlib_inflate")
(def-C-lambda inflateEnd (z_stream*) int)
(def-C-lambda deflateInit (z_stream* int) int
  "deflateInit")
(def-C-lambda deflateInit_gz (z_stream* int) int
  "___return (deflateInit2 (___arg1, ___arg2, Z_DEFLATED, MAX_WBITS + 16, MAX_MEM_LEVEL, Z_DEFAULT_STRATEGY ));")
(def-C-lambda deflateInit_raw (z_stream* int) int
  "___return (deflateInit2 (___arg1, ___arg2, Z_DEFLATED, -MAX_WBITS, 8, Z_DEFAULT_STRATEGY));")
(def-C-lambda deflate (z_stream* scheme-object int int scheme-object int int int) int
  "ffi_zlib_deflate")
(def-C-lambda __crc32 (unsigned-int32 scheme-object int int) unsigned-int32
  "___return (crc32 (___arg1, U8_DATA (___arg2) + ___arg3, ___arg4 - ___arg3));")
(def-C-lambda deflateEnd (z_stream*) int
  "deflateEnd")
(def-C-lambda deflateBound (z_stream* unsigned-long) unsigned-long
  "deflateBound"))

  (,(compilation-target? js)
   (def zlib (include-js "zlib.js"))

   (defrule (check-pointer where expr)
     (:- expr :foreign))

   (def Z_OK 0)
   (def Z_STREAM_END 1)
   (def Z_BUF_ERROR -5)
   (def Z_NO_FLUSH 0)
   (def Z_SYNC_FLUSH 2)
   (def Z_FINISH 4)
   (def Z_DEFAULT_COMPRESSION -1)

   (def (make_z_stream)
     (##inline-host-expression "@host2foreign@(@foreign2host@(@1@).create())" zlib))
   ;; These are only good for the difference between before and after a call, and stay small.
   (def (z_stream_total_in zs)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).total(@foreign2host@(@2@), 'in'))" zlib zs))
   (def (z_stream_total_out zs)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).total(@foreign2host@(@2@), 'out'))" zlib zs))
   (def (z_stream_avail_in zs)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).inputLeft)" zs))
   (def (z_stream_avail_out zs)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).outputLeft)" zs))
   (def (z_stream_msg zs)
     (##inline-host-expression "@host2scm@(@foreign2host@(@1@).message ?? false)" zs))

   (def (inflateInit zs)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).inflateInit(@foreign2host@(@2@), false))" zlib zs))
   (def (inflateInit_raw zs)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).inflateInit(@foreign2host@(@2@), true))" zlib zs))
   (def (inflate zs out out-start out-count in start count flush)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).inflate(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@), @6@.@elems@, @scm2host@(@7@), @scm2host@(@8@)))"
      zlib zs out out-start out-count in start count))
   (def (inflateEnd zs) Z_OK)
   (def (deflateInit zs level)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).deflateInit(@foreign2host@(@2@), @scm2host@(@3@), 'zlib'))"
      zlib zs level))
   (def (deflateInit_gz zs level)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).deflateInit(@foreign2host@(@2@), @scm2host@(@3@), 'gzip'))"
      zlib zs level))
   (def (deflateInit_raw zs level)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).deflateInit(@foreign2host@(@2@), @scm2host@(@3@), 'raw'))"
      zlib zs level))
   ;; The host's CRC is a signed 32-bit number.
   (def (__crc32 crc bytes start end)
     (let (result
           (##inline-host-expression
            "@host2scm@(@foreign2host@(@1@).crc32(@scm2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@)))"
            zlib (if (>= crc #x80000000) (- crc #x100000000) crc) bytes start end))
       (let (result (exact result))
         (if (< result 0) (+ result #x100000000) result))))
   (def (deflate zs out out-start out-count in start count flush)
     (##inline-host-expression
      "@host2scm@(@foreign2host@(@1@).deflate(@foreign2host@(@2@), @3@.@elems@, @scm2host@(@4@), @scm2host@(@5@), @6@.@elems@, @scm2host@(@7@), @scm2host@(@8@), @scm2host@(@9@)))"
      zlib zs out out-start out-count in start count flush))
   (def (deflateEnd zs) Z_OK)))
