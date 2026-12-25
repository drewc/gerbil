;;; -*- Gerbil -*-
;;; © Gerbil contributors
;;; The documentation of the primitives of Gambit that Gerbil exports, from the manual of
;;; Gambit:
;;;   ./run.sh gxi doc/gambit-doc.ss
;;; It reads src/gambit/doc/gambit.txi, and writes the pages below as Markdown into
;;; src/gambit-doc. The primitive pages take definitions of names that
;;; src/gerbil/core/runtime.ss exports from the host, and leaves out those that Gerbil has
;;; its own version of. The host chapters include Gambit forms as well.
;;; The manual doesn't describe all of them. The text for the others is in src/gerbil/runtime/gambit, in a
;;; file with the name of the page. The part from the manual goes where that file has
;;; the line <!-- manual -->.
;;; Where the manual isn't true of Gerbil, src/gerbil/runtime/gambit/corrections.ss has what to change in it.
;;; Don't edit the pages: edit these files, and run it again. Run it too when src/gambit
;;; moves.
(import :std/text/markup/txi
        :std/text/markup/base/text
        :std/misc/ports
        :std/format
        :std/list/list
        :std/string/misc)
(export main)

(def manual "src/gambit/doc/gambit.txi")
(def runtime "src/gerbil/core/runtime.ss")
(def output "src/gambit-doc")
(def additions "src/gerbil/runtime/gambit")

;; (file title introduction part ...). A part is the id of a section, which is taken whole,
;; or (id heading prefix ...): the definitions in that section whose first name starts with
;; one of the prefixes, below that heading.
(def pages
  '(("numbers.md" "Numbers" "Numeric procedures, for all numbers and for fixnums and flonums alone, and random numbers."
     "extensions-to-numeric-procedures"
     "ieee-floating-point-arithmetic"
     "integer-square-root-and-nth-root"
     "bitwise-operations-on-exact-integers"
     "fixnum-specific-operations"
     "flonum-specific-operations"
     "pseudo-random-numbers"
     "division")
    ("characters-and-strings.md" "Characters and Strings" "Characters and strings, beyond what standard Scheme has."
     "extensions-to-character-procedures"
     "extensions-to-string-procedures"
     ("miscellaneous-extensions" "Parts of strings" "string-set" "string-swap" "string-prefix" "string-suffix"
      "string-contains" "string-concatenate" "string-shrink" "substring"))
    ("character-sets.md" "Character Sets" "Sets of characters, as in SRFI 14.")
    ("pairs-and-lists.md" "Pairs and Lists" "Pairs and lists, from standard Scheme and SRFI 1. The procedures that Gerbil adds are in [Lists](../gerbil/runtime/lists.md), and more are in [`:std/list`](../std/list.md).")
    ("vectors.md" "Vectors" "Vectors of any objects, and homogeneous vectors, which have numbers of one type."
     ("miscellaneous-extensions" "Vectors of objects" "vector" "subvector")
     "homogeneous-numeric-vectors")
    ("objects.md" "Objects, Procedures and Control" "Equality, booleans, symbols, keywords and boxes; procedures, promises, evaluation, continuations and parameters."
     ("miscellaneous-extensions" "Boxes" "box")
     ("miscellaneous-extensions" "Keywords and symbols" "keyword" "gensym" "string->uninterned")
     ("miscellaneous-extensions" "Evaluation" "identity" "void" "eval" "compilation-target")
     ("miscellaneous-extensions" "Continuations" "continuation" "display-continuation")
     ("extensions-to-standard-procedures" "" "call-with-current-continuation")
     "dynamic-environment")
    ("tables.md" "Tables, Hashing and Wills" "Hash tables of the host, hash functions, and references that the garbage collector may clear. The hash tables of Gerbil are in [Hash Tables](../gerbil/runtime/hash-tables.md)."
     "hashing-and-weak-references")
    ("threads.md" "Threads, Mutexes and Condition Variables" "The threads of the host. The procedures that Gerbil adds are in [Thread Primitives](../gerbil/runtime/thread-primitives.md)."
     "threads")
    ("exceptions.md" "Exceptions of the Host" "Raising and handling exceptions, and the exceptions that the primitives raise. Those of Gerbil are in [Exception Objects](../gerbil/runtime/exception-objects.md)."
     "exceptions")
    ("host-environment.md" "The Host Environment" "Files and directories, processes, time, users, and hosts and services on the network."
     "host-environment")
    ("ports.md" "Ports" "Input and output with ports: of objects, characters and bytes; files, processes, sockets, strings and vectors."
     "io-and-ports")
    ("readtables.md" "Readtables" "What the reader and the printer take for the syntax of objects."
     "readtables")
    ("debugging.md" "Debugging and Compiling" "Tracing, printing, the REPL, and the compiler of the host."
     "procedures-related-to-debugging"
     "procedures-specific-to-compiler"
     ("legacy-modules" "Loading" "load")
     "installing-modules")))

