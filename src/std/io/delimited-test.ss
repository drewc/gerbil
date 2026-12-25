;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Delimited mixin across plain, buffered, and message readers
(import :std/error
        :std/test
        :std/interface
        :std/io
        (only-in :std/io/bio/macros if-input-buffer))
(export delimited-test)

(def delimited-test
  (test-suite "Delimited input"
    (test-case "direct windows follow nested limits and leave trailing bytes alone"
      (for-each
       (lambda (make-view)
         (let* ((source (open-buffered-reader #u8(1 2 3 4 5)))
                (outer (make-view source 3))
                (inner (make-view outer (expt 2 70)))
                (budget (delimited-remaining inner)))
           (check (BufferedReader-read-u8 outer) => 1)
           (check (if-input-buffer inner (buf start end advance!)
                    (subu8vector buf start end)
                    #f)
                  => #u8(2 3))
           (check (delimited-remaining outer) => 2)
           (check (if-input-buffer inner (buf start end advance!)
                    (begin (advance! end) (- end start))
                    #f)
                  => 2)
           (check (delimited-remaining outer) => 0)
           (check (delimited-remaining inner) => (- budget 2))
           (check (if-input-buffer inner (buf start end advance!) #t #f) => #f)
           (check (BufferedReader-read-u8 source) => 4)
           (BufferedReader-close inner)))
       [delimit-buffered-reader
        (lambda ((reader : BufferedReader) limit) (reader.delimit limit))])
      (let* ((source (open-buffered-reader #u8(1 2 3 4)))
             (outer (BufferedReader-delimit source 3))
             (inner (BufferedReader-delimit outer 2)))
        (check (if-input-buffer inner (buf start end advance!)
                 (begin (advance! end) end)
                 #f)
               => 2)
        (check (delimited-remaining inner) => 0)
        (check (delimited-remaining outer) => 1)
        (check (BufferedReader-read-u8 outer) => 3)
        (check (BufferedReader-read-u8 source) => 4)))

    (test-case "a closed source has no window through an open delimiter"
      (let* ((source (open-buffered-reader #u8(1 2)))
             (input (delimit-buffered-reader source 1)))
        (BufferedReader-close source)
        (check (if-input-buffer input (buf start end advance!) #t #f) => #f)
        (check-exception (BufferedReader-read-u8 input) Closed?)))

    (test-case "plain readers expose their remaining budget through the mixin and fast call"
      (using ((source (Reader (open-buffered-reader #u8(1 2 3 4))) : Reader)
              (input (delimit-reader source 3) : Reader)
              (bound (Delimited input) : Delimited))
        (unwind-protect!
          (let (bytes (make-u8vector 2))
            (check (bound.remaining) => 3)
            (check (delimited-remaining (interface-instance-object input)) => 3)
            (check (input.read bytes) => 2)
            (check (delimited-remaining input) => 1)
            (check (input.read bytes) => 1)
            (check (bound.remaining) => 0)
            (check (input.read bytes) => 0))
          (input.close))))

    (test-case "premature underlying EOF preserves an unconsumed arbitrary-precision budget"
      (using ((source (Reader (open-buffered-reader #u8(1 2))) : Reader)
              (input (delimit-reader source (expt 2 70)) : Reader))
        (unwind-protect!
          (begin
            (check (io-copy! input dummy-writer) => 2)
            (check (delimited-remaining input) => (- (expt 2 70) 2)))
          (input.close))))

    (test-case "buffered constructors track reads, skips, peeks, putback and nested limits"
      (for-each
       (lambda (make-input)
         (using ((source (open-buffered-reader #u8(1 2 3 4)) : BufferedReader)
                 (input (make-input source) : BufferedReader)
                 (bound (Delimited input) : Delimited))
           (unwind-protect!
             (begin
               (check (input.peek-u8) => 1)
               (check (bound.remaining) => 3)
               (check (input.read-u8) => 1)
               (check (delimited-remaining input) => 2)
               (input.put-back 1)
               (check (bound.remaining) => 3)
               (using (nested (input.delimit 2) : BufferedReader)
                 (nested.skip 2)
                 (check (delimited-remaining nested) => 0)
                 (check (delimited-remaining input) => 1))
               (check (input.read-u8) => 3)
               (check (bound.remaining) => 0)
               (check (input.peek-u8) ? eof-object?))
             (input.close))))
       [(lambda ((source : BufferedReader)) (source.delimit 3))
        (lambda (source) (delimit-buffered-reader source 3))]))

    (test-case "closing a nested delimited reader closes every enclosing buffer"
      (using ((source (open-buffered-reader #u8(1 2 3)) : BufferedReader)
              (outer (source.delimit 3) : BufferedReader)
              (inner (outer.delimit 2) : BufferedReader))
        (inner.close)
        (check-exception (outer.read-u8) Closed?)
        (check-exception (source.read-u8) Closed?)
        (outer.close)
        (source.close)))

    (test-case "message delimiters and nested views implement Delimited independently"
      (using (messages (open-message-reader (open-buffered-reader #u8(0 0 0 4 1 2 3 4)) 8)
                        : MessageReader)
        (unwind-protect!
          (begin
            (messages.next-message)
            (using ((source (messages.reader) : BufferedReader)
                    (input (source.delimit 3) : BufferedReader)
                    (bound (Delimited input) : Delimited)
                    (nested (input.delimit 2) : BufferedReader))
              (check (bound.remaining) => 3)
              (check (if-input-buffer nested (buf start end advance!) #t #f) => #f)
              (check (nested.read-u8) => 1)
              (check (delimited-remaining nested) => 1)
              (check (bound.remaining) => 2)
              (nested.put-back 1)
              (check (delimited-remaining nested) => 2)
              (check (bound.remaining) => 3)
              (nested.skip 2)
              (check (delimited-remaining nested) => 0)
              (check (bound.remaining) => 1)
              (check (input.read-u8) => 3)
              (check (bound.remaining) => 0)
              (check (source.read-u8) => 4)))
          (messages.close))))))
