(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g300209_|
    (##structure
     gx#syntax-quote::t
     '::expression-subst
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300210_|
    (gx#core-deserialize-mark
     '(0 (self . _%self300006%_) (stx . _%stx299999%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g300211_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g300210_|)
     #f))
  (define |gxc[1]#_g300212_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300213_|
    (##structure
     gx#syntax-quote::t
     '::expression-subst*
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300214_|
    (gx#core-deserialize-mark
     '(0 (self . _%self299967%_) (stx . _%stx299962%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g300215_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g300214_|)
     #f))
  (define |gxc[1]#_g300216_|
    (##structure
     gx#syntax-quote::t
     '::inline-subst
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300217_|
    (gx#core-deserialize-mark
     '(0 (self . _%self299932%_) (stx . _%stx299927%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g300218_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g300217_|)
     #f))
  (define |gxc[1]#_g300219_|
    (##structure
     gx#syntax-quote::t
     '::find-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300220_|
    (##structure
     gx#syntax-quote::t
     '::find-code
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300221_|
    (##structure
     gx#syntax-quote::t
     '::find-var-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300222_|
    (gx#core-deserialize-mark
     '(0 (self . _%self299889%_) (stx . _%stx299884%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g300223_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g300222_|)
     #f))
  (define |gxc[1]#_g300224_|
    (##structure
     gx#syntax-quote::t
     '::collect-runtime-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300225_|
    (gx#core-deserialize-mark
     '(0
       (table . _%table299739%_)
       ($%table299835 . _%$%table299835299840%_)
       ($%table299792 . _%$%table299792299797%_)
       ($obj . _%$obj299737%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g300226_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g300225_|)
     #f))
  (define |gxc[1]#_g300227_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/compile)
     '()
     #f))
  (define |gxc[1]#_g300228_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/compile)
     '()
     #f))
  (define |gxc[1]#_g300229_|
    (gx#core-deserialize-mark
     '(0 (self . _%self299718%_) (stx . _%stx299639%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g300230_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g300229_|)
     #f))
  (define |gxc[1]#_g300231_|
    (##structure
     gx#syntax-quote::t
     'table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g300232_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g300229_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-new-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       'new-id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst-new-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       'new-id
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-new-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       'new-id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst-new-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300209_|)
       'new-id
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-expression-subst
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g300211_| 'stx)
                               |gxc[1]#_g300212_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(id required id: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(new-id required new-id: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300213_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300213_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::expression-subst*-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300213_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst*-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300213_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::expression-subst*-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300213_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-expression-subst*
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g300215_| 'stx)
                               |gxc[1]#_g300212_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(subst required subst: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300216_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300216_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::inline-subst-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300216_|)
       'subst
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::inline-subst-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300216_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::inline-subst-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300216_|)
       'subst
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-inline-subst
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g300218_| 'stx)
                               |gxc[1]#_g300212_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(subst required subst: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::find-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300219_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-code?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300220_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300221_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs-ids
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300221_|)
       'ids
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::find-var-refs-ids-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300221_|)
       'ids
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::find-var-refs-ids
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300221_|)
       'ids
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::find-var-refs-ids-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300221_|)
       'ids
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#apply-find-var-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g300223_| 'stx)
                               |gxc[1]#_g300212_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(ids required ids: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300224_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300224_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300224_|)
       'table
       '#t
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::collect-runtime-refs-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300224_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#&::collect-runtime-refs-unchecked-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300224_|)
       'table
       '#f
       '#f))
    (define gerbil/compiler/optimize-xform~0~types#make-::collect-runtime-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g300226_| 'table)
                               |gxc[1]#_g300212_|
                               'table:
                               (list |gxc[1]#_g300227_| |gxc[1]#_g300228_|)))
                   |gxc[1]#_g300224_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#::collect-runtime-refs-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g300224_|)
       'table
       '#t
       '#t))
    (define gerbil/compiler/optimize-xform~0~types#apply-collect-runtime-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g300230_| 'stx)
                               |gxc[1]#_g300212_|
                               '#f
                               '())
                         (list |gxc[1]#_g300231_|
                               |gxc[1]#_g300212_|
                               'table:
                               (list |gxc[1]#_g300232_| |gxc[1]#_g300228_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst*-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst*)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#expression-subst*-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::expression-subst*)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#inline-subst-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::inline-subst)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#inline-subst-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::inline-subst)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#collect-runtime-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-runtime-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#collect-runtime-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-runtime-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#find-var-refs-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::find-var-refs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-xform~0~types#find-var-refs-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::find-var-refs)) (stx required #f ())) #f))
       '#t
       'lambda))))
