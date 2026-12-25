(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g205585_|
    (##structure
     gx#syntax-quote::t
     'Exception
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g205586_|
    (##structure
     gx#syntax-quote::t
     'StackTrace
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g205587_|
    (##structure
     gx#syntax-quote::t
     'Error
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g205588_|
    (##structure
     gx#syntax-quote::t
     'ContractViolation
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g205589_|
    (##structure
     gx#syntax-quote::t
     'RuntimeException
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g205590_|
    (##structure
     gx#syntax-quote::t
     'H
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g205591_|
    (##structure
     gx#syntax-quote::t
     'R
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/runtime/error~0~types#Exception?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205585_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205586_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205586_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#StackTrace-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205586_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&StackTrace-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205586_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&StackTrace-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205586_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#Error?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#make-Error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((message required #f ()) (rest rest #f ())) Error))
       '#t
       'lambda))
    (define gerbil/runtime/error~0~types#Error-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#Error-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&Error-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&Error-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205587_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#ContractViolation-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&ContractViolation-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205588_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-exception
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       'exception
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-exception-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       'exception
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#RuntimeException-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-exception
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       'exception
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-exception-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       'exception
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#&RuntimeException-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g205589_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/error~0~types#error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((message required #f ()) (irritants rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/runtime/error~0~types#__raise-contract-violation-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((message required #f ())
           (ctx optional context: ())
           (contract-expr optional contract: ())
           (value optional value: ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/error~0~types#__with-exception-handler
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g205590_| |[1]#_g205591_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#with-exception-handler
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g205590_| |[1]#_g205591_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#__with-catch
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g205590_| |[1]#_g205591_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#with-catch
      (gerbil/core/contract~TypeInfo#restore-quantified-type
       (list |[1]#_g205590_| |[1]#_g205591_|)
       (gerbil/core/contract~TypeInfo#restore-signature
        '((((handler required #f (: (Fn (:t) H)))
            (thunk required #f (: (Fn () R))))
           (U H R)))
        '#t
        'lambda)))
    (define gerbil/runtime/error~0~types#display-exception
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((e required #f ()) (port optional #f ())) #f))
       '#t
       'lambda))))
