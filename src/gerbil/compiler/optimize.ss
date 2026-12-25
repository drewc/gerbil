;;; -*- Gerbil -*-
;;; (C) vyzo at hackzen.org
;;; gerbil compiler optimization passes
prelude: "../core"
package: gerbil/compiler
namespace: gxc

(import (only-in "../runtime/hash" hash->list hash-get hash-put!)
        "../core/expander"
        "../expander"
        "base"
        "method"
        "compile"
        "optimize-base"
        "optimize-xform"
        "optimize-flow"
        "inference"
        "optimize-inference"
        (only-in "optimize-predicates" apply-module-proof-definitions)
        "optimize-arithmetic"
        "optimize-top"
        "optimize-spec"
        "optimize-ann"
        "optimize-call")
(export #t)

;; sticky to persist across batch compilation and avoid reloading ssxi modules
(def (optimizer-info-init!)
  (unless (current-compile-optimizer-info)
    (current-compile-optimizer-info (make-optimizer-info))))

;;; optimizer entry point
;; Load builtin and imported facts before checking the module. Both optimization
;; levels verify the source and can publish summaries. Only the optimizing path
;; replaces verified calls with faster entries.
(def (optimize! ctx (rewrite? #t) (method-modules #f))
  (parameterize ((current-compile-local-type (make-hash-table-eq))
                 (current-module-pragmas (make-hash-table-eq)))
    ;; load builtins
    (optimizer-load-builtin-ssxi ctx)
    ;; load deps
    (optimizer-load-ssxi-deps ctx)
    ;; mark ssxi presence for batch
    (hash-put! (optimizer-info-ssxi (current-compile-optimizer-info))
               (expander-context-id ctx)
               #t)
    (let* ((source (module-context-code ctx))
           (sources (make-hash-table-eq))
           (methods [])
           (code (check-source source rewrite? sources
                   (lambda (decl)
                     ;; A method is an external entry even on a private class.
                     (when (and method-modules (fxzero? (current-expander-phi)))
                       (hash-put! method-modules (current-expander-context) #t))
                     ;; The SSXI already includes local methods in the class declaration.
                     (unless (hash-get sources (cadr decl))
                       (set! methods (cons decl methods)))))))
      (cond
       (rewrite?
        (set! (module-context-code ctx) (optimize-checked-source code sources)))
       (else
        (set! (module-context-code ctx) code)
        (apply-collect-top-level-declarations code)))
      (reverse methods))))

;;; ssxi loading
(def (builtin-ssxi-path)
  (path-expand "builtin.ssxi"
    (path-directory (core-resolve-library-module-path ':gerbil/compiler))))

(def (optimizer-load-builtin-ssxi ctx)
  (def (load-it! id)
    (unless (hash-get (optimizer-info-ssxi (current-compile-optimizer-info)) id)
      (if (eq? id 'gerbil/builtin)
        (read-ssxi! (builtin-ssxi-path) id)
        (let (provider (or (hash-get __module-registry id)
                           (core-resolve-library-module-path (make-symbol ":" id))))
          (if (module-context? provider)
            (optimizer-import-ssxi provider)
            (load-adjacent-ssxi! provider id))))
      (hash-put! (optimizer-info-ssxi (current-compile-optimizer-info))
                 id
                 #t)))

  (let* ((modid (expander-context-id ctx))
         (modid-str (symbol->string modid)))
    (if (or (string-prefix? "gerbil/runtime" modid-str)
            (string-prefix? "gerbil/core" modid-str))
      ;; don't laod the runtime when building core or itself, as it can
      ;; create a vicious bootstrap cycle because of forward references
      (for-each load-it!
                '(gerbil/builtin))
      (for-each load-it!
                '(gerbil/builtin
                  gerbil/runtime/gambit
                  gerbil/runtime/util
                  gerbil/runtime/table
                  gerbil/runtime/control
                  gerbil/runtime/system
                  gerbil/runtime/c3
                  gerbil/runtime/mop
                  gerbil/runtime/mop-system-classes
                  gerbil/runtime/error
                  gerbil/runtime/interface
                  gerbil/runtime/hash
                  gerbil/runtime/thread
                  gerbil/runtime/readtable
                  gerbil/runtime/repl
                  gerbil/runtime/loader
                  gerbil/runtime/init
                  gerbil/runtime)))))

(def (optimizer-load-ssxi-deps ctx)
  (def loaded (optimizer-info-ssxi (current-compile-optimizer-info)))
  (def seen (make-hash-table-eq))

  ;; One SSXI covers the whole file. Visit imports at every nesting depth
  ;; before reading declarations that may refer to those dependencies.
  (def (visit-file mod)
    (alet (prelude (core-context-prelude mod)) (load-context prelude))
    (let walk ((mod mod))
      (for-each visit-import (module-context-import mod))
      (for-each walk (module-context-submodules mod))))

  (def (load-context mod)
    (unless (or (hash-get loaded (expander-context-id mod)) (hash-get seen mod))
      (hash-put! seen mod #t)
      (cond
       ((prelude-context? mod)
        (for-each visit-import (prelude-context-import mod))
        (optimizer-load-ssxi mod))
       ((module-context? (phi-context-super mod))
        (load-context (phi-context-super mod)))
       (else
        (visit-file mod)
        (optimizer-load-ssxi mod)))))

  (def (visit-import in)
    (cond
     ((or (module-context? in) (prelude-context? in)) (load-context in))
     ((module-import? in) (visit-import (module-import-source in)))
     ((module-export? in) (visit-import (module-export-context in)))
     ((import-set? in) (visit-import (import-set-source in)))
     (else (error "Unexpected module import" in))))

  (hash-put! seen ctx #t)
  (visit-file ctx))

(def (optimizer-load-ssxi ctx)
  (unless (and (module-context? ctx)
               (list? (module-context-path ctx)))
    (let* ((ht (optimizer-info-ssxi (current-compile-optimizer-info)))
           (id (expander-context-id ctx))
           (mod (hash-get ht id)))
      (or mod
          (let* ((mod (optimizer-import-ssxi ctx))
                 (val (or mod #!void)))
            (hash-put! ht id val)
            val)))))

;; A source import may use a sidecar emitted for that very context in this
;; output directory. Installed modules use the sidecar adjacent to their SSI.
(def compiled-ssxi-sources (make-hash-table weak-values: #t))

(def (optimizer-import-ssxi ctx)
  (alet (path (if (module-context? ctx) (module-context-path ctx) (prelude-context-path ctx)))
    (and (string? path)
         (if (and (module-context? ctx) (not (equal? (path-extension path) ".ssi")))
           (let (sidecar (path-expand (string-append (compile-module-output-base ctx) ".ssxi")))
             (and (file-exists? sidecar)
                  (if (eq? ctx (hash-get compiled-ssxi-sources sidecar))
                    (read-ssxi! sidecar (expander-context-id ctx))
                    (and (current-compile-optimize)
                         (eq? (current-compilation-target) 'C)
                         (import-source-fixed-entries! ctx sidecar)))))
           (load-adjacent-ssxi! path (expander-context-id ctx))))))

;; A fresh compiler expands a relative source import again. Only use fixed
;; entries confirmed by both that expansion and the compiled provider. The
;; same module name alone cannot establish types, effects or inline rules.
(def (import-source-fixed-entries! ctx path)
  (def entries (optimizer-info-fixed-entries (current-compile-optimizer-info)))
  (def arities (make-hash-table-eq))
  (def (read-arities port)
    (when (equal? (read port) ['gerbil-ssxi 1 (expander-context-id ctx)])
      (let loop ()
        (let (record (read port))
          (unless (eof-object? record)
            (match record
              (['declare-type name _ arity] (hash-put! arities name arity))
              (_ (void)))
            (loop))))))
  (def (visit hd rhs)
    (ast-case hd ()
      ((id)
       (when (and (fxzero? (current-expander-phi)) (identifier? #'id))
         (alet* ((name (identifier-symbol #'id))
                 (arity (hash-get arities name)))
           (when (eqv? arity (fixed-entry-arity #'id rhs))
             (hash-put! entries name arity)))))
      (_ (void))))
  (call-with-input-file path read-arities)
  (and (fxpositive? (hash-length arities))
       (parameterize ((current-expander-context ctx)
                      (current-expander-phi 0))
         (apply-module-proof-definitions (module-context-code ctx) visit: visit)
         #t)))

(def (load-adjacent-ssxi! (provider :- :string) (id :- :symbol))
  (and (equal? (path-extension provider) ".ssi")
       (let (path (string-append (path-strip-extension provider) ".ssxi"))
         ;; An absent file could silently erase a provider's inferred effects.
         (unless (file-exists? path)
           (raise-compile-error "Missing SSXI, rebuild the provider" provider id path))
         (read-ssxi! path id))))

(def (read-ssxi! (path :- :string) (id :- :symbol))
  (def (decode type)
    (def (procedure make args)
      (match args
        ([arity dispatch signature: sig]
         (make arity dispatch signature: (apply make-!signature sig)))
        ([arity dispatch] (make arity dispatch))))
    (match type
      (['@type expr] (optimizer-resolve-type-expression path expr))
      (['@lambda . args] (procedure make-!lambda args))
      (['@case-lambda . clauses]
       (make-!case-lambda (map (cut procedure make-!lambda <>) clauses)))
      (['@primitive-lambda . args] (procedure make-!primitive-lambda args))
      (['@primitive-case-lambda . clauses]
       (make-!primitive-case-lambda (map (cut procedure make-!primitive-lambda <>) clauses)))
      (['@class . fields] (apply make-!class fields))
      (['@alias name] (make-!alias name))
      (['@predicate klass] (make-!predicate klass))
      (['@primitive-predicate klass] (make-!primitive-predicate klass))
      (['@instance-predicate klass] (make-!instance-predicate klass))
      (['@interface-satisfiability-predicate klass] (make-!interface-satisfiability-predicate klass))
      (['@constructor klass] (make-!constructor klass))
      (['@accessor klass slot checked?] (make-!accessor klass slot checked?))
      (['@mutator klass slot checked?] (make-!mutator klass slot checked?))
      (['@interface klass methods] (make-!interface klass methods))
      (['@kw-lambda table dispatch] (make-!kw-lambda table dispatch))
      (['@kw-lambda-dispatch keys main] (make-!kw-lambda-primary keys main))
      (else (raise-compile-error "Unknown SSXI type declaration" path type))))
  (verbose "Loading SSXI " path)
  (call-with-input-file path
    (lambda (port)
      (let (header (read port))
        (unless (equal? header ['gerbil-ssxi 1 id])
          (raise-compile-error "Incompatible SSXI header; rebuild the provider" path id header)))
      (let loop ()
        (let (record (read port))
          (unless (eof-object? record)
            (match record
              (['declare-type name type arity]
               (optimizer-declare-type! name (decode type))
               (hash-put! (optimizer-info-fixed-entries (current-compile-optimizer-info)) name arity))
              (['declare-type name type]
               (optimizer-declare-type! name (decode type)))
              (['declare-case-dispatch name type]
               (hash-put! (optimizer-case-dispatch) name (decode type)))
              (['declare-class name type]
               (optimizer-declare-class! name (decode type))
               (optimizer-declare-type! name (optimizer-resolve-class path 'class::t)))
              (['declare-builtin-class name type] (optimizer-declare-builtin-class! name (decode type)))
              (['declare-method klass method impl rebind?]
               (optimizer-declare-method! klass method impl rebind?))
              (['declare-predicate name . clauses]
               (load-predicate-summary! name clauses))
              (['declare-higher-order-summary name summary]
               (register-higher-order-summary! name summary))
              (['declare-inference-rule name head . premises]
               (inference-add-rule! (optimizer-info-inference-rules (current-compile-optimizer-info))
                 name head premises))
              (['declare-inline-rule! name code]
               (let (proc (optimizer-lookup-type name))
                 (unless (!lambda? proc)
                   (raise-compile-error "SSXI inline rule requires a procedure declaration" path name))
                 (install-compiled-inline-rule! proc code)))
              (else (raise-compile-error "Unknown SSXI declaration" path record)))
            (loop))))))
  #t)

;; Each record is one reader datum. Flatten the generator's sequences and
;; omit its empty results. The header pairs the artifact with its module.
(def (write-ssxi (id :- :symbol) records port)
  (def (emit record)
    (if (and (pair? record) (eq? (car record) 'begin))
      (for-each emit (cdr record))
      (begin (write record port) (newline port))))
  (emit ['gerbil-ssxi 1 id])
  (emit records))

;;; source transforms
;; Collect facts about the original bindings before lifting changes the tree.
;; Iterate type refinement until stable, then check proofs. A proof can reveal
;; the type of a projection, in which case dependents need another round before
;; return contracts can be verified.
(def (check-source stx generate-specializers? (sources (make-hash-table-eq)) (emit-method void))
  (def rules (optimizer-info-inference-rules (current-compile-optimizer-info)))
  (def calls (make-hash-table-eq))
  (def writes (make-hash-table-eq))
  (def candidates (collect-source-bindings stx rules sources calls writes))
  (apply-collect-top-level-type-info stx)
  (collect-method-declarations stx emit:
    (lambda (decl)
      (apply optimizer-declare-method! (cdr decl))
      (emit-method decl)))
  ;; Verification walks rich arms in place. Lifting rewrites nested module contexts.
  (let* ((predicate-facts (infer-predicate-summaries! stx rules candidates))
         (arithmetic (make-arithmetic-context rules predicate-facts sources))
         (stx (if generate-specializers?
                (apply-lift-top-lambdas (apply-generate-method-specializers stx))
                stx)))
    ;; full type collection for type directed optimizations
    (apply-collect-type-info stx)
    (parameterize ((current-primitive-result-refiner (arithmetic-result-refiner arithmetic)))
      (def guarded (check-component-operations stx sources))
      (refine-types! guarded calls writes)
      (let* ((pass (::refine-type-info calls: calls writes: writes))
             ;; A projection can prove a rigid result on this path without
             ;; authorizing a rewrite. Key these proofs by the original call.
             (projections (make-hash-table-eq))
             (checked (infer-source-checks guarded rules generate-specializers? predicate-facts pass projections
                        (arithmetic-proof-lowerer arithmetic))))
        ;; The proof pass records live projection types on the checked tree.
        ;; Propagate them through local bindings before optimizing calls.
        (when (&::type-iteration-changed? pass) (refine-types! checked calls writes))
        (apply-check-return-type guarded projections sources)
        (if generate-specializers?
          (optimize-arithmetic checked rules predicate-facts arithmetic)
          guarded)))))

;; Process expansion-specific annotations before rewriting calls so match and
;; syntax-case still have the shapes their optimizers expect.
(def (optimize-checked-source stx (sources #f))
  (apply-collect-top-level-declarations stx)
  (apply-optimize-call (apply-optimize-annotated stx) sources))

(def (optimize-source stx)
  (let (sources (make-hash-table-eq))
    (optimize-checked-source (check-source stx #t sources) sources)))

;; Emit .ssxi records for the next compiler invocation. The .ssi already
;; describes the module to the expander. Here we retain information needed to
;; repeat optimizations across module boundaries.
(defcompile-method (apply-generate-ssxi) (::generate-ssxi ::generate-runtime-empty)
  ()
  final:
  (%#begin            generate-runtime-begin%)
  (%#begin-syntax     generate-ssxi-begin-syntax%)
  (%#begin-annotation generate-ssxi-begin-annotation%)
  (%#module           generate-ssxi-module%)
  (%#define-values    generate-ssxi-define-values%))

;;; apply-generate-ssxi
;; Resolve transformer declarations at the phase where the bindings live.
(def (generate-ssxi-begin-syntax% self stx)
  (ast-case stx ()
    ((_ . forms)
     (parameterize ((current-expander-phi (fx1+ (current-expander-phi))))
       (generate-runtime-begin% self stx)))))

;; Read the nested context's current code to include changes made by earlier
;; passes.
(def (generate-ssxi-module% self stx)
  (ast-case stx ()
    ((_ id . body)
     (let* ((ctx (compile-syntax-local-e #'id))
            (code (module-context-code ctx)))
       (parameterize ((current-expander-context ctx))
         (compile-e self code))))))

;; Only an immutable definition with an actual fixed entry establishes the
;; calling convention. A procedure type alone could describe a rest wrapper.
(def (fixed-entry-arity id rhs)
  (and (fxzero? (current-expander-phi))
       (not (mutable-binding? id))
       (let recur ((expr rhs))
         (ast-case expr (%#begin-annotation %#lambda)
           ((%#begin-annotation _ body) (recur #'body))
           ((%#lambda (arg ...) _) (length #'(arg ...)))
           (_ #f)))))

;; Emit class layouts for descriptor definitions and type references for
;; ordinary values. Associate each binding with its own proof rules and any
;; separately lifted dispatch entries.
(def (generate-ssxi-define-values% self stx)
  (def (generate-type sym)
    (cond
     ((optimizer-lookup-class sym)
      => (lambda (klass)
           (verbose "generate class decl" sym)
           ['declare-class sym {klass.typedecl}]))
     ((optimizer-lookup-type sym)
      => (lambda (type)
           (verbose "generate typedecl " sym " " type)
           (cond
            ((!class? type)
             ['declare-type sym ['@type (optimizer-lookup-class-name type)]])
            ((and (!kw-lambda? type) (gensym-reference? (!kw-lambda-dispatch type)))
             ;; An unlifted keyword dispatcher is local to the wrapper.
             '(begin))
            ((and (!forall? type) (hash-get (optimizer-case-dispatch) sym))
             => (lambda (dispatch)
                  ['begin ['declare-type sym {type.typedecl}]
                          ['declare-case-dispatch sym {dispatch.typedecl}]]))
            (else ['declare-type sym {type.typedecl}]))))
     (else '(begin))))

  (def (generate-e id (rhs #f))
    (let* ((sym (and (identifier? id) (identifier-symbol id)))
           (type (generate-type sym))
           (type (cond
                  ((and rhs (eq? (car type) 'declare-type) (fixed-entry-arity id rhs))
                   => (lambda (arity)
                        ;; Batch clients also use the record before rereading the file.
                        (hash-put! (optimizer-info-fixed-entries (current-compile-optimizer-info))
                                   sym arity)
                        (append type [arity])))
                  (else type)))
           (proofs (binding-proof-declarations
                    (optimizer-info-inference-rules (current-compile-optimizer-info)) sym)))
      (if (null? proofs) type ['begin type proofs ...])))

  (ast-case stx ()
    ((_ (id) rhs)
     (generate-e #'id #'rhs))
    ((_ (id ...) _)
     (let (types (map generate-e #'(id ...)))
       ['begin types ...]))))

;; Capture module-level registrations before call optimization selects a
;; positional or unchecked entry of bind-method!. A method may be defined in
;; a different module from its class descriptor.
(defcompile-method (collect-method-declarations emit: emit)
  (::method-declarations ::void)
  ((emit : :procedure))
  final:
  (%#begin            apply-begin%)
  (%#begin-syntax     apply-begin-syntax%)
  (%#begin-annotation apply-begin-annotation%)
  (%#module           apply-module%)
  (%#call             collect-method-declaration%))

;; Send recognized registrations to the collector before the call changes shape.
;; Unrelated calls contribute no records.
(def (collect-method-declaration% (self :- ::method-declarations) stx)
  (alet (decl (method-declaration stx))
    (self.emit decl)))

;; Publish inline rules and specializer declarations. A private worker needs a
;; type record too so an importing compiler can check its calls.
(def (generate-ssxi-begin-annotation% self stx)
  (ast-case stx (@inline @procedure-specializer %#quote)
    ((_ (@procedure-specializer name target worker) _)
     (let* ((rule (procedure-specializer-rule #'name #'target #'worker))
            (binding (compile-resolve-identifier #'worker))
            (signature (optimizer-meta-type-expression stx (runtime-binding-type binding))))
       ;; The private generated worker can be absent from the public type table.
       ['begin ['declare-type (identifier-symbol #'worker) ['@type signature]]
               ['declare-inference-rule (list-ref rule 3) rule]]))
    ((_ (@inline proc) (%#quote rules))
     (let* ((id (identifier-symbol #'proc))
            (type (optimizer-lookup-type id)))
       ['declare-inline-rule! id (!lambda-inline-typedecl type)]))
    ((_ ann body) '(begin))))

;; Each typedecl method writes one shadow type as reader data. The tag selects
;; its reconstruction path when another module loads the .ssxi.
;; An unspecified result conveys no evidence about the returned object.
(defmethod {typedecl !unspecified}
  (lambda (self)
    '(@type (unspecified))))

;; Preserve the absence of a normal return so callers can ignore aborting
;; branches when joining result types.
(defmethod {typedecl !abort}
  (lambda (self)
    '(@type (abort))))

;; Preserve the count and the type at each position in the result bundle.
(defmethod {typedecl !values}
  (lambda (self)
    ['@type (optimizer-type-expression self)]))

;; Encode the type constructor together with the actual type arguments.
(defmethod {typedecl !application}
  (lambda (self)
    ['@type (optimizer-type-expression self)]))

;; Keep the alternatives so callers can narrow the result after a test.
(defmethod {typedecl !union}
  (lambda (self)
    ['@type (optimizer-type-expression self)]))

;; Retain the distinction between the payload type and a possible #f.
(defmethod {typedecl !nullable}
  (lambda (self)
    ['@type (optimizer-type-expression self)]))

;; Refer to the target by ID so the loader can resolve the shared binding.
(defmethod {typedecl !alias}
  (lambda (self)
    ['@alias self.id]))

;; MOP
;; Save the computed layout and precedence order alongside the direct
;; declarations. Turn the method table into portable binding pairs.
(defmethod {typedecl !class}
  (lambda (self)
    (with ((!class id super precendence-list slots fields constructor struct? final? system? metaclass methods) self)
      ['@class id super precendence-list slots fields constructor struct? final? system? metaclass (and methods (hash->list methods))])))

;; A class predicate names the class established on success.
(defmethod {typedecl !predicate}
  (lambda (self)
    ['@predicate self.id]))

;; Keep wrapper membership distinct from interface satisfiability on reload.
(defmethod {typedecl !instance-predicate}
  (lambda (self)
    ['@instance-predicate self.id]))

;; An affirmative answer permits adaptation, which may allocate a wrapper.
(defmethod {typedecl !interface-satisfiability-predicate}
  (lambda (self)
    ['@interface-satisfiability-predicate self.id]))

;; The instance class ID suffices to reconstruct the constructor signature.
(defmethod {typedecl !constructor}
  (lambda (self)
    ['@constructor self.id]))

;; Retain the logical slot and whether this entry checks its receiver.
(defmethod {typedecl !accessor}
  (lambda (self)
    ['@accessor self.id self.slot self.checked?]))

;; Keep the writer's check policy independent of the corresponding reader.
(defmethod {typedecl !mutator}
  (lambda (self)
    ['@mutator self.id self.slot self.checked?]))

;; interfaces
;; Export the interface identity and the methods known to the optimizer.
(defmethod {typedecl !interface}
  (lambda (self)
    ['@interface self.id self.methods]))

;; procedure types
;; Preserve the full procedure contract independently of any implementation.
(defmethod {typedecl !fn}
  (lambda (self)
    ['@type (optimizer-type-expression self)]))

;; Keep the binder with the signature so references to type parameters retain
;; their scope on import.
(defmethod {typedecl !forall}
  (lambda (self)
    ['@type (optimizer-type-expression self)]))

;; Publish only dispatch targets another module can name. Keep arity even when a
;; lifted arm's signature depends on an enclosing binder.
(defmethod {typedecl !lambda}
  (lambda (self)
    ;; Lifted implementation arms have no binder of their own in SSXI.
    ;; Publish their calling convention. The public binding carries forall.
    (def (open? term)
      (or (!parameter? term)
          (and (pair? term) (or (open? (car term)) (open? (cdr term))))))
    (with ((!lambda _ signature arity dispatch) self)
      (let (entry (and dispatch (not (gensym-reference? dispatch)) dispatch))
        (if (and signature
                 (not (open? (!signature-return signature)))
                 (not (open? (!signature-arguments signature))))
          (using (signature :- !signature)
            ['@lambda arity entry
                      signature: [return: signature.return
                                  effect: signature.effect
                                  arguments: signature.arguments
                                  unchecked: signature.unchecked
                                  origin: signature.origin
                                  ;; Only compound results can lose their
                                  ;; structural evidence across a call.
                                  (if (and (pair? signature.return)
                                           (!signature-declared-return? signature))
                                    [declared-return?: #t] []) ...]])
          ['@lambda arity entry])))))

;; Encode the arms in dispatch order under a single case-lambda tag.
(defmethod {typedecl !case-lambda}
  (lambda (self)
    (def (clause-e clause)
      (cdr {clause.typedecl}))
      ['@case-lambda (map clause-e self.clauses) ...]))

;; The keyword table determines where each supplied argument is placed.
(defmethod {typedecl !kw-lambda}
  (lambda (self)
    ['@kw-lambda self.table self.dispatch]))

;; Link the ordered keyword positions to the main positional entry.
(defmethod {typedecl !kw-lambda-primary}
  (lambda (self)
    ['@kw-lambda-dispatch self.keys self.main]))

;; Mark this test as a primitive so clients can use its builtin semantics.
(defmethod {typedecl !primitive-predicate}
  (lambda (self)
    ['@primitive-predicate self.id]))

;; Share the ordinary lambda payload while retaining primitive dispatch.
(defmethod {typedecl !primitive-lambda}
  (lambda (self)
    (cons '@primitive-lambda (cdr (!lambda::typedecl self)))))

;; Tag the entire ordered set of clauses as a primitive procedure.
(defmethod {typedecl !primitive-case-lambda}
  (lambda (self)
    (cons '@primitive-case-lambda (cdr (!case-lambda::typedecl self)))))
