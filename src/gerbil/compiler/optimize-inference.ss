;;; Feed checked predicate outcomes to the Horn evaluator along normal CFG edges.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put!)
        "../expander" "base" "method" "inference" "optimize-base"
        "optimize-flow" "optimize-loop" "optimize-top" "optimize-xform"
        "optimize-predicates" "optimize-proof")
(export collect-source-bindings infer-source-checks infer-predicate-summaries! binding-proof-declarations
        register-higher-order-summary!
        load-predicate-summary! entry-predicate-application matching-entry-predicates? binding-predicate-class
        proof-reference proof-result-reference proof-operator proof-operand proof-call observe apply-predicate-conjuncts observed-conjuncts)

;; Walk the AST with the facts available at each entry. Here #f denotes module
;; scope and an empty list denotes a reachable expression with no observations.
;; A lambda starts afresh unless its invocation supplies facts.
;;
;; Use the flow graph for branches and sequences. Keep lexical scopes in the
;; tree. Verification can report a refutation even with rewriting disabled.
(defcompile-method (apply-lower-proofs rules: rules rewrite?: rewrite? effects: effects split: split indexed: indexed
                                     refinement: refinement projections: projections arithmetic: arithmetic
                                     predicates: predicates operations: operations nominal-predicates: nominal-predicates)
  (::lower-proofs ::proof-context)
  ((arithmetic :? :procedure)
   (entries    :? HashTable := #f)
   (tuple-changed? (box #f))
   (traversals []))
  final:
  (%#module                  lower-proof-module%)
  (%#begin-syntax            xform-begin-syntax%)
  (%#define-syntax           xform-define-syntax%)
  (%#define-values           lower-proof-definition%)
  (%#begin                   lower-proof-begin%)
  (%#if                      lower-proof-region%)
  (%#begin-annotation        lower-proof-annotation%)
  (%#lambda                  lower-proof-lambda%)
  (%#case-lambda             lower-proof-case-lambda%)
  (%#let-values              lower-proof-let%)
  (%#letrec-values           lower-proof-letrec%)
  (%#letrec*-values          lower-proof-letrec%)
  (%#set!                    lower-proof-setq%)
  (%#call                    lower-proof-call%)
  (%#call-unchecked          lower-proof-operands%)
  (%#struct-instance?        lower-proof-operands%)
  (%#struct-direct-instance? lower-proof-operands%)
  (%#struct-ref              lower-proof-operands%)
  (%#struct-set!             lower-proof-operands%)
  (%#struct-direct-ref       lower-proof-operands%)
  (%#struct-direct-set!      lower-proof-operands%)
  (%#struct-unchecked-ref    lower-proof-operands%)
  (%#struct-unchecked-set!   lower-proof-operands%))

;; Enter nested modules with independent facts. Verification visits their code
;; without installing a rewritten module body.
(def (lower-proof-module% (self :- ::lower-proofs) stx)
  (if self.rewrite?
    (xform-module% (with-proof-facts self #f) stx)
    (begin
      (apply-module% (with-proof-facts self #f) stx)
      stx)))

;; Skip initializers with no proof sites. Each remaining definition begins with
;; its own empty path.
(def (lower-proof-definition% (self :- ::lower-proofs) stx)
  (ast-case stx ()
    ((_ _ rhs)
     (if (apply-find-proof-site #'rhs indexed: self.indexed)
       (let (checked (xform-define-values% (with-proof-facts self []) stx))
         ;; Make projected tuple fields visible to subsequent definitions.
         (when (unbox self.tuple-changed?)
           (set-box! self.tuple-changed? #f)
           (refine-types! checked self.refinement.calls self.refinement.writes))
         checked)
       stx))))

;; Infer local entry facts before rewriting any body. Only relations selected
;; by local-fact cross a call. A captured value keeps its name, while a value
;; bound inside the caller must be supplied as an actual argument.
(defstruct local-entry (formals body facts) final: #t)

(def (local-update result rhs facts)
  (match (proof-call rhs facts)
    ([op source (? exact-integer? step)]
     (observe ['local-update result op source step] rhs facts))
    (else facts)))

(def (local-call-facts (context :- ::proof-context) bound formals args facts)
  (def bindings [])
  ;; Outer immutable aliases name the same captured values at every entry.
  (def out (filter (lambda (p) (eq? (car (inference-proof-goal p)) 'alias))
             (or context.facts [])))
  (def (bind formal arg)
    (alet (name (proof-reference formal))
      (let (value (proof-operand arg))
        (cond
         ((compile-target-fixnum? value)
          (set! facts (observe ['integer-literal value value] arg
                        (observe ['fixnum value] arg facts)))
          (when (>= value 0)
            (set! facts (observe ['nonnegative value] arg facts))))
         ((not value)
          (set! value (gensym))
          (set! bound (cons value bound))
          (set! facts (local-update value arg facts))))
        (set! bindings (cons (cons (proof-alias value facts) name) bindings)))))
  ;; Substitute all operands simultaneously, including a container passed
  ;; alongside its index. Unmapped caller locals go out of scope here.
  (def (project proof goal terms)
    (match terms
      ([] (set! out (observe (reverse goal) (inference-proof-source proof) out)))
      ([term . rest]
       (when (symbol? term)
         (unless (memq term bound)
           (project proof (cons term goal) rest)))
       (alet (name (agetq term bindings))
         (project proof (cons name goal) rest)))))
  (for-each bind formals args)
  (for-each (lambda (proof)
              (let (goal (inference-proof-goal proof))
                (project proof [(cadr goal)] (cddr goal))))
    (inference-consequences context.rules facts 'local-fact))
  out)

;; Any use outside a known call can introduce an unobserved caller. This
;; includes calls delayed by another closure and references passed as data.
(defcompile-method #f (::local-references ::walk-expression)
  ((entries : HashTable) (join : :procedure))
  (%#ref local-reference%))

(def (local-reference% (self :- ::local-references) stx)
  (ast-case stx ()
    ((_ id)
     (alet (entry (hash-get self.entries (identifier-symbol #'id)))
       (self.join entry [])))))

(defcompile-method #f (::local-paths ::local-references)
  ((context :- ::proof-context) (refs :- ::local-references) bound facts)
  (%#lambda                  local-opaque%)
  (%#case-lambda             local-opaque%)
  (%#letrec-values           local-opaque%)
  (%#letrec*-values          local-opaque%)
  (%#call                    local-call%)
  (%#call-unchecked          local-opaque%)
  (%#struct-ref              local-opaque%)
  (%#struct-set!             local-opaque%)
  (%#struct-direct-ref       local-opaque%)
  (%#struct-direct-set!      local-opaque%)
  (%#struct-unchecked-ref    local-opaque%)
  (%#struct-unchecked-set!   local-opaque%)
  (%#begin                   local-begin%)
  (%#let-values              local-let%)
  (%#if                      local-if%))

(def (local-opaque% (self :- ::local-paths) stx)
  (compile-e self.refs stx))

(def (local-visit (self :- ::local-paths) stx facts (bound #f))
  (when facts
    (let (next (struct-copy self) :- ::local-paths)
      (set! next.facts facts)
      (set! next.bound (or bound self.bound))
      (compile-e next stx))))

(def (local-call% (self :- ::local-paths) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref id) arg ...)
     (let (entry (hash-get self.entries (identifier-symbol #'id)))
       (if (and entry (= (length (local-entry-formals entry)) (length #'(arg ...))))
         (let (outer (proof-operand-context (with-proof-facts self.context self.facts) #'(arg ...)))
           (for-each (cut compile-e self.refs <>) #'(arg ...))
           (self.join entry (local-call-facts self.context self.bound
                              (local-entry-formals entry) #'(arg ...) (::proof-context-facts outer))))
         (local-opaque% self stx))))
    (_ (local-opaque% self stx))))

(def (local-if% (self :- ::local-paths) stx)
  (ast-case stx ()
    ((_ test yes no)
     (begin
       (compile-e self.refs #'test)
       (let-values (((yes-path no-path) (self.context.split #'test self.facts)))
         (local-visit self #'yes yes-path)
         (local-visit self #'no no-path))))))

(def (local-begin% (self :- ::local-paths) stx)
  (let loop ((rest (stx-cdr stx)) (facts self.facts))
    (when (and facts (stx-pair? rest))
      (let (expr (stx-car rest))
        (local-visit self expr facts)
        (when (stx-pair? (stx-cdr rest))
          (loop (stx-cdr rest) (transfer-proofs expr facts self.context)))))))

;; Direct checked calls bind arguments and checks in successive lets. Follow
;; their stable aliases so that a checked temporary names the original value.
(def (local-let% (self :- ::local-paths) stx)
  (ast-case stx ()
    ((_ () body) (compile-e self #'body))
    ((_ (((id) rhs)) body)
     (identifier? #'id)
     (begin
       (compile-e self #'rhs)
       (alet (out (transfer-proofs #'rhs self.facts self.context))
         (let* ((name (identifier-symbol #'id))
                (facts (bind-rhs self.context #'id #'rhs out)))
           (local-visit self #'body
             (if (proof-reference #'id) (local-update name #'rhs facts) facts)
             (cons name self.bound))))))
    (_ (local-opaque% self stx))))

;; Restrict the extra work to groups with a use for index facts.
(defcompile-method (find-local-index calls: calls)
  (::local-index ::find-expression) ((calls : HashTable))
  final:
  (%#ref local-index-ref%)
  (%#lambda false-method)
  (%#case-lambda false-method)
  (%#letrec-values false-method)
  (%#letrec*-values false-method))

(def (local-index-ref% (self :- ::local-index) stx)
  (ast-case stx ()
    ((_ id) (hash-get self.calls (identifier-symbol #'id)))))

;; Seed the worklist from the enclosing body. A first call makes the entry
;; reachable. Each subsequent change must remove a fact, so even mutually
;; recursive groups converge without a limit on the number of iterations.
(def (infer-local-entries (context :- ::proof-context) bindings body)
  (def entries (make-hash-table-eq))
  (def procedures (make-hash-table-eq))
  (def pending [])
  (def (join entry facts)
    (let* ((old (local-entry-facts entry))
           (next (intersect-proof-paths old facts)))
      (when (or (not old) (< (length next) (length old)))
        (local-entry-facts-set! entry next)
        (unless (memq entry pending) (set! pending (cons entry pending))))))
  (def refs (::local-references entries: entries join: join))
  (def paths (::local-paths entries: entries join: join context: context refs: refs))
  ;; The rewrite sees the original lambda again, even if the surrounding
  ;; binding list was reconstructed by the expander.
  (def (register binding)
    (ast-case binding (%#lambda)
      (((id) (%#lambda (arg ...) expr))
       (and (identifier? #'id) (proof-reference #'id) (andmap identifier? #'(arg ...)))
       (let (entry (make-local-entry #'(arg ...) #'expr #f))
         (hash-put! entries (identifier-symbol #'id) entry)
         (hash-put! procedures (stx-e (stx-list-ref binding 1)) entry)))
      (_ (void))))
  (force ::local-paths-bind-methods!)
  (for-each register bindings)
  (for-each (lambda (binding)
              (ast-case binding ()
                ((_ rhs)
                 (unless (hash-get procedures (stx-e #'rhs))
                   (compile-e refs #'rhs)))))
    bindings)
  (local-visit paths body (or context.facts []) [])
  (let loop ()
    (when (pair? pending)
      (let (entry (car pending))
        (set! pending (cdr pending))
        (local-visit paths (local-entry-body entry) (local-entry-facts entry)
          (map identifier-symbol (local-entry-formals entry)))
        (loop))))
  procedures)

;; Only calls can establish entry facts. Lexical scope alone tells us
;; nothing about when an arbitrary closure will run.
(def (lower-proof-lambda% (self :- ::lower-proofs) stx)
  (let (entry (and self.entries (hash-get self.entries (stx-e stx))))
    (xform-lambda% (with-proof-facts self (or (and entry (local-entry-facts entry)) [])) stx)))

;; Analyze each possible entry without carrying facts from the enclosing
;; expression into an arm.
(def (lower-proof-case-lambda% self stx)
  (xform-case-lambda% (with-proof-facts self []) stx))

;; The value expression runs before the write. Use its incoming facts while
;; rewriting it and leave invalidation to the transfer step.
(def (lower-proof-setq% (self :- ::lower-proofs) stx)
  (xform-setq% (with-proof-facts self (or self.facts [])) stx))

;; Module sequences contain separate definitions. Within an expression a
;; nonempty sequence forms a control-flow region.
(def (lower-proof-begin% (self :- ::lower-proofs) stx)
  (if (and self.facts (stx-pair? (stx-cdr stx)))
    (lower-proof-region% self stx)
    (xform-begin% self stx)))

(def (known-proof-test? (self :- ::lower-proofs) test facts)
  (and (pair? facts)
       (apply-predicate-conjuncts test
         call-atoms: (lambda (call)
                       => (:- (Maybe List))
                       (and (find (lambda (p) (equal? (inference-proof-goal p) (cons 'true call))) facts)
                            [call]))
         operations: self.operations lookup: (cut proof-alias <> facts))))

;; Analyze each block with its incoming facts, split at tests and intersect
;; evidence at joins. Rebuild the syntax after visiting the reachable blocks so
;; no graph-specific representation escapes this pass.
(def (lower-proof-region% (self :- ::lower-proofs) expr)
  (def (visit block in)
    (let ((visitor (with-proof-facts self in)) (exit (flow-block-exit block)))
      (if (flow-branch? exit)
        (let (test (flow-branch-test exit))
          (flow-branch-test-set! exit
            (if (and self.rewrite? (known-proof-test? self test in))
              (xform-wrap-source ['%#quote #t] test)
              (compile-e visitor test))))
        (flow-block-expression-set! block (compile-e visitor (flow-block-expression block))))))
  (let (graph (lower-flow-graph expr))
    (analyze-flow-graph graph (or self.facts [])
      (lambda (expr facts) (transfer-proofs expr facts self))
      self.split intersect-proof-paths visit)
    (flow-graph->syntax graph)))

(def (observe-checked-call indexed call source facts)
  ;; A length used directly in a contract is the same extent as a length
  ;; captured in a let. Both observations are invalidated by shrink.
  (for-each
   (lambda (term)
     (match term
       (['value 'extent op container]
        (alet (family (hash-get (indexed-operations-lengths indexed) op))
          (set! facts (observe ['extent container term] source
                        (observe ['fixnum term] source
                          (observe [(indexed-family-kind family) container] source facts))))))
       (else (void))))
   (cdr call))
  (observe (cons 'true call) source facts))

;; Apply the entry predicates and provider helper summaries in check order.
;; A later helper can invalidate an observation made by an earlier one.
(def (assume-predicate-checks (self :- ::lower-proofs) checks)
  (def summaries (optimizer-info-predicates (current-compile-optimizer-info)))
  (foldl
   (lambda (check facts)
     (ast-case check ()
       ((helper arg ...)
        (if (mutable-binding? #'helper) []
          (let* ((name (identifier-symbol #'helper))
                 (out (invalidate-proof-facts (before-opaque-operation self facts) self.effects
                        (cut procedure-has-effect? <> name)))
                 (args (map (lambda (id)
                              (and (identifier? id) (not (mutable-binding? id))
                                   (proof-alias (identifier-symbol id) out)))
                         #'(arg ...)))
                 (atoms (if (andmap identity args)
                          (self.predicates (cons name args))
                          (alet (arms (hash-get summaries name))
                            (instantiate-predicate arms args)))))
            (foldl (cut observe-checked-call self.indexed <> check <>) out (or atoms [])))))))
   (or self.facts []) checks))

(def (improve-loop-site (self :- ::lower-proofs) expr test? before after)
  (and (not (eq? before after))
       (improve-loop-expression self expr test? before after)))

(def (improve-loop-expression (self :- ::lower-proofs) expr test? before after)
  (def (region)
    (improve-loop-region expr before after (cut transfer-proofs <> <> self)
      self.split intersect-proof-paths (cut improve-loop-site self <> <> <> <>)))
  (or (improve-loop-check self expr test? before after)
      ;; An indexed read is often an operand of the loop test or a procedure applied in the body.
      ;; Siblings have unspecified evaluation order, just as in the main pass.
      (ast-case expr (%#if %#begin %#call)
        ((%#if . _) (region))
        ((%#begin . _) (region))
        ((%#call op arg ...)
         (let* ((operands #'(op arg ...))
                (before (::lower-proofs-facts (proof-operand-context (with-proof-facts self before) operands)))
                (after (::lower-proofs-facts (proof-operand-context (with-proof-facts self after) operands)))
                (changed? #f)
                (args (map (lambda (arg)
                             (cond ((improve-loop-site self arg #f before after)
                                    => (lambda (new) (set! changed? #t) new))
                                   (else arg)))
                           operands)))
           (and changed? (xform-wrap-source ['%#call args ...] expr))))
        (_ #f))))

(def (improve-loop-check (self :- ::lower-proofs) expr test? before after)
  (cond
   ((and test? (known-proof-test? self expr after) (not (known-proof-test? self expr before)))
    (xform-wrap-source ['%#quote #t] expr))
   (else
    (alet* ((call (proof-call expr after))
            (op (hash-get (indexed-operations-calls self.indexed) (car call)))
            (goal ['can-lower (car call) (indexed-operation-unchecked op) (cdr call) ...])
            (_ (eq? (inference-answer-status (inference-query self.rules after goal)) 'proven))
            (_ (not (eq? (inference-answer-status (inference-query self.rules before goal)) 'proven))))
      (lower-indexed-call expr (stx-cdr (stx-cdr expr)) call op after self.rules #t)))))

(def (proven-procedure-result? proc target)
  ;; A bare Fn binding has only passed procedure?. Use implementation results.
  (def (proves? type)
    (cond ((!case-lambda? type) (andmap proves? (!case-lambda-clauses type)))
          ((and (!procedure? type) (not (!fn? type)))
           (!type-subtype? (optimizer-signature-return-type proc (!procedure-signature type)) target))
          (else #f)))
  (or (eq? (!type-id target) 't) (proves? (apply-basic-expression-type proc))))

(def (lower-template-argument (self :- ::lower-proofs) stx body family index (mutator #f) (result? #f) (slot-type #f))
  (def facts (or self.facts []))
  (ast-case body (%#let-values)
    ((%#let-values (((owner) receiver) ((candidate) value)) _)
     (or (alet* ((owner (proof-operand #'receiver))
                 (value (proof-operand #'value)))
           (let (goal ['template-input (proof-alias owner facts) family
                       (if result? [result: index] index) (proof-alias value facts)])
             (find (lambda (p) (equal? goal (inference-proof-goal p))) facts)))
         (and slot-type
              (let ((target (basic-expression-type-annotation-typedecl stx [#'@type slot-type]))
                    (shape (apply-template-shape #'value facts: facts)))
                (or (and shape (eq? family (cadr shape))
                         (eq? (car shape) (proof-alias (proof-operand #'receiver) facts))
                         (structural-value-matches? stx (caddr shape) target))
                    (let (actual (path-operand-type self #'value facts))
                      (and (!class? actual) (memq (!type-id actual) '(false null))
                           (structural-value-matches? stx actual target))))))
         ;; A concrete receiver identifies its type arguments.
         (alet* ((klass (apply-basic-expression-type #'receiver))
                 (_ (!class? klass))
                 (view (!application-view klass family))
                 (types (!application-arguments view))
                 (_ (< index (length types))))
           (let (target (list-ref types index))
             (cond
              ((eq? (!type-id target) 't) #t)
              (result? (proven-procedure-result? #'value target))
              ;; The concrete Fn input checker tests procedure? at runtime.
              ;; This proof discharges that test alone.
              ((and (not mutator) (!fn? target))
               (!type-subtype? (path-operand-type self #'value facts)
                               (optimizer-resolve-class stx 'procedure::t)))
              (else (!type-subtype? (path-operand-type self #'value facts) target))))))
     (let (use (if mutator
                 ['%#call ['%#ref mutator] ['%#ref #'owner] ['%#ref #'candidate]]
                 ['%#ref #'candidate]))
       (compile-e self (xform-wrap-source ['%#let-values (stx-list-ref body 1) use] stx))))
    (_ (compile-e self body))))

(def (lower-spine-traversal (self :- ::lower-proofs) expr)
  ;; Even an unconstrained element type carries a properness proof.
  ;; A projection can seed a traversal just as a checked binding can.
  (def (seed-type seed)
    (ast-case seed (%#begin-annotation @type %#ref %#call)
      ((%#begin-annotation (@type _) _) (eligible-type seed))
      ((%#ref _) (and (pair? self.facts) (eligible-type seed)))
      ((%#call . _) (and (pair? self.facts) (eligible-type seed)))
      (_ #f)))
  (def (eligible-type seed)
    (alet* ((facts (or self.facts []))
            (type (or (projected-shape seed facts) (path-operand-type self seed facts)))
            (_ (spine-type? type))
            (_ (loop-preserves-shape? self expr type)))
      type))
  (alet (facts (loop-spine-inputs expr seed-type proof-operator structural-value-matches?))
    (and (pair? facts) (lower-proof-loop self expr facts))))

(def (lower-proof-loop (self :- ::lower-proofs) expr facts)
  (if (not facts) (compile-e self expr)
    (ast-case expr ()
      ((app (rec (((id) proc)) ref) init ...)
       (let* ((outer (proof-operand-context self (stx-cdr expr)))
              (init (map (cut compile-e outer <>) #'(init ...)))
              (proc (parameterize ((current-compile-local-env (xform-let-locals [#'id])))
                      (xform-lambda% (with-proof-facts self facts) #'proc))))
         (xform-wrap-source [#'app [#'rec [[#'(id) proc]] #'ref] init ...] expr))))))

;; Attribute a residual traversal to a loop parameter even when expansion
;; has introduced temporary bindings for the argument and its check.
(def (with-loop-parameters (self :- ::lower-proofs) expr)
  (ast-case expr (%#call %#letrec-values %#lambda)
    ((%#call (%#letrec-values (((loop) (%#lambda (formal ...) body))) _) . _)
     (and self.rewrite? (warning-setting 'traversal))
     (let (inner (struct-copy self) :- ::lower-proofs)
       (set! inner.traversals
         (foldl (lambda (id names)
                  (if (identifier? id)
                    (cons [(identifier-symbol id) id #'loop #'body] names)
                    names))
           self.traversals #'(formal ...)))
       inner))
    (_ self)))

;; Only search when a scan survives. A check confined to an exit arm
;; (e.g. validating the finished accumulator) runs once per traversal.
(defcompile-method (find-repeating-scan loop: loop site: site)
  (::repeating-scan ::find-expression) (loop site)
  final:
  (%#if repeating-scan-if%)
  (%#begin-annotation repeating-scan-annotation%))

(def (repeating-scan-if% (self :- ::repeating-scan) expr)
  (def (repeats? branch)
    (and (compile-e self branch) (apply-find-var-refs branch ids: [self.loop])))
  (ast-case expr ()
    ((_ test yes no)
     (or (compile-e self #'test) (repeats? #'yes) (repeats? #'no)))))

(def (repeating-scan-annotation% (self :- ::repeating-scan) expr)
  (or (eq? (stx-e expr) (stx-e self.site)) (apply-begin-annotation% self expr)))

(def (warn-repeated-traversal (self :- ::lower-proofs) stx target value facts)
  (alet* ((_ (pair? self.traversals))
          (_ (spine-type? target))
          (ref (proof-result-reference value))
          (entry (agetq (proof-alias ref facts) self.traversals)))
    (with ([id loop body] entry)
      (when (and (find-repeating-scan body loop: loop site: stx)
                 (apply-find-var-refs body ids: [loop]))
        (compile-warning 'traversal "Potentially quadratic contract check on loop argument"
          (if (AST-locat stx) stx id) (stx-e id))))))

;; Dispatch obligations emitted by the prelude. Each proof discharges only the
;; marked check. Keep other checks and the producer's evaluation, and scope
;; entry assumptions to the implementation that receives them.
(def (lower-proof-annotation% (self :- ::lower-proofs) expr)
  (ast-case expr (@loop @assume-predicates @result-check @structural-check @component-read @template-argument @template-inputs @template-procedure-result @procedure-result @template-membership %#let-values %#call)
    ((_ ((key . args) . rest) _)
     (with-body-pragmas expr #'((key . args) . rest)
       (lambda () (xform-begin-annotation% self expr))))
    ;; A live component proof discharges only the result guard. The accessor
    ;; still checks its own preconditions, including any index bounds.
    ((_ (@component-read type) (%#let-values (((_) read)) _))
     (and self.rewrite?
          (!type-subtype? (path-operand-type self #'read (or self.facts []))
                          (optimizer-admit-type expr (stx-e #'type))))
     (xform-wrap-source ['%#begin-annotation #'(@type type) (compile-e self #'read)] expr))
    ((_ (@template-membership family) (%#call _ value))
     (and self.rewrite? (atomic-operand? #'value)
          (!application-view (apply-basic-expression-type #'value) (stx-e #'family)))
     (xform-wrap-source ['%#quote #t] expr))
    ((_ (@procedure-result type) (%#let-values (((_) proc)) _))
     (and self.rewrite? (proven-procedure-result? #'proc
                         (basic-expression-type-annotation-typedecl expr #'(@type type))))
     (compile-e self #'proc))
    ((_ (@template-procedure-result family index) body)
     (if self.rewrite?
       (lower-template-argument self expr #'body (stx-e #'family) (stx-e #'index) #f #t)
       (compile-e self #'body)))
    ((_ (@template-argument family index mutator type) body)
     (if self.rewrite?
       (lower-template-argument self expr #'body (stx-e #'family) (stx-e #'index) #'mutator #f #'type)
       (compile-e self #'body)))
    ((_ (@template-argument family index mutator) body)
     (if self.rewrite?
       (lower-template-argument self expr #'body (stx-e #'family) (stx-e #'index) #'mutator)
       (compile-e self #'body)))
    ((_ (@template-argument family index) body)
     (if self.rewrite?
       (lower-template-argument self expr #'body (stx-e #'family) (stx-e #'index))
       (compile-e self #'body)))
    ((_ (@template-inputs check ...) body)
     (let (facts (foldl (lambda (check facts)
                          (ast-case check ()
                            ((owner-id family index id)
                             (let ((owner (proof-reference #'owner-id)) (value (proof-reference #'id)))
                               (if (and owner value)
                                 (let* ((receiver (proof-alias owner facts))
                                        (id (proof-alias value facts))
                                        (index (syntax->datum #'index))
                                        (family (stx-e #'family))
                                        (facts (observe ['template-input receiver family index id] check facts)))
                                   (or (alet* ((_ (fixnum? index))
                                               (binding (compile-resolve-identifier #'owner-id))
                                               (meta (runtime-binding-type binding))
                                               (type (optimizer-admit-type check meta))
                                               (view (!application-view type family)))
                                         (observe ['template-shape id receiver family
                                                   (list-ref (!application-arguments view) index)] check facts))
                                       facts))
                                 facts)))))
                        (or self.facts []) #'(check ...)))
       (compile-e (with-proof-facts self facts) #'body)))
    ((_ @loop body)
     (let* ((self (with-loop-parameters self #'body) :- ::lower-proofs)
            (peeled
              (and self.rewrite?
                   (peel-proof-loop #'body self.facts (cut transfer-proofs <> <> self) self.split intersect-proof-paths
                     (lambda (facts args)
                       (::lower-proofs-facts (proof-operand-context (with-proof-facts self facts) args)))
                     (cut improve-loop-site self <> <> <> <>) self.rules
                     (lambda (expr facts) (alet (term (proof-operand expr)) (proof-alias term facts)))
                     proof-call (cut lower-proof-loop self <> <>)))))
       (cond
        ((or peeled (and self.rewrite? (lower-spine-traversal self #'body)))
         => (lambda (loop) (xform-wrap-source ['%#begin-annotation #'@loop loop] expr)))
        (else (xform-begin-annotation% self expr)))))
    ((_ (@structural-check) body)
     (if self.rewrite?
       (lower-structural-check self expr #'body)
       (compile-e self #'body)))
    ((_ (@result-check) body)
     (lower-result-check self expr #'body))
    ((_ (@assume-predicates check ...) body)
     (parameterize ((current-compile-path-type (assumed-predicate-path #'(check ...))))
       (xform-begin-annotation%
        (with-proof-facts self (assume-predicate-checks self #'(check ...))) expr)))
    ((_ ann _)
     (let (facts (or self.facts []))
       (xform-begin-annotation%
        (with-proof-facts self
          (invalidate-proof-facts facts self.effects
            (lambda (p) (memq (proof-effect-name p) (annotation-effects #'ann)))))
        expr)))))

;; The fill and every store must establish the same element contract.
;; A use other than the receiver of a declared setter can expose the fresh
;; storage. Stop there, without trying to follow aliases or count iterations.
(defcompile-method (find-unproved-store id: id setters: setters element: element)
  (::unproved-store ::find-expression)
  (id setters element)
  final:
  (%#ref  unproved-store-ref%)
  (%#call unproved-store-call%))

;; An otherwise unaccounted use of the fresh binding can expose the storage.
;; Report it as a barrier to the construction proof.
(def (unproved-store-ref% (self :- ::unproved-store) stx)
  (ast-case stx ()
    ((_ id) (compile-free-identifier=? self.id #'id))))

;; Accept a known setter on the tracked object only when the stored value fits
;; the element type and neither operand exposes the object.
(def (unproved-store-call% (self :- ::unproved-store) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref op) (%#ref id) index value)
     (and (compile-free-identifier=? self.id #'id)
          (memq (proof-operator #'op) self.setters))
     (or (not (!type-subtype? (apply-basic-expression-type #'value) self.element))
         (compile-e self #'index)
         (compile-e self #'value)))
    (_ (find-body% self stx))))

(def (proved-filled-storage? expr element rule)
  (def (filled? init)
    (ast-case init (%#call %#ref)
      ((%#call (%#ref op) _ fill)
       (and (eq? (proof-operator #'op) (car rule))
            (!type-subtype? (apply-basic-expression-type #'fill) element)))
      (_ #f)))
  ;; Flow lowering can nest begins. Check the prefix at each level and
  ;; require the actual result to be the original binding.
  (def (returns? id body)
    (ast-case body (%#begin %#ref)
      ((%#ref result) (compile-free-identifier=? id #'result))
      ((%#begin step ... tail)
       (and (returns? id #'tail)
            (not (find-unproved-store #'(%#begin step ...)
                   id: id setters: (cdr rule) element: element))))
      (_ #f)))
  ;; A value stored earlier may itself have been mutated since the store.
  (and (not (structural-type? element))
       (let loop ((expr expr))
         (ast-case expr (%#let-values)
           ((%#let-values (binding ...) body)
            (or (ormap (lambda (binding)
                         (ast-case binding ()
                           (((id) init)
                            (and (identifier? #'id) (filled? #'init)
                                 (proof-reference #'id) (returns? #'id #'body)))
                           (_ #f)))
                  #'(binding ...))
                (loop #'body)))
           (_ (filled? expr))))))

;; A nominal join can forget that both arms satisfy the requested union.
;; Widen each proven arm to the target before joining. Keep this local to
;; the check so unrelated inference does not accumulate unions of branches.
(defcompile-method (apply-union-result-type target: target)
  (::union-result-type ::raw-expression-type) (target) final:
  (%#if union-result-if%))

(def (union-result-if% (self :- ::union-result-type) stx)
  (expression-type-if stx
    (lambda (branch)
      (let (actual (compile-e self branch))
        (if (!type-subtype? actual self.target) self.target actual)))))

;; The expander supplies the complete check. Keep its failure continuation
;; and evaluate the producer once, even when only one operand needs checking.
(def (lower-structural-check (self :- ::lower-proofs) stx body)
  (def facts (or self.facts []))
  ;; Flow analysis transfers the rewritten expression. Retain the marker
  ;; on residual checks so their normal continuation learns the result.
  (def (residual) (xform-begin-annotation% self stx))
  (def (established rhs target)
    (xform-wrap-source ['%#begin-annotation ['@type target] (compile-e self rhs)] body))
  (def (proved? expr target)
    (or (ast-case expr (%#ref)
          ((%#ref id)
           (alet* ((binding (compile-resolve-identifier #'id))
                   (_ (module-binding? binding))
                   (_ (not (pgetq volatile: (binding-properties binding))))
                   (declared (runtime-binding-type binding))
                   (_ (method-ref declared ':type)))
             (!type-subtype? (optimizer-admit-type expr declared) target)))
          (_ #f))
        ;; The target chooses the grouping only. Infer each field from
        ;; the actual prepends before comparing it with the contract.
        (alet (actual (ast-case expr (%#begin-annotation @loop %#ref)
                        ((%#ref id)
                         (spine-type? target)
                         (or (path-reference-type #'id facts #f)
                             (path-operand-type self expr facts)))
                        ((%#begin-annotation @loop loop)
                         (spine-type? target)
                         (loop-construction-type self #'loop (!application-constructor target)))
                        (_ (path-operand-type self expr facts))))
          (or (!type-subtype? actual target)
              (structural-value-matches? expr actual target)))))
  (ast-case body (%#let-values %#begin-annotation @type %#if %#call %#ref)
    ((%#begin-annotation (@type type)
       (%#let-values (((id) rhs)) (%#if (%#call pred (%#ref _)) pass fail)))
     (let ((target (basic-expression-type-annotation-typedecl body #'(@type type)))
           (value (result-expression #'rhs)))
       (cond
        ((or (proved? value target)
             (and (!union? target)
                  (andmap !class? (!union-members target))
                  (!type-subtype? (apply-union-result-type value target: target) target)))
         (established #'rhs #'type))
        ;; Lower the producer once before inspecting its stores. Traversal
        ;; arguments can supply projected element types inside the body.
        ((and (!application? target)
              (structural-rule (!application-constructor target) 'filled-storage))
         => (lambda (rule)
              (let (checked (residual))
                (ast-case checked (%#begin-annotation %#let-values)
                  ((%#begin-annotation _ (%#begin-annotation ann (%#let-values (((_) result)) _)))
                   (if (proved-filled-storage? #'result (car (!application-arguments target)) rule)
                     (xform-wrap-source ['%#begin-annotation #'ann #'result] body)
                     checked))))))
        (else
         (ast-case value (%#call %#ref)
           ((%#call (%#ref op) arg ...)
            (and (!application? target) (not (mutable-binding? #'op)))
            (or (apply-call-rule #'op 'check-result-elements #'(arg ...)
                  (cut path-operand-type self <> facts)
                  (lambda (rule)
                    (with ([family selection] rule)
                      (and (eq? family (!application-constructor target))
                           (alet (args (call-rule-operands selection #'(arg ...)))
                             ;; Moving a residual predicate across the producer
                             ;; is valid for simple reads. Re-read only a stable
                             ;; operand, preserving the original failure irritant.
                             (and (andmap
                                   (lambda (arg)
                                     (ast-case arg (%#quote %#ref)
                                       ((%#ref _) #t)
                                       ((%#quote _) #t)
                                       (_ #f)))
                                   #'(arg ...))
                                  (match (filter (lambda (arg) (not (proved? arg target))) args)
                                    ([] (established #'rhs #'type))
                                    ([arg]
                                     (and (atomic-operand? arg)
                                          (compile-e self
                                            (xform-wrap-source
                                             ['%#begin-annotation #'(@type type)
                                              ['%#let-values [[#'(id) #'rhs]]
                                               ['%#if ['%#call #'pred arg] #'pass #'fail]]]
                                             body))))
                                    (else #f))))))))
                (residual)))
           (_
            (begin
              (warn-repeated-traversal self stx target value facts)
              (residual))))))))
    (_ (residual))))

(def (lower-result-check (self :- ::lower-proofs) expr body)
  ;; Check each normal exit of a conditional at its original continuation.
  ;; A proved recursive branch can then make its call in tail position even
  ;; when a different branch still needs the runtime predicate.
  (def (check-exit value id fallback)
    (let (tmp (generate-runtime-temporary))
      (xform-wrap-source
       ['%#begin-annotation ['@result-check]
        ['%#let-values [[[tmp] value]]
         (apply-expression-subst fallback id: id new-id: tmp)]]
       value)))
  (ast-case body (%#let-values %#if %#call %#ref)
    ((%#let-values (((id) rhs))
       (%#if (%#call (%#ref pred) (%#ref arg)) (%#ref result) fail))
     (and (compile-free-identifier=? #'id #'arg) (compile-free-identifier=? #'id #'result))
     (let* ((facts (or self.facts []))
            (out (transfer-proofs #'rhs facts self))
            (name (identifier-symbol #'id))
            (pred (fixed-predicate-name #'pred))
            (source (result-expression #'rhs))
            (known (and out pred (bind-rhs self #'id source out)))
            (goal (and known ['true pred (proof-alias name known)]))
            (nominal (and goal (nominal-predicate-class pred)))
            (status (and goal
                         (if (and nominal (!type-subtype? (apply-basic-expression-type source) nominal))
                           'proven
                           (inference-answer-status (inference-query self.rules known goal))))))
       (case status
         ((refuted) (raise-compile-error "Return value violates its declared predicate" expr pred))
         ((proven) (if self.rewrite? (compile-e self #'rhs) (compile-e self body)))
         (else
          (cond
           ((and pred (ast-case source (%#if) ((%#if . _) source) (_ #f)))
            => (lambda (branch)
                 (ast-case branch ()
                   ((_ test yes no)
                    (compile-e self
                      (xform-wrap-source
                       ['%#if #'test
                        (check-exit #'yes #'id (stx-list-ref body 2))
                        (check-exit #'no #'id (stx-list-ref body 2))]
                       branch))))))
           (else (compile-e self body)))))))
    (_ (compile-e self body))))

;; Looking up the operator does not invoke it. If just one operand can
;; compute, it sees the entry facts regardless of evaluation order. The
;; ordinary transfer still accounts for the effects of the whole call.
(def (operand-evaluation-context (self :- ::lower-proofs) operands)
  (let loop ((rest operands) (seen? #f))
    (cond
     ((null? rest) (with-proof-facts self (or self.facts [])))
     ((memq (stx-car-e (car rest)) '(%#ref %#quote %#lambda %#case-lambda))
      (loop (cdr rest) seen?))
     (seen? (proof-operand-context self operands))
     (else (loop (cdr rest) #t)))))

;; Rewrite operands with evidence that remains valid regardless of which sibling
;; the backend evaluates first.
(def (lower-proof-operands% self stx)
  (xform-operands (operand-evaluation-context self (stx-cdr stx)) stx))

(def (check-argument-predicates! (self :- ::lower-proofs) expr args checks)
  (let (facts (or (::lower-proofs-facts (proof-operand-context self args)) []))
    (for-each
     (lambda (check)
       (with ([arity position pred] check)
         (when (= arity (length args))
           (alet (operand (proof-operand (list-ref args position)))
             (let* ((value (proof-alias operand facts))
                    (known (if (exact-integer? value)
                             (observe ['integer-literal value value] expr facts)
                             facts))
                    (answer (inference-query self.rules known ['true pred value])))
               (when (eq? (inference-answer-status answer) 'refuted)
                 (raise-compile-error "Argument violates its declared predicate" expr
                                      (1+ position) pred value)))))))
     checks)))

;; An effect reaches the continuation only along a normally returning path.
;; #f is unreachable, [] is clean, and a nonempty path carries the effect.
(def (effect-on-normal-return? expr mentions?)
  (def (join left right)
    (if (pair? left) left (or right left)))
  (def (analyze expr path)
    (flow-analysis-normal
     (analyze-flow-graph (lower-flow-graph expr) path
       transfer (lambda (_ path) (values path path)) join)))
  (def (transfer expr path)
    (ast-case expr (%#begin %#if)
      ((%#begin first . _) (analyze expr path))
      ((%#if . _) (analyze expr path))
      ;; Bindings stay opaque to the enclosing graph. All initializers must
      ;; return before the body runs. Their effect union is order independent.
      ((form ((_ rhs) ...) body)
       (memq (stx-e #'form) '(%#let-values %#letrec-values %#letrec*-values))
       (let loop ((rest #'(rhs ...)) (path path))
         (if (null? rest)
           (transfer #'body path)
           (alet (out (transfer (car rest) path))
             (loop (cdr rest) out)))))
      (_ (cond
          ((!abort? (apply-basic-expression-type expr)) #f)
          ((or (pair? path) (mentions? expr)) '(effect))
          (else path)))))
  (and (mentions? expr) (pair? (transfer expr []))))

;; Only a normal return can lead to the next element. A write to a
;; different kind of container can still affect a nested component.
(def (traversal-writes? proc effects writers?)
  (def (writes? expr)
    (ormap (lambda (policy)
             (and (memq 'product-shape (proof-effect-relations policy))
                  (writers? (proof-effect-name policy))
                  (apply-mentions-effect expr policy: policy)))
           effects))
  (ast-case proc (%#lambda)
    ((%#lambda _ body) (effect-on-normal-return? #'body writes?))))

;; A literal procedure with a known invocation point can start with the
;; facts established there. Other closures still start with an empty path.
(def (lower-invoked-lambda self expr proc facts)
  (let (outer (operand-evaluation-context self (stx-cdr expr)))
    (def (visit arg)
      (if (eq? arg proc)
        (xform-lambda% (with-proof-facts self facts) arg)
        (compile-e outer arg)))
    (xform-wrap-source (cons '%#call (map visit (stx-cdr expr))) expr)))

;; An unchanged accumulator can be a result on one arm. Assume the seed's
;; nominal type for this query only and require every exit to preserve it.
(def (accumulator-type proc inputs position seed)
  (or (and (!class? seed)
           (ast-case proc (%#lambda)
             ((%#lambda (formal ...) body)
              (alet* ((id (list-ref #'(formal ...) position))
                      (_ (identifier? id))
                      (name (proof-reference id)))
                (parameterize ((current-compile-path-type [(cons name seed)]))
                  (alet (result (apply-basic-expression-type #'body))
                    (and (!type-subtype? result seed) seed)))))))
      (union-type [seed (invocation-result-type proc inputs)])))

;; By default each trailing sequence supplies one argument. An explicit
;; layout can select an input twice, splice elements or thread an accumulator.
;; The latter can be either the seed or a previous result of the procedure.
(def (lower-element-arguments (self :- ::lower-proofs) expr id args rule)
  (with ([index family . layout] rule)
    (alet* ((n (length args))
            (_ (> n (fx1+ index)))
            (_ (or (null? layout) (= n (car layout))
                   (and (> n (car layout)) (memq 'elements (cdr layout)))))
            (proc (argument-lambda self.refinement.calls (list-ref args index)))
            (_ (not (traversal-writes? proc self.effects (cut family-writer? family <>)))))
      (def facts [])
      (def (operand-type arg) (path-operand-type self arg (or self.facts [])))
      (def (element arg)
        (alet (type (operand-element-type id arg args family operand-type))
          (if (and (structural-type? type)
                   (traversal-writes? proc self.effects (cut shape-affected? type <>)))
            (without-structure type)
            type)))
      (def (sources rest position)
        (match rest
          ([] [])
          (['accumulator i . tail] (cons ['accumulator i position] (sources tail (fx1+ position))))
          (['elements i . tail] (append (drop (iota n) i) (sources tail (+ position (- n i)))))
          ([i . tail] (cons i (sources tail (fx1+ position))))))
      (def inputs (if (null? layout) (drop args (fx1+ index)) (sources (cdr layout) 0)))
      (def (input source)
        (match source
          (['accumulator i position]
           (accumulator-type proc inputs position (apply-basic-expression-type (list-ref args i))))
          (i (element (list-ref args i)))))
      (refine-local-arguments! self.refinement proc inputs
        (if (null? layout) element input)
        ;; Entry checks in the body can use the input through a let alias
        ;; before the next type refinement pass has visited that binding.
        (lambda (relation formal type)
          (alet (name (and (eq? proc (list-ref args index)) (proof-reference formal)))
            (set! facts (observe [relation name type] expr facts)))))
      (and (pair? facts)
           (lower-invoked-lambda self expr proc facts)))))

(def (lower-immediate-thunk (self :- ::lower-proofs) expr args rule)
  (with ([arity index] rule)
    (and (= arity (length args)) (andmap structural-operand-stable? args)
         (let (proc (list-ref args index))
           (ast-case proc (%#lambda)
             ((%#lambda () _)
              (lower-invoked-lambda self expr proc self.facts))
             (_ #f))))))

;; Capture the shape at the instant a tuple is made. A sibling may be
;; evaluated last and mutate the spine, so intersect its effects first.
;; Only these results acquire annotations, never the underlying binding.
(def (lower-values-call (self :- ::lower-proofs) expr op args)
  (def outer (proof-operand-context self args))
  (def facts (::proof-context-facts outer))
  (def changed? #f)
  (def (component arg)
    (let ((body (compile-e outer arg))
          (shape (ast-case arg (%#ref)
                   ((%#ref id) (path-reference-type #'id facts #f))
                   (_ (projected-shape arg facts)))))
      (if (spine-type? shape)
        (begin
          (set! changed? #t)
          (xform-wrap-source ['%#begin-annotation ['@type (optimizer-type-expression shape #t)] body] arg))
        body)))
  (let* ((fields (map component args))
         (result (xform-wrap-source ['%#call op fields ...] expr)))
    (when changed?
      (set! self.refinement.changed? #t)
      (hash-put! self.projections expr (apply-basic-expression-type result))
      (set-box! self.tuple-changed? #t))
    result))

;; Use the operation's declarations to select a proof strategy. A predicate
;; query can fold in either direction. A checked operation needs all its
;; preconditions before it can use an unchecked entry. Record any newly
;; established projection type for the next refinement round.
(def (lower-proof-call% (self :- ::lower-proofs) expr)
  (ast-case expr (%#ref)
    ((_ (%#ref id) arg ...)
     (let* ((name (identifier-symbol #'id))
            (op (hash-get (indexed-operations-calls self.indexed) name))
            (args #'(arg ...)))
       ;; Carry the projected type forward independently of the accessor's
       ;; own preconditions. An indexed read can still discharge its bounds.
       ;; A match tests pair? before reading a field. That nominal fact
       ;; must not hide the live element type of the same spine.
       (def (component-input arg)
         (or (alet* ((operand (proof-operand arg))
                     (source (proof-alias operand self.facts)))
               (ormap (lambda (p)
                        (match (inference-proof-goal p)
                          (['product-shape owner type erased:] (and (eq? source owner) type))
                          (else #f)))
                 self.facts))
             (path-operand-type self arg self.facts)))
       ;; Infer the result from the shape at the call, before the call's
       ;; own writes invalidate its inputs. Never use erased entry shapes
       ;; as evidence for the elements of a returned container.
       (def (element-result)
         (alet* ((_ (element-union-operation? name))
                 (_ (andmap atomic-operand? args))
                 (type (apply-call-result-rule expr #'id args
                         (cut path-operand-type self <> self.facts))))
           (and (not (equal? type (apply-basic-expression-type expr))) type)))
       (def (projected-type)
         (or (and (hash-get (optimizer-info-component-operations (current-compile-optimizer-info)) name)
                  (andmap atomic-operand? args)
                  (apply-call-result-rule expr #'id args component-input))
             (element-result)
             (alet (type (projected-shape expr self.facts))
               (and (not (structural-type? type)) type))))
       (def (project body (type (and (pair? self.facts) (proof-operator #'id) (projected-type))))
         (cond
          ;; Verify the original call at both optimization levels. The
          ;; shared implementation still needs the accessor's own checks.
          ((!parameter? type)
           (hash-put! self.projections expr type)
           body)
          ;; O0 also refines the analysis tree for SSXI, then emits the
          ;; original guarded tree without these annotations.
          ((and type (or self.rewrite? (!application? type) (!values? type))
                (not (eq? (!type-id type) 't)))
           (set! self.refinement.changed? #t)
           (xform-wrap-source ['%#begin-annotation ['@type (optimizer-type-expression type #t)] body] expr))
          (else body)))
       (alet (checks (hash-get (indexed-operations-arguments self.indexed) name))
         (check-argument-predicates! self expr args checks))
       (cond
        ((and (eq? name 'values) (pair? args) (pair? (cdr args)) (pair? self.facts))
         (lower-values-call self expr (stx-list-ref expr 1) args))
        ((alet (rule (structural-rule name '(element-arguments traversal-arguments)))
           (and (proof-operator #'id) (lower-element-arguments self expr #'id args rule))))
        ((and (pair? self.facts)
              (alet (rule (structural-rule name 'immediate-thunk))
                (and (proof-operator #'id) (lower-immediate-thunk self expr args rule)))))
        ((and self.rewrite? (pair? self.facts) (andmap atomic-operand? args)
              (structural-unchecked-entry #'id args
                (cut projection-operand-type self <> self.facts)))
         => (lambda (raw) (project (xform-wrap-source ['%#call ['%#ref raw] args ...] expr))))
        ((and self.rewrite? (pair? self.facts)
              (hash-get (indexed-operations-queries self.indexed) name)
              (proof-call expr self.facts))
         => (lambda (call)
              (let* ((relation (hash-get (indexed-operations-queries self.indexed) name))
                     (answer (inference-query self.rules self.facts (cons relation (cdr call)))))
                (case (inference-answer-status answer)
                  ((proven) (xform-wrap-source ['%#quote #t] expr))
                  ((refuted) (xform-wrap-source ['%#quote #f] expr))
                  (else (lower-proof-operands% self expr))))))
        ((and self.rewrite? self.arithmetic (pair? self.facts)
              (self.arithmetic name expr args self.facts))
         => (lambda (result) (project (car result) (cdr result))))
        ((and op (fx= (length args) (if (indexed-operation-setter? op) 3 2))
              (proof-call expr self.facts))
         => (lambda (call)
              (project (lower-indexed-call expr args call op (or self.facts []) self.rules self.rewrite?))))
        ;; A nested producer can supply the payload proof as well. Bind it
        ;; once when the other operands are stable reads or numeric literals.
        ((and op (indexed-operation-setter? op) (= (length args) 3)
              (proof-operand (car args)) (proof-operand (cadr args))
              (or (apply-result-predicate (caddr args) results: (indexed-operations-results self.indexed))
                  (pair? (self.nominal-predicates (caddr args)))))
         (let (tmp (generate-runtime-temporary))
           ;; This binding is introduced after local type collection.
           (alet (type (apply-basic-expression-type (caddr args)))
             (optimizer-declare-type! tmp type #t))
           (compile-e self
             (xform-wrap-source
              ['%#let-values [[[tmp] (caddr args)]]
               ['%#call ['%#ref #'id] (car args) (cadr args) ['%#ref tmp]]]
              expr))))
        (else (project (lower-proof-operands% self expr))))))
    (_ (lower-proof-operands% self expr))))

;; Establish structural results at destructuring, subject to the same
;; invalidations as a checked single-valued producer.
(def (bind-values-shapes self hd rhs facts)
  (for-each-values-input hd rhs
    (lambda (id arg)
      (set! facts (bind-rhs self id arg facts)))
    (lambda (id field)
      (alet (name (proof-reference id))
        (set! facts (observe ['product-shape name field] rhs facts)))))
  facts)

;; Transfer facts through the initializer before associating its result with the
;; new name. An aborting producer cannot establish facts for the body.
(def (lower-proof-let% (self :- ::lower-proofs) expr)
  (ast-case expr ()
    ((_ (((id) rhs)) body)
     (identifier? #'id)
     (let* ((facts (or self.facts []))
            (new-rhs (compile-e (with-proof-facts self facts) #'rhs))
            (out (transfer-proofs #'rhs facts self))
            (new-body (if out
                        (compile-e (with-proof-facts self (bind-rhs self #'id #'rhs out)) #'body)
                        #'body)))
       (xform-wrap-source ['%#let-values [[#'(id) new-rhs]] new-body] expr)))
    ;; Parallel initializers see the same incoming facts. Publish their
    ;; results only in the body, discounting effects from siblings that
    ;; might run later (e.g. a shrink after a length observation).
    ((_ ((hd rhs) ...) . _)
     (let* ((outer (proof-operand-context self #'(rhs ...)))
            (facts (::lower-proofs-facts outer))
            (out (foldl (lambda (hd rhs out)
                          (ast-case hd ()
                            ((id) (identifier? #'id) (bind-rhs outer #'id rhs out))
                            (_ (bind-values-shapes outer hd rhs out))))
                   facts #'(hd ...) #'(rhs ...))))
       (xform-let-values% outer expr
         (if (eq? out facts) outer
           (proof-operand-context (with-proof-facts outer out) #'(rhs ...))))))))

;; Account for effects of all recursive initializers before using the incoming
;; facts within the group.
(def (lower-proof-letrec% (self :- ::lower-proofs) expr)
  (def (candidate? rhs)
    (ast-case rhs (%#lambda)
      ((%#lambda (arg ...) body)
       (find-local-index #'body calls: self.indexed.calls))
      (_ #f)))
  (ast-case expr (%#ref)
    ;; Named let passes the procedure to an outer call. Its induction
    ;; analysis already has access to the initial arguments.
    ((_ ((_ rhs)) (%#ref _))
     (xform-letrec-values% (proof-operand-context self [#'rhs]) expr))
    ((_ ((hd rhs) ...) body)
     (let (outer (proof-operand-context self #'(rhs ...)))
       (if (and self.rewrite? (ormap candidate? #'(rhs ...)))
         (let (next (struct-copy outer) :- ::lower-proofs)
           (set! next.entries (infer-local-entries outer #'((hd rhs) ...) #'body))
           (xform-letrec-values% next expr))
         (xform-letrec-values% outer expr))))))

;; A successful conjunction establishes its leading comparisons even
;; when a later test is opaque. Keep only facts about stable operands
;; here. A projection such as a length might already have changed.
;; This weaker summary never authorizes skipping the test itself.
(def (observed-conjuncts test predicates operations lookup)
  (or (apply-predicate-conjuncts test call-atoms: predicates operations: operations lookup: lookup)
      (ast-case test (%#if %#quote)
        ((%#if lhs _ (%#quote #f))
         (filter (lambda (atom) (not (ormap pair? atom)))
           (observed-conjuncts #'lhs predicates operations lookup)))
        (_ []))))

(def (infer-source-checks stx
                          (rules      : HashTable)
                          rewrite?
                          (call-atoms : (Fn (List) (Maybe List)))
                          refinement projections arithmetic)
  (def operations (proof-value-operations rules))
  (def effects (infer-proof-effects! stx rules (::refine-type-info-writes refinement)))
  (def indexed (collect-indexed-operations rules))
  (def (test-facts test facts)
    ;; A successful structural predicate establishes the same mutable shape
    ;; as a checked formal. Pair writes invalidate both observations.
    (let (facts
           (match (proof-call test facts)
             ([pred name]
              (if (and (symbol? name) (hash-get (indexed-operations-queries indexed) pred))
                (let (type (unary-predicate-domain pred))
                  (if (!application? type)
                    (observe ['product-shape name type] test facts)
                    facts))
                facts))
             (else facts)))
      (foldl (cut observe-checked-call indexed <> test <>)
        facts (observed-conjuncts test call-atoms operations (cut proof-alias <> facts)))))

  (def (false-edge test facts)
    (match (proof-call test facts)
      ([op x y] (observe ['false op x y] test facts))
      ([excluded x]
       (foldl
        (lambda (proof out)
          (match (inference-proof-goal proof)
            (['true (? (cut eq? <> any-of:)) p q y]
             (let (other (and (equal? x y) (cond ((eq? p excluded) q) ((eq? q excluded) p) (else #f))))
               (if other
                 (foldl (lambda (atom f) (observe (cons 'true atom) test f))
                   out (or (call-atoms [other x]) []))
                 out)))
            (else out)))
        facts facts))
      (else facts)))

  ;; A fresh product can be built from values narrowed on this branch.
  ;; Reuse the ordinary path analysis. Mutable contents still need their
  ;; own proof, subject to the usual write invalidations.
  (def (observe-path path test facts)
    (foldl (lambda (entry out)
             (let (type (cdr entry))
               (if (structural-type? type) out
                 (observe ['nominal-type (proof-alias (car entry) out) type] test out))))
      facts (or path [])))
  (def (split test facts)
    => (:- (Values ProofPath ProofPath))
    (ast-case test (%#quote)
      ((%#quote value)
       (if (stx-e #'value) (values facts #f) (values #f facts)))
      (_ (let (out (if (atomic-operand? test) facts
                     (invalidate-proof-facts
                      (forget-store-facts facts (indexed-operations-store-relations indexed))
                      effects (cut apply-mentions-effect test policy: <>))))
           (let-values (((yes no) (expression-flow-split test [])))
             (values (observe-path yes test (test-facts test out))
                     (observe-path no test (false-edge test out))))))))
  (if (and (hash-get rules 'public-call)
           (apply-find-proof-site stx indexed: indexed))
    (apply-lower-proofs stx rules: rules rewrite?: rewrite? effects: effects split: split indexed: indexed
                       refinement: refinement projections: projections arithmetic: arithmetic
                       predicates: call-atoms operations: operations nominal-predicates: (make-nominal-predicate-lookup rules))
    stx))
