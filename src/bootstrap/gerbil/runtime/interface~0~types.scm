(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g208641_|
    (##structure
     gx#syntax-quote::t
     'CastError
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g208642_|
    (##structure
     gx#syntax-quote::t
     'interface-instance
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g208643_|
    (##structure
     gx#syntax-quote::t
     'interface-descriptor
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g208644_|
    (##structure
     gx#syntax-quote::t
     'prototype-table
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/runtime/interface~0~types#CastError?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#CastError-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#CastError-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#CastError-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#CastError-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#CastError-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'continuation
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#CastError-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'message
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#CastError-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'irritants
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#CastError-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'where
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#&CastError-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&CastError-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&CastError-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&CastError-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&CastError-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'continuation
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&CastError-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'message
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&CastError-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'irritants
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&CastError-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208641_|)
       'where
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#raise-cast-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((where required #f ())
           (message required #f ())
           (irritants rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/interface~0~types#interface-instance?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208642_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#interface-instance-object
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208642_|)
       'object
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#interface-instance-object-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208642_|)
       'object
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#&interface-instance-object
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208642_|)
       'object
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&interface-instance-object-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208642_|)
       'object
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#interface-descriptor?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#make-interface-descriptor
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((type required #f ()) (methods required #f ()))
          interface-descriptor))
       '#t
       'lambda))
    (define gerbil/runtime/interface~0~types#interface-descriptor-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'type
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#interface-descriptor-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'methods
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#interface-descriptor-index
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'index
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#interface-descriptor-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'type
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#interface-descriptor-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'methods
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#interface-descriptor-unchecked-index-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'index
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#&interface-descriptor-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'type
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&interface-descriptor-methods
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'methods
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&interface-descriptor-index
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'index
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&interface-descriptor-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'type
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&interface-descriptor-methods-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'methods
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&interface-descriptor-unchecked-index-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'index
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#interface-descriptor-index-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208643_|)
       'index
       '#t
       '#t))
    (define gerbil/runtime/interface~0~types#prototype-table?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       '#f
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#make-prototype-table
      (gerbil/core/contract~TypeInfo#restore-signature
       '((() prototype-table))
       '#t
       'lambda))
    (define gerbil/runtime/interface~0~types#prototype-table-lock
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       'lock
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#prototype-table-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       'table
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#prototype-table-lock-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       'lock
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#prototype-table-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       'table
       '#t
       '#f))
    (define gerbil/runtime/interface~0~types#&prototype-table-lock
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       'lock
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&prototype-table-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       'table
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&prototype-table-lock-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       'lock
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#&prototype-table-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g208644_|)
       'table
       '#f
       '#f))
    (define gerbil/runtime/interface~0~types#__prototype-table-get
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((prototable required #f (:- prototype-table))
           (descriptor required #f (:- interface-descriptor)))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/interface~0~types#__prototype-table-set!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((prototable required #f (:- prototype-table))
           (descriptor required #f (:- interface-descriptor))
           (prototype required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/interface~0~types#cast-to
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((exemplar required #f (: interface-instance)) (obj required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/runtime/interface~0~types#with-prototype
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((descriptor required #f (: interface-descriptor))
           (obj required #f ())
           (with-prototype+receiver required #f (: :procedure))
           (with-receiver required #f (: :procedure)))
          #f))
       '#t
       'lambda))))
