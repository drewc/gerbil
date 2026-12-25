(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gx[1]#_g240559_|
    (##structure
     gx#syntax-quote::t
     'expander-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240560_|
    (##structure
     gx#syntax-quote::t
     'root-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240561_|
    (##structure
     gx#syntax-quote::t
     'phi-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240562_|
    (##structure
     gx#syntax-quote::t
     'top-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240563_|
    (##structure
     gx#syntax-quote::t
     'module-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240564_|
    (##structure
     gx#syntax-quote::t
     'prelude-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240565_|
    (##structure
     gx#syntax-quote::t
     'local-context
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240566_|
    (##structure
     gx#syntax-quote::t
     'binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240567_|
    (##structure
     gx#syntax-quote::t
     'runtime-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240568_|
    (##structure
     gx#syntax-quote::t
     'local-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240569_|
    (##structure
     gx#syntax-quote::t
     'top-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240570_|
    (##structure
     gx#syntax-quote::t
     'module-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240571_|
    (##structure
     gx#syntax-quote::t
     'extern-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240572_|
    (##structure
     gx#syntax-quote::t
     'syntax-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240573_|
    (##structure
     gx#syntax-quote::t
     'import-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240574_|
    (##structure
     gx#syntax-quote::t
     'alias-binding
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240575_|
    (##structure
     gx#syntax-quote::t
     'expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240576_|
    (##structure
     gx#syntax-quote::t
     'core-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240577_|
    (##structure
     gx#syntax-quote::t
     'expression-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240578_|
    (##structure
     gx#syntax-quote::t
     'special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240579_|
    (##structure
     gx#syntax-quote::t
     'definition-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240580_|
    (##structure
     gx#syntax-quote::t
     'top-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240581_|
    (##structure
     gx#syntax-quote::t
     'module-special-form
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240582_|
    (##structure
     gx#syntax-quote::t
     'feature-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240583_|
    (##structure
     gx#syntax-quote::t
     'private-feature-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240584_|
    (##structure
     gx#syntax-quote::t
     'reserved-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240585_|
    (##structure
     gx#syntax-quote::t
     'macro-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240586_|
    (##structure
     gx#syntax-quote::t
     'rename-macro-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240587_|
    (##structure
     gx#syntax-quote::t
     'user-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g240588_|
    (##structure
     gx#syntax-quote::t
     'expander-mark
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/core~0~types#expander-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240559_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#root-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#root-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#root-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&root-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&root-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240560_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#phi-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-phi-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (super optional #f ()) (view optional #f ()))
          phi-context))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#phi-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#phi-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&phi-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240561_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240562_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-context-ns
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'ns
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-export
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'export
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'code
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-submodules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'submodules
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-ns-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'ns
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-export-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'export
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'code
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-submodules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'submodules
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-context-ns
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'ns
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-export
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'export
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-code
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'code
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-submodules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'submodules
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-ns-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'ns
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-export-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'export
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-code-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'code
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-submodules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'submodules
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240563_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#prelude-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'path
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'import
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#prelude-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-path
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-import
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-path-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'path
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-import-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'import
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&prelude-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240564_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-context?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-local-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((super optional #f ())) local-context))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#local-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'table
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'super
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'up
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'down
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&local-context-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-table
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-super
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-up
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-down
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-table-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'table
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-super-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'super
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-up-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'up
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-context-down-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240565_|)
       'down
       '#f
       '#f))
    (define gerbil/expander/core~0~types#binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (key required #f ()) (phi required #f ()))
          binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240566_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#runtime-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&runtime-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240567_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#local-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#local-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&local-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240568_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240569_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-module-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (key required #f ())
           (phi required #f ())
           (ctx required #f ()))
          module-binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#module-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240570_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#extern-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'type
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'macro
       '#t
       '#f))
    (define gerbil/expander/core~0~types#extern-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'mutable?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-type
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-macro
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-mutable?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-type-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'type
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-macro-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'macro
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&extern-binding-mutable?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240571_|)
       'mutable?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-syntax-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (key required #f ())
           (phi required #f ())
           (e required #f ()))
          syntax-binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#syntax-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#syntax-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&syntax-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240572_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#import-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-import-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (key required #f ())
           (phi required #f ())
           (e required #f ())
           (ctx required #f ())
           (weak? required #f ()))
          import-binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#import-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#import-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&import-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240573_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#alias-binding?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#make-alias-binding
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (key required #f ())
           (phi required #f ())
           (e required #f ()))
          alias-binding))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#alias-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#alias-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'properties
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-properties
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&alias-binding-properties-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240574_|)
       'properties
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240575_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240575_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240575_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240575_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240575_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#core-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#core-expander-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#core-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&core-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240576_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expression-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expression-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expression-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expression-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240577_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240578_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#definition-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#definition-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#definition-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&definition-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240579_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#top-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&top-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240580_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-special-form?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'id
       '#t
       '#f))
    (define gerbil/expander/core~0~types#module-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'compile-top
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-compile-top
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'id
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&module-special-form-compile-top-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240581_|)
       'compile-top
       '#f
       '#f))
    (define gerbil/expander/core~0~types#feature-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240582_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240582_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240582_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240582_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240582_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240583_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240583_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#private-feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240583_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&private-feature-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240583_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&private-feature-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240583_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240584_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240584_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#reserved-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240584_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&reserved-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240584_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&reserved-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240584_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#macro-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240585_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240585_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240585_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240585_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240585_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240586_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240586_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#rename-macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240586_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&rename-macro-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240586_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&rename-macro-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240586_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#user-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#user-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#user-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&user-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240587_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-mark?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'subst
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-trace
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'trace
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'subst
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/core~0~types#expander-mark-trace-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'trace
       '#t
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-subst
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'subst
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-trace
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'trace
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-subst-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'subst
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/core~0~types#&expander-mark-trace-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g240588_|)
       'trace
       '#f
       '#f))
    (define gerbil/expander/core~0~types#raise-syntax-error
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx required #f ())
           (message required #f ())
           (stx required #f ())
           (details rest #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#eval-syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#eval-syntax+1
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (expression? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand*
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (stop? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand-block
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (expand-special required #f ())
           (begin-form optional #f ())
           (expand-e optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-expand-include%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (rpath optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-apply-expander
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((K required #f ()) (stx required #f ()) (method optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-apply-user-expander
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f ()) (stx required #f ()) (method optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (phi optional #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#bind-identifier!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (val required #f ())
           (rebind? optional #f ())
           (phi optional #f ())
           (ctx optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-resolve-identifier
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (phi optional #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-bind!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((key required #f ())
           (val required #f ())
           (rebind? optional #f ())
           (phi optional #f ())
           (ctx optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-top
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ()) (stop? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-root
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-rebind?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ()) (ignore rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-context-namespace
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#expander-binding?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((bind required #f ()) (is? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-bound-identifier?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ()) (bound? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-quote-syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (src optional #f ())
           (ctx optional #f ())
           (marks optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-list
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((hd required #f ()) (rest rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-cons*
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((hd required #f ()) (rest rest #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-resolve-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx-path required #f ()) (rel optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#core-deserialize-mark
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((repr required #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#syntax-local-e
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/core~0~types#syntax-local-value
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (E optional #f ())) #f))
       '#t
       'lambda))))
