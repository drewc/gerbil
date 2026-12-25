(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g284467_|
    (##structure
     gx#syntax-quote::t
     '::collect-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284468_|
    (##structure
     gx#syntax-quote::t
     '::lift-modules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284469_|
    (gx#core-deserialize-mark
     '(0 (self . _%self282297%_) (stx . _%stx282292%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g284470_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284469_|)
     #f))
  (define |gxc[1]#_g284471_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284472_|
    (##structure
     gx#syntax-quote::t
     '::find-runtime-code
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284473_|
    (##structure
     gx#syntax-quote::t
     '::find-lambda-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284474_|
    (##structure
     gx#syntax-quote::t
     '::count-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284475_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-empty
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284476_|
    (##structure
     gx#syntax-quote::t
     '::generate-loader
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284477_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284478_|
    (##structure
     gx#syntax-quote::t
     '::generate-runtime-phi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284479_|
    (##structure
     gx#syntax-quote::t
     '::collect-expression-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284480_|
    (gx#core-deserialize-mark
     '(0
       (table . _%table282065%_)
       ($%table282161 . _%$%table282161282166%_)
       ($%table282118 . _%$%table282118282123%_)
       ($obj . _%$obj282063%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g284481_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284480_|)
     #f))
  (define |gxc[1]#_g284482_|
    (gx#core-deserialize-mark
     '(0 (self . _%self282044%_) (stx . _%stx281965%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g284483_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284482_|)
     #f))
  (define |gxc[1]#_g284484_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284485_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284482_|)
     #f))
  (define |gxc[1]#_g284486_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284487_|
    (##structure
     gx#syntax-quote::t
     '::generate-meta
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284488_|
    (gx#core-deserialize-mark
     '(0 (self . _%self281886%_) (stx . _%stx281881%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g284489_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284488_|)
     #f))
  (define |gxc[1]#_g284490_|
    (##structure
     gx#syntax-quote::t
     '::generate-meta-phi
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284491_|
    (gx#core-deserialize-mark
     '(0 (self . _%self281802%_) (stx . _%stx281797%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g284492_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284491_|)
     #f))
  (define |gxc[1]#_g284493_|
    (##structure
     gx#syntax-quote::t
     'meta-state-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g284494_|
    (gx#core-deserialize-mark
     '(0
       (ctx . _%ctx271188%_)
       (code . _%code271247%_)
       (phi . _%phi271131%_)
       (n . _%n271069%_)
       ($obj . _%$obj271067%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g284495_|
    (##structure
     gx#syntax-quote::t
     'ctx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284494_|)
     #f))
  (define |gxc[1]#_g284496_|
    (##structure
     gx#syntax-quote::t
     'phi
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284494_|)
     #f))
  (define |gxc[1]#_g284497_|
    (##structure
     gx#syntax-quote::t
     'n
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284494_|)
     #f))
  (define |gxc[1]#_g284498_|
    (##structure
     gx#syntax-quote::t
     'code
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g284494_|)
     #f))
  (define |gxc[1]#_g284499_|
    (##structure
     gx#syntax-quote::t
     'meta-state
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/compile~0~types#::collect-bindings?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284467_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284468_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules-modules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284468_|)
       'modules
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::lift-modules-modules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284468_|)
       'modules
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::lift-modules-modules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284468_|)
       'modules
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::lift-modules-modules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284468_|)
       'modules
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-lift-modules
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g284470_| 'stx)
                               |gxc[1]#_g284471_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(modules required modules: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::find-runtime-code?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284472_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::find-lambda-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284473_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::count-values?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284474_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime-empty?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284475_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-loader?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284476_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284477_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-runtime-phi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284478_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284479_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284479_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284479_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::collect-expression-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284479_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::collect-expression-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284479_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-::collect-expression-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g284481_| 'table)
                               |gxc[1]#_g284471_|
                               'table:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g284479_|))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::collect-expression-refs-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284479_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#apply-collect-expression-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g284483_| 'stx)
                               |gxc[1]#_g284471_|
                               '#f
                               '())
                         (list |gxc[1]#_g284484_|
                               |gxc[1]#_g284471_|
                               'table:
                               (list |gxc[1]#_g284485_| |gxc[1]#_g284486_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::generate-meta?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284487_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284487_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284487_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284487_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284487_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-generate-meta
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g284489_| 'stx)
                               |gxc[1]#_g284471_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(state required state: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284490_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284490_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#::generate-meta-phi-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284490_|)
       'state
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-phi-state
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284490_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&::generate-meta-phi-state-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284490_|)
       'state
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#apply-generate-meta-phi
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g284492_| 'stx)
                               |gxc[1]#_g284471_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(state required state: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#lift-modules-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lift-modules)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-check-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((vals required #f ())
           (hd required #f ())
           (expr required #f ())
           (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-values-ref
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((var required #f ())
           (i required #f ())
           (rest required #f ())
           (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-values->list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((var required #f ()) (i required #f ()) (count optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ())
           (stx required #f ())
           (compiled-body? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-let-values-bind
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((vals required #f ()) (hd required #f ()) (count optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-runtime-letrec-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ())
           (stx required #f ())
           (compiled-body? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-import%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-provide%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-type-repr
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((expr required #f ()) (in-type-section? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-phi-define-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta-phi)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#generate-meta-phi-expr
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::generate-meta-phi)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-block?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-ctx
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'ctx
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'phi
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'code
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'ctx
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'phi
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-block-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'code
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-ctx
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'ctx
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'phi
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'code
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'ctx
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'phi
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-block-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'code
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-meta-state-block
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g284495_| 'ctx)
                               |gxc[1]#_g284471_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: expander-context)))
                         (list (gx#datum->syntax |gxc[1]#_g284496_| 'phi)
                               |gxc[1]#_g284471_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g284497_| 'n)
                               |gxc[1]#_g284471_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (U :fixnum :string))))
                         (list (gx#datum->syntax |gxc[1]#_g284498_| 'code)
                               |gxc[1]#_g284471_|
                               '#f
                               '()))
                   |gxc[1]#_g284493_|))
       '#f
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-block-ctx-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'ctx
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-block-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'phi
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-block-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284493_|)
       'n
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#make-meta-state
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())) meta-state))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-src
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'src
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-open
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'open
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'src
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'n
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-unchecked-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'open
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-src
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'src
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-n
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-open
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'open
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'src
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'n
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-unchecked-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'open
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#&meta-state-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/compile~0~types#meta-state-src-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'src
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-n-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'n
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#meta-state-open-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g284499_|)
       'open
       '#t
       '#t))
    (define gerbil/compiler/compile~0~types#generate-meta-type-section
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((state required #f (: meta-state))
           (generate required #f (: :procedure)))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#meta-state-begin-phi!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((state required #f (: meta-state)) (phi required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#collect-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-expression-refs))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/compile~0~types#collect-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-expression-refs))
           (stx required #f ()))
          #f))
       '#t
       'lambda))))
