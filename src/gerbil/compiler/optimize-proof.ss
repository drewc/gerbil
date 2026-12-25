;;; Track facts across expressions and prove the contracts of indexed operations.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put! hash-ref hash-update! hash-values)
        "../expander" "base" "method" "inference" "optimize-base"
        "optimize-flow" "optimize-loop" "optimize-top" "optimize-xform" "optimize-predicates")
(export #t)

;; Index the trusted operation declarations once per module. Literal folding
;; uses host procedures only for representations understood by this compiler.
(def indexed-literal-folders
  [['vector-length vector? vector-length]
   ['string-length string? string-length]
   ['u8vector-length u8vector? u8vector-length]
   ['s8vector-length s8vector? s8vector-length]
   ['u16vector-length u16vector? u16vector-length]
   ['s16vector-length s16vector? s16vector-length]
   ['u32vector-length u32vector? u32vector-length]
   ['s32vector-length s32vector? s32vector-length]
   ['u64vector-length u64vector? u64vector-length]
   ['s64vector-length s64vector? s64vector-length]
   ['f32vector-length f32vector? f32vector-length]
   ['f64vector-length f64vector? f64vector-length]])

(defstruct indexed-family
  ((length         : :symbol)
   (kind           : :symbol)
   (predicate      :? :symbol)
   (element        :? :symbol)
   (literal-folder :- (Maybe (List :procedure))))
  final: #t)
(defstruct indexed-operation
  ((unchecked : :symbol)
   (family    : indexed-family)
   (setter?   : :boolean))
  final: #t)
(defstruct indexed-operations
  ((calls             : HashTable)
   (lengths           : HashTable)
   (constructors      : HashTable)
   (results           : HashTable)
   (arguments         : HashTable)
   (stores            : HashTable)
   (store-relations   :- (List :symbol))
   (queries           : HashTable)
   (result-operations : HashTable))
  final: #t)

(def (collect-indexed-operations (rules : HashTable))
  (let ((calls (make-hash-table-eq)) (lengths (make-hash-table-eq)) (elements (make-hash-table-eq)))
    (for-each
     (lambda (rule)
       (match rule
         ([_ ['indexed-elements kind pred element] []] (hash-put! elements kind [pred element]))
         (else (void))))
     (hash-ref rules 'indexed-elements []))
    (for-each
     (lambda (rule)
       (match rule
         ([_ ['indexed-length name unchecked kind] []]
          (let (spec (hash-get elements kind))
            (hash-put! lengths name
              (make-indexed-family unchecked kind (and spec (car spec)) (and spec (cadr spec))
                                   (agetq name indexed-literal-folders)))))
         (else (void))))
     (hash-ref rules 'indexed-length []))
    (for-each
     (lambda (rule)
       (match rule
         ([_ ['indexed-operation name unchecked length mode] []]
          (alet (family (hash-get lengths length))
            (when (memq mode '(ref set!))
              (hash-put! calls name (make-indexed-operation unchecked family (eq? mode 'set!))))))
         (else (void))))
     (hash-ref rules 'indexed-operation []))
    (let ((constructors (make-hash-table-eq))
          (results (make-hash-table-eq)) (arguments (make-hash-table-eq))
          (stores (make-hash-table-eq)) (store-relations []) (queries (make-hash-table-eq))
          (result-operations (make-hash-table-eq)))
      (for-each
       (lambda (rule)
         (with ([_ op kind] (cadr rule))
           (hash-put! constructors op kind)))
       (hash-ref rules 'indexed-constructor []))
      (for-each
       (lambda (rule)
         (with ([_ op relation] (cadr rule))
           (hash-put! result-operations op relation)))
       (hash-ref rules 'result-operation []))
      (for-each
       (lambda (rule)
         (with ([_ op relation] (cadr rule))
           (hash-put! queries op relation)))
       (hash-ref rules 'field-query []))
      (for-each
       (lambda (rule)
         (with ([_ op field] (cadr rule))
           ;; A checked primitive establishes the receiver's class on return.
           ;; Its raw entry has no argument contracts.
           (let (klass (alet* ((proc (optimizer-lookup-type op))
                               (_ (!primitive-lambda? proc))
                               (sig (!procedure-signature proc))
                               (args (!signature-arguments sig)))
                         (and (pair? args) (optimizer-lookup-class (car args)))))
             (hash-put! stores op (cons field klass)))
           (unless (memq field store-relations)
             (set! store-relations (cons field store-relations)))))
       (hash-ref rules 'field-store []))
      (for-each
       (lambda (rule)
         (match rule
           ([_ ['result-predicate proc arity pred] []]
            (hash-update! results proc (cut cons (cons arity pred) <>) []))
           (else (void))))
       (hash-ref rules 'result-predicate []))
      (for-each
       (lambda (rule)
         (match rule
           ([_ ['argument-predicate proc arity position pred] []]
            (hash-update! arguments proc (cut cons [arity position pred] <>) []))
           (else (void))))
       (hash-ref rules 'argument-predicate []))
      (make-indexed-operations calls lengths constructors results arguments stores store-relations queries result-operations))))

;; Cheaply screen definitions before building flow graphs. An operator reference
;; or a relevant annotation is enough to warrant the full pass.
(defcompile-method (apply-find-proof-site indexed: indexed)
  (::find-proof-site ::find-code)
  ((indexed : indexed-operations))
  final:
  (%#ref find-indexed-operation-ref%)
  (%#begin-annotation find-proof-annotation%))

;; Element-preserving calls can refine a result even when the caller
;; has no explicit result contract to discharge. Include tuple results
;; and operators with several arity-specific rules.
(def (element-union-operation? name)
  (let (rules (optimizer-info-inference-rules (current-compile-optimizer-info)))
    (ormap (lambda (rule)
             (let (head (cadr rule))
               (and (eq? (cadr head) 'call-result) (memq 'element-union (cddr head)))))
      (hash-ref rules name []))))

;; Consult the operation indexes and structural declarations to recognize both
;; builtin and user-defined proof sites.
(def (find-indexed-operation-ref% (self :- ::find-proof-site) stx)
  (ast-case stx ()
    ((_ id)
     (let ((ops self.indexed) (name (identifier-symbol #'id)))
       ;; Tuple construction needs live operand shapes even in a
       ;; definition with no other checks or projections.
       (or (eq? name 'values)
           (hash-get (indexed-operations-calls ops) name)
           (hash-get (indexed-operations-stores ops) name)
           (hash-get (indexed-operations-arguments ops) name)
           (structural-rule name '(element-arguments traversal-arguments))
           (structural-rule name 'unchecked-entry)
           (structural-rule name 'lookup-entry)
           (structural-rule name 'project-path)
           (element-union-operation? name)
           (hash-get (optimizer-info-component-operations (current-compile-optimizer-info)) name))))))

;; Accept a bare marker or the head of a structured annotation. Continue through
;; unrelated wrappers to find checks underneath.
(def (find-proof-annotation% self stx)
  (ast-case stx ()
    ((_ ann body)
     (let (tag (if (stx-pair? #'ann) (stx-car-e #'ann) (stx-e #'ann)))
       (or (memq tag '(@loop @assume-predicates @result-check @structural-check
                       @component-read @procedure-result @template-argument
                       @template-procedure-result @template-membership))
           (compile-e self #'body))))))

(deftype ProofPath (Maybe (List inference-proof)))

;; Transfer and lowering use the same path state. The lowering pass adds
;; the rewrite methods and inherits these slots.
(defcompile-method #f (::proof-context ::basic-xform-expression ::identity-special-form)
  ((facts              :- ProofPath)
   (refinement         : ::refine-type-info)
   (projections        : HashTable)
   (rules              : HashTable)
   (rewrite?           : :boolean)
   (effects            :- (List proof-effect))
   (split              : (Fn (:t (List inference-proof)) (Values ProofPath ProofPath)))
   (indexed            : indexed-operations)
   ;; Both predicate lookups are internal. A checked Fn result would
   ;; traverse the returned list at every call.
   (predicates         : :procedure)
   (operations         : HashTable)
   (nominal-predicates : :procedure)))

;; Compute facts on normal return from one expression. Here #f means there is no
;; normal successor, while void asks transfer-proofs to use the general result
;; and effect analysis.
(defcompile-method (apply-proof-transfer facts: facts context: context)
  (::proof-transfer ::void)
  (facts
   (context :- ::proof-context))
  final:
  (%#ref              preserve-proof-facts%)
  (%#quote            preserve-proof-facts%)
  (%#lambda           preserve-proof-facts%)
  (%#case-lambda      preserve-proof-facts%)
  (%#if               transfer-proof-branch%)
  (%#let-values       transfer-proof-let%)
  (%#begin-annotation transfer-proof-annotation%)
  (%#call             transfer-proof-call%))

;; Reading a value or creating a closure leaves the incoming facts intact.
;; Creating a closure does not execute its body.
(def (preserve-proof-facts% (self :- ::proof-transfer) stx) self.facts)

;; Store observations are local to the current path. An opaque operation can
;; mutate an alias. Forget these observations without tracking its arguments.
(def (forget-store-facts facts relations)
  (def (affected? proof) (memq (car (inference-proof-goal proof)) relations))
  (if (ormap affected? facts) (filter (lambda (proof) (not (affected? proof))) facts) facts))

(def (before-opaque-operation (context :- ::proof-context) facts)
  (forget-store-facts facts context.indexed.store-relations))

;; Check whether a conjunction guard explicitly requires (pred v).
(def (guard-checks-predicate? test pred v)
  (ast-case test (%#if %#quote %#call %#ref)
    ((%#call (%#ref op) arg)
     (and (eq? (proof-operator #'op) pred)
          (eq? (proof-operand #'arg) v)))
    ((%#if lhs rhs (%#quote #f))
     (or (guard-checks-predicate? #'lhs pred v)
         (guard-checks-predicate? #'rhs pred v)))
    (_ #f)))

;; When a conditional occurs inside an opaque expression, discard observations
;; threatened by either arm. For a lowered residual indexed-setter guard on the
;; same receiver, both arms establish mutability on normal return; only publish
;; the receiver's kind when both arms have evidence of that kind.
(def (transfer-proof-branch% (self :- ::proof-transfer) expr)
  (def context self.context)
  (def after
    (invalidate-proof-facts (before-opaque-operation context self.facts) context.effects
      (cut apply-mentions-effect expr policy: <>)))
  (or (ast-case expr (%#begin %#call %#ref)
        ((_ test (%#begin (%#call (%#ref raw) raw-arg ...) _) (%#call (%#ref id) arg ...))
         (alet* ((op (proof-operator #'id))
                 (indexed (hash-get context.indexed.calls op))
                 (_ (indexed-operation-setter? indexed))
                 (_ (eq? (proof-operator #'raw) (indexed-operation-unchecked indexed)))
                 (_ (= (length #'(arg ...)) 3))
                 (_ (= (length #'(raw-arg ...)) 3))
                 (v (proof-operand (car #'(arg ...))))
                 (_ (eq? (proof-operand (car #'(raw-arg ...))) v))
                 (_ (guard-checks-predicate? #'test '##mutable? v)))
           (let* ((family (indexed-operation-family indexed))
                  (kind (indexed-family-kind family))
                  (pred (indexed-family-predicate family))
                  (target (proof-alias v after))
                  (fast-kind?
                   (or (and pred (guard-checks-predicate? #'test pred v))
                       (eq? (inference-answer-status
                             (inference-query context.rules self.facts
                               [kind (proof-alias v self.facts)]))
                            'proven)))
                  (out (observe ['mutable target] expr after)))
             (if fast-kind?
               (observe [kind target] expr out)
               out))))
        (_ #f))
      after))

;; Direct calls bind actuals and their entry checks in successive lets.
;; Publish successful checks on the original operand, not on the temporary.
(def (transfer-proof-let% (self :- ::proof-transfer) expr)
  (ast-case expr ()
    ((_ () body) (transfer-proofs #'body self.facts self.context))
    ((_ (((id) rhs)) body)
     (identifier? #'id)
     (alet (out (transfer-proofs #'rhs self.facts self.context))
       (let (source (and (not (mutable-binding? #'id)) (proof-result-reference #'rhs)))
         (if source
           (let* ((alias (make-inference-proof ['alias (identifier-symbol #'id) (proof-alias source out)] expr []))
                  (result (transfer-proofs #'body (cons alias out) self.context)))
             (and result (remq alias result)))
           (transfer-proofs #'body out self.context)))))
    (_ #!void)))

;; Only the receiver's declared shape survives a checked store. The operands
;; may have invalidated it before the store, and other aliases may have
;; stronger contracts, so neither the declaration alone nor the old contents
;; are evidence for those observations.
(def (transfer-component-write (self :- ::proof-transfer) expr body receiver meta)
  (let (out (transfer-proofs body self.facts self.context))
    (and out
         (or (ast-case body ()
               ((_ ((_ arg) ...) _)
                (let* ((args #'(arg ...))
                       (target (list-ref args receiver)))
                  (alet* ((name (proof-result-reference target))
                          (before (::proof-context-facts
                                   (proof-operand-context (with-proof-facts self.context self.facts) args)))
                          (actual (path-operand-type self.context target before))
                          (_ (structural-type? actual))
                          (type (optimizer-admit-type expr meta))
                          (_ (!invariant-argument=? actual type)))
                    (observe ['product-shape (proof-alias name before) type] expr out)))))
             out))))

;; An abort ends the path. On a successful structural check remember the shape
;; of the returned reference. A checked write has a more precise transfer rule
;; than a general effect annotation.
(def (transfer-proof-annotation% (self :- ::proof-transfer) expr)
  (ast-case expr (@abort @effect pure @structural-check @component-write)
    ((_ (@abort) _) #f)
    ((_ (@effect pure) _) self.facts)
    ((_ (@component-write receiver owner) body)
     (transfer-component-write self expr #'body (stx-e #'receiver) (stx-e #'owner)))
    ((_ (@structural-check) body)
     (alet (out (transfer-proofs #'body self.facts self.context))
       (or (alet* ((name (proof-result-reference #'body))
                   (type (apply-result-ascription #'body context: self.context))
                   (_ (structural-type? type)))
             (observe ['product-shape (proof-alias name out) type] expr out))
           out)))
    ((_ ann body)
     (let (out (transfer-proofs #'body self.facts self.context))
       (and out (invalidate-proof-facts out self.context.effects
                  (lambda (p) (memq (proof-effect-name p) (annotation-effects #'ann)))))))))

(def (opaque-expression-facts expr facts (context :- ::proof-context))
  (invalidate-proof-facts (before-opaque-operation context facts) context.effects
    (cut apply-mentions-effect expr policy: <>)))

;; The receiver check holds even when computing the new value can invalidate
;; earlier observations. Only remember the field itself for a stable value.
(def (transfer-field-store (self :- ::proof-transfer) expr op store receiver value)
  (with ([field . klass] store)
    (let* ((facts self.facts)
           (target (proof-alias receiver facts))
           (term (proof-operand value))
           (out (if term
                  (observe [field target (proof-alias term facts)] expr
                    (invalidate-proof-facts (forget-store-facts facts [field]) self.context.effects
                      (cut procedure-has-effect? <> op)))
                  (opaque-expression-facts expr facts self.context))))
      (if klass (observe ['nominal-type target klass] expr out) out))))

;; A successful public call establishes its preconditions. Delegate
;; unrecognized calls to the general transfer.
(def (transfer-proof-call% (self :- ::proof-transfer) expr)
  (def context self.context)
  (ast-case expr (%#ref)
    ((_ (%#ref id) arg ...)
     (let ((op (proof-operator #'id)) (args #'(arg ...)))
       (cond
        ((not op) #!void)
        ((alet* ((store (hash-get context.indexed.stores op))
                 (_ (= (length args) 2))
                 (receiver (proof-operand (car args))))
           (transfer-field-store self expr op store receiver (cadr args))))
        ((and (hash-get context.indexed.calls op)
              (alet (call (proof-call expr self.facts))
                (inference-obligations context.rules (cons 'public-call call))))
         => (lambda (checks)
              (foldl (lambda (goal out) (observe goal expr out))
                (invalidate-proof-facts self.facts context.effects
                  (cut procedure-has-effect? <> op))
                checks)))
        ;; Even with a non-atomic value operand, normal return of an indexed
        ;; setter establishes the receiver's kind and mutability after
        ;; accounting for any effects of evaluating its operands.
        ((alet* ((indexed (hash-get context.indexed.calls op))
                 (_ (indexed-operation-setter? indexed))
                 (_ (= (length args) 3))
                 (v (proof-operand (car args))))
           (let* ((after (opaque-expression-facts expr self.facts context))
                  (target (proof-alias v after))
                  (family (indexed-operation-family indexed)))
             (observe ['mutable target] expr
               (observe [(indexed-family-kind family) target] expr after)))))
        (else #!void))))
    (_ #!void)))

(def (transfer-proofs expr facts (context :- ::proof-context))
  (let (out (apply-proof-transfer expr facts: facts context: context))
    (cond
     ((not (void? out)) out)
     ((!abort? (apply-basic-expression-type expr)) #f)
     (else (opaque-expression-facts expr facts context)))))

(def (observe-predicate (self :- ::proof-context) pred name source facts)
  (foldl (lambda (call f) (observe (cons 'true call) source f))
    facts (or (self.predicates [pred name]) [])))

;; A declared result relation connects a binding to the values of the
;; operands at the call. A computed operand gets its own term so its type
;; is available without re-evaluating the expression or assuming purity.
(def (observe-call-result (self :- ::proof-context) name rhs facts)
  (ast-case rhs (%#call %#ref)
    ((%#call (%#ref op) arg ...)
     (cond
      ;; Fresh storage has the requested extent even with a computed fill.
      ;; Record it directly so a later shrink can invalidate it.
      ((and (pair? #'(arg ...))
            (hash-get self.indexed.constructors (proof-operator #'op)))
       => (lambda (kind)
            (let (out (observe [kind name] rhs (observe ['mutable name] rhs facts)))
              (cond
               ((proof-operand (car #'(arg ...)))
                => (lambda (n) (observe ['extent name (proof-alias n facts)] rhs out)))
               (else out)))))
      ((hash-get self.indexed.result-operations (proof-operator #'op))
       => (lambda (relation)
            (let loop ((args #'(arg ...)) (pos 0) (terms []) (facts facts))
              (if (null? args)
                (observe (cons* relation name (reverse terms)) rhs facts)
                (let* ((arg (car args))
                       (term (cond ((proof-operand arg) => (cut proof-alias <> facts))
                                   (else ['argument name pos])))
                       (preds (self.nominal-predicates arg)))
                  (loop (cdr args) (1+ pos) (cons term terms)
                        (foldl (lambda (p out) (observe ['true p term] arg out)) facts (or preds []))))))))
      (else facts)))
    (_ facts)))

;; A structural value built from a template argument retains its receiver's
;; evidence. Two receivers of the same family can have different contracts.
(defcompile-method (apply-template-shape facts: facts)
  (::template-shape ::false) (facts)
  final:
  (%#ref              template-shape-ref%)
  (%#begin-annotation template-shape-annotation%)
  (%#call             template-shape-call%))

;; Follow aliases to the original binding before looking for a shape established
;; on this path.
(def (template-shape-ref% (self :- ::template-shape) stx)
  (ast-case stx ()
    ((_ id)
     (alet* ((name (proof-reference #'id))
             (source (proof-alias name self.facts)))
       (ormap (lambda (p)
                (match (inference-proof-goal p)
                  (['template-shape id . shape] (and (eq? id source) shape))
                  (else #f)))
              self.facts)))))

;; Preserve the owner and template family with the annotated result type so the
;; proof can be used again for this receiver.
(def (template-shape-annotation% (self :- ::template-shape) stx)
  (ast-case stx (@template-result)
    ((_ (@template-result owner family index target) _)
     (alet (name (proof-reference #'owner))
       [(proof-alias name self.facts) (stx-e #'family)
        (basic-expression-type-annotation-typedecl stx #'(@type target))]))
    ((_ _ body) (compile-e self #'body))))

;; Propagate template evidence through declared builders and projections only
;; when every contributing shape comes from the same receiver and family.
(def (template-shape-call% self stx)
  (ast-case stx (%#ref)
    ((_ (%#ref op) . args)
     (let* ((name (proof-operator #'op))
            (projection (product-declaration 'product-projection name)))
       (and (or projection (product-declaration 'product-builder name))
            (let* ((args #'args)
                   (shapes (map (cut compile-e self <>) args))
                   (source (find identity shapes)))
              (def (same-source? shape)
                (or (not shape)
                    (and (eq? (car shape) (car source))
                         (eq? (cadr shape) (cadr source)))))
              (and source (andmap same-source? shapes)
                   (let (types (map (lambda (arg shape)
                                      (cons arg (if shape (caddr shape)
                                                  (ast-case arg (%#quote)
                                                    ((%#quote _) (apply-basic-expression-type arg))
                                                    (_ #f)))))
                                    args shapes))
                     (def (operand arg) (agetq arg types))
                     (alet (type (or (fresh-product-type #'op args operand)
                                     (alet* ((_ projection)
                                             (_ (= (length args) 1))
                                             (from (operand (car args)))
                                             (product (or (nonempty-spine-type stx from) from))
                                             (_ (!application? product))
                                             (builder (product-declaration 'product-builder (car projection)))
                                             (_ (eq? (car builder) (!application-constructor product))))
                                       (list-ref (!application-arguments product) (caddr projection)))))
                       [(car source) (cadr source) type])))))))
    (_ #f)))

;; Match the value at this check, without changing subtyping for mutable
;; containers. Unfold one group of a spine only for a matching product.
(def (structural-value-matches? expr actual target)
  (cond
   ;; A plain List checks only the spine. Its element contract accepts
   ;; every value, including a more precise type inferred for a fresh head.
   ((eq? (!type-id target) 't) #t)
   ((!invariant-argument=? actual target) #t)
   ((!union? actual)
    (andmap (cut structural-value-matches? expr <> target) (!union-members actual)))
   ((!nullable? target)
    (or (and (!class? actual) (eq? (!type-id actual) 'false))
        (structural-value-matches? expr actual (!nullable-base target))))
   ((!application? target)
    (let (family (!application-constructor target))
      (cond
       ((!application-view actual family)
        => (lambda (view)
             (andmap (cut structural-value-matches? expr <> <>)
               (!application-arguments view) (!application-arguments target))))
       ((structural-rule family 'spine-shape)
        => (lambda (shape)
             (or (and (!class? actual)
                      (!type-subtype? actual (optimizer-resolve-class expr (caddr shape))))
                 (and (!application? actual)
                      (eq? (!application-constructor actual) (car shape))
                      (structural-value-matches? expr actual (nonempty-spine-type expr target))))))
       (else #f))))
   (else #f)))

(def (bind-rhs (self :- ::proof-context) id rhs facts)
  (def (bind-length family container result facts)
    (observe ['extent container result] rhs
      (observe [(indexed-family-kind family) container] rhs facts)))
  (if (mutable-binding? id)
    facts
    (let (name (identifier-symbol id))
      (let loop ((expr rhs))
        (ast-case expr (%#begin-annotation @template-result %#ref)
          ((%#begin-annotation (@template-result owner family index . _) _)
           (alet (owner (proof-reference #'owner))
             (set! facts (observe ['template-input (proof-alias owner facts) (stx-e #'family)
                                   (stx-e #'index) name] rhs facts))))
          ((%#begin-annotation _ body) (loop #'body))
          ;; A checked Fn argument guarantees its result for this receiver.
          ((call (%#ref proc) . _)
           (and (pair? facts) (memq (stx-e #'call) '(%#call %#call-unchecked)))
           (alet (op (proof-reference #'proc))
             (let (source (proof-alias op facts))
               (for-each
                (lambda (p)
                  (match (inference-proof-goal p)
                    (['template-input owner family [result: index] id]
                     (when (eq? id source)
                       (set! facts (observe ['template-input owner family index name] rhs facts))))
                    (else (void))))
                facts))))
          (_ (void))))
      (alet (shape (apply-template-shape rhs facts: facts))
        (set! facts (observe (cons* 'template-shape name shape) rhs facts)))
      (ast-case rhs (%#quote)
        ((%#quote n)
         (exact-integer? (stx-e #'n))
         (let (n (stx-e #'n))
           (set! facts (observe ['integer-literal name n] rhs
                         (observe ['exact-integer name] rhs
                           (observe ['at-most name n] rhs
                             (observe ['at-most n name] rhs facts)))))))
        (_ (void)))
      (for-each (lambda (pred) (set! facts (observe ['true pred name] rhs facts)))
        (or (self.nominal-predicates rhs) []))
      (alet (pred (apply-result-predicate rhs results: self.indexed.results))
        (set! facts (observe-predicate self pred name rhs facts)))
      (set! facts (observe-call-result self name rhs facts))
      (when (pair? facts)
        (alet (source (proof-result-reference rhs))
          (set! facts (observe ['alias name (proof-alias source facts)] rhs facts))))
      ;; Erased parameters relate a successful accessor result to the
      ;; caller's type argument. They cannot justify a container check or
      ;; an unchecked operation. Writes kill both kinds of shape evidence.
      (ast-case rhs (%#begin-annotation @type)
        ((%#begin-annotation (@type _) _)
         (alet* ((binding (compile-resolve-identifier id))
                 (props (binding-properties binding))
                 (meta (pgetq erased-type: props))
                 (_ (not (pgetq volatile: props)))
                 (shape (optimizer-admit-type id meta)))
           (set! facts (observe ['product-shape (proof-alias name facts) shape erased:] rhs facts))))
        (_ (void)))
      ;; Keep the shape of a freshly constructed or checked value until
      ;; a write invalidates it. A reference only inherits its alias's facts.
      (alet* ((type (optimizer-lookup-type name))
              ;; The nominal join of an empty and a nonempty spine loses
              ;; both shapes. Keep the alternatives local to this proof.
              (_ (or (structural-type? type)
                     (ast-case rhs (%#if) ((%#if . _) #t) (_ #f))))
              (binding (compile-resolve-identifier id))
              (props (or (binding-properties binding) []))
              (_ (not (pgetq volatile: props)))
              (shape (if (pgetq formal: props) type
                       (ast-case rhs (%#ref)
                         ((%#ref _) #f)
                         (_ (path-operand-type self rhs facts)))))
              (_ (structural-type? shape)))
        (set! facts (observe ['product-shape (proof-alias name facts) shape] rhs facts)))
      (set! facts (bind-projection id rhs facts))
      (match (proof-call rhs facts)
        ([get _ _]
         (or (alet* ((op (hash-get self.indexed.calls get))
                     (_ (not (indexed-operation-setter? op)))
                     (element (indexed-family-element (indexed-operation-family op))))
               (observe [element name] rhs facts))
             facts))
        ([op container]
         (cond
          ((hash-get self.indexed.lengths op)
           => (lambda (family)
                (bind-length family container name (observe ['fixnum name] rhs facts))))
          (else facts)))
        (else
         (ast-case rhs (%#quote)
           ((%#quote value)
            (or (ormap (lambda (family)
                         (alet (folder (indexed-family-literal-folder family))
                           (let (value (stx-e #'value))
                             (and ((car folder) value)
                                  (bind-length family name ((cadr folder) value) facts)))))
                  (hash-values self.indexed.lengths))
                facts))
           (_ facts)))))))

;; Check the receiver and index before evaluating the unchecked length. A
;; failed guard takes the original public call, preserving its diagnostic.
(def (residual-indexed-call expr raw (family :- indexed-family) v i v-expr i-expr remaining)
  (def guards [])
  (def (guard! goal test)
    (when (member goal remaining)
      (set! remaining (remove1 goal remaining))
      (set! guards (cons test guards))))
  (when family.predicate
    (guard! [family.kind v] ['%#call ['%#ref family.predicate] v-expr]))
  (guard! ['mutable v] ['%#call ['%#ref '##mutable?] v-expr])
  (guard! ['fixnum i] ['%#call ['%#ref 'fixnum?] i-expr])
  (guard! ['nonnegative i] ['%#call ['%#ref '##fx<=] ['%#quote 0] i-expr])
  (guard! ['before-end v i]
          ['%#call ['%#ref '##fx<] i-expr ['%#call ['%#ref family.length] v-expr]])
  (if (or (pair? remaining) (null? guards))
    expr
    (let (test (foldl (lambda (guard success) ['%#if guard success ['%#quote #f]])
                 (car guards) (cdr guards)))
      (xform-wrap-source ['%#if test raw expr] expr))))

(def (lower-indexed-call expr operands call (op :- indexed-operation) facts (rules : HashTable) rewrite?)
  (def name (car call))
  (def args (cdr call))
  (def v (car args))
  (def i (cadr args))
  (def v-expr (car operands))
  (def i-expr (cadr operands))
  ;; Add literal evidence at the use. Scheme comparisons here use the same
  ;; exact integer domain as the range facts they discharge.
  (when (compile-target-fixnum? i)
    (set! facts (observe ['fixnum i] expr facts))
    (set! facts (observe [(if (negative? i) 'negative 'nonnegative) i] expr facts))
    (for-each
     (lambda (p)
       (match (inference-proof-goal p)
         (['extent _ (? fixnum? n)]
          (set! facts (observe [(if (< i n) 'less 'at-least) i n] expr facts)))
         (else (void))))
     facts))
  ;; A supplied operand can have any value unless the contract constrains it.
  (when op.setter?
    (let (value (caddr args))
      (set! facts (observe ['operand value] expr facts))
      (cond
       ((exact-integer? value)
        (set! facts (observe ['exact-integer value] expr
                      (observe ['at-most value value] expr facts))))
       ((flonum? value)
        (set! facts (observe ['flonum value] expr facts))))))
  (let* ((public (cons 'public-call call))
         (requires (inference-obligations rules public))
         (lowering (inference-obligations rules ['can-lower name op.unchecked args ...]))
         (remaining
          (filter
           (lambda (goal)
             (let (answer (inference-query rules facts goal))
               (case (inference-answer-status answer)
                 ((proven) #f)
                 ((refuted)
                  (let (p (inference-answer-proof answer))
                    (raise-compile-error (string-append (symbol->string name) " precondition is provably false") expr
                      goal (inference-proof-source p) (map inference-proof-goal (inference-proof-premises p)))))
                 (else #t))))
           (or requires []))))
    (cond
     ((or (not rewrite?) (not requires) (not lowering)) expr)
     ;; Every additional premise of this lowering must hold even if some
     ;; public checks will be emitted inline.
     ((not (andmap (lambda (goal)
                     (or (equal? goal public)
                         (eq? (inference-answer-status (inference-query rules facts goal)) 'proven)))
             lowering)) expr)
     (else
      (let* ((invoke ['%#call ['%#ref op.unchecked] operands ...])
             (raw (if op.setter? ['%#begin invoke ['%#quote #!void]] invoke)))
        (cond
         ((null? remaining) (xform-wrap-source raw expr))
         ((or (andmap (lambda (g) (or (equal? g ['nonnegative i]) (equal? g ['before-end v i]))) remaining)
              (and op.setter?
                   (alet (domain (indexed-family-element op.family))
                     (and (not (eq? domain 'operand))
                          (let (payload [domain (caddr args)])
                            (and (member payload requires) (not (member payload remaining))))))))
          (residual-indexed-call expr raw op.family v i v-expr i-expr remaining))
         (else expr)))))))

(def (with-proof-facts (self :- ::proof-context) facts)
  (if (eq? self.facts facts) self
    (let (next (:- (struct-copy self) ::proof-context))
      (set! next.facts facts)
      next)))

(def (loop-preserves-shape? (self :- ::proof-context) expr type)
  (not (ormap (lambda (policy)
                (and (shape-affected? type (proof-effect-name policy))
                     (apply-mentions-effect expr policy: policy)))
         self.effects)))

(def (loop-construction-type self expr (family #f))
  ;; Newly constructed products have no older aliases. Only their
  ;; existing components need a check for writes elsewhere in the loop.
  (def (element-type field)
    (or (ast-case field (%#call %#ref)
          ((%#call (%#ref op) . args) (fresh-operand-type #'op #'args element-type))
          (_ #f))
        (let (type (soft-operand-type field))
          (if (and (structural-type? type) (not (loop-preserves-shape? self expr type)))
            (without-structure type)
            type))))
  (loop-spine-result expr family element-type))

(def (result-expression rhs)
  (ast-case rhs (%#let-values)
    ((%#let-values () body) (result-expression #'body))
    (_ rhs)))

;; Recover the returned expression's ascription or declared producer contract
;; through lexical scopes. Keep all initializers and checked casts in the code.
(defcompile-method (apply-result-ascription context: context)
  (::result-ascription ::false) (context) final:
  (%#begin            apply-last-begin%)
  (%#let-values       result-ascription-let%)
  (%#letrec-values    apply-body-last-let-values%)
  (%#letrec*-values   apply-body-last-let-values%)
  (%#if               result-ascription-if%)
  (%#quote            basic-expression-type-quote%)
  (%#begin-annotation result-ascription-annotation%)
  (%#call             result-ascription-call%))

;; Keep the shape of a freshly constructed result local to this proof.
;; A captured reference can have changed since its binding was inferred.
;; Only fields established at the return may enter the temporary signature.
(def (result-lambda-type context proc body)
  (alet* ((_ (!lambda? proc))
          (sig (!procedure-signature proc))
          (_ (not (!signature-declared-return? sig)))
          (inferred (optimizer-signature-return-type body sig)))
    (let* ((shape (apply-result-ascription body context: context))
           (type (if (structural-type? shape) shape (without-structure inferred)))
           (local (struct-copy sig) :- !signature))
      (set! local.return (and type (optimizer-result-type-expression type)))
      (set! local.declared-return? (structural-type? shape))
      (make-!lambda (!lambda-arity proc) #f signature: local))))

;; A let can save its result across cleanup. Transfer the initializer's
;; evidence through the body just as for an ordinary use of the binding.
(def (result-ascription-let% (self :- ::result-ascription) stx)
  (ast-case stx (%#lambda)
    ;; Direct higher-order calls bind their procedure arguments in lets.
    ((_ (((id) (%#lambda _ result))) body)
     (identifier? #'id)
     (let (path (current-compile-path-type))
       (alet* ((name (proof-reference #'id))
               (type (result-lambda-type self.context (optimizer-lookup-type name) #'result)))
         (set! path (cons (cons name type) path)))
       (parameterize ((current-compile-path-type path))
         (compile-e self #'body))))
    ((_ (((id) value)) body)
     (identifier? #'id)
     ;; Entry contracts bind their checked formals inside the return check.
     ;; Start with the initializer's own evidence, not facts from before it.
     (or (let ((facts (bind-rhs self.context #'id #'value []))
               (result (result-expression #'body)))
           ;; A successful projection of a checked spine can itself be
           ;; a spine. Keep the read and discharge only the result check.
           (or (projected-shape result facts)
               (path-operand-type self.context result facts)))
         (alet* ((name (proof-reference #'id))
                 (_ (eq? name (proof-result-reference #'body)))
                 (type (compile-e self #'value))
                 (_ (structural-type? type))
                 (proof (make-inference-proof ['product-shape name type] #'value []))
                 (out (transfer-proofs #'body [proof] self.context)))
           (and (memq proof out) type))))
    (_ (apply-body-last-let-values% self stx))))

;; Keep branch-specific structural alternatives until the consumer tests the
;; required shape. A nominal join could discard the element evidence.
(def (result-ascription-if% (self :- ::result-ascription) stx)
  (conditional-operand-type self.context stx []))

;; At (if test (cons head tail) tail), the extended spine already
;; accounts for every element of the shorter alternative. Folding it here
;; prevents a chain of optional prepends from doubling the proof each time.
(def (optional-spine stx longer shorter)
  (alet* ((_ (!application? longer))
          (rule (structural-rule (!application-constructor longer) 'spine-extension))
          (_ (eq? (cadr (!application-arguments longer)) shorter)))
    (structural-view stx longer (car rule))))

;; Each arm sees both the incoming shapes that survive the test and the
;; refinements established by its outcome. Keep alternatives local to the
;; proof, since joining two spines by their nominal class loses the tail.
(def (conditional-operand-type (self :- ::proof-context) stx facts)
  (ast-case stx ()
    ((_ test yes no)
     (let-values (((then else) (self.split #'test facts)))
       (let ((a (if then (path-operand-type self #'yes then) (make-!abort)))
             (b (if else (path-operand-type self #'no else) (make-!abort))))
         (and a b
              (if (or (structural-type? a) (structural-type? b))
                (or (optional-spine stx a b)
                    (optional-spine stx b a)
                    (union-type [a b]))
                (greatest-common-type stx a b))))))))

;; Inline and let-bound lambdas supply the same evidence. The callee's
;; signature or traversal rule decides how to use the result.
(def (result-operand-type context expr)
  (let (type (apply-basic-expression-type expr))
    (ast-case expr (%#lambda)
      ((%#lambda _ body)
       (or (result-lambda-type context (procedure-operand-type expr type) #'body) type))
      (_ type))))

;; Look for a declared producer guarantee, a rule whose premises hold on this
;; path, or a shape established by fresh construction.
(def (result-ascription-call% (self :- ::result-ascription) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref id) . args)
     ;; A producer can establish its result through a declaration or a rule.
     ;; An enclosing let may have written an older alias.
     (or (declared-call-result #'id #'args (cut result-operand-type self.context <>))
         (and (not (mutable-binding? #'id))
              (apply-call-result-rule stx #'id #'args (cut path-operand-type self.context <> [])))
         (fresh-operand-type #'id #'args soft-operand-type)))
    (_ #f)))

;; Use an explicit ascription directly. A loop marker requests a proof from the
;; seed, recursive steps and exits of the loop.
(def (result-ascription-annotation% (self :- ::result-ascription) stx)
  (ast-case stx (@type @loop)
    ((_ @loop body) (loop-construction-type self.context #'body))
    ((_ (@type t) _) (basic-expression-type-annotation-typedecl stx #'(@type t)))
    ((_ _ body) (compile-e self #'body))))

;; Sibling operands may run in either order. Preserve only observations
;; whose dependencies survive every sibling.
(def (proof-operand-context (self :- ::proof-context) operands)
  (let* ((entry (or self.facts []))
         (facts (if (andmap atomic-operand? operands) entry (before-opaque-operation self entry))))
    (with-proof-facts self
      (invalidate-proof-facts facts self.effects
        (lambda (policy) (ormap (cut apply-mentions-effect <> policy: policy) operands))))))

(def (path-reference-type id facts nominal?)
  (alet (name (proof-reference id))
    (let (source (proof-alias name facts))
      (ormap (lambda (p)
               (match (inference-proof-goal p)
                 (['product-shape id type] (and (eq? id source) type))
                 (['nominal-type id type] (and nominal? (eq? id source) type))
                 (else #f)))
        facts))))

;; Follow the same declared projection paths as ordinary call lowering.
;; A pair? test establishes nonemptiness without hiding the element type.
(def (projected-shape expr facts)
  (ast-case expr (%#call %#ref)
    ((%#call (%#ref op) arg)
     (alet* ((name (proof-operator #'op))
             (decl (structural-rule name 'project-path))
             (source (ast-case #'arg (%#ref)
                       ((%#ref id) (path-reference-type #'id facts #f))
                       (_ (projected-shape #'arg facts)))))
       (project-path #'op decl source (lambda (result _) result))))
    (_ #f)))

;; Keep subproducts on the path so a later write can invalidate them.
(def (bind-projection id rhs facts)
  (or (alet* ((_ (pair? facts))
              (shape (projected-shape rhs facts))
              (_ (structural-type? shape))
              (name (proof-reference id)))
        (observe ['product-shape name shape] rhs facts))
      facts))

;; A live nonempty test and a spine contract together establish the
;; entire first group. A projection past that group must check again.
(def (projection-operand-type self expr facts)
  (let (type (path-operand-type self expr facts))
    (or (and (!class? type)
             (ast-case expr (%#ref)
               ((%#ref id)
                (alet* ((shape (path-reference-type #'id facts #f))
                        (group (nonempty-spine-type expr shape)))
                  (and (!type-subtype? type (!application-runtime group)) group)))
               (_ #f)))
        type)))

;; Fresh operands have their usual structural evidence. A reference can also
;; use the shape established on this control-flow path, including via an alias.
(def (path-operand-type self expr facts)
  (ast-case expr (%#ref %#if %#begin-annotation @loop %#let-values)
    ;; Recover the result inside the lexical scope before the nominal
    ;; type of the whole let hides its structural evidence.
    ((%#let-values _ _)
     (or (apply-result-ascription expr context: self) (soft-operand-type expr)))
    ((%#begin-annotation @loop body)
     (or (loop-construction-type self #'body) (soft-operand-type expr)))
    ((%#if . _) (conditional-operand-type self expr facts))
    ((%#ref id)
     (or (path-reference-type #'id facts #t)
         (soft-operand-type expr)))
    ;; Evaluate call rules against the live operands first. For example,
    ;; a filter preserves more than its declared list representation.
    (_ (or (soft-operand-type expr (cut path-operand-type self <> facts)
                             (cut result-operand-type self <>))
           (apply-result-ascription expr context: self)))))
