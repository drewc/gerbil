(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g266575_|
    (##structure
     gx#syntax-quote::t
     '::void-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266576_|
    (##structure
     gx#syntax-quote::t
     '::void-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266577_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266578_|
    (##structure
     gx#syntax-quote::t
     '::walk-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266579_|
    (##structure
     gx#syntax-quote::t
     '::false-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266580_|
    (##structure
     gx#syntax-quote::t
     '::false-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266581_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266582_|
    (##structure
     gx#syntax-quote::t
     '::identity-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266583_|
    (##structure
     gx#syntax-quote::t
     '::identity-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266584_|
    (##structure
     gx#syntax-quote::t
     '::identity
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266585_|
    (##structure
     gx#syntax-quote::t
     '::module-proof-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266586_|
    (gx#core-deserialize-mark
     '(0
       (visit . _%visit265931%_)
       ($%visit265987 . _%$%visit265987265992%_)
       ($%visit266033 . _%$%visit266033266038%_)
       ($obj . _%$obj265929%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g266587_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g266586_|)
     #f))
  (define |gxc[1]#_g266588_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266589_|
    (gx#core-deserialize-mark
     '(0 (self . _%self265910%_) (stx . _%stx265825%_))
     (gx#current-expander-context)))
  (define |gxc[1]#_g266590_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g266589_|)
     #f))
  (define |gxc[1]#_g266591_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266592_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g266589_|)
     #f))
  (define |gxc[1]#_g266593_|
    (##structure
     gx#syntax-quote::t
     '::collect-proof-bindings
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266594_|
    (gx#core-deserialize-mark
     '(0
       ($%visit265502 . _%$%visit265502265507%_)
       (visit . _%visit265446%_)
       ($%visit265548 . _%$%visit265548265553%_)
       ($obj . _%$obj265444%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g266595_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g266594_|)
     #f))
  (define |gxc[1]#_g266596_|
    (gx#core-deserialize-mark
     '(0 (self . _%self265425%_) (stx . _%stx265340%_))
     (gx#current-expander-context)))
  (define |gxc[1]#_g266597_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g266596_|)
     #f))
  (define |gxc[1]#_g266598_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g266596_|)
     #f))
  (define |gxc[1]#_g266599_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g266600_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/method~0~types#compile-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) #f)
         (((self required #f ()) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::void-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266575_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::void-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266576_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::void?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266577_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::walk-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266578_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266579_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266580_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::false?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266581_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266582_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266583_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::identity?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266584_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266585_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266585_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266585_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#&::module-proof-definitions-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266585_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#&::module-proof-definitions-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266585_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#make-::module-proof-definitions
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g266587_| 'visit)
                               |gxc[1]#_g266588_|
                               'visit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:t :t) :t)))))
                   |gxc[1]#_g266585_|))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#::module-proof-definitions-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266585_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/method~0~types#apply-module-proof-definitions
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g266590_| 'stx)
                               |gxc[1]#_g266588_|
                               '#f
                               '())
                         (list |gxc[1]#_g266591_|
                               |gxc[1]#_g266588_|
                               'visit:
                               (list |gxc[1]#_g266592_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:t :t) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#visit-proof-define-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::module-proof-definitions))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#visit-proof-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::module-proof-definitions))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266593_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266593_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266593_|)
       'visit
       '#t
       '#f))
    (define gerbil/compiler/method~0~types#&::collect-proof-bindings-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266593_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#&::collect-proof-bindings-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266593_|)
       'visit
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#make-::collect-proof-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g266595_| 'visit)
                               |gxc[1]#_g266588_|
                               'visit:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (:t :t) :t)))))
                   |gxc[1]#_g266593_|))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#::collect-proof-bindings-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266593_|)
       'visit
       '#t
       '#t))
    (define gerbil/compiler/method~0~types#apply-collect-proof-bindings
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g266597_| 'stx)
                               |gxc[1]#_g266588_|
                               '#f
                               '())
                         (list |gxc[1]#_g266591_|
                               |gxc[1]#_g266588_|
                               'visit:
                               (list |gxc[1]#_g266598_|
                                     (gerbil/core/contract~TypeInfo#local-signature-syntax
                                      '(Fn (:t :t) :t)))))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/method~0~types#collect-proof-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-proof-bindings))
           (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/method~0~types#::basic-xform-expression?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266599_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#::basic-xform?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g266600_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/method~0~types#xform-let-values%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ()) (stx required #f ()) (inner optional #f ()))
          #f))
       '#t
       'lambda))))
