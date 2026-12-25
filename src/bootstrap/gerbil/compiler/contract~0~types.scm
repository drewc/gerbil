(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g268887_|
    (##structure
     gx#syntax-quote::t
     '::declared-value-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g268888_|
    (gx#core-deserialize-mark
     '(0
       ($%results268490 . _%$%results268490268501%_)
       ($%lookup268553 . _%$%lookup268553268563%_)
       ($%seen268488 . _%$%seen268488268497%_)
       ($obj . _%$obj268432%_)
       (results . _%results268512%_)
       (sources . _%sources268434%_)
       ($%results268554 . _%$%results268554268565%_)
       (lookup . _%lookup268509%_)
       ($%lookup268489 . _%$%lookup268489268499%_)
       (seen . _%seen268506%_)
       ($%seen268552 . _%$%seen268552268561%_)
       ($%sources268487 . _%$%sources268487268495%_)
       ($%sources268551 . _%$%sources268551268559%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g268889_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268888_|)
     #f))
  (define |gxc[1]#_g268890_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g268891_|
    (##structure
     gx#syntax-quote::t
     'seen
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268888_|)
     #f))
  (define |gxc[1]#_g268892_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g268893_|
    (##structure
     gx#syntax-quote::t
     'lookup
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268888_|)
     #f))
  (define |gxc[1]#_g268894_|
    (##structure
     gx#syntax-quote::t
     'results
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268888_|)
     #f))
  (define |gxc[1]#_g268895_|
    (gx#core-deserialize-mark
     '(0 (self . _%self268413%_) (stx . _%stx268298%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g268896_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268895_|)
     #f))
  (define |gxc[1]#_g268897_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g268898_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268895_|)
     #f))
  (define |gxc[1]#_g268899_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g268900_|
    (##structure
     gx#syntax-quote::t
     '::component-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g268901_|
    (gx#core-deserialize-mark
     '(0
       (guards . _%guards267244%_)
       ($%guards267340 . _%$%guards267340267345%_)
       ($%guards267297 . _%$%guards267297267302%_)
       ($obj . _%$obj267242%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g268902_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268901_|)
     #f))
  (define |gxc[1]#_g268903_|
    (gx#core-deserialize-mark
     '(0 (self . _%self267223%_) (stx . _%stx267144%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g268904_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268903_|)
     #f))
  (define |gxc[1]#_g268905_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g268906_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g268903_|)
     #f))
  (begin
    (define gerbil/compiler/contract~0~types#::declared-value-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'sources
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'seen
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'lookup
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::declared-value-type-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'results
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-sources
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-seen
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-lookup
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-results
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-unchecked-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'sources
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-seen-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'seen
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-lookup-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'lookup
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::declared-value-type-results-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'results
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#make-::declared-value-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g268889_| 'sources)
                               |gxc[1]#_g268890_|
                               'sources:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g268891_| 'seen)
                               |gxc[1]#_g268892_|
                               'seen:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g268893_| 'lookup)
                               |gxc[1]#_g268892_|
                               'lookup:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g268894_| 'results)
                               |gxc[1]#_g268892_|
                               'results:
                               '()))
                   |gxc[1]#_g268887_|))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#::declared-value-type-sources-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268887_|)
       'sources
       '#t
       '#t))
    (define gerbil/compiler/contract~0~types#query-declared-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g268896_| 'stx)
                               |gxc[1]#_g268890_|
                               '#f
                               '())
                         (list |gxc[1]#_g268897_|
                               |gxc[1]#_g268890_|
                               'sources:
                               (list |gxc[1]#_g268898_| |gxc[1]#_g268899_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(seen required seen: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(lookup required lookup: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(results required results: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#declared-value-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#declared-value-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#query-declared-call-result
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::declared-value-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/contract~0~types#::component-guards?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268900_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#::component-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268900_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#::component-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268900_|)
       'guards
       '#t
       '#f))
    (define gerbil/compiler/contract~0~types#&::component-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268900_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#&::component-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268900_|)
       'guards
       '#f
       '#f))
    (define gerbil/compiler/contract~0~types#make-::component-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g268902_| 'guards)
                               |gxc[1]#_g268890_|
                               'guards:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g268900_|))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#::component-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g268900_|)
       'guards
       '#t
       '#t))
    (define gerbil/compiler/contract~0~types#apply-component-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g268904_| 'stx)
                               |gxc[1]#_g268890_|
                               '#f
                               '())
                         (list |gxc[1]#_g268905_|
                               |gxc[1]#_g268890_|
                               'guards:
                               (list |gxc[1]#_g268906_| |gxc[1]#_g268899_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/contract~0~types#guard-component-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::component-guards)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
