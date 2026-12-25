;;; -*- Gerbil -*-
;;; © vyzo
;;; zlib tests
(import :std/build-config)
(cond-expand
  (config-have-zlib
   (import (for-syntax (only-in :gerbil/expander core-resolve-path))
           :std/test
           :std/error
           :std/interface
           :std/iter
           :std/io
           :std/io/bio/buffer
           :std/io/bio/cache
           ./zlib)
   (export zlib-test)

   ;; Exercise the source ownership boundaries with real native streams, without
   ;; changing production bindings or evaluating FFI declarations in the interpreter.
   (defsyntax (zlib-test-source-module stx)
     (syntax-case stx ()
       ((_ name path)
        (let ((names '(open-deflate-writer open-inflate-reader uncompress))
              (loaded []) (opens 0) (ends 0) (reads 0))
          (def (instrument form)
            (cond
             ((equal? form '(open-inflate-reader input-buffer raw: raw?))
              '((current-reader-hook) input-buffer raw: raw?))
             ((and (pair? form) (memq (car form) '(__open-deflate __open-inflate)))
              (set! opens (+ opens 1))
              `((current-open-hook) ,(cadr form) ,(caddr form)))
             ((and (pair? form) (memq (car form) '(deflateEnd inflateEnd)))
              (set! ends (+ ends 1))
              `(let (result ,form) ((current-end-hook) result) result))
             ((equal? form '(read-all-from-reader reader))
              (set! reads (+ reads 1))
              '((current-read-hook) reader))
             ((pair? form) (cons (instrument (car form)) (instrument (cdr form))))
             (else form)))
          (let (forms
                (call-with-input-file (core-resolve-path #'path (stx-source stx))
                  (lambda (port)
                    (let loop ((result []))
                      (let (form (read port))
                        (cond
                         ((eof-object? form) (reverse result))
                         ((and (pair? form) (eq? (car form) 'def)
                               (pair? (cadr form)) (memq (caadr form) names))
                          (set! loaded (cons (caadr form) loaded))
                          (loop (cons (instrument form) result)))
                         ((and (pair? form)
                               (or (memq (car form) '(deferror-class defraise/context))
                                   (and (eq? (car form) 'defsyntax-case)
                                        (eq? (cadr form) 'with-zlib-error))))
                          (loop (cons form result)))
                         (else (loop result))))))))
            (unless (and (= (length loaded) 3) (= opens 2) (= ends 2) (= reads 1)
                         (andmap (lambda (name) (memq name loaded)) names))
              (error "zlib source fixture boundaries changed" loaded opens ends reads))
            (datum->syntax #'name
              `(module ,(stx-e #'name)
                 (import (only-in :std/ffi check-pointer)
                         :std/error :std/interface :std/io :std/io/bio/cache
                         (prefix-in :std/encoding/zlib public#))
                 (export open-deflate-writer open-inflate-reader uncompress
                         current-open-hook current-end-hook current-reader-hook current-read-hook)
                 (extern namespace: std/encoding/zlib
                   make_z_stream inflateInit inflateInit_raw deflateInit deflateInit_gz deflateInit_raw
                   inflateEnd deflateEnd z_stream_msg
                   Z_OK Z_DEFAULT_COMPRESSION Z_SYNC_FLUSH Z_NO_FLUSH)
                 (def current-open-hook (make-parameter (lambda (native borrowed) (error "unarmed hook"))))
                 (def current-end-hook (make-parameter void))
                 (def current-reader-hook (make-parameter public#open-inflate-reader))
                 (def current-read-hook (make-parameter read-all-from-reader))
                 ,@forms)))))))

   (zlib-test-source-module ownership-source "zlib.ss")
   (import (prefix-in ownership-source source#))

   ;; A plain Writer sink keeps captured bytes available after close.
   (defstruct zlib-test-sink
     ((output :- BufferedWriter)
      (closes :- :fixnum)))

   (def (sink-write (self  : zlib-test-sink)
                    (input : :u8vector)
                    (start : :fixnum)
                    (end   : :fixnum))
     => :fixnum
     (self.output.write input start end))

   (def (sink-close (self : zlib-test-sink))
     => :void
     (set! self.closes (fx+ self.closes 1)))

   (implement Writer zlib-test-sink
     (write sink-write)
     (close sink-close))

   ;; Arm only after input admission: the fault is in finishing output, or in
   ;; the real downstream BufferedWriter's finishing flush, not ordinary write.
   (defstruct (finishing-sink zlib-test-sink)
     ((armed? :- :boolean)
      (failure : :t)
      (writes :- :fixnum)))

   (def (finishing-write (self  : finishing-sink)
                         (input : :u8vector)
                         (start : :fixnum)
                         (end   : :fixnum))
     => :fixnum
     (set! self.writes (fx+ self.writes 1))
     (when self.armed? (raise self.failure))
     (self.output.write input start end))

   (def (finishing-close (self : finishing-sink))
     => :void
     (set! self.closes (fx+ self.closes 1))
     (raise 'secondary-close-failure))

   (implement Writer finishing-sink
     (write finishing-write)
     (close finishing-close))

   (def (check-failed-finish (detach?   : :boolean)
                            (buffered? : :boolean)
                            (failure   : :t))
     => :void
     (let* ((output (open-buffered-writer #f))
            (sink (finishing-sink output 0 #f failure 0))
            (downstream (if buffered? (open-buffered-writer sink 4096) (Writer sink))))
       (using ((sink sink :- finishing-sink)
               (writer (open-deflate-writer downstream 32) : DeflateWriter))
         (let* ((object (interface-instance-object writer))
                (native (slot-ref object 'zstream))
                (buffer (slot-ref object 'buffer)))
           (unwind-protect
             (begin
               (writer.write (string->utf8 "pending finalization"))
               (set! sink.armed? #t)
               ;; Tagged capture distinguishes successful return from raised #f.
               (let (result (with-catch
                             (lambda (e) (cons 'raised e))
                             (lambda ()
                               (if detach? (buffer-detach! writer) (writer.close))
                               '(returned))))
                 (check (car result) => 'raised)
                 (check (eq? (cdr result) failure) => #t))
               (check (slot-ref object 'closed?) => #t)
               (check (foreign-released? native) => #t)
               (check (slot-ref object 'zstream) => #f)
               (check (slot-ref object 'buffer) => #f)
               (check sink.closes => (if detach? 0 1))
               ;; Take the returned buffer out of the cache before repeated
               ;; retirement, so a duplicate put would be directly observable.
               (let ((returned (buffer-cache.get 32))
                     (writes sink.writes))
                 (check (eq? returned buffer) => #t)
                 (writer.close)
                 (buffer-detach! writer)
                 (writer.close)
                 (check sink.writes => writes)
                 (check sink.closes => (if detach? 0 1))
                 (let (other (buffer-cache.get 32))
                   (check (eq? other buffer) => #f)
                   (buffer-cache.put! other))
                 (buffer-cache.put! returned))
               (check-exception (writer.write '#u8(1)) io-closed-error?)
               (check-exception (writer.write '#u8()) io-closed-error?)
               (check-exception (writer.flush) io-closed-error?))
             (writer.close)
             (set! sink.armed? #f)
             (ignore-errors (Writer-close downstream))
             (BufferedWriter-close output))))))

   ;; Fragment the compressed transport independently of the inflate buffer size.
   (defstruct fragmented-source
     ((input :- Reader)
      (chunk :- :fixnum)
      (fail-at-eof? :- :boolean)))

   (def (fragmented-read (self   : fragmented-source)
                         (output : :u8vector)
                         (start  : :fixnum)
                         (end    : :fixnum)
                         (need   : :fixnum))
     => :fixnum
     (let (count (self.input.read output start
                                 (fxmin end (fx+ start (fxmax need self.chunk))) need))
       (when (and (fxzero? count) self.fail-at-eof?) (raise #f))
       count))

   (def (fragmented-close (self : fragmented-source))
     => :void
     (self.input.close))

   (implement Reader fragmented-source
     (read fragmented-read)
     (close fragmented-close))

   (def (check-inflate (bytes : :u8vector)
                       (data  : :u8vector)
                       (chunk : :fixnum)
                       (size  : :fixnum)
                       (need  : :fixnum))
     => :void
     (using (reader (open-inflate-reader
                     (Reader (fragmented-source (Reader (open-buffered-reader bytes)) chunk #f))
                     size)
                    : Reader)
       (unwind-protect
         (let* ((length (u8vector-length data))
                (output (make-u8vector (fx+ length 2) 255)))
           ;; The first read must satisfy need even across compressed fragments.
           (let (first (reader.read output 1 (fx+ length 1) need))
             (check (>= first need) => #t)
             (let loop ((count first))
               (when (fx< count length)
                 (let (next (reader.read output (fx+ count 1) (fx+ length 1) 0))
                   ;; A bounded loop: fail on false EOF rather than retrying it.
                   (if (fxzero? next)
                     (error "premature inflate EOF" count length chunk size need)
                     (loop (fx+ count next)))))))
           (check (subu8vector output 1 (fx+ length 1)) => data)
           (check (u8vector-ref output 0) => 255)
           (check (u8vector-ref output (fx+ length 1)) => 255)
           (check (reader.read output 0 1 0) => 0)
           (check (reader.read output 0 1 0) => 0)
           (check-exception (reader.read output 0 1 1) premature-end-of-input-error?))
         (reader.close))))

   (def (check-stream (gzip? : :boolean)
                      (auto? : :boolean)
                      (size  : :fixnum))
     => :void
     (let* ((output (open-buffered-writer #f))
            (sink (zlib-test-sink output 0))
            (view (if gzip?
                    (open-deflate-gz-writer sink size flush: auto?)
                    (open-deflate-writer sink size flush: auto?))))
       (check (Writer? view) => #t)
       (check (DeflateWriter? view) => #f)
       (using ((sink sink :- zlib-test-sink)
               (writer view :- Writer)
               (deflater view : DeflateWriter))
         (unwind-protect
           (begin
             (deflater.flush)
             (let (empty (get-memory-output-u8vector output #f))
               (deflater.flush)
               (deflater.flush)
               (check (get-memory-output-u8vector output #f) => empty))
             ;; Sweep compressed-block and output-buffer boundaries deterministically.
             (let loop ((n 1) (expected '#u8()))
               (if (fx<= n 80)
                 (let* ((data (make-u8vector n))
                        (_ (for (i (in-range n))
                             (u8vector-set! data i (fxand (fx+ (fx* i 73) n) 255))))
                        (expected (append-u8vectors [expected data])))
                   (check (writer.write data) => n)
                   (unless auto? (deflater.flush))
                   (let (snapshot (get-memory-output-u8vector output #f))
                     (check (uncompress snapshot) => expected)
                     (let (len (u8vector-length snapshot))
                       (check (subu8vector snapshot (fx- len 4) len)
                              => '#u8(0 0 255 255)))
                     (deflater.flush)
                     (deflater.flush)
                     (check (get-memory-output-u8vector output #f) => snapshot))
                   (check sink.closes => 0)
                   (loop (fx+ n 1) expected))
                 (begin
                   (writer.close)
                   (check sink.closes => 1)
                   (check (uncompress (get-memory-output-u8vector output #f)) => expected))))
             (writer.close)
             (check sink.closes => 1)
             (check-exception (deflater.flush) io-closed-error?)
             (check-exception (writer.write '#u8(1)) io-closed-error?)
             (check-exception (writer.write '#u8()) io-closed-error?))
           (writer.close)))
       (BufferedWriter-close output)))

   (def zlib-test
     (test-suite "zlib"
       (test-case "strict inflate requires the completed stream trailer"
         (let (bytes (compress #u8(1 2 3)))
           (for-each
            (lambda (size)
              (using (reader (open-inflate-reader
                              (Reader (open-buffered-reader (subu8vector bytes 0 size)))
                              strict: #t) : Reader)
                (unwind-protect!
                  (if (= size (u8vector-length bytes))
                    (check (read-all-from-reader reader) => #u8(1 2 3))
                    (check-exception (read-all-from-reader reader) exception?))
                  (reader.close))))
            [0 2 (- (u8vector-length bytes) 1) (u8vector-length bytes)])))

       (test-case "construction failure ends native state without closing borrowed streams"
         (for* ((kind ['inflate 'deflate 'gzip])
                (failure [#f 'allocation-failure]))
           (let* ((output (open-buffered-writer #f))
                  (sink (zlib-test-sink output 0))
                  (input (open-buffered-reader #u8(42)))
                  (native #f) (ends 0))
             (unwind-protect
               (parameterize
                   ((source#current-open-hook
                     (lambda (zs borrowed) (set! native zs) (raise failure)))
                    (source#current-end-hook
                      (lambda (result)
                        (check result => 0)
                        (set! ends (fx+ ends 1)))))
                 (let (result
                       (with-catch (lambda (e) (cons 'raised e))
                         (lambda ()
                           (if (eq? kind 'inflate)
                             (source#open-inflate-reader input 32)
                             (source#open-deflate-writer sink 32 gzip: (eq? kind 'gzip)))
                           '(returned))))
                   (check (car result) => 'raised)
                   (check (eq? (cdr result) failure) => #t))
                 (check ends => 1)
                 (check (foreign-released? native) => #t)
                 (check (zlib-test-sink-closes sink) => 0)
                 (check (read-all-from-reader input) => #u8(42)))
               (BufferedReader-close input)
               (BufferedWriter-close output)))))
       (test-case "negative inflate buffer size leaves the borrowed reader open"
         (using (input (open-buffered-reader #u8(42)) : BufferedReader)
           (unwind-protect
             (begin
               (check-exception (open-inflate-reader input -1) Error?)
               (check (read-all-from-reader input) => #u8(42)))
             (input.close))))
       (test-case "uncompress closes its reader on success and read failure"
         (for (failure ['success #f 'read-failure])
           (let ((object #f) (native #f))
             (parameterize
                 ((source#current-reader-hook
                   (lambda (input raw: (raw? #f))
                     (let (reader (open-inflate-reader input raw: raw?))
                       (set! object (interface-instance-object reader))
                       (set! native (slot-ref object 'zstream))
                       reader)))
                  (source#current-read-hook
                   (lambda (reader)
                     (if (eq? failure 'success)
                       (read-all-from-reader reader)
                       (raise failure)))))
               (let (result
                     (with-catch (lambda (e) (cons 'raised e))
                       (lambda () (cons 'returned (source#uncompress (compress #u8(42)))))))
                 (check (car result) => (if (eq? failure 'success) 'returned 'raised))
                 (check (cdr result) => (if (eq? failure 'success) #u8(42) failure)))
               (check (slot-ref object 'closed?) => #t)
               (check (slot-ref object 'buffer) => #f)
               (check (foreign-released? native) => #t)))))
       (test-case "failed finishing releases once and preserves the primary exception"
         (for* ((detach? [#f #t])
                (buffered? [#f #t])
                (failure [#f 'finishing-failure]))
           (check-failed-finish detach? buffered? failure)))
       (test-case "small"
         (let (data (string->utf8 "the quick brown fox jumped over the fence"))
            (check (uncompress (compress data)) => data)
            (check (uncompress (compress-gz data)) => data)))
       (test-case "large"
         (let* ((data (string->utf8 "the quick brown fox jumped over the fence"))
                (data (append-u8vectors
                        (for/fold (r []) (i (in-range 10000))
                          (cons data r)))))
           (check (uncompress (compress data)) => data)
             (check (uncompress (compress-gz data)) => data)))
       (test-case "raw deflate has no header or trailer"
         (let* ((data (string->utf8 "the quick brown fox jumped over the fence"))
                (large (append-u8vectors (for/fold (r []) (i (in-range 10000)) (cons data r)))))
           (check (uncompress (compress data raw: #t) raw: #t) => data)
           (check (uncompress (compress large raw: #t) raw: #t) => large)
           (check (uncompress (compress (u8vector) raw: #t) raw: #t) => (u8vector))
           ;; what zlib.compressobj(9, zlib.DEFLATED, -15) gives in Python
           (check (uncompress (u8vector 203 72 205 201 201 215 81 40 74 44 87 72 73 77 203 73 44 73 5 0)
                              raw: #t)
                  => (string->utf8 "hello, raw deflate"))
           ;; a zlib stream is 6 bytes longer: its 2 byte header and 4 byte Adler-32
           (check (- (u8vector-length (compress data)) (u8vector-length (compress data raw: #t)))
                  => 6)
           (check-exception (compress data gzip: #t raw: #t) ContractViolation?)))
       (test-case "crc32"
         (check (crc32 "123456789") => #xcbf43926)
         (check (crc32 (u8vector)) => 0)
         (check (crc32 "naïve café") => #x69eb83d5)
         (check (crc32 (string->utf8 "0123456789") 0 1 10) => (crc32 "123456789"))
         (check (crc32 "6789" (crc32 "12345")) => #xcbf43926)
         (let (big (make-u8vector 100000 255))
           (check (crc32 big 0 50000) => (crc32 (make-u8vector 50000 255)))
           (check (crc32 big (crc32 big 0 0 99999) 99999) => (crc32 big)))
         (check-exception (crc32 'foo) ContractViolation?)
         (check-exception (crc32 "x" -1) ContractViolation?)
         (check-exception (crc32 "x" #x100000000) ContractViolation?)
         (check-exception (crc32 "x" 0 0 2) ContractViolation?))
       (test-case "fragmented inflate honors minimum reads and never reports false EOF"
         (let (data (string->utf8 "fragmented compressed input with a minimum read"))
           (for* ((gzip? [#f #t])
                  (chunk [1 2 3 7 32768])
                  (size [1 2 7 32768])
                  (need [0 1 (u8vector-length data)]))
             (check-inflate (compress data gzip: gzip?) data chunk size need))))
       (test-case "multiple sync flushes tolerate unfinished input only after satisfying need"
         (let* ((output (open-buffered-writer #f))
                (sink (zlib-test-sink output 0))
                (data (string->utf8 "firstsecondthird")))
           (using (writer (open-deflate-writer sink 7) : DeflateWriter)
             (unwind-protect
               (begin
                 (for (str ["first" "second" "third"])
                   (writer.write (string->utf8 str))
                   (writer.flush))
                 (let (bytes (get-memory-output-u8vector output #f))
                   (for* ((chunk [1 2 7 32768])
                          (size [1 7 32768])
                          (need [0 1 (u8vector-length data)]))
                     (check-inflate bytes data chunk size need))
                   (using (reader (open-inflate-reader (Reader (open-buffered-reader bytes)) 1) : Reader)
                     (unwind-protect
                       (let (buf (make-u8vector (fx+ 1 (u8vector-length data))))
                         (check-exception (reader.read buf 0 (u8vector-length buf) (u8vector-length buf))
                                          premature-end-of-input-error?))
                       (reader.close)))))
               (writer.close)))
           (BufferedWriter-close output)))
       (test-case "pending inflate output survives compressed EOF and tiny output reads"
         (let* ((data (make-u8vector 8192 42))
                (bytes (compress data)))
           (for (size [1 7 32768])
             (using (reader (open-inflate-reader (Reader (open-buffered-reader bytes)) size) : Reader)
               (unwind-protect
                 (let (byte (make-u8vector 1))
                   (for (i (in-range 8192))
                     (unless (and (= (reader.read byte 0 1 1) 1)
                                  (= (u8vector-ref byte 0) 42))
                       (error "lost pending inflate output" i size)))
                   (check (reader.read byte 0 1 0) => 0))
                 (reader.close))))))
       (test-case "fragmented underlying errors propagate instead of false EOF"
         (using (reader (open-inflate-reader
                         (Reader (fragmented-source
                                  (Reader (open-buffered-reader #u8(120))) 1 #t)) 7)
                        : Reader)
           (unwind-protect
             (check-exception (reader.read (make-u8vector 1) 0 1 0) not)
             (reader.close))))
       (test-case "empty and header-only streams retain tolerant EOF behavior"
         (for (bytes [#u8() #u8(120) (compress #u8()) (compress-gz #u8())])
           (check-inflate bytes #u8() 1 1 0))
         (let ((output (open-buffered-writer #f)))
           (using (writer (open-deflate-writer output 7) : DeflateWriter)
             (unwind-protect
               (begin
                 (writer.flush)
                 (check-inflate (get-memory-output-u8vector output #f) #u8() 1 1 0))
               (writer.close)))))
       (test-case "invalid compressed data raises instead of looping"
         (using (reader (open-inflate-reader
                         (Reader (fragmented-source
                                  (Reader (open-buffered-reader #u8(255 255 255 255))) 1 #f)) 1)
                        : Reader)
           (unwind-protect
             (check-exception (reader.read (make-u8vector 1) 0 1 0) Error?)
             (reader.close))))
       (test-case "explicit flush, tiny buffers, continued streams and closed state"
         (for* ((gzip? [#f #t])
                (size [0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 31 32 64 32768]))
           (check-stream gzip? #f size)))
       (test-case "automatic sync flush compatibility"
         (for* ((gzip? [#f #t])
                (size [1 7 8 9 16 31 32 32768]))
           (check-stream gzip? #t size)))
       (test-case "sync flush retains dictionary"
         (let (data (make-u8vector 4096))
           (let loop ((i 0) (seed 1))
             (when (fx< i 4096)
               (let (seed (fxmodulo (fx+ (fx* seed 251) 17) 65521))
                 (u8vector-set! data i (fxand seed 255))
                 (loop (fx+ i 1) seed))))
           (for (gzip? [#f #t])
             (let (output (open-buffered-writer #f))
               (using (writer (open-deflate-writer output 7 gzip: gzip?) : DeflateWriter)
                 (unwind-protect
                   (begin
                     (writer.write data)
                     (writer.flush)
                     (let (first-size (u8vector-length (get-memory-output-u8vector output #f)))
                       (writer.write data)
                       (writer.flush)
                       (let (snapshot (get-memory-output-u8vector output #f))
                         (check (uncompress snapshot) => (append-u8vectors [data data]))
                         (check (fx< (fx- (u8vector-length snapshot) first-size)
                                     (fxquotient first-size 4)) => #t))))
                   (writer.close)))))))
       (test-case "explicit flush publishes underlying buffered output; detach keeps sink open"
         (let* ((output (open-buffered-writer #f))
                (sink (zlib-test-sink output 0))
                (buffered (open-buffered-writer sink 4096))
                (data (string->utf8 "persistent dictionary persistent dictionary")))
           (using (writer (open-deflate-writer buffered 7 flush: #t) : DeflateWriter)
             (unwind-protect
               (begin
                 (writer.write data)
                 ;; Automatic flushing affects zlib, not the downstream buffer.
                 (check (get-memory-output-u8vector output #f) => '#u8())
                 (writer.flush)
                 (check (uncompress (get-memory-output-u8vector output #f)) => data)
                 (check (zlib-test-sink-closes sink) => 0)
                 (writer.write data)
                 (writer.flush)
                 (check (uncompress (get-memory-output-u8vector output #f))
                        => (append-u8vectors [data data]))
                 (buffer-detach! writer)
                 (check (zlib-test-sink-closes sink) => 0)
                 (check-exception (writer.flush) io-closed-error?)
                 (check (uncompress (get-memory-output-u8vector output #f))
                        => (append-u8vectors [data data])))
               (writer.close)))
           (BufferedWriter-close buffered)
           (check (zlib-test-sink-closes sink) => 1)
           (BufferedWriter-close output)))))))
