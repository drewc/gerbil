;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; std/net/waf/transform tests: each expectation is what Coraza v3.8.1 gives
(import :std/test
        :std/net/waf/transform)
(export transform-test)

(def (t name value)
  ((transformation name) value))

;; an octet string from bytes
(def (bytes . codes)
  (list->string (map integer->char codes)))

;; n copies of a string, as one
(def (copies n (s : :string))
  (let* ((k (string-length s)) (out (make-string (* n k))))
    (let loop ((i 0))
      (when (< i n)
        (string-copy! out (* i k) s)
        (loop (+ i 1))))
    out))

(def transform-test
  (test-suite "test :std/net/waf/transform"
    (test-case "names, in any case"
      (check (procedure? (transformation "urlDecodeUni")) => #t)
      (check (procedure? (transformation "URLDECODEUNI")) => #t)
      (check (transformation "nonesuch") => #f)
      (check (length (transformation-names)) => 34))

    (test-case "case and space"
      (check (t "lowercase" "SeLeCt") => "select")
      (check (t "lowercase" (string->octets "ÉCOLE")) => (string->octets "école"))
      (check (t "lowercase" (bytes 65 #xff)) => (bytes 97 #xef #xbf #xbd))
      (check (t "uppercase" "select") => "SELECT")
      (check (t "compressWhitespace" (bytes 97 9 10 32 #xa0 98)) => "a b")
      (check (t "removeWhitespace" "a b\tc\n") => "abc")
      (check (t "trim" " \t a b \n") => "a b")
      (check (t "trimLeft" "  a ") => "a ")
      (check (t "trimRight" "  a ") => "  a"))

    (test-case "URL and Unicode"
      (check (t "urlDecode" "a%41+b%zz%4") => "aA b%zz%4")
      (check (t "urlDecodeUni" "%u0041%uff21%U00e9+%41%u12") => "AAe A%u12")
      (check (t "urlEncode" "a b*/") => "a+b*%2f")
      (check (t "utf8toUnicode" (string->octets "é😀")) => "%u00e9%u1f600")
      (check (t "utf8toUnicode" (bytes #xff)) => "%ufffd"))

    (test-case "escapes"
      (check (t "jsDecode" "\\x41\\u0042\\uff21\\u{43}\\101\\n\\q") => "ABACA\nq")
      (check (t "jsDecode" "x\\") => "x\\")
      (check (t "cssDecode" "\\41 b\\\nc\\0") => (string-append "Abc" (bytes #xef #xbf #xbd)))
      (check (t "escapeSeqDecode" "\\x41\\101\\n\\q\\") => "AA\nq\\")
      (check (t "htmlEntityDecode" "&lt;&#65;&#x42&amp&notit;&#;&#x;&fjlig;")
             => (string-append "<AB&" (string->octets "¬") "it;&#;&#x;fj"))
      (check (t "htmlEntityDecode" "&#128;&#0;") => (string->octets "€\xfffd;")))

    (test-case "comments and command lines"
      (check (t "replaceComments" "a/*x*/b/*") => "a b ")
      (check (t "removeComments" "a/*x*/bc--d") => "abc")
      (check (t "removeCommentsChar" "a/*b*/c--d#e<!--f-->") => "abcdef")
      (check (t "cmdLine" "C\"A\"T /etc ;  (X),Y") => "cat/etc(x) y"))

    (test-case "paths"
      (check (t "normalizePath" "/a/b/../../../c/./") => "/c/")
      (check (t "normalizePath" "a/../..") => "..")
      (check (t "normalizePath" "./") => "")
      (check (t "normalizePathWin" "C:\\x\\y. .\\z::$DATA") => "C:/x/y/z"))

    ;; more segments than a procedure takes arguments (8192)
    (test-case "a path of very many segments"
      (check (equal? (t "normalizePath" (copies 20000 "a//")) (copies 20000 "a/")) => #t)
      (check (equal? (t "normalizePathWin" (copies 20000 "a.\\")) (copies 20000 "a/")) => #t))

    (test-case "encodings and digests"
      (check (t "base64Decode" "YWJjZA") => "abcd")
      (check (t "base64Decode" "YW Jj") => "a")
      (check (t "base64DecodeExt" "Y-_.W") => (bytes #x63 #xef #xd6))
      (check (t "base64Encode" "abcd") => "YWJjZA==")
      (check (t "hexDecode" "48656c6c6f") => "Hello")
      (check (t "hexDecode" "4g") => "4g")
      (check (t "hexEncode" "Hi") => "4869")
      (check (t "length" "abc") => "3")
      (check (t "hexEncode" (t "sha1" "")) => "da39a3ee5e6b4b0d3255bfef95601890afd80709")
      (check (t "hexEncode" (t "md5" "a")) => "0cc175b9c0f1b6a831c399e269772661")
      (check (t "removeNulls" (bytes 97 0 98)) => "ab")
      (check (t "replaceNulls" (bytes 97 0 98)) => "a b"))))