(def host-chapters
  '(("c-interface.md" "The C Interface"
     "Gerbil’s C backend uses Gambit’s foreign types and calling conventions. For Gerbil bindings, start with [Calling C from Gerbil](../guide/ffi.md) and the [std/ffi reference](../std/ffi.md). The forms and build commands in this chapter use Gambit syntax."
     "c-interface")
    ("runtime-options.md" "Gambit Runtime Options"
     "These options configure the Gambit runtime in a native executable. They are processed before the program sees its arguments."
     "runtime-options")
    ("syntax.md" "Gambit Reader Syntax"
     "These examples use Gambit's reader. Gerbil selects a readtable with its prelude. See [Readtables](readtables.md) for the controls."
     "boolean-syntax" "character-syntax" "string-syntax" "symbol-syntax" "keyword-syntax"
     "box-syntax" "number-syntax" "homogeneous-vector-syntax" "special--syntax"
     "multiline-comment-syntax" "scheme-infix-syntax-extension")
    ("loading.md" "Gambit Scripts and Primitive Modules"
     "These are the conventions of Gambit's interpreter and compiler. For Gerbil programs, see [Modules](../guide/module-system.md) and the [Tools Reference](../tools/README.md)."
     "scheme-scripts" "demand-module-and-supply-module-forms")))

(def undocumented-page "undocumented.md")

