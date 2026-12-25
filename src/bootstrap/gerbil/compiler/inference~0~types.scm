(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g286739_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286740_|
    (##structure
     gx#syntax-quote::t
     'inference-answer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286741_|
    (gx#core-deserialize-mark
     '(0
       (status . _%status286554%_)
       (proof . _%proof286492%_)
       ($obj . _%$obj286490%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g286742_|
    (##structure
     gx#syntax-quote::t
     'status
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g286741_|)
     #f))
  (define |gxc[1]#_g286743_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286744_|
    (##structure
     gx#syntax-quote::t
     'proof
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g286741_|)
     #f))
  (define |gxc[1]#_g286745_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g286741_|)
     #f))
  (define |gxc[1]#_g286746_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g286741_|)
     #f))
  (define |gxc[1]#_g286747_|
    (##structure
     gx#syntax-quote::t
     'inference-guard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g286748_|
    (gx#core-deserialize-mark
     '(0
       (test . _%test286321%_)
       (arity . _%arity286378%_)
       ($obj . _%$obj286319%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g286749_|
    (##structure
     gx#syntax-quote::t
     'arity
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g286748_|)
     #f))
  (define |gxc[1]#_g286750_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g286748_|)
     #f))
  (begin
    (define gerbil/compiler/inference~0~types#inference-proof?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-goal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'goal
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-premises
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'premises
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-goal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'goal
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-proof-premises-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'premises
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-goal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'goal
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-premises
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'premises
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-goal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'goal
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-proof-premises-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286739_|)
       'premises
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-status
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'status
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-proof
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'proof
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-unchecked-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'status
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-answer-unchecked-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'proof
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-status
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'status
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-proof
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'proof
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-unchecked-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'status
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-answer-unchecked-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'proof
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#make-inference-answer
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g286742_| 'status)
                               |gxc[1]#_g286743_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :symbol)))
                         (list (gx#datum->syntax |gxc[1]#_g286744_| 'proof)
                               |gxc[1]#_g286743_|
                               '#f
                               (list |gxc[1]#_g286745_|
                                     (list |gxc[1]#_g286746_|
                                           |gxc[1]#_g286739_|))))
                   |gxc[1]#_g286740_|))
       '#f
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-answer-status-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'status
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-answer-proof-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286740_|)
       'proof
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-guard?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-arity
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'arity
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-unchecked-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'arity
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#inference-guard-unchecked-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-arity
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'arity
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-unchecked-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'arity
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#&inference-guard-unchecked-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/inference~0~types#make-inference-guard
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g286749_| 'arity)
                               |gxc[1]#_g286743_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g286750_| 'test)
                               |gxc[1]#_g286743_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: (Fn (List) :t)))))
                   |gxc[1]#_g286747_|))
       '#f
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-guard-arity-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'arity
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-guard-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g286747_|)
       'test
       '#t
       '#t))
    (define gerbil/compiler/inference~0~types#inference-add-rule!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable))
           (name required #f ())
           (head required #f ())
           (premises required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-obligations
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable)) (goal required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-consequences
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f ())
           (facts required #f ())
           (relation required #f ())
           (limit optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-query
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f ())
           (facts required #f ())
           (goal required #f ())
           (limit optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/inference~0~types#inference-search
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rules required #f (: HashTable))
           (facts required #f ())
           (relation required #f ())
           (goal required #f ())
           (budget required #f ()))
          #f))
       '#t
       'lambda))))
