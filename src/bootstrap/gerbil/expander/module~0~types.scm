(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gx[1]#_g249147_|
    (##structure
     gx#syntax-quote::t
     'module-import
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249148_|
    (##structure
     gx#syntax-quote::t
     'module-export
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249149_|
    (##structure
     gx#syntax-quote::t
     'import-set
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249150_|
    (##structure
     gx#syntax-quote::t
     'export-set
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249151_|
    (##structure
     gx#syntax-quote::t
     'import-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249152_|
    (##structure
     gx#syntax-quote::t
     'export-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gx[1]#_g249153_|
    (##structure
     gx#syntax-quote::t
     'import-export-expander
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/expander/module~0~types#module-import?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-import-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-import-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&module-import-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-import-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249147_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-export?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#module-export-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'key
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'name
       '#t
       '#f))
    (define gerbil/expander/module~0~types#module-export-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'weak?
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&module-export-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-key
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-name
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-weak?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-key-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'key
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-name-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'name
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&module-export-weak?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249148_|)
       'weak?
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-set?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'imports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-set-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'imports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-imports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'imports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-set-imports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249149_|)
       'imports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-set?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-exports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'exports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'source
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-set-exports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'exports
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&export-set-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-exports
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'exports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'source
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-set-exports-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249150_|)
       'exports
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249151_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249152_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       '#f
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'e
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'context
       '#t
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'phi
       '#t
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-e
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-phi
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-e-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'e
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'context
       '#f
       '#f))
    (define gerbil/expander/module~0~types#&import-export-expander-phi-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gx[1]#_g249153_|)
       'phi
       '#f
       '#f))
    (define gerbil/expander/module~0~types#import-export-expander-init!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- user-expander)) (e required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#import-module
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((path required #f ())
           (reload? optional #f ())
           (eval? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-context-prelude
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-import-module
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((rpath required #f ()) (reload? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-resolve-module-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx-path required #f ()) (rel optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-resolve-library-module-path
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((libpath required #f ()) (fetch? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-library-package-plist
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((dir required #f ()) (exists? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-bind-import!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((in required #f ())
           (ctx optional #f ())
           (force-weak? optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-bind-weak-import!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((in required #f ()) (ctx optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-module-export->import
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((out required #f ()) (rename optional #f ()) (dphi optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-expand-import%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (internal-expand? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-expand-export%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ()) (internal-expand? optional #f ())) #f))
       '#t
       'lambda))
    (define gerbil/expander/module~0~types#core-bind-feature!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((id required #f ())
           (private? optional #f ())
           (phi optional #f ())
           (ctx optional #f ()))
          #f))
       '#t
       'lambda))))
