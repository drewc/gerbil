;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Run check-examples.ss on the pages in doc/testdata/examples and check what it reports.
;;; Run it in the checkout, after make stdlib:
;;;   ./run.sh gxi doc/check-examples-test.ss
(import :std/misc/process
        :std/format)
(export main)

;; (page expected-exit-code expected-output ...)
(def cases
  '(("doc/testdata/examples/src/std/values.md" 0
     "values.md:36: STALE (+ 1 1)"
     "values.md:38: RAISES (car '())"
     "values.md:39: UNREAD (list 1"
     "OK 11, STALE 1, RAISES 1, UNREAD 1, TIMEOUT 0, ERROR 0, SKIPPED 0")
    ;; the checker couldn't run these pages: it fails, and says how
    ("doc/testdata/no-such-page.md" 1 "no-such-page.md:0: ERROR no such page")
    ("doc/testdata/examples/src/guide/exit.md" 1
     "exit.md:0: ERROR its gxi exited with status 3 before its last example"
     "OK 0, STALE 0, RAISES 0, UNREAD 0, TIMEOUT 0, ERROR 1, SKIPPED 0")
    ("doc/testdata/examples/src/guide/hang.md" 1
     "hang.md:0: TIMEOUT its gxi was killed after 5 seconds"
     "OK 0, STALE 0, RAISES 0, UNREAD 0, TIMEOUT 1, ERROR 0, SKIPPED 0")
    ;; examples that run as at the REPL: pp, shared structure, continuations, the
    ;; readtable of the REPL, a deadlock
    ("doc/testdata/examples/src/guide/repl.md" 0
     "OK 14, STALE 0, RAISES 0, UNREAD 0, TIMEOUT 0, ERROR 0, SKIPPED 0")))

;; whether sub appears in str
(def (contains? str sub)
  (let ((n (string-length str)) (m (string-length sub)))
    (let loop ((i 0))
      (cond ((> (+ i m) n) #f)
            ((string=? (substring str i (+ i m)) sub) #t)
            (else (loop (1+ i)))))))

(def (run-check page)
  (let* ((code 0)
         (output (run-process ["gxi" "doc/check-examples.ss" page]
                              stderr-redirection: #t
                              check-status: (lambda (status settings) (set! code status)))))
    (values (quotient code 256) output)))

(def (main)
  ;; hang.md times out in 5 seconds
  (setenv "DOC_EXAMPLES_TIMEOUT" "5")
  (let (failures
        (filter
         (lambda (c)
           (let ((page (car c)) (expected (cadr c)) (strings (cddr c)))
             (let ((values code output) (run-check page))
               (let (ok? (and (= code expected) (andmap (cut contains? output <>) strings)))
                 (printf "%a %a\n" (if ok? "PASS" "FAIL") page)
                 (unless ok? (printf "  exit %a, expected %a; output:\n%a" code expected output))
                 (not ok?)))))
         cases))
    (exit (if (null? failures) 0 1))))
