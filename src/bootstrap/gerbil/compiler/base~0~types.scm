(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g261330_|
    (##structure
     gx#syntax-quote::t
     'symbol-table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g261331_|
    (##structure
     gx#syntax-quote::t
     'compile-budgets
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g261332_|
    (gx#core-deserialize-mark
     '(0
       ($%inference260268 . _%$%inference260268260276%_)
       ($obj . _%$obj260152%_)
       ($%fixpoint260267 . _%$%fixpoint260267260274%_)
       (inference . _%inference260154%_)
       ($%reported260269 . _%$%reported260269260278%_)
       (fixpoint . _%fixpoint260211%_)
       ($%fixpoint260332 . _%$%fixpoint260332260339%_)
       ($%inference260333 . _%$%inference260333260341%_)
       (reported . _%reported260285%_)
       ($%reported260334 . _%$%reported260334260343%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g261333_|
    (##structure
     gx#syntax-quote::t
     'fixpoint
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g261332_|)
     #f))
  (define |gxc[1]#_g261334_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g261335_|
    (##structure
     gx#syntax-quote::t
     'inference
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g261332_|)
     #f))
  (define |gxc[1]#_g261336_|
    (##structure
     gx#syntax-quote::t
     'reported
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g261332_|)
     #f))
  (define |gxc[1]#_g261337_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g261338_|
    (##structure
     gx#syntax-quote::t
     'CompilerBug
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/base~0~types#symbol-table?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#make-symbol-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() symbol-table))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#symbol-table-gensyms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'gensyms
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-bindings
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'bindings
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-phase-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'phase-resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'gensyms
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'bindings
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-unchecked-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'phase-resolutions
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-gensyms
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'gensyms
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-bindings
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'bindings
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-phase-resolutions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'phase-resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'gensyms
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'bindings
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&symbol-table-unchecked-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'phase-resolutions
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#symbol-table-gensyms-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'gensyms
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#symbol-table-bindings-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'bindings
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#symbol-table-phase-resolutions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261330_|)
       'phase-resolutions
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#raise-compile-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((message required #f ()) (stx required #f ()) (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-warning
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#report-compile-warning
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-budgets?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-fixpoint
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'fixpoint
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-inference
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'inference
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-reported
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'reported
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-unchecked-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'fixpoint
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-unchecked-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'inference
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#compile-budgets-reported-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'reported
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-fixpoint
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'fixpoint
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-inference
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'inference
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-reported
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'reported
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-unchecked-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'fixpoint
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-unchecked-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'inference
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&compile-budgets-reported-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'reported
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#make-compile-budgets
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g261333_| 'fixpoint)
                               |gxc[1]#_g261334_|
                               'fixpoint:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g261335_| 'inference)
                               |gxc[1]#_g261334_|
                               'inference:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g261336_| 'reported)
                               |gxc[1]#_g261337_|
                               'reported:
                               '()))
                   |gxc[1]#_g261331_|))
       '#f
       'lambda))
    (define gerbil/compiler/base~0~types#compile-budgets-fixpoint-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'fixpoint
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#compile-budgets-inference-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261331_|)
       'inference
       '#t
       '#t))
    (define gerbil/compiler/base~0~types#warn-budget-exhausted
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((group required #f ())
           (limit required #f ())
           (stx required #f ())
           (message required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#CompilerBug?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'continuation
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'message
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'irritants
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'where
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'continuation
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'message
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'irritants
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#CompilerBug-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'where
       '#t
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'continuation
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'message
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'irritants
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'where
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'continuation
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'message
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'irritants
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#&CompilerBug-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g261338_|)
       'where
       '#f
       '#f))
    (define gerbil/compiler/base~0~types#raise-compiler-bug
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((where required #f ())
           (origin required #f ())
           (message required #f (: :string))
           (irritants required #f (: List)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#verbose
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((args rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())) (Maybe binding)))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#compile-syntax-local-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#generate-runtime-temporary
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((top optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#generate-runtime-gensym-reference
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((sym required #f ()) (quote? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#runtime-identifier-properties
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (encode-type optional #f ())
           (lift-type optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#add-compile-job!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((thunk required #f ()) (name optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/base~0~types#execute-pending-compile-jobs!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((cores optional #f ())) #f))
       '#t
       'lambda))))
