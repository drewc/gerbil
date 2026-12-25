;;; -*- Gerbil -*-
;;; © vyzo
;;; chunked io tests
(import :std/test
        :std/error
        :std/io
        :std/io/bio/buffer
        ./chunked)
(export chunked-test)

(def chunked-test
  (test-suite "chunked io"
    (test-case "writer"
      (def mem-writer
        (open-buffered-writer #f))
      (def chunked-writer
        (open-chunked-writer
         mem-writer))

      (check (Writer-write chunked-writer (string->utf8 "the "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "quick "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "brown "))
             ? fixnum?)
      (check (Writer-write chunked-writer (string->utf8 "fox."))
             ? fixnum?)
      (buffer-detach! chunked-writer)

      (check (get-memory-output-string-utf8 mem-writer)
             => "4\r\nthe \r\n6\r\nquick \r\n6\r\nbrown \r\n4\r\nfox.\r\n0\r\n\r\n"))

    (test-case "empty writer"
      (def mem-writer
        (open-buffered-writer #f))
      (def chunked-writer
        (open-chunked-writer
         mem-writer))

      (check (Writer-write chunked-writer (string->utf8 ""))
             => 0)
      (check (get-memory-output-string-utf8 mem-writer #f)
             => "")
      (buffer-detach! chunked-writer)
      (buffer-detach! chunked-writer)

      (check (get-memory-output-string-utf8 mem-writer)
             => "0\r\n\r\n"))

    (test-case "reader"
      (def mem-reader
        (open-buffered-reader
         (string->utf8
          "4\r\nthe \r\n6\r\nquick \r\n6\r\nbrown \r\n4\r\nfox.\r\n0\r\n\r\n")))
      (def chunked-reader
        (open-chunked-reader
         mem-reader))

      (check (utf8->string (read-all-from-reader chunked-reader))
             => "the quick brown fox."))

    (test-case "a read that needs more than one chunk"
      (def (open-chunks)
        (open-chunked-reader
         (open-buffered-reader
          (string->utf8 "4\r\nthe \r\n6\r\nquick \r\n4\r\nfox.\r\n0\r\n\r\n"))))
      (def buffer (make-u8vector 20 0))

      (check (Reader-read (open-chunks) buffer 0 14 14)
             => 14)
      (check (utf8->string (subu8vector buffer 0 14))
             => "the quick fox.")
      ;; no more is waited for than what is needed
      (check (Reader-read (open-chunks) buffer 0 20 5)
             => 10)
      (check-exception (Reader-read (open-chunks) buffer 0 20 20)
                       PrematureEndOfInput?))))