;; The names that the runtime of Gerbil exports from the host.
(def (host-names)
  (let (names (make-hash-table-eq))
    (def (visit form host?)
      (match form
        (['module name . body]
         (for-each (cut visit <> (memq name '(R5RSRuntime R7RSRuntime GambitRuntime))) body))
        (['extern . items]
         (when host?
           (for-each (lambda (item) (when (symbol? item) (hash-put! names item #t))) items)))
        (else (void))))
    (call-with-input-file runtime
      (lambda (port)
        (let loop ()
          (let (form (read port))
            (unless (eof-object? form)
              (visit form #f)
              (loop))))))
    names))

;;; The document.

(def (node-id node)
  (let (attribute (find (lambda (a) (string=? (markup-attribute-name a) "id"))
                        (append (markup-node-attributes node) (markup-node-auto-attributes node))))
    (and attribute (markup-attribute-value attribute))))

(def (find-section node id)
  (cond
   ((and (txi-section? node) (equal? (node-id node) id)) node)
   ((markup-container? node) (ormap (cut find-section <> id) (markup-container-children node)))
   (else #f)))

(def (section-level section)
  (markup-heading-level (car (markup-container-children section))))

;; The id that a heading has on GitHub, and in our pages.
(def (heading-anchor text)
  (list->string
   (filter-map (lambda (c)
                 (cond ((char=? c #\space) #\-)
                       ((or (char-alphabetic? c) (char-numeric? c) (memv c '(#\- #\_))) (char-downcase c))
                       (else #f)))
               (string->list text))))

;;; What to take. A piece is (heading level text id) or (nodes node ...) or
;;; (definition level lines body).

(def (wanted-lines block names)
  (let (lines (txi-definition-block-lines block))
    (if names
      (filter (lambda (line) (hash-get names (string->symbol (txi-definition-line-name line)))) lines)
      lines)))

(def (section-pieces section names level)
  (let* ((children (markup-container-children section))
         (heading (car children))
         (had-definitions? #f))
    (let loop ((rest (cdr children)) (pieces []))
      (match rest
        ([node . rest]
         (cond
          ((txi-definition-block? node)
           (set! had-definitions? #t)
           (let (lines (wanted-lines node names))
             (loop rest
                   (if (null? lines)
                     pieces
                     (cons ['definition (1+ level) lines (txi-definition-block-body node)] pieces)))))
          ((txi-section? node)
           (loop rest (append (reverse (section-pieces node names (1+ level))) pieces)))
          (else (loop rest (cons ['nodes node] pieces)))))
        (else
         (let (pieces (reverse pieces))
           ;; a section whose definitions are all left out has nothing to say
           (if (and had-definitions? (not (find (lambda (p) (eq? (car p) 'definition)) pieces)))
             []
             (cons ['heading level (inline-string-content (markup-container-children heading))
                             (node-id section)]
                   pieces))))))))

(def (selected-pieces section names heading prefixes)
  (let (definitions
         (filter-map
          (lambda (node)
            (and (txi-definition-block? node)
                 (pair? (txi-definition-block-body node))
                 (let (lines (wanted-lines node names))
                   (and (pair? lines)
                        (ormap (cut string-prefix? <> (txi-definition-line-name (car lines))) prefixes)
                        ['definition 3 lines (txi-definition-block-body node)]))))
          (markup-container-children section)))
    (if (string-empty? heading) definitions (cons ['heading 2 heading #f] definitions))))

(def (page-pieces document names parts)
  (append-map
   (lambda (part)
     (def (section id) (or (find-section document id) (error "The manual has no section" id)))
     (match part
       ((? string?) (section-pieces (section part) names 2))
       ([id heading . prefixes] (selected-pieces (section id) names heading prefixes))))
   parts))

;;; Markdown.

;; Where the references go: from the id of a section to (file . anchor).
(def targets (make-hash-table-string))
(def current-file (make-parameter #f))

(def (escape text)
  (let (n (string-length text))
    (def (word? i)
      (and (fx<= 0 i) (fx< i n)
           (let (c (string-ref text i)) (or (char-alphabetic? c) (char-numeric? c)))))
    (call-with-output-string
     (lambda (port)
       (let loop ((i 0))
         (when (fx< i n)
           (let (c (string-ref text i))
             (when (or (memv c '(#\\ #\` #\* #\[ #\] #\<))
                       (and (char=? c #\_) (not (and (word? (fx- i 1)) (word? (fx+ i 1))))))
               (write-char #\\ port))
             (write-char c port)
             (loop (fx+ i 1)))))))))

;; A line that would start a list or a heading.
(def (escape-line line)
  (if (or (string-prefix? "#" line) (string-prefix? "- " line) (string-prefix? "+ " line)
          (pregexp-match-number line))
    (string-append "\\" line)
    line))

(def (pregexp-match-number line)
  (let loop ((i 0))
    (and (fx< i (string-length line))
         (let (c (string-ref line i))
           (cond ((char-numeric? c) (loop (fx+ i 1)))
                 (else (and (fx> i 0) (char=? c #\.))))))))

(def (code text)
  (let* ((longest (let loop ((chars (string->list text)) (n 0) (longest 0))
                    (match chars
                      ([#\` . rest] (loop rest (fx+ n 1) (fxmax longest (fx+ n 1))))
                      ([_ . rest] (loop rest 0 longest))
                      (else longest))))
         (ticks (make-string (fx+ longest 1) #\`))
         (space (if (fx> longest 0) " " "")))
    (string-append ticks space text space ticks)))

(def (inlines nodes) (apply string-append (map inline nodes)))

(def (inline node)
  (cond
   ((txi-text? node) (escape (markup-textual-text node)))
   ((txi-verbatim? node) (code (markup-textual-text node)))
   ((txi-inline-math? node) (escape (markup-textual-text node)))
   ((txi-emph? node) (string-append "*" (inlines (markup-container-children node)) "*"))
   ((txi-strong? node) (string-append "**" (inlines (markup-container-children node)) "**"))
   ((txi-soft-break? node) "\n")
   ((txi-hard-break? node) "  \n")
   ((txi-nonbreaking-space? node) " ")
   ((txi-link? node) (link node))
   ((txi-span? node) (inlines (markup-container-children node)))
   (else (error "No Markdown for" node))))

(def (link node)
  (let ((text (inlines (markup-container-children node)))
        (destination (markup-link-destination node)))
    (cond
     ((not (string-prefix? "#" destination)) (format "[%a](%a)" text destination))
     ((hash-get targets (substring destination 1 (string-length destination)))
      => (match <>
           ([file . anchor]
            (format "[%a](%a#%a)" text (if (equal? file (current-file)) "" file) anchor))))
     (else text))))

(def (indent text prefix)
  (string-join (map (lambda (line) (if (string-empty? line) line (string-append prefix line)))
                    (string-split text #\newline))
               "\n"))

(def (blocks nodes) (string-join (map block nodes) "\n\n"))

(def (block node)
  (cond
   ((txi-paragraph? node)
    (string-join (map escape-line (string-split (inlines (markup-container-children node)) #\newline)) "\n"))
   ((txi-code-block? node) (code-block (markup-textual-text node)))
   ((txi-bullet-list? node) (list-items node (lambda (i) "- ")))
   ((txi-ordered-list? node) (list-items node (lambda (i) (format "%a. " (+ i (markup-ordered-list-start node))))))
   ((txi-definition-list? node) (definition-list node))
   ((txi-table? node) (table node))
   ((txi-block-quote? node) (indent (blocks (markup-container-children node)) "> "))
   (else (error "No Markdown for" node))))

(def (list-items node marker)
  (string-join
   (map (lambda (item i)
          (item-text (marker i) (blocks (markup-container-children item))))
        (markup-container-children node)
        (iota (length (markup-container-children node))))
   "\n"))

(def (item-text marker text)
  (let (indented (indent text (make-string (string-length marker) #\space)))
    (string-append marker (substring indented (string-length marker) (string-length indented)))))

;; Our Markdown has no definition lists: a list with the terms at the start of the items.
(def (definition-list node)
  (let loop ((rest (markup-container-children node)) (terms []) (items []))
    (def (item text)
      (item-text "- " (string-append (string-join (reverse terms) ", ") text)))
    (match rest
      ([node . rest]
       (if (txi-term? node)
         (loop rest (cons (inlines (markup-container-children node)) terms) items)
         (loop rest []
               (cons (item (string-append ": " (blocks (markup-container-children node)))) items))))
      (else
       (string-join (reverse (if (null? terms) items (cons (item "") items))) "\n")))))

(def (table node)
  (def (cells row)
    (map (lambda (cell) (string-subst (string-subst (inlines (markup-container-children cell)) "|" "\\|") "\n" " "))
         (markup-container-children row)))
  (def (line cells) (string-append "| " (string-join cells " | ") " |"))
  (let* ((rows (map cells (markup-container-children node))) (columns (apply max (map length rows))))
    (string-join (cons* (line (make-list columns " ")) (line (make-list columns "---")) (map line rows)) "\n")))

;; The pages where the manual's examples are sessions of the REPL on a machine: of its
;; files and processes, and of the REPL itself. doc/check-examples.ss doesn't run them.
(def unchecked-pages '("host-environment.md" "debugging.md"))

;; The definitions whose examples use the network, with UDP. A correction marks one block.
(def unchecked-definitions '("udp-read-u8vector" "udp-local-socket-info"))

(def (code-block text)
  (let* ((text (string-trim-eol text))
         (first (if (string-empty? text) #\space (string-ref text 0)))
         (language (cond ((char=? first #\$) "sh")
                         ((not (memv first '(#\> #\( #\; #\#))) "text")
                         ((member (current-file) unchecked-pages) "scheme nocheck")
                         (else "scheme"))))
    (string-append "```" language "\n" text "\n```")))

;; (vector-copy vector [start [end]])
(def (signature line)
  (let ((name (txi-definition-line-name line))
        (arguments (string-subst (string-trim (inline-string-content (txi-definition-line-arguments line))) "…" " ...")))
    (if (string-empty? arguments) (format "(%a)" name) (format "(%a %a)" name arguments))))

(def (signatures lines)
  (string-append "```scheme def\n" (string-join (map signature lines) "\n") "\n```"))

;; The names of a definition, up to three of them.
(def (definition-title lines)
  (let (names (map txi-definition-line-name lines))
    (if (> (length names) 4)
      (string-append (string-join (take names 3) " ") " …")
      (string-join names " "))))

(def (heading level text)
  (string-append (make-string (min level 6) #\#) " " (escape text)))

;; The corrections by name. One is removed when it's used, so main can tell of those that weren't.
(def corrections (make-hash-table-string))

(def (read-corrections!)
  (for-each (match <> ([name . changes] (hash-put! corrections name changes)))
            (call-with-input-file (path-expand "corrections.ss" additions) read)))

(def (occurrences text part)
  (let loop ((start 0) (n 0))
    (let (at (string-contains text part start))
      (if at (loop (+ at (string-length part)) (1+ n)) n))))

(def (correct name text (bare? #f))
  (let (changes (hash-ref corrections name []))
    (hash-remove! corrections name)
    (foldl (lambda (change text)
             (match change
               ((? string? description)
                (unless bare?
                  (error "The manual already describes this definition" name))
                (string-append text "\n\n" description))
               ([old new]
                (unless (= (occurrences text old) 1)
                  (error "A correction has to change one place" name old))
                (string-subst text old new))))
           text changes)))

(def (piece->markdown piece)
  (match piece
    (['heading level text id] (heading level text))
    (['nodes . nodes] (blocks nodes))
    (['definition level lines body]
     (let (text (if (null? body)
                  (signatures lines)
                  (string-append (signatures lines) "\n\n" (blocks body))))
       (string-append (heading level (definition-title lines)) "\n\n"
                      (unchecked (txi-definition-line-name (car lines))
                                 (correct (txi-definition-line-name (car lines)) text (null? body))))))))

(def (unchecked name text)
  (if (member name unchecked-definitions)
    (string-subst text "```scheme\n" "```scheme nocheck\n")
    text))

(def generated
  "<!-- Made by doc/gambit-doc.ss. Don't edit it: edit the text in src/gerbil/runtime/gambit, and run that again. -->")

(def notice #<<EOF_NOTICE
---

This page is made from the manual of [Gambit](https://gambitscheme.org), adapted for Gerbil with additions by the
Gerbil contributors.
Copyright © 1994-2026 Marc Feeley.

Permission is granted to make and distribute verbatim copies of this manual provided the copyright notice and this
permission notice are preserved on all copies.

Permission is granted to copy and distribute modified versions of this manual under the conditions for verbatim
copying, provided that the entire resulting derived work is distributed under the terms of a permission notice
identical to this one.

Permission is granted to copy and distribute translations of this manual into another language, under the above
conditions for modified versions, except that this permission notice may be stated in a translation approved by the
copyright holder.
EOF_NOTICE
)

;; The text of a page: that of the manual, and what the additions file adds to it.
(def (page-text file pieces)
  (let ((manual (map piece->markdown pieces)) (path (path-expand file additions)))
    (if (file-exists? path)
      (let* ((text (string-trim (read-file-string path))) (marker "<!-- manual -->")
             (at (string-contains text marker)))
        (cond
         (at (filter (? (not string-empty?))
                     (append [(string-trim (substring text 0 at))] manual
                             [(string-trim (substring text (+ at (string-length marker)) (string-length text)))])))
         ((null? manual) [text])
         (else (error "No place for the manual in" path))))
      manual)))

;; The names in the signatures that doc/gambit adds to a page.
(def (added-names file)
  (let (path (path-expand file additions))
    (if (file-exists? path)
      (let loop ((lines (read-file-lines path)) (def? #f) (names []))
        (match lines
          ([line . lines]
           (cond
            ((string-prefix? "```" line) (loop lines (string=? line "```scheme def") names))
            ((and def? (not (string-empty? line)) (not (string-prefix? "(" line)))
             (loop lines def? (cons line names))) ; a variable
            ((and def? (string-prefix? "(" line))
             (let (end (or (string-index line #\space) (string-index line #\))))
               (loop lines def? (cons (substring line 1 end) names))))
            (else (loop lines def? names))))
          (else names)))
      [])))

(def (write-page file title introduction pieces (primitives? #t))
  (parameterize ((current-file file))
    (let (text (string-join
                (append [(string-append "# " title) generated introduction]
                        (if primitives?
                          ["These primitives are available in the Gerbil prelude. See the [Gambit reference](../gambit.md) for related topics."]
                          [])
                        (page-text file pieces)
                        (if (null? pieces) [] [notice])) ; the notice is for the text of the manual
                "\n\n"))
      (call-with-output-file (path-expand file output)
        (lambda (port) (display (correct file text) port) (newline port))))))

(def (piece-names pieces)
  (append-map (match <> (['definition _ lines _] (map txi-definition-line-name lines)) (_ [])) pieces))

;; The names that the manual has a description of.
(def (described-names node names)
  (cond
   ((txi-definition-block? node)
    (if (null? (txi-definition-block-body node)) [] (map txi-definition-line-name (wanted-lines node names))))
   ((markup-container? node) (append-map (cut described-names <> names) (markup-container-children node)))
   (else [])))

;; The definitions that are only signatures: those of the section for them, and others
;; that no page has.
(def (undocumented-pieces document names done)
  (let (section (find-section document "undocumented-extensions"))
    (filter-map
     (lambda (node)
       (and (txi-definition-block? node)
            (let (lines (filter (lambda (line) (not (hash-get done (txi-definition-line-name line))))
                                (wanted-lines node names)))
              (and (pair? lines) ['definition 2 lines []]))))
     (markup-container-children section))))

(def (main . _)
  (create-directory* output)
  (read-corrections!)
  (let* ((names (host-names))
         (document (string->txi (read-file-string manual)
                                values: [(cons "VERSION" (system-version-string)) '("EDITION" . "") '("UPDATED" . "")]))
         (done (make-hash-table-string))
         (collect (lambda (pages names)
                    (map (match <>
                           ([file title introduction . parts]
                            [file title introduction (page-pieces document names parts)]))
                         pages)))
         (contents (collect pages names))
         (chapters (collect host-chapters #f)))
    ;; Resolve links across both sets before rendering either. Only primitive
    ;; pages participate in the coverage check against the prelude's exports.
    (for-each
     (match <>
       ([file _ _ pieces]
        (for-each (match <>
                    (['heading _ text id] (when id (hash-put! targets id (cons file (heading-anchor text)))))
                    (_ (void)))
                  pieces)))
     (append contents chapters))
    (for-each (match <>
                ([file title introduction pieces]
                 (write-page file title introduction pieces #f)))
              chapters)
    (for-each (match <>
                ([file _ _ pieces]
                 (for-each (cut hash-put! done <> #t) (append (piece-names pieces) (added-names file)))))
              contents)
    (for-each (match <> ([file _ _ pieces] (printf "%a: %a names\n" file (length (piece-names pieces))))) contents)
    (for-each (match <> ([file title introduction pieces] (write-page file title introduction pieces))) contents)
    (for-each
     (lambda (name) (unless (hash-get done name) (printf "described, but on no page: %a\n" name)))
     (described-names document names))
    (let (pieces (undocumented-pieces document names done))
     (unless (null? pieces)
      (printf "%a: %a names\n" undocumented-page (length (piece-names pieces)))
      (for-each (cut hash-put! done <> #t) (piece-names pieces))
      (write-page undocumented-page "Primitives without a Description"
                  "The manual of Gambit has only the signatures of these."
                  pieces)))
    (unless (zero? (hash-length corrections))
      (error "Corrections of what is on no page" (hash-keys corrections)))
    (let (missing (filter (lambda (name) (not (hash-get done (symbol->string name)))) (hash-keys names)))
      (printf "%a of %a names are not in the manual\n" (length missing) (hash-length names))
      (when (getenv "MISSING" #f)
        (for-each displayln (list-sort string<? (map symbol->string missing)))))))
