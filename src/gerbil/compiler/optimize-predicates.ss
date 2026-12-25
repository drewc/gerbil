;;; Infer effects and predicate summaries from source bindings.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-key? hash-put! hash-ref hash-remove! hash-update!)
        "../expander" "base" "method" "inference" "optimize-base"
        "optimize-flow" "optimize-top" "optimize-xform")
(export collect-source-bindings infer-predicate-summaries! binding-proof-declarations
        register-higher-order-summary!
        load-predicate-summary! entry-predicate-application matching-entry-predicates? binding-predicate-class
        proof-reference proof-result-reference proof-operator proof-operand proof-call observe apply-predicate-conjuncts
        proof-effect proof-effect-name proof-effect-relations annotation-effects procedure-has-effect?
        apply-mentions-effect infer-proof-effects! invalidate-proof-facts family-writer? shape-affected?
        proof-alias intersect-proof-paths proof-value-operations instantiate-predicate
        apply-result-predicate make-nominal-predicate-lookup)

;; Each invalidation policy names an effect and the observed relations it can
;; invalidate. Only effects used by proof rules need cross-module propagation.
(defstruct proof-effect
  ((name       : :symbol)
   (relations  :- (List :symbol))
   (procedures : HashTable))
  final: #t)

(def (annotation-effects ann)
  (ast-case ann (@effect)
    ((@effect e ...) (map stx-e #'(e ...)))
    (_ [])))

(def (procedure-has-effect? (policy :- proof-effect) name)
  (or (hash-get policy.procedures name)
      (let (decl (optimizer-lookup-type name))
        (and (!procedure? decl)
             (!procedure-signature decl)
             (memq policy.name (or (!signature-effect (!procedure-signature decl)) []))
             #t))))

;; A cast of an existing interface instance is the identity. As in
;; optimize-interface-cast, only evaluation of its operands can have effects.
(def (effect-call-operands stx)
  (ast-case stx (%#ref)
    ;; Testing the procedure does not execute its body.
    ((_ (%#ref op) (%#ref _)) (eq? (proof-operator #'op) 'procedure?) [])
    ((_ (%#ref op) descriptor object)
     (let (target (case (identifier-symbol #'op)
                     ((cast) (interface-cast-target stx #'descriptor))
                     ((cast-to __cast-to) (cast-to-target #'descriptor))
                     (else #f)))
       (if (and target (!type-subtype? (apply-basic-expression-type #'object) target))
         #'(descriptor object)
         (stx-cdr stx))))
    (_ (stx-cdr stx))))

;; Search for an effect relevant to one invalidation policy. Stop at the first
;; positive answer, since a single occurrence can invalidate the incoming
;; observation.
(defcompile-method (apply-mentions-effect policy: policy)
  (::mentions-effect ::find-code)
  ((policy : proof-effect))
  final:
  (%#call             mentions-effect-call%)
  (%#ref              mentions-effect-ref%)
  (%#begin-annotation mentions-effect-annotation%))

;; Search the parts that can contribute effects. An identity adaptation, for
;; example, only evaluates its operands.
(def (mentions-effect-call% self stx)
  (ormap (cut compile-e self <>) (effect-call-operands stx)))

;; Consult the policy for the referenced procedure's binding ID. Imported and
;; locally inferred effects share this lookup.
(def (mentions-effect-ref% (self :- ::mentions-effect) stx)
  (ast-case stx ()
    ((_ id) (procedure-has-effect? self.policy (identifier-symbol #'id)))))

;; An explicit pure annotation closes the search. Otherwise inspect declared
;; effects as well as the enclosed implementation.
(def (mentions-effect-annotation% (self :- ::mentions-effect) stx)
  (ast-case stx (@effect pure)
    ((_ (@effect pure) _) #f)
    ((_ ann body)
     (or (memq (proof-effect-name self.policy) (annotation-effects #'ann))
         (compile-e self #'body)))))

;; Raw SSXI stores an inferred effect once per binding, even for O0 providers.
(def (binding-effect-declarations (rules : HashTable) name)
  (filter-map
   (lambda (rule)
     (let (head (cadr rule))
       (and (eq? (cadr head) name) ['declare-inference-rule name head])))
   (hash-ref rules 'procedure-effect [])))

;; Keep the actual arguments on direct edges so a callee's write can be
;; projected back onto the caller's parameters. A bare reference has no
;; argument correspondence.
(defcompile-method (apply-effect-dependencies refer: refer note: note)
  (::effect-dependencies ::walk-expression)
  ((refer : (Fn (:symbol :t) :t))
   (note  : (Fn (:symbol) :t)))
  final:
  (%#call             effect-dependency-call%)
  (%#ref              effect-dependency-ref%)
  (%#begin-annotation effect-dependency-annotation%))

;; Report a direct callee once with its operands. Walk the arguments separately
;; to find dependencies in their evaluation.
(def (effect-dependency-call% (self :- ::effect-dependencies) stx)
  (let (operands (effect-call-operands stx))
    (ast-case stx (%#ref)
      ((_ (%#ref op) . args)
       (eq? operands (stx-cdr stx))
       (begin
         (self.refer (identifier-symbol #'op) #'args)
         (for-each (cut compile-e self <>) #'args)))
      (_ (for-each (cut compile-e self <>) operands)))))

;; Record the dependency without an argument mapping. Passing a procedure as a
;; value does not identify its eventual operands.
(def (effect-dependency-ref% (self :- ::effect-dependencies) stx)
  (ast-case stx ()
    ((_ id) (self.refer (identifier-symbol #'id) #f))))

;; Record declared effects and continue into the body unless an explicit purity
;; declaration closes the dependency search.
(def (effect-dependency-annotation% (self :- ::effect-dependencies) stx)
  (ast-case stx (@effect pure)
    ((_ (@effect pure) _) (void))
    ((_ ann body)
     (begin
       (for-each self.note (annotation-effects #'ann))
       (compile-e self #'body)))))

(def (apply-binding-effect-dependencies name rhs
                                        refer: (refer : (Fn (:symbol :t) :t))
                                        note:  (note  : (Fn (:symbol) :t)))
  ;; The enclosing body already accounts for evaluating the initializer.
  ;; Only a callable result can pass effects on to a use of the binding.
  (def (collect expr)
    (ast-case expr (%#begin %#if)
      ((%#begin first . rest) (collect (last #'(first . rest))))
      ((%#if _ K E) (begin (collect #'K) (collect #'E)))
      ((form _ body)
       (memq (stx-e #'form) '(%#let-values %#letrec-values %#letrec*-values))
       (collect #'body))
      ;; Once we reach a procedure, its entire body contributes effects.
      (_ (apply-effect-dependencies expr refer: refer note: note))))
  (let* ((decl (apply-basic-expression-top-level-type rhs))
         (type (optimizer-lookup-type name))
         ;; #f cannot carry an invocation effect.
         (base (if (!nullable? type) (!nullable-base type) type)))
    (unless (or (!class-meta? decl) (!interface? decl)
                (and (!class? base) (!type-disjoint? base (optimizer-lookup-class 'procedure::t)))
                (and (!procedure? decl)
                     (!procedure-signature decl)
                     (memq 'pure (or (!signature-effect (!procedure-signature decl)) []))))
      (collect rhs))))

;; A write has either a set of formal positions or an unknown target (#t).
;; An empty set denotes internal state. It never establishes purity.
(def (write-origins rhs args positions inputs)
  (def seen [])
  (def result [])
  (def (visit expr)
    (ast-case expr (%#quote %#ref %#call %#begin-annotation %#if)
      ((%#quote _) (void))
      ((%#begin-annotation _ body) (visit #'body))
      ((%#if _ yes no) (begin (visit #'yes) (visit #'no)))
      ((%#ref id)
       (let (binding (compile-resolve-identifier #'id))
         (unless (memq binding seen)
           (set! seen (cons binding seen))
           (cond
            ((hash-get inputs binding) => (cut for-each visit <>))
            ((module-binding? binding) (void))
            (else
             (let find ((rest formals) (i 0))
               (cond
                ((not (pair? rest)) (set! result #t))
                ((and (identifier? (car rest)) (compile-free-identifier=? #'id (car rest)))
                 (unless (eq? result #t) (set! result (cons i result))))
                (else (find (cdr rest) (fx1+ i))))))))))
      ((%#call (%#ref op) . operands)
       (let (name (identifier-symbol #'op))
         (cond
          ((structural-rule name 'storage)
           => (lambda (rule)
                (unless (eq? (car rule) 'new)
                  (visit-argument #'operands (car rule)))))
          ;; Writes through an object's slots affect its internal state.
          ((!accessor? (optimizer-resolve-type name)) (void))
          (else (set! result #t)))))
      (_ (set! result #t))))
  (def (visit-argument operands i)
    (if (and operands (< i (length operands)))
      (visit (list-ref operands i))
      (set! result #t)))
  (def formals
    (ast-case rhs (%#lambda)
      ((%#lambda (formal ...) _) #'(formal ...))
      (_ [])))
  (for-each (cut visit-argument args <>) positions)
  result)

(def (propagate-proof-effects! stx active inputs)
  (let ((dependents (make-hash-table-eq)) (pending []))
    (def (learn! name policy positions)
      (let* ((known (proof-effect-procedures policy))
             (old (hash-get known name)))
        ;; Stateful is the default. Only mutations visible to callers need
        ;; an invalidation rule. Purity requires a separate declaration.
        (unless (or (eq? old #t) (null? positions)
                    (and old (pair? positions) (andmap (cut memq <> old) positions))
                    (memq (proof-effect-name policy) (or (structural-rule name 'local-effects) [])))
          (hash-put! known name
            (if (or (eq? positions #t) (not old)) positions
              (foldl (lambda (i r) (if (memq i r) r (cons i r))) old positions)))
          (set! pending (cons (cons name policy) pending)))))
    (def (transfer! edge policy positions)
      (with ([name rhs . args] edge)
        (learn! name policy
          (if (and args (pair? positions))
            (write-origins rhs args positions inputs)
            #t))))
    (apply-collect-proof-bindings stx visit:
      (lambda (hd rhs)
        (visit-proof-bindings
         (lambda (name rhs)
           (apply-binding-effect-dependencies name rhs
             refer: (lambda (ref args)
                      (let (edge (cons* name rhs args))
                        (hash-update! dependents ref (cut cons edge <>) [])
                        (for-each (lambda (p)
                                    (alet (positions (procedure-has-effect? p ref))
                                      (transfer! edge p positions)))
                          active)))
             note: (lambda (effect)
                     (for-each (lambda (p)
                                 (when (eq? effect (proof-effect-name p))
                                   (learn! name p #t)))
                       active))))
         hd rhs)))
    (let solve ()
      (unless (null? pending)
        (let (entry (car pending))
          (set! pending (cdr pending))
          (let (positions (hash-get (proof-effect-procedures (cdr entry)) (car entry)))
            (for-each (cut transfer! <> (cdr entry) positions) (hash-ref dependents (car entry) [])))
          (solve))))))

(def (infer-proof-effects! stx (rules : HashTable) inputs)
  (def policies [])
  (for-each
   (lambda (rule)
     (with ([_ name relation] (cadr rule))
       (let (policy (or (agetq name policies)
                        (let (p (make-proof-effect name [] (make-hash-table-eq)))
                          (set! policies (cons (cons name p) policies))
                          p)))
         (set! (proof-effect-relations policy) (cons relation (proof-effect-relations policy))))))
   (hash-ref rules 'invalidates []))
  (for-each
   (lambda (rule)
     (with ([_ binding effect . positions] (cadr rule))
       (alet (policy (agetq effect policies))
         (hash-put! (proof-effect-procedures policy) binding
           (or (and (pair? positions) positions) (structural-rule binding 'writes-argument) #t)))))
   (hash-ref rules 'procedure-effect []))
  (let (policies (map cdr policies))
    ;; Most modules have no source of an effect affecting these observations.
    (let (active (filter (lambda (p) (apply-mentions-effect stx policy: p)) policies))
      (unless (null? active)
        (propagate-proof-effects! stx active inputs)
        (apply-module-proof-definitions stx visit:
          (cut visit-proof-bindings
            (lambda (name _)
              (let (published (binding-effect-declarations rules name))
                (for-each
                 (lambda (p)
                   (alet (positions (hash-get (proof-effect-procedures p) name))
                     (let (head (cons* 'procedure-effect name (proof-effect-name p)
                                  (if (pair? positions) positions [])))
                       (unless (member ['declare-inference-rule name head] published)
                         (inference-add-rule! rules name head [])))))
                 active)))
            <> <>))))
    policies))

;; Computed terms name the mutable relation, if any, they observe.
(def (proof-term-reads? term affected?)
  (match term
    (['value relation _ . args]
     (or (and (symbol? relation) (affected? relation))
         (ormap (cut proof-term-reads? <> affected?) args)))
    (else #f)))

(def (predicate-atom-reads? atom affected?)
  (if (eq? (car atom) either:)
    (ormap (lambda (branch) (ormap (cut predicate-atom-reads? <> affected?) branch)) (cdr atom))
    (ormap (cut proof-term-reads? <> affected?) (cdr atom))))

(def (family-writer? family effect)
  (let (writers (structural-rule family 'traversal-writes))
    (or (not writers) (memq effect writers))))

;; A write can change a nested component as well as the outer container.
;; Families without a writer declaration keep the conservative invalidation.
(def (shape-affected? type effect)
  (cond
   ((!application? type)
    (or (family-writer? (!application-constructor type) effect)
        (ormap (cut shape-affected? <> effect) (!application-arguments type))))
   ((!nullable? type) (shape-affected? (!nullable-base type) effect))
   ((!union? type) (ormap (cut shape-affected? <> effect) (!union-members type)))
   ((!values? type) (ormap (cut shape-affected? <> effect) (!values-components type)))
   (else #f)))

(def (invalidate-proof-facts facts policies occurs?)
  (foldl
   (lambda (policy surviving)
     (def (affected? proof)
       (let* ((relations (proof-effect-relations policy))
              (goal (inference-proof-goal proof)))
         (or (memq (car goal) relations)
             (and (eq? (car goal) 'true)
                  (predicate-atom-reads? (cdr goal) (cut memq <> relations))))))
     (if (and (ormap affected? surviving) (occurs? policy))
       (filter (lambda (p)
                 (or (not (affected? p))
                     (match (inference-proof-goal p)
                       (['product-shape _ type . _] (not (shape-affected? type (proof-effect-name policy))))
                       (else #f))))
         surviving)
       surviving))
   facts policies))

;; Record facts only for operands whose evaluation is a stable reference or a
;; numeric literal. Arbitrary expressions keep their ordinary evaluation order.
(def (proof-reference id)
  (and (not (mutable-binding? id))
       (not (alet (binding (compile-resolve-identifier id))
              (pgetq volatile: (binding-properties binding))))
       (identifier-symbol id)))

;; A native operator can have a proof rule without an expander binding. Its
;; name selects the rule. Using the same identifier as data still requires a
;; stable reference, and a mutable lexical binding never selects a native rule.
(def (proof-operator id)
  (or (proof-reference id)
      (let (name (stx-e id))
        (and (core-extern-symbol? name)
             (not (compile-resolve-identifier id))
             name))))

(def (proof-number n)
  (and (or (exact-integer? n) (flonum? n)) n))

(def (proof-operand stx)
  (ast-case stx (%#ref %#quote)
    ((%#ref id) (proof-reference #'id))
    ((%#quote x) (if (stx-null? #'x) [] (proof-number (stx-e #'x))))
    (_ #f)))

(def (proof-call stx (facts []))
  (ast-case stx (%#call %#ref)
    ((%#call (%#ref op) arg ...)
     (alet (name (proof-operator #'op))
       (let (terms (map proof-operand #'(arg ...)))
         (and (andmap identity terms)
              (cons name
                    (if (not (pair? facts)) terms
                      (map (cut proof-alias <> facts) terms)))))))
    (_ #f)))

(def (observe goal source facts)
  (if (find (lambda (p) (equal? goal (inference-proof-goal p))) facts)
    facts
    (cons (make-inference-proof goal source []) facts)))

(def (proof-alias name facts)
  (or (ormap (lambda (p)
               (match (inference-proof-goal p)
                 (['alias id value] (and (eq? id name) value))
                 (else #f)))
        facts)
      name))

(def (intersect-proof-paths left right)
  (cond
   ((not left) right)
   ((not right) left)
   (else
    (filter (lambda (p)
              (find (lambda (q) (equal? (inference-proof-goal p) (inference-proof-goal q))) right))
      left))))

;; Computed operands retain the relation they read. A shrink can invalidate
;; a comparison involving a length while preserving scalar comparisons.
(def (proof-value-operations (rules : HashTable))
  (let (ops (make-hash-table-eq))
    (for-each (lambda (rule) (hash-put! ops (cadr (cadr rule)) #t))
      (hash-ref rules 'stable-value []))
    (for-each (lambda (rule) (hash-put! ops (cadr (cadr rule)) 'extent))
      (hash-ref rules 'indexed-length []))
    ops))

;; Bound arguments may only stand for a reference or a numeric literal.
;; Computed predicate operands additionally admit the declared value operations.
(defcompile-method (apply-predicate-operand lookup: lookup)
  (::predicate-operand ::false)
  ((lookup : (Fn (:symbol) :t)))
  (%#ref              predicate-operand-ref%)
  (%#quote            predicate-operand-quote%)
  (%#begin-annotation apply-begin-annotation%))

;; Resolve a stable reference in the summary's environment. A formal becomes a
;; positional argument term independent of its local spelling.
(def (predicate-operand-ref% (self :- ::predicate-operand) stx)
  (ast-case stx ()
    ((_ id)
     (alet (name (proof-reference #'id))
       (self.lookup name)))))

;; Keep numeric values and explicitly tagged boolean or symbolic literals. The
;; tag distinguishes literal data from variable names in a rule.
(def (predicate-operand-quote% self stx)
  (ast-case stx ()
    ((_ x)
     (let (v (stx-e #'x))
       (or (proof-number v) (and (or (boolean? v) (symbol? v)) ['literal v]))))))

;; Extend simple operand recognition with declared computations. For example, a
;; comparison can depend on the observed length of an argument.
(defcompile-method (apply-predicate-term lookup: lookup operations: operations)
  (::predicate-term ::predicate-operand)
  ((operations :? HashTable))
  final:
  (%#call             predicate-term-call%)
  (%#begin-annotation predicate-term-annotation%))

;; Build a value term only if the operation is declared and every operand is
;; representable. Include its relation so later effects can invalidate it.
(def (predicate-term-call% (self :- ::predicate-term) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref op) arg ...)
     (alet* ((name (proof-operator #'op))
             (operations self.operations)
             (relation (hash-get operations name)))
       (let (args (map (cut compile-e self <>) #'(arg ...)))
         (and (andmap identity args) ['value relation name args ...]))))
    (_ #f)))

;; Under an annotation, fall back to simple operand recognition. Do not treat an
;; arbitrary wrapped computation as a declared operation.
(def (predicate-term-annotation% (self :- ::predicate-term) stx)
  (ast-case stx ()
    ((_ _ body) (apply-predicate-operand #'body lookup: self.lookup))))

;; Extract facts that all hold when the predicate succeeds. Failure to summarize
;; a subexpression must leave its runtime behavior intact.
(defcompile-method (apply-predicate-conjuncts call-atoms: call-atoms operations: operations lookup: lookup)
  (::predicate-conjuncts ::false)
  ((call-atoms : (Fn (List) (Maybe List)))
   (operations :? HashTable)
   (lookup     : (Fn (:symbol) :t)))
  final:
  (%#begin-annotation apply-begin-annotation%)
  (%#let-values       predicate-conjuncts-let%)
  (%#call             predicate-conjuncts-call%)
  (%#if               predicate-conjuncts-if%))

;; Dropping an unused argument that performs a check or an effect would
;; change whether the predicate can return. Bind only trivial operands.
(def (predicate-conjuncts-bind (self :- ::predicate-conjuncts) ids args body)
  (cond
   ((not (and (stx-list? ids) (= (stx-length ids) (length args)))) #f)
   ((null? args) (compile-e self body))
   (else
    (let* ((outer self.lookup)
           (values (map (cut apply-predicate-operand <> lookup: outer) args)))
      (and (andmap identity values)
           (let (bindings (map cons (stx-map identifier-symbol ids) values))
             (apply-predicate-conjuncts body call-atoms: self.call-atoms operations: self.operations
               lookup: (lambda (name)
                         (cond ((assq name bindings) => cdr)
                               (else (outer name)))))))))))

(def (predicate-disjunction (self :- ::predicate-conjuncts) left right)
  ;; Preserve the compact unary form used for narrowing on the false edge.
  (def (unary expr)
    (ast-case expr (%#call %#ref)
      ((%#call (%#ref op) (%#ref x))
       (alet* ((name (proof-operator #'op))
               (term (apply-predicate-operand #'(%#ref x) lookup: self.lookup)))
         (cons name term)))
      (_ #f)))
  (let ((p (unary left)) (q (unary right)))
    (if (and p q (equal? (cdr p) (cdr q)))
      (self.call-atoms [any-of: (car p) (car q) (cdr p)])
      (alet* ((lhs (compile-e self left)) (rhs (compile-e self right)))
        (self.call-atoms [either: lhs rhs])))))

(def (predicate-let-result self id value body)
  (ast-case body (%#ref %#if %#call %#begin-annotation @contract-violation)
    ((%#ref result)
     (and (compile-free-identifier=? id #'result) (compile-e self value)))
    ((%#if test (%#ref pass) fail)
     (and (compile-free-identifier=? id #'pass)
          (ast-case #'test (%#ref %#call)
            ((%#ref tmp)
             (and (compile-free-identifier=? id #'tmp) (predicate-disjunction self value #'fail)))
            ((%#call (%#ref pred) (%#ref arg))
             ;; An inlined predicate can still carry its result check at this pass.
             (and (compile-free-identifier=? id #'arg) (eq? (proof-operator #'pred) 'boolean?)
                  (ast-case #'fail (%#begin-annotation @contract-violation)
                    ((%#begin-annotation (@contract-violation . _) _) #t)
                    (_ #f))
                  (alet (type (apply-basic-expression-type value))
                    (and (!class? type) (!type-subtype? type (optimizer-resolve-class body 'boolean::t))
                         (compile-e self value)))))
            (_ #f))))
    (_ #f)))

;; Recognize a saved predicate result or extend the operand environment with
;; trivial parallel bindings before analyzing the body.
(def (predicate-conjuncts-let% (self :- ::predicate-conjuncts) stx)
  (ast-case stx ()
    ((_ (((id) val) ...) body)
     (or (and (fx= (length #'(id ...)) 1)
              (predicate-let-result self (car #'(id ...)) (car #'(val ...)) #'body))
         (predicate-conjuncts-bind self #'(id ...) #'(val ...) #'body)))
    (_ #f)))

;; Bind an immediately applied lambda like a let. For a named predicate,
;; translate its arguments to terms before asking for its implications.
(def (predicate-conjuncts-call% (self :- ::predicate-conjuncts) stx)
  (ast-case stx (%#lambda %#ref)
    ((_ (%#lambda ids body) arg ...)
     (predicate-conjuncts-bind self #'ids #'(arg ...) #'body))
    ((_ (%#ref op) arg ...)
     (alet (name (proof-operator #'op))
       (let (args (map (cut apply-predicate-term <> lookup: self.lookup operations: self.operations)
                    #'(arg ...)))
         (and (andmap identity args)
              (self.call-atoms (cons name args))))))
    (_ #f)))

;; In the expansion of and, a true result requires both tests to succeed.
;; Concatenate their facts only when both sides can be summarized.
(def (predicate-conjuncts-if% self stx)
  (ast-case stx (%#quote)
    ((_ lhs rhs (%#quote #f))
     (alet* ((left (compile-e self #'lhs))
             (right (compile-e self #'rhs)))
       (append left right)))
    (_ #f)))

;; Composition can duplicate a term at each wrapper. Bound the serialized
;; size of an arm before making it available for further substitution.
(def (compact-predicate-summary? atoms)
  (let (remaining 128)
    (def (fits? tree)
      (cond
       ((null? tree) #t)
       ((zero? remaining) #f)
       (else
        (set! remaining (fx1- remaining))
        (or (not (pair? tree)) (and (fits? (car tree)) (fits? (cdr tree)))))))
    (fits? atoms)))

(def (instantiate-predicate arms args)
  (def (substitute term)
    (match term
      (['arg n] (list-ref args n))
      (['value relation op . inputs]
       (let (values (map substitute inputs))
         (and (andmap identity values) ['value relation op values ...])))
      (else term)))
  (def (substitute-atom atom)
    (match atom
      ([(? (cut eq? <> either:)) left right]
       (let ((lhs (map substitute-atom left)) (rhs (map substitute-atom right)))
         (and (andmap identity lhs) (andmap identity rhs) [either: lhs rhs])))
      (else
       (let (values (map substitute (cdr atom)))
         (and (andmap identity values) (cons (car atom) values))))))
  (alet (arm (find (cut proof-arm-accepts? <> (length args)) arms))
    (alet (atoms (proof-arm-atoms arm))
      (filter-map substitute-atom atoms))))

;; A declared predicate constructor applied to fixed nominal predicates denotes
;; the same entry contract in both modules. This comparison does not publish a
;; reusable fact about the contents of a mutable container.
(def (entry-predicate-application op args)
  (alet* ((name (fixed-predicate-name op))
          (rules (optimizer-info-inference-rules (current-compile-optimizer-info)))
          (_ (eq? (inference-answer-status
                    (inference-query rules [] ['predicate-constructor name (length args)]))
                  'proven)))
    (let (predicates (map fixed-predicate-name args))
      (and (andmap (lambda (id) (and id (nominal-predicate-class id))) predicates)
           (cons name predicates)))))

;; Compare the stable checks of two entries on corresponding arguments.
;; The caller checked a wrapper, but the method receives its raw object.
;; Keep those terms distinct even when the argument names happen to match.
(def (matching-entry-predicates? offered accepted)
  (def summaries (optimizer-info-predicates (current-compile-optimizer-info)))
  (def (atoms helper args)
    (alet (arms (hash-get summaries (identifier-symbol helper)))
      (instantiate-predicate arms args)))
  (def (implies? provided required)
    (and (pair? provided) (pair? required)
         (or (equal? provided required)
             (let ((rules (optimizer-info-inference-rules (current-compile-optimizer-info)))
                   (facts (map (lambda (atom) (make-inference-proof (cons 'true atom) 'interface []))
                               provided)))
               (andmap (lambda (atom)
                         (or (member atom provided)
                             (eq? (inference-answer-status
                                   (inference-query rules facts (cons 'satisfies atom)))
                                  'proven)))
                 required)))))
  (and offered accepted (= (length offered) (length accepted))
       (let loop ((left offered) (right accepted) (prefix []) (n 0))
         (if (null? left) #t
           (with (([key1 pred1 . constructor1] (car left)) ([key2 pred2 . constructor2] (car right)))
             (and (eq? key1 key2)
                  (cond
                   ((not pred2) #t)
                   ((and pred1 (positive? n))
                    (or (and (pair? constructor1) (car constructor1) (equal? constructor1 constructor2))
                        (let (args (reverse (cons ['arg n] prefix)))
                          (implies? (atoms pred1 (cons 'wrapper args))
                                    (atoms pred2 (cons 'receiver args))))))
                   (else #f))
                  (loop (cdr left) (cdr right)
                    (if (zero? n) prefix (cons ['arg n] prefix)) (fx1+ n))))))))

(def (binding-proof-declarations (rules : HashTable) name)
  (let* ((effects (binding-effect-declarations rules name))
         (summary (hash-get (optimizer-higher-order-summaries) name))
         (proofs (if summary (cons ['declare-higher-order-summary name summary] effects) effects))
         (arms (hash-get (optimizer-info-predicates (current-compile-optimizer-info)) name)))
    (if arms
      (cons ['declare-predicate name
             (map (lambda (arm) (cons (proof-arm-arity arm) (or (proof-arm-atoms arm) []))) arms) ...]
            proofs)
      proofs)))

(def (load-predicate-summary! name clauses)
  (hash-put! (optimizer-info-predicates (current-compile-optimizer-info)) name
    (map (lambda (clause)
           (make-proof-arm (car clause) (and (pair? (cdr clause)) (cdr clause))))
      clauses)))

;; Extract a predicate summary per arity or recover the identity of an aliased
;; predicate. Use argument positions so callers can substitute their own
;; operands.
(defcompile-method (apply-predicate-arms operations: operations)
  (::predicate-arms ::false)
  ((operations : HashTable))
  final:
  (%#ref              proof-result-ref%)
  (%#begin-annotation apply-begin-annotation%)
  (%#lambda           predicate-lambda%)
  (%#case-lambda      predicate-case-lambda%))

(def (predicate-arm (self :- ::predicate-arms) clause)
  (ast-case clause ()
    ((hd body)
     (let bind ((hd #'hd) (index 0) (formals []))
       (if (stx-pair? hd)
         (bind (stx-cdr hd) (fx1+ index)
               (cons (cons (identifier-symbol (stx-car hd)) ['arg index]) formals))
         (make-proof-arm (lambda-form-arity clause)
           (alet (atoms (apply-predicate-conjuncts #'body call-atoms: list operations: self.operations
                          lookup: (cut agetq <> formals)))
             (and (compact-predicate-summary? atoms) atoms))))))))

;; A single lambda contributes one arity and its conjunction of facts.
(def (predicate-lambda% self stx)
  [(predicate-arm self (stx-cdr stx))])

;; Keep arm order and arity boundaries. A caller may only use the summary for
;; the clause it actually invokes.
(def (predicate-case-lambda% self stx)
  (map (cut predicate-arm self <>) (stx-cdr stx)))

;; Identify the value a checked expression returns on its normal path.
;; The caller still evaluates the RHS, including its type check and effects.
(defcompile-method (proof-result-reference)
  (::proof-result-reference ::false) ()
  final:
  (%#ref              proof-result-ref%)
  (%#begin            apply-last-begin%)
  (%#begin-annotation apply-begin-annotation%)
  (%#let-values       proof-result-let%)
  (%#if               proof-result-if%))

;; Return the stable reference that names the value in proof terms.
(def (proof-result-ref% self stx)
  (ast-case stx ()
    ((_ id) (proof-reference #'id))))

;; Follow a returned temporary back to its producer. A body returning another
;; binding already identifies its own source.
(def (proof-result-let% self stx)
  (ast-case stx ()
    ((_ () body) (compile-e self #'body))
    ((_ (((id) value)) body)
     (alet (result (compile-e self #'body))
       (if (eq? result (identifier-symbol #'id)) (compile-e self #'value) result)))
    (_ #f)))

;; When failure aborts, every normal result comes from the successful arm.
(def (proof-result-if% self stx)
  (ast-case stx ()
    ((_ _ pass fail)
     (and (!abort? (apply-basic-expression-type #'fail)) (compile-e self #'pass)))))

;; Look through a checked identity projection only if its success branch
;; returns the very value checked. Interface adapters may return a new object.
(defcompile-method (apply-result-predicate results: results)
  (::result-predicate ::false)
  ((results : HashTable))
  final:
  (%#begin-annotation result-predicate-annotation%)
  (%#let-values       result-predicate-let%)
  (%#call             result-predicate-call%))

;; Prefer a declared result fact with a stable predicate identity. Otherwise
;; continue the search inside the annotation.
(def (result-predicate-annotation% self stx)
  (ast-case stx (@result-fact)
    ((_ (@result-fact pred) _) (fixed-predicate-name #'pred))
    ((_ _ body) (compile-e self #'body))))

;; Follow a saved value through a guard only when normal return hands back the
;; tested binding unchanged.
(def (result-predicate-let% self stx)
  (ast-case stx (%#ref %#if %#call)
    ((_ (((id) value)) body)
     (or (compile-e self #'body)
         (ast-case #'body (%#ref %#if %#call)
           ((%#ref result)
            (and (compile-free-identifier=? #'id #'result) (compile-e self #'value)))
           ((%#if (%#call (%#ref pred) (%#ref arg)) (%#ref result) fail)
            (and (compile-free-identifier=? #'id #'arg) (compile-free-identifier=? #'id #'result)
                 (!abort? (apply-basic-expression-type #'fail))
                 (let (type (optimizer-lookup-type (identifier-symbol #'pred)))
                   (or (!predicate? type) (!primitive-predicate? type)))
                 (compile-e self #'value)))
           (_ #f))))
    ((_ _ body) (compile-e self #'body))))

;; Look up a postcondition by operator and arity, falling back to the result
;; predicate declared on the binding.
(def (result-predicate-call% (self :- ::result-predicate) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref op) . args)
     (or (agetv (length #'args) (hash-ref self.results (identifier-symbol #'op) []))
         (alet (pred (binding-result-predicate #'op))
           (fixed-predicate-name pred))))
    (_ #f)))

(def (binding-predicate-class id)
  (alet (name (fixed-predicate-name id)) (nominal-predicate-class name)))

;; Project nominal results into the stable predicate vocabulary used by the
;; rules. Aliases and subtypes use the same test as ordinary predicate calls.
(def (make-nominal-predicate-lookup (rules : HashTable))
  (let ((classes
         (filter-map
          (lambda (rule)
            (match rule
              ([_ ['stable-predicate pred] []]
               (alet (klass (nominal-predicate-class pred)) (cons pred klass)))
              (else #f)))
          (hash-ref rules 'stable-predicate [])))
        (cache (make-hash-table-eq)))
    (lambda (expr)
      (let (type (apply-basic-expression-type expr))
        (and (!class? type)
             (or (hash-get cache type)
                 (let (preds (filter-map
                              (lambda (entry) (and (!type-subtype? type (cdr entry)) (car entry)))
                              classes))
                   (hash-put! cache type preds)
                   preds)))))))

;; Collect binding declarations and predicate candidates before type inference.
;; The same traversal reaches local and imported references in every phase.
(defcompile-method (apply-collect-source-bindings visit: visit seen: seen calls: calls writes: writes)
  (::collect-source-bindings ::collect-proof-bindings)
  ((seen   : HashTable)
   (calls  : HashTable)
   (writes : HashTable)
   (loops  []))
  final:
  (%#declare collect-module-pragmas%)
  (%#begin-annotation collect-case-entries%)
  (%#set! collect-source-setq%)
  (%#if collect-source-if%)
  (%#call collect-source-call%)
  (%#ref collect-source-reference%))

;; Only a lexical initializer closes the set of incoming values. A set!
;; on a procedure parameter cannot tell us what the caller supplied.
(def (collect-source-setq% (self :- ::collect-source-bindings) stx)
  (ast-case stx ()
    ((_ id rhs)
     (let (binding (compile-resolve-identifier #'id))
       (collect-declared-type! #'id binding)
       (when (local-binding? binding)
         (hash-update! self.writes binding (cut cons #'rhs <>) [#f]))
       (compile-e self #'rhs)))))

;; An inlined entry check inspects the argument and mentions it again in
;; its diagnostic. Neither is a second use of a known local procedure.
(def (collect-source-if% (self :- ::collect-source-bindings) stx)
  (ast-case stx (%#call %#ref %#begin-annotation @contract-violation)
    ((_ (%#call (%#ref pred) (%#ref id)) yes (%#begin-annotation (@contract-violation . _) _))
     (and (eq? (proof-operator #'pred) 'procedure?) (hash-get self.calls (identifier-symbol #'id)))
     (compile-e self #'yes))
    (_ (apply-operands self stx))))

;; Distinguish a known operator use from a reference passed as data. Record its
;; actual operands and then visit their expressions.
(def (collect-source-call% self stx)
  (ast-case stx (%#ref)
    ((_ (%#ref id) arg ...)
     (begin
       (collect-source-reference% self (stx-list-ref stx 1) #'(arg ...))
       (for-each (cut compile-e self <>) #'(arg ...))))
    (_ (apply-operands self stx))))

;; Admit declaration metadata once, collect incoming values for loop formals and
;; track single-use local procedures. An unaccounted use prevents treating the
;; observed arguments as exhaustive.
(def (collect-source-reference% (self :- ::collect-source-bindings) stx (args #f))
  (ast-case stx ()
    ((_ id)
     (let (binding (compile-resolve-identifier #'id))
       (collect-declared-type! #'id binding)
       ;; A single use can be a direct call or a higher-order argument.
       ;; Any second use disqualifies this binding and its aliases.
       (when (local-binding? binding)
         (alet (formals (agetq binding self.loops))
           ;; A use other than a direct call leaves the inputs open.
           (if (and args (= (length args) (length formals)))
             (for-each (lambda (formal arg)
                         (hash-update! self.writes formal (cut cons arg <>) []))
               formals args)
             (for-each (lambda (formal) (hash-put! self.writes formal [#f])) formals)))
         (alet* ((name (identifier-symbol #'id))
                 (entry (hash-get self.calls name)))
           (if (local-call-use entry)
             (hash-remove! self.calls name)
             (local-call-use-set! entry (or args #t)))))
       (when (module-binding? binding)
         (alet (meta (runtime-binding-type binding))
           (unless (hash-get self.seen meta)
             (hash-put! self.seen meta #t)
             (alet* ((results (method-ref meta ':declared-results))
                     (types (results meta)))
               (for-each (lambda (type)
                           (when (method-ref type ':type-operation-rules)
                             (optimizer-admit-type stx type)))
                         types)))))))))

;; Traversal declarations describe the public call. Its fixed checked and
;; unchecked arms have the same argument layout, even across modules.
(def (register-higher-order-summary! name summary)
  (hash-put! (optimizer-higher-order-summaries) name summary)
  (alet* ((cases (pgetq cases: summary))
          (layout (structural-rule name '(element-arguments traversal-arguments)))
          (rules (optimizer-info-inference-rules (current-compile-optimizer-info))))
    (for-each
     (lambda (entries)
       (when entries
         (for-each (lambda (entry)
                     (inference-add-rule! rules name [entry 'traversal-arguments layout ...] []))
           entries)))
     cases)))

;; A loop supplies inputs at entry and on every back edge. For a rich procedure,
;; record the correspondence between its public arms and their unchecked entries
;; before lifting rearranges the tree.
(def (collect-case-entries% (self :- ::collect-source-bindings) stx)
  (ast-case stx (@case-entries @loop %#call %#letrec-values %#lambda %#ref)
    ((_ @loop (%#call (%#letrec-values (((id) (%#lambda (formal ...) body))) (%#ref entry)) init ...))
     (and (compile-free-identifier=? #'id #'entry) (not (mutable-binding? #'id))
          (andmap identifier? #'(formal ...)))
     (let ((outer self.loops)
           (formals (map compile-resolve-identifier #'(formal ...))))
       (self.visit #'(id) #'(%#lambda (formal ...) body))
       (set! self.loops (cons (cons (compile-resolve-identifier #'id) formals) outer))
       (collect-source-reference% self #'(%#ref entry) #'(init ...))
       (compile-e self #'body)
       (set! self.loops outer)
       (for-each (cut compile-e self <>) #'(init ...))))
    ((_ (@case-entries id entry ...) _)
     (let (binding (compile-resolve-identifier #'id))
       (when (and (module-binding? binding) (not (&runtime-binding-mutable? binding)))
         (let (entries (map (lambda (id)
                              (and (identifier? id)
                                   (alet (raw (binding-unchecked-entry id))
                                     [(identifier-symbol id) (identifier-symbol raw)])))
                            #'(entry ...)))
           (register-higher-order-summary! (identifier-symbol #'id) [cases: entries])))))
    (_ (apply-begin-annotation% self stx))))

;; Track uses of the procedure argument and its immutable lexical aliases. A
;; closure capturing it can outlive the call. Calling it directly cannot.
(defcompile-method (apply-argument-escape aliases: aliases escape: escape invoke: invoke rules: rules)
  (::argument-escape ::walk-expression)
  (aliases escape invoke
   (rules : HashTable))
  final:
  (%#ref argument-escape-ref%)
  (%#call argument-escape-call%)
  (%#call-unchecked argument-escape-call%)
  (%#begin-annotation argument-escape-annotation%)
  (%#let-values argument-escape-let%)
  (%#lambda argument-escape-capture%)
  (%#case-lambda argument-escape-capture%))

(def (argument-alias? (self :- ::argument-escape) expr)
  (ast-case expr (%#ref %#begin-annotation)
    ((%#ref id) (memq (identifier-symbol #'id) self.aliases))
    ((%#begin-annotation _ body) (argument-alias? self #'body))
    (_ #f)))

;; Outside a recognized invocation or alias, a reference can pass the procedure
;; to an unknown consumer.
(def (argument-escape-ref% (self :- ::argument-escape) expr)
  (when (argument-alias? self expr) (self.escape #t)))

;; Search the closure's free uses for any alias of the argument. Capturing it
;; can extend its lifetime beyond this call.
(def (argument-escape-capture% (self :- ::argument-escape) expr)
  (let (refs (make-hash-table-eq))
    (apply-collect-runtime-refs expr table: refs)
    (when (ormap (cut hash-key? refs <>) self.aliases)
      (self.escape #t))))

;; Record the operand types of direct invocations. A declared observer can
;; inspect the procedure without retaining it. For other calls, visit every
;; operand as a possible escape.
(def (argument-escape-call% (self :- ::argument-escape) expr)
  (ast-case expr (%#ref)
    ((_ op arg ...)
     (cond
      ((argument-alias? self #'op)
       (self.invoke (map (lambda (arg)
                           (alet (type (apply-basic-expression-type arg))
                             (optimizer-type-expression type #t)))
                     #'(arg ...)))
       (for-each (cut compile-e self <>) #'(arg ...)))
      ((ast-case #'op (%#ref)
         ((%#ref id)
          (equal? [] (inference-obligations self.rules
                        ['procedure-observer (proof-operator #'id) (length #'(arg ...))])))
         (_ #f))
       (for-each (lambda (arg) (unless (argument-alias? self arg) (compile-e self arg)))
         #'(arg ...)))
      (else (apply-operands self expr))))))

;; An annotated Fn application supplies its invocation domain directly. Still
;; inspect its arguments for independent uses of the procedure.
(def (argument-escape-annotation% (self :- ::argument-escape) expr)
  (ast-case expr (@fn-application %#call)
    ((_ (@fn-application type ...) (%#call op arg ...))
     (argument-alias? self #'op)
     (begin
       (self.invoke (map type-expression->datum #'(type ...)))
       (for-each (cut compile-e self <>) #'(arg ...))))
    (_ (apply-begin-annotation% self expr))))

;; Follow immutable single-name aliases in the body. Analyze all parallel
;; initializers in the original environment before adding those names.
(def (argument-escape-let% (self :- ::argument-escape) expr)
  (ast-case expr ()
    ((_ ((hd rhs) ...) body)
     (let (aliases self.aliases)
       (for-each
        (lambda (hd rhs)
          (ast-case hd ()
            ((id)
             (and (identifier? #'id) (not (mutable-binding? #'id)) (argument-alias? self rhs))
             (set! aliases (cons (identifier-symbol #'id) aliases)))
            (_ (compile-e self rhs))))
        #'(hd ...) #'(rhs ...))
       (set! self.aliases aliases)
       (compile-e self #'body)))))

(def (argument-escapes? id body (rules : HashTable) invoke)
  (or (mutable-binding? id)
      (let/cc escape
        (apply-argument-escape body aliases: [(identifier-symbol id)]
                               escape: escape invoke: invoke rules: rules)
        #f)))

(def (record-argument-escapes! id rhs (rules : HashTable))
  (def name (identifier-symbol id))
  (def (inspect formals body)
    (let ((found? #f) (verified? #t) (escapes []))
      (for-each
       (lambda (id index)
         (alet* ((_ (identifier? id))
                 (binding (compile-resolve-identifier id))
                 (_ (runtime-binding? binding))
                 (meta (runtime-binding-type binding))
                 (get-domain (method-ref meta ':fixed-domain)))
           (set! found? #t)
           (let ((domain (alet (types (get-domain meta))
                           (map (cut optimizer-meta-type-expression id <>) types)))
                 (checked? #t))
             (if (argument-escapes? id body rules
                   (lambda (actual)
                     (unless (and actual domain (equal? actual domain)) (set! checked? #f))))
               (set! escapes (cons index escapes))
               ;; An untyped or low-level invocation cannot vouch for a
               ;; specialized entry. Leave this definition without a summary.
               (unless checked? (set! verified? #f))))))
       formals (iota (length formals)))
      (and found? verified? [escapes: (reverse! escapes)])))
  (hash-remove! (optimizer-higher-order-summaries) name)
  (ast-case rhs (%#lambda)
    ((%#lambda (arg ...) body)
     (alet (summary (inspect #'(arg ...) #'body))
       (hash-put! (optimizer-higher-order-summaries) name summary)))
    (_ (void))))

;; A generated procedure check returns its operand unchanged. Do not follow
;; arbitrary result references here. A user let can also store the value.
(def (local-procedure-source rhs)
  (ast-case rhs (%#lambda %#ref %#begin-annotation %#let-values @type @checked-cast)
    ((%#lambda . _) rhs)
    ((%#ref id) (identifier-symbol #'id))
    ((%#begin-annotation (@type _)
       (%#let-values (((_) (%#begin-annotation (@checked-cast _) (%#ref id)))) _))
     (identifier-symbol #'id))
    (_ #f)))

(def (collect-source-bindings stx (rules : HashTable) (sources :? HashTable := #f)
                             (calls : HashTable := (make-hash-table-eq))
                             (writes : HashTable := (make-hash-table-eq)))
  (def operations (proof-value-operations rules))
  (def candidates (make-hash-table-eq))
  (def (collect! hd rhs)
    (ast-case hd ()
      ((id)
       (identifier? #'id)
       (begin
         (let (binding (compile-resolve-identifier #'id))
           (collect-declared-type! #'id binding)
           (when (local-binding? binding)
             (hash-put! writes binding [rhs]))
           (when (and (local-binding? binding) (not (&runtime-binding-mutable? binding)))
             (alet (source (local-procedure-source rhs))
               (when (or (not (symbol? source)) (hash-get calls source))
                 (hash-put! calls (identifier-symbol #'id) (make-local-call source #f)))))
           (when (and (module-binding? binding) (not (&runtime-binding-mutable? binding)))
             (record-argument-escapes! #'id rhs rules)))
         (unless (mutable-binding? #'id)
           (when sources (hash-put! sources (identifier-symbol #'id) rhs))
           (alet (candidate (apply-predicate-arms rhs operations: operations))
             (when (or (symbol? candidate) (ormap proof-arm-atoms candidate))
               (hash-put! candidates (identifier-symbol #'id) candidate))))))
      (_ (void))))

  (apply-collect-source-bindings stx visit: collect! seen: (make-hash-table-eq) calls: calls writes: writes)
  candidates)

(def (infer-predicate-summaries! stx (rules : HashTable) (candidates : HashTable))
  (def imported (optimizer-info-predicates (current-compile-optimizer-info)))
  (def resolved (make-hash-table-eq))
  (def stable (make-hash-table-eq))
  (def names [])

  (def (stable-status op)
    (or (hash-get stable op)
        (let (status (if (nominal-predicate-class op) 'proven
                       (inference-answer-status (inference-query rules [] ['stable-predicate op]))))
          (hash-put! stable op status)
          status)))

  ;; Keep each consequence once even when wrappers repeat the same predicate.
  (def (resolve-arm arm)
    (def (adjoin atom atoms)
      (if (member atom atoms) atoms (cons atom atoms)))
    (make-proof-arm (proof-arm-arity arm)
      (alet (atoms (proof-arm-atoms arm))
        (let (groups (map call-atoms atoms))
          (and (andmap identity groups)
               (let (resolved (foldr (lambda (group tail) (foldr adjoin tail group)) [] groups))
                 (and (compact-predicate-summary? resolved) resolved)))))))

  ;; Resolve only visible predicate calls. A provisional #f breaks recursive
  ;; dependency cycles without treating a recursive call as evidence.
  (def (summary name)
    (cond
     ((hash-key? resolved name) (hash-get resolved name))
     ((hash-get candidates name)
      => (lambda (candidate)
           (hash-put! resolved name #f)
           ;; An immutable alias inherits the target's complete arm summary.
           (let (result (if (symbol? candidate)
                          (summary candidate)
                          (let (checked (map resolve-arm candidate))
                            (and (ormap proof-arm-atoms checked) checked))))
             (hash-put! resolved name result)
             result)))
     (else (hash-get imported name))))

  (def (call-atoms call)
    (cond
     ((eq? (car call) either:)
      (def (resolve-branch branch)
        (let (groups (map call-atoms branch))
          (and (andmap pair? groups) (foldr append [] groups))))
      (alet* ((lhs (resolve-branch (cadr call))) (rhs (resolve-branch (caddr call))))
        [[either: lhs rhs]]))
     ((eq? (car call) any-of:)
      (with ([_ p q x] call)
        ;; Re-testing a projection after a shrink could produce a different
        ;; answer. Admit only stable alternatives with no such dependencies.
        (def (stable-choice? pred)
          (alet (atoms (call-atoms [pred x]))
            (and (pair? atoms)
                 (not (ormap (cut predicate-atom-reads? <> identity) atoms)))))
        (and (stable-choice? p) (stable-choice? q) [call])))
     ((summary (car call)) => (cut instantiate-predicate <> (cdr call)))
     ((eq? (stable-status (car call)) 'proven) [call])
     (else #f)))

  ;; Learn from source before O1 lifts case-lambda arms into dispatch stubs.
  ;; Keeping the original arm order also preserves an opaque shadowing arm.
  (apply-module-proof-definitions stx visit:
    (cut visit-proof-bindings
      (lambda (name _)
        (hash-remove! imported name)
        (when (hash-key? candidates name)
          (set! names (cons name names))))
      <> <>))
  (for-each
   (lambda (name)
     (alet (arms (summary name))
       (hash-put! imported name arms)))
   names)
  ;; Record the successful user call itself as well as its consequences.
  (lambda (call)
    (alet (atoms (call-atoms call))
      ;; Keep the expanded observations when the wrapper hides a mutable
      ;; dependency. Its bare name and arguments would survive invalidation.
      (if (or (member call atoms)
              (ormap (cut predicate-atom-reads? <> identity) atoms))
        atoms
        (cons call atoms)))))
