;;; © Gerbil contributors
;;; The index of the documentation of each binding, for @doc of :std/interactive:
;;;   ./run.sh gxi doc/doc-index.ss <output file>
;;; It writes (sections (name (module index rank) ...) ...): sections is a vector of the
;;; (file line text) at each index, and text is the markdown of the section
;;; that documents name, from its heading to the next heading of the same level or higher.
;;; The module of a page is its path (src/std/format.md is std/format). The rank says how the
;;; section is about name:
;;;   0  its signature block has it: the block whose fence says def (```scheme def), or text
;;;      in the chapters on the runtime; or the index of the macros of the prelude links to it
;;;   1  the same, but the section only refers to another page
;;;   2  its first scheme block has it, so this can be an example that only uses it
;;;   3  the chapters on the core or the runtime mention it in a line, and there is no other
;;; The names of a block are the heads of its forms.
;;; An output file that ends with .js gets a JavaScript module for the REPL of the site
;;; (src/gerbil/js/library.js) with the same instead.
(import :std/misc/ports
        :std/encoding/json
        :std/list/list
        :std/string/misc
        :std/format)
(export main
        ;; for the source links of make-doc.ss
        classify scheme-info? def-info? heading-topic block-names definers)

;; Reference pages only, and not what doc/nav.ss leaves out of the site.
(def roots '("src/std" "src/gerbil" "src/gambit-doc" "src/tools" "src/lang"))
(def excluded-paths (cdr (assq 'exclude (call-with-input-file "doc/nav.ss" read))))
(def skipped-directories '("node_modules" "gambit" "bootstrap" "testdata"))
(def skipped-files '("AGENTS.md" "CLAUDE.md"))

(def (markdown-files directory)
  (let loop ((entries (directory-files directory)) (files []))
    (if (null? entries)
      files
      (let* ((name (car entries))
             (path (path-expand name directory)))
        (cond
         ((or (member name skipped-directories) (member name skipped-files) (member path excluded-paths))
          (loop (cdr entries) files))
         ((eq? (file-type path) 'directory)
          (loop (cdr entries) (append (markdown-files path) files)))
         ((string-suffix? ".md" name) (loop (cdr entries) (cons path files)))
         (else (loop (cdr entries) files)))))))

;; The fence of a line, as (character count info), or #f.
(def (fence line)
  (let* ((text (string-trim line))
         (n (string-length text)))
    (and (fx>= n 3)
         (let (c (string-ref text 0))
           (and (memv c '(#\` #\~))
                (let loop ((i 0))
                  (if (and (fx< i n) (char=? (string-ref text i) c))
                    (loop (fx+ i 1))
                    (and (fx>= i 3) [c i (string-trim (substring text i n))]))))))))

;; The level and the heading of a line, or #f.
(def (heading line)
  (let ((n (string-length line)))
    (let loop ((i 0))
      (cond
       ((and (fx< i n) (char=? (string-ref line i) #\#)) (loop (fx+ i 1)))
       ((and (fx>= i 1) (fx<= i 6) (fx< i n) (char=? (string-ref line i) #\space)) i)
       (else #f)))))

;; Each line with its kind: (heading . level), (open . info), close, or text.
(def (classify lines)
  (let loop ((lines lines) (open #f) (result []))
    (if (null? lines)
      (reverse result)
      (let* ((line (car lines)) (f (fence line)))
        (cond
         (open
          (if (and f (char=? (car f) (car open)) (fx>= (cadr f) (cadr open)) (string-empty? (caddr f)))
            (loop (cdr lines) #f (cons 'close result))
            (loop (cdr lines) open (cons 'text result))))
         (f (loop (cdr lines) f (cons (cons 'open (caddr f)) result)))
         ((heading line) => (lambda (level) (loop (cdr lines) #f (cons (cons 'heading level) result))))
         (else (loop (cdr lines) #f (cons 'text result))))))))

(def (info-words info) (filter (lambda (w) (not (string-empty? w))) (string-split info #\space)))
(def (scheme-info? info) (let (w (info-words info)) (and (pair? w) (string=? (car w) "scheme"))))
(def (def-info? info) (member "def" (info-words info)))

;; The names that a signature block documents: of each line that starts with a form, its
;; head, or the name that a definition form defines; and lines that are a bare name. A
;; block of examples, whose lines start with >, has none.
(def definers '("def" "def*" "definline" "define" "defclass" "defstruct" "defrule" "defrules" "defsyntax" "defsyntax-case"
                "defmethod" "definterface" "interface" "deftemplate" "definstance" "deftype" "deferror-class"
                "defconst" "defalias" "defsyntax-call" "defparameter" "defvalues"
                "def-C" "def-C-lambda" "def-C-struct" "def-C-union"))

;; The text after the type parameters, such as {K V}, if it starts with them.
(def (skip-parameters text)
  (let (end (and (string-prefix? "{" text) (string-index text #\})))
    (if end
      (string-trim (substring text (fx+ end 1) (string-length text)))
      text)))

(def (token text start)
  (let loop ((i start))
    (if (and (fx< i (string-length text))
             (not (memv (string-ref text i) '(#\space #\tab #\( #\) #\[ #\]))))
      (loop (fx+ i 1))
      (substring text start i))))

(def (heading-topic line level)
  (token line (fx+ level 1)))

(def (line-name line topic)
  (let (n (string-length line))
    (cond
     ((fx= n 0) #f)
     ((char=? (string-ref line 0) #\()
      (let (head (token line 1))
        ;; In a section about the defining macro itself, the next token
        ;; is a pattern variable, not a binding introduced by the library.
        (if (and (member head definers) (not (string=? head topic)))
          (let* ((rest (skip-parameters (string-trim (substring line (fx+ 1 (string-length head)) n))))
                 (rest (if (string-prefix? "(" rest) (substring rest 1 (string-length rest)) rest))
                 (name (token rest 0)))
            (and (not (string-empty? name)) name))
          (and (not (string-empty? head)) (not (member head '("import" "export"))) head))))
     ((and (not (memv (string-ref line 0) '(#\space #\tab #\; #\>)))
           (not (string-index line #\space)))
      line)
     (else #f))))

(def (block-names text topic)
  (let (lines (string-split text #\newline))
    (if (string-prefix? ">" (string-trim text))
      []
      (let loop ((lines lines) (names []))
        (if (null? lines)
          (reverse names)
          (let (line (car lines))
            ;; A declaration can put the procedure head on the line after {T ...}.
            (if (and (string-prefix? "(def" line)
                     (string-suffix? "}" line)
                     (pair? (cdr lines))
                     (or (string-prefix? " " (cadr lines))
                         (string-prefix? "\t" (cadr lines))))
              (loop (cons (string-append line " " (string-trim (cadr lines))) (cddr lines)) names)
              (let (name (line-name line topic))
                (loop (cdr lines)
                      (if (and name (not (member name names))) (cons name names) names))))))))))

;; The lines without the blank ones at their start.
(def (drop-blank lines)
  (if (and (pair? lines) (string-empty? (string-trim (car lines))))
    (drop-blank (cdr lines))
    lines))

(def (page-module file)
  (let (path (substring file 4 (fx- (string-length file) 3)))
    (if (string-suffix? "/README" path) (substring path 0 (fx- (string-length path) 7)) path)))

;; The anchor of a heading: the one that it gives, {#anchor}, or else one from its text.
(def (heading-anchor line)
  (let (start (string-contains line "{#"))
    (if start
      (token (substring line (fx+ start 2) (fx- (string-length line) 1)) 0)
      (list->string
       (filter-map (lambda (c)
                     (cond ((char=? c #\space) #\-)
                           ((or (char-alphabetic? c) (char-numeric? c) (memv c '(#\- #\_))) (char-downcase c))
                           (else #f)))
                   (string->list (string-trim (let loop ((i 0))
                                                (if (char=? (string-ref line i) #\#)
                                                  (loop (fx+ i 1))
                                                  (substring line i (string-length line)))))))))))

;; The names in the inline code of a line: those of calls, such as `(name x)`, before the others.
(def (code-names line)
  (let loop ((spans (string-split line #\`)) (code? #f) (calls []) (names []))
    (if (null? spans)
      (append (reverse calls) (reverse names))
      (let* ((span (car spans)) (rest (cdr spans)) (n (string-length span)))
        (cond
         ;; the last one isn't closed
         ((or (not code?) (null? rest) (fx= n 0)) (loop rest (not code?) calls names))
         ((char=? (string-ref span 0) #\()
          (let (name (token span 1))
            (loop rest #f (if (string-empty? name) calls (cons name calls)) names)))
         ;; not the path of a module, such as `:std/format`
         ((and (string=? (token span 0) span)
               (not (and (string-prefix? ":" span) (string-index span #\/))))
          (loop rest #f calls (cons span names)))
         (else (loop rest #f calls names)))))))

;; The entries of a page. use gets the procedures that find other sections in it.
(def (page-entries file (use #f))
  (let* ((lines (read-file-lines file))
         (module (page-module file))
         (kinds (list->vector (classify lines)))
         (lines (list->vector lines))
         (n (vector-length lines)))
    (def (kind i) (vector-ref kinds i))
    (def (heading-level i) (let (k (kind i)) (and (pair? k) (eq? (car k) 'heading) (cdr k))))
    (def (section-end i level)
      (let loop ((j (fx+ i 1)))
        (cond ((fx>= j n) n)
              ((heading-level j) => (lambda (l) (if (fx<= l level) j (loop (fx+ j 1)))))
              (else (loop (fx+ j 1))))))
    ;; the blocks before the next heading, as (info . text)
    (def (blocks i)
      (let loop ((j (fx+ i 1)) (result []))
        (cond
         ((or (fx>= j n) (heading-level j)) (reverse result))
         ((and (pair? (kind j)) (eq? (car (kind j)) 'open))
          (let body ((k (fx+ j 1)) (text []))
            (if (or (fx>= k n) (eq? (kind k) 'close))
              (loop (fx+ k 1) (cons (cons (cdr (kind j)) (string-join (reverse text) "\n")) result))
              (body (fx+ k 1) (cons (vector-ref lines k) text)))))
         (else (loop (fx+ j 1) result)))))
    (def runtime? (string-prefix? "src/gerbil/runtime/" file))
    ;; the lines of a section, without the blank ones at its end
    (def (section-lines i)
      (let (end (section-end i (heading-level i)))
        (let collect ((j i) (acc []))
          (if (fx>= j end)
            (reverse (drop-blank acc))
            (collect (fx+ j 1) (cons (vector-ref lines j) acc))))))
    ;; the section only has its blocks, and a line that says where the docs are
    (def (refers? i)
      (let (rest (reverse (section-lines i)))
        (and (string-prefix? "See [" (car rest))
             (let (before (drop-blank (cdr rest)))
               (and (pair? before) (fence (car before)) #t)))))
    (def (section-entry i name rank)
      [module (string->symbol name) file (fx+ i 1) (string-join (section-lines i) "\n") rank])
    (def (anchored anchor)
      (let loop ((i 0))
        (cond
         ((fx>= i n) #f)
         ((and (heading-level i) (string=? (heading-anchor (vector-ref lines i)) anchor)) i)
         (else (loop (fx+ i 1))))))
    ;; the names that the lines outside of blocks mention, each with its innermost heading
    (def (mentions)
      (let loop ((i 0) (inside? #f) (section #f) (result []))
        (if (fx>= i n)
          (reverse result)
          (let (k (kind i))
            (cond
             ((heading-level i) (loop (fx+ i 1) #f i result))
             ((and (pair? k) (eq? (car k) 'open)) (loop (fx+ i 1) #t section result))
             ((eq? k 'close) (loop (fx+ i 1) #f section result))
             ((or inside? (not section)) (loop (fx+ i 1) inside? section result))
             (else
              (loop (fx+ i 1) #f section
                    (append (map (cut cons <> section) (code-names (vector-ref lines i))) result))))))))
    (when (procedure? use)
      (use section-entry anchored mentions))
    (let loop ((i 0) (entries []))
      (cond
       ((fx>= i n) (reverse entries))
       ((heading-level i)
        => (lambda (level)
             (let* ((bs (blocks i))
                    (marked (filter (lambda (b)
                                      (or (def-info? (car b))
                                          (and runtime? (equal? (info-words (car b)) '("text")))))
                                    bs))
                    (signature (if (pair? marked)
                                 marked
                                 (let (s (find (lambda (b) (scheme-info? (car b))) bs))
                                   (if s [s] []))))
                    (topic (heading-topic (vector-ref lines i) level))
                    (names (append-map (lambda (b) (block-names (cdr b) topic)) signature))
                    (rank (cond ((null? marked) 2) ((refers? i) 1) (else 0))))
               (loop (fx+ i 1)
                     (append (reverse (map (cut section-entry i <> rank) names))
                             entries)))))
       (else (loop (fx+ i 1) entries))))))

(def macro-index "src/gerbil/core/macros.md")

;; The entries for the macros of the prelude, from the links of their index.
(def (macro-entries)
  (let ((pages (make-hash-table)) (entries []))
    (def (page file)
      (or (hash-get pages file)
          (let (finders #f)
            (page-entries file (lambda (entry anchored mentions) (set! finders (cons entry anchored))))
            (hash-put! pages file finders)
            finders)))
    (for-each
      (lambda (line)
        (when (string-prefix? "| [`" line)
          (let* ((name-end (string-contains line "`](" ))
                 (name (substring line 4 name-end))
                 (link (token line (fx+ name-end 3)))
                 (hash (string-index link #\#))
                 (file (path-expand (substring link 0 hash) "src/gerbil/core"))
                 (finders (page file))
                 (section ((cdr finders) (substring link (fx+ hash 1) (string-length link)))))
            (if section
              (set! entries (cons ((car finders) section name 0) entries))
              (printf "%a: no section %a for %a\n" macro-index link name)))))
      (read-file-lines macro-index))
    (reverse entries)))

