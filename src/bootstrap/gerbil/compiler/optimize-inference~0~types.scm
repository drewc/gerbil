(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define |gxc[1]#_g414207_|
    (##structure
     gx#syntax-quote::t
     '::lower-proofs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414208_|
    (gx#core-deserialize-mark
     '(0
       (entries . _%entries410563%_)
       ($%tuple-changed?410699 . _%$%tuple-changed?410699410731%_)
       ($%indexed410888 . _%$%indexed410888410914%_)
       ($%refinement410687 . _%$%refinement410687410707%_)
       ($%entries410698 . _%$%entries410698410729%_)
       (tuple-changed? . _%tuple-changed?410764%_)
       (refinement . _%refinement410506%_)
       (indexed . _%indexed410227%_)
       ($%rewrite?410885 . _%$%rewrite?410885410908%_)
       (effects . _%effects410747%_)
       ($%traversals410895 . _%$%traversals410895410928%_)
       (split . _%split410284%_)
       ($%operations410890 . _%$%operations410890410918%_)
       ($%nominal-predicates410696 . _%$%nominal-predicates410696410725%_)
       (rules . _%rules410398%_)
       ($%arithmetic410697 . _%$%arithmetic410697410727%_)
       ($%effects410691 . _%$%effects410691410715%_)
       ($%indexed410693 . _%$%indexed410693410719%_)
       ($%split410887 . _%$%split410887410912%_)
       (traversals . _%traversals410767%_)
       ($%traversals410700 . _%$%traversals410700410733%_)
       ($%rewrite?410690 . _%$%rewrite?410690410713%_)
       ($%refinement410882 . _%$%refinement410882410902%_)
       ($%predicates410694 . _%$%predicates410694410721%_)
       ($obj . _%$obj410057%_)
       ($%effects410886 . _%$%effects410886410910%_)
       ($%facts410686 . _%$%facts410686410705%_)
       ($%rules410689 . _%$%rules410689410711%_)
       (operations . _%operations410116%_)
       ($%facts410881 . _%$%facts410881410900%_)
       ($%tuple-changed?410894 . _%$%tuple-changed?410894410926%_)
       ($%nominal-predicates410891 . _%$%nominal-predicates410891410920%_)
       (facts . _%facts410736%_)
       ($%operations410695 . _%$%operations410695410723%_)
       ($%rules410884 . _%$%rules410884410906%_)
       ($%entries410893 . _%$%entries410893410924%_)
       (rewrite? . _%rewrite?410341%_)
       (predicates . _%predicates410170%_)
       ($%projections410883 . _%$%projections410883410904%_)
       ($%projections410688 . _%$%projections410688410709%_)
       (nominal-predicates . _%nominal-predicates410059%_)
       ($%predicates410889 . _%$%predicates410889410916%_)
       ($%arithmetic410892 . _%$%arithmetic410892410922%_)
       (projections . _%projections410452%_)
       ($%split410692 . _%$%split410692410717%_)
       (arithmetic . _%arithmetic410625%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414209_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414210_|
    (##structure
     gx#syntax-quote::t
     'optional
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414211_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414212_|
    (##structure
     gx#syntax-quote::t
     'required
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414213_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414214_|
    (##structure
     gx#syntax-quote::t
     '::refine-type-info
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414215_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414216_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414217_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414218_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414219_|
    (##structure
     gx#syntax-quote::t
     ':boolean
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414220_|
    (##structure
     gx#syntax-quote::t
     'effects
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414221_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414222_|
    (##structure
     gx#syntax-quote::t
     'Fn
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414223_|
    (##structure
     gx#syntax-quote::t
     ':t
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414224_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414225_|
    (##structure
     gx#syntax-quote::t
     'inference-proof
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414226_|
    (##structure
     gx#syntax-quote::t
     'Values
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414227_|
    (##structure
     gx#syntax-quote::t
     'ProofPath
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414228_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414229_|
    (##structure
     gx#syntax-quote::t
     'indexed-operations
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414230_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414231_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#import-module ':gerbil/compiler/optimize-proof)
     '()
     #f))
  (define |gxc[1]#_g414232_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414233_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414234_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414235_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414236_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414237_|
    (##structure
     gx#syntax-quote::t
     ':procedure
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414238_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414239_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414240_|
    (##structure
     gx#syntax-quote::t
     'tuple-changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414241_|
    (##structure
     gx#syntax-quote::t
     'traversals
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414208_|)
     #f))
  (define |gxc[1]#_g414242_|
    (gx#core-deserialize-mark
     '(0 (self . _%self410038%_) (stx . _%stx409679%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g414243_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414242_|)
     #f))
  (define |gxc[1]#_g414244_|
    (##structure
     gx#syntax-quote::t
     'rules
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414245_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414242_|)
     #f))
  (define |gxc[1]#_g414246_|
    (##structure
     gx#syntax-quote::t
     'rewrite?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414247_|
    (##structure
     gx#syntax-quote::t
     'split
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414248_|
    (##structure
     gx#syntax-quote::t
     'indexed
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414249_|
    (##structure
     gx#syntax-quote::t
     'refinement
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414250_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414251_|
    (##structure
     gx#syntax-quote::t
     'arithmetic
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414252_|
    (##structure
     gx#syntax-quote::t
     'predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414253_|
    (##structure
     gx#syntax-quote::t
     'operations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414254_|
    (##structure
     gx#syntax-quote::t
     'nominal-predicates
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414255_|
    (##structure
     gx#syntax-quote::t
     'local-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414256_|
    (##structure
     gx#syntax-quote::t
     '::local-references
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414257_|
    (gx#core-deserialize-mark
     '(0
       (join . _%join409039%_)
       ($obj . _%$obj409037%_)
       ($%join409150 . _%$%join409150409157%_)
       ($%entries409149 . _%$%entries409149409155%_)
       (entries . _%entries409096%_)
       ($%join409205 . _%$%join409205409212%_)
       ($%entries409204 . _%$%entries409204409210%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414258_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414257_|)
     #f))
  (define |gxc[1]#_g414259_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414257_|)
     #f))
  (define |gxc[1]#_g414260_|
    (##structure
     gx#syntax-quote::t
     '::local-paths
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414261_|
    (gx#core-deserialize-mark
     '(0
       (context . _%context408772%_)
       ($%context408830 . _%$%context408830408842%_)
       (join . _%join408635%_)
       ($obj . _%$obj408633%_)
       ($%context408747 . _%$%context408747408759%_)
       ($%join408829 . _%$%join408829408840%_)
       (entries . _%entries408692%_)
       (bound . _%bound408778%_)
       ($%bound408832 . _%$%bound408832408846%_)
       ($%entries408828 . _%$%entries408828408838%_)
       ($%facts408833 . _%$%facts408833408848%_)
       ($%facts408750 . _%$%facts408750408765%_)
       (facts . _%facts408781%_)
       (refs . _%refs408775%_)
       ($%bound408749 . _%$%bound408749408763%_)
       ($%entries408745 . _%$%entries408745408755%_)
       ($%join408746 . _%$%join408746408757%_)
       ($%refs408831 . _%$%refs408831408844%_)
       ($%refs408748 . _%$%refs408748408761%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414262_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414261_|)
     #f))
  (define |gxc[1]#_g414263_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414261_|)
     #f))
  (define |gxc[1]#_g414264_|
    (##structure
     gx#syntax-quote::t
     'context
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414261_|)
     #f))
  (define |gxc[1]#_g414265_|
    (##structure
     gx#syntax-quote::t
     'refs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414261_|)
     #f))
  (define |gxc[1]#_g414266_|
    (##structure
     gx#syntax-quote::t
     'bound
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414261_|)
     #f))
  (define |gxc[1]#_g414267_|
    (##structure
     gx#syntax-quote::t
     'facts
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414261_|)
     #f))
  (define |gxc[1]#_g414268_|
    (##structure
     gx#syntax-quote::t
     '::local-index
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414269_|
    (gx#core-deserialize-mark
     '(0
       (calls . _%calls407434%_)
       ($%calls407487 . _%$%calls407487407492%_)
       ($%calls407530 . _%$%calls407530407535%_)
       ($obj . _%$obj407432%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g414270_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414269_|)
     #f))
  (define |gxc[1]#_g414271_|
    (gx#core-deserialize-mark
     '(0 (self . _%self407413%_) (stx . _%stx407334%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g414272_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414271_|)
     #f))
  (define |gxc[1]#_g414273_|
    (##structure
     gx#syntax-quote::t
     'calls
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414274_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414271_|)
     #f))
  (define |gxc[1]#_g414275_|
    (##structure
     gx#syntax-quote::t
     '::repeating-scan
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414276_|
    (gx#core-deserialize-mark
     '(0 (self . _%self403837%_) (stx . _%stx403830%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g414277_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414276_|)
     #f))
  (define |gxc[1]#_g414278_|
    (##structure
     gx#syntax-quote::t
     '::unproved-store
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414279_|
    (gx#core-deserialize-mark
     '(0 (self . _%self401342%_) (stx . _%stx401333%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g414280_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414279_|)
     #f))
  (define |gxc[1]#_g414281_|
    (##structure
     gx#syntax-quote::t
     '::union-result-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g414282_|
    (gx#core-deserialize-mark
     '(0 (self . _%self400527%_) (stx . _%stx400522%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g414283_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g414282_|)
     #f))
  (begin
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'arithmetic
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'tuple-changed?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'traversals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'refinement
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'projections
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rules
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rewrite?
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'effects
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'split
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'indexed
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'operations
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'nominal-predicates
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-arithmetic
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-refinement
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-projections
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rules
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-rewrite?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-split
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-indexed
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-operations
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-nominal-predicates
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'arithmetic
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-tuple-changed?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'tuple-changed?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-traversals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'traversals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'refinement
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'projections
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rules
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rewrite?
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-effects-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'effects
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'split
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'indexed
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'operations
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::lower-proofs-unchecked-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'nominal-predicates
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414209_| 'facts)
                               |gxc[1]#_g414210_|
                               'facts:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g414211_|
                                'refinement)
                               |gxc[1]#_g414212_|
                               'refinement:
                               (list |gxc[1]#_g414213_| |gxc[1]#_g414214_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414215_|
                                'projections)
                               |gxc[1]#_g414212_|
                               'projections:
                               (list |gxc[1]#_g414213_| |gxc[1]#_g414216_|))
                         (list (gx#datum->syntax |gxc[1]#_g414217_| 'rules)
                               |gxc[1]#_g414212_|
                               'rules:
                               (list |gxc[1]#_g414213_| |gxc[1]#_g414216_|))
                         (list (gx#datum->syntax |gxc[1]#_g414218_| 'rewrite?)
                               |gxc[1]#_g414212_|
                               'rewrite?:
                               (list |gxc[1]#_g414213_| |gxc[1]#_g414219_|))
                         (list (gx#datum->syntax |gxc[1]#_g414220_| 'effects)
                               |gxc[1]#_g414210_|
                               'effects:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g414221_| 'split)
                               |gxc[1]#_g414212_|
                               'split:
                               (list |gxc[1]#_g414213_|
                                     (list |gxc[1]#_g414222_|
                                           (list |gxc[1]#_g414223_|
                                                 (list |gxc[1]#_g414224_|
                                                       |gxc[1]#_g414225_|))
                                           (list |gxc[1]#_g414226_|
                                                 |gxc[1]#_g414227_|
                                                 |gxc[1]#_g414227_|))))
                         (list (gx#datum->syntax |gxc[1]#_g414228_| 'indexed)
                               |gxc[1]#_g414212_|
                               'indexed:
                               (list |gxc[1]#_g414213_| |gxc[1]#_g414229_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414230_|
                                'predicates)
                               |gxc[1]#_g414212_|
                               'predicates:
                               (list |gxc[1]#_g414213_| |gxc[1]#_g414231_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414232_|
                                'operations)
                               |gxc[1]#_g414212_|
                               'operations:
                               (list |gxc[1]#_g414213_| |gxc[1]#_g414216_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414233_|
                                'nominal-predicates)
                               |gxc[1]#_g414212_|
                               'nominal-predicates:
                               (list |gxc[1]#_g414213_| |gxc[1]#_g414231_|))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414234_|
                                'arithmetic)
                               |gxc[1]#_g414212_|
                               'arithmetic:
                               (list |gxc[1]#_g414235_|
                                     (list |gxc[1]#_g414236_|
                                           |gxc[1]#_g414237_|)))
                         (list (gx#datum->syntax |gxc[1]#_g414238_| 'entries)
                               |gxc[1]#_g414210_|
                               'entries:
                               (list |gxc[1]#_g414235_|
                                     (list |gxc[1]#_g414236_|
                                           |gxc[1]#_g414239_|)))
                         (list (gx#datum->syntax
                                |gxc[1]#_g414240_|
                                'tuple-changed?)
                               |gxc[1]#_g414210_|
                               'tuple-changed?:
                               '())
                         (list (gx#datum->syntax
                                |gxc[1]#_g414241_|
                                'traversals)
                               |gxc[1]#_g414210_|
                               'traversals:
                               '()))
                   |gxc[1]#_g414207_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-arithmetic-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'arithmetic
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-refinement-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'refinement
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-projections-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'projections
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rules-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rules
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-rewrite?-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'rewrite?
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-split-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'split
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-indexed-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'indexed
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-operations-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'operations
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::lower-proofs-nominal-predicates-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414207_|)
       'nominal-predicates
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#apply-lower-proofs
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414243_| 'stx)
                               |gxc[1]#_g414212_|
                               '#f
                               '())
                         (list |gxc[1]#_g414244_|
                               |gxc[1]#_g414212_|
                               'rules:
                               (list |gxc[1]#_g414245_| |gxc[1]#_g414216_|))
                         (list |gxc[1]#_g414246_|
                               |gxc[1]#_g414212_|
                               'rewrite?:
                               (list |gxc[1]#_g414245_| |gxc[1]#_g414219_|))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(effects required effects: ()))
                         (list |gxc[1]#_g414247_|
                               |gxc[1]#_g414212_|
                               'split:
                               (list |gxc[1]#_g414245_|
                                     (list |gxc[1]#_g414222_|
                                           (list |gxc[1]#_g414223_|
                                                 (list |gxc[1]#_g414224_|
                                                       |gxc[1]#_g414225_|))
                                           (list |gxc[1]#_g414226_|
                                                 |gxc[1]#_g414227_|
                                                 |gxc[1]#_g414227_|))))
                         (list |gxc[1]#_g414248_|
                               |gxc[1]#_g414212_|
                               'indexed:
                               (list |gxc[1]#_g414245_| |gxc[1]#_g414229_|))
                         (list |gxc[1]#_g414249_|
                               |gxc[1]#_g414212_|
                               'refinement:
                               (list |gxc[1]#_g414245_| |gxc[1]#_g414214_|))
                         (list |gxc[1]#_g414250_|
                               |gxc[1]#_g414212_|
                               'projections:
                               (list |gxc[1]#_g414245_| |gxc[1]#_g414216_|))
                         (list |gxc[1]#_g414251_|
                               |gxc[1]#_g414212_|
                               'arithmetic:
                               (list |gxc[1]#_g414245_|
                                     (list |gxc[1]#_g414236_|
                                           |gxc[1]#_g414237_|)))
                         (list |gxc[1]#_g414252_|
                               |gxc[1]#_g414212_|
                               'predicates:
                               (list |gxc[1]#_g414245_| |gxc[1]#_g414231_|))
                         (list |gxc[1]#_g414253_|
                               |gxc[1]#_g414212_|
                               'operations:
                               (list |gxc[1]#_g414245_| |gxc[1]#_g414216_|))
                         (list |gxc[1]#_g414254_|
                               |gxc[1]#_g414212_|
                               'nominal-predicates:
                               (list |gxc[1]#_g414245_| |gxc[1]#_g414231_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-module%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-definition%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-entry?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'formals
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'body
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-formals-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'formals
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-body-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'body
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&local-entry-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414255_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#local-call-facts
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((context required #f (:- ::proof-context))
           (bound required #f ())
           (formals required #f ())
           (args required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-references?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-references-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-references
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414258_| 'entries)
                               |gxc[1]#_g414212_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g414259_| 'join)
                               |gxc[1]#_g414212_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure))))
                   |gxc[1]#_g414256_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-references-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414256_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#local-reference%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-references)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'context
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'refs
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'bound
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'facts
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'entries
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'join
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-entries
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-join
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-context-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'context
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-refs-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'refs
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-bound-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'bound
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-facts-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'facts
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'entries
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-paths-unchecked-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'join
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-paths
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414262_| 'entries)
                               |gxc[1]#_g414212_|
                               'entries:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable)))
                         (list (gx#datum->syntax |gxc[1]#_g414263_| 'join)
                               |gxc[1]#_g414212_|
                               'join:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: :procedure)))
                         (list (gx#datum->syntax |gxc[1]#_g414264_| 'context)
                               |gxc[1]#_g414210_|
                               'context:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g414265_| 'refs)
                               |gxc[1]#_g414210_|
                               'refs:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g414266_| 'bound)
                               |gxc[1]#_g414210_|
                               'bound:
                               '())
                         (list (gx#datum->syntax |gxc[1]#_g414267_| 'facts)
                               |gxc[1]#_g414210_|
                               'facts:
                               '()))
                   |gxc[1]#_g414260_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-entries-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'entries
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#::local-paths-join-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414260_|)
       'join
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#local-opaque%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-visit
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths))
           (stx required #f ())
           (facts required #f ())
           (bound optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-begin%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-paths)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-index?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414268_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414268_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414268_|)
       'calls
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-calls
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414268_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::local-index-unchecked-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414268_|)
       'calls
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#make-::local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414270_| 'calls)
                               |gxc[1]#_g414212_|
                               'calls:
                               (gerbil/core/contract~TypeInfo#local-signature-syntax
                                '(: HashTable))))
                   |gxc[1]#_g414268_|))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::local-index-calls-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414268_|)
       'calls
       '#t
       '#t))
    (define gerbil/compiler/optimize-inference~0~types#find-local-index
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414272_| 'stx)
                               |gxc[1]#_g414212_|
                               '#f
                               '())
                         (list |gxc[1]#_g414273_|
                               |gxc[1]#_g414212_|
                               'calls:
                               (list |gxc[1]#_g414274_| |gxc[1]#_g414239_|)))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#local-index-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::local-index)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#infer-local-entries
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((context required #f (:- ::proof-context))
           (bindings required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-lambda%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-setq%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-begin%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#known-proof-test?
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (test required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-region%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#assume-predicate-checks
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (checks required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-site
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-expression
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#improve-loop-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (test? required #f ())
           (before required #f ())
           (after required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-template-argument
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (body required #f ())
           (family required #f ())
           (index required #f ())
           (mutator optional #f ())
           (result? optional #f ())
           (slot-type optional #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-spine-traversal
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-loop
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#with-loop-parameters
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       'loop
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       'site
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-loop-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       'loop
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::repeating-scan-site-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414275_|)
       'site
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-repeating-scan
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414277_| 'stx)
                               |gxc[1]#_g414212_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(loop required loop: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(site required site: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#repeating-scan-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::repeating-scan)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#repeating-scan-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::repeating-scan)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#warn-repeated-traversal
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (target required #f ())
           (value required #f ())
           (facts required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-annotation%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'id
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'setters
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'element
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-id-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'id
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-setters-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'setters
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::unproved-store-element-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414278_|)
       'element
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#find-unproved-store
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414280_| 'stx)
                               |gxc[1]#_g414212_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(id required id: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(setters required setters: ()))
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(element required element: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#unproved-store-ref%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::unproved-store)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#unproved-store-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::unproved-store)) (stx required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type?
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'predicate
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414281_|)
       '#f
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414281_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414281_|)
       'target
       '#t
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'accessor
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414281_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#&::union-result-type-target-set!
      (gerbil/core/contract~TypeInfo#make-slot-operation
       'mutator
       (gerbil/core/mop~MOP-2#declaration-type-value |gxc[1]#_g414281_|)
       'target
       '#f
       '#f))
    (define gerbil/compiler/optimize-inference~0~types#apply-union-result-type
      (gerbil/core/contract~TypeInfo#restore-signature
       (list (list (list (list (gx#datum->syntax |gxc[1]#_g414283_| 'stx)
                               |gxc[1]#_g414212_|
                               '#f
                               '())
                         (gerbil/core/contract~TypeInfo#local-signature-syntax
                          '(target required target: ())))
                   '#f))
       '#f
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#union-result-if%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::union-result-type)) (stx required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-structural-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (stx required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-result-check
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (body required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#operand-evaluation-context
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (operands required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#check-argument-predicates!
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (args required #f ())
           (checks required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-element-arguments
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (id required #f ())
           (args required #f ())
           (rule required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-immediate-thunk
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (args required #f ())
           (rule required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-values-call
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs))
           (expr required #f ())
           (op required #f ())
           (args required #f ()))
          #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-call%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-let%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#lower-proof-letrec%
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((self required #f (:- ::lower-proofs)) (expr required #f ())) #f))
       '#t
       'lambda))
    (define gerbil/compiler/optimize-inference~0~types#infer-source-checks
      (gerbil/core/contract~TypeInfo#restore-signature
       '((((stx required #f ())
           (rules required #f (: HashTable))
           (rewrite? required #f ())
           (call-atoms required #f (: (Fn (List) (Maybe List))))
           (refinement required #f ())
           (projections required #f ())
           (arithmetic required #f ()))
          #f))
       '#t
       'lambda))))
