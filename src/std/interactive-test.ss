;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; test for :std/interactive
(import :std/test
        :std/interactive
        (only-in :std/format/api format))
(export interactive-test)

;; as doc/doc-index.ss writes it
(def index
  '(#(("src/std/format/api.md" 5 "### format\nSee the other page.")
      ("src/std/format.md" 7 "### format\n```scheme def\n(format fmt arg ...)\n```\nFormats.")
      ("src/std/example.md" 3 "## Use\n(cons 1 2)")
      ("src/std/other.md" 4 "### cons\nAnother cons.")
      ("src/gambit-doc/pairs.md" 9 "### cons\nMakes a pair.")
      ("src/std/example.md" 8 "## Example\n(only-an-example)"))
    (cons ("std/example" 2 2) ("std/other" 3 0) ("gambit-doc/pairs" 4 0))
    (format ("std/format/api" 0 1) ("std/format" 1 0))
    (only-an-example ("std/example" 5 2))))

(def (with-index thunk)
  (let (file (path-expand (string-append "doc-index-" (number->string (random-integer 1000000000)) ".scm")
                          (or (getenv "TMPDIR" #f) "/tmp")))
    (call-with-output-file file (cut write index <>))
    (setenv "GERBIL_DOC_INDEX" file)
    (unwind-protect
      (thunk)
      (begin
        (setenv "GERBIL_DOC_INDEX")
        (delete-file file)))))

(defrule (doc id)
  (with-output-to-string [] (lambda () (@doc id))))

(def interactive-test
  (test-suite "test :std/interactive"
    (test-case "@doc"
      (with-index
       (lambda ()
         ;; the module above has the docs, and not the one that defines it
         (check (doc format)
                => (string-append ";; :std/format  (src/std/format.md:7)\n"
                                  "### format\n(format fmt arg ...)\nFormats.\n"
                                  ";; also in: :std/format/api\n"))
         ;; a binding of the prelude: gambit goes before std, and an example doesn't count
         (check (doc cons)
                => (string-append ";; :gambit-doc/pairs  (src/gambit-doc/pairs.md:9)\n"
                                  "### cons\nMakes a pair.\n"
                                  ";; also in: :std/other\n"))
         (check (doc only-an-example)
                => ";; :std/example  (src/std/example.md:8)\n## Example\n(only-an-example)\n")
         (check (doc no-such-name) => "No documentation for no-such-name\n"))))
    (test-case "repl-help, for ,h and (help x)"
      (with-index
       (lambda ()
         ;; ,(h cons) gives a symbol, and (help cons) or ,h after an error a procedure
         (check (help-of 'cons) => (doc cons))
         (check (help-of cons) => (doc cons))
         (check (help-of (lambda () 1)) ? (cut string-prefix? "No documentation for #<procedure" <>))
         (check (help-of 'no-such-name) => "No documentation for no-such-name\n")
         (check (help-of 42) => "No documentation for 42\n"))))))

(def (help-of subject)
  (with-output-to-string [] (lambda () (repl-help subject))))
