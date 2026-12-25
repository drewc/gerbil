;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" HashTable hash-get hash-put! hash-ref hash-remove!)
        "../core/expander"
        "../expander"
        "../runtime/c3"
        "base"
        "compile"
        "inference")
(export #t (import: "../core/expander"))

(def current-compile-optimizer-info
  (make-parameter #f))
(def current-compile-local-type
  (make-parameter #f))
(def current-compile-path-type
  (make-parameter []))

(defstruct optimizer-info
  ((type : HashTable)
   (classes : HashTable)
   (ssxi : HashTable)
   (methods : HashTable)
   (nominal-types : HashTable)
   (rigid-parameters : HashTable)
   (case-dispatch : HashTable)
   (fixed-entries : HashTable)
   (inference-rules : HashTable)
   (predicates : HashTable)
   (higher-order-summaries : HashTable)
   (structural-families : HashTable)
   (component-operations : HashTable))
  constructor: :init!)

;; Allocate one set of type, dispatch and proof tables for this optimizer state.
;; Imported summaries and local inference populate the same tables.
(defmethod {:init! optimizer-info}
  (lambda (self)
    (set! self.type (make-hash-table-eq))
    (set! self.classes (make-hash-table-eq))
    (set! self.ssxi (make-hash-table-eq))
    (set! self.methods (make-hash-table-eq))
    (set! self.nominal-types (make-hash-table-eq))
    (set! self.rigid-parameters (make-hash-table-eq))
    (set! self.case-dispatch (make-hash-table-eq))
    (set! self.fixed-entries (make-hash-table-eq))
    (set! self.inference-rules (make-inference-rules))
    (set! self.predicates (make-hash-table-eq))
    (set! self.higher-order-summaries (make-hash-table-eq))
    (set! self.structural-families (make-hash-table-eq))
    (set! self.component-operations (make-hash-table-eq))))

(def (optimizer-higher-order-summaries)
  (optimizer-info-higher-order-summaries (current-compile-optimizer-info)))

;; Entry points belong to a procedure binding. Two procedures can implement
;; the same quantified signature and dispatch to different checked arms.
(def (optimizer-case-dispatch)
  (optimizer-info-case-dispatch (current-compile-optimizer-info)))

;; Only the implementation bound here owns the unchecked entry. Aliases
;; and keyword dispatchers can have different physical calling conventions.
(def (binding-unchecked-entry id)
  (alet* ((binding (compile-resolve-identifier id))
          (props (binding-properties binding)))
    (pgetq unchecked-entry: props)))

;;; optimizer-info: types
(defstruct !type (id)
  equal: #t print: #t)

(defstruct (!abort !type) ()
  constructor: :init!
  equal: #t)

;; A procedure with an unspecified result still returns normally. Its result
;; supplies no evidence about the runtime value, including whether it is #!void.
(defstruct (!unspecified !type) () final: #t)
(def unspecified-result (make-!unspecified 'unspecified))

(defstruct (!alias !type) ()
  equal: #t)

;; A value type, not a class or a callable descriptor.
(defstruct (!union !type) (members)
  equal: #t)

;; Substituting type arguments can introduce #f after the prelude has
;; normalized a union. Keep it outside the other alternatives so a truth
;; test can recover their type, just as it does for an explicit Maybe.
(def (union-type types)
  (def nullable? #f)
  (def (add type members)
    (cond
     ((!abort? type) members)
     ((!union? type) (foldl add members (!union-members type)))
     ((!nullable? type)
      (set! nullable? #t)
      (add (!nullable-base type) members))
     ((eq? (!type-id type) 'false)
      (set! nullable? #t)
      members)
     ((ormap (cut !type-subtype? type <>) members) members)
     (else (cons type (filter (lambda (old) (not (!type-subtype? old type))) members)))))
  (cond
   ((memq unspecified-result types) unspecified-result)
   ((memq #f types) #f)
   (else
    (let (base (match (foldl add [] types)
                 ([] (make-!abort))
                 ([type] type)
                 (members (make-!union 'union (reverse! members)))))
      (if nullable? (nullable-type base) base)))))

;; Gerbil represents zero or multiple results as a first-class tuple.
;; A unary values application forwards the operand, including a tuple.
(defstruct (!values !type) (components)
  equal: #t)

;; The defining syntax binding identifies the constructor across compilation.
;; Its nominal reduction is sufficient for representation checks.
(defstruct (!application !type) (constructor runtime arguments)
  equal: #t)

(def (values-type components)
  (if (and (pair? components) (null? (cdr components)))
    (car components)
    (make-!values 'values-type components)))

(defstruct (!nullable !type) (base)
  equal: #t)

(def (nullable-type type)
  (cond
   ((or (not type) (!unspecified? type)) type)
   ((!abort? type) (optimizer-resolve-class 'nullable-type 'false::t))
   ((!nullable? type) type)
   ((!type-subtype? (optimizer-resolve-class 'nullable-type 'false::t) type) type)
   (else (make-!nullable 'nullable type))))

;; A declared result holds on every normal return, including from the
;; unchecked entry. An inferred shape may describe a mutable alias.
(defclass !signature (return effect arguments unchecked origin declared-return?)
  final: #t equal: #t print: #t)

(defstruct (!procedure !type) ((signature :? !signature))
  equal: #t print: #t)

;;; MOP
(defstruct (!class-meta !type) (class)
  constructor: :init!)

(defstruct (!class !type)
  (super ;; ListOf Symbol; super type runtime identifiers
   precedence-list ;; ListOf Symbol; linearized super precendence list
   slots ;; ListOf Symbol; direct class slots
   fields ;; ListOf Symbol; slot field layout for direct/struct instances
   constructor  ;; OrFalse Symbol; constructor method
   struct? ;; Boolean; is it a struct?
   final?  ;; Boolean; is it a final class?
   system? ;; Boolean; is it a system class?
   metaclass ;; OrFalse Symbol; the metaclass of the class
   (methods :? HashTable) ;; Map Symbol -> Symbol; known method implementations
   template ;; Applied family of a concrete definstance
   interface-descriptor) ;; Canonical descriptor binding of a concrete interface wrapper
  constructor: :init!
  equal: #t
  print: (super precedence-list))

(defstruct (!predicate !procedure) ()
  constructor: :init!
  equal: #t)
;; The tested class is the final wrapper for one interface. A successful
;; satisfaction test on the underlying object does not establish this fact.
(defstruct (!instance-predicate !predicate) ()
  constructor: :init!)
;; Satisfaction may resolve methods for an ordinary receiver. Only its
;; boolean result can be used without establishing a wrapper first.
(defstruct (!interface-satisfiability-predicate !procedure) ()
  constructor: :init!)
(defstruct (!constructor !procedure)()
  constructor: :init!
  equal: #t)
(defstruct (!accessor !procedure) (slot checked?)
  constructor: :init!
  equal: #t)
(defstruct (!mutator !procedure) (slot checked?)
  constructor: :init!
  equal: #t)

;; A checked Fn binding only establishes procedure?. A verified result also
;; promises the implementation accepts these arms and delivers their results.
(defstruct (!fn !procedure) (arms verified?) equal: #t)
(defstruct !fn-arm (minimum positional rest keywords other-keys? result) equal: #t)

;; Each binder owns fresh, rigid variables. Only their lexical coordinates
;; cross the module boundary. A separately read signature can reuse the same
;; printed parameter names without identifying variables from different scopes.
(defstruct (!parameter !type) ())
;; Equality uses lexical coordinates for bound variables and preserves the
;; identity of free ones. Freshly admitted copies then agree under equal?,
;; including inside a union, a result tuple or another procedure signature.
(defstruct (!forall !procedure) (parameters body comparison-key)
  equal: (comparison-key))

;; Rebuild just the type positions in a callable signature. In particular,
;; arities, keyword names and omission flags are part of the call convention.
(def (map-fn-type-operands transform arm (transform-result transform))
  (with ([minimum positional rest keywords other-keys? result] arm)
    [minimum (map transform positional) (and rest (transform rest))
     (map (lambda (entry)
            (with ([key required? type] entry)
              [key required? (transform type)]))
       keywords)
     other-keys? (and result (transform-result result))]))

;; Nominal descriptor references stay unresolved until an arm needs them,
;; just as in an ordinary Fn. Nested binders can refer to an outer variable.
(def (map-signature-type transform expr)
  (match expr
    (['application name runtime . args]
     (cons* 'application name (transform runtime) (map transform args)))
    ([(and tag (or 'fn 'verified-fn)) . arms]
     (cons tag (map (cut map-fn-type-operands transform <>) arms)))
    ([(and tag (? (cut memq <> '(union nullable values refined soft repeat)))) . types]
     (cons tag (map transform types)))
    (else expr)))

(def (read-quantified-type where expr)
  (def (read-type expr scopes)
    (match expr
      (['forall count (and body ['fn . _])]
       (unless (and (fixnum? count) (positive? count))
         (raise-compile-error "Expected a positive type parameter count" where expr))
       (let (parameters (map (lambda (_) (make-!parameter (gensym 'parameter))) (iota count)))
         (make-quantified-type parameters (read-type body (cons parameters scopes)))))
      (['parameter depth index]
       (unless (and (fixnum? depth) (<= 0 depth) (< depth (length scopes))
                    (fixnum? index) (<= 0 index) (< index (length (list-ref scopes depth))))
         (raise-compile-error "Type parameter is outside its binder" where expr))
       (list-ref (list-ref scopes depth) index))
      ([(or 'forall 'parameter) . _]
       (raise-compile-error "Malformed quantified type" where expr))
      (else (map-signature-type (cut read-type <> scopes) expr))))
  (read-type expr []))

(def (parameter-reference parameter scopes)
  (let loop ((scopes scopes) (depth 0))
    (match scopes
      ([parameters . outer]
       (cond
        ((memq parameter parameters)
         => (lambda (tail) ['parameter depth (- (length parameters) (length tail))]))
        (else (loop outer (fx1+ depth)))))
      ([] #f))))

(def (write-quantified-type type (local? #f))
  (def (write-type expr scopes)
    (cond
     ((!forall? expr)
      (let (parameters (!forall-parameters expr))
        ['forall (length parameters) (write-type (!forall-body expr) (cons parameters scopes))]))
     ((!parameter? expr)
      (or (parameter-reference expr scopes)
          (and local? expr)
          (raise-compile-error "Cannot publish a free type parameter" expr)))
     (else (map-signature-type (cut write-type <> scopes) expr))))
  (write-type type []))

(def (make-quantified-type parameters body)
  (let (type (make-!forall 'procedure #f parameters body #f))
    (!forall-comparison-key-set! type (write-quantified-type type #t))
    type))

;; The last binder ranges over a sequence. Expand the positional repetition
;; at a known call arity, sharing one fresh parameter per position throughout
;; the arm, including the domains of nested procedures.
(def (repeated-input? term)
  (and (pair? term) (eq? (car term) 'repeat)))

(def (variadic-quantified-type? (type :- !forall))
  (ormap (lambda (arm) (ormap repeated-input? (cadr arm))) (cdr type.body)))

(def (expand-variadic-arm (arm :- !fn-arm) parameter count)
  (def positions (map (lambda (_) (make-!parameter (gensym 'parameter))) (iota count)))
  (def (expand type)
    (match type
      (['fn . arms] (cons 'fn (map expand-arm arms)))
      (else (map-signature-type expand type))))
  (def (expand-input input rest)
    (if (repeated-input? input)
      (foldr (lambda (position tail)
               (def (subst type)
                 (if (eq? type parameter) position (map-signature-type subst type)))
               (cons (subst (cadr input)) tail))
        rest positions)
      (cons (expand input) rest)))
  (def (expand-arm fields)
    (with ([minimum inputs rest keys others? result] fields)
      [(if (ormap repeated-input? inputs) (+ minimum count) minimum)
       (foldr expand-input [] inputs) rest keys others? (and result (expand result))]))
  (apply make-!fn-arm (expand-arm (cdr (struct->list arm)))))

;; Actuals are type expressions, as in an ordinary Fn arm. Substitution uses
;; the identities established by the reader, including under nested binders.
(def (instantiate-quantified-type where (type :- !forall) actuals)
  (unless (= (length type.parameters) (length actuals))
    (raise-compile-error "Wrong number of type arguments" where (length type.parameters) actuals))
  (let (bindings (map cons type.parameters actuals))
    (def (subst expr)
      (cond
       ((!parameter? expr)
        (agetq expr bindings expr))
       ((!forall? expr)
        (make-quantified-type (!forall-parameters expr) (subst (!forall-body expr))))
       (else (map-signature-type subst expr))))
    (optimizer-resolve-type-expression where (subst type.body))))

;; interfaces
(defstruct (!interface !type)
  (methods) ;; ListOf Symbol; list of interface methods
  equal: #t)

;; procedures
(defstruct (!lambda !procedure) (arity dispatch inline inline-typedecl)
  constructor: :init!
  equal: #t)
(defstruct (!case-lambda !procedure) (clauses)
  constructor: :init!
  equal: #t)
(defstruct (!kw-lambda !procedure) (table dispatch)
  equal: #t constructor: :init!)
(defstruct (!kw-lambda-primary !procedure) (keys main)
  equal: #t constructor: :init!)

;; primitive markers (necessary to avoid unsound call optimizations)
(defclass !primitive ()
  equal: #t)

(defstruct (!primitive-predicate !primitive !procedure) ()
  constructor: :init!
  equal: #t)

(defstruct (!primitive-lambda !primitive !lambda) ()
  constructor: :init!
  equal: #t)
(defstruct (!primitive-case-lambda !primitive !case-lambda) ()
  constructor: :init!
  equal: #t)

;;; methods
;; Mark an expression with no normal return. A terminating sibling branch can
;; determine the result of an entire conditional.
(defmethod {:init! !abort}
  (lambda (self)
    (set! self.id 'abort)))

;; A reference to a class descriptor carries the class it describes. This lets
;; allocation recover the instance type from the descriptor argument.
(defmethod {:init! !class-meta}
  (lambda (self klass)
    (set! self.id 'class)
    (set! self.class klass)))

;; Source declarations supply direct supers and slots. Derive the same
;; precedence and physical layout as the runtime MOP before using offsets. The
;; longer entry restores a layout already computed by the .ssxi producer.
(defmethod {:init! !class}
  (case-lambda
    ((self id super slots ctor-method struct? final? system? metaclass)
     ;; 1. check finality
     (let lp ((rest super))
       (match rest
         ([super-id . rest]
          (when (!class-final? (optimizer-resolve-class `(!class ,id) super-id))
            (raise-compile-error "cannot extend final class"
                                 `(!class ,id) super-id))
          (lp rest))
         (else (void))))

     (let* ((ctor-method
             (or ctor-method
                 ;; 2. check/infer from super constructor method name
                 (let lp ((rest super) (method #f))
                   (match rest
                     ([super-id . rest]
                      (let (klass (optimizer-resolve-class `(!class ,id) super-id))
                        (cond
                         ((!class-constructor klass)
                          => (lambda (ctor-method)
                               (if method
                                 (if (eq? ctor-method method)
                                   (lp rest ctor-method)
                                   (raise-compile-error "conflicting implicit constructor methods"
                                                        `(!class ,id) method ctor-method))
                                 (lp rest ctor-method))))
                         (else
                          (lp rest method)))))
                     (else method)))))
            ((values precedence-list base-struct)
             ;; 3. compute super precedence list
             (c4-linearize [] super
                           get-precedence-list:
                           (lambda (klass-id)
                             (cons klass-id
                                   (!class-precedence-list
                                    (optimizer-resolve-class `(!class ,id) klass-id))))
                           struct:
                           (lambda (klass-id)
                             (!class-struct?
                              (optimizer-resolve-class `(!class ,id) klass-id)))
                           eq: eq?
                           get-name: identity))
            (precedence-list
             (cond
              ((memq id '(t object class)) precedence-list)
              ((memq 'object::t precedence-list)
               precedence-list)
              (system?
               (if (memq 't::t precedence-list)
                 precedence-list
                 (append precedence-list '(t::t))))
              (else
               (let loop ((tail precedence-list) (head []))
                 (match tail
                   ([hd . rest]
                    (if (eq? hd 't::t)
                      (foldl cons (cons 'object::t tail) head)
                      (loop rest (cons hd head))))
                   (else
                    (foldl cons '(object::t t::t) head)))))))
            (fields
             ;; 4. compute slot->field mapping for direct instances/structs
             (compute-class-fields `(!class ,id) precedence-list slots)))
       (set! self.id id)
       (set! self.super super)
       (set! self.precedence-list precedence-list)
       (set! self.slots slots)
       (set! self.fields fields)
       (set! self.constructor ctor-method)
       (set! self.struct? struct?)
       (set! self.final? final?)
       (set! self.system? system?)
       (set! self.metaclass metaclass)))

    ;; ssxi loader
    ((self id super precedence-list slots fields constructor struct? final? system? metaclass methods)
     (set! self.id id)
     (set! self.super super)
     (set! self.precedence-list precedence-list)
     (set! self.slots slots)
     (set! self.fields fields)
     (set! self.constructor constructor)
     (set! self.struct? struct?)
     (set! self.final? final?)
     (set! self.system? system?)
     (set! self.metaclass metaclass)
     (when methods
       (set! self.methods (list->hash-table-eq methods seed: 0))))))

(def (compute-class-fields where precedence-list direct-slots)
  (c4-compute-class-slots precedence-list direct-slots
    (lambda (mixin)
      (!class-fields (optimizer-resolve-class where mixin)))
    (lambda (slot-list slot-table)
      (cdr slot-list))))

(def (!class-slot->field-offset klass slot)
  (let lp ((rest (!class-fields klass)) (offset 1))
    (match rest
      ([s . rest]
       (if (eq? s slot)
         offset
         (lp rest (fx1+ offset))))
      (else
       (raise-compile-error "unknown class slot" (!type-id klass) (!class-fields klass) slot)))))

(def (!class-slot-find-struct klass slot)
  (if (!class-struct-slot? klass slot)
    klass
    (let lp ((rest (!class-precedence-list klass)))
      (match rest
        ([super . rest]
         (let (super-class
               (optimizer-resolve-class
                `(!class-slot-find-struct ,(!type-id klass) ,slot)
                super))
           (if (!class-struct-slot? super-class slot)
             super-class
             (lp rest))))
        (else #f)))))

(def (!class-struct-slot? klass slot)
  (and (!class-struct? klass) (memq slot (!class-fields klass))))

;; Record the class tested by this predicate separately from its boolean result.
;; A successful test can refine the operand to that class.
(defmethod {:init! !predicate}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: 'boolean::t
                  effect: '(pure predicate)
                  arguments: '(t::t)))))

;; Interface instance tests share the predicate signature. Their distinct shadow
;; class identifies tests for an existing wrapper.
(defmethod {:init! !instance-predicate}
  !predicate:::init!)

;; A successful construction produces an instance of id. Record allocation so an
;; optimizer can distinguish construction from a pure query.
(defmethod {:init! !constructor}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: id
                  effect: '(alloc)))))

;; Satisfying an interface allows adaptation. It does not establish that the
;; object already has the wrapper layout.
(defmethod {:init! !interface-satisfiability-predicate}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature (!signature return: 'boolean::t arguments: '(t::t)))))

;; Keep the declaring class, logical slot and check policy together. The call
;; optimizer resolves a physical field when it knows the layout.
(defmethod {:init! !accessor}
  (lambda (self id slot checked?)
    (set! self.id id)
    (set! self.slot slot)
    (set! self.checked? checked?)
    (set! self.signature
      (!signature return: 't::t
                  effect: '(pure)
                  arguments: [id]))))

;; A slot write mutates the receiver and promises no useful result. Remember
;; whether the entry still owes the caller a receiver check.
(defmethod {:init! !mutator}
  (lambda (self id slot checked?)
    (set! self.id id)
    (set! self.slot slot)
    (set! self.checked? checked?)
    (set! self.signature
      (!signature return: 'void::t
                  effect: '(mut)
                  arguments: [id 't::t]))))

;; Separate arity and the optional forwarding target from the signature.
;; Dispatch can be known even when the result type is unknown.
(defmethod {:init! !lambda}
  (lambda (self arity dispatch signature: (signature #f))
    (set! self.id 'procedure)
    (set! self.arity arity)
    (set! self.dispatch dispatch)
    (set! self.signature signature)))

;; Keep clauses in source order so the first matching arity wins.
(defmethod {:init! !case-lambda}
  (lambda (self clauses signature: (signature #f))
    (set! self.id 'procedure)
    (set! self.signature signature)
    (set! self.clauses clauses)))

;; Keep the keyword lookup table with the dispatcher that consumes the reordered
;; arguments.
(defmethod {:init! !kw-lambda}
  (lambda (self tab dispatch)
    (set! self.id 'procedure)
    (set! self.table tab)
    (set! self.dispatch dispatch)))

;; The primary entry maps the ordered keys to the implementation that receives
;; positional arguments.
(defmethod {:init! !kw-lambda-primary}
  (lambda (self keys main)
    (set! self.id 'procedure)
    (set! self.keys keys)
    (set! self.main main)))

;; Primitive entries use the same arity representation as ordinary lambdas.
(defmethod {:init! !primitive-lambda}
  !lambda:::init!)

;; Primitive overloads use the same ordered clause representation.
(defmethod {:init! !primitive-case-lambda}
  !case-lambda:::init!)

;; Associate the builtin test with its operand type so a successful call can
;; supply evidence to later type queries.
(defmethod {:init! !primitive-predicate}
  (lambda (self id)
    (set! self.id id)
    (set! self.signature
      (!signature return: 'boolean::t
                  effect: '(pure)
                  arguments: '(t::t)))))

(def (!class-method-table klass)
  (cond
   ((!class-methods klass))
   (else
    ;; The SSXI class declaration includes the method table in iteration order.
    (let (tab (make-hash-table-eq seed: 0))
      (set! (!class-methods klass) tab)
      tab))))

(def (!class-lookup-method klass method)
  (alet (tab (!class-methods klass))
    (hash-get tab method)))

;; Only project a nominal type when matching a family. Two definstances of
;; the same application still have distinct nominal identities.
(def (!application-view type family)
  (def (view type)
    (and (!application? type)
         (if (equal? family (!application-constructor type)) type
           (view (!application-runtime type)))))
  (cond
   ((!class? type)
    (or (view (!class-template type))
        (ormap (lambda (super)
                 (view (!class-template (optimizer-resolve-class 'template super))))
               (!class-precedence-list type))))
   (else (view type))))

(def (!type-subtype? type-a type-b)
  (and type-a type-b
       (or (eq? type-a type-b)
            (eq? (!type-id type-b) 't)
            (and (!class? type-a) (!application? type-b)
                 (alet (view (!application-view type-a (!application-constructor type-b)))
                   (!type-subtype? view type-b)))
            (and (!application? type-a)
                 (if (!application? type-b)
                   (and (equal? (!application-constructor type-a) (!application-constructor type-b))
                        (= (length (!application-arguments type-a)) (length (!application-arguments type-b)))
                        (andmap !invariant-argument=?
                          (!application-arguments type-a) (!application-arguments type-b)))
                   (!type-subtype? (!application-runtime type-a) type-b)))
            (and (!values? type-a)
                 (if (!values? type-b)
                   (let ((a (!values-components type-a))
                         (b (!values-components type-b)))
                     (and (fx= (length a) (length b))
                          (andmap !type-subtype? a b)))
                   (and (!class? type-b)
                        (!class-subclass? (optimizer-resolve-class 'subtype 'values::t) type-b))))
            (and (!union? type-a)
                 (andmap (cut !type-subtype? <> type-b) (!union-members type-a)))
            (and (!union? type-b)
                 (ormap (cut !type-subtype? type-a <>) (!union-members type-b)))
            (and (!nullable? type-a)
                 (not (!nullable? type-b))
                 (!type-subtype? (!nullable-base type-a) type-b)
                 (!type-subtype? (optimizer-resolve-class 'subtype 'false::t) type-b))
            (and (!nullable? type-b)
                 (or (eq? (!type-id type-a) 'false)
                     (!type-subtype?
                      (if (!nullable? type-a)
                        (!nullable-base type-a)
                        type-a)
                      (!nullable-base type-b))))
           (and (!procedure? type-a) (!class? type-b)
                (eq? (!type-id type-b) 'procedure))
           (and (!class? type-a)
                (!class? type-b)
                (!class-subclass? type-a type-b))
           ;; ugly, need to unify interfaces and classes
           (and (!interface? type-a)
                (eq? (!type-id type-b) 'interface-descriptor::t))
           )))

(def (!invariant-argument=? a b)
  (and (!type-subtype? a b)
       (or (eq? a b)
           ;; Comparing two applications already checked every argument for
           ;; equivalence. Reversing it doubles the work at each nested Pair.
           (and (!application? a) (!application? b))
           (!type-subtype? b a))))

(def (!class-subclass? klass-a klass-b)
  (or (eq? (!type-id klass-a) (!type-id klass-b))
      (let ((klass-id-b (!type-id klass-b))
            (precedence-list (!class-precedence-list klass-a)))
        (let loop ((rest precedence-list))
          (match rest
            ([klass-name . rest]
             (or (eq? (!type-id (optimizer-resolve-class `(subclass? ,klass-a ,klass-b) klass-name))
                      klass-id-b)
                 (loop rest)))
            (else #f))))))

;; These are concrete primitive representations, not extensible class families.
;; In particular, number, integer, boolean, immediate and sequence are NOT leaves:
;; the system hierarchy itself has multiple inheritance.
(def (!class-primitive-leaf? klass)
  (memq (!type-id klass)
        '(char true false eof void null fixnum bignum ratnum cpxnum
          stflonum haflonum symbol keyword pair vector string values
          u8vector s8vector u16vector s16vector u32vector s32vector
          u64vector s64vector f32vector f64vector)))

(def (!class-struct-base klass)
  (if (!class-struct? klass)
    klass
    (let loop ((rest (!class-precedence-list klass)))
      (match rest
        ([name . rest]
         (let (super (optimizer-resolve-class 'struct-base name))
           (if (!class-struct? super) super (loop rest))))
        (else #f)))))

;; Lack of a subtype relationship is not a disjointness proof. An unknown
;; intersection must retain its runtime check, even if no common subclass has
;; been declared in this compilation unit yet.
(def (!type-disjoint? type-a type-b)
  (cond
   ((or (not type-a) (not type-b)
        (!abort? type-a) (!abort? type-b)
        (!nullable? type-a) (!nullable? type-b)) #f)
   ((!union? type-a)
    (andmap (cut !type-disjoint? <> type-b) (!union-members type-a)))
   ((!union? type-b)
    (andmap (cut !type-disjoint? type-a <>) (!union-members type-b)))
   ((or (!type-subtype? type-a type-b) (!type-subtype? type-b type-a)) #f)
   ((!application? type-a) (!type-disjoint? (!application-runtime type-a) type-b))
   ((!application? type-b) (!type-disjoint? type-a (!application-runtime type-b)))
   ((and (!values? type-a) (!values? type-b))
    (let ((a (!values-components type-a))
          (b (!values-components type-b)))
      (or (not (fx= (length a) (length b)))
          (ormap !type-disjoint? a b))))
   ((!values? type-a)
    (!type-disjoint? (optimizer-resolve-class 'disjoint 'values::t) type-b))
   ((!values? type-b)
    (!type-disjoint? type-b type-a))
   ((!procedure? type-a)
    (!type-disjoint? (optimizer-resolve-class 'disjoint 'procedure::t) type-b))
   ((!procedure? type-b)
    (!type-disjoint? type-a (optimizer-resolve-class 'disjoint 'procedure::t)))
   ((and (!class? type-a) (!class? type-b))
    (cond
     ((or (!class-final? type-a) (!class-final? type-b)
          (!class-primitive-leaf? type-a) (!class-primitive-leaf? type-b)) #t)
     (else
      (let ((base-a (!class-struct-base type-a))
            (base-b (!class-struct-base type-b)))
        ;; C4 requires a single compatible struct tail, including through mixins.
        (and base-a base-b
             (not (!class-subclass? base-a base-b))
             (not (!class-subclass? base-b base-a)))))))
   (else #f)))

(def (!interface-instance? type)
  (and (!class? type)
       (memq 'interface-instance::t (!class-precedence-list type))))

(def (!procedure-origin proc)
  (using (proc : !procedure)
    (and proc.signature
         proc.signature.origin)))

;; utilities
(def (optimizer-type-table local?)
  (if local?
    (current-compile-local-type)
    (optimizer-info-type (current-compile-optimizer-info))))

(def (optimizer-declare-type! sym type (local? #f))
  (unless (!type? type)
    (error "bad declaration: expected !type" sym type))
  (verbose "declare-type " sym " " type)
  (hash-put! (optimizer-type-table local?) sym type))

(def (optimizer-declare-class! sym type)
  (unless (!class? type)
    (error "bad declaration: expected !class" sym type))
  (let (table (optimizer-info-classes (current-compile-optimizer-info)))
    (verbose "declare-class " sym " " (struct->list type))
    (hash-put! (optimizer-info-nominal-types (current-compile-optimizer-info)) (!type-id type) type)
    (hash-put! table sym type)
    (hash-put! table type sym)))

(def (optimizer-declare-builtin-class! sym type)
  (unless (!class? type)
    (error "bad declaration: expected !class" sym type))
  (let (table (optimizer-info-classes (current-compile-optimizer-info)))
    (unless (hash-get table sym)
      (optimizer-declare-class! sym type))))

(def (optimizer-clear-type! sym)
  (verbose "clear-type " sym)
  (hash-remove! (current-compile-local-type) sym)
  (hash-remove! (optimizer-info-type (current-compile-optimizer-info)) sym))

(def (optimizer-declare-method! type-t method sym (rebind? #f))
  (hash-put! (optimizer-info-methods (current-compile-optimizer-info)) sym #t)
  (let (klass (optimizer-lookup-class type-t))
    (if klass
      (let (vtab (!class-method-table klass))
        (cond
         ((hash-get vtab method) =>
          (lambda (existing)
            (cond
             (rebind?
              (verbose "declare-method: rebind existing method" type-t " " method)
              (hash-put! vtab method sym))
             ((eq? existing sym)
              (void))
             (else
              (raise-compile-error
               "declare-method: duplicate method declaration"
               `(bind-method! ,type-t ,method ,sym) method)))))
         (else
          (verbose "declare-method " type-t " " method " => " sym)
          (hash-put! vtab method sym))))
      (verbose "declare-method: unknown class"  type-t))))

(def (optimizer-lookup-type sym)
  (or (agetq sym (current-compile-path-type))
      (alet (ht (current-compile-local-type))
        (hash-get ht sym))
      (hash-get (optimizer-info-type (current-compile-optimizer-info))
                sym)))

(def (optimizer-resolve-type sym)
  (alet (type (optimizer-lookup-type sym))
    (if (!alias? type)
      (optimizer-resolve-type (!type-id type))
      type)))

(def (optimizer-lookup-class sym)
  (let (table (optimizer-info-classes (current-compile-optimizer-info)))
    (hash-get table sym)))

(def (optimizer-resolve-class where sym) => !class
  (cond
   ((optimizer-lookup-class sym)
   => (cut : <> !class))
   (else
    (abort! (raise-compile-error "unknown class" where sym)))))

;; Arms retain dispatch order, even when an arm has no known consequence.
;; Within an atom (arg n) denotes a positional argument; numbers are literals.
(defstruct proof-arm (arity atoms) final: #t)

(def (proof-arm-accepts? arm n)
  (let (arity (proof-arm-arity arm))
    (if (fixnum? arity) (fx= n arity) (fx>= n (car arity)))))

(def (nominal-predicate-class name)
  (alet (type (optimizer-resolve-type name))
    (and (or (!predicate? type) (!primitive-predicate? type))
         (optimizer-lookup-class (!type-id type)))))

(def (narrower-known-type known learned)
  ;; A predicate refines a value of T, but its nominal domain cannot stand
  ;; in for T when that very value is returned to the caller.
  (if (or (not learned) (!parameter? known) (and known (!type-subtype? known learned)))
    known
    learned))

;; Project only unconditional nominal tests on the formals of the selected
;; arm. Literals, projections, ranges and disjunctions remain proof-engine facts.
(def (predicate-domain-types name arity)
  (def info (current-compile-optimizer-info))
  (cond
   ((and (= arity 1) (nominal-predicate-class name))
    => (lambda (klass) [(cons 0 klass)]))
   ((alet (arms (hash-get (optimizer-info-predicates info) name))
      (find (cut proof-arm-accepts? <> arity) arms))
    => (lambda (arm)
         (filter-map
          (lambda (atom)
            (match atom
              ([pred ['arg index]]
               (alet (klass (nominal-predicate-class pred)) (cons index klass)))
              (else #f)))
          (or (proof-arm-atoms arm) []))))
   ;; Builtins compile before the runtime can publish its predicate bodies.
   ((and (= arity 1)
         (ormap (lambda (rule)
                  (match rule
                    ([_ ['predicate-domain p klass] []]
                     (and (eq? p name) (optimizer-resolve-type-expression name klass)))
                    ([_ ['predicate-domain p . term] []]
                     (and (eq? p name) (optimizer-resolve-type-expression name term)))
                    (else #f)))
                (hash-ref (optimizer-info-inference-rules info) 'predicate-domain [])))
    => (lambda (klass) [(cons 0 klass)]))
   (else [])))

(def (unary-predicate-domain name)
  (foldl (lambda (entry type) (narrower-known-type type (cdr entry)))
    #f (predicate-domain-types name 1)))

(def (optimizer-lookup-class-name klass)
  (hash-get (optimizer-info-classes (current-compile-optimizer-info)) klass))

;; Install a family's accessor and mutator rules once, whether the type first appears on a
;; binding or under a quantifier. The provider owns the operator identifiers.
(def (admit-type-operation-rules! name meta)
  (def info (current-compile-optimizer-info))
  (def family (if (pair? name) (last name) name))
  (unless (hash-get (optimizer-info-structural-families info) family)
    (alet (project (method-ref meta ':type-operation-rules))
      (for-each
       (lambda (rule)
         (with ([_ relation arity 'component family receiver field . value] rule)
           (let ((op (identifier-symbol (car rule)))
                 (table (optimizer-info-component-operations info)))
             (hash-put! table op (cons [arity family receiver field . value] (hash-ref table op [])))
             (inference-add-rule! (optimizer-info-inference-rules info) op (cons op (cdr rule)) []))))
       (project meta))
      (hash-put! (optimizer-info-structural-families info) family #t))))

;; The prelude owns the expansion-time objects. Only their :type projections
;; cross this boundary. Descriptor bindings name runtime values; the low-level
;; nominal id identifies a class even when its descriptor has another name.
(def (optimizer-admit-type where meta)
  (def (super-descriptor id)
    (let (super (compile-syntax-local-value id false))
      (if super
        (optimizer-lookup-class-name (optimizer-admit-type where super))
        (identifier-symbol id))))
  (def (intern-class id descriptor make)
    (let ((name (identifier-symbol descriptor))
          (info (current-compile-optimizer-info)))
      (let (klass (or (optimizer-lookup-class name)
                      (let (klass (or (hash-get (optimizer-info-nominal-types info) id) (make)))
                        (optimizer-declare-class! name klass)
                        klass)))
        (alet* ((_ (not (!class-template klass)))
                (binding (compile-resolve-identifier descriptor))
                (properties (binding-properties binding))
                (application (pgetq template-type: properties)))
          (set! (!class-template klass) (optimizer-admit-type where application)))
        klass)))
  (match {:type meta}
    (['application name runtime . args]
     (admit-type-operation-rules! name meta)
     (optimizer-resolve-type-expression where
       (cons* 'application name (optimizer-meta-type-expression where runtime)
              (map (cut optimizer-meta-type-expression where <>) args))))
    (['rigid]
     (let (parameters (optimizer-info-rigid-parameters (current-compile-optimizer-info)))
       (or (hash-get parameters meta)
           (let (type (make-!parameter (gensym 'parameter)))
             (hash-put! parameters meta type)
             type))))
    (['forall parameters signature]
     (read-quantified-type where (quantified-signature-expression where parameters signature [])))
    (['class id descriptor supers slots constructor struct? final? system? metaclass]
     (intern-class id descriptor
       (lambda ()
         (make-!class id (map super-descriptor supers) slots constructor
                      struct? final? system? (and metaclass (identifier-symbol metaclass))))))
    (['interface id wrapper descriptor base methods]
     (let (name (identifier-symbol descriptor))
       (unless (!interface? (optimizer-lookup-type name))
         (optimizer-declare-type! name (make-!interface (identifier-symbol wrapper) methods)))
       (let (klass (intern-class id wrapper
                     (lambda ()
                       (make-!class id [(identifier-symbol base)] methods #f #t #t #f #f))))
         ;; A local definition can create a new descriptor on each invocation.
         (let (binding (compile-resolve-identifier descriptor))
           (when (and (module-binding? binding) (not (&runtime-binding-mutable? binding)))
             (set! (!class-interface-descriptor klass) name)))
         klass)))
    ([(and kind (? (cut memq <> '(union nullable values)))) . members]
     (optimizer-resolve-type-expression where
       (cons kind (map (cut optimizer-meta-type-expression where <>) members))))
    (['predicate klass]
     (make-!predicate (optimizer-lookup-class-name (optimizer-admit-type where klass))))
    (['instance-predicate klass]
     (make-!instance-predicate (optimizer-lookup-class-name (optimizer-admit-type where klass))))
    (['interface-satisfiability-predicate klass]
     (make-!interface-satisfiability-predicate
       (optimizer-lookup-class-name (optimizer-admit-type where klass))))
    (['accessor klass slot checked?]
     (let (accessor (make-!accessor (optimizer-lookup-class-name (optimizer-admit-type where klass))
                                    slot checked?))
       (alet* ((results (method-ref meta ':declared-results))
               (types (results meta)))
         (set! (!signature-return (!procedure-signature accessor))
           (optimizer-meta-type-expression where (car types))))
       accessor))
    (['mutator klass slot checked? contract?]
     (let (name (optimizer-lookup-class-name (optimizer-admit-type where klass)))
       (if contract?
         ;; A raw store would bypass the slot's procedural contract.
         (make-!lambda 2 #f signature: (!signature return: 'void::t arguments: [name 't::t]))
         (make-!mutator name slot checked?))))
    (decl (raise-compile-error "Unsupported type declaration" where decl))))

;; Keep the law in the transported constructor key so instantiation after
;; separate compilation uses the same normal form as type expansion.
(def (application-type name runtime args)
  (if (and (pair? name) (eq? (car name) 'flatten)
           (!application? (car args))
           (equal? name (!application-constructor (car args))))
    (car args)
    (make-!application 'application name runtime args)))

;; Type expressions are deliberately separate from class descriptor names.
(def (optimizer-resolve-type-expression where expr)
  (match expr
    (['application name runtime . args]
     (application-type name (optimizer-resolve-type-expression where runtime)
                       (map (cut optimizer-resolve-type-expression where <>) args)))
    ([(or 'forall 'parameter) . _] (read-quantified-type where expr))
    ((? !parameter?) expr)
    ((? !forall?) expr)
    ([(and tag (or 'fn 'verified-fn)) . arms]
     (make-!fn 'procedure #f (map (cut apply make-!fn-arm <>) arms) (eq? tag 'verified-fn)))
    (['abort] (make-!abort))
    (['unspecified] unspecified-result)
    (['soft _] #f) ; conditional terms have no unconditional type
    (['values . components]
     (values-type (map (cut optimizer-resolve-type-expression where <>) components)))
    (['union . members]
     (union-type (map (cut optimizer-resolve-type-expression where <>) members)))
    (['nullable base]
     (nullable-type (optimizer-resolve-type-expression where base)))
    (#f #f)
    (else (optimizer-resolve-class where expr))))

(def (optimizer-type-expression type (local? #f))
  (cond
   ((or (!parameter? type) (!forall? type)) (write-quantified-type type local?))
   ((!abort? type) '(abort))
   ((!unspecified? type) '(unspecified))
   ((!application? type)
    (cons* 'application (!application-constructor type)
           (optimizer-type-expression (!application-runtime type) local?)
           (map (cut optimizer-type-expression <> local?) (!application-arguments type))))
   ((!values? type)
    (cons 'values (map (cut optimizer-type-expression <> local?) (!values-components type))))
   ((!union? type)
    (cons 'union (map (cut optimizer-type-expression <> local?) (!union-members type))))
   ((!nullable? type)
    (alet (base (optimizer-type-expression (!nullable-base type) local?))
      ['nullable base]))
   ((!fn? type)
    (cons (if (!fn-verified? type) 'verified-fn 'fn)
          (map (lambda (arm)
                 (map-fn-type-operands (cut write-quantified-type <> local?)
                                       (cdr (struct->list arm))))
            (!fn-arms type))))
   ((!procedure? type) 'procedure::t)
   (else (optimizer-lookup-class-name type))))

;; Let the producer project rich signatures while their hygienic references
;; are available. Nested types pass through the same admission boundary.
(def (quantified-signature-expression where parameters signature outer)
  (let (scopes (cons parameters outer))
    (def (project meta)
      (cond
       ((parameter-reference meta scopes))
       ((method-ref meta ':cast-signature)
        => (lambda (arms) (cons 'fn (arms meta project))))
       (else
        (match {:type meta}
          (['application name runtime . args]
           (admit-type-operation-rules! name meta)
           (cons* 'application name (project runtime) (map project args)))
          (['forall params body] (quantified-signature-expression where params body scopes))
          ([(and tag (? (cut memq <> '(union nullable values)))) . members]
           (cons tag (map project members)))
          (else (optimizer-meta-type-expression where meta))))))
    ['forall (length parameters) (project signature)]))

(def (optimizer-meta-type-expression where meta)
  (cond
   ((method-ref meta ':cast-signature)
    => (lambda (project)
         (cons 'fn (project meta (cut optimizer-meta-type-expression where <>)))))
   (else
    (let (type (optimizer-admit-type where meta))
      (optimizer-type-expression type #t)))))

(def (type-expression->datum stx)
  (ast-case stx ()
    ((head name runtime . args)
     (eq? (stx-e #'head) 'application)
     (cons* 'application (syntax->datum #'name) (type-expression->datum #'runtime)
            (stx-map type-expression->datum #'args)))
    ((head)
     (eq? (stx-e #'head) 'abort)
     '(abort))
    ((head . members)
     (memq (stx-e #'head) '(union values))
     (cons (stx-e #'head) (stx-map type-expression->datum #'members)))
    ((head base)
     (eq? (stx-e #'head) 'nullable)
     ['nullable (type-expression->datum #'base)])
    (_ (let (value (identifier-symbol stx))
         (if (and (object? value)
                  (or (method-ref value ':type) (method-ref value ':cast-signature)))
           (optimizer-meta-type-expression stx value)
           value)))))

(def (optimizer-result-type where declared)
  (if (eq? declared 'void::t) unspecified-result
      (optimizer-resolve-type-expression where declared)))

(def (optimizer-result-type-expression type)
  (if (!unspecified? type) 'void::t (optimizer-type-expression type #t)))

(def (optimizer-signature-return-type where (signature :? !signature))
  (and signature
       (cond
        ((memq 'abort (or signature.effect [])) (make-!abort))
        ((eq? signature.origin 'builtin)
         (optimizer-resolve-type-expression where signature.return))
        ((and signature.declared-return? (pair? signature.return) (eq? (car signature.return) 'fn))
         (optimizer-resolve-type-expression where (cons 'verified-fn (cdr signature.return))))
        (else (optimizer-result-type where signature.return)))))

(def (optimizer-lookup-method type-t method)
  (!class-lookup-method (optimizer-resolve-class 'lookup-method type-t) method))

(def (optimizer-top-level-method? sym)
  (hash-get (optimizer-info-methods (current-compile-optimizer-info)) sym))
