;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; Check the REPL examples of the reference and the guide against a build. Run it in the
;;; checkout, after make stdlib:
;;;   ./run.sh gxi doc/check-examples.ss [-v] [src/std/page.md ...]
;;; Without pages, it checks those of src/std, src/gambit-doc, src/guide and src/lang. The
;;; tutorials run in JavaScript, at the REPL in the browser.
;;; An example is a line of a ```scheme block that starts with "> ": the input, which goes on
;;; over the next lines until its data are complete, then what the REPL prints, the lines up
;;; to the next example or the end of the block. Each page runs in its own gxi, which imports
;;; the page's module, :std/<path> for src/std/<path>.md, and runs the examples in order, so
;;; a definition is seen by the examples after it.
;;; It runs them as the REPL does: it reads them with the readtable of the REPL's input port,
;;; which an example can change for the rest of its block; what pp and time print at the REPL
;;; is in their output; a continuation that an example captured returns to the example that
;;; resumes it; and a deadlock is raised in the example that blocks.
;;; What an input prints is what it displays, then each of its values with write, one per
;;; line, or right after what it displayed, as the REPL prints it, with labels for shared
;;; structure, as the REPL writes it, or only for cycles; a void value prints nothing. It
;;; matches the page when the two are the same up to whitespace, where a run of spaces and
;;; newlines counts as one space, object serials, such as the 6 in #<procedure #6 car>, and
;;; the counters of uninterned symbols, such as the 12 in #:g12. A > that ends the output
;;; on the page can be the prompt after it. On the page, ... matches any text. A page that
;;; shows *** ERROR, or error ; why, expects the input to raise. Code in a block with
;;; examples, before the first one or after a blank line that ends an output, runs too, as
;;; setup: it prints nothing, but its error is reported. A block without examples runs
;;; quietly, for its definitions, since it can be a sketch that doesn't run. A block fenced
;;; ```scheme nocheck doesn't run: one whose examples depend on the machine, as its files,
;;; the network, or what is typed at the console, or that changes the session for the rest
;;; of the page.
;;; It reports:
;;;   STALE    the example prints something else than the page shows
;;;   RAISES   the example raises, but the page shows no error
;;;   UNREAD   the input doesn't read
;;;   TIMEOUT  the page didn't finish in time, 120 seconds or $DOC_EXAMPLES_TIMEOUT
;;;   ERROR    a page that doesn't exist, whose module fails to import, or whose gxi exited
;;;            or crashed before its last example, with how it ended
;;; and counts the OK examples, and SKIPPED pages, of modules that aren't built here.
;;; With -v, it shows the page's text and the printed text of each report, and the last
;;; lines of a gxi that ended early. It runs 8 pages at a time, or $DOC_EXAMPLES_JOBS.
;;; The examples are advisory: STALE, RAISES and UNREAD don't fail it. A page that it
;;; couldn't run, an ERROR or a TIMEOUT, makes its exit code 1.
(import :std/misc/ports
        :std/misc/process
        :std/os/signal
        :std/iter
        :std/format)
(export main)

