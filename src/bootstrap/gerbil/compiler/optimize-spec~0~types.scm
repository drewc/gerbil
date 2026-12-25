(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g351410_|
    (##structure
     gx#syntax-quote::t
     '::generate-method-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351411_|
    (##structure
     gx#syntax-quote::t
     '::extract-receiver
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351412_|
    (##structure
     gx#syntax-quote::t
     '::collect-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351413_|
    (gx#core-deserialize-mark
     '(0
       ($%receiver349776 . _%$%receiver349776349783%_)
       ($%receiver349717 . _%$%receiver349717349724%_)
       ($%methods349777 . _%$%methods349777349785%_)
       (methods . _%methods349664%_)
       ($obj . _%$obj349608%_)
       (receiver . _%receiver349731%_)
       (slots . _%slots349610%_)
       ($%slots349778 . _%$%slots349778349787%_)
       ($%slots349719 . _%$%slots349719349728%_)
       ($%methods349718 . _%$%methods349718349726%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g351414_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351413_|)
     #f))
  (define |gxc[1]#_g351415_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351416_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351413_|)
     #f))
  (define |gxc[1]#_g351417_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351418_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351413_|)
     #f))
  (define |gxc[1]#_g351419_|
    (gx#core-deserialize-mark
     '(0 (self . _%self349589%_) (stx . _%stx349477%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g351420_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351419_|)
     #f))
  (define |gxc[1]#_g351421_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351422_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351419_|)
     #f))
  (define |gxc[1]#_g351423_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351424_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351425_|
    (##structure
     gx#syntax-quote::t
     '::subst-object-refs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g351426_|
    (gx#core-deserialize-mark
     '(0
       ($%klass349395 . _%$%klass349395349405%_)
       (methods . _%methods349266%_)
       ($obj . _%$obj349156%_)
       ($%klass349320 . _%$%klass349320349330%_)
       ($%receiver349394 . _%$%receiver349394349403%_)
       ($%methods349396 . _%$%methods349396349407%_)
       ($%classes349323 . _%$%classes349323349336%_)
       (receiver . _%receiver349339%_)
       (klass . _%klass349342%_)
       ($%slots349397 . _%$%slots349397349409%_)
       ($%methods349321 . _%$%methods349321349332%_)
       (classes . _%classes349158%_)
       (slots . _%slots349212%_)
       ($%receiver349319 . _%$%receiver349319349328%_)
       ($%classes349398 . _%$%classes349398349411%_)
       ($%slots349322 . _%$%slots349322349334%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g351427_|
    (##structure
     gx#syntax-quote::t
     'receiver
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351426_|)
     #f))
  (define |gxc[1]#_g351428_|
    (##structure
     gx#syntax-quote::t
     'klass
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351426_|)
     #f))
  (define |gxc[1]#_g351429_|
    (##structure
     gx#syntax-quote::t
     'methods
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351426_|)
     #f))
  (define |gxc[1]#_g351430_|
    (##structure
     gx#syntax-quote::t
     'slots
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351426_|)
     #f))
  (define |gxc[1]#_g351431_|
    (##structure
     gx#syntax-quote::t
     'classes
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351426_|)
     #f))
  (define |gxc[1]#_g351432_|
    (gx#core-deserialize-mark
     '(0 (self . _%self349137%_) (stx . _%stx348992%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g351433_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351432_|)
     #f))
  (define |gxc[1]#_g351434_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g351432_|)
     #f))
  (define |gxc[1]#_g351435_|
    (##structure
     gx#syntax-quote::t
     'classes
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-spec~0~types#::generate-method-specializers?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351410_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::extract-receiver?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351411_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::collect-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g351414_| 'receiver)
                               |gxc[1]#_g351415_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g351416_| 'methods)
                               |gxc[1]#_g351417_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g351418_| 'slots)
                               |gxc[1]#_g351417_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g351412_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::collect-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351412_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-collect-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g351420_| 'stx)
                               |gxc[1]#_g351417_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (list |gxc[1]#_g351421_|
                               |gxc[1]#_g351417_|
                               'methods:
                               (list |gxc[1]#_g351422_| |gxc[1]#_g351423_|))
                         (list |gxc[1]#_g351424_|
                               |gxc[1]#_g351417_|
                               'slots:
                               (list |gxc[1]#_g351422_| |gxc[1]#_g351423_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'receiver
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'klass
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'methods
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'slots
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'classes
       '#t
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-slots
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-classes
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-receiver-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'receiver
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-klass-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'klass
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'methods
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'slots
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#&::subst-object-refs-unchecked-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'classes
       '#f
       '#f))
    (define gerbil/compiler/optimize-spec~0~types#make-::subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g351427_| 'receiver)
                               |gxc[1]#_g351415_|
                               'receiver:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g351428_| 'klass)
                               |gxc[1]#_g351415_|
                               'klass:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g351429_| 'methods)
                               |gxc[1]#_g351417_|
                               'methods:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g351430_| 'slots)
                               |gxc[1]#_g351417_|
                               'slots:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g351431_| 'classes)
                               |gxc[1]#_g351417_|
                               'classes:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g351425_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'methods
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-slots-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'slots
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#::subst-object-refs-classes-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g351425_|)
       'classes
       '#t
       '#t))
    (define gerbil/compiler/optimize-spec~0~types#apply-subst-object-refs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g351433_| 'stx)
                               |gxc[1]#_g351417_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(receiver required receiver: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(klass required klass: ()))
                         (list |gxc[1]#_g351421_|
                               |gxc[1]#_g351417_|
                               'methods:
                               (list |gxc[1]#_g351434_| |gxc[1]#_g351423_|))
                         (list |gxc[1]#_g351424_|
                               |gxc[1]#_g351417_|
                               'slots:
                               (list |gxc[1]#_g351434_| |gxc[1]#_g351423_|))
                         (list |gxc[1]#_g351435_|
                               |gxc[1]#_g351417_|
                               'classes:
                               (list |gxc[1]#_g351434_| |gxc[1]#_g351423_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#collect-object-refs-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::collect-object-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-spec~0~types#subst-object-refs-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::subst-object-refs)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
