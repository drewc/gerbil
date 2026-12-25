;;; Reuse checks established on the way to a recursive loop call.
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put! hash-ref hash-update!)
        "../expander" "base" "method" "inference" "optimize-base" "optimize-flow" "optimize-xform" "optimize-top")
(export peel-proof-loop improve-loop-region find-loop-uses loop-index-sums loop-index-relations
        loop-spine-result loop-spine-inputs)

;; Record direct calls and the predicates on their paths. A reference used as
;; a value lets an unknown caller enter the loop and rules out any hypothesis.
(defcompile-method (find-loop-uses id: id record: record)
  (::loop-uses ::find-expression)
  (id (record : :procedure) (tests :- List := []))
  (%#ref  loop-use-ref%)
  (%#call loop-use-call%)
  (%#if   loop-use-if%))

;; A bare occurrence means the loop procedure can be called from elsewhere.
;; Return true to disqualify the analysis.
(def (loop-use-ref% (self :- ::loop-uses) stx)
  (ast-case stx ()
    ((_ id) (compile-free-identifier=? self.id #'id))))

;; Record direct calls as candidate back edges. Their arguments may still
;; contain another call or an escaping reference.
(def (loop-use-call% (self :- ::loop-uses) stx)
  (ast-case stx (%#ref)
    ((_ (%#ref id) . args)
     (compile-free-identifier=? self.id #'id)
     (begin
       (self.record #'args self.tests)
       (ormap (cut compile-e self <>) #'args)))
    (_ (find-body% self stx))))

;; Accumulate tests known to have succeeded or failed on the way to each call.
;; Keep each branch's assumption local to its arm.
(def (loop-use-if% (self :- ::loop-uses) stx)
  (ast-case stx ()
    ((_ test yes no)
     (or (compile-e self #'test)
         (let ((then (struct-copy self) :- ::loop-uses)
               (else (struct-copy self) :- ::loop-uses))
           (set! then.tests (cons (cons #t #'test) self.tests))
           (set! else.tests (cons (cons #f #'test) self.tests))
           (or (compile-e then #'yes)
               (compile-e else #'no)))))))

;; Collect all inputs to local continuations as well as direct back edges.
;; Keep these separate from the single-use map used by call optimization.
(defcompile-method (find-spine-uses id: id record: record links: links)
  (::spine-uses ::loop-uses)
  ((locals : HashTable := (make-hash-table-eq)) (links : HashTable))
  final:
  (%#let-values     spine-use-let%)
  (%#letrec-values  spine-use-let%)
  (%#letrec*-values spine-use-let%)
  (%#ref            spine-use-ref%)
  (%#call           spine-use-call%))

;; Register the entire group before visiting a recursive initializer. A
;; destructured result belongs to this loop only if it was produced here.
(def (spine-use-let% (self :- ::spine-uses) expr)
  (ast-case expr ()
    ((_ ((hd rhs) ...) _)
     (for-each
      (lambda (hd rhs)
        (ast-case hd ()
          ((id)
           (when (and (identifier? #'id) (not (mutable-binding? #'id)))
             (ast-case rhs (%#lambda)
               ((%#lambda (formal ...) _)
                (andmap identifier? #'(formal ...))
                (hash-put! self.locals (compile-resolve-identifier #'id)
                  (map compile-resolve-identifier #'(formal ...))))
               (_ (hash-put! self.links (compile-resolve-identifier #'id) [rhs])))))
          ((a b . _)
           (for-each-values-input hd rhs
             (lambda (id arg)
               (hash-put! self.links (compile-resolve-identifier id) [arg]))
             (lambda (id type)
               (hash-put! self.links (compile-resolve-identifier id) type))))
          (_ (void))))
      #'(hd ...) #'(rhs ...))))
  (find-let-values% self expr))

;; A bare reference or mismatched call opens the input set. The unknown
;; alternative prevents a later direct call from restoring the proof.
(def (spine-use-ref% (self :- ::spine-uses) expr)
  (ast-case expr ()
    ((_ id)
     (alet (formals (hash-get self.locals (compile-resolve-identifier #'id)))
       (for-each (cut hash-put! self.links <> [#f]) formals))))
  (loop-use-ref% self expr))

(def (spine-use-call% (self :- ::spine-uses) expr)
  (ast-case expr (%#ref)
    ((_ (%#ref op) . args)
     (let (formals (hash-get self.locals (compile-resolve-identifier #'op)))
       (if (and formals (= (length formals) (length #'args)))
         (begin
           (for-each (lambda (formal arg) (hash-update! self.links formal (cut cons arg <>) []))
             formals #'args)
           (ormap (cut compile-e self <>) #'args))
         (loop-use-call% self expr))))
    (_ (loop-use-call% self expr))))

;; For each candidate, every incoming value must preserve its shape.
;; Projection paths are supplied by the structural declarations. A fresh
;; result of the same type is just as good as a tail of the original.
(def (loop-spine-inputs expr seed-type operator matches?)
  (def edges [])
  (def (record args _) (set! edges (cons args edges)))
  (def (operand-type arg)
    (without-structure (apply-basic-expression-type arg)))
  ;; Contract expansion binds checked arguments before calling the
  ;; implementation. Only its result is guaranteed on return. Do not
  ;; carry an earlier observation of an argument through those bindings.
  (def (producer-result expr)
    (ast-case expr (%#let-values %#call %#ref)
      ((%#let-values _ body) (producer-result #'body))
      ((%#call (%#ref op) . args)
       (and (operator #'op)
            (declared-call-result #'op #'args operand-type)))
      (_ #f)))
  (def (origin links expr binding type seen)
    (ast-case expr (%#ref %#call %#let-values)
      ((%#let-values _ body) (producer-result #'body))
      ((%#ref id)
       (and (not (mutable-binding? #'id))
            (let (source (compile-resolve-identifier #'id))
              (cond
               ((eq? source binding) type)
               ((memq source seen) #f)
               ((and source (pgetq volatile: (or (binding-properties source) []))) #f)
               ((hash-get links source)
                => (lambda (inputs)
                     ;; Preserve intermediate projections through aliases.
                     ;; For instance, a PList tail after one cdr is a pair,
                     ;; and only the next cdr restores the full spine.
                     (cond
                      ((!application? inputs) inputs)
                      ((null? (cdr inputs))
                       (and (car inputs) (origin links (car inputs) binding type (cons source seen))))
                      ((andmap (lambda (arg)
                                 (and arg (matches? arg (origin links arg binding type (cons source seen)) type)))
                         inputs)
                       type)
                      (else #f))))
               (else #f)))))
      ((%#call (%#ref op) arg)
       (or (alet* ((name (operator #'op))
                   (decl (structural-rule name 'project-path))
                   (source (origin links #'arg binding type seen)))
             (project-path #'op decl source (lambda (result _) result)))
           (producer-result expr)))
      ((%#call (%#ref op) . fields)
       ;; A prepend only proves a traversal when all fields, including
       ;; the entire tail, match the declared recursive shape.
       (or (fresh-product-type #'op #'fields
             (lambda (field)
               (or (origin links field binding type seen) (operand-type field))))
           (producer-result expr)))
      (_ #f)))
  (ast-case expr (%#call %#letrec-values %#lambda %#ref)
    ((%#call (%#letrec-values (((id) (%#lambda (formal ...) body))) (%#ref entry)) init ...)
     (and (compile-free-identifier=? #'id #'entry) (not (mutable-binding? #'id))
          (= (length #'(formal ...)) (length #'(init ...))))
     (let ((arity (length #'(formal ...))) (types (map seed-type #'(init ...))))
       (alet* ((_ (ormap identity types))
               (links (make-hash-table-eq))
               (_ (not (find-spine-uses #'body id: #'id record: record links: links)))
               (_ (andmap (lambda (args) (= arity (length args))) edges)))
         (filter-map
          (lambda (formal type i)
            (and type (identifier? formal) (not (mutable-binding? formal))
                 (let (binding (compile-resolve-identifier formal))
                   (and (andmap (lambda (args)
                                  (matches? expr (origin links (list-ref args i) binding type []) type))
                          edges)
                        (make-inference-proof ['product-shape (identifier-symbol formal) type] expr [])))))
          #'(formal ...) types (iota arity)))))
    (_ #f)))

(def (loop-index-sums (rules : HashTable))
  (filter-map (lambda (rule)
                (match rule
                  ([_ ['result-operation op 'index-sum] []] op)
                  (else #f)))
    (hash-ref rules 'result-operation [])))

;; Compare each pair of progressions pointwise, including their initial
;; values. A single unknown update disqualifies that index. The induction
;; proves natural numbers, not machine bounds: generic addition may widen.
(def (loop-index-relations formals init edges additions operand call)
  (def (stride i arg)
    (if (eq? (operand arg) i) 0
      (match (call arg)
        ([op x (? exact-integer? d)]
         (and (eq? x i) (>= d 0) (memq op additions) d))
        (else #f))))
  (def (progression formal seed . args)
    (alet* ((start (operand seed))
            (_ (exact-integer? start)) (_ (>= start 0))
            (i (identifier-symbol formal))
            (steps (map (cut stride i <>) args))
            (_ (andmap identity steps)))
      (cons* i start steps)))
  (and (pair? additions) (pair? edges)
       (andmap (lambda (args) (= (length args) (length formals))) edges)
       (let ((indices (apply filter-map progression formals init edges))
             (facts []))
         (def (record! goal) (set! facts (cons (make-inference-proof goal 'induction []) facts)))
         (when (and (pair? indices) (pair? (cdr indices)))
           (for-each
            (lambda (a)
              (record! ['index-natural (car a)])
              (for-each
               (lambda (b)
                 (when (and (not (eq? a b)) (andmap <= (cdr a) (cdr b)))
                   (record! ['index-ordered (car a) (car b)])))
               indices))
            indices))
         (and (pair? facts) facts))))

;; Bound the cost of duplicating straight-line code. Keep nested binding
;; scopes and closures in their original bodies; they can be optimized in turn.
(defcompile-method (apply-loop-copy-barrier)
  (::loop-copy-barrier ::find-expression)
  ((calls 0))
  final:
  (%#begin-annotation loop-copy-annotation%)
  (%#lambda         true-method)
  (%#case-lambda    true-method)
  (%#let-values     true-method)
  (%#letrec-values  true-method)
  (%#letrec*-values true-method)
  (%#call           loop-copy-call%))

;; Abort and effect markers can accompany a copied body. Treat other annotations
;; as boundaries that must remain unique.
(def (loop-copy-annotation% self expr)
  (ast-case expr (@abort @effect)
    ((_ (@abort) body) (compile-e self #'body))
    ((_ (@effect . _) body) (compile-e self #'body))
    (_ #t)))

;; Count calls across the entire candidate body. Stop once duplicating the first
;; iteration would exceed the budget.
(def (loop-copy-call% (self :- ::loop-copy-barrier) expr)
  (set! self.calls (1+ self.calls))
  (or (> self.calls 24) (find-body% self expr)))

;; Find one direct tail back edge. Any other use (including handing the
;; procedure to another caller) keeps the original entry and its checks.
(def (loop-back-edge graph id formals)
  (def edge #f)
  (def (mentions-id? expr) (apply-find-var-refs expr ids: [id]))
  (def (tail-call expr)
    (ast-case expr (%#call %#ref %#let-values %#begin)
      ((%#call (%#ref op) arg ...)
       (and (compile-free-identifier=? #'op id) (= (length #'(arg ...)) (length formals))
            (not (ormap mentions-id? #'(arg ...))) expr))
      ((%#let-values ((_ rhs) ...) body)
       (and (not (ormap mentions-id? #'(rhs ...))) (tail-call #'body)))
      ((%#begin item ... last)
       (and (not (ormap mentions-id? #'(item ...))) (tail-call #'last)))
      (_ #f)))
  (and
   (andmap
    (lambda ((block :- flow-block))
      (let* ((exit block.exit)
             (expr (if (flow-branch? exit) (flow-branch-test exit) block.expression)))
        (cond
         ((and (not edge) (flow-return? exit) (tail-call expr))
          => (lambda (call) (set! edge (cons block call)) #t))
         (else (not (mentions-id? expr))))))
    (flow-graph-blocks graph))
   edge))

(def (loop-carried-facts facts formals args)
  (def varying
    (filter-map (lambda (id arg)
                  (and (not (ast-case arg (%#ref)
                              ((%#ref x) (compile-free-identifier=? id #'x))
                              (_ #f)))
                       (identifier-symbol id)))
                formals args))
  (def (varies? term)
    (if (pair? term)
      (or (varies? (car term)) (varies? (cdr term)))
      (memq term varying)))
  (filter (lambda (proof) (not (varies? (inference-proof-goal proof)))) facts))

(def (rewrite-loop-checks! graph baseline analysis improve (first baseline))
  (def changed? #f)
  (for-each
   (lambda ((block :- flow-block))
     (let* ((exit block.exit) (test? (flow-branch? exit))
            (site (if test? (flow-branch-test exit) block.expression)))
       (alet* ((before (hash-get (flow-analysis-entries baseline) block.id))
               (after (hash-get (flow-analysis-entries analysis) block.id))
               (replacement (improve site test? before after)))
         (when (or (eq? first baseline)
                   (improve site test? (hash-get (flow-analysis-entries first) block.id) after))
           (set! changed? #t))
         (if test?
           (flow-branch-test-set! exit replacement)
           (flow-block-expression-set! block replacement)))))
   (flow-graph-blocks graph))
  changed?)

;; An operand can contain its own branches and sequences. Compare the same
;; sites under both sets of entry facts, accounting for effects on each path.
(def (improve-loop-region expr before after transfer split join improve)
  (let (graph (lower-flow-graph expr))
    (def (analyze facts) (analyze-flow-graph graph facts transfer split join))
    (and (rewrite-loop-checks! graph (analyze before) (analyze after) improve)
         (flow-graph->syntax graph))))

(def (loop-operator id formals body)
  ['%#letrec-values [[[id] ['%#lambda formals body]]] ['%#ref id]])

;; Start the specialized worker at the old recursion point. Keep both
;; applications in named-let form for subsequent arithmetic inference.
(def (install-peeled-worker! edge hot id formals args)
  (let* ((fresh (map (lambda (_) (generate-runtime-temporary)) (cons id formals)))
         (body (apply-expression-subst* (flow-graph->syntax hot)
                 subst: (map cons (cons id formals) fresh)))
         (worker (loop-operator (car fresh) (cdr fresh) body)))
    (flow-block-expression-set! edge
      (xform-wrap-source ['%#call worker args ...] (flow-block-expression edge)))))

(def (has-loop-extent? facts)
  (and facts (ormap (lambda (p) (eq? (car (inference-proof-goal p)) 'extent)) facts)))

;; A moving index cannot keep the previous iteration's bounds check.
;; Prove a one-sided bound by induction; the loop test supplies the other
;; side at the access. Only use extents that survive the entire loop.
(def (loop-index-base i init stable operand call)
  (def (record goal facts) (cons (make-inference-proof goal init []) facts))
  (cond
   ((operand init stable)
    => (lambda (seed)
         (let (base (record ['index-start i seed] stable))
           (if (compile-target-fixnum? seed)
             (record [(if (< seed 0) 'negative 'nonnegative) seed] (record ['fixnum seed] base))
             base))))
   ((call init stable) => (lambda (term) (record (cons* 'index-start-call i term) stable)))
   (else [])))

(def (loop-index-invariants formals init args stable edge (rules : HashTable) operand call)
  (def facts stable)
  (def extents
    (filter-map (lambda (p)
                  (match (inference-proof-goal p)
                    (['extent container _] container)
                    (else #f)))
                stable))
  (def (proven? in goal)
    (eq? (inference-answer-status (inference-query rules in goal)) 'proven))
  (def (fact goal site) (make-inference-proof goal site []))
  ;; A length read in the test can bound the increment on this edge.
  ;; Only a stable extent can supply an upper bound at the next entry.
  (when (has-loop-extent? edge)
    (for-each
     (lambda (formal init arg)
       (let (i (identifier-symbol formal))
         (match (call arg)
           ([op index (? exact-integer? delta)]
            (when (eq? index i)
              (let ((base (loop-index-base i init stable operand call))
                    (step (cons (fact ['index-update i op delta] arg) edge)))
                (cond
                 ((and (proven? base ['index-floor-base i]) (proven? step ['index-floor-step i]))
                  (set! facts (cons* (fact ['fixnum i] formal) (fact ['index-natural i] formal) facts)))
                 ((proven? step ['index-ceiling-step i])
                  (for-each
                   (lambda (v)
                     (when (proven? base ['index-ceiling-base i v])
                       (set! facts (cons* (fact ['fixnum i] formal) (fact ['before-end v i] formal) facts))))
                   extents))))))
           (else (void)))))
     formals init args))
  facts)

;; Compare the facts at initial entry with those carried by the recursive edge.
;; Peel the first iteration only if the subsequent worker can drop additional
;; checks. When copying is prohibited, use only facts that hold from the first
;; iteration onward.
(def (specialize-loop-body expr id formals body init stable transfer split join after-args improve induct copy? lower)
  (def graph (lower-flow-graph body))
  (def (analyze graph facts) (analyze-flow-graph graph facts transfer split join))
  (alet* ((_ (<= (length (flow-graph-blocks graph)) 24))
          (back (loop-back-edge graph id formals)))
    (let* ((edge (car back))
           (args (stx-cdr (stx-cdr (cdr back))))
           (baseline (and copy? (analyze graph [])))
           (initial (if (and baseline (null? stable)) baseline (analyze graph stable)))
           (edge-in (and initial (hash-get (flow-analysis-entries initial) (flow-block-id edge))))
           ;; An opaque block may bind locals or run effects before its tail call.
           (edge-facts (and edge-in (after-args edge-in (if copy? args [(flow-block-expression edge)]))))
           (invariants (induct formals init args stable edge-facts)))
      (if (not copy?)
        ;; Keep the lexical body intact. The ordinary proof transform visits
        ;; its bindings and annotations with the proven loop-entry facts.
        (and (not (eq? stable invariants)) (lower expr invariants))
        (let* ((first (if (not (eq? stable invariants))
                        (analyze graph invariants) initial))
               (in (hash-get (flow-analysis-entries first) (flow-block-id edge)))
               (facts (and in (loop-carried-facts (after-args in args) formals args)))
               (hot (and (pair? facts) (lower-flow-graph body)))
               (peel? (and hot (rewrite-loop-checks! hot baseline (analyze hot facts) improve first)))
               (entry-changed? (and (pair? invariants) (rewrite-loop-checks! graph baseline first improve))))
          (when peel? (install-peeled-worker! edge hot id formals args))
          (and (or peel? entry-changed?)
               (lower (xform-wrap-source
                       ['%#call (loop-operator id formals (flow-graph->syntax graph)) init ...] expr)
                      #f)))))))

(def (peel-proof-loop expr entry-facts transfer split join after-args improve (rules : HashTable) operand call lower)
  (ast-case expr (%#call %#letrec-values %#lambda %#ref)
    ((%#call (%#letrec-values (((id) (%#lambda (formal ...) body))) (%#ref entry)) init ...)
     (and (compile-free-identifier=? #'id #'entry) (not (mutable-binding? #'id))
          (= (length #'(formal ...)) (length #'(init ...)))
          (not (ormap mutable-binding? #'(formal ...))))
     (let* ((formals #'(formal ...)) (init #'(init ...))
            (copy? (not (apply-loop-copy-barrier #'body)))
            (indexed? (has-loop-extent? entry-facts)))
       (and (or copy? indexed? (eq? (stx-car-e #'body) '%#if))
            ;; Captured extents must survive all initializers and the body.
            (let* ((stable (if (pair? entry-facts) (after-args entry-facts (cons #'body init)) []))
                   (related
                    (and indexed? (pair? formals) (pair? (cdr formals))
                         (let (edges [])
                           (def (record args _) (set! edges (cons args edges)))
                           (and (not (find-loop-uses #'body id: #'id record: record))
                                (loop-index-relations formals init edges (loop-index-sums rules)
                                  (cut operand <> stable) call)))))
                   (facts (if related (append related stable) stable)))
              ;; Peeling needs one tail edge. Index induction only needs
              ;; complete coverage of the calls, even inside opaque blocks.
              (or (and (or copy? (not related))
                       (specialize-loop-body expr #'id formals #'body init facts
                         transfer split join after-args improve
                         (cut loop-index-invariants <> <> <> <> <> rules operand call) copy? lower))
                  (and related (lower expr facts)))))))
    (_ #f)))

;; Prove a result for a loop building a fresh spine. The seed is empty.
;; Every recursive argument must be the same accumulator, an extension of
;; it by complete groups, or the result of another application of this loop.
;; This covers nested folds over trees. Check the exits without assuming the
;; enclosing procedure's return contract.
(defcompile-method #f (::spine-builder ::false)
  (loop acc position arity seed family (element-type : :procedure)
        (helpers []) (protected []) (result #f))
  (%#begin-annotation apply-begin-annotation%)
  (%#let-values       spine-builder-let%)
  (%#if               spine-builder-if%)
  (%#ref              spine-builder-ref%)
  (%#call             spine-builder-call%))

(def (spine-independent? (self :- ::spine-builder) expr)
  (not (apply-find-var-refs expr ids: self.protected)))

;; Follow lexical continuations (including match arms) only in result
;; position. Their arguments cannot expose the partial result.
(def (spine-builder-let% (self :- ::spine-builder) stx)
  (def (register! id expr)
    (ast-case expr (%#lambda %#begin-annotation)
      ((%#begin-annotation _ body) (register! id #'body))
      ((%#lambda _ body)
       (and (not (mutable-binding? id))
            ;; A shared helper can run under different branch tests. Only
            ;; the facts at its definition are common to every call.
            (let* ((path (current-compile-path-type))
                   (result (delay (parameterize ((current-compile-path-type path))
                                    (compile-e self #'body)))))
              (set! self.helpers (cons (cons (identifier-symbol id) result) self.helpers))
              (set! self.protected (cons id self.protected))
              #t)))
      (_ (spine-independent? self expr))))
  (ast-case stx ()
    ((_ (((id) value) ...) body)
     (and (andmap identifier? #'(id ...))
          (andmap register! #'(id ...) #'(value ...))
          (compile-e self #'body)))
    (_ #f)))

;; Check every reachable exit under its own path types. The test itself must
;; leave the partial result private.
(def (spine-builder-if% self stx)
  (def (check arm path)
    (or (not path) (parameterize ((current-compile-path-type path)) (compile-e self arm))))
  (ast-case stx ()
    ((_ test yes no)
     (and (spine-independent? self #'test)
          (let-values (((then else) (expression-flow-split #'test (current-compile-path-type))))
            (and (check #'yes then) (check #'no else)))))))

;; A bare result can only return the accumulator under analysis.
(def (spine-builder-ref% (self :- ::spine-builder) stx)
  (ast-case stx ()
    ((_ id) (compile-free-identifier=? #'id self.acc))))

(def (spine-include! (self :- ::spine-builder) type)
  (let (prior self.result)
    (and (!application? type)
         (or (not prior) (eq? (!application-constructor prior) (!application-constructor type)))
         (begin
           (set! self.result
             (if prior
               (application-type (!application-constructor type) (!application-runtime type)
                 (map join-element-types (!application-arguments prior) (!application-arguments type)))
               type))
           #t))))

;; Check a recursive step at the accumulator's argument position. A complete
;; extension contributes element types, a nested fold must satisfy the same
;; proof, and an exit operation needs a rule preserving the elements.
(def (spine-builder-call% (self :- ::spine-builder) stx)
  ;; Replace only the recursive tail by the empty seed. The ordinary
  ;; structural view then checks the product and groups its fields by
  ;; the declared width. An incomplete group has no such view.
  (def (extension expr)
    (ast-case expr (%#ref %#call)
      ((%#ref id)
       (and (compile-free-identifier=? #'id self.acc) (apply-basic-expression-type self.seed)))
      ((%#call (%#ref op) head tail)
       (alet* ((_ (not (compile-free-identifier=? #'op self.loop)))
               (_ (spine-independent? self #'head))
               (tail #'tail)
               (rest (extension tail)))
         (fresh-product-type #'op [#'head tail]
           (lambda (field)
             (if (eq? field tail) rest (self.element-type field))))))
      (_ #f)))
  (def (step? arg)
    (ast-case arg (%#ref %#call)
      ((%#ref _) (compile-e self arg))
      ((%#call (%#ref op) . _)
       (compile-free-identifier=? #'op self.loop)
       (compile-e self arg))
      (_ (alet* ((product (extension arg))
                 (family (or self.family
                             (alet (rule (structural-rule (!application-constructor product) 'spine-extension))
                               (car rule)))))
           (spine-include! self (structural-view arg product family))))))
  (ast-case stx (%#ref)
    ((_ (%#ref id) . args)
     (let (args #'args)
       (cond
        ((compile-free-identifier=? #'id self.loop)
         (and (= (length args) self.arity)
              (andmap (lambda (arg i)
                        (if (= i self.position) (step? arg) (spine-independent? self arg)))
                args (iota self.arity))))
        ((agetq (identifier-symbol #'id) self.helpers)
         => (lambda (result) (and (andmap (cut spine-independent? self <>) args) (force result))))
        ((!abort? (apply-basic-expression-type stx)) (spine-independent? self stx))
        ;; A unary operation such as reverse! returns the same element
        ;; type. The accumulator is consumed only at this exit.
        (else
         (and (not (mutable-binding? #'id)) (= (length args) 1)
              (ast-case args (%#ref)
                (((%#ref x)) (compile-free-identifier=? #'x self.acc))
                (_ #f))
              (apply-call-rule #'id 'call-result args soft-operand-type
                (match <>
                  (['element-union family 0]
                   (alet (shape (structural-rule family 'spine-shape))
                     (spine-include! self
                       (application-type family (optimizer-resolve-class stx (cadddr shape)) [(make-!abort)]))))
                  (else #f))))))))
    (_ #f)))

(def (loop-spine-result expr family element-type)
  (ast-case expr (%#call %#letrec-values %#lambda %#ref %#quote)
    ((%#call (%#letrec-values (((id) (%#lambda (formal ...) body))) (%#ref entry)) init ...)
     (and (compile-free-identifier=? #'id #'entry) (not (mutable-binding? #'id))
          (= (length #'(formal ...)) (length #'(init ...))))
     (let (arity (length #'(formal ...)))
       (ormap
        (lambda (acc seed i)
          (ast-case seed (%#quote)
            ((%#quote ())
             (and (identifier? acc) (not (mutable-binding? acc))
                  (begin
                    (force ::spine-builder-bind-methods!)
                    (let (pass (::spine-builder loop: #'id acc: acc seed: seed family: family position: i
                                  arity: arity element-type: element-type protected: [#'id acc]))
                      (and (compile-e pass #'body) (&::spine-builder-result pass))))))
            (_ #f)))
        #'(formal ...) #'(init ...) (iota arity))))
    (_ #f)))
