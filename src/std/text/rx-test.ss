;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; std/text/rx tests
(import :std/error
        :std/test
        :std/text/rx)
(export rx-test)

(def (m? pattern subject . options)
  (rx-match? (apply compile-rx pattern options) subject))

(def (refused? pattern)
  (with-catch (lambda (e) #t) (lambda () (compile-rx pattern) #f)))

(def rx-test
  (test-suite "test :std/text/rx"
    (test-case "literals, classes and repeats"
      (check (m? "abc" "xxabcxx") => #t)
      (check (m? "abc" "xxabxcx") => #f)
      (check (m? "a[0-9]+b" "a123b") => #t)
      (check (m? "a[0-9]+b" "ab") => #f)
      (check (m? "a[^0-9]b" "a-b") => #t)
      (check (m? "a[^0-9]b" "a5b") => #f)
      (check (m? "x{2,3}y" "axxy") => #t)
      (check (m? "^x{2,3}y" "xy") => #f)
      (check (m? "^x{2}$" "xxx") => #f)
      (check (m? "a{,2}" "a{,2}") => #t)
      (check (m? "(?:ab|cd)+e" "zcdabe") => #t)
      (check (m? "[[:digit:]]{3}" "a12b") => #f)
      (check (m? "[[:alpha:]_]+=" "my_var=") => #t)
      (check (m? "\\d\\s\\w" "1 a") => #t)
      (check (m? "\\x41\\x{42}\\103" "ABC") => #t)
      (check (m? "a\\.b" "axb") => #f)
      (check (m? "\\Q.*\\E" "a.*b") => #t)
      (check (m? "\\Q.*\\E" "ab") => #f))

    (test-case "anchors and word boundaries"
      (check (m? "^abc$" "abc") => #t)
      (check (m? "^abc$" "abc\n") => #f)
      (check (m? "^b" "a\nb") => #f)
      (check (m? "^b" "a\nb" multiline: #t) => #t)
      (check (m? "(?m)a$" "a\nb") => #t)
      (check (m? "\\bselect\\b" "a select b") => #t)
      (check (m? "\\bselect\\b" "selected") => #f)
      (check (m? "\\bselect\\b" "select") => #t)
      (check (m? "\\Bect" "select") => #t)
      (check (m? "\\Aab\\z" "ab") => #t)
      (check (m? "\\Aab\\z" "xab") => #f))

    (test-case "flags"
      (check (m? "select" "SELECT") => #f)
      (check (m? "select" "SELECT" caseless: #t) => #t)
      (check (m? "(?i)sel[a-e]ct" "SELECT") => #t)
      (check (m? "a(?i:b)c" "aBc") => #t)
      (check (m? "a(?i:b)c" "aBC") => #f)
      (check (m? "a.b" "a\nb") => #f)
      (check (m? "(?s)a.b" "a\nb") => #t)
      (check (m? "a.b" "a\nb" dotall: #t) => #t))

    (test-case "bytes and UTF-8"
      (check (m? "caf." "café") => #t)
      (check (m? "^.{4}$" "café") => #t)
      (check (m? "é+" "cafééé") => #t)
      (check (m? "[\\x7f-\\x{ff}]" "naïve") => #t)
      (check (m? "[\\x7f-\\x{ff}]" "naive") => #f)
      (check (m? "x" (u8vector #xff #xfe 120)) => #t)
      (check (m? "a" (string->utf8 "bab") ) => #t)
      (check (rx-match? (compile-rx "b") "abc" 2) => #f)
      (check (rx-match? (compile-rx "b") "abc" 0 1) => #f))

    (test-case "text matches advance by whole characters and report byte offsets"
      ;; U+0100 and U+0180 have the same low seven bits. The cache
      ;; must discriminate them even after replacing an existing entry.
      (let (re (compile-rx "^[Ā]$"))
        (check (rx-match? re "Ā") => #t)
        (check (rx-match? re "ƀ") => #f)
        (check (rx-match? re "Ā") => #t))
      (check (refused? "\\x{110000}") => #t)
      (check (m? "^..$" "é") => #f)
      (check (m? "^[é]$" "λ") => #f)
      (check (m? "^[^é]$" "é") => #f)
      (check (m? "^[α-ω]+$" "λπ") => #t)
      (check (m? "^[^α-ω]+$" "λπ") => #f)
      (check (m? "^[α-ω]+$" "λπ🙂") => #f)
      (check (m? "^[é-λ]$" "Ā") => #t)
      (check (m? "^[^\\W]$" "λ") => #f)
      (check (m? "^[\\W]$" "λ") => #t)
      (let (re (compile-rx "(.)(.)(.)"))
        (check (rx-match re "é日🙂") => #(0 9 0 2 2 5 5 9))
        (check (rx-search re "é日🙂") => ["é日🙂" "é" "日" "🙂"])
        (check (rx-search re "é日") => #f))
      (check (rx-search (compile-rx "([α-ω]+)") "abcλβ!") => ["λβ" "λβ"])
      (check (rx-search (compile-rx "^(.)(.)$") "é") => #f)
      (check (rx-match (compile-rx "^.$") #u8(255)) => #(0 1))
      (check (rx-match (compile-rx "^..$") #u8(226 130)) => #(0 2))
      (check (rx-match (compile-rx "^.$") #u8(192 128)) => #f)
      (check (rx-match (compile-rx "^.$") #u8(237 160 128)) => #f)
      (check (rx-match (compile-rx "^.$") #u8(244 144 128 128)) => #f))

    (test-case "capture representation is independent of the pattern's units"
      (let ((text (compile-rx "(.)"))
            (binary (compile-rx "(.)" bytes: #t)))
        (check (rx-search text "é" bytes: #t) => [#u8(195 169) #u8(195 169)])
        (check (rx-search text #u8(195 169) bytes: #f) => ["é" "é"])
        (check (rx-search binary "é") => [#u8(195) #u8(195)])
        (check (rx-search binary "a" bytes: #f) => ["a" "a"])
        (check (rx-search text "abé" 2 4 bytes: #t) => [#u8(195 169) #u8(195 169)])
        (check (rx-search text "é" 1 2 bytes: #t) => [#u8(169) #u8(169)])
        (check-exception (rx-search text "é" 1 2) ContractViolation?)
        (check-exception (rx-search binary "é" bytes: #f) ContractViolation?)
        (check-exception (rx-search text #u8(255) bytes: #f) ContractViolation?)))

    (test-case "groups, as Perl and Go choose them"
      (check (rx-match (compile-rx "(\\w+)@(\\w+)(x)?") "mail drew@example now")
             => #(5 17 5 9 10 17 #f #f))
      (check (rx-search (compile-rx "(\\w+)@(\\w+)(x)?") "mail drew@example now")
             => ["drew@example" "drew" "example" #f])
      (check (rx-search (compile-rx "a(b*)") "xabbb") => ["abbb" "bbb"])
      (check (rx-search (compile-rx "a(b*?)") "xabbb") => ["a" ""])
      (check (rx-search (compile-rx "a(b+?)b") "xabbb") => ["abb" "b"])
      (check (rx-search (compile-rx "(a|ab)(c|bcd)") "abcd") => ["abcd" "a" "bcd"])
      (check (rx-search (compile-rx "(?:x(y))+") "xyxy") => ["xyxy" "y"])
      (check (rx-search (compile-rx "(?P<name>b)") "abc") => ["b" "b"])
      (check (rx-search (compile-rx "\\bon(e)") "gone one") => ["one" "e"])
      (check (rx-match (compile-rx "z") "abc") => #f)
      (check (rx-match (compile-rx "^b") "abc" 1) => #(1 2))
      (check (rx-match? (compile-rx "^b") "abc" 1) => #t)
      (check (rx-match (compile-rx "\\bb") "abc" 1) => #(1 2))
      (check (rx-groups (compile-rx "(a)(?:b)(?<c>d)")) => 2))

    (test-case "cached capture steps preserve priority and local offsets"
      ;; The second alternative wins provisionally. A higher-priority
      ;; thread can still displace it, or fail after consuming more input.
      (let (re (compile-rx "(a+b)|(a)"))
        (check (rx-match re "aaa!") => #(0 1 #f #f 0 1))
        (check (rx-match re "xaaab") => #(1 5 1 5 #f #f))
        (check (rx-match re "xaaab" 2 4) => #(2 3 #f #f 2 3))
        (check (rx-match-octets re "aaab") => #(0 4 0 4 #f #f))
        (check (rx-match re "aaa!") => #(0 1 #f #f 0 1)))
      ;; Same transition index, different capture actions.
      (let (re (compile-rx "(Ā)|(ƀ)"))
        (check (rx-match re "Ā") => #(0 2 0 2 #f #f))
        (check (rx-match re "ƀ") => #(0 2 #f #f 0 2))
        (check (rx-match re "Ā") => #(0 2 0 2 #f #f)))
      (let (re (compile-rx "([a-z]*)(.*)"))
        (check (rx-search re "ab12") => ["ab12" "ab" "12"])
        (check (rx-search re "abc") => ["abc" "abc" ""])
        (check (rx-match re "") => #(0 0 0 0 0 0))))

    (test-case "octet strings, and patterns of bytes"
      (def (octets str) (list->string (map integer->char (u8vector->list (string->utf8 str)))))
      (def (bytes . codes) (list->string (map integer->char codes)))
      (check (rx-match-octets? (compile-rx "é") (octets "café")) => #t)
      (check (rx-match-octets? (compile-rx "^caf.$") (octets "café")) => #t)
      (check (rx-match-octets (compile-rx "(b+)") "abbc") => #(1 3 1 3))
      (check (rx-match-octets? (compile-rx "^.$" bytes: #t) (octets "é")) => #f)
      (check (rx-match-octets? (compile-rx "^..$" bytes: #t) (octets "é")) => #t)
      (check (rx-match-octets? (compile-rx "[\\x80-\\xff]" bytes: #t) (bytes #xe9)) => #t)
      (check (rx-match-octets? (compile-rx "[^a]" bytes: #t) (bytes #xff)) => #t)
      (check (rx-match-octets? (compile-rx "\\xe9" bytes: #t caseless: #t) (bytes #xc9)) => #t)
      (check (rx-match-octets? (compile-rx "\\xf7" bytes: #t caseless: #t) (bytes #xd7)) => #f)
      (check (rx-match-octets? (compile-rx "\\x{ff}" bytes: #t) (bytes #xff)) => #t)
      (check (refused? "\\x{100}" ) => #f)
      (check (with-catch (lambda (e) 'refused) (lambda () (compile-rx "[\\x{100}]" bytes: #t)))
             => 'refused))

    (test-case "no backtracking: a pattern that would take forever takes a moment"
      (let ((re (compile-rx "(a+)+$"))
            (subject (string-append (make-string 100000 #\a) "b")))
        (check (rx-match? re subject) => #f)
        (check (fx< (rx-state-count re) 10) => #t)))

    (test-case "what RE2 can't do is refused"
      (check (refused? "(?=a)") => #t)
      (check (refused? "(?<!a)b") => #t)
      (check (refused? "a(b") => #t)
      (check (refused? "a)b") => #t)
      (check (refused? "*a") => #t)
      (check (refused? "[b-a]") => #t)
      (check (refused? "\\1") => #t)
      (check (m? "\\12" "\n") => #t))

    (test-case "a subject and its bounds are checked"
      (let (re (compile-rx "b"))
        (check-exception (rx-match? re 'abc) ContractViolation?)
        (check-exception (rx-match re "abc" 2 1) ContractViolation?)
        (check-exception (rx-search re "abc" 0 9) ContractViolation?)
        (check-exception (rx-match-octets? re "abc" -1) ContractViolation?)
        (check (rx-match? re (string->utf8 "abc") 1 2) => #t)
        (check (rx-match? re "abc" 2) => #f)
        (check (rx-search re "abc" 2) => #f)))))