;; the seconds a page has, or $DOC_EXAMPLES_TIMEOUT
(def page-timeout
  (or (alet (t (getenv "DOC_EXAMPLES_TIMEOUT" #f)) (string->number t)) 120))

;;; Pages

;; src/gerbil/runtime/gambit has the text that doc/gambit-doc.ss adds to the pages of
;; src/gambit-doc, which are those of the site
(def page-directories '("src/std" "src/gambit-doc" "src/guide" "src/lang"))

(def skipped-directories '("node_modules" "testdata"))
(def skipped-files '("AGENTS.md" "CLAUDE.md"))

(def (markdown-files directory)
  (let loop ((entries (directory-files directory)) (files []))
    (if (null? entries)
      files
      (let* ((name (car entries))
             (path (path-expand name directory)))
        (cond
         ((or (member name skipped-directories) (member name skipped-files))
          (loop (cdr entries) files))
         ((eq? (file-type path) 'directory)
          (loop (cdr entries) (append (markdown-files path) files)))
         ((equal? (path-extension name) ".md")
          (loop (cdr entries) (cons path files)))
         (else (loop (cdr entries) files)))))))

;; src/std/struct/queue.md is :std/struct/queue
(def (page-module file)
  (let* ((rel (path-strip-extension file))
         (start (string-index-of rel "src/std/")))
    (and start
         (string->symbol (string-append ":" (substring rel (+ start 4) (string-length rel)))))))

;; :std/struct/queue is src/std/struct/queue.ss, built as std/struct/queue.ssi
(def (module-path mod)
  (substring (symbol->string mod) 1 (string-length (symbol->string mod))))

(def (module-built? mod)
  (let (ssi (string-append (module-path mod) ".ssi"))
    (ormap (lambda (dir) (file-exists? (path-expand ssi dir))) (load-path))))

(def (string-index-of str sub (start 0))
  (let ((n (string-length str)) (m (string-length sub)))
    (let loop ((i start))
      (cond ((> (+ i m) n) #f)
            ((string=? (substring str i (+ i m)) sub) i)
            (else (loop (1+ i)))))))

(def (string-trim-right str)
  (let loop ((end (string-length str)))
    (if (and (> end 0) (char-whitespace? (string-ref str (1- end))))
      (loop (1- end))
      (substring str 0 end))))

(def (indentation line)
  (let loop ((i 0))
    (if (and (< i (string-length line)) (char=? (string-ref line i) #\space)) (loop (1+ i)) i)))

;; the ```scheme blocks of a page, as (line . lines): the line after the fence and the
;; lines, less the fence's indentation
(def (scheme-blocks file)
  (let loop ((lines (read-file-lines file)) (n 1) (block #f) (indent 0) (start 0) (blocks []))
    (if (null? lines)
      (reverse blocks)
      (let* ((line (car lines))
             (text (string-trim-right line))
             (fence (substring text (min (indentation text) (string-length text))
                               (string-length text))))
        (cond
         ((and (not block) (string=? fence "```scheme"))
          (loop (cdr lines) (1+ n) [] (indentation text) (1+ n) blocks))
         ((and block (string-prefix? "```" fence))
          (loop (cdr lines) (1+ n) #f 0 0 (cons (cons start (reverse block)) blocks)))
         (block
          (let (line (if (>= (indentation line) indent) (substring line indent (string-length line)) line))
            (loop (cdr lines) (1+ n) (cons line block) indent start blocks)))
         (else (loop (cdr lines) (1+ n) #f 0 start blocks)))))))

(def (prompt? line) (string-prefix? "> " line))

;; whether the text reads as complete data: it doesn't end inside a datum. Other errors are
;; the input's own, as #. that an example allows with the readtable of the REPL.
(def (complete? text)
  (with-catch (lambda (e) (not (eof-in-datum? e)))
              (lambda () (call-with-input-string text (cut read-all <> read)) #t)))

(def (eof-in-datum? e)
  (and (datum-parsing-exception? e)
       (eq? (datum-parsing-exception-kind e) 'incomplete-form-eof-reached)))

;; the code and examples of a block, in order: (example line input expected), and
;; (setup line code) for code that isn't an example, before the first one or after a blank
;; line that ends an example's output
(def (block-items start lines)
  (let loop ((lines lines) (n start) (code []) (code-line start) (result []))
    (cond
     ((null? lines) (reverse (setup-item code-line code result)))
     ((prompt? (car lines))
      (let (result (setup-item code-line code result))
        (let input ((text (substring (car lines) 2 (string-length (car lines))))
                    (rest (cdr lines)) (m (1+ n)))
          (if (and (not (complete? text)) (pair? rest) (not (prompt? (car rest))))
            (input (string-append text "\n" (car rest)) (cdr rest) (1+ m))
            (let output ((rest rest) (m m) (out []))
              (if (or (null? rest) (prompt? (car rest)) (blank? (car rest)))
                (loop rest m [] m (cons ['example n text (reverse out)] result))
                (output (cdr rest) (1+ m) (cons (car rest) out))))))))
     (else
      (loop (cdr lines) (1+ n) (cons (car lines) code) (if (null? code) n code-line) result)))))

(def (blank? line) (string=? (string-trim-right line) ""))

;; the code as a setup item, unless it has no data, as a comment or blank lines
(def (setup-item line code result)
  (let (text (string-join (reverse code) "\n"))
    (if (null? (with-catch (lambda (e) [#f])
                           (lambda () (call-with-input-string text (cut read-all <> read)))))
      result
      (cons ['setup line text] result))))

;;; Running an example, in the page's gxi

;; the continuation of the input that runs now
(def return-to #f)

;; the values of the datum, as a list. As at the REPL, a continuation that an earlier input
;; captured returns to the input that resumes it, and not to the examples after its own.
(def (eval-values datum)
  (call/cc
    (lambda (k)
      (set! return-to k)
      ;; return-to is read after eval, when it may be a later input's
      (let (vs (call-with-values (lambda () (eval datum)) list))
        (return-to vs)))))

;; where the reports go, and where the examples print: the page's output and REPL port, as
;; pp and time print at the REPL. It holds what was printed since it was last read.
(def console (current-output-port))
(def page-port (open-output-string))

;; the REPL's input port, whose readtable an example can change, as the REPL reads with it
(def page-input (open-input-string ""))

;; with the readtables of the console, as the REPL's ports: it writes shared structure
(input-port-readtable-set! page-input (input-port-readtable (repl-input-port)))
(output-port-readtable-set! page-port (output-port-readtable (repl-output-port)))

;; each block is a session of its own, as in the manual: one that changes how the REPL
;; reads or writes changes it for the rest of the block
(def page-readtables
  [(input-port-readtable page-input) (output-port-readtable page-port)])

(def (reset-readtables!)
  (input-port-readtable-set! page-input (car page-readtables))
  (output-port-readtable-set! page-port (cadr page-readtables)))

;; what the input prints, in the ways the page can show it, the REPL's first; then whether
;; it raised, and whether it didn't read
(def (run-input text)
  (let ((raised #f) (unread #f) (segments []))
    ;; what was displayed since the last value, and the value as written, if any
    (def (printed! v)
      (set! segments (cons (cons (get-output-string page-port) v) segments)))
    (get-output-string page-port)
    (with-catch
     (lambda (e)
       (set! raised #t)
       (when (datum-parsing-exception? e) (set! unread #t))
       (display-exception e page-port))
     (lambda ()
       (let (port (open-input-string text))
         (input-port-readtable-set! port (input-port-readtable page-input))
         (let loop ()
           (let (datum (read port))
             (unless (eof-object? datum)
               (for-each (lambda (v) (unless (void? v) (printed! [(written v #t) (written v #f)])))
                         (eval-values datum))
               (loop)))))))
    (printed! #f)
    (values (printed-ways (reverse segments)) raised unread)))

;; The ways: each value written with labels for shared structure, as the REPL does, or only
;; for cycles, as pages often show it; and on a line of its own, or, as the REPL prints it,
;; right after what the input displayed.
(def (printed-ways segments)
  (map (lambda (way)
         (let ((shared? (car way)) (own-line? (cdr way)))
           (apply string-append
                  (map (match <>
                         ([out . #f] out)
                         ([out . values]
                          (string-append out (if own-line? "\n" "")
                                         (if shared? (car values) (cadr values)) "\n")))
                       segments))))
       '((#t . #t) (#t . #f) (#f . #t) (#f . #f))))

;; the value as the REPL writes it, with the readtable of its output port, or with labels
;; only for cycles
(def (written v shared?)
  (call-with-output-string
   (lambda (port)
     (let (rt (output-port-readtable page-port))
       (output-port-readtable-set!
        port (if shared? rt (readtable-sharing-allowed?-set rt 'default)))
       (write v port)))))

;; run the page in a thread that has the page port for its output and its REPL. A
;; deadlock is raised in this thread, which waits for it: it goes to the page's, as at the
;; REPL, where the example that blocks has it.
(def (call-with-page-port thunk)
  (##thread-make-repl-channel-set!
   (lambda (thread) (##make-repl-channel-ports page-input page-port page-port)))
  (let (page (spawn (lambda () (parameterize ((current-output-port page-port)) (thunk)))))
    (let loop ()
      (when (with-catch
             (lambda (e)
               (unless (deadlock-exception? e) (raise e))
               ;; thread-interrupt! waits for the action's result, which a raise
               ;; never gives, until the page ends and abandons it
               (spawn (lambda ()
                        (with-catch void (cut thread-interrupt! page (lambda () (raise e))))))
               #t)
             (lambda () (thread-join! page) #f))
        (loop)))))

;; the text, with whitespace runs as one space, serials as #N, the counters of
;; uninterned symbols as N, as #:g12 is #:gN, and no backtrace
(def (normalize text)
  (let* ((end (string-index-of text "--- continuation backtrace"))
         (text (if end (substring text 0 end) text))
         (text (collapse-whitespace (normalize-counters (normalize-serials text)))))
    (string-trim-right (if (string-prefix? " " text) (substring text 1 (string-length text)) text))))

;; #<procedure #6 car> as #<procedure #N car>: the serial after the type of an object
(def (normalize-serials text)
  (let (n (string-length text))
    (call-with-output-string
     (lambda (out)
       (let loop ((i 0))
         (when (< i n)
           (let (digits (serial-start text i))
             (if digits
               (let skip ((k digits))
                 (if (and (< k n) (char-numeric? (string-ref text k)))
                   (skip (1+ k))
                   (begin (write-string (substring text i digits) out)
                          (write-char #\N out)
                          (loop k))))
               (begin (write-char (string-ref text i) out) (loop (1+ i)))))))))))

;; where the digits of a serial start, when an object's #<type #6 starts at i
(def (serial-start text i)
  (let (n (string-length text))
    (and (< (1+ i) n) (char=? (string-ref text i) #\#) (char=? (string-ref text (1+ i)) #\<)
         (let loop ((k (+ i 2)))
           (cond
            ((and (< k n) (not (char-whitespace? (string-ref text k))) (not (char=? (string-ref text k) #\>)))
             (loop (1+ k)))
            ((and (> k (+ i 2)) (< (+ k 2) n)
                  (char=? (string-ref text k) #\space) (char=? (string-ref text (1+ k)) #\#)
                  (char-numeric? (string-ref text (+ k 2))))
             (+ k 2))
            (else #f))))))

(def (collapse-whitespace text)
  (call-with-output-string
   (lambda (out)
     (let loop ((chars (string->list text)) (space? #f))
       (match chars
         ([c . rest]
          (if (char-whitespace? c)
            (loop rest #t)
            (begin (when space? (write-char #\space out)) (write-char c out) (loop rest #f))))
         (else (when space? (write-char #\space out))))))))

;; #:g12 as #:gN: the counter at the end of an uninterned symbol
(def (normalize-counters text)
  (let (n (string-length text))
    (call-with-output-string
     (lambda (out)
       (let loop ((i 0))
         (cond
          ((>= i n))
          ((and (< (1+ i) n) (char=? (string-ref text i) #\#) (char=? (string-ref text (1+ i)) #\:))
           (let name ((k (+ i 2)))
             (if (and (< k n) (not (counter-end? (string-ref text k))))
               (name (1+ k))
               (let digits ((d k))
                 (if (and (< d n) (char-numeric? (string-ref text d)))
                   (digits (1+ d))
                   (begin (write-string (substring text i k) out)
                          (when (> d k) (write-char #\N out))
                          (loop d)))))))
          (else (write-char (string-ref text i) out) (loop (1+ i)))))))))

(def (counter-end? c)
  (or (char-whitespace? c) (char-numeric? c) (memv c '(#\( #\) #\#))))

;; whether the printed text matches the page's, where ... matches any text, or the page's
;; less the prompt of the REPL after it, when the output doesn't end a line, as in =>
(def (matches? shown printed)
  (let ((shown (normalize shown)) (text (normalize printed)))
    (or (wildcard-match? (split-dots shown) text)
        (and (string-suffix? ">" shown)
             (wildcard-match? (split-dots (substring shown 0 (1- (string-length shown)))) text)))))

(def (wildcard-match? parts text)
  (if (null? (cdr parts))
    (string=? (car parts) text)
    (and (string-prefix? (car parts) text)
         (let loop ((parts (cdr parts)) (pos (string-length (car parts))))
           (if (null? (cdr parts))
             (and (<= (+ pos (string-length (car parts))) (string-length text))
                  (string-suffix? (car parts) text))
             (alet (at (string-index-of text (car parts) pos))
               (loop (cdr parts) (+ at (string-length (car parts))))))))))

(def (split-dots str)
  (let (i (string-index-of str "..."))
    (if i
      (cons (substring str 0 i) (split-dots (substring str (+ i 3) (string-length str))))
      [str])))

;; run a block without examples, for its definitions; it may be a sketch that doesn't run
(def (run-quietly code)
  (with-catch void (lambda () (run-input code))))

;; a line of output less a comment after it: #f ; why
(def (strip-comment line)
  (cond
   ((string-prefix? ";" line) "")
   ((comment-start line) => (cut substring line 0 <>))
   (else line)))

;; where a comment after the text of a line starts: a space, then ;
(def (comment-start line)
  (let loop ((i 1))
    (cond
     ((>= i (string-length line)) #f)
     ((and (char=? (string-ref line i) #\;) (char-whitespace? (string-ref line (1- i)))) (1- i))
     (else (loop (1+ i))))))



;; an error, as the REPL shows it, or as older pages do: error ; why; it can follow what
;; the input printed before it raised
(def (error-text? lines)
  (ormap (lambda (line)
           (or (string-prefix? "*** ERROR" line)
               (and (string-prefix? "error" line)
                    ;; error ; why
                    (let (rest (collapse-whitespace (substring line 5 (string-length line))))
                      (or (string-prefix? ";" rest) (string-prefix? " ;" rest))))))
         lines))

(def counts (make-hash-table-eq))
(def (count! what) (hash-update! counts what 1+ 0))
(def verbose? #f)

(def (report file line what input . details)
  (count! what)
  ;; on a line of its own, after what an example wrote to the real output, if anything
  (fprintf console "\n%a:%a: %a %a\n" file line what (normalize input))
  (when verbose?
    (for-each (lambda (d) (fprintf console "    %a\n" d)) details)))

(def (check-example file item)
  (match item
    (['setup line code]
     (if (not (complete? code))
       (report file line 'UNREAD code)
       (let (((values outs raised unread) (run-input code)))
         (cond
          (unread (report file line 'UNREAD code))
          (raised
           (report file line 'RAISES code (string-append "printed: " (normalize (car outs)))))))))
    (['example line input expected]
     (if (not (complete? input))
       (report file line 'UNREAD input)
       (let* (((values outs raised unread) (run-input input))
              (shown (string-join (map strip-comment expected) "\n"))
              (out (normalize (car outs))))
         (def (stale!)
           (report file line 'STALE input
                   (string-append "page:    " (normalize shown))
                   (string-append "printed: " out)))
         (cond
          ((error-text? expected)
           (if raised (count! 'OK) (stale!)))
          (unread (report file line 'UNREAD input (string-append "printed: " out)))
          (raised
           (report file line 'RAISES input (string-append "printed: " out)))
          ((ormap (cut matches? shown <>) outs)
           (count! 'OK))
          (else (stale!))))))))

;; run the examples of one page, in this process
;; the checkout, where the page's gxi finds pages and module sources
(def root (current-directory))

(def (page-source file mod)
  (path-expand (string-append "src/" (module-path mod) ".ss") root))

(def (check-page file)
  (let (mod (page-module file))
    (cond
     ((not (file-exists? (path-expand file root))) (report file 0 'ERROR "no such page"))
     ((and mod (file-exists? (page-source file mod))
           (not (module-built? mod)))
      (count! 'SKIPPED))
     (else
      (let (imported
            (or (not mod)
                (not (file-exists? (page-source file mod)))
                (with-catch
                 (lambda (e)
                   (report file 0 'ERROR (symbol->string mod)
                           (call-with-output-string (cut display-exception e <>)))
                   #f)
                 (lambda () (eval ['import mod]) #t))))
        (when imported
          (for-each
            (lambda (block)
              (reset-readtables!)
              (if (ormap prompt? (cdr block))
                (for-each (cut check-example file <>) (block-items (car block) (cdr block)))
                (run-quietly (string-join (cdr block) "\n"))))
            (scheme-blocks (path-expand file root)))))))))

;;; The pages, each in its own gxi

;; how a page's gxi ended: (output status timed-out?)
;; in build/doc-examples, so that the files an example writes stay out of the checkout. It
;; reads the output in a thread of its own, and kills the gxi when its time is up, without
;; the timeout command, which isn't on every system.
(def (run-page file)
  (let ((status #f) (timed-out? #f))
    (def (read-page p)
      ;; stdin at its end, for an example that reads the console
      (close-output-port p)
      (let (reader (spawn (lambda () (read-all-as-string p))))
        (or (thread-join! reader page-timeout #f)
            (begin
              (set! timed-out? #t)
              (kill (process-pid p) SIGKILL)
              ;; a process that the example started can keep the output open
              (thread-join! reader 5 "")))))
    (let (output (run-process ["gxi" "-e" (page-command (if verbose? "-v" "-q") file)]
                              directory: (examples-directory)
                              stderr-redirection: #t
                              coprocess: read-page
                              check-status: (lambda (s settings) (set! status s))))
      [output status timed-out?])))

;; The page's gxi imports this file as a module, so that the examples, which run at the
;; top level, can define names such as count! and main without changing the checker's.
(def (page-command flag file)
  (format "(import %s) (main \"--page\" %s %s %s)"
          (path-strip-extension (path-expand "doc/check-examples.ss" root)) flag root file))

(def (show-page file result)
  (match result
    ([output status timed-out?]
     (let (lines (string-split output #\newline))
       (for-each
         (lambda (line)
           (if (string-prefix? "COUNTS " line)
             (for-each (lambda (p) (hash-update! counts (car p) (cut + <> (cdr p)) 0))
                       (call-with-input-string (substring line 7 (string-length line)) read))
             (when (report-line? line) (displayln line))))
         lines)
       (cond
        (timed-out?
         (report file 0 'TIMEOUT (format "its gxi was killed after %a seconds" page-timeout)))
        ;; a gxi that exits or crashes before the end of the page prints no counts
        ((not (ormap (cut string-prefix? "COUNTS " <>) lines))
         (apply report file 0 'ERROR (string-append (status-text status) " before its last example")
                (last-lines lines 5))))))))

;; how the page's gxi ended, from its status as waitpid gives it
(def (status-text status)
  (cond
   ((not status) "its gxi ended")
   ((zero? (bitwise-and status 127)) (format "its gxi exited with status %a" (arithmetic-shift status -8)))
   (else (format "its gxi was killed by signal %a" (bitwise-and status 127)))))

(def (last-lines lines n)
  (let (lines (filter (lambda (l) (not (string=? (string-trim-right l) ""))) lines))
    (if (> (length lines) n) (list-tail lines (- (length lines) n)) lines)))

(def (examples-directory)
  (let (dir (path-expand "build/doc-examples"))
    (create-directory* dir)
    dir))

;; a report or its detail; other output, as a thread's that an example started, is dropped
(def (report-line? line)
  (or (report-start? line)
      (and verbose? (string-prefix? "    " line))))

;; whether the line starts as a report: page:line: and a space
(def (report-start? line)
  (let* ((end (or (string-index-of line " ") (string-length line)))
         (head (substring line 0 end)))
    (and (< end (string-length line))
         (string-suffix? ":" head)
         (let* ((head (substring head 0 (1- (string-length head))))
                (colon (string-last-index-of head ":")))
           (and colon (> colon 0) (< (1+ colon) (string-length head))
                (andmap char-numeric? (string->list (substring head (1+ colon) (string-length head)))))))))

(def (string-last-index-of str sub)
  (let loop ((i (- (string-length str) (string-length sub))) )
    (cond ((< i 0) #f)
          ((string=? (substring str i (+ i (string-length sub))) sub) i)
          (else (loop (1- i))))))

;; run the pages, jobs at a time, and show them in order
(def (run-pages files jobs)
  (let* ((files (list->vector files))
         (outputs (make-vector (vector-length files) #f))
         (next 0)
         (mx (make-mutex)))
    (def (take!)
      (mutex-lock! mx)
      (let (i next)
        (set! next (1+ next))
        (mutex-unlock! mx)
        (and (< i (vector-length files)) i)))
    (def (work)
      (let loop ()
        (alet (i (take!))
          (vector-set! outputs i (run-page (vector-ref files i)))
          (loop))))
    (for-each thread-join! (for/collect (_ (in-range jobs)) (spawn work)))
    (for ((file files) (output outputs))
      (show-page file output))))

(def kinds '(OK STALE RAISES UNREAD TIMEOUT ERROR SKIPPED))

(def (summary)
  (string-join (map (lambda (k) (format "%a %a" k (hash-ref counts k 0))) kinds) ", "))

(def (main . args)
  (match args
    (["--page" flag dir file]
     (set! verbose? (equal? flag "-v"))
     (set! root dir)
     (call-with-page-port (cut check-page file))
     (printf "COUNTS %s\n" (hash->list counts)))
    (else
     (let* ((verbose (member "-v" args))
            (files (filter (lambda (a) (not (equal? a "-v"))) args))
            (files (if (null? files) (list-sort string<? (apply append (map markdown-files page-directories))) files)))
       (set! verbose? (and verbose #t))
       (run-pages files (or (alet (j (getenv "DOC_EXAMPLES_JOBS" #f)) (string->number j)) 8))
       (displayln (summary))
       ;; a page that the checker couldn't run fails it; the examples are advisory
       (exit (if (zero? (+ (hash-ref counts 'ERROR 0) (hash-ref counts 'TIMEOUT 0))) 0 1))))))
