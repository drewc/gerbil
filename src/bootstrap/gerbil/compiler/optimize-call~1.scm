(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g466168_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466169_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466170_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466171_|
    (##structure
     gx#syntax-quote::t
     'make-::optimize-call
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466172_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466173_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466174_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466175_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466176_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466177_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466178_|
    (##structure
     gx#syntax-quote::t
     '::optimize-call-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466179_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466180_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466181_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-specializers
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466182_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466183_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-declarations-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466184_|
    (##structure
     gx#syntax-quote::t
     '&::optimize-call-unchecked-specializers-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466185_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466186_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466189_|
    (gx#core-deserialize-mark
     '(0
       (specializers . _%specializers461230%_)
       ($obj . _%$obj461228%_)
       ($%specializers461342 . _%$%specializers461342461351%_)
       ($%declarations461284 . _%$%declarations461284461292%_)
       (sources . _%sources461297%_)
       ($%declarations461341 . _%$%declarations461341461349%_)
       ($%sources461340 . _%$%sources461340461347%_)
       ($%sources461283 . _%$%sources461283461290%_)
       ($%specializers461285 . _%$%specializers461285461294%_)
       (declarations . _%declarations461300%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g466190_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466189_|)
     #f))
  (define |gxc[1]#_g466192_|
    (##structure
     gx#syntax-quote::t
     'declarations
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466189_|)
     #f))
  (define |gxc[1]#_g466194_|
    (##structure
     gx#syntax-quote::t
     'specializers
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466189_|)
     #f))
  (define |gxc[1]#_g466199_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466189_|)
     #f))
  (define |gxc[1]#_g466201_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466189_|)
     #f))
  (define |gxc[1]#_g466207_|
    (gx#core-deserialize-mark
     '(0 (self . _%self461209%_) (stx . _%stx461114%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g466208_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466207_|)
     #f))
  (define |gxc[1]#_g466210_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466207_|)
     #f))
  (define |gxc[1]#_g466213_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466214_|
    (##structure
     gx#syntax-quote::t
     '::void
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466215_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466216_|
    (##structure
     gx#syntax-quote::t
     'make-::check-return-type
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466217_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466218_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466219_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466220_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466221_|
    (##structure
     gx#syntax-quote::t
     '::check-return-type-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466222_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466223_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466224_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466225_|
    (##structure
     gx#syntax-quote::t
     '&::check-return-type-unchecked-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466226_|
    (gx#core-deserialize-mark
     '(0
       ($%sources460994 . _%$%sources460994461001%_)
       (projections . _%projections460864%_)
       ($obj . _%$obj460800%_)
       ($%projections460993 . _%$%projections460993460999%_)
       ($%sources460926 . _%$%sources460926460933%_)
       (sources . _%sources460802%_)
       ($%projections460925 . _%$%projections460925460931%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g466227_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466226_|)
     #f))
  (define |gxc[1]#_g466228_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466226_|)
     #f))
  (define |gxc[1]#_g466231_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466226_|)
     #f))
  (define |gxc[1]#_g466235_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466226_|)
     #f))
  (define |gxc[1]#_g466242_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466226_|)
     #f))
  (define |gxc[1]#_g466259_|
    (gx#core-deserialize-mark
     '(0 (self . _%self460781%_) (stx . _%stx460649%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g466260_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466259_|)
     #f))
  (define |gxc[1]#_g466262_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466259_|)
     #f))
  (define |gxc[1]#_g466272_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466273_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutable-type-info
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466274_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466275_|
    (##structure
     gx#syntax-quote::t
     'make-::collect-mutations-and-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466276_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466277_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466278_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466279_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466280_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466281_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466282_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466283_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466284_|
    (##structure
     gx#syntax-quote::t
     '::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466285_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466286_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-guards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466287_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466288_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466289_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466290_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-unchecked-guards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466291_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-changed?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466292_|
    (##structure
     gx#syntax-quote::t
     '&::collect-mutations-and-guards-widen?-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466295_|
    (gx#core-deserialize-mark
     '(0
       ($%changed?458486 . _%$%changed?458486458494%_)
       ($%sources458488 . _%$%sources458488458498%_)
       ($obj . _%$obj458377%_)
       ($%guards458489 . _%$%guards458489458500%_)
       ($%widen?458487 . _%$%widen?458487458496%_)
       ($%sources458554 . _%$%sources458554458564%_)
       (sources . _%sources458433%_)
       (changed? . _%changed?458503%_)
       ($%guards458555 . _%$%guards458555458566%_)
       (widen? . _%widen?458506%_)
       (guards . _%guards458379%_)
       ($%widen?458553 . _%$%widen?458553458562%_)
       ($%changed?458552 . _%$%changed?458552458560%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g466296_|
    (##structure
     gx#syntax-quote::t
     'changed?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466295_|)
     #f))
  (define |gxc[1]#_g466298_|
    (##structure
     gx#syntax-quote::t
     'widen?
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466295_|)
     #f))
  (define |gxc[1]#_g466300_|
    (##structure
     gx#syntax-quote::t
     'sources
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466295_|)
     #f))
  (define |gxc[1]#_g466302_|
    (##structure
     gx#syntax-quote::t
     'guards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466295_|)
     #f))
  (define |gxc[1]#_g466307_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466295_|)
     #f))
  (define |gxc[1]#_g466309_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466295_|)
     #f))
  (define |gxc[1]#_g466321_|
    (gx#core-deserialize-mark
     '(0 (self . _%self458358%_) (stx . _%stx458250%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g466322_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466321_|)
     #f))
  (define |gxc[1]#_g466324_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466321_|)
     #f))
  (define |gxc[1]#_g466331_|
    (##structure
     gx#syntax-quote::t
     'call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466332_|
    (##structure
     gx#syntax-quote::t
     'call-specializer::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466333_|
    (##structure
     gx#syntax-quote::t
     'make-call-specializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466334_|
    (##structure
     gx#syntax-quote::t
     'call-specializer?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466335_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466336_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466337_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466338_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466339_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466340_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466341_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466342_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466343_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466344_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466345_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466346_|
    (##structure
     gx#syntax-quote::t
     'call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466347_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466348_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466349_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466350_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-domain
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466351_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466352_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466353_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-name-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466354_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-raw-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466355_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466356_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-unchecked-domain-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466357_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-bit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466358_|
    (##structure
     gx#syntax-quote::t
     '&call-specializer-stricter-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466359_|
    (##structure
     gx#syntax-quote::t
     '!fn-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466360_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466363_|
    (gx#core-deserialize-mark
     '(0
       ($obj . _%$obj456563%_)
       (name . _%name456680%_)
       (arm . _%arm456624%_)
       (stricter . _%stricter456688%_)
       (raw . _%raw456682%_)
       (domain . _%domain456565%_)
       (bit . _%bit456686%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g466364_|
    (##structure
     gx#syntax-quote::t
     'name
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466363_|)
     #f))
  (define |gxc[1]#_g466366_|
    (##structure
     gx#syntax-quote::t
     'raw
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466363_|)
     #f))
  (define |gxc[1]#_g466368_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466363_|)
     #f))
  (define |gxc[1]#_g466370_|
    (##structure
     gx#syntax-quote::t
     'domain
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466363_|)
     #f))
  (define |gxc[1]#_g466372_|
    (##structure
     gx#syntax-quote::t
     'bit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466363_|)
     #f))
  (define |gxc[1]#_g466374_|
    (##structure
     gx#syntax-quote::t
     'stricter
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466363_|)
     #f))
  (define |gxc[1]#_g466379_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466363_|)
     #f))
  (define |gxc[1]#_g466381_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466363_|)
     #f))
  (define |gxc[1]#_g466439_|
    (##structure
     gx#syntax-quote::t
     '::initializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466440_|
    (##structure
     gx#syntax-quote::t
     '::false
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466441_|
    (##structure
     gx#syntax-quote::t
     '::initializer::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466442_|
    (##structure
     gx#syntax-quote::t
     'make-::initializer
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466443_|
    (##structure
     gx#syntax-quote::t
     '::initializer?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466444_|
    (##structure
     gx#syntax-quote::t
     '::initializer-aliases
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466445_|
    (##structure
     gx#syntax-quote::t
     '::initializer-state
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466446_|
    (##structure
     gx#syntax-quote::t
     '::initializer-klass
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466447_|
    (##structure
     gx#syntax-quote::t
     '::initializer-setters
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466448_|
    (##structure
     gx#syntax-quote::t
     '::initializer-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466449_|
    (##structure
     gx#syntax-quote::t
     '::initializer-fuel
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466450_|
    (##structure
     gx#syntax-quote::t
     '::initializer-aliases-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466451_|
    (##structure
     gx#syntax-quote::t
     '::initializer-state-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466452_|
    (##structure
     gx#syntax-quote::t
     '::initializer-klass-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466453_|
    (##structure
     gx#syntax-quote::t
     '::initializer-setters-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466454_|
    (##structure
     gx#syntax-quote::t
     '::initializer-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466455_|
    (##structure
     gx#syntax-quote::t
     '::initializer-fuel-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466456_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-aliases
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466457_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-state
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466458_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-klass
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466459_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-setters
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466460_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-sources
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466461_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-fuel
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466462_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-aliases-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466463_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-state-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466464_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-klass-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466465_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-setters-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466466_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-sources-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466467_|
    (##structure
     gx#syntax-quote::t
     '&::initializer-fuel-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466507_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466508_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466509_|
    (##structure
     gx#syntax-quote::t
     'make-::contextual-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466510_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466511_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466512_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466513_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466514_|
    (##structure
     gx#syntax-quote::t
     '::contextual-result-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466515_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466516_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-projections
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466517_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-expected-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466518_|
    (##structure
     gx#syntax-quote::t
     '&::contextual-result-unchecked-projections-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g466519_|
    (gx#core-deserialize-mark
     '(0
       ($%projections439566 . _%$%projections439566439573%_)
       ($%expected439623 . _%$%expected439623439629%_)
       (expected . _%expected439576%_)
       (projections . _%projections439504%_)
       ($obj . _%$obj439502%_)
       ($%projections439624 . _%$%projections439624439631%_)
       ($%expected439565 . _%$%expected439565439571%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g466520_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466519_|)
     #f))
  (define |gxc[1]#_g466521_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466519_|)
     #f))
  (define |gxc[1]#_g466524_|
    (##structure
     gx#syntax-quote::t
     'expected
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466519_|)
     #f))
  (define |gxc[1]#_g466526_|
    (##structure
     gx#syntax-quote::t
     'projections
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466519_|)
     #f))
  (define |gxc[1]#_g466533_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466519_|)
     #f))
  (define |gxc[1]#_g466542_|
    (gx#core-deserialize-mark
     '(0 (self . _%self439483%_) (stx . _%stx439376%_))
     (gx#import-module ':gerbil/compiler/method)))
  (define |gxc[1]#_g466543_|
    (##structure
     gx#syntax-quote::t
     'stx
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466542_|)
     #f))
  (define |gxc[1]#_g466545_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g466542_|)
     #f))
  (begin
    (define |gxc[:0:]#::optimize-call|
      (let ((__obj465292
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj465292
         'gxc#::optimize-call::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj465292 '::optimize-call '3 '#f '#f)
        (##unchecked-structure-set! __obj465292 |gxc[1]#_g466168_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj465292
         '(sources declarations specializers)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465292
         '(sources declarations specializers)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465292
         (cons |gxc[1]#_g466169_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj465292 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj465292 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj465292 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj465292 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj465292 |gxc[1]#_g466170_| '4 '#f '#f)
        (##unchecked-structure-set! __obj465292 |gxc[1]#_g466171_| '15 '#f '#f)
        (##unchecked-structure-set! __obj465292 |gxc[1]#_g466172_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj465292
         (cons (cons 'sources |gxc[1]#_g466173_|)
               (cons (cons 'declarations |gxc[1]#_g466174_|)
                     (cons (cons 'specializers |gxc[1]#_g466175_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465292
         (cons (cons 'sources |gxc[1]#_g466176_|)
               (cons (cons 'declarations |gxc[1]#_g466177_|)
                     (cons (cons 'specializers |gxc[1]#_g466178_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465292
         (cons (cons 'sources |gxc[1]#_g466179_|)
               (cons (cons 'declarations |gxc[1]#_g466180_|)
                     (cons (cons 'specializers |gxc[1]#_g466181_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465292
         (cons (cons 'sources |gxc[1]#_g466182_|)
               (cons (cons 'declarations |gxc[1]#_g466183_|)
                     (cons (cons 'specializers |gxc[1]#_g466184_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465292
         (cons (cons 'specializers |gxc[1]#_g466185_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465292
         (cons (cons 'specializers
                     (list |gxc[1]#_g466186_| |gxc[1]#_g466185_|))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj465292 '() '22 '#f '#f)
        __obj465292))
    (define |gxc[:0:]#@make-::optimize-call|
      (let ((__tmp466196
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::optimize-call)))
            (__tmp466195
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::optimize-call)))
            (__tmp466187
             (cons 'sources:
                   (cons (cons (let ((__tmp466188 |gxc[1]#_g466190_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466188
                                  'sources
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'declarations:
                               (cons (cons (let ((__tmp466191
                                                  |gxc[1]#_g466192_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp466191
                                              'declarations
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'specializers:
                                           (cons (cons (let ((__tmp466193
                                                              |gxc[1]#_g466194_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp466193
                                                          'specializers
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466196
         __tmp466195
         __tmp466187)))
    (define |gxc[:0:]#@::optimize-call-specializers-set!|
      (let ((__tmp466204
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '::optimize-call-specializers-set!)))
            (__tmp466203
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::optimize-call-unchecked-specializers-set!)))
            (__tmp466197
             (cons (cons (let ((__tmp466198 |gxc[1]#_g466199_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466198 '$obj '#f '#f))
                         (cons (let ((__tmp466200 |gxc[1]#_g466201_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp466200 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (cons (let ((__tmp466202 |gxc[1]#_g466194_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466202
                                  'specializers
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466204
         __tmp466203
         __tmp466197)))
    (define |gxc[:0:]#@apply-optimize-call/method|
      (let ((__tmp466212
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-optimize-call/method)))
            (__tmp466211
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-optimize-call/method)))
            (__tmp466205
             (cons (let ((__tmp466206 |gxc[1]#_g466208_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp466206 'stx '#f '#f))
                   (cons 'declarations:
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'declarations))
                               (cons 'specializers:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'specializers))
                                                 (cons (let ((__tmp466209
                                                              |gxc[1]#_g466210_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp466209
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g466185_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466212
         __tmp466211
         __tmp466205)))
    (define |gxc[:0:]#::check-return-type|
      (let ((__obj465296
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj465296
         'gxc#::check-return-type::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465296
         '::check-return-type
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj465296 |gxc[1]#_g466213_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj465296
         '(projections sources)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465296
         '(projections sources)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465296
         (cons |gxc[1]#_g466214_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj465296 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj465296 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj465296 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj465296 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj465296 |gxc[1]#_g466215_| '4 '#f '#f)
        (##unchecked-structure-set! __obj465296 |gxc[1]#_g466216_| '15 '#f '#f)
        (##unchecked-structure-set! __obj465296 |gxc[1]#_g466217_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj465296
         (cons (cons 'projections |gxc[1]#_g466218_|)
               (cons (cons 'sources |gxc[1]#_g466219_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465296
         (cons (cons 'projections |gxc[1]#_g466220_|)
               (cons (cons 'sources |gxc[1]#_g466221_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465296
         (cons (cons 'projections |gxc[1]#_g466222_|)
               (cons (cons 'sources |gxc[1]#_g466223_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465296
         (cons (cons 'projections |gxc[1]#_g466224_|)
               (cons (cons 'sources |gxc[1]#_g466225_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465296
         (cons (cons 'sources (list |gxc[1]#_g466227_| |gxc[1]#_g466185_|))
               (cons (cons 'projections
                           (list |gxc[1]#_g466227_| |gxc[1]#_g466185_|))
                     '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465296
         (cons (cons 'sources
                     (list |gxc[1]#_g466228_|
                           (list |gxc[1]#_g466227_| |gxc[1]#_g466185_|)))
               (cons (cons 'projections
                           (list |gxc[1]#_g466228_|
                                 (list |gxc[1]#_g466227_| |gxc[1]#_g466185_|)))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj465296 '() '22 '#f '#f)
        __obj465296))
    (define |gxc[:0:]#@make-::check-return-type|
      (let ((__tmp466239
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::check-return-type)))
            (__tmp466238
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::check-return-type)))
            (__tmp466229
             (cons 'projections:
                   (cons (cons (let ((__tmp466230 |gxc[1]#_g466231_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466230
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp466232 |gxc[1]#_g466228_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp466232
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp466233
                                                        |gxc[1]#_g466227_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp466233
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         (cons 'sources:
                               (cons (cons (let ((__tmp466234
                                                  |gxc[1]#_g466235_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp466234
                                              'sources
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp466236
                                                        |gxc[1]#_g466228_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp466236
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp466237
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g466227_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp466237 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466239
         __tmp466238
         __tmp466229)))
    (define |gxc[:0:]#@::check-return-type-projections-set!|
      (let ((__tmp466248
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::check-return-type-projections-set!)))
            (__tmp466247
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::check-return-type-unchecked-projections-set!)))
            (__tmp466240
             (cons (cons (let ((__tmp466241 |gxc[1]#_g466242_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466241 '$obj '#f '#f))
                         (cons (let ((__tmp466243 |gxc[1]#_g466228_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp466243 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (cons (let ((__tmp466244 |gxc[1]#_g466231_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466244
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp466245 |gxc[1]#_g466228_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp466245
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp466246
                                                        |gxc[1]#_g466227_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp466246
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466248
         __tmp466247
         __tmp466240)))
    (define |gxc[:0:]#@::check-return-type-sources-set!|
      (let ((__tmp466256
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '::check-return-type-sources-set!)))
            (__tmp466255
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::check-return-type-unchecked-sources-set!)))
            (__tmp466249
             (cons (cons (let ((__tmp466250 |gxc[1]#_g466242_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466250 '$obj '#f '#f))
                         (cons (let ((__tmp466251 |gxc[1]#_g466228_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp466251 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (cons (let ((__tmp466252 |gxc[1]#_g466235_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466252
                                  'sources
                                  '#f
                                  '#f))
                               (cons (let ((__tmp466253 |gxc[1]#_g466228_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp466253
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp466254
                                                        |gxc[1]#_g466227_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp466254
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466256
         __tmp466255
         __tmp466249)))
    (define |gxc[:0:]#@verify-return-types|
      (let ((__tmp466265
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-return-types)))
            (__tmp466264
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-return-types)))
            (__tmp466257
             (cons (let ((__tmp466258 |gxc[1]#_g466260_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp466258 'stx '#f '#f))
                   (cons 'projections:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'projections))
                                     (cons (let ((__tmp466261
                                                  |gxc[1]#_g466262_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp466261
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons |gxc[1]#_g466227_|
                                                       (cons |gxc[1]#_g466185_|
                                                             '()))
                                                 '())))
                               (cons 'sources:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'sources))
                                                 (cons (let ((__tmp466263
                                                              |gxc[1]#_g466262_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp466263
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons (cons |gxc[1]#_g466227_|
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons |gxc[1]#_g466185_| '()))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466265
         __tmp466264
         __tmp466257)))
    (define |gxc[:0:]#@procedure-argument-source|
      (let ((__tmp466268
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'procedure-argument-source)))
            (__tmp466267
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__procedure-argument-source)))
            (__tmp466266
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466268
         __tmp466267
         __tmp466266)))
    (define |gxc[:0:]#@optimize-parallel-let%|
      (let ((__tmp466271
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'optimize-parallel-let%)))
            (__tmp466270
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__optimize-parallel-let%)))
            (__tmp466269
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466271
         __tmp466270
         __tmp466269)))
    (define |gxc[:0:]#::collect-mutations-and-guards|
      (let ((__obj465299
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj465299
         'gxc#::collect-mutations-and-guards::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465299
         '::collect-mutations-and-guards
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj465299 |gxc[1]#_g466272_| '5 '#f '#f)
        (##unchecked-structure-set! __obj465299 '(sources guards) '7 '#f '#f)
        (##unchecked-structure-set!
         __obj465299
         '(changed? widen? sources guards)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465299
         (cons |gxc[1]#_g466273_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj465299 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj465299 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj465299 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj465299 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj465299 |gxc[1]#_g466274_| '4 '#f '#f)
        (##unchecked-structure-set! __obj465299 |gxc[1]#_g466275_| '15 '#f '#f)
        (##unchecked-structure-set! __obj465299 |gxc[1]#_g466276_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj465299
         (cons (cons 'sources |gxc[1]#_g466277_|)
               (cons (cons 'guards |gxc[1]#_g466278_|)
                     (cons (cons 'changed? |gxc[1]#_g466279_|)
                           (cons (cons 'widen? |gxc[1]#_g466280_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465299
         (cons (cons 'sources |gxc[1]#_g466281_|)
               (cons (cons 'guards |gxc[1]#_g466282_|)
                     (cons (cons 'changed? |gxc[1]#_g466283_|)
                           (cons (cons 'widen? |gxc[1]#_g466284_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465299
         (cons (cons 'sources |gxc[1]#_g466285_|)
               (cons (cons 'guards |gxc[1]#_g466286_|)
                     (cons (cons 'changed? |gxc[1]#_g466287_|)
                           (cons (cons 'widen? |gxc[1]#_g466288_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465299
         (cons (cons 'sources |gxc[1]#_g466289_|)
               (cons (cons 'guards |gxc[1]#_g466290_|)
                     (cons (cons 'changed? |gxc[1]#_g466291_|)
                           (cons (cons 'widen? |gxc[1]#_g466292_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465299
         (cons (cons 'guards |gxc[1]#_g466185_|)
               (cons (cons 'sources |gxc[1]#_g466185_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465299
         (cons (cons 'guards (list |gxc[1]#_g466186_| |gxc[1]#_g466185_|))
               (cons (cons 'sources
                           (list |gxc[1]#_g466186_| |gxc[1]#_g466185_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj465299 '() '22 '#f '#f)
        __obj465299))
    (define |gxc[:0:]#@make-::collect-mutations-and-guards|
      (let ((__tmp466304
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::collect-mutations-and-guards)))
            (__tmp466303
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__make-::collect-mutations-and-guards)))
            (__tmp466293
             (cons 'changed?:
                   (cons (cons (let ((__tmp466294 |gxc[1]#_g466296_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466294
                                  'changed?
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'widen?:
                               (cons (cons (let ((__tmp466297
                                                  |gxc[1]#_g466298_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp466297
                                              'widen?
                                              '#f
                                              '#f))
                                           (cons '#f '()))
                                     (cons 'sources:
                                           (cons (cons (let ((__tmp466299
                                                              |gxc[1]#_g466300_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp466299
                                                          'sources
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons 'guards:
                                                       (cons (cons (let ((__tmp466301
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  |gxc[1]#_g466302_|))
                             (declare (not safe))
                             (gx#datum->syntax__% __tmp466301 'guards '#f '#f))
                           (cons (let ()
                                   (declare (not safe))
                                   (gx#datum->syntax__0 '#f ':))
                                 (cons (let ()
                                         (declare (not safe))
                                         (gx#datum->syntax__0 '#f 'HashTable))
                                       '())))
                     '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466304
         __tmp466303
         __tmp466293)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-sources-set!|
      (let ((__tmp466312
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-sources-set!)))
            (__tmp466311
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-sources-set!)))
            (__tmp466305
             (cons (cons (let ((__tmp466306 |gxc[1]#_g466307_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466306 '$obj '#f '#f))
                         (cons (let ((__tmp466308 |gxc[1]#_g466309_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp466308 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp466310 |gxc[1]#_g466300_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466310
                                  'sources
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466312
         __tmp466311
         __tmp466305)))
    (define |gxc[:0:]#@::collect-mutations-and-guards-guards-set!|
      (let ((__tmp466318
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::collect-mutations-and-guards-guards-set!)))
            (__tmp466317
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::collect-mutations-and-guards-unchecked-guards-set!)))
            (__tmp466313
             (cons (cons (let ((__tmp466314 |gxc[1]#_g466307_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466314 '$obj '#f '#f))
                         (cons (let ((__tmp466315 |gxc[1]#_g466309_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp466315 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (cons (let ((__tmp466316 |gxc[1]#_g466302_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466316
                                  'guards
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466318
         __tmp466317
         __tmp466313)))
    (define |gxc[:0:]#@collect-mutations-and-guards|
      (let ((__tmp466327
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-mutations-and-guards)))
            (__tmp466326
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-mutations-and-guards)))
            (__tmp466319
             (cons (let ((__tmp466320 |gxc[1]#_g466322_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp466320 'stx '#f '#f))
                   (cons 'sources:
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'sources))
                                     (cons (let ((__tmp466323
                                                  |gxc[1]#_g466324_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp466323
                                              ':
                                              '#f
                                              '#f))
                                           (cons |gxc[1]#_g466185_| '())))
                               (cons 'guards:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'guards))
                                                 (cons (let ((__tmp466325
                                                              |gxc[1]#_g466324_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp466325
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons |gxc[1]#_g466185_|
                                                             '())))
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466327
         __tmp466326
         __tmp466319)))
    (define |gxc[:0:]#@collect-component-guard%|
      (let ((__tmp466330
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'collect-component-guard%)))
            (__tmp466329
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__collect-component-guard%)))
            (__tmp466328
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::collect-mutations-and-guards))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466330
         __tmp466329
         __tmp466328)))
    (define |gxc[:0:]#call-specializer|
      (let ((__obj465311
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj465311
         'gxc#call-specializer::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj465311 'call-specializer '3 '#f '#f)
        (##unchecked-structure-set! __obj465311 |gxc[1]#_g466331_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj465311
         '(name raw arm domain bit stricter)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465311
         '(name raw arm domain bit stricter)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj465311 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj465311 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj465311 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj465311 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj465311 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj465311 |gxc[1]#_g466332_| '4 '#f '#f)
        (##unchecked-structure-set! __obj465311 |gxc[1]#_g466333_| '15 '#f '#f)
        (##unchecked-structure-set! __obj465311 |gxc[1]#_g466334_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj465311
         (cons (cons 'name |gxc[1]#_g466335_|)
               (cons (cons 'raw |gxc[1]#_g466336_|)
                     (cons (cons 'arm |gxc[1]#_g466337_|)
                           (cons (cons 'domain |gxc[1]#_g466338_|)
                                 (cons (cons 'bit |gxc[1]#_g466339_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g466340_|)
                                             '()))))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465311
         (cons (cons 'name |gxc[1]#_g466341_|)
               (cons (cons 'raw |gxc[1]#_g466342_|)
                     (cons (cons 'arm |gxc[1]#_g466343_|)
                           (cons (cons 'domain |gxc[1]#_g466344_|)
                                 (cons (cons 'bit |gxc[1]#_g466345_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g466346_|)
                                             '()))))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465311
         (cons (cons 'name |gxc[1]#_g466347_|)
               (cons (cons 'raw |gxc[1]#_g466348_|)
                     (cons (cons 'arm |gxc[1]#_g466349_|)
                           (cons (cons 'domain |gxc[1]#_g466350_|)
                                 (cons (cons 'bit |gxc[1]#_g466351_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g466352_|)
                                             '()))))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465311
         (cons (cons 'name |gxc[1]#_g466353_|)
               (cons (cons 'raw |gxc[1]#_g466354_|)
                     (cons (cons 'arm |gxc[1]#_g466355_|)
                           (cons (cons 'domain |gxc[1]#_g466356_|)
                                 (cons (cons 'bit |gxc[1]#_g466357_|)
                                       (cons (cons 'stricter
                                                   |gxc[1]#_g466358_|)
                                             '()))))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465311
         (cons (cons 'arm |gxc[1]#_g466359_|)
               (cons (cons 'domain |gxc[1]#_g466360_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465311
         (cons (cons 'arm (list |gxc[1]#_g466186_| |gxc[1]#_g466359_|))
               (cons (cons 'domain
                           (list |gxc[1]#_g466186_| |gxc[1]#_g466360_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj465311 '() '22 '#f '#f)
        __obj465311))
    (define |gxc[:0:]#@make-call-specializer|
      (let ((__tmp466376
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-call-specializer)))
            (__tmp466375
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-call-specializer)))
            (__tmp466361
             (cons (let ((__tmp466362 |gxc[1]#_g466364_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp466362 'name '#f '#f))
                   (cons (let ((__tmp466365 |gxc[1]#_g466366_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466365 'raw '#f '#f))
                         (cons (cons (let ((__tmp466367 |gxc[1]#_g466368_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp466367
                                        'arm
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    '!fn-arm))
                                                 '())))
                               (cons (cons (let ((__tmp466369
                                                  |gxc[1]#_g466370_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp466369
                                              'domain
                                              '#f
                                              '#f))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'List))
                                                       '())))
                                     (cons (let ((__tmp466371
                                                  |gxc[1]#_g466372_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp466371
                                              'bit
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp466373
                                                        |gxc[1]#_g466374_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp466373
                                                    'stricter
                                                    '#f
                                                    '#f))
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466376
         __tmp466375
         __tmp466361)))
    (define |gxc[:0:]#@call-specializer-arm-set!|
      (let ((__tmp466384
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-arm-set!)))
            (__tmp466383
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-arm-set!)))
            (__tmp466377
             (cons (cons (let ((__tmp466378 |gxc[1]#_g466379_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466378 '$obj '#f '#f))
                         (cons (let ((__tmp466380 |gxc[1]#_g466381_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp466380 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp466382 |gxc[1]#_g466368_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466382
                                  'arm
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!fn-arm))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466384
         __tmp466383
         __tmp466377)))
    (define |gxc[:0:]#@call-specializer-domain-set!|
      (let ((__tmp466390
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'call-specializer-domain-set!)))
            (__tmp466389
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&call-specializer-unchecked-domain-set!)))
            (__tmp466385
             (cons (cons (let ((__tmp466386 |gxc[1]#_g466379_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466386 '$obj '#f '#f))
                         (cons (let ((__tmp466387 |gxc[1]#_g466381_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp466387 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'call-specializer))
                                     '())))
                   (cons (cons (let ((__tmp466388 |gxc[1]#_g466370_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466388
                                  'domain
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466390
         __tmp466389
         __tmp466385)))
    (define |gxc[:0:]#@visible-call-specializers|
      (let ((__tmp466393
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'visible-call-specializers)))
            (__tmp466392
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__visible-call-specializers)))
            (__tmp466391
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'name))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'rules))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466393
         __tmp466392
         __tmp466391)))
    (define |gxc[:0:]#@select-procedure-specializer|
      (let ((__tmp466396
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'select-procedure-specializer)))
            (__tmp466395
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__select-procedure-specializer)))
            (__tmp466394
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'id))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'args))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466396
         __tmp466395
         __tmp466394)))
    (define |gxc[:0:]#@primitive-initializer?|
      (let ((__tmp466399
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'primitive-initializer?)))
            (__tmp466398
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__primitive-initializer?)))
            (__tmp466397
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'ctx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::optimize-call))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'id))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466399
         __tmp466398
         __tmp466397)))
    (define |gxc[:0:]#@check-declared-call!|
      (let ((__tmp466402
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-declared-call!)))
            (__tmp466401
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-declared-call!)))
            (__tmp466400
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'arm))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!fn-arm))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466402
         __tmp466401
         __tmp466400)))
    (define |gxc[:0:]#@lambda-cast-arm|
      (let ((__tmp466405
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'lambda-cast-arm)))
            (__tmp466404
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__lambda-cast-arm)))
            (__tmp466403
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'proc))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!lambda))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466405
         __tmp466404
         __tmp466403)))
    (define |gxc[:0:]#@cast-source-arms|
      (let ((__tmp466408
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'cast-source-arms)))
            (__tmp466407
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__cast-source-arms)))
            (__tmp466406
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '!type))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466408
         __tmp466407
         __tmp466406)))
    (define |gxc[:0:]#@callable-cast-arms|
      (let ((__tmp466411
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-arms)))
            (__tmp466410
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-arms)))
            (__tmp466409
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'type))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':?))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!type))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466411
         __tmp466410
         __tmp466409)))
    (define |gxc[:0:]#@accepts-positional-arity?|
      (let ((__tmp466414
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'accepts-positional-arity?)))
            (__tmp466413
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__accepts-positional-arity?)))
            (__tmp466412
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'arm))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!fn-arm))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'n))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466414
         __tmp466413
         __tmp466412)))
    (define |gxc[:0:]#@callable-cast-mismatch|
      (let ((__tmp466417
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'callable-cast-mismatch)))
            (__tmp466416
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__callable-cast-mismatch)))
            (__tmp466415
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'expected-arms))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'arms))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'require-proof?))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':-))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':boolean))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466417
         __tmp466416
         __tmp466415)))
    (define |gxc[:0:]#@quantified-cast-mismatch|
      (let ((__tmp466420
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-cast-mismatch)))
            (__tmp466419
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-cast-mismatch)))
            (__tmp466418
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'target))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'source))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    '!forall))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466420
         __tmp466419
         __tmp466418)))
    (define |gxc[:0:]#@quantified-call-result|
      (let ((__tmp466423
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-call-result)))
            (__tmp466422
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-call-result)))
            (__tmp466421
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'arm))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!fn-arm))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'tail?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'result))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'context))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'operand-type))
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'domain?))
                           (cons '#f '()))
                     '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466423
         __tmp466422
         __tmp466421)))
    (define |gxc[:0:]#@quantified-application-type|
      (let ((__tmp466426
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'quantified-application-type)))
            (__tmp466425
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__quantified-application-type)))
            (__tmp466424
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'tail?))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'expected))
                                                 (cons '#f '()))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'infer-operand))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'apply-basic-expression-type))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466426
         __tmp466425
         __tmp466424)))
    (define |gxc[:0:]#@instantiate-method-implementation|
      (let ((__tmp466429
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'instantiate-method-implementation)))
            (__tmp466428
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__instantiate-method-implementation)))
            (__tmp466427
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'source))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              '!forall))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'call))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    '!fn-arm))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466429
         __tmp466428
         __tmp466427)))
    (define |gxc[:0:]#@check-callable-cast!|
      (let ((__tmp466432
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-callable-cast!)))
            (__tmp466431
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-callable-cast!)))
            (__tmp466430
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'expected-arms))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'union))
                                           (cons '#f '()))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466432
         __tmp466431
         __tmp466430)))
    (define |gxc[:0:]#@fn-union?|
      (let ((__tmp466435
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fn-union?)))
            (__tmp466434
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fn-union?)))
            (__tmp466433
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'type))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':?))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f '!type))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466435
         __tmp466434
         __tmp466433)))
    (define |gxc[:0:]#@check-fn-union-call!|
      (let ((__tmp466438
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'check-fn-union-call!)))
            (__tmp466437
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__check-fn-union-call!)))
            (__tmp466436
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'stx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'type))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':-))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '!type))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'args))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':-))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466438
         __tmp466437
         __tmp466436)))
    (define |gxc[:0:]#::initializer|
      (let ((__obj465334
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj465334
         'gxc#::initializer::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj465334 '::initializer '3 '#f '#f)
        (##unchecked-structure-set! __obj465334 |gxc[1]#_g466439_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj465334
         '(aliases state klass setters sources fuel)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465334
         '(aliases state klass setters sources fuel)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465334
         (cons |gxc[1]#_g466440_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj465334 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj465334 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj465334 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj465334 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj465334 |gxc[1]#_g466441_| '4 '#f '#f)
        (##unchecked-structure-set! __obj465334 |gxc[1]#_g466442_| '15 '#f '#f)
        (##unchecked-structure-set! __obj465334 |gxc[1]#_g466443_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj465334
         (cons (cons 'aliases |gxc[1]#_g466444_|)
               (cons (cons 'state |gxc[1]#_g466445_|)
                     (cons (cons 'klass |gxc[1]#_g466446_|)
                           (cons (cons 'setters |gxc[1]#_g466447_|)
                                 (cons (cons 'sources |gxc[1]#_g466448_|)
                                       (cons (cons 'fuel |gxc[1]#_g466449_|)
                                             '()))))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465334
         (cons (cons 'aliases |gxc[1]#_g466450_|)
               (cons (cons 'state |gxc[1]#_g466451_|)
                     (cons (cons 'klass |gxc[1]#_g466452_|)
                           (cons (cons 'setters |gxc[1]#_g466453_|)
                                 (cons (cons 'sources |gxc[1]#_g466454_|)
                                       (cons (cons 'fuel |gxc[1]#_g466455_|)
                                             '()))))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465334
         (cons (cons 'aliases |gxc[1]#_g466456_|)
               (cons (cons 'state |gxc[1]#_g466457_|)
                     (cons (cons 'klass |gxc[1]#_g466458_|)
                           (cons (cons 'setters |gxc[1]#_g466459_|)
                                 (cons (cons 'sources |gxc[1]#_g466460_|)
                                       (cons (cons 'fuel |gxc[1]#_g466461_|)
                                             '()))))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465334
         (cons (cons 'aliases |gxc[1]#_g466462_|)
               (cons (cons 'state |gxc[1]#_g466463_|)
                     (cons (cons 'klass |gxc[1]#_g466464_|)
                           (cons (cons 'setters |gxc[1]#_g466465_|)
                                 (cons (cons 'sources |gxc[1]#_g466466_|)
                                       (cons (cons 'fuel |gxc[1]#_g466467_|)
                                             '()))))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set! __obj465334 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj465334 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj465334 '() '22 '#f '#f)
        __obj465334))
    (define |gxc[:0:]#@initializer-unknown!|
      (let ((__tmp466470
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-unknown!)))
            (__tmp466469
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-unknown!)))
            (__tmp466468
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466470
         __tmp466469
         __tmp466468)))
    (define |gxc[:0:]#@initializer-write!|
      (let ((__tmp466473
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-write!)))
            (__tmp466472
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-write!)))
            (__tmp466471
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'slot))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466473
         __tmp466472
         __tmp466471)))
    (define |gxc[:0:]#@initializer-ref%|
      (let ((__tmp466476
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-ref%)))
            (__tmp466475
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-ref%)))
            (__tmp466474
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466476
         __tmp466475
         __tmp466474)))
    (define |gxc[:0:]#@initializer-escape%|
      (let ((__tmp466479
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-escape%)))
            (__tmp466478
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-escape%)))
            (__tmp466477
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466479
         __tmp466478
         __tmp466477)))
    (define |gxc[:0:]#@initializer-begin%|
      (let ((__tmp466482
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-begin%)))
            (__tmp466481
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-begin%)))
            (__tmp466480
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466482
         __tmp466481
         __tmp466480)))
    (define |gxc[:0:]#@initializer-annotation%|
      (let ((__tmp466485
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-annotation%)))
            (__tmp466484
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-annotation%)))
            (__tmp466483
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466485
         __tmp466484
         __tmp466483)))
    (define |gxc[:0:]#@initializer-if%|
      (let ((__tmp466488
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-if%)))
            (__tmp466487
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-if%)))
            (__tmp466486
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466488
         __tmp466487
         __tmp466486)))
    (define |gxc[:0:]#@initializer-let%|
      (let ((__tmp466491
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-let%)))
            (__tmp466490
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-let%)))
            (__tmp466489
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466491
         __tmp466490
         __tmp466489)))
    (define |gxc[:0:]#@initializer-helper!|
      (let ((__tmp466494
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-helper!)))
            (__tmp466493
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-helper!)))
            (__tmp466492
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'actuals))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466494
         __tmp466493
         __tmp466492)))
    (define |gxc[:0:]#@initializer-bulk!|
      (let ((__tmp466497
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-bulk!)))
            (__tmp466496
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-bulk!)))
            (__tmp466495
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'proc))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'args))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466497
         __tmp466496
         __tmp466495)))
    (define |gxc[:0:]#@initializer-slot-name|
      (let ((__tmp466500
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-slot-name)))
            (__tmp466499
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-slot-name)))
            (__tmp466498
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466500
         __tmp466499
         __tmp466498)))
    (define |gxc[:0:]#@initializer-call%|
      (let ((__tmp466503
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'initializer-call%)))
            (__tmp466502
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__initializer-call%)))
            (__tmp466501
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::initializer))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466503
         __tmp466502
         __tmp466501)))
    (define |gxc[:0:]#@apply-check-return-type-begin-annotation%|
      (let ((__tmp466506
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                'apply-check-return-type-begin-annotation%)))
            (__tmp466505
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '__apply-check-return-type-begin-annotation%)))
            (__tmp466504
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::check-return-type))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466506
         __tmp466505
         __tmp466504)))
    (define |gxc[:0:]#::contextual-result|
      (let ((__obj465343
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj465343
         'gxc#::contextual-result::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465343
         '::contextual-result
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj465343 |gxc[1]#_g466507_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj465343
         '(expected projections)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465343
         '(expected projections)
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465343
         (cons |gxc[1]#_g466440_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj465343 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj465343 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj465343 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj465343 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj465343 |gxc[1]#_g466508_| '4 '#f '#f)
        (##unchecked-structure-set! __obj465343 |gxc[1]#_g466509_| '15 '#f '#f)
        (##unchecked-structure-set! __obj465343 |gxc[1]#_g466510_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj465343
         (cons (cons 'expected |gxc[1]#_g466511_|)
               (cons (cons 'projections |gxc[1]#_g466512_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465343
         (cons (cons 'expected |gxc[1]#_g466513_|)
               (cons (cons 'projections |gxc[1]#_g466514_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465343
         (cons (cons 'expected |gxc[1]#_g466515_|)
               (cons (cons 'projections |gxc[1]#_g466516_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465343
         (cons (cons 'expected |gxc[1]#_g466517_|)
               (cons (cons 'projections |gxc[1]#_g466518_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465343
         (cons (cons 'projections (list |gxc[1]#_g466520_| |gxc[1]#_g466185_|))
               '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj465343
         (cons (cons 'projections
                     (list |gxc[1]#_g466521_|
                           (list |gxc[1]#_g466520_| |gxc[1]#_g466185_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj465343 '() '22 '#f '#f)
        __obj465343))
    (define |gxc[:0:]#@make-::contextual-result|
      (let ((__tmp466530
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-::contextual-result)))
            (__tmp466529
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-::contextual-result)))
            (__tmp466522
             (cons 'expected:
                   (cons (cons (let ((__tmp466523 |gxc[1]#_g466524_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466523
                                  'expected
                                  '#f
                                  '#f))
                               (cons '#f '()))
                         (cons 'projections:
                               (cons (cons (let ((__tmp466525
                                                  |gxc[1]#_g466526_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp466525
                                              'projections
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp466527
                                                        |gxc[1]#_g466521_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp466527
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp466528
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g466520_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp466528 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'HashTable))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466530
         __tmp466529
         __tmp466522)))
    (define |gxc[:0:]#@::contextual-result-projections-set!|
      (let ((__tmp466539
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '::contextual-result-projections-set!)))
            (__tmp466538
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&::contextual-result-unchecked-projections-set!)))
            (__tmp466531
             (cons (cons (let ((__tmp466532 |gxc[1]#_g466533_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp466532 '$obj '#f '#f))
                         (cons (let ((__tmp466534 |gxc[1]#_g466521_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp466534 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (cons (let ((__tmp466535 |gxc[1]#_g466526_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp466535
                                  'projections
                                  '#f
                                  '#f))
                               (cons (let ((__tmp466536 |gxc[1]#_g466521_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp466536
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp466537
                                                        |gxc[1]#_g466520_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp466537
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'HashTable))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466539
         __tmp466538
         __tmp466531)))
    (define |gxc[:0:]#@apply-contextual-result|
      (let ((__tmp466547
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'apply-contextual-result)))
            (__tmp466546
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__apply-contextual-result)))
            (__tmp466540
             (cons (let ((__tmp466541 |gxc[1]#_g466543_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp466541 'stx '#f '#f))
                   (cons 'expected:
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'expected))
                               (cons 'projections:
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'projections))
                                                 (cons (let ((__tmp466544
                                                              |gxc[1]#_g466545_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp466544
                                                          ':
                                                          '#f
                                                          '#f))
                                                       (cons (cons |gxc[1]#_g466520_|
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons |gxc[1]#_g466185_| '()))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466547
         __tmp466546
         __tmp466540)))
    (define |gxc[:0:]#@contextual-result-if%|
      (let ((__tmp466550
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-if%)))
            (__tmp466549
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-if%)))
            (__tmp466548
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'stx))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466550
         __tmp466549
         __tmp466548)))
    (define |gxc[:0:]#@contextual-result-call%|
      (let ((__tmp466553
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'contextual-result-call%)))
            (__tmp466552
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__contextual-result-call%)))
            (__tmp466551
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'self))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        '::contextual-result))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'expr))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp466553
         __tmp466552
         __tmp466551)))))
