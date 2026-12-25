;;; -*- Gerbil -*-
;;; © vyzo
;;; Buffered IO tests
(import :std/test
        :std/interface
        :std/error
        :std/iter
        :std/misc/ports
        ../interface
        ../util
        ./types
        (only-in ./macros if-input-buffer if-output-buffer)
        (only-in ./cache buffer-cache.get buffer-cache.put!)
        ./port
        (only-in ./reader bio-read-string-utf8-generic)
        ./api)
(export bio-input-test
        bio-output-test
        bio-with-buffered-test
        bio-port-test
        ;;bio-varint-delimited-test
        )

(def (make-test-u8vector size)
  (let (u8v (make-u8vector size))
    (for (i (in-range size))
      (u8vector-set! u8v i (modulo i 256)))
    u8v))

(def (open-string-buffered-reader input)
  (open-buffered-reader (string->utf8 input)))

(defstruct FailingCloseSink (failure (closes : :fixnum := 0)))

(implement Writer FailingCloseSink
  (write (lambda (self input start end) (raise self.failure)))
  (close (lambda (self) (set! self.closes (fx+ self.closes 1)))))

(def bio-input-test
  (test-suite "buffered reader"
    (test-case "input windows commit explicitly and never refill"
      (let ((reader (open-buffered-reader #u8(11 22)))
            (calls 0))
        (check (if-input-buffer (begin (set! calls (1+ calls)) reader)
                   (buf start end advance!)
                 (u8vector-ref buf start)
                 #f)
               => 11)
        (check calls => 1)
        (check-exception
         (if-input-buffer reader (buf start end advance!)
           (advance! (1+ end))
           #f)
         ContractViolation?)
        (check (BufferedReader-read-u8 reader) => 11)
        (check (if-input-buffer reader (buf start end advance!)
                 (begin (advance! end) start)
                 #f)
               => 1)
        (check (if-input-buffer reader (buf start end advance!) #t #f) => #f)
        (BufferedReader-close reader)
        (check (if-input-buffer reader (buf start end advance!) #t #f) => #f))
      (let (reader (open-string-port-buffered-reader (open-input-string "abc")))
        (check (if-input-buffer reader (buf start end advance!) #t #f) => #f)
        (check (BufferedReader-read-u8 reader) => 97)
        (check (if-input-buffer reader (buf start end advance!) (u8vector-ref buf start) #f)
               => 98)
        (BufferedReader-close reader)))

    (test-case "u8vector input"
      (let* ((u8v (make-test-u8vector 1024))
             (brd (open-buffered-reader u8v))
             (buf (make-u8vector 64)))
        (for (i (in-range 16))
          (check (BufferedReader-read brd buf) => 64)
          (for (j (in-range 64))
            (check (u8vector-ref buf j) => (modulo (+ (* i 64) j) 256))))
        (check (BufferedReader-read brd buf) => 0)
        (check-exception (BufferedReader-read brd buf 0 64 1) io-error?)
        (check-exception (BufferedReader-read brd buf 0 64 30) io-error?)
        (check-exception (BufferedReader-read brd buf 0 64 64) io-error?)))

    (test-case "u8 input"
      (let* ((u8v (make-test-u8vector 1024))
             (brd (open-buffered-reader u8v)))
        (for (i (in-range 1024))
          (check (BufferedReader-peek-u8 brd) => (modulo i 256))
          (check (BufferedReader-read-u8 brd) => (modulo i 256)))
        (check (BufferedReader-peek-u8 brd) ? eof-object?)
        (check (BufferedReader-read-u8 brd) ? eof-object?)))

    (test-case "put-back grows a partially consumed buffer"
      (let ((brd (open-buffered-reader #u8(10 20 30)))
            (buf (make-u8vector 4)))
        (check (BufferedReader-read-u8 brd) => 10)
        (BufferedReader-put-back brd '(5 10))
        (check (BufferedReader-read brd buf) => 4)
        (check buf => #u8(5 10 20 30))
        (check (BufferedReader-read-u8 brd) ? eof-object?)))

    (test-case "put-back grows geometrically and keeps cache ownership"
      (let* ((old (buffer-cache.get 4096))
             (next (buffer-cache.get 8192))
             (mem (make-memory-input-buffer old #f #t 0 4096))
             (brd (BufferedReader mem))
             (out (make-u8vector 4096)))
        (u8vector-fill! old 0)
        (buffer-cache.put! next)
        (BufferedReader-put-back brd 1)
        (check-eq? mem.buf next)
        (check mem.cached? => #t)
        (let (returned (buffer-cache.get 4096))
          (check-eq? returned old)
          (buffer-cache.put! returned))
        (BufferedReader-put-back brd (make-list 4096 2))
        (check (u8vector-length mem.buf) => 16384)
        (check mem.rlo => 0)
        (check mem.rhi => 8193)
        (check (BufferedReader-read brd out) => 4096)
        (check out => (make-u8vector 4096 2))
        (check (BufferedReader-read-u8 brd) => 1)
        (check (BufferedReader-read brd out) => 4096)
        (check out => (make-u8vector 4096 0))
        (let (last mem.buf)
          (BufferedReader-close brd)
          (let (returned (buffer-cache.get 16384))
            (check-eq? returned last)
            (buffer-cache.put! returned)))))

    (test-case "put-back can grow an empty buffer by the full request"
      (let (brd (open-buffered-reader #u8()))
        (BufferedReader-put-back brd 5)
        (BufferedReader-put-back brd (make-list 9000 1))
        (check (BufferedReader-available brd) => 9001)
        (BufferedReader-skip brd 9000)
        (check (BufferedReader-read-u8 brd) => 5)
        (check (BufferedReader-read-u8 brd) ? eof-object?)))

    (test-case "put-back leaves room for a numeric read to refill"
      (let* ((source (open-buffered-reader #u8(3 4)))
             (brd (open-source-buffered-reader (Reader source) (make-u8vector 4) #f)))
        (BufferedReader-put-back brd '(1 2))
        (check (BufferedReader-read-u32 brd) => #x01020304)))

    (test-case "a numeric read spans put-back bytes and a string port"
      (let (brd (open-string-port-buffered-reader (open-input-string "abc") 4))
        (BufferedReader-put-back brd '(1 2 3 4 5))
        (check (BufferedReader-read-uint brd 8) => #x0102030405616263)))

    (test-case "a rejected prefix keeps the unread bytes"
      (let* ((mem (make-memory-input-buffer (u8vector 3 4 0 0) #f #f 0 2))
             (brd (BufferedReader mem)))
        (check-exception (BufferedReader-put-back brd '(1 256)) type-exception?)
        (check (BufferedReader-available brd) => 2)
        (check (BufferedReader-read-u16 brd) => #x0304)))

    (test-case "input skipping"
      (let* ((u8v (make-test-u8vector 1024))
             (brd (open-buffered-reader u8v))
             (buf (make-u8vector 64)))
        (BufferedReader-skip brd 3)
        (check (BufferedReader-read brd buf) => 64)
        (for (i (in-range 64))
          (check (u8vector-ref buf i) => (modulo (+ i 3) 256)))
        (BufferedReader-skip brd 950)
        (u8vector-fill! buf 0)
        (check (BufferedReader-read brd buf) => 7)
        (for (i (in-range 7))
          (check (u8vector-ref buf i) => (modulo (+ 1017 i) 256)))
        (for (i (in-range 7 64))
          (check (u8vector-ref buf i) => 0))))

    (test-case "input delimiting"
      (let* ((u8v (make-test-u8vector 1024))
             (brd (open-buffered-reader u8v))
             (buf (make-u8vector 64)))
        (BufferedReader-skip brd 7)
        (let (dbrd (BufferedReader-delimit brd 10))
          (check (BufferedReader-read dbrd buf) => 10)
          (for (i (in-range 10))
            (check (u8vector-ref buf i) => (+ 7 i)))
          (for (i (in-range 10 64))
            (check (u8vector-ref buf i) => 0))
          (check (BufferedReader-read dbrd buf) => 0))
        (check (BufferedReader-read brd buf) => 64)
        (for (i (in-range 64))
          (check (u8vector-ref buf i) => (modulo (+ 17 i) 256)))))

    (test-case "buffer refill"
      (let* ((u8v (make-test-u8vector 1024))
             (brd1 (open-buffered-reader u8v))
             (brd2 (open-buffered-reader (Reader brd1) 384))
             (buf (make-u8vector 64)))
        (def (verify-buf start end offset)
          (for (i (in-range start end))
            (check (u8vector-ref buf i) => (modulo (+ offset i) 256))))
        (for (i (in-range 16))
          (check (BufferedReader-read brd2 buf) => 64)
          (verify-buf 0 64 (* i 64)))
        (check (BufferedReader-peek-u8 brd2) ? eof-object?)))

    (test-case "integer input"
      (let* ((u8v (u8vector
                   ;; u16
                   #x01 #x02
                   ;; u32
                   #x01 #x02 #x03 #x04
                   ;; u64
                   #x01 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   ;; s16
                   #x01 #x02
                   #x81 #x02
                   ;; s32
                   #x01 #x02 #x03 #x04
                   #x81 #x02 #x03 #x04
                   ;; s64
                   #x01 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   #x81 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   ;; varuint
                   #xaf #x96 #x13
                   ;; varint
                   #xde #xac #x26
                   #xdd #xac #x26
                   ))
             (brd (open-buffered-reader u8v)))
        (check (BufferedReader-read-u16 brd) => #x0102)
        (check (BufferedReader-read-u32 brd) => #x01020304)
        (check (BufferedReader-read-u64 brd) => #x0102030405060708)
        (check (BufferedReader-read-s16 brd) => #x0102)
        (check (BufferedReader-read-s16 brd) => -32510)
        (check (BufferedReader-read-s32 brd) => #x01020304)
        (check (BufferedReader-read-s32 brd) => -2130574588)
        (check (BufferedReader-read-s64 brd) => #x0102030405060708)
        (check (BufferedReader-read-s64 brd) => -9150748177064392952)
        (check (BufferedReader-read-varuint brd) => 314159)
        (check (BufferedReader-read-varint brd) => 314159)
        (check (BufferedReader-read-varint brd) => -314159)))

    (test-case "signed integers wider than eight bytes"
      (for (width '(9 16))
        (let* ((writer (open-buffered-writer #f))
               (sign-bit (arithmetic-shift 1 (1- (* 8 width))))
               (values [(- sign-bit) -1 0 (1- sign-bit)]))
          (for (n values)
            (check (BufferedWriter-write-sint writer n width) => width))
          (let (reader (open-buffered-reader (get-memory-output-u8vector writer)))
            (for (n values)
              (check (BufferedReader-read-sint reader width) => n))))))

    (test-case "invalid signed widths are rejected before IO"
      (let ((reader (open-buffered-reader #u8(42)))
            (writer (open-buffered-writer #f)))
        (for (width [0 -1 (##greatest-fixnum)])
          (check-exception (BufferedReader-read-sint reader width) contract-violation-error?)
          (check-exception (BufferedWriter-write-sint writer 1 width) contract-violation-error?))
        (check (BufferedReader-read-u8 reader) => 42)
        (check (get-memory-output-u8vector writer) => #u8())))

    (test-case "generic varuint rejects premature EOF"
      ;; Memory buffers shorter than max-bits/8 select the generic reader.
      (for-each
       (lambda (bytes)
         (let (brd (open-buffered-reader bytes))
           (check-exception (BufferedReader-read-varuint brd) io-error?)))
       (list #u8() #u8(128) #u8(128 128)))
      (let (brd (open-buffered-reader #u8(128 1)))
        (check (BufferedReader-read-varuint brd) => 128)))

    (test-case "byte-counted UTF-8 input"
      (for-each
       (lambda (open-reader)
         (for-each
          (lambda (text)
            (let* ((bytes (string->utf8 text))
                   (brd (open-reader (u8vector-append bytes #u8(42)))))
              (check (BufferedReader-read-string-utf8-bytes brd (u8vector-length bytes)) => text)
              (check (BufferedReader-read-u8 brd) => 42)
              (BufferedReader-close brd)))
          (list "" "ascii" "café 中文 \U0001F600"))
         (for-each
          (lambda (sample)
            (let* ((bytes (car sample))
                   (brd (open-reader (u8vector-append bytes #u8(42)))))
              (check (BufferedReader-read-string-utf8-bytes brd (u8vector-length bytes))
                     => (cdr sample))
              (check (BufferedReader-read-u8 brd) => 42)
              (BufferedReader-close brd)))
          (list (cons #u8(255) (string #\xfffd))
                (cons #u8(194 65) (string #\xfffd #\A))
                (cons #u8(226 130) (string #\xfffd))))
         (for-each
          (lambda (bytes)
            (let (brd (open-reader bytes))
              (check-exception
               (BufferedReader-read-string-utf8-bytes brd (+ 1 (u8vector-length bytes)))
               premature-end-of-input-error?)
              (BufferedReader-close brd)))
          (list #u8() #u8(65) #u8(226 130))))
       (list open-buffered-reader
             (lambda (bytes)
               (open-buffered-reader (Reader (open-buffered-reader bytes)) 1))
             (lambda (bytes)
               (open-input-port-buffered-reader (open-input-u8vector bytes))))))

    (test-case "string input preserves destination offset"
      (for-each
       (lambda (read-string)
         (let ((brd (open-string-buffered-reader "é\U0001F600x"))
               (buf (make-string 5 #\.))
               (chars (box 0)))
           (check (read-string brd buf 1 3 2 chars) => 2)
           (check (unbox chars) => 2)
           (check buf => ".é\U0001F600..")
           (check (BufferedReader-read-char-utf8 brd) => #\x)))
       (list BufferedReader-read-string-utf8 bio-read-string-utf8-generic)))

    (test-case "char input"
      (let* ((input "the quick brown fox jumped over the lazy dog")
             (brd (open-string-buffered-reader input)))
        (for (char (string->list input))
          (check (BufferedReader-read-char-utf8 brd) => char))
        (check (BufferedReader-read-char-utf8 brd) ? eof-object?)))

    (test-case "4-byte char input (fast path)"
      ;; bio-read-char-utf8 fast path via basic-input-buffer (memory-input-buffer).
      (let* ((input "café 中文 \U0001F600 résumé")
             (brd (open-string-buffered-reader input)))
        (for (char (string->list input))
          (check (BufferedReader-read-char-utf8 brd) => char))
        (check (BufferedReader-read-char-utf8 brd) ? eof-object?)))

    (test-case "peek char input"
      ;; peek-char-utf8 must not consume; subsequent peek/read must return the same char.
      ;; Exercises the basic-input-buffer fast path.
      (let* ((input "café \U0001F600")
             (chars (string->list input))
             (brd (open-string-buffered-reader input)))
        (for (char chars)
          (check (BufferedReader-peek-char-utf8 brd) => char)
          (check (BufferedReader-peek-char-utf8 brd) => char)
          (check (BufferedReader-read-char-utf8 brd) => char))
        (check (BufferedReader-peek-char-utf8 brd) ? eof-object?)))

    (test-case "string input"
      (let* ((input "the quick brown fox jumped over the lazy dog")
             (brd (open-string-buffered-reader input))
             (buf (make-string 16)))
        (for (i (in-range (fx/ (fx+ (string-length input) 15) 16)))
          (let* ((expected-chars (min 16 (fx- (string-length input) (* i 16))))
                 (expected-output (substring input (* i 16) (+ (* i 16) expected-chars))))
            (check
             (let (chars-read (box 0))
               (BufferedReader-read-string-utf8 brd buf 0 (string-length buf) 0 chars-read)
               (unbox chars-read))
               => expected-chars)
            (check (substring buf 0 expected-chars) => expected-output)))))

    (test-case "line input"
      (let ((input1 "the quick brown fox jumped over the lazy dog")
            (input2 "the quick brown fox jumped over the lazy dog\n")
            (input3 "the quick brown fox jumped over the lazy dog\r\n"))
        (let (brd (open-string-buffered-reader input1))
          (check (BufferedReader-read-line-utf8 brd) => input1))
        (let (brd (open-string-buffered-reader input2))
          (check (BufferedReader-read-line-utf8 brd) => input1))
        (let (brd (open-string-buffered-reader input2))
          (check (BufferedReader-read-line-utf8 brd #\newline #t) => input2))
        (let (brd (open-string-buffered-reader input3))
          (check (BufferedReader-read-line-utf8 brd '(#\return #\newline)) => input1))
        (let (brd (open-string-buffered-reader input3))
          (check (BufferedReader-read-line-utf8 brd '(#\return #\newline) #t) => input3))
        ;; separator is consumed but the character after it is not over-read
        (let (brd (open-string-buffered-reader "line1\nline2"))
          (check (BufferedReader-read-line-utf8 brd) => "line1")
          (check (BufferedReader-read-line-utf8 brd) => "line2"))
        ;; sep=#f: read to EOF including embedded newlines
        (let (brd (open-string-buffered-reader "hello\nworld"))
          (check (BufferedReader-read-line-utf8 brd #f) => "hello\nworld"))
        ;; sep=#f on empty input returns eof
        (let (brd (open-string-buffered-reader ""))
          (check (BufferedReader-read-line-utf8 brd #f) ? eof-object?))))
    ))

(def bio-output-test
  (test-suite "buffered writer"
    (test-case "output windows commit explicitly and never drain"
      (let ((writer (open-memory-buffered-writer (make-u8vector 3) #f))
            (calls 0))
        (BufferedWriter-write-u8 writer 1)
        (check (if-output-buffer writer (begin (set! calls (1+ calls)) 3)
                   (buf start advance!) #t #f)
               => #f)
        (check calls => 1)
        (check-exception
         (if-output-buffer writer 1 (buf start advance!)
           (advance! (+ start 2))
           #f)
         ContractViolation?)
        (check (if-output-buffer writer 2 (buf start advance!)
                 (begin (u8vector-set! buf start 42) start)
                 #f)
               => 1)
        (check (get-memory-output-u8vector writer #f) => #u8(1))
        (if-output-buffer writer 2 (buf start advance!)
          (begin
            (u8vector-set! buf start 2)
            (u8vector-set! buf (1+ start) 3)
            (advance! (+ start 2)))
          (error "expected space for two bytes"))
        (check (if-output-buffer writer 1 (buf start advance!) #t #f) => #f)
        (check (get-memory-output-u8vector writer) => #u8(1 2 3))
        (check (if-output-buffer writer 1 (buf start advance!) #t #f) => #f)))

    (test-case "close preserves drain failures including false"
      (for-each
       (lambda (failure)
         (let* ((sink (FailingCloseSink failure: failure))
                (writer (open-buffered-writer (Writer sink) 16)))
           (BufferedWriter-write-u8 writer 42)
           (check (with-catch (lambda (e) (list e))
                    (lambda () (BufferedWriter-close writer) 'not-raised))
                  => (list failure))
           (check (FailingCloseSink-closes sink) => 1)
           (BufferedWriter-close writer)
           (check (FailingCloseSink-closes sink) => 1)))
       (list #f 'drain-failed)))
    (test-case "u8vector output"
      (let* ((u8v (make-test-u8vector 1024))
             (bwr (open-buffered-writer #f 128)))
        (for (i (in-range 16))
          (check (BufferedWriter-write bwr u8v (* i 64) (* (+ i 1) 64)) => 64))
        (check (get-memory-output-u8vector bwr) => u8v)))

    (test-case "u8 output"
      (let* ((u8v (make-test-u8vector 1024))
             (bwr (open-buffered-writer #f 128)))
        (for (i (in-range 1024))
          (check (BufferedWriter-write-u8 bwr (u8vector-ref u8v i)) => 1))
        (check (get-memory-output-u8vector bwr) => u8v)))

    (test-case "integer output"
      (let* ((u8v (u8vector
                   ;; u16
                   #x01 #x02
                   ;; u32
                   #x01 #x02 #x03 #x04
                   ;; u64
                   #x01 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   ;; s16
                   #x01 #x02
                   #x81 #x02
                   ;; s32
                   #x01 #x02 #x03 #x04
                   #x81 #x02 #x03 #x04
                   ;; s64
                   #x01 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   #x81 #x02 #x03 #x04 #x05 #x06 #x07 #x08
                   ;; varuint
                   #xaf #x96 #x13
                   ;; varint
                   #xde #xac #x26
                   #xdd #xac #x26
                   ))
             (bwr (open-buffered-writer #f)))
        (check (BufferedWriter-write-u16 bwr #x0102) => 2)
        (check (BufferedWriter-write-u32 bwr #x01020304) => 4)
        (check (BufferedWriter-write-u64 bwr #x0102030405060708) => 8)
        (check (BufferedWriter-write-s16 bwr #x0102) => 2)
        (check (BufferedWriter-write-s16 bwr -32510) => 2)
        (check (BufferedWriter-write-s32 bwr #x01020304) => 4)
        (check (BufferedWriter-write-s32 bwr -2130574588) => 4)
        (check (BufferedWriter-write-s64 bwr #x0102030405060708) => 8)
        (check (BufferedWriter-write-s64 bwr -9150748177064392952) => 8)
        (check (BufferedWriter-write-varuint bwr 314159) => 3)
        (check (BufferedWriter-write-varint bwr 314159) => 3)
        (check (BufferedWriter-write-varint bwr -314159) => 3)
        (check (get-memory-output-u8vector bwr) => u8v)))

    (test-case "char output"
      (let* ((input "the quick brown fox jumped over the lazy dog")
             (bwr (open-buffered-writer #f)))
        (for (char (string->list input))
          (check (BufferedWriter-write-char-utf8 bwr char) => 1))
        (check (get-memory-output-string-utf8 bwr) => input)))

    (test-case "string output"
      (let* ((input "the quick brown fox jumped over the lazy dog")
             (bwr (open-buffered-writer #f)))
        (for (i (in-range (fx/ (fx+ (string-length input) 15) 16)))
          (let* ((input-start (* i 16))
                 (input-end (fxmin (* (+ i 1) 16) (string-length input)))
                 (expected-chars (fx- input-end input-start)))
            (check (BufferedWriter-write-string-utf8 bwr input input-start input-end) => expected-chars)))
        (check (get-memory-output-string-utf8 bwr) => input)))

    (test-case "line output"
      (let ((input "the quick brown fox jumped over the lazy dog")
            (output1 "the quick brown fox jumped over the lazy dog\n")
            (output2 "the quick brown fox jumped over the lazy dog\r\n"))
        (let (bwr (open-buffered-writer #f))
          (check (BufferedWriter-write-line-utf8 bwr input) => (fx+ (string-length input) 1))
          (check (get-memory-output-string-utf8 bwr) => output1))
        (let (bwr (open-buffered-writer #f))
          (check (BufferedWriter-write-line-utf8 bwr input '(#\return #\newline)) => (fx+ (string-length input) 2))
          (check (get-memory-output-string-utf8 bwr) => output2))))
    ))

(def bio-with-buffered-test
  (test-suite "with-buffered-reader/writer"
    (test-case "with-buffered-reader from string"
      (check
        (with-buffered-reader (rd "hello")
          (BufferedReader-read-line-utf8 rd))
        => "hello"))

    (test-case "with-buffered-reader from u8vector"
      (with-buffered-reader (rd #u8(65 66 67))
        (check (BufferedReader-read-u8 rd) => 65)
        (check (BufferedReader-read-u8 rd) => 66)))

    (test-case "with-buffered-reader port passthrough"
      (let (port (open-input-u8vector #u8(1 2 3 4 5)))
        (with-buffered-reader (rd port)
          (check (BufferedReader-read-u8 rd) => 1)
          (check (BufferedReader-read-u8 rd) => 2))
        ;; port must still yield 3 4 5 after reader exits
        (check (read-u8 port) => 3)
        (check (read-u8 port) => 4)))

    (test-case "port-available counts putback plus port buffer"
      ;; open-input-u8vector pre-loads all bytes into the port's internal buffer.
      ;; After reading 2 and putting 1 back: putback=1 + port-buffer=3 = 4.
      (let (port (open-input-u8vector #u8(10 20 30 40 50)))
        (with-buffered-reader (rd port)
          (check (BufferedReader-read-u8 rd) => 10)
          (check (BufferedReader-read-u8 rd) => 20)
          (BufferedReader-put-back rd 20)
          (check (BufferedReader-available rd) => 4))))

    (test-case "with-buffered-writer 'string"
      (check
        (with-buffered-writer (wr 'string)
          (BufferedWriter-write-string-utf8 wr "hello"))
        => "hello"))

    (test-case "with-buffered-writer #f (string)"
      (check
        (with-buffered-writer (wr #f)
          (BufferedWriter-write-string-utf8 wr "world"))
        => "world"))

    (test-case "with-buffered-writer 'u8vector"
      (check
        (with-buffered-writer (wr 'u8vector)
          (BufferedWriter-write-u8 wr 42)
          (BufferedWriter-write-u8 wr 99))
        => #u8(42 99)))

    (test-case "with-buffered-writer binary port flush"
      (let (port (open-output-u8vector))
        (with-buffered-writer (wr port)
          (BufferedWriter-write-u8 wr 10)
          (BufferedWriter-write-u8 wr 20))
        (check (get-output-u8vector port) => #u8(10 20))))

    (test-case "binary port: 4-byte char via generic path"
      ;; port-input-buffer is not a basic-input-buffer, so read-char-utf8 uses
      ;; bio-read-char-utf8-generic.  This exercises the 4-byte (emoji) branch.
      (let* ((input "café 中文 \U0001F600 résumé")
             (port (open-input-u8vector (string->utf8 input))))
        (with-buffered-reader (rd port)
          (check (BufferedReader-read-line-utf8 rd) => input))))

    (test-case "string-port-input-buffer: multibyte UTF-8"
      ;; Reads 1/2/3/4-byte chars from a textual port via string-port-input-buffer.
      (let* ((input "café 中文 \U0001F600")
             (port (open-input-string input)))
        (with-buffered-reader (rd port)
          (check (BufferedReader-read-line-utf8 rd) => input))))

    (test-case "string-port-input-buffer: multiple fills"
      ;; A 16-byte buffer forces many fill! calls for a 200+ byte string.
      (let* ((input (string-append (make-string 80 #\a) "\U0001F600" (make-string 80 #\b)))
             (port (open-input-string input))
             (rd (open-string-port-buffered-reader port 16)))
        (check (BufferedReader-read-line-utf8 rd) => input)))

    (test-case "string-port-output-buffer: partial drain at boundary"
      ;; Write bytes one at a time through an 8-byte buffer.
      ;; "aaaaaaa中xyz": after 7 ASCII bytes and the first byte of '中' (0xe4),
      ;; the buffer is full.  The next write-u8 triggers drain; utf8-complete-prefix-end
      ;; detects the incomplete 3-byte sequence at position 7 and only flushes 7 bytes,
      ;; keeping 0xe4 in the buffer.
      (let* ((input "aaaaaaa中xyz")
             (bytes (string->utf8 input))
             (port  (open-output-string))
             (wr    (open-string-port-buffered-writer port 8)))
        (for (i (in-range (u8vector-length bytes)))
          (BufferedWriter-write-u8 wr (u8vector-ref bytes i)))
        (BufferedWriter-flush wr)
        (check (get-output-string port) => input)))

    (test-case "string-port-available after put-back"
      ;; put-back bytes land in buf[rlo..rhi] (or grow the buffer); rhi-rlo always
      ;; reflects the complete count, so available must include them.
      (let* ((input "hello")
             (rd (open-string-buffered-reader input)))
        ;; consume 3 bytes ("hel"), then put two back
        (check (BufferedReader-read-u8 rd) => (char->integer #\h))
        (check (BufferedReader-read-u8 rd) => (char->integer #\e))
        (check (BufferedReader-read-u8 rd) => (char->integer #\l))
        (BufferedReader-put-back rd (list (char->integer #\h)
                                          (char->integer #\e)))
        ;; available should be 2 (put-back) + 2 remaining ("lo") = 4
        (check (BufferedReader-available rd) => 4)
        ;; and the bytes come back in the right order
        (check (BufferedReader-read-u8 rd) => (char->integer #\h))
        (check (BufferedReader-read-u8 rd) => (char->integer #\e))
        (check (BufferedReader-read-u8 rd) => (char->integer #\l))
        (check (BufferedReader-read-u8 rd) => (char->integer #\o))))

    (test-case "string-port-output-buffer: malformed UTF-8 drain (orphaned continuation bytes)"
      ;; Without the utf8-complete-prefix-end fix, a buffer full of orphaned
      ;; continuation bytes (no leading byte) causes drain to return 0 every time
      ;; and stall forever.  With the fix, utf8-complete-prefix-end returns whi,
      ;; so drain calls utf8->string on the orphaned bytes; Gambit raises a decode
      ;; error rather than hanging.
      (let* ((str-port (open-output-string))
             (wr       (open-string-port-buffered-writer str-port 8)))
        (for (i (in-range 4))
          (BufferedWriter-write-u8 wr #x80))
        (check (BufferedWriter-flush wr) =>! true)))

    (test-case "with-buffered-reader textual port"
      ;; A textual (non-binary) port is wrapped lazily via string-port-input-buffer.
      ;; Reading "hello\n" consumes the separator; "world" is restored to the port
      ;; char buffer on detach, so the port is still usable after the reader exits.
      (let (port (open-input-string "hello\nworld"))
        (with-buffered-reader (rd port)
          (check (BufferedReader-read-line-utf8 rd) => "hello"))
        (check (read-all-as-string port) => "world")))

    (test-case "with-buffered-writer textual port"
      ;; Writing to a string output port via a buffered writer flushes as chars.
      (let (port (open-output-string))
        (with-buffered-writer (wr port)
          (BufferedWriter-write-string-utf8 wr "hello")
          (BufferedWriter-write-u8 wr (char->integer #\newline))
          (BufferedWriter-write-string-utf8 wr "world"))
        (check (get-output-string port) => "hello\nworld")))
    ))

(def bio-port-test
  (test-suite "port buffer management"

    ;; -----------------------------------------------------------------
    ;; utf8-complete-prefix-end unit tests
    (test-case "utf8-complete-prefix-end: empty buffer"
      (check (utf8-complete-prefix-end #u8() 0) => 0))

    (test-case "utf8-complete-prefix-end: ASCII only"
      ;; all bytes < 0x80: complete, return whi
      (check (utf8-complete-prefix-end #u8(#x41 #x42 #x43) 3) => 3))

    (test-case "utf8-complete-prefix-end: complete 2-byte sequence"
      ;; é = 0xc3 0xa9
      (check (utf8-complete-prefix-end #u8(#x41 #xc3 #xa9) 3) => 3))

    (test-case "utf8-complete-prefix-end: incomplete 2-byte sequence"
      ;; only leading byte 0xc3, continuation missing
      (check (utf8-complete-prefix-end #u8(#x41 #xc3) 2) => 1))

    (test-case "utf8-complete-prefix-end: complete 3-byte sequence"
      ;; 中 = 0xe4 0xb8 0xad
      (check (utf8-complete-prefix-end #u8(#xe4 #xb8 #xad) 3) => 3))

    (test-case "utf8-complete-prefix-end: incomplete 3-byte: 2 bytes"
      (check (utf8-complete-prefix-end #u8(#x41 #xe4 #xb8) 3) => 1))

    (test-case "utf8-complete-prefix-end: incomplete 3-byte: 1 byte"
      (check (utf8-complete-prefix-end #u8(#x41 #xe4) 2) => 1))

    (test-case "utf8-complete-prefix-end: complete 4-byte sequence"
      ;; 😀 = 0xf0 0x9f 0x98 0x80
      (check (utf8-complete-prefix-end #u8(#xf0 #x9f #x98 #x80) 4) => 4))

    (test-case "utf8-complete-prefix-end: incomplete 4-byte: 3 bytes"
      (check (utf8-complete-prefix-end #u8(#x41 #xf0 #x9f #x98) 4) => 1))

    (test-case "utf8-complete-prefix-end: incomplete 4-byte: 2 bytes"
      (check (utf8-complete-prefix-end #u8(#x41 #xf0 #x9f) 3) => 1))

    (test-case "utf8-complete-prefix-end: incomplete 4-byte: 1 byte"
      (check (utf8-complete-prefix-end #u8(#x41 #xf0) 2) => 1))

    (test-case "utf8-complete-prefix-end: single orphaned continuation byte"
      ;; 0x80 has no leading byte; treated as orphaned, return whi
      (check (utf8-complete-prefix-end #u8(#x80) 1) => 1))

    (test-case "utf8-complete-prefix-end: four orphaned continuation bytes"
      ;; scan-back limit of 3 reached; return whi (orphaned)
      (check (utf8-complete-prefix-end #u8(#x80 #x80 #x80 #x80) 4) => 4))

    (test-case "utf8-complete-prefix-end: valid seq followed by orphaned continuations"
      ;; 中 then three stray continuation bytes — orphaned, return whi
      (check (utf8-complete-prefix-end #u8(#xe4 #xb8 #xad #x80 #x80 #x80) 6) => 6))

    ;; -----------------------------------------------------------------
    ;; port-input-buffer putback combining

    (test-case "port-input-buffer: putback have < want"
      ;; drain [20] from putback, then read [30 40] from port
      (let* ((port (open-input-u8vector #u8(10 20 30 40 50)))
             (rd   (open-buffered-reader port))
             (buf  (make-u8vector 3)))
        (check (BufferedReader-read-u8 rd) => 10)
        (check (BufferedReader-read-u8 rd) => 20)
        (BufferedReader-put-back rd 20)
        (check (BufferedReader-read rd buf) => 3)
        (check buf => #u8(20 30 40))))

    (test-case "port-input-buffer: putback have == want"
      ;; putback holds exactly as many bytes as requested
      (let* ((port (open-input-u8vector #u8(10 20 30)))
             (rd   (open-buffered-reader port))
             (buf  (make-u8vector 1)))
        (check (BufferedReader-read-u8 rd) => 10)
        (BufferedReader-put-back rd 10)
        (check (BufferedReader-read rd buf) => 1)
        (check buf => #u8(10))
        ;; rest of port unaffected
        (check (BufferedReader-read-u8 rd) => 20)))

    (test-case "port-input-buffer: putback have > want"
      ;; consume partial slice of putback, leave remainder in putback
      (let* ((port (open-input-u8vector #u8(10 20 30 40)))
             (rd   (open-buffered-reader port))
             (buf  (make-u8vector 1)))
        (check (BufferedReader-read-u8 rd) => 10)
        (check (BufferedReader-read-u8 rd) => 20)
        ;; put back both (put-back-many: each is put back in order,
        ;; so putback buffer ends up as [10 20] ready to re-deliver in order)
        (BufferedReader-put-back rd (list 10 20))
        ;; read only 1 byte — should get first byte from putback
        (check (BufferedReader-read rd buf) => 1)
        (check buf => #u8(10))
        ;; second putback byte still available
        (check (BufferedReader-read-u8 rd) => 20)
        ;; then continues from port
        (check (BufferedReader-read-u8 rd) => 30)))

    ;; -----------------------------------------------------------------
    ;; port-skip through putback

    (test-case "port-input-buffer: skip through putback into port"
      (let* ((port (open-input-u8vector #u8(10 20 30 40 50)))
             (rd   (open-buffered-reader port)))
        (check (BufferedReader-read-u8 rd) => 10)
        (check (BufferedReader-read-u8 rd) => 20)
        (BufferedReader-put-back rd (list 10 20)) ; putback = [10 20], port at 30
        ;; skip 3: consume [10 20] from putback + 1 byte (30) from port
        (BufferedReader-skip rd 3)
        (check (BufferedReader-read-u8 rd) => 40)))

    (test-case "port-input-buffer: skip entirely within putback"
      (let* ((port (open-input-u8vector #u8(10 20 30 40)))
             (rd   (open-buffered-reader port)))
        (check (BufferedReader-read-u8 rd) => 10)
        (check (BufferedReader-read-u8 rd) => 20)
        (BufferedReader-put-back rd (list 10 20))
        ;; skip only 1: consume one byte from putback, leave [20]
        (BufferedReader-skip rd 1)
        (check (BufferedReader-read-u8 rd) => 20)
        (check (BufferedReader-read-u8 rd) => 30)))

    ;; -----------------------------------------------------------------
    ;; port-input-buffer-detach! restoring putback bytes to binary port

    (test-case "port-input-buffer: detach restores putback to binary port"
      (let (port (open-input-u8vector #u8(1 2 3 4 5)))
        (with-buffered-reader (rd port)
          (check (BufferedReader-read-u8 rd) => 1)
          (check (BufferedReader-read-u8 rd) => 2)
          ;; put byte 2 back — now in putback buffer
          (BufferedReader-put-back rd 2))
        ;; after with-buffered-reader exits, detach! restores [2] to the port
        (check (read-u8 port) => 2)
        (check (read-u8 port) => 3)
        (check (read-u8 port) => 4)))

    ;; -----------------------------------------------------------------
    ;; string-port-read via BufferedReader-read:
    ;; exercises string-port-read-bytes directly.
    (test-case "string-port-read: large read exceeds buffer"
      ;; Buffer size 8; read 20 bytes from a 20-char ASCII string.
      ;; The first __bio-read call sees an empty buffer and want > buf-len,
      ;; triggering the case that previously looped forever.
      (let* ((input "abcdefghijklmnopqrst")
             (port  (open-input-string input))
             (rd    (open-string-port-buffered-reader port 8))
             (buf   (make-u8vector 20)))
        (check (BufferedReader-read rd buf 0 20 20) => 20)
        (check buf => (string->utf8 input))))

    (test-case "string-port-read: read exactly buffer size"
      ;; want == buf-len also triggers the bypass branch.
      (let* ((input "12345678")
             (port  (open-input-string input))
             (rd    (open-string-port-buffered-reader port 8))
             (buf   (make-u8vector 8)))
        (check (BufferedReader-read rd buf 0 8 8) => 8)
        (check buf => (string->utf8 input))))

    (test-case "string-port-read: EOF with need=0 returns 0"
      ;; Empty port, need=0: must return 0 without hanging or raising.
      (let* ((port (open-input-string ""))
             (rd   (open-string-port-buffered-reader port 8))
             (buf  (make-u8vector 8)))
        (check (BufferedReader-read rd buf 0 8 0) => 0)))

    (test-case "string-port-read: __bio-read case 5 retry with port at EOF"
      ;; want=7 < buf-len=8: __bio-read case 5 fires (not the large-read bypass).
      ;; string-port-fill! fetches all 5 bytes of "hello" and the port reaches EOF.
      ;; __bio-read then calls __retry = string-port-read-bytes with 5 bytes in the
      ;; buffer and the port at EOF.  Without the (fx< rlo rhi) guard,
      ;; string-port-read-bytes would call string-port-fill! again, get 0, and
      ;; return 0, silently discarding the buffered data.
      (let* ((port (open-input-string "hello"))
             (rd   (open-string-port-buffered-reader port 8))
             (buf  (make-u8vector 7)))
        (check (BufferedReader-read rd buf 0 7 5) => 5)
        (check (subu8vector buf 0 5) => (string->utf8 "hello"))))

    ;; -----------------------------------------------------------------
    ;; string-port-skip

    (test-case "string-port-skip: basic skip"
      (let* ((input "hello world")
             (port  (open-input-string input))
             (rd    (open-string-port-buffered-reader port 4)))
        (BufferedReader-skip rd 6)
        (check (BufferedReader-read-line-utf8 rd) => "world")))

    (test-case "string-port-skip: skip across fill boundary"
      ;; 4-byte buffer forces multiple fill! calls; skip well beyond first fill
      (let* ((input (make-string 100 #\a))
             (port  (open-input-string input))
             (rd    (open-string-port-buffered-reader port 4)))
        (BufferedReader-skip rd 97)
        (check (BufferedReader-read-line-utf8 rd) => "aaa")))

    (test-case "string-port-skip: skip multibyte chars"
      (let* ((input "abc中def")
             (port  (open-input-string input))
             (rd    (open-string-port-buffered-reader port 8)))
        ;; "abc" = 3 bytes, "中" = 3 bytes UTF-8; skip 6 to land at 'd'
        (BufferedReader-skip rd 6)
        (check (BufferedReader-read-line-utf8 rd) => "def")))

    ;; -----------------------------------------------------------------
    ;; port-read need=0 at EOF vs need>0 at EOF

    (test-case "port-input-buffer: need=0 at EOF returns 0, not error"
      (let* ((port (open-input-u8vector #u8(1 2 3)))
             (rd   (open-buffered-reader port))
             (buf  (make-u8vector 4)))
        (check (BufferedReader-read rd buf 0 4 3) => 3)
        ;; at EOF with need=0: must not raise premature-end-of-input
        (check (BufferedReader-read rd buf 0 4 0) => 0)))

    (test-case "port-input-buffer: need>0 at EOF raises io-error"
      (let* ((port (open-input-u8vector #u8(1)))
             (rd   (open-buffered-reader port))
             (buf  (make-u8vector 4)))
        (check (BufferedReader-read rd buf 0 4 1) => 1)
        (check-exception (BufferedReader-read rd buf 0 4 1) io-error?)))

    ))

;; (def bio-varint-delimited-test
;;   (test-suite "varint delimited i/o"
;;     (test-case "generic output and input"
;;       (let* ((input "the quick brown fox jumped over the lazy dog")
;;              (writer (open-buffered-writer #f))
;;              (_ (BufferedWriter-write-delimited writer (cut BufferedWriter-write-string-utf8 <> input)))
;;              (output (get-buffer-output-u8vector writer))
;;              (reader (open-buffered-reader output))
;;              (reinput (make-string (string-length input)))
;;              (_ (BufferedReader-read-delimited reader (cut BufferedReader-read-string <> reinput))))
;;         (check reinput => input)
;;         (check (BufferedReader-peek-char-utf8 reader) ? eof-object?)))
;;     (test-case "u8vector output and input"
;;       (let* ((input "the quick brown fox jumped over the lazy dog")
;;              (input-bytes (string->utf8 input))
;;              (writer (open-buffered-writer #f))
;;              (_ (BufferedWriter-write-delimited-u8vector writer input-bytes))
;;              (output (get-buffer-output-u8vector writer))
;;              (reader (open-buffered-reader output))
;;              (reinput-bytes (BufferedReader-read-delimited-u8vector reader))
;;              (reinput (utf8->string reinput-bytes)))
;;         (check reinput => input)
;;         (check (BufferedReader-peek-char-utf8 reader) ? eof-object?)))
;;     (test-case "string output and input"
;;       (let* ((input "the quick brown fox jumped over the lazy dog")
;;              (writer (open-buffered-writer #f))
;;              (_ (BufferedWriter-write-delimited-string-utf8 writer input))
;;              (output (get-buffer-output-u8vector writer))
;;              (reader (open-buffered-reader output))
;;              (reinput (BufferedReader-read-delimited-string-utf8 reader)))
;;         (check reinput => input)
;;         (check (BufferedReader-peek-char-utf8 reader) ? eof-object?)))))
