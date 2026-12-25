;;; Homogeneous arithmetic specializations from the builtin rule database.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put! hash-ref hash-update!)
        "../expander" "base" "method" "inference" "optimize-base"
        "optimize-top" "optimize-xform" "optimize-loop" "optimize-inference")
(export optimize-arithmetic make-arithmetic-context arithmetic-result-refiner arithmetic-proof-lowerer)

(defstruct arithmetic-entry
  ((operator   : :symbol)
   (minimum    : :fixnum)
   (maximum    :? :fixnum)
   (domain     : :symbol)
   (direct     : :symbol)
   (guarded    :? :symbol)
   (result     : :symbol)
   (obligation :? :symbol))
  final: #t)
(defstruct arithmetic-table
  ((calls      : HashTable)
   (results    : HashTable)
   (domains    :- (List :symbol))
   (sums       :- (List :symbol))
   (equalities :- (List :symbol)))
  final: #t)
(defstruct arithmetic-loop
  (id
   (assertions :- (List (Maybe :symbol))))
  final: #t)

;; Index arithmetic declarations by operator. A lowering needs a matching
;; numeric domain and, for operations that can overflow, a suitable result
;; guarantee or a fallback. The receiver carries the facts valid on this path.
(defcompile-method (apply-arithmetic table: table rules: rules predicates: predicates sources: sources)
  (::arithmetic ::basic-xform)
  ((table      : arithmetic-table)
   (rules      : HashTable)
   (predicates : (Fn (List) (Maybe List)))
   (sources    :? HashTable := #f)
   (facts      :- (List inference-proof) := [])
   (loops      :- (List arithmetic-loop) := []))
  final:
  (%#if               arithmetic-if%)
  (%#call             arithmetic-call%)
  (%#begin-annotation arithmetic-annotation%))

(def (make-arithmetic-context (rules : HashTable) predicates (sources #f))
  ;; Index the unconditional declarations once. An index sum admits
  ;; either operand order, unlike an arbitrary ascending index step.
  (def sums (loop-index-sums rules))
  (def equalities
    (filter-map (lambda (rule)
                  (match rule
                    ([_ ['index-equality op] []] op)
                    (else #f)))
      (hash-ref rules 'index-equality [])))
  (let ((calls (make-hash-table-eq)) (results (make-hash-table-eq)) (domains []))
    (for-each
     (lambda (rule)
       (match rule
         ([_ ['arithmetic-operation name minimum maximum domain direct guarded result obligation] []]
          (hash-update! calls name
            (cut cons (make-arithmetic-entry name minimum maximum domain direct guarded result obligation) <>) [])
          (hash-put! results direct result)
          (unless (memq domain domains) (set! domains (cons domain domains))))
         (else (void))))
     (hash-ref rules 'arithmetic-operation []))
    (for-each
     (lambda (rule)
       (match rule
         ([_ ['arithmetic-variant variant operator domain] []]
          (for-each (lambda (entry)
                      (when (eq? domain (arithmetic-entry-domain entry))
                        (hash-update! calls variant (cut cons entry <>) [])))
                    (hash-ref calls operator [])))
         (else (void))))
     (hash-ref rules 'arithmetic-variant []))
    (and (pair? domains)
         (::arithmetic table: (make-arithmetic-table calls results domains sums equalities)
                       rules: rules predicates: predicates sources: sources))))

(def (optimize-arithmetic stx rules predicates (pass (make-arithmetic-context rules predicates)))
  (if pass
    (apply-arithmetic stx table: (::arithmetic-table pass) rules: rules predicates: predicates
                      sources: (::arithmetic-sources pass))
    stx))

(def (arithmetic-class type)
  (and (!class? type) (!type-id type)))

(def (arithmetic-domain (self :- ::arithmetic) expr)
  (or (ast-case expr (%#call %#ref)
        ((%#call (%#ref op) . _)
         (hash-get (arithmetic-table-results self.table) (identifier-symbol #'op)))
        (_ #f))
      (let (nominal (arithmetic-class (apply-basic-expression-type expr)))
        (if (memq nominal (arithmetic-table-domains self.table)) nominal
          (alet (term (proof-operand expr))
            (ormap (lambda (domain)
                     (and (find (lambda (p) (equal? (inference-proof-goal p) [domain term]))
                                self.facts)
                          domain))
                   (arithmetic-table-domains self.table)))))))

(def (observe-arithmetic-operands terms domains test facts)
  (foldl (lambda (term out)
           (let (domain
                 (arithmetic-class
                  (if (symbol? term) (optimizer-resolve-type term)
                    (apply-basic-expression-type ['%#quote term]))))
             (if (memq domain domains) (observe [domain term] test out) out)))
    facts terms))

;; Name only the numeric value observed by the comparison. A later call
;; may return a different value (for example after a vector shrinks), but
;; the original bound still proves that an immutable index can advance.
(def (computed-bound-facts (self :- ::arithmetic) test edge facts)
  (def (bound op ref expr left?)
    (alet* ((name (proof-reference ref))
            (domain (arithmetic-domain self expr))
            (value (gensym)))
      (observe [edge op (if left? name value) (if left? value name)] test
        (observe [domain value] test facts))))
  (ast-case test (%#call %#ref)
    ((%#call (%#ref op) x y)
     (alet* ((name (proof-operator #'op))
             (_ (hash-get (arithmetic-table-calls self.table) name)))
       (ast-case #'(x y) (%#call %#ref)
         (((%#ref id) (%#call . _)) (bound name #'id #'y #t))
         (((%#call . _) (%#ref id)) (bound name #'id #'x #f))
         (_ #f))))
    (_ #f)))

;; Keep observations on stable numeric values. In particular a strict upper
;; bound can prove a successor fits even when the bound is only known by type.
(def (arithmetic-true-facts (self :- ::arithmetic) test facts)
  (let ((domains (arithmetic-table-domains self.table))
        (atoms (observed-conjuncts test self.predicates #f identity)))
    (for-each
     (lambda (atom)
       ;; Numeric facts about immutable references survive subsequent calls.
       ;; A summary can also contain projections into mutable storage.
       (unless (ormap pair? atom)
         (set! facts (observe-arithmetic-operands (cdr atom) domains test
                       (observe (cons 'true atom) test facts)))
         (when (= (length atom) 2)
           (let (domain (arithmetic-class (nominal-predicate-class (car atom))))
             (when (memq domain domains)
               (set! facts (observe [domain (cadr atom)] test facts)))))))
     atoms)
    (or (and (null? atoms) (computed-bound-facts self test 'true facts)) facts)))

;; Record a failed comparison as such. Only the rules may turn it into
;; an ordering, and only for domains where the complement is valid.
(def (arithmetic-false-facts (self :- ::arithmetic) test facts)
  (or (match (proof-call test)
        ([op x y]
         (and (hash-get (arithmetic-table-calls self.table) op)
              (observe-arithmetic-operands [x y] (arithmetic-table-domains self.table) test
                (observe ['false op x y] test facts))))
        (else (computed-bound-facts self test 'false facts)))
      facts))

(def (arithmetic-false-context (self :- ::arithmetic) test)
  (let (facts (arithmetic-false-facts self test self.facts))
    (if (eq? facts self.facts)
      self
      (let (other (struct-copy self) :- ::arithmetic)
        (set! other.facts facts)
        other))))

;; Refine types and numeric facts independently on each edge.
(def (arithmetic-if% (self :- ::arithmetic) stx)
  (ast-case stx ()
    ((_ test yes no)
     (let-values (((yes-path no-path) (expression-path-types #'test)))
       (let (then (struct-copy self) :- ::arithmetic)
         (set! then.facts (arithmetic-true-facts self #'test self.facts))
         (xform-wrap-source
          ['%#if (compile-e self #'test)
           (parameterize ((current-compile-path-type yes-path)) (compile-e then #'yes))
           (parameterize ((current-compile-path-type no-path))
             (compile-e (arithmetic-false-context self #'test) #'no))]
          stx))))))

(def (proved-binary-result? (self :- ::arithmetic) entry x y stx facts)
  (let* ((bounds (current-compile-fixnum-bounds))
         (facts (observe ['target-fixnum-range (car bounds) (cdr bounds)] stx
                  (observe ['binary-operands x y] stx facts))))
    (for-each
     (lambda (term)
       (set! facts (observe [(arithmetic-entry-domain entry) term] stx facts))
       (when (exact-integer? term)
         (set! facts (observe ['at-most term term] stx facts))))
     [x y])
    (eq? (inference-answer-status
          (inference-query self.rules facts [(arithmetic-entry-obligation entry) x y]))
         'proven)))

(def (arithmetic-accepts? (entry :- arithmetic-entry) count)
  (and (fx>= count entry.minimum)
       (or (not entry.maximum) (fx<= count entry.maximum))))

;; Try proof-only operations while the CFG still knows the relationships
;; between local results and their operands. Stable operands need no further
;; rewriting. Leave guarded folds and loop inference to the arithmetic pass.
(def (arithmetic-proof-lowerer pass)
  (and pass
       (let ((calls (arithmetic-table-calls (::arithmetic-table pass)))
             (classes (optimizer-info-nominal-types (current-compile-optimizer-info))))
         (lambda (name expr args facts)
           (alet* ((entries (hash-get calls name))
                   (_ (= (length args) 2))
                   (entry (find (lambda ((entry :- arithmetic-entry))
                                  (and entry.obligation (not entry.guarded)
                                       (arithmetic-accepts? entry 2)))
                            entries))
                   (call (proof-call expr facts))
                   (domain (arithmetic-entry-domain entry))
                   (_ (andmap (lambda (arg) (eq? domain (arithmetic-domain pass arg))) args))
                   (_ (proved-binary-result? pass entry (cadr call) (caddr call) expr facts)))
             ;; A generic operation can now return a narrower type. Let
             ;; dependent calls use it just as they use a proven projection.
             (let ((raw (xform-wrap-source ['%#call ['%#ref (arithmetic-entry-direct entry)] args ...] expr))
                   (result (arithmetic-entry-result entry)))
               (cons raw (and (not (eq? result (arithmetic-class (apply-basic-expression-type expr))))
                              (hash-get classes result)))))))))

;; On the fast path each previous step produced a value in the input domain.
;; Only the final step can use an assertion on the entire expression. For a
;; proof-only operation (exact division), its domain checks still apply.
(def (arithmetic-fold-steps (self :- ::arithmetic) stx (entry :- arithmetic-entry) operands asserted)
  (let loop ((left (or (proof-operand (car operands)) (gensym)))
             (rest (cdr operands)) (steps []))
    (let* ((right (or (proof-operand (car rest)) (gensym)))
           (last? (null? (cdr rest)))
           (direct? (or (and last? entry.guarded (eq? asserted entry.result))
                        (proved-binary-result? self entry left right stx self.facts)))
           (op (if direct? entry.direct entry.guarded)))
      (and op
           (if last?
             (reverse (cons op steps))
             (let (literal (inference-integer-result entry.operator left right))
               ;; A known overflowing prefix always takes the generic path.
               (and (or (not literal) (compile-target-fixnum? literal))
                    (loop (or literal (gensym)) (cdr rest) (cons op steps)))))))))

(def (emit-arithmetic-fold id operands steps (entry :- arithmetic-entry))
  (def (fold left rest steps)
    (let (call ['%#call ['%#ref (car steps)] left (car rest)])
      (cond
       ((null? (cdr steps)) call)
       ((eq? (car steps) entry.direct) (fold call (cdr rest) (cdr steps)))
       (else
        (let* ((value (generate-runtime-temporary)) (ref ['%#ref value]))
          ['%#let-values [[[value] call]]
           ['%#if ref (fold ref (cdr rest) (cdr steps)) ['%#quote #f]]])))))
  (if (and (null? (cdr steps)) (eq? (car steps) entry.direct))
    ['%#call ['%#ref entry.direct] operands ...]
    ;; Evaluate the original arguments before folding. A failed prefix takes
    ;; one shared fallback, using those values even if a later operand mutated
    ;; a binding. The emitted code grows linearly with the operand count.
    (let* ((ids (map (lambda (_) (generate-runtime-temporary)) operands))
           (refs (map (lambda (id) ['%#ref id]) ids))
           (fast (fold (car refs) (cdr refs) steps)))
      ['%#let-values (map (lambda (id expr) [[id] expr]) ids operands)
       (if (memq entry.guarded steps)
         (let* ((value (generate-runtime-temporary)) (ref ['%#ref value]))
           ['%#let-values [[[value] fast]]
            ['%#if ref ref ['%#call ['%#ref id] refs ...]]])
         fast)])))

(def (select-arithmetic self stx id args entries asserted domain-of use)
  (alet* ((count (length args))
          (_ (pair? args))
          (domain (domain-of (car args)))
          (entry (find (lambda ((entry :- arithmetic-entry))
                         (and (eq? domain entry.domain)
                              (arithmetic-accepts? entry count)))
                       entries))
          (_ (andmap (lambda (arg) (eq? domain (domain-of arg))) (cdr args))))
    (using (entry :- arithmetic-entry)
      (if entry.obligation
        ;; A checked variant can still raise on overflow despite its result type.
        (alet (steps (arithmetic-fold-steps self stx entry args
                       (and (eq? (proof-operator id) entry.operator) asserted)))
          (use entry steps))
        (use entry #f)))))

;; A guarded fold can still fall back to a wider result.
(def (arithmetic-result-domain (entry :- arithmetic-entry) steps)
  (if (and steps (memq entry.guarded steps)) 'guarded entry.result))

;; Share the lowering proof with source verification. Never use the
;; declared result of the enclosing procedure as evidence for the proof.
(def (arithmetic-result-refiner pass)
  (and pass
       (let ((calls (arithmetic-table-calls (::arithmetic-table pass)))
             (classes (optimizer-info-nominal-types (current-compile-optimizer-info))))
         (lambda (stx id args declared)
           (alet* ((entries (hash-get calls (identifier-symbol id)))
                   (domain (arithmetic-class declared))
                   (_ (not (eq? domain (arithmetic-entry-result (car entries)))))
                   (_ (proof-operator id))
                   (result (select-arithmetic pass stx id args entries #f
                             (cut arithmetic-domain pass <>) arithmetic-result-domain)))
             (and (not (eq? result 'guarded)) (hash-get classes result)))))))

(def (lower-arithmetic self stx id args entries asserted)
  (let (args (map (cut compile-e self <>) args))
    (xform-wrap-source
     (or (select-arithmetic self stx id args entries asserted (cut arithmetic-domain self <>)
           (lambda ((entry :- arithmetic-entry) steps)
             (if steps (emit-arithmetic-fold id args steps entry)
               ['%#call ['%#ref entry.direct] args ...])))
         ['%#call ['%#ref id] args ...])
     stx)))

;; A guarded operation can fall back to generic arithmetic. Only a wholly
;; direct lowering supplies an additional result-domain proof on a back edge.
(def (arithmetic-source-domain (self :- ::arithmetic) expr asserted)
  (let (domain
        (ast-case expr (%#call %#ref)
          ((%#call (%#ref id) . args)
           (alet (entries (hash-get (arithmetic-table-calls self.table) (proof-operator #'id)))
             (select-arithmetic self expr #'id #'args entries asserted
               (cut arithmetic-source-domain self <> #f) arithmetic-result-domain)))
          (_ #f)))
    ;; A guarded step inherits the source result on normal return. For
    ;; example, fx+ can raise but cannot feed a bignum back into the loop.
    (if (or (not domain) (eq? domain 'guarded))
      (arithmetic-domain self expr)
      domain)))

(def (arithmetic-expression (self :- ::arithmetic) stx asserted)
  (ast-case stx (%#call %#ref)
    ((%#call (%#ref id) arg ...)
     (alet (entries (hash-get (arithmetic-table-calls self.table) (proof-operator #'id)))
       (lower-arithmetic self stx #'id #'(arg ...) entries asserted)))
    (_ #f)))

;; Pass an asserted result domain to the lowering of the immediate call. An
;; assertion about the result says nothing about intermediate expressions.
(def (arithmetic-annotation% (self :- ::arithmetic) stx)
  (ast-case stx (@type %#call %#ref)
    ((_ (@type t) (%#call (%#ref id) arg ...))
     (let (entries (hash-get (arithmetic-table-calls self.table) (proof-operator #'id)))
       (if entries
         (let* ((asserted (arithmetic-class (basic-expression-type-annotation-typedecl stx #'(@type t))))
                (value (lower-arithmetic self (stx-list-ref stx 2) #'id #'(arg ...) entries asserted)))
           (xform-wrap-source ['%#begin-annotation #'(@type t) value] stx))
         (xform-begin-annotation% self stx))))
    (_ (xform-begin-annotation% self stx))))

(def (loop-for (self :- ::arithmetic) id)
  (and (pair? self.loops)
       (find (lambda (loop) (compile-free-identifier=? (arithmetic-loop-id loop) id)) self.loops)))

(def (arithmetic-loop-args self args assertions)
  (map (lambda (arg asserted)
         (or (and asserted (arithmetic-expression self arg asserted))
             (compile-e self arg)))
       args assertions))

(def (asserted-formal-domain id)
  (alet* ((binding (compile-resolve-identifier id))
          (_ (pgetq asserted-input: (binding-properties binding)))
          (type (runtime-binding-type binding)))
    (arithmetic-class (optimizer-admit-type id type))))

(def (arithmetic-loop-facts stx formals candidates facts)
  (foldl (lambda (id type facts)
           (if type (observe [type (identifier-symbol id)] stx facts) facts))
         facts formals candidates))

(def (arithmetic-constant (self :- ::arithmetic) term)
  (cond
   ((exact-integer? term) term)
   ((and (symbol? term) self.sources)
    (alet (rhs (hash-get self.sources term))
      (ast-case rhs (%#quote)
        ((%#quote v) (and (exact-integer? (stx-e #'v)) (stx-e #'v)))
        (_ #f))))
   (else #f)))

;; Unwrap leading checked-input aliases introduced by typed loop formals so
;; equality-exit induction sees the counter name used in the loop body.
(def (loop-counter-aliases formals body)
  (def aliases (make-hash-table-eq))
  (for-each (lambda (id) (hash-put! aliases (identifier-symbol id) (identifier-symbol id))) formals)
  (let walk ((expr body))
    (ast-case expr (%#let-values %#begin-annotation)
      ((%#begin-annotation _ inner) (walk #'inner))
      ((%#let-values ((hd rhs) ...) inner)
       (for-each
        (lambda (hd rhs)
          (ast-case hd ()
            ((id)
             (when (and (identifier? #'id) (not (mutable-binding? #'id)))
               (alet* ((src (proof-result-reference rhs))
                       (orig (hash-get aliases src)))
                 (hash-put! aliases (identifier-symbol #'id) orig))))
            (_ (void))))
        #'(hd ...) #'(rhs ...))
       (walk #'inner))
      (_ (void))))
  aliases)

;; An immutable unit-increment counter starting at fixnum s whose every back
;; edge requires (= i k) to be false for the same fixnum constant k >= s
;; satisfies s <= i <= k at loop entry. The false branch of (= i k) refines
;; (at-most i k) to (less i k), while the exit branch retains only i <= k.
(def (eq-exit-loop-bounds (self :- ::arithmetic) stx formals init edges body)
  ;; Untyped loops usually refer to the formal directly. Only inspect
  ;; leading bindings if a step or guard refers to a possible alias.
  (def aliases #f)
  (def (same-counter? i x)
    (or (eq? x i)
        (and (symbol? x)
             (begin
               (unless aliases (set! aliases (loop-counter-aliases formals body)))
               (eq? (hash-get aliases x) i)))))
  (def (unit-increment? i arg)
    (match (proof-call arg)
      ([op x y]
       (and (memq op (arithmetic-table-sums self.table))
            (or (and (eqv? y 1) (same-counter? i x))
                (and (eqv? x 1) (same-counter? i y)))))
      (else #f)))
  (def (eq-guard-bound i edge-facts)
    (ormap
     (lambda (p)
       (match (inference-proof-goal p)
         (['false op a b]
          (and (memq op (arithmetic-table-equalities self.table))
               (cond
                ((same-counter? i a) (cons a b))
                ((same-counter? i b) (cons b a))
                (else #f))))
         (else #f)))
     edge-facts))
  (and (pair? edges)
       (andmap (lambda (e) (= (length (car e)) (length formals))) edges)
       (foldl
        (lambda (formal seed idx extra)
          (let* ((s (and (proof-reference formal) (arithmetic-constant self (proof-operand seed))))
                 (i (identifier-symbol formal)))
            (if (and s (compile-target-fixnum? s)
                     (andmap (lambda (e) (unit-increment? i (list-ref (car e) idx))) edges))
              (let (matches
                    (map (lambda (e)
                           (alet* ((pair (eq-guard-bound i (cdr e)))
                                   (kv (arithmetic-constant self (cdr pair))))
                             (and (compile-target-fixnum? kv) (<= s kv)
                                  (list (car pair) (cdr pair) kv))))
                         edges))
                (if (and (andmap identity matches)
                         (let (kv0 (caddr (car matches)))
                           (andmap (lambda (m) (= (caddr m) kv0)) (cdr matches))))
                  (foldl (lambda (m acc)
                           (observe ['at-most (car m) (cadr m)] stx
                             (observe ['fixnum (cadr m)] stx acc)))
                         extra matches)
                  extra))
              extra)))
        [] formals init (iota (length formals)))))

;; Collect once, then retry only the edge operands whose hypotheses survive.
;; Nested loops are ordinary syntax during collection. Their own inference and
;; code generation run when the final transform reaches them.
(def (infer-arithmetic-loop-facts (self :- ::arithmetic) stx id formals assertions init body)
  (let ((initial (map (lambda (id arg) (and (proof-reference id) (arithmetic-domain self arg)))
                      formals init))
        (edges []))
    (def (record args tests)
      (let (facts (foldl (lambda (entry facts)
                           (if (car entry)
                             (arithmetic-true-facts self (cdr entry) facts)
                             (arithmetic-false-facts self (cdr entry) facts)))
                         [] tests))
        (set! edges (cons (cons args facts) edges))))
    (if (or (not (ormap identity initial))
            (find-loop-uses body id: id record: record))
      self.facts
      (let* ((related (and (pair? (cdr formals)) (not (ormap mutable-binding? formals))
                           (loop-index-relations formals init (map car edges) (arithmetic-table-sums self.table)
                             proof-operand proof-call)))
             (eq-bounds (eq-exit-loop-bounds self stx formals init edges body))
             (entry (if related (append related self.facts) self.facts))
             (entry (if (pair? eq-bounds) (append eq-bounds entry) entry)))
        (let retry ((candidates initial))
          (let* ((facts (arithmetic-loop-facts stx formals candidates entry))
                 (kept (foldl
                        (lambda (edge kept)
                          (let (at-edge (struct-copy self) :- ::arithmetic)
                            (set! at-edge.facts (append (cdr edge) facts))
                            (if (= (length (car edge)) (length formals))
                              (map (lambda (type arg asserted)
                                     (and type (eq? type (arithmetic-source-domain at-edge arg asserted)) type))
                                   kept (car edge) assertions)
                              (map (lambda (_) #f) kept))))
                        candidates edges)))
            (cond ((equal? candidates kept)
                   ;; Only the fixed point holds at every entry. Share these
                   ;; types with call optimization so the loop's own entry
                   ;; checks can use the same proof as its arithmetic.
                   (let (classes (optimizer-info-nominal-types (current-compile-optimizer-info)))
                     (for-each
                      (lambda (formal domain)
                        (alet (type (and domain (hash-get classes domain)))
                          (optimizer-declare-type! (identifier-symbol formal) type #t)))
                      formals kept))
                   facts)
                  ((ormap identity kept) (retry kept))
                  (else entry))))))))

(def (arithmetic-named-let (self :- ::arithmetic) stx operator lambda-expr id formals body init)
  (let* ((assertions (map asserted-formal-domain formals))
         (init (arithmetic-loop-args self init assertions))
         (inner (struct-copy self) :- ::arithmetic))
    (parameterize ((current-compile-local-env (xform-let-locals (cons id formals))))
      (set! inner.facts (infer-arithmetic-loop-facts self stx id formals assertions init body))
      (set! inner.loops (cons (make-arithmetic-loop id assertions) self.loops))
      (let* ((proc (xform-wrap-source ['%#lambda formals (compile-e inner body)] lambda-expr))
             (entry (xform-wrap-source ['%#letrec-values [[[id] proc]] ['%#ref id]] operator)))
        (xform-wrap-source ['%#call entry init ...] stx)))))

;; At a named let, establish the loop's numeric invariants. At a recursive call,
;; apply each formal's assertion to the corresponding next value. Ordinary calls
;; use the operator table.
(def (arithmetic-call% self stx)
  (ast-case stx (%#ref %#letrec-values %#lambda)
    ((_ (%#letrec-values (((id) (%#lambda (formal ...) body))) (%#ref entry)) init ...)
     (and (compile-free-identifier=? #'id #'entry) (not (mutable-binding? #'id))
          (andmap identifier? #'(formal ...)) (= (length #'(formal ...)) (length #'(init ...))))
     (arithmetic-named-let self stx (stx-list-ref stx 1) #'(%#lambda (formal ...) body)
                           #'id #'(formal ...) #'body #'(init ...)))
    ((_ (%#ref id) arg ...)
     (cond
      ((loop-for self #'id)
       => (lambda (loop)
            (let (assertions (arithmetic-loop-assertions loop))
              (if (= (length assertions) (length #'(arg ...)))
                (xform-wrap-source ['%#call #'(%#ref id) (arithmetic-loop-args self #'(arg ...) assertions) ...] stx)
                (xform-operands self stx)))))
      ((arithmetic-expression self stx #f))
      (else (xform-operands self stx))))
    (_ (xform-operands self stx))))
