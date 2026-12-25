(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g308964_|
    (##structure
     gx#syntax-quote::t
     'flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308965_|
    (gx#core-deserialize-mark
     '(0
       (entry . _%entry308612%_)
       (blocks . _%blocks308553%_)
       ($obj . _%$obj308551%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g308966_|
    (##structure
     gx#syntax-quote::t
     'entry
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308965_|)
     #f))
  (define |gxc[1]#_g308967_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308968_|
    (##structure
     gx#syntax-quote::t
     'blocks
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308965_|)
     #f))
  (define |gxc[1]#_g308969_|
    (##structure
     gx#syntax-quote::t
     'flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308970_|
    (gx#core-deserialize-mark
     '(0
       (source . _%source308502%_)
       (exit . _%exit308500%_)
       (expression . _%expression308498%_)
       (id . _%id308441%_)
       ($obj . _%$obj308439%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g308971_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308970_|)
     #f))
  (define |gxc[1]#_g308972_|
    (##structure
     gx#syntax-quote::t
     'expression
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308970_|)
     #f))
  (define |gxc[1]#_g308973_|
    (##structure
     gx#syntax-quote::t
     'exit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308970_|)
     #f))
  (define |gxc[1]#_g308974_|
    (##structure
     gx#syntax-quote::t
     'source
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308970_|)
     #f))
  (define |gxc[1]#_g308975_|
    (##structure
     gx#syntax-quote::t
     'flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308976_|
    (##structure
     gx#syntax-quote::t
     'flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308977_|
    (gx#core-deserialize-mark
     '(0 (target . _%target308335%_) ($obj . _%$obj308333%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g308978_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308977_|)
     #f))
  (define |gxc[1]#_g308979_|
    (##structure
     gx#syntax-quote::t
     'flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308980_|
    (gx#core-deserialize-mark
     '(0
       (test . _%test308258%_)
       (alternate . _%alternate308145%_)
       (consequent . _%consequent308202%_)
       (join . _%join308083%_)
       ($obj . _%$obj308081%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g308981_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308980_|)
     #f))
  (define |gxc[1]#_g308982_|
    (##structure
     gx#syntax-quote::t
     'consequent
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308980_|)
     #f))
  (define |gxc[1]#_g308983_|
    (##structure
     gx#syntax-quote::t
     'alternate
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308980_|)
     #f))
  (define |gxc[1]#_g308984_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308980_|)
     #f))
  (define |gxc[1]#_g308985_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308980_|)
     #f))
  (define |gxc[1]#_g308986_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308980_|)
     #f))
  (define |gxc[1]#_g308987_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308988_|
    (##structure
     gx#syntax-quote::t
     'flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308989_|
    (gx#core-deserialize-mark
     '(0 (resume . _%resume307970%_) ($obj . _%$obj307968%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g308990_|
    (##structure
     gx#syntax-quote::t
     'resume
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308989_|)
     #f))
  (define |gxc[1]#_g308991_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308989_|)
     #f))
  (define |gxc[1]#_g308992_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308989_|)
     #f))
  (define |gxc[1]#_g308993_|
    (##structure
     gx#syntax-quote::t
     'flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308994_|
    (gx#core-deserialize-mark
     '(0 (id . _%id305904%_) ($obj . _%$obj305902%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g308995_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308994_|)
     #f))
  (define |gxc[1]#_g308996_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g308997_|
    (gx#core-deserialize-mark
     '(0 (block . _%block305790%_) (id . _%id305733%_) ($obj . _%$obj305731%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g308998_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308997_|)
     #f))
  (define |gxc[1]#_g308999_|
    (##structure
     gx#syntax-quote::t
     'block
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g308997_|)
     #f))
  (define |gxc[1]#_g309000_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309001_|
    (gx#core-deserialize-mark
     '(0
       (branch . _%branch305606%_)
       (inputs . _%inputs305547%_)
       (id . _%id305490%_)
       ($obj . _%$obj305488%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309002_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309001_|)
     #f))
  (define |gxc[1]#_g309003_|
    (##structure
     gx#syntax-quote::t
     'branch
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309001_|)
     #f))
  (define |gxc[1]#_g309004_|
    (##structure
     gx#syntax-quote::t
     'inputs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309001_|)
     #f))
  (define |gxc[1]#_g309005_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309006_|
    (gx#core-deserialize-mark
     '(0
       (arm . _%arm305376%_)
       (value . _%value305319%_)
       ($obj . _%$obj305317%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309007_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309006_|)
     #f))
  (define |gxc[1]#_g309008_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309006_|)
     #f))
  (define |gxc[1]#_g309009_|
    (##structure
     gx#syntax-quote::t
     'flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309010_|
    (gx#core-deserialize-mark
     '(0
       (value . _%value305205%_)
       (target . _%target305148%_)
       ($obj . _%$obj305146%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309011_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309010_|)
     #f))
  (define |gxc[1]#_g309012_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309010_|)
     #f))
  (define |gxc[1]#_g309013_|
    (##structure
     gx#syntax-quote::t
     'flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309014_|
    (gx#core-deserialize-mark
     '(0
       (graph . _%graph305003%_)
       (discards . _%discards304885%_)
       (result . _%result304823%_)
       (definitions . _%definitions304944%_)
       ($obj . _%$obj304821%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309015_|
    (##structure
     gx#syntax-quote::t
     'graph
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309014_|)
     #f))
  (define |gxc[1]#_g309016_|
    (##structure
     gx#syntax-quote::t
     'definitions
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309014_|)
     #f))
  (define |gxc[1]#_g309017_|
    (##structure
     gx#syntax-quote::t
     'discards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309014_|)
     #f))
  (define |gxc[1]#_g309018_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309014_|)
     #f))
  (define |gxc[1]#_g309019_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309014_|)
     #f))
  (define |gxc[1]#_g309020_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309014_|)
     #f))
  (define |gxc[1]#_g309021_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309022_|
    (gx#core-deserialize-mark
     '(0
       (entries . _%entries301553%_)
       (exits . _%exits301499%_)
       (normal . _%normal301435%_)
       ($obj . _%$obj301433%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309023_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309022_|)
     #f))
  (define |gxc[1]#_g309024_|
    (##structure
     gx#syntax-quote::t
     'exits
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309022_|)
     #f))
  (define |gxc[1]#_g309025_|
    (##structure
     gx#syntax-quote::t
     'normal
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309022_|)
     #f))
  (define |gxc[1]#_g309026_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309022_|)
     #f))
  (define |gxc[1]#_g309027_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309022_|)
     #f))
  (define |gxc[1]#_g309028_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309029_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309030_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/compiler/optimize-flow~0~types#flow-graph?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-entry
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'entry
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-unchecked-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'entry
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-unchecked-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'blocks
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-entry
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'entry
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-blocks
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-unchecked-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'entry
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-graph-unchecked-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'blocks
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g308966_| 'entry)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g308968_| 'blocks)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List))))
                   |gxc[1]#_g308964_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-entry-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'entry
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-blocks-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308964_|)
       'blocks
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-block?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-expression
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'expression
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-exit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'exit
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-expression-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'expression
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-exit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'exit
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'source
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-expression
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'expression
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-exit
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'exit
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-source
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-expression-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'expression
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-exit-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'exit
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-block-source-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'source
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-block
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g308971_| 'id)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g308972_|
                                'expression)
                               |gxc[1]#_g308967_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g308973_| 'exit)
                               |gxc[1]#_g308967_|
                               '#f
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g308974_| 'source)
                               |gxc[1]#_g308967_|
                               '#f
                               '()))
                   |gxc[1]#_g308969_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308969_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-return?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308975_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308976_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308976_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308976_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-next-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308976_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-next-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308976_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-next
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g308978_| 'target)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g308976_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-next-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308976_|)
       'target
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-consequent
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'consequent
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-alternate
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'alternate
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'test
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'consequent
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'alternate
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-test
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-consequent
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'consequent
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-alternate
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'alternate
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-test-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'test
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'consequent
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'alternate
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-branch-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-branch
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g308981_| 'test)
                               |gxc[1]#_g308967_|
                               '#f
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g308982_|
                                'consequent)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g308983_| 'alternate)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g308984_| 'join)
                               |gxc[1]#_g308967_|
                               '#f
                               (list |gxc[1]#_g308985_|
                                     (list |gxc[1]#_g308986_|
                                           |gxc[1]#_g308987_|))))
                   |gxc[1]#_g308979_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-consequent-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'consequent
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-alternate-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'alternate
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-branch-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308979_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308988_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-resume
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308988_|)
       'resume
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-unchecked-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308988_|)
       'resume
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-abort-resume
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308988_|)
       'resume
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-abort-unchecked-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308988_|)
       'resume
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-abort
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g308990_| 'resume)
                               |gxc[1]#_g308967_|
                               '#f
                               (list |gxc[1]#_g308991_|
                                     (list |gxc[1]#_g308992_|
                                           |gxc[1]#_g308987_|))))
                   |gxc[1]#_g308988_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-abort-resume-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308988_|)
       'resume
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#lower-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) flow-graph))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-block-normal-successors
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((block required #f (: flow-block))) List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph->syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#verify-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308993_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308993_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308993_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308993_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308993_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g308995_| 'id)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g308993_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308993_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-block
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'block
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-unchecked-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'block
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-block
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'block
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-unchecked-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'block
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-bundle-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-bundle
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g308998_| 'id)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g308999_| 'block)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g308996_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-block-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'block
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-bundle-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g308996_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-branch
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'branch
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-inputs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'inputs
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'branch
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'inputs
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-branch
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'branch
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-inputs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'inputs
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'branch
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'inputs
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-join-unchecked-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value-join
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g309002_| 'id)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g309003_| 'branch)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g309004_| 'inputs)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List))))
                   |gxc[1]#_g309000_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-branch-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'branch
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-inputs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'inputs
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-join-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309000_|)
       'id
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'arm
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-arm
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-unchecked-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'arm
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-value-input-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-value-input
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g309007_| 'arm)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g309008_| 'value)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g309005_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-arm-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'arm
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309005_|)
       'value
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'value
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-value
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-unchecked-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'value
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-discard-unchecked-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-discard
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g309011_| 'value)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum)))
                         (list (gx#datum->syntax |gxc[1]#_g309012_| 'target)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :fixnum))))
                   |gxc[1]#_g309009_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-value-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'value
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-discard-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309009_|)
       'target
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-graph
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'graph
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-definitions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'definitions
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-discards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'discards
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'graph
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'definitions
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'discards
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'result
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-graph
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'graph
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-definitions
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'definitions
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-discards
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'discards
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-result
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'graph
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'definitions
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'discards
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-values-unchecked-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'result
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g309015_| 'graph)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: flow-graph)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g309016_|
                                'definitions)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g309017_| 'discards)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: List)))
                         (list (gx#datum->syntax |gxc[1]#_g309018_| 'result)
                               |gxc[1]#_g308967_|
                               '#f
                               (list |gxc[1]#_g309019_|
                                     (list |gxc[1]#_g309020_|
                                           |gxc[1]#_g308987_|))))
                   |gxc[1]#_g309013_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-graph-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'graph
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-definitions-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'definitions
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-discards-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'discards
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-values-result-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309013_|)
       'result
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#fold-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))
           (produce required #f (: :procedure))
           (merge required #f (: :procedure))
           (discard required #f (: :procedure)))
          (Maybe :fixnum)))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-inputs
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((K-arm required #f (: :fixnum))
           (K required #f (:? :fixnum))
           (E-arm required #f (: :fixnum))
           (E required #f (:? :fixnum)))
          List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-value-input-pairs
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((inputs required #f (: List))) List))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-graph-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))) flow-values))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#lower-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())) flow-values))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#verify-flow-values
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((view required #f (: flow-values))) :boolean))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-values->syntax
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((view required #f (: flow-values))) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-exits
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'exits
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-normal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'normal
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'exits
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-unchecked-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'normal
       '#t
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-exits
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'exits
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-normal
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'normal
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'exits
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#&flow-analysis-unchecked-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'normal
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#make-flow-analysis
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g309023_| 'entries)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g309024_| 'exits)
                               |gxc[1]#_g308967_|
                               '#f
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g309025_| 'normal)
                               |gxc[1]#_g308967_|
                               '#f
                               (list |gxc[1]#_g309026_|
                                     (list |gxc[1]#_g309027_|
                                           |gxc[1]#_g309028_|))))
                   |gxc[1]#_g309021_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-exits-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'exits
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#flow-analysis-normal-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309021_|)
       'normal
       '#t
       '#t))
    (define gerbil/compiler/optimize-flow~0~types#analyze-flow-graph
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((graph required #f (: flow-graph))
           (incoming required #f (:? List))
           (transfer required #f (: :procedure))
           (split required #f (: :procedure))
           (join required #f (: :procedure))
           (visit optional #f ()))
          flow-analysis))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-flow~0~types#::flow-roundtrip?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309029_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-flow~0~types#::flow-values-roundtrip?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g309030_|)
       '#f
       '#f
       '#f))))
