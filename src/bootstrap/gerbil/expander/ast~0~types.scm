(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |[1]#_g232421_|
    (##structure
     gx#syntax-quote::t
     'AST
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |[1]#_g232422_|
    (##structure
     gx#syntax-quote::t
     'SyntaxError
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/ast~0~types#AST?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#AST-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#AST-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#AST-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#AST-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#&AST-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&AST-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&AST-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&AST-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232421_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#read-syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((in optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/ast~0~types#SyntaxError?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'message
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'irritants
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'where
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'continuation
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'message
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'irritants
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'where
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'marks
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#SyntaxError-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'continuation
       '#t
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-message
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'message
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-irritants
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'irritants
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-where
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'where
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-marks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-continuation
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'continuation
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-message-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'message
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-irritants-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'irritants
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-where-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'where
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-marks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'marks
       '#f
       '#f))
    (define gerbil/expander/ast~0~types#&SyntaxError-continuation-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |[1]#_g232422_|)
       'continuation
       '#f
       '#f))))