;; An entry for each name that only the text of these chapters has.
(def (mention-entries files entries)
  (let ((known (make-hash-table)) (result []))
    (for-each (lambda (entry)
                (when (fx< (last entry) 2) (hash-put! known (cadr entry) #t)))
              entries)
    ;; the sections with the name in their heading go first
    (def (add-mentions! headed?)
      (for-each
        (lambda (file)
          (when (and (or (string-prefix? "src/gerbil/core/" file) (string-prefix? "src/gerbil/runtime/" file))
                     (not (string=? file macro-index)))
            (page-entries file
              (lambda (entry anchored mentions)
                (for-each
                  (lambda (mention)
                    (let* ((symbol (string->symbol (car mention)))
                           (new (and (not (hash-get known symbol))
                                     (entry (cdr mention) (car mention) 3)))
                           (text (and new (list-ref new 4))))
                      (when (and new
                                 (or (not headed?)
                                     (member (car mention)
                                             (string-split (substring text 0 (or (string-index text #\newline)
                                                                                 (string-length text)))
                                                           #\space))))
                        (hash-put! known symbol #t)
                        (set! result (cons new result)))))
                  (mentions))))))
        files))
    (add-mentions! #t)
    (add-mentions! #f)
    (reverse result)))

;; Each section once, as (file line text), and the (module index rank) of each name.
(def (share-sections entries)
  (let ((names (make-hash-table)) (indexes (make-hash-table)) (sections []) (count 0))
    (for-each
      (lambda (entry)
        (with ([module name file line text rank] entry)
          (let* ((key (cons file line))
                 (index (or (hash-get indexes key)
                            (let (index count)
                              (hash-put! indexes key index)
                              (set! sections (cons [file line text] sections))
                              (set! count (fx+ count 1))
                              index)))
                 (name (symbol->string name)))
            (hash-put! names name (cons [module index rank] (hash-ref names name []))))))
      entries)
    (values (reverse sections)
            (map (lambda (name) (cons name (reverse (hash-ref names name))))
                 (list-sort string<? (hash-keys names))))))

(def (write-javascript sections names port)
  (display "export const sections = " port)
  (display (json->string sections) port)
  (display ";\nexport const names = {" port)
  (for-each
    (lambda (entry)
      (display (json->string (car entry)) port)
      (display ":" port)
      (display (json->string (cdr entry)) port)
      (display ",\n" port))
    names)
  (display "};\n" port))

(def (write-scheme sections names port)
  (write (cons (list->vector sections)
               (map (lambda (entry) (cons (string->symbol (car entry)) (cdr entry))) names))
         port))

(def (main output)
  (let* ((files (append-map markdown-files roots))
         (entries (append (macro-entries) (append-map page-entries files)))
         (entries (append entries (mention-entries files entries))))
    (let-values (((sections names) (share-sections entries)))
      (call-with-output-file output
        (cut (if (string-suffix? ".js" output) write-javascript write-scheme) sections names <>)))
    (printf "%a entries from %a pages in %a\n" (length entries) (length files) output)))
