;;; -*- Gerbil -*-
;;; © vyzo
;;; gxc compilation test
(import :std/test
        :std/io/tempfile)
(export gxc-test module-options-test procedure-specializer-test traversal-warning-test budget-warning-test
        compilation-target-test constructor-signature-test
        make-test test-setup! test-cleanup!)

(extern namespace: #f this-source-file)
(extern namespace: gxc gambit-c-compiler gambuild-c-compiler)
(extern namespace: gxc gerbil-configured-ld-options)

(def this-directory
  (path-expand (path-directory (this-source-file))))

(def gerbil-path
  (make-temporary-file-name "gerbil"))

(def (test-setup!)
  (setenv "GERBIL_PATH" gerbil-path))

(def (test-cleanup!)
  (setenv "GERBIL_PATH")
  (when (file-exists? gerbil-path)
    (delete-file-or-directory gerbil-path #t)))

(def (invoke proc args)
  (let (proc (open-process
              [path: proc arguments: args
                     stdout-redirection: #f
                     stderr-redirection: #f]))
    (let (status (process-status proc))
      (unless (zero? status)
        (error "compilation failed"))
      status)))

(def (compile-module source . opts)
  (displayln "compile " source)
  (invoke "gxc" ["-O" opts ... source]))

(def (compile-exe source bin . opts)
  (displayln "compile " source " -> " bin)
  (invoke "gxc" ["-O" "-exe" "-o" bin opts ... source]))

;; Files the executable link left beside the binary, such as its stub.
(def (exe-leftovers bin)
  (let (stub (string-append (path-strip-directory bin) "__exe"))
    (filter (lambda (file) (string-prefix? stub file))
            (directory-files (path-directory (path-expand bin))))))

(def (execute bin)
  (let* ((proc (open-input-process [path: bin stderr-redirection: #f]))
         (result (read-line proc)))
    (unless (zero? (process-status proc))
      (error "execution failed"))
    result))

(def program-source-file
  (path-expand "test-program.ss" this-directory))
(def module-source-file
  (path-expand "test-lib.ss" this-directory))

(def (call-with-test-compiler name test)
  (call-with-temporary-directory name
    (lambda (dir)
      (def (write-source! name forms)
        (call-with-output-file (path-expand name dir)
          (lambda (port)
            (display "package: test\n" port)
            (for-each (lambda (form) (write form port) (newline port)) forms))))
      (def (compile! name status . flags)
        (let* ((path (string-append "GERBIL_LOADPATH=" dir ":" (getenv "GERBIL_LOADPATH" "")))
               (child (open-input-process
                       [path: "env" arguments: [path "gxc" "-d" dir flags ... (path-expand name dir)]
                        stderr-redirection: #t]))
               (out (read-line child #f)))
          (unwind-protect
            (check (zero? (process-status child)) => status)
            (close-port child))
          (if (string? out) out "")))
      (test dir write-source! compile!))))

(def constructor-signature-test
  (test-suite "constructor signatures"
    (test-case "local and imported calls honor the declared initializer arguments"
      (call-with-test-compiler "constructor"
        (lambda (dir write-source! compile!)
          (def point
            '((defstruct Point (x y) constructor: :init!)
              (defmethod {:init! Point}
                (lambda (self (x : :fixnum) y: (y : :fixnum := 0))
                  (set! self.x x)
                  (set! self.y y)))))
          (write-source! "point.ss" (cons '(export #t) point))
          (check (compile! "point.ss" #t) => "")
          (for-each
           (lambda (level)
             (def (probe name definitions expr ok? message)
               (write-source! name
                 (append definitions [(list 'def '(construct arg) expr)]))
               (let (output (compile! name ok? level "-S"))
                 (if ok?
                   (check output => "")
                   (check (string-contains output message) ? integer?))))
             (def client '((import ./point)))
             (probe "local.ss" point '(make-Point "bad") #f "signature type mismatch")
             (probe "named.ss" client '(make-Point "bad") #f "signature type mismatch")
             (probe "keyword.ss" client '(Point arg y: "bad") #f "signature type mismatch")
             (probe "missing.ss" client '(Point) #f "signature arity mismatch")
             (probe "valid.ss" client '(list (Point 1) (make-Point arg y: 2)) #t #f))
           '("-O0" "-O1")))))))

(def traversal-warning-test
  (test-suite "traversal warnings"
    (test-case "warn only for a residual scan on a recursive path"
      (call-with-test-compiler "traversals"
        (lambda (dir write-source! compile!)
          ;; A residual scan of the loop input can make a linear walk
          ;; quadratic. An entry check or a proved tail needs no warning.
          (write-source! "walk.ss"
            '((export #t)
              (def (peek (xs : List)) (car xs))
              (def (walk (xs : List) advance)
                (let loop ((rest xs))
                  (when (pair? rest) (peek rest) (loop (advance rest)))))))
          (check (string-contains (compile! "walk.ss" #t "-S" "-Wtraversal") "[-Wtraversal]") ? integer?)
          (check (compile! "walk.ss" #t "-S" "-Werror" "-Wno-traversal") => "")
          (check (string-contains (compile! "walk.ss" #f "-S" "-Werror") "[-Wtraversal]") ? integer?)
          (write-source! "walk.ss"
            '((export #t)
              (def (peek (xs : List)) (car xs))
              (def (walk (xs : List))
                (let loop ((rest xs))
                  (when (pair? rest) (peek rest) (loop (cdr rest)))))
              (def (finish xs advance)
                (let loop ((rest xs))
                  (if (pair? rest) (loop (advance rest)) (peek rest))))))
          (check (compile! "walk.ss" #t "-S" "-Werror") => ""))))))

(def budget-warning-test
  (test-suite "compiler budgets"
    (test-case "report each exhausted budget once and accept independent overrides"
      (call-with-test-compiler "budgets"
        (lambda (dir write-source! compile!)
          (write-source! "budgets.ss"
            '((export #t)
              (def (read-at v i)
                (and (vector? v) (fixnum? i) (<= 0 i) (< i (vector-length v)) (vector-ref v i)))
              (def (take-line (xs : (List :string))) (values (car xs) (cdr xs)))
              (def (visit-lines (xs : (List :string)) visit)
                (let loop ((rest xs))
                  (when (pair? rest)
                    (let ((values line after) (take-line rest))
                      (visit line)
                      (loop after)))))))
          (check (compile! "budgets.ss" #t "-S" "-Werror") => "")
          (for-each
           (lambda (name)
             (let* ((flag (string-append "-" name "-budget"))
                    (warning (string-append "[-W" name "]"))
                    (output (compile! "budgets.ss" #t "-S" flag "1")))
               (check (string-contains output warning) ? integer?)
               (check (length (filter (cut string-contains <> warning) (string-split output #\newline))) => 1)
               (check (compile! "budgets.ss" #t "-S" flag "1" "-Werror"
                               (string-append "-Wno-" name)) => "")
               (check (string-contains (compile! "budgets.ss" #f "-S" flag "1" "-Werror") warning) ? integer?)
               (check (string-contains (compile! "budgets.ss" #f "-S" flag "0") "positive compiler budget") ? integer?)))
           '("fixpoint" "inference")))))))

(def compilation-target-test
  (test-suite "compilation targets"
    (test-case "dotted extensions follow runtime dependencies across SSI boundaries"
      (call-with-test-compiler "extensions"
        (lambda (dir write-source! compile!)
          (def (client! imports)
            (write-source! "client.ss"
              [(cons 'import (cons '(prefix-in :test/probe backend/) imports))
               '(export main)
               '(defstruct Impl ())
               '(defmethod {value Impl} (lambda (self) 21) interface: backend/Probe)
               '(def (run (p : backend/Probe)) (p.twice))
               '(def (main . _) (displayln (run (backend/Probe (Impl)))))]))
          (write-source! "probe.ss"
            '((export #t) (interface Probe (value) => :fixnum)))
          (compile! "probe.ss" #t)
          (for-each
           (lambda (file)
             (write-source! file
               `((import (prefix-in :test/probe p/))
                 (export Probe-twice)
                 (definterface-extension-method p/Probe (twice self) => :fixnum
                   (fx* ,(if (equal? file "left.ss") 2 3) (self.value)))))
             (compile! file #t))
           ["left.ss" "right.ss"])
          ;; Loading a provider at expansion time alone cannot supply code
          ;; to the runtime linker.
          (client! '((for-syntax :test/left)))
          (check (string-contains (compile! "client.ss" #f "-S") "Unknown interface method")
                 ? integer?)
          (client! '((prefix-in :test/left a/) (prefix-in :test/right b/)))
          (check (string-contains (compile! "client.ss" #f "-S") "Ambiguous interface extension")
                 ? integer?)
          ;; Asking for a result type must yield no evidence on a tie.
          ;; Expanding the call itself is what reports the ambiguity above.
          (write-source! "query.ss"
            '((import :test/probe (prefix-in :test/left a/) (prefix-in :test/right b/)
                      (only-in :gerbil/core/contract shallow-type))
              (defsyntax (expect-unknown stx)
                (when (shallow-type (stx-car (stx-cdr stx)))
                  (raise-syntax-error #f "Unexpected result type" stx))
                #'(void))
              (def (run (p : Probe)) (expect-unknown (p.twice)))))
          (compile! "query.ss" #t "-S")
          ;; A private transitive provider must not shadow a direct import,
          ;; even if the transitive provider is registered first.
          (write-source! "bridge.ss"
            '((import :test/right) (export dummy) (def dummy 0)))
          (compile! "bridge.ss" #t)
          (client! '(:test/bridge (prefix-in :test/left a/)))
          (compile! "client.ss" #t "-S")
          (client! '((prefix-in :test/left a/) :test/bridge))
          (compile! "client.ss" #t "-S")
          (write-source! "invalid.ss"
            '((definterface-extension-method Missing (twice self) 42)))
          (check (string-contains (compile! "invalid.ss" #f "-S") "Expected an interface")
                 ? integer?)
          ;; A renamed re-export and a direct import of the same provider
          ;; still denote one extension.
          (write-source! "facade.ss"
            '((import (rename-in :test/left (Probe-twice double)))
              (export double)))
          (compile! "facade.ss" #t)
          (client! '(:test/facade))
          (compile! "client.ss" #t "-S")
          (write-source! "nested.ss"
            '((import (prefix-in :test/probe backend/) :test/facade)
              (module inner
                (export run)
                (def (run (p : backend/Probe)) (p.twice)))
              (import inner)
              (export run)))
          (compile! "nested.ss" #t "-S")
          (client! '(:test/facade (prefix-in :test/left a/) :test/bridge))
          (let (bin (path-expand "client" dir))
            (compile! "client.ss" #t "-exe" "-o" bin)
            (check (execute bin) => "42")))))

    (test-case "extension receiver positions count only positional arguments"
      (call-with-test-compiler "keyword-extension"
        (lambda (dir write-source! compile!)
          (write-source! "provider.ss"
            '((export lookup)
              (def (lookup key (table : HashTable) fallback: (fallback #f))
                (table.ref key fallback))
              (definterface-extension-method HashTable at lookup receiver: 1)))
          (compile! "provider.ss" #t)
          (write-source! "client.ss"
            '((import (prefix-in :test/provider ext/))
              (export main)
              (def (run (t : HashTable))
                (list (t.at 'a fallback: 21) (t.at fallback: 42 'b)))
              (def (main . _) (displayln (run (make-hash-table))))))
          (let (bin (path-expand "client" dir))
            (compile! "client.ss" #t "-exe" "-o" bin)
            (check (execute bin) => "(21 42)"))
          (write-source! "missing.ss"
            '((import :test/provider)
              (def (run (t : HashTable)) (t.at fallback: 42))))
          (check (string-contains (compile! "missing.ss" #f "-S")
                                  "Missing argument before extension receiver")
                 ? integer?))))

    (test-case "a concrete extension only shadows its own selector"
      (call-with-test-compiler "template-extensions"
        (lambda (dir write-source! compile!)
          (write-source! "bad.ss"
            '((definterface-extension-method (Table :symbol :number) (invalid self) (void))))
          (check (string-contains (compile! "bad.ss" #f "-S") "Expected a fresh type parameter")
                 ? integer?)
          (write-source! "provider.ss"
            '((export Table-find-point)
              (definterface-extension-method (Table K V) (find-point self (key : K))
                => (:- (Maybe V))
                (self.get key))))
          (compile! "provider.ss" #t)
          (write-source! "client.ss"
            '((import (prefix-in :test/provider extra/))
              (export main)
              (defstruct Point ((x : :fixnum)))
              (definstance Points (Table :symbol Point))
              (definterface-extension-method Points (origin self) => Point (Point 0))
              (def (run (p : Points))
                (let ((a (p.get 'a)) (b (p.find-point 'b)) (c (p.origin)))
                  (and a b (+ a.x b.x c.x))))
              (def (main . _)
                (def p (:> Points (make-hash-table)))
                (p.set! 'a (Point 19))
                (p.set! 'b (Point 23))
                (displayln (run p)))))
          (let (bin (path-expand "client" dir))
            (compile! "client.ss" #t "-exe" "-o" bin)
            (check (execute bin) => "42")))))

    (test-case "an executable links with the LDFLAGS that Gerbil was configured with"
      ;; as Gambit records them in its configure command
      (check (gerbil-configured-ld-options
              "./configure '--prefix=/opt/gerbil' 'CFLAGS=-O2' 'LDFLAGS=-L/opt/ssl/lib -Wl,-rpath=/opt/ssl/lib'")
             => ["-L/opt/ssl/lib" "-Wl,-rpath=/opt/ssl/lib"])
      (check (gerbil-configured-ld-options "./configure '--prefix=/opt/gerbil' 'LDFLAGS='") => [])
      (check (gerbil-configured-ld-options "./configure '--prefix=/opt/gerbil'") => [])
      (check (gerbil-configured-ld-options) ? list?))

    (test-case "an unknown target fails before expansion, even with -S"
      (call-with-test-compiler "targets"
        (lambda (dir write-source! compile!)
          ;; no clause of the cond-expand matches typo, which would drop target-name
          (write-source! "probe.ss"
            '((export answer)
              (cond-expand
                ((unquote (compilation-target? C)) (def target-name 'native))
                ((unquote (compilation-target? js)) (def target-name 'javascript)))
              (def answer 42)))
          (check (string-contains (compile! "probe.ss" #f "-S" "-target" "typo")
                                  "unsupported compilation target")
                 ? integer?))))

    (test-case "portable C code compares numbers in case as 32-bit C has them"
      (call-with-test-compiler "portable-case"
        (lambda (dir write-source! compile!)
          (def (compiled . flags)
            (apply compile! "classify.ss" #t "-O0" "-S" "-s" flags)
            (call-with-input-file (path-expand "test/classify~0.scm" dir)
              (cut read-line <> #f)))
          (def (uses? code name)
            (and (string-contains code (string-append "(" name " ")) #t))
          ;; 2^40 is a fixnum on a 64-bit host, but a bignum on 32-bit C and in js
          (write-source! "classify.ss"
            '((export twelve six one)
              ;; At twelve datums, generic dispatch would try to separate 0 and
              ;; 2^40 using their identical equal?-hash on a 64-bit C host.
              (def (twelve x)
                (case x
                  ((0 1 2 3 4 5 6 7 8 9 10 1099511627776) 'ok)
                  (else 'fail)))
              (def (six x)
                (case x
                  ((1099511627776 2 3 4 5 6) 'ok)
                  (else 'fail)))
              (def (one x)
                (case x
                  ((1099511627776) 'ok)
                  (else 'fail)))))
          (for-each
           (lambda (flag)
             (let (code (compiled flag))
               (check (uses? code "fixnum?") => #f)
               (check (uses? code "equal?-hash") => #f)
               (check (uses? code "eqv?") => #t)))
           ["-portable-fixnums" "-portable"]))))

    (test-case "include-js is for the js target, and ends the expression on a line of its own"
      (call-with-test-compiler "include-js"
        (lambda (dir write-source! compile!)
          (call-with-output-file (path-expand "lib.js" dir)
            (cut display "({ n: 42 }) // answer" <>))
          (write-source! "inc.ss"
            '((export lib)
              (def lib (include-js "lib.js"))))
          (check (string-contains (compile! "inc.ss" #f "-S") "needs the js compilation target")
                 ? integer?)
          (compile! "inc.ss" #t "-S" "-s" "-target" "js")
          (check (string-contains
                  (call-with-input-file (path-expand "test/inc~0.scm" dir) (cut read-line <> #f))
                  "// answer\\n)")
                 ? integer?))))

    (test-case "a module named by a macro-introduced identifier compiles"
      (call-with-test-compiler "marked-module"
        (lambda (dir write-source! compile!)
          ;; The module id comes from the identifier of the inner macro, which
          ;; the outer macro introduces, so it carries the outer macro's mark.
          (write-source! "mdep.ss"
            '((export #t)
              (defsyntax (define-endpoint stx)
                (syntax-case stx ()
                  ((macro id)
                   (with-syntax ((n (datum->syntax (syntax macro) 'endpoint)))
                     (syntax (begin (module n (export id) (def id 42)) (import n)))))))))
          (write-source! "mjep.ss"
            '((export #t)
              (import ./mdep)
              (defsyntax (define-json-endpoint stx)
                (syntax-case stx ()
                  ((macro id) (syntax (define-endpoint id)))))))
          (write-source! "muse.ss"
            '((import ./mjep)
              (export answer)
              (define-json-endpoint answer)))
          (write-source! "consumer.ss"
            '((import ./muse)
              (export answer*)
              (def answer* answer)))
          (for-each (cut compile! <> #t) ["mdep.ss" "mjep.ss" "muse.ss" "consumer.ss"])
          (let* ((child (open-input-process
                         [path: "gxi"
                          arguments: ["-e" (object->string `(add-load-path! ,dir))
                                      "-e" "(import :test/consumer)"
                                      "-e" "(display answer*)"]]))
                 (out (read-line child #f)))
            (close-port child)
            (check out => "42")))))

    (test-case "a new module in the reserved gerbil namespace cannot be linked"
      (call-with-test-compiler "reserved-prefix"
        (lambda (dir write-source! compile!)
          (call-with-output-file (path-expand "tool.ss" dir)
            (lambda (p)
              (display "package: gerbil/local\n(export main)\n(def (main) (void))\n" p)))
          ;; Expansion and library compilation remain available for development.
          (compile! "tool.ss" #t "-S")
          (for-each
           (lambda (flags)
             (let (out (apply compile! "tool.ss" #f "-S" "-exe" flags))
               (check (string-contains out "the :gerbil namespace is reserved") ? integer?)
               (check (string-contains out "gerbil/local/tool") ? integer?)))
           [[] ["-full-program-optimization"]]))))

    (test-case "an overlay cannot shadow an installed std interface or static source"
      (call-with-test-compiler "std-shadow"
        (lambda (dir write-source! compile!)
          (def lib (path-expand "lib" (getenv "GERBIL_BUILD_PREFIX" (gerbil-home))))
          (def (reject! file)
            (let ((installed (path-expand file lib)) (override (path-expand file dir)))
              (create-directory* (path-directory override))
              (copy-file installed override)
              (for-each
               (lambda (flags)
                 (let (out (apply compile! "use.ss" #f "-S" "-exe" flags))
                   (check (string-contains out "cannot replace an installed :std module") ? integer?)
                   (check (string-contains out installed) ? integer?)
                   (check (string-contains out override) ? integer?)))
               [[] ["-full-program-optimization"]])
              (delete-file override)))
          (write-source! "use.ss" '((import :std/struct/queue) (export main) (def (main) (void))))
          (reject! "static/std__struct__queue.scm")
          (create-directory* (path-expand "std/struct" dir))
          (copy-file (path-expand "std/struct/queue.ssxi" lib) (path-expand "std/struct/queue.ssxi" dir))
          (reject! "std/struct/queue.ssi"))))

    (test-case "an executable can use a distribution tool"
      (call-with-test-compiler "tool-link"
        (lambda (dir write-source! compile!)
          (write-source! "tool.ss"
            '((import :gerbil/tools/env) (export main)
              (def (main) (displayln (if global-env-flag "linked" "missing")))))
          (compile! "tool.ss" #t "-exe" "-o" (path-expand "tool" dir))
          (check (execute (path-expand "tool" dir)) => "linked"))))

    (test-case "an executable links a user package that uses the std/ prefix"
      (call-with-test-compiler "std-prefix"
        (lambda (dir write-source! compile!)
          ;; The empty re-export and its provider both belong to the overlay.
          (def (write-module! name package forms)
            (call-with-output-file (path-expand name dir)
              (lambda (port)
                (display (string-append "package: " package "\n") port)
                (for-each (lambda (form) (write form port) (newline port)) forms))))
          (write-module! "value.ss" "std/import-check"
            '((export echo) (def (echo value) value)))
          (write-module! "public.ss" "std/import-check"
            '((import ./value) (export (import: ./value))))
          (write-module! "main.ss" "std/import-check"
            '((import ./public)
              (export main)
              (def (main . _) (displayln (echo "linked")))))
          (compile! "value.ss" #t)
          (compile! "public.ss" #t)
          (compile! "main.ss" #t)
          (compile! "main.ss" #t "-exe" "-o" (path-expand "linked" dir))
          (let* ((child (open-input-process [path: (path-expand "linked" dir)]))
                 (out (read-line child)))
            (close-port child)
            (check out => "linked")))))))

(def procedure-specializer-test
  (test-suite "procedure specializers"
    (test-case "select separately compiled specializers by visible declaration and argument types"
      (call-with-test-compiler "specializers"
        (lambda (dir write-source! compile!)
          (def (client! imports arg)
            (write-source! "client.ss"
              [(cons 'import imports) '(export f)
               `(def (f (view : Counter) ,arg) (lookup view x))]))
          (def (code (file "test/client~0.scm"))
            (call-with-input-file (path-expand file dir)
              (cut read-line <> #f)))
          (write-source! "provider.ss"
            '((export Bucket Counter lookup boxed-lookup fetch number-result)
              (deftemplate {T} Bucket (struct () (value)))
              (definstance Counter (Bucket :number))
              (def {T} (fetch (b : (Bucket T))) => (:- T) b.value)
              (defspecializer {T} (number-result (b : (Bucket T))) for: fetch => :number 1)
              (def {T} (lookup (b : (Bucket T)) (x :^ (Box T))) => :number 0)
              (defspecializer {T} (boxed-lookup (b : (Bucket T)) (x : (Box T)))
                for: lookup => :number 0)))
          (compile! "provider.ss" #t)
          (write-source! "other.ss"
            '((import :test/provider)
              (export alternative)
              (defspecializer {T} (alternative (b : (Bucket T)) (x : (Box T)))
                for: lookup => :number 0)))
          (compile! "other.ss" #t)
          (client! '((rename-in :test/provider (boxed-lookup fast))) '(x : (Box :number)))
          (compile! "client.ss" #t "-S")
          (check (string-contains (code) "boxed-lookup") ? integer?)
          (for-each (lambda (arg)
                      (client! '(:test/provider) arg)
                      (compile! "client.ss" #t "-S")
                      (check (string-contains (code) "test/provider#__lookup") ? integer?))
                    '(x (x : (Box :string))))
          (client! '((only-in :test/provider Counter lookup)) '(x : (Box :number)))
          (compile! "client.ss" #t "-S")
          (check (string-contains (code) "test/provider#__lookup") ? integer?)
          (write-source! "broad.ss"
            '((module Entries
                (import :test/provider)
                (export broad-lookup)
                (defspecializer {T U} (broad-lookup (b : (Bucket T)) (x : (Box U)))
                  for: lookup => :number 0))
              (import Entries)
              (export broad-lookup)))
          (compile! "broad.ss" #t)
          ;; The shared parameter in boxed-lookup makes it more specific.
          (client! '(:test/provider :test/broad) '(x : (Box :number)))
          (check (compile! "client.ss" #t "-S" "-Werror") => "")
          (check (string-contains (code) "boxed-lookup") ? integer?)
          ;; The same domain matches both calls, but only one result is compatible.
          (write-source! "results.ss"
            '((import :test/provider)
              (definstance Strings (Bucket :string))
              (def (both (a : Counter) (b : Strings)) (values (fetch a) (fetch b)))))
          (compile! "results.ss" #t "-S")
          (let (body (code "test/results~0.scm"))
            (check (string-contains body "number-result") ? integer?)
            (check (string-contains body "test/provider#__fetch") ? integer?))
          ;; One pass sees three different sets of markers for the same generic.
          ;; Only phase one is ambiguous. In Inner, both input types are known
          ;; but the narrower declaration applies to just one of the calls.
          (write-source! "scopes.ss"
            '((import (only-in :test/provider Counter lookup)
                      (for-syntax :test/provider :test/other))
              (def (outer (b : Counter) (x : (Box :number))) (lookup b x))
              (begin-syntax
                (def (phased (b : Counter) (x : (Box :number))) (lookup b x)))
              (module Inner
                (import (in: :test/broad Entries)
                        (rename-in (only-in :test/provider boxed-lookup) (boxed-lookup fast)))
                (def (both (b : Counter) (x : (Box :number)) (y : (Box :string)))
                  (values (lookup b x) (lookup b y))))))
          (check (string-contains (compile! "scopes.ss" #t "-S") "[-Wspecializer]") ? integer?)
          (check (string-contains (code "test/scopes~0.scm") "test/provider#__lookup") ? integer?)
          (let (inner (code "test/scopes~Inner~0.scm"))
            (check (string-contains inner "boxed-lookup") ? integer?)
            (check (string-contains inner "broad-lookup") ? integer?))
          (client! '(:test/provider :test/other) '(x : (Box :number)))
          (check (string-contains (compile! "client.ss" #t "-S") "[-Wspecializer]") ? integer?)
          (check (string-contains (code) "test/provider#__lookup") ? integer?)
          (check (string-contains (compile! "client.ss" #f "-S" "-Werror") "[-Wspecializer]") ? integer?)
          (check (compile! "client.ss" #t "-S" "-Werror" "-Wno-specializer") => "")
          (check (string-contains (compile! "client.ss" #f "-S" "-Wno-specializer" "-Wspecializer" "-Werror")
                                  "[-Wspecializer]") ? integer?))))))

(def module-options-test
  (test-suite "module build options"
    (create-directory* gerbil-path)

    (test-case "link only the selected modules' libraries in archive search order"
      (def (scm name)
        (path-expand (string-append name ".scm") gerbil-path))
      (def (metadata name flags (cc #f))
        (call-with-output-file (path-expand (string-append name ".ldd") gerbil-path)
          (lambda (port)
            (write flags port)
            (when cc
              (newline port)
              (write cc port)))))
      (let (defaults (gxc#module-link-options []))
        (metadata "crypto" ["-L/lib1" "-lcrypto"])
        (metadata "tls" ["-L/lib1" "-lssl" "-lcrypto"])
        (metadata "storage" ["-lsqlite3"] "-I/storage")
        (metadata "socket" [] "-D _GNU_SOURCE")
        (metadata "ssl" ["-lssl"] "-I/ssl -DSSL")
        (let-values (((cc ld) (gxc#module-build-options
                               [(scm "socket") (scm "crypto") (scm "ssl") (scm "main")])))
          (check cc => ["-cc-options" "-D _GNU_SOURCE" "-cc-options" "-I/ssl -DSSL"])
          (check ld => ["-lssl" "-L/lib1" "-lcrypto" defaults ...]))
        (check (gxc#module-link-options [(scm "crypto") (scm "tls") (scm "main")])
               => ["-L/lib1" "-lssl" "-lcrypto" defaults ...])
        (check (gxc#module-link-options [(scm "storage")]) => ["-lsqlite3" defaults ...])
        (metadata "frameworks" ["-framework" "CoreFoundation" "-framework" "Security"])
        (check (gxc#module-link-options [(scm "frameworks")])
               => ["-framework" "CoreFoundation" "-framework" "Security" defaults ...])))))

(def gxc-test
  (test-suite "executable compilation"
    (when (file-exists? gerbil-path)
      (delete-file-or-directory gerbil-path #t))
    (create-directory* gerbil-path)

    (test-case "optimization levels verify declarations before publishing an interface"
      (let ((source (path-expand "level-probe.ss" gerbil-path))
            (ssxi (path-expand "level-probe.ssxi" gerbil-path)))
        (def (write-source! . forms)
          (call-with-output-file source
            (lambda (port)
              (for-each (lambda (form) (write form port) (newline port)) forms))))
        (def (compile-at flags)
          (let* ((child (open-input-process
                         [path: "gxc" arguments: ["-S" "-d" gerbil-path flags ... source]
                          stderr-redirection: #t]))
                 (diagnostic (read-line child #f)))
            (values (process-status child) diagnostic)))
        (write-source! 'package: '#f '(export f)
                       '(def (f (x : :fixnum)) => :fixnum x))
        (for-each
          (lambda (flags)
            (let-values (((status diagnostic) (compile-at flags)))
              (check status => 0)
              (check (file-exists? ssxi) => #t)
              (delete-file ssxi)))
          ;; Verification publishes a sidecar at both optimization levels.
          [[] ["-O"] ["-O1"] ["-O1" "-O0"] ["-O0" "-O1"]])
        (for-each
          (lambda (flags)
            (write-source! 'package: '#f '(export f)
                           '(def (f (x : :fixnum)) => :fixnum "wrong"))
            (let-values (((status diagnostic) (compile-at flags)))
              (check status ? positive?)
              (check (string-contains diagnostic "return type") ? true))
            (write-source! 'package: '#f
                           '(interface View (read) => :fixnum)
                           '(defstruct Impl ())
                           '(def (other (self : Impl)) => :string "wrong")
                           '(defmethod {read Impl} other interface: View))
            (let-values (((status diagnostic) (compile-at flags)))
              (check status ? positive?)
              (check (string-contains diagnostic "interface method declaration") ? true)))
          [["-O0"] ["-O1"]])))

    (test-case "link with the C compiler recorded in gambuild-C next to gsc"
      (call-with-temporary-directory "gambuild"
        (lambda (dir)
          (def script (path-expand "gambuild-C" dir))
          (def gsc (path-expand "gsc" dir))
          (def (cc line)
            (call-with-output-file [path: script truncate: #t]
              (lambda (port) (display "#!/bin/sh\n" port) (display line port) (newline port)))
            (gambuild-c-compiler script))
          (check (cc "C_COMPILER=\"clang\"") => "clang")
          (check (cc "C_COMPILER=\"/usr/local/bin/gcc13\"") => "/usr/local/bin/gcc13")
          (check (cc "C_COMPILER=\"ccache gcc\"") => #f)
          (check (cc "C_COMPILER=\"\"") => #f)
          (check (cc "CC=clang") => #f)
          (cc "C_COMPILER=\"cc\"")
          (check (gambit-c-compiler gsc) => "cc")
          (delete-file script)
          (check (gambit-c-compiler gsc) => "gcc"))))

    (test-case "library module"
      (check (compile-module module-source-file) => 0))

    (test-case "executable"
      (let (bin (string-append (path-strip-extension program-source-file) ".bin"))
        (check (compile-exe program-source-file bin) => 0)
        (check (exe-leftovers bin) => [])
        (check (execute bin) => (string-append "hello " (gerbil-system-version-string)))))

    (unless (member "--enable-shared" (string-split (configure-command-string) #\'))
      (test-case "static executable"
        (let (bin (string-append (path-strip-extension program-source-file) ".static-bin"))
          (check (compile-exe program-source-file bin "-static") => 0)
          (check (execute bin) => (string-append "hello " (gerbil-system-version-string))))))

    (test-case "optimized executable"
      (let (bin (string-append (path-strip-extension program-source-file) ".opt-bin"))
        (check (compile-exe program-source-file bin "-full-program-optimization") => 0)
        (check (exe-leftovers bin) => [])
        (check (execute bin) => (string-append "hello " (gerbil-system-version-string)))))

    (unless (member "--enable-shared" (string-split (configure-command-string) #\'))
      (test-case "optimized static executable"
        (let (bin (string-append (path-strip-extension program-source-file) ".opt-static-bin"))
          (check (compile-exe program-source-file bin "-static" "-full-program-optimization") => 0)
          (check (execute bin) => (string-append "hello " (gerbil-system-version-string))))))))

(def make-test
  (test-suite "executable compilation with make"
    (test-case "build executable"
      (when (file-exists? gerbil-path)
        (delete-file-or-directory gerbil-path #t))
      (create-directory* gerbil-path)
      (check (invoke (path-expand "test-build-exe.ss" this-directory) []) => 0)
      (check (execute (path-expand "bin/test-program" gerbil-path))
             => (string-append "hello " (gerbil-system-version-string))))

    (unless (member "--enable-shared" (string-split (configure-command-string) #\'))
      (test-case "build static executable"
        (when (file-exists? gerbil-path)
          (delete-file-or-directory gerbil-path #t))
        (create-directory* gerbil-path)
        (check (invoke (path-expand "test-build-static-exe.ss" this-directory) []) => 0)
        (check (execute (path-expand "bin/test-program" gerbil-path))
               => (string-append "hello " (gerbil-system-version-string)))))

    (test-case "build optimized executable"
      (when (file-exists? gerbil-path)
        (delete-file-or-directory gerbil-path #t))
      (create-directory* gerbil-path)
      (check (invoke (path-expand "test-build-optimized-exe.ss" this-directory) []) => 0)
      (check (execute (path-expand "bin/test-program" gerbil-path))
             => (string-append "hello " (gerbil-system-version-string))))

    (unless (member "--enable-shared" (string-split (configure-command-string) #\'))
      (test-case "build optimized static executable"
        (when (file-exists? gerbil-path)
          (delete-file-or-directory gerbil-path #t))
        (create-directory* gerbil-path)
        (check (invoke (path-expand "test-build-optimized-static-exe.ss" this-directory) []) => 0)
        (check (execute (path-expand "bin/test-program" gerbil-path))
               => (string-append "hello " (gerbil-system-version-string)))))))
