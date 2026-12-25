(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gerbil/interpreter[1]#_g490436_|
    (##structure
     gx#syntax-quote::t
     '::interpreter-calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490437_|
    (gx#core-deserialize-mark
     '(0
       (visit . _%visit489762%_)
       ($%visit489878 . _%$%visit489878489885%_)
       ($obj . _%$obj489760%_)
       ($%record489819 . _%$%record489819489827%_)
       ($%guards489880 . _%$%guards489880489889%_)
       ($%visit489818 . _%$%visit489818489825%_)
       (record . _%record489834%_)
       (guards . _%guards489837%_)
       ($%guards489820 . _%$%guards489820489829%_)
       ($%record489879 . _%$%record489879489887%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gerbil/interpreter[1]#_g490438_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490437_|)
     #f))
  (define |gerbil/interpreter[1]#_g490439_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490440_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490441_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490442_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/method)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490443_|
    (##structure
     gx#syntax-quote::t
     'record
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490437_|)
     #f))
  (define |gerbil/interpreter[1]#_g490444_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490445_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490437_|)
     #f))
  (define |gerbil/interpreter[1]#_g490446_|
    (gx#core-deserialize-mark
     '(0 (self . _%self489741%_) (stx . _%stx489632%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gerbil/interpreter[1]#_g490447_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490446_|)
     #f))
  (define |gerbil/interpreter[1]#_g490448_|
    (##structure
     gx#syntax-quote::t
     'visit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490449_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490446_|)
     #f))
  (define |gerbil/interpreter[1]#_g490450_|
    (##structure
     gx#syntax-quote::t
     '::interpreter-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490451_|
    (gx#core-deserialize-mark
     '(0
       ($%guards489367 . _%$%guards489367489373%_)
       ($%result489318 . _%$%result489318489325%_)
       ($obj . _%$obj489262%_)
       (guards . _%guards489264%_)
       ($%result489368 . _%$%result489368489375%_)
       (result . _%result489330%_)
       ($%guards489317 . _%$%guards489317489323%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gerbil/interpreter[1]#_g490452_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490451_|)
     #f))
  (define |gerbil/interpreter[1]#_g490453_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/contract)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490454_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/contract)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490455_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490451_|)
     #f))
  (define |gerbil/interpreter[1]#_g490456_|
    (gx#core-deserialize-mark
     '(0 (self . _%self489243%_) (stx . _%stx489152%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gerbil/interpreter[1]#_g490457_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490456_|)
     #f))
  (define |gerbil/interpreter[1]#_g490458_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/interpreter[1]#_g490459_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gerbil/interpreter[1]#_g490456_|)
     #f))
  (begin
    (define gerbil/interpreter~0~types#::interpreter-calls?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       '#f
       '#f
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-record
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'record
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'guards
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'visit
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-record-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'record
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'guards
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-calls-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'visit
       '#t
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-record
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'record
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'guards
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-visit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'visit
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-record-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'record
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'guards
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-calls-unchecked-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'visit
       '#f
       '#f))
    (define gerbil/interpreter~0~types#make-::interpreter-calls
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g490438_|
                                'visit)
                               |gerbil/interpreter[1]#_g490439_|
                               'visit:
                               (list |gerbil/interpreter[1]#_g490440_|
                                     (list |gerbil/interpreter[1]#_g490441_|
                                           (list |gerbil/interpreter[1]#_g490442_|
                                                 |gerbil/interpreter[1]#_g490442_|)
                                           |gerbil/interpreter[1]#_g490442_|)))
                         (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g490443_|
                                'record)
                               |gerbil/interpreter[1]#_g490444_|
                               'record:
                               '())
                         (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g490445_|
                                'guards)
                               |gerbil/interpreter[1]#_g490444_|
                               'guards:
                               '()))
                   |gerbil/interpreter[1]#_g490436_|))
       '#f
       'lambda))
    (define gerbil/interpreter~0~types#::interpreter-calls-visit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490436_|)
       'visit
       '#t
       '#t))
    (define gerbil/interpreter~0~types#collect-interpreter-calls
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g490447_|
                                'stx)
                               |gerbil/interpreter[1]#_g490439_|
                               '#f
                               '())
                         (list |gerbil/interpreter[1]#_g490448_|
                               |gerbil/interpreter[1]#_g490439_|
                               'visit:
                               (list |gerbil/interpreter[1]#_g490449_|
                                     (list |gerbil/interpreter[1]#_g490441_|
                                           (list |gerbil/interpreter[1]#_g490442_|
                                                 |gerbil/interpreter[1]#_g490442_|)
                                           |gerbil/interpreter[1]#_g490442_|)))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(record required record: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(guards required guards: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/interpreter~0~types#record-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::interpreter-calls)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/interpreter~0~types#record-return%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::interpreter-calls)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/interpreter~0~types#::interpreter-guards?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       '#f
       '#f
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-guards-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'result
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'guards
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-guards-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'result
       '#t
       '#f))
    (define gerbil/interpreter~0~types#::interpreter-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'guards
       '#t
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-guards-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'result
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-guards-guards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'guards
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-guards-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'result
       '#f
       '#f))
    (define gerbil/interpreter~0~types#&::interpreter-guards-unchecked-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'guards
       '#f
       '#f))
    (define gerbil/interpreter~0~types#make-::interpreter-guards
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g490452_|
                                'guards)
                               |gerbil/interpreter[1]#_g490439_|
                               'guards:
                               (list |gerbil/interpreter[1]#_g490453_|
                                     |gerbil/interpreter[1]#_g490454_|))
                         (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g490455_|
                                'result)
                               |gerbil/interpreter[1]#_g490444_|
                               'result:
                               '()))
                   |gerbil/interpreter[1]#_g490450_|))
       '#f
       'lambda))
    (define gerbil/interpreter~0~types#::interpreter-guards-guards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value
        |gerbil/interpreter[1]#_g490450_|)
       'guards
       '#t
       '#t))
    (define gerbil/interpreter~0~types#guard-interpreter-calls
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax
                                |gerbil/interpreter[1]#_g490457_|
                                'stx)
                               |gerbil/interpreter[1]#_g490439_|
                               '#f
                               '())
                         (list |gerbil/interpreter[1]#_g490458_|
                               |gerbil/interpreter[1]#_g490439_|
                               'guards:
                               (list |gerbil/interpreter[1]#_g490459_|
                                     |gerbil/interpreter[1]#_g490454_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(result required result: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/interpreter~0~types#guard-return%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::interpreter-guards)) (stx required #f ()))
          #f))
       '#t
       'lambda))))
