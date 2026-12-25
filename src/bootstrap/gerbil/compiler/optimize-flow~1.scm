(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g309031_|
    (##structure
     gx#syntax-quote::t
     'flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309032_|
    (##structure
     gx#syntax-quote::t
     'flow-graph::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309033_|
    (##structure
     gx#syntax-quote::t
     'make-flow-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309034_|
    (##structure
     gx#syntax-quote::t
     'flow-graph?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309035_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309036_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-blocks
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309037_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-entry-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309038_|
    (##structure
     gx#syntax-quote::t
     'flow-graph-blocks-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309039_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309040_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-blocks
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309041_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-unchecked-entry-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309042_|
    (##structure
     gx#syntax-quote::t
     '&flow-graph-unchecked-blocks-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309043_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309044_|
    (##structure
     gx#syntax-quote::t
     ':fixnum
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309045_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309048_|
    (gx#core-deserialize-mark
     '(0
       (entry . _%entry308612%_)
       (blocks . _%blocks308553%_)
       ($obj . _%$obj308551%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309049_|
    (##structure
     gx#syntax-quote::t
     'entry
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309048_|)
     #f))
  (define |gxc[1]#_g309051_|
    (##structure
     gx#syntax-quote::t
     'blocks
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309048_|)
     #f))
  (define |gxc[1]#_g309056_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309048_|)
     #f))
  (define |gxc[1]#_g309058_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309048_|)
     #f))
  (define |gxc[1]#_g309068_|
    (##structure
     gx#syntax-quote::t
     'flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309069_|
    (##structure
     gx#syntax-quote::t
     'flow-block::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309070_|
    (##structure
     gx#syntax-quote::t
     'make-flow-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309071_|
    (##structure
     gx#syntax-quote::t
     'flow-block?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309072_|
    (##structure
     gx#syntax-quote::t
     'flow-block-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309073_|
    (##structure
     gx#syntax-quote::t
     'flow-block-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309074_|
    (##structure
     gx#syntax-quote::t
     'flow-block-exit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309075_|
    (##structure
     gx#syntax-quote::t
     'flow-block-source
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309076_|
    (##structure
     gx#syntax-quote::t
     'flow-block-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309077_|
    (##structure
     gx#syntax-quote::t
     'flow-block-expression-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309078_|
    (##structure
     gx#syntax-quote::t
     'flow-block-exit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309079_|
    (##structure
     gx#syntax-quote::t
     'flow-block-source-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309080_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309081_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-expression
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309082_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-exit
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309083_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-source
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309084_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309085_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-expression-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309086_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-exit-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309087_|
    (##structure
     gx#syntax-quote::t
     '&flow-block-source-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309090_|
    (gx#core-deserialize-mark
     '(0
       (source . _%source308502%_)
       (exit . _%exit308500%_)
       (expression . _%expression308498%_)
       (id . _%id308441%_)
       ($obj . _%$obj308439%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309091_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309090_|)
     #f))
  (define |gxc[1]#_g309093_|
    (##structure
     gx#syntax-quote::t
     'expression
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309090_|)
     #f))
  (define |gxc[1]#_g309095_|
    (##structure
     gx#syntax-quote::t
     'exit
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309090_|)
     #f))
  (define |gxc[1]#_g309097_|
    (##structure
     gx#syntax-quote::t
     'source
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309090_|)
     #f))
  (define |gxc[1]#_g309102_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309090_|)
     #f))
  (define |gxc[1]#_g309104_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309090_|)
     #f))
  (define |gxc[1]#_g309108_|
    (##structure
     gx#syntax-quote::t
     'flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309109_|
    (##structure
     gx#syntax-quote::t
     'flow-return::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309110_|
    (##structure
     gx#syntax-quote::t
     'make-flow-return
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309111_|
    (##structure
     gx#syntax-quote::t
     'flow-return?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309112_|
    (##structure
     gx#syntax-quote::t
     'flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309113_|
    (##structure
     gx#syntax-quote::t
     'flow-next::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309114_|
    (##structure
     gx#syntax-quote::t
     'make-flow-next
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309115_|
    (##structure
     gx#syntax-quote::t
     'flow-next?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309116_|
    (##structure
     gx#syntax-quote::t
     'flow-next-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309117_|
    (##structure
     gx#syntax-quote::t
     'flow-next-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309118_|
    (##structure
     gx#syntax-quote::t
     '&flow-next-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309119_|
    (##structure
     gx#syntax-quote::t
     '&flow-next-unchecked-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309122_|
    (gx#core-deserialize-mark
     '(0 (target . _%target308335%_) ($obj . _%$obj308333%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309123_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309122_|)
     #f))
  (define |gxc[1]#_g309128_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309122_|)
     #f))
  (define |gxc[1]#_g309130_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309122_|)
     #f))
  (define |gxc[1]#_g309134_|
    (##structure
     gx#syntax-quote::t
     'flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309135_|
    (##structure
     gx#syntax-quote::t
     'flow-branch::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309136_|
    (##structure
     gx#syntax-quote::t
     'make-flow-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309137_|
    (##structure
     gx#syntax-quote::t
     'flow-branch?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309138_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-test
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309139_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-consequent
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309140_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-alternate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309141_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309142_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-test-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309143_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-consequent-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309144_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-alternate-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309145_|
    (##structure
     gx#syntax-quote::t
     'flow-branch-join-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309146_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-test
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309147_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-consequent
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309148_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-alternate
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309149_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309150_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-test-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309151_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-consequent-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309152_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-alternate-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309153_|
    (##structure
     gx#syntax-quote::t
     '&flow-branch-unchecked-join-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309154_|
    (gx#core-deserialize-mark
     '(0
       (test . _%test308258%_)
       (alternate . _%alternate308145%_)
       (consequent . _%consequent308202%_)
       (join . _%join308083%_)
       ($obj . _%$obj308081%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309155_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309154_|)
     #f))
  (define |gxc[1]#_g309156_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309154_|)
     #f))
  (define |gxc[1]#_g309159_|
    (##structure
     gx#syntax-quote::t
     'test
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309154_|)
     #f))
  (define |gxc[1]#_g309161_|
    (##structure
     gx#syntax-quote::t
     'consequent
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309154_|)
     #f))
  (define |gxc[1]#_g309163_|
    (##structure
     gx#syntax-quote::t
     'alternate
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309154_|)
     #f))
  (define |gxc[1]#_g309165_|
    (##structure
     gx#syntax-quote::t
     'join
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309154_|)
     #f))
  (define |gxc[1]#_g309172_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309154_|)
     #f))
  (define |gxc[1]#_g309191_|
    (##structure
     gx#syntax-quote::t
     'flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309192_|
    (##structure
     gx#syntax-quote::t
     'flow-abort::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309193_|
    (##structure
     gx#syntax-quote::t
     'make-flow-abort
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309194_|
    (##structure
     gx#syntax-quote::t
     'flow-abort?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309195_|
    (##structure
     gx#syntax-quote::t
     'flow-abort-resume
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309196_|
    (##structure
     gx#syntax-quote::t
     'flow-abort-resume-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309197_|
    (##structure
     gx#syntax-quote::t
     '&flow-abort-resume
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309198_|
    (##structure
     gx#syntax-quote::t
     '&flow-abort-unchecked-resume-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309199_|
    (gx#core-deserialize-mark
     '(0 (resume . _%resume307970%_) ($obj . _%$obj307968%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309200_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309199_|)
     #f))
  (define |gxc[1]#_g309201_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309199_|)
     #f))
  (define |gxc[1]#_g309204_|
    (##structure
     gx#syntax-quote::t
     'resume
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309199_|)
     #f))
  (define |gxc[1]#_g309211_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309199_|)
     #f))
  (define |gxc[1]#_g309227_|
    (##structure
     gx#syntax-quote::t
     'flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309228_|
    (##structure
     gx#syntax-quote::t
     'flow-value::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309229_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309230_|
    (##structure
     gx#syntax-quote::t
     'flow-value?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309231_|
    (##structure
     gx#syntax-quote::t
     'flow-value-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309232_|
    (##structure
     gx#syntax-quote::t
     'flow-value-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309233_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309234_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309237_|
    (gx#core-deserialize-mark
     '(0 (id . _%id305904%_) ($obj . _%$obj305902%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309238_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309237_|)
     #f))
  (define |gxc[1]#_g309243_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309237_|)
     #f))
  (define |gxc[1]#_g309245_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309237_|)
     #f))
  (define |gxc[1]#_g309249_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309250_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309251_|
    (##structure
     gx#syntax-quote::t
     'make-flow-bundle
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309252_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309253_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309254_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309255_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-block-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309256_|
    (##structure
     gx#syntax-quote::t
     'flow-bundle-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309257_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-block
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309258_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309259_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-unchecked-block-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309260_|
    (##structure
     gx#syntax-quote::t
     '&flow-bundle-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309263_|
    (gx#core-deserialize-mark
     '(0 (block . _%block305790%_) (id . _%id305733%_) ($obj . _%$obj305731%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309264_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309263_|)
     #f))
  (define |gxc[1]#_g309266_|
    (##structure
     gx#syntax-quote::t
     'block
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309263_|)
     #f))
  (define |gxc[1]#_g309271_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309263_|)
     #f))
  (define |gxc[1]#_g309273_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309263_|)
     #f))
  (define |gxc[1]#_g309283_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309284_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309285_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value-join
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309286_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309287_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309288_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-inputs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309289_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309290_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-branch-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309291_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-inputs-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309292_|
    (##structure
     gx#syntax-quote::t
     'flow-value-join-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309293_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-branch
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309294_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-inputs
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309295_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309296_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-branch-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309297_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-inputs-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309298_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-join-unchecked-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309301_|
    (gx#core-deserialize-mark
     '(0
       (branch . _%branch305606%_)
       (inputs . _%inputs305547%_)
       (id . _%id305490%_)
       ($obj . _%$obj305488%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309302_|
    (##structure
     gx#syntax-quote::t
     'id
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309301_|)
     #f))
  (define |gxc[1]#_g309304_|
    (##structure
     gx#syntax-quote::t
     'branch
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309301_|)
     #f))
  (define |gxc[1]#_g309306_|
    (##structure
     gx#syntax-quote::t
     'inputs
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309301_|)
     #f))
  (define |gxc[1]#_g309311_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309301_|)
     #f))
  (define |gxc[1]#_g309313_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309301_|)
     #f))
  (define |gxc[1]#_g309329_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309330_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309331_|
    (##structure
     gx#syntax-quote::t
     'make-flow-value-input
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309332_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309333_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309334_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309335_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309336_|
    (##structure
     gx#syntax-quote::t
     'flow-value-input-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309337_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-arm
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309338_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309339_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-unchecked-arm-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309340_|
    (##structure
     gx#syntax-quote::t
     '&flow-value-input-unchecked-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309343_|
    (gx#core-deserialize-mark
     '(0
       (arm . _%arm305376%_)
       (value . _%value305319%_)
       ($obj . _%$obj305317%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309344_|
    (##structure
     gx#syntax-quote::t
     'arm
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309343_|)
     #f))
  (define |gxc[1]#_g309346_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309343_|)
     #f))
  (define |gxc[1]#_g309351_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309343_|)
     #f))
  (define |gxc[1]#_g309353_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309343_|)
     #f))
  (define |gxc[1]#_g309363_|
    (##structure
     gx#syntax-quote::t
     'flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309364_|
    (##structure
     gx#syntax-quote::t
     'flow-discard::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309365_|
    (##structure
     gx#syntax-quote::t
     'make-flow-discard
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309366_|
    (##structure
     gx#syntax-quote::t
     'flow-discard?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309367_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309368_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309369_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309370_|
    (##structure
     gx#syntax-quote::t
     'flow-discard-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309371_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-value
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309372_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-target
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309373_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-unchecked-value-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309374_|
    (##structure
     gx#syntax-quote::t
     '&flow-discard-unchecked-target-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309377_|
    (gx#core-deserialize-mark
     '(0
       (value . _%value305205%_)
       (target . _%target305148%_)
       ($obj . _%$obj305146%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309378_|
    (##structure
     gx#syntax-quote::t
     'value
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309377_|)
     #f))
  (define |gxc[1]#_g309380_|
    (##structure
     gx#syntax-quote::t
     'target
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309377_|)
     #f))
  (define |gxc[1]#_g309385_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309377_|)
     #f))
  (define |gxc[1]#_g309387_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309377_|)
     #f))
  (define |gxc[1]#_g309397_|
    (##structure
     gx#syntax-quote::t
     'flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309398_|
    (##structure
     gx#syntax-quote::t
     'flow-values::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309399_|
    (##structure
     gx#syntax-quote::t
     'make-flow-values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309400_|
    (##structure
     gx#syntax-quote::t
     'flow-values?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309401_|
    (##structure
     gx#syntax-quote::t
     'flow-values-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309402_|
    (##structure
     gx#syntax-quote::t
     'flow-values-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309403_|
    (##structure
     gx#syntax-quote::t
     'flow-values-discards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309404_|
    (##structure
     gx#syntax-quote::t
     'flow-values-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309405_|
    (##structure
     gx#syntax-quote::t
     'flow-values-graph-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309406_|
    (##structure
     gx#syntax-quote::t
     'flow-values-definitions-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309407_|
    (##structure
     gx#syntax-quote::t
     'flow-values-discards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309408_|
    (##structure
     gx#syntax-quote::t
     'flow-values-result-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309409_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-graph
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309410_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-definitions
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309411_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-discards
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309412_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-result
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309413_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-graph-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309414_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-definitions-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309415_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-discards-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309416_|
    (##structure
     gx#syntax-quote::t
     '&flow-values-unchecked-result-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309417_|
    (gx#core-deserialize-mark
     '(0
       (graph . _%graph305003%_)
       (discards . _%discards304885%_)
       (result . _%result304823%_)
       (definitions . _%definitions304944%_)
       ($obj . _%$obj304821%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309418_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309417_|)
     #f))
  (define |gxc[1]#_g309419_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309417_|)
     #f))
  (define |gxc[1]#_g309422_|
    (##structure
     gx#syntax-quote::t
     'graph
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309417_|)
     #f))
  (define |gxc[1]#_g309424_|
    (##structure
     gx#syntax-quote::t
     'definitions
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309417_|)
     #f))
  (define |gxc[1]#_g309426_|
    (##structure
     gx#syntax-quote::t
     'discards
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309417_|)
     #f))
  (define |gxc[1]#_g309428_|
    (##structure
     gx#syntax-quote::t
     'result
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309417_|)
     #f))
  (define |gxc[1]#_g309435_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309417_|)
     #f))
  (define |gxc[1]#_g309478_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309479_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309480_|
    (##structure
     gx#syntax-quote::t
     'make-flow-analysis
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309481_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309482_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-entries
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309483_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-exits
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309484_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-normal
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309485_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-entries-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309486_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-exits-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309487_|
    (##structure
     gx#syntax-quote::t
     'flow-analysis-normal-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309488_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-entries
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309489_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-exits
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309490_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-normal
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309491_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-entries-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309492_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-exits-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309493_|
    (##structure
     gx#syntax-quote::t
     '&flow-analysis-unchecked-normal-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309494_|
    (gx#core-deserialize-mark
     '(0
       (entries . _%entries301553%_)
       (exits . _%exits301499%_)
       (normal . _%normal301435%_)
       ($obj . _%$obj301433%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions TypedMOP))))
  (define |gxc[1]#_g309495_|
    (##structure
     gx#syntax-quote::t
     'Maybe
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309494_|)
     #f))
  (define |gxc[1]#_g309496_|
    (##structure
     gx#syntax-quote::t
     'HashTable
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309497_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309494_|)
     #f))
  (define |gxc[1]#_g309500_|
    (##structure
     gx#syntax-quote::t
     'entries
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309494_|)
     #f))
  (define |gxc[1]#_g309502_|
    (##structure
     gx#syntax-quote::t
     'exits
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309494_|)
     #f))
  (define |gxc[1]#_g309504_|
    (##structure
     gx#syntax-quote::t
     'normal
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309494_|)
     #f))
  (define |gxc[1]#_g309511_|
    (##structure
     gx#syntax-quote::t
     '$obj
     #f
     (gx#current-expander-context)
     (list |gxc[1]#_g309494_|)
     #f))
  (define |gxc[1]#_g309533_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309534_|
    (##structure
     gx#syntax-quote::t
     '::basic-xform
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309535_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309536_|
    (##structure
     gx#syntax-quote::t
     'make-::flow-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309537_|
    (##structure
     gx#syntax-quote::t
     '::flow-roundtrip?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309538_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309539_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309540_|
    (##structure
     gx#syntax-quote::t
     'make-::flow-values-roundtrip
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g309541_|
    (##structure
     gx#syntax-quote::t
     '::flow-values-roundtrip?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#flow-graph|
      (let ((__obj308878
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
        (##unchecked-structure-set! __obj308878 'gxc#flow-graph::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308878 'flow-graph '3 '#f '#f)
        (##unchecked-structure-set! __obj308878 |gxc[1]#_g309031_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308878 '(entry blocks) '7 '#f '#f)
        (##unchecked-structure-set! __obj308878 '(entry blocks) '9 '#f '#f)
        (##unchecked-structure-set! __obj308878 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308878 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308878 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308878 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308878 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308878 |gxc[1]#_g309032_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308878 |gxc[1]#_g309033_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308878 |gxc[1]#_g309034_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308878
         (cons (cons 'entry |gxc[1]#_g309035_|)
               (cons (cons 'blocks |gxc[1]#_g309036_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308878
         (cons (cons 'entry |gxc[1]#_g309037_|)
               (cons (cons 'blocks |gxc[1]#_g309038_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308878
         (cons (cons 'entry |gxc[1]#_g309039_|)
               (cons (cons 'blocks |gxc[1]#_g309040_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308878
         (cons (cons 'entry |gxc[1]#_g309041_|)
               (cons (cons 'blocks |gxc[1]#_g309042_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308878
         (cons (cons 'blocks |gxc[1]#_g309043_|)
               (cons (cons 'entry |gxc[1]#_g309044_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308878
         (cons (cons 'blocks (list |gxc[1]#_g309045_| |gxc[1]#_g309043_|))
               (cons (cons 'entry (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308878 '() '22 '#f '#f)
        __obj308878))
    (define |gxc[:0:]#@make-flow-graph|
      (let ((__tmp309053
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-graph)))
            (__tmp309052
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-graph)))
            (__tmp309046
             (cons (cons (let ((__tmp309047 |gxc[1]#_g309049_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309047 'entry '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp309050 |gxc[1]#_g309051_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309050
                                  'blocks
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
         __tmp309053
         __tmp309052
         __tmp309046)))
    (define |gxc[:0:]#@flow-graph-entry-set!|
      (let ((__tmp309061
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-entry-set!)))
            (__tmp309060
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-graph-unchecked-entry-set!)))
            (__tmp309054
             (cons (cons (let ((__tmp309055 |gxc[1]#_g309056_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309055 '$obj '#f '#f))
                         (cons (let ((__tmp309057 |gxc[1]#_g309058_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309057 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp309059 |gxc[1]#_g309049_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309059
                                  'entry
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309061
         __tmp309060
         __tmp309054)))
    (define |gxc[:0:]#@flow-graph-blocks-set!|
      (let ((__tmp309067
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-blocks-set!)))
            (__tmp309066
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-graph-unchecked-blocks-set!)))
            (__tmp309062
             (cons (cons (let ((__tmp309063 |gxc[1]#_g309056_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309063 '$obj '#f '#f))
                         (cons (let ((__tmp309064 |gxc[1]#_g309058_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309064 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp309065 |gxc[1]#_g309051_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309065
                                  'blocks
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
         __tmp309067
         __tmp309066
         __tmp309062)))
    (define |gxc[:0:]#flow-block|
      (let ((__obj308879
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
        (##unchecked-structure-set! __obj308879 'gxc#flow-block::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308879 'flow-block '3 '#f '#f)
        (##unchecked-structure-set! __obj308879 |gxc[1]#_g309068_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj308879
         '(id expression exit source)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308879
         '(id expression exit source)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj308879 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308879 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308879 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308879 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308879 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308879 |gxc[1]#_g309069_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308879 |gxc[1]#_g309070_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308879 |gxc[1]#_g309071_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308879
         (cons (cons 'id |gxc[1]#_g309072_|)
               (cons (cons 'expression |gxc[1]#_g309073_|)
                     (cons (cons 'exit |gxc[1]#_g309074_|)
                           (cons (cons 'source |gxc[1]#_g309075_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308879
         (cons (cons 'id |gxc[1]#_g309076_|)
               (cons (cons 'expression |gxc[1]#_g309077_|)
                     (cons (cons 'exit |gxc[1]#_g309078_|)
                           (cons (cons 'source |gxc[1]#_g309079_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308879
         (cons (cons 'id |gxc[1]#_g309080_|)
               (cons (cons 'expression |gxc[1]#_g309081_|)
                     (cons (cons 'exit |gxc[1]#_g309082_|)
                           (cons (cons 'source |gxc[1]#_g309083_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308879
         (cons (cons 'id |gxc[1]#_g309084_|)
               (cons (cons 'expression |gxc[1]#_g309085_|)
                     (cons (cons 'exit |gxc[1]#_g309086_|)
                           (cons (cons 'source |gxc[1]#_g309087_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308879
         (cons (cons 'id |gxc[1]#_g309044_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308879
         (cons (cons 'id (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308879 '() '22 '#f '#f)
        __obj308879))
    (define |gxc[:0:]#@make-flow-block|
      (let ((__tmp309099
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-block)))
            (__tmp309098
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-block)))
            (__tmp309088
             (cons (cons (let ((__tmp309089 |gxc[1]#_g309091_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309089 'id '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (let ((__tmp309092 |gxc[1]#_g309093_|))
                           (declare (not safe))
                           (gx#datum->syntax__%
                            __tmp309092
                            'expression
                            '#f
                            '#f))
                         (cons (let ((__tmp309094 |gxc[1]#_g309095_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309094
                                  'exit
                                  '#f
                                  '#f))
                               (cons (let ((__tmp309096 |gxc[1]#_g309097_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309096
                                        'source
                                        '#f
                                        '#f))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309099
         __tmp309098
         __tmp309088)))
    (define |gxc[:0:]#@flow-block-id-set!|
      (let ((__tmp309107
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-block-id-set!)))
            (__tmp309106
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-block-unchecked-id-set!)))
            (__tmp309100
             (cons (cons (let ((__tmp309101 |gxc[1]#_g309102_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309101 '$obj '#f '#f))
                         (cons (let ((__tmp309103 |gxc[1]#_g309104_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309103 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-block))
                                     '())))
                   (cons (cons (let ((__tmp309105 |gxc[1]#_g309091_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309105 'id '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309107
         __tmp309106
         __tmp309100)))
    (define |gxc[:0:]#flow-return|
      (let ((__obj308880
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
        (##unchecked-structure-set! __obj308880 'gxc#flow-return::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308880 'flow-return '3 '#f '#f)
        (##unchecked-structure-set! __obj308880 |gxc[1]#_g309108_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '9 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308880 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308880 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308880 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308880 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308880 |gxc[1]#_g309109_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308880 |gxc[1]#_g309110_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308880 |gxc[1]#_g309111_| '16 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj308880 '() '22 '#f '#f)
        __obj308880))
    (define |gxc[:0:]#flow-next|
      (let ((__obj308881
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
        (##unchecked-structure-set! __obj308881 'gxc#flow-next::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308881 'flow-next '3 '#f '#f)
        (##unchecked-structure-set! __obj308881 |gxc[1]#_g309112_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308881 '(target) '7 '#f '#f)
        (##unchecked-structure-set! __obj308881 '(target) '9 '#f '#f)
        (##unchecked-structure-set! __obj308881 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308881 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308881 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308881 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308881 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308881 |gxc[1]#_g309113_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308881 |gxc[1]#_g309114_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308881 |gxc[1]#_g309115_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308881
         (cons (cons 'target |gxc[1]#_g309116_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308881
         (cons (cons 'target |gxc[1]#_g309117_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308881
         (cons (cons 'target |gxc[1]#_g309118_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308881
         (cons (cons 'target |gxc[1]#_g309119_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308881
         (cons (cons 'target |gxc[1]#_g309044_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308881
         (cons (cons 'target (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308881 '() '22 '#f '#f)
        __obj308881))
    (define |gxc[:0:]#@make-flow-next|
      (let ((__tmp309125
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-next)))
            (__tmp309124
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-next)))
            (__tmp309120
             (cons (cons (let ((__tmp309121 |gxc[1]#_g309123_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309121 'target '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309125
         __tmp309124
         __tmp309120)))
    (define |gxc[:0:]#@flow-next-target-set!|
      (let ((__tmp309133
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-next-target-set!)))
            (__tmp309132
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-next-unchecked-target-set!)))
            (__tmp309126
             (cons (cons (let ((__tmp309127 |gxc[1]#_g309128_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309127 '$obj '#f '#f))
                         (cons (let ((__tmp309129 |gxc[1]#_g309130_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309129 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-next))
                                     '())))
                   (cons (cons (let ((__tmp309131 |gxc[1]#_g309123_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309131
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309133
         __tmp309132
         __tmp309126)))
    (define |gxc[:0:]#flow-branch|
      (let ((__obj308882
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
        (##unchecked-structure-set! __obj308882 'gxc#flow-branch::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308882 'flow-branch '3 '#f '#f)
        (##unchecked-structure-set! __obj308882 |gxc[1]#_g309134_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj308882
         '(test consequent alternate join)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308882
         '(test consequent alternate join)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj308882 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308882 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308882 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308882 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308882 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308882 |gxc[1]#_g309135_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308882 |gxc[1]#_g309136_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308882 |gxc[1]#_g309137_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308882
         (cons (cons 'test |gxc[1]#_g309138_|)
               (cons (cons 'consequent |gxc[1]#_g309139_|)
                     (cons (cons 'alternate |gxc[1]#_g309140_|)
                           (cons (cons 'join |gxc[1]#_g309141_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308882
         (cons (cons 'test |gxc[1]#_g309142_|)
               (cons (cons 'consequent |gxc[1]#_g309143_|)
                     (cons (cons 'alternate |gxc[1]#_g309144_|)
                           (cons (cons 'join |gxc[1]#_g309145_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308882
         (cons (cons 'test |gxc[1]#_g309146_|)
               (cons (cons 'consequent |gxc[1]#_g309147_|)
                     (cons (cons 'alternate |gxc[1]#_g309148_|)
                           (cons (cons 'join |gxc[1]#_g309149_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308882
         (cons (cons 'test |gxc[1]#_g309150_|)
               (cons (cons 'consequent |gxc[1]#_g309151_|)
                     (cons (cons 'alternate |gxc[1]#_g309152_|)
                           (cons (cons 'join |gxc[1]#_g309153_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308882
         (cons (cons 'alternate |gxc[1]#_g309044_|)
               (cons (cons 'consequent |gxc[1]#_g309044_|)
                     (cons (cons 'join
                                 (list |gxc[1]#_g309155_| |gxc[1]#_g309044_|))
                           '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308882
         (cons (cons 'alternate (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
               (cons (cons 'consequent
                           (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
                     (cons (cons 'join
                                 (list |gxc[1]#_g309156_|
                                       (list |gxc[1]#_g309155_|
                                             |gxc[1]#_g309044_|)))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308882 '() '22 '#f '#f)
        __obj308882))
    (define |gxc[:0:]#@make-flow-branch|
      (let ((__tmp309169
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-branch)))
            (__tmp309168
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-branch)))
            (__tmp309157
             (cons (let ((__tmp309158 |gxc[1]#_g309159_|))
                     (declare (not safe))
                     (gx#datum->syntax__% __tmp309158 'test '#f '#f))
                   (cons (cons (let ((__tmp309160 |gxc[1]#_g309161_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309160
                                  'consequent
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ((__tmp309162 |gxc[1]#_g309163_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309162
                                        'alternate
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '())))
                               (cons (cons (let ((__tmp309164
                                                  |gxc[1]#_g309165_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp309164
                                              'join
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp309166
                                                        |gxc[1]#_g309156_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp309166
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp309167
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g309155_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp309167 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f ':fixnum))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309169
         __tmp309168
         __tmp309157)))
    (define |gxc[:0:]#@flow-branch-consequent-set!|
      (let ((__tmp309176
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-consequent-set!)))
            (__tmp309175
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-branch-unchecked-consequent-set!)))
            (__tmp309170
             (cons (cons (let ((__tmp309171 |gxc[1]#_g309172_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309171 '$obj '#f '#f))
                         (cons (let ((__tmp309173 |gxc[1]#_g309156_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309173 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp309174 |gxc[1]#_g309161_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309174
                                  'consequent
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309176
         __tmp309175
         __tmp309170)))
    (define |gxc[:0:]#@flow-branch-alternate-set!|
      (let ((__tmp309182
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-alternate-set!)))
            (__tmp309181
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-branch-unchecked-alternate-set!)))
            (__tmp309177
             (cons (cons (let ((__tmp309178 |gxc[1]#_g309172_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309178 '$obj '#f '#f))
                         (cons (let ((__tmp309179 |gxc[1]#_g309156_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309179 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp309180 |gxc[1]#_g309163_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309180
                                  'alternate
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309182
         __tmp309181
         __tmp309177)))
    (define |gxc[:0:]#@flow-branch-join-set!|
      (let ((__tmp309190
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-branch-join-set!)))
            (__tmp309189
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-branch-unchecked-join-set!)))
            (__tmp309183
             (cons (cons (let ((__tmp309184 |gxc[1]#_g309172_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309184 '$obj '#f '#f))
                         (cons (let ((__tmp309185 |gxc[1]#_g309156_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309185 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-branch))
                                     '())))
                   (cons (cons (let ((__tmp309186 |gxc[1]#_g309165_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309186
                                  'join
                                  '#f
                                  '#f))
                               (cons (let ((__tmp309187 |gxc[1]#_g309156_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309187
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp309188
                                                        |gxc[1]#_g309155_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp309188
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309190
         __tmp309189
         __tmp309183)))
    (define |gxc[:0:]#flow-abort|
      (let ((__obj308883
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
        (##unchecked-structure-set! __obj308883 'gxc#flow-abort::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308883 'flow-abort '3 '#f '#f)
        (##unchecked-structure-set! __obj308883 |gxc[1]#_g309191_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308883 '(resume) '7 '#f '#f)
        (##unchecked-structure-set! __obj308883 '(resume) '9 '#f '#f)
        (##unchecked-structure-set! __obj308883 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308883 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308883 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308883 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308883 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308883 |gxc[1]#_g309192_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308883 |gxc[1]#_g309193_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308883 |gxc[1]#_g309194_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308883
         (cons (cons 'resume |gxc[1]#_g309195_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308883
         (cons (cons 'resume |gxc[1]#_g309196_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308883
         (cons (cons 'resume |gxc[1]#_g309197_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308883
         (cons (cons 'resume |gxc[1]#_g309198_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308883
         (cons (cons 'resume (list |gxc[1]#_g309200_| |gxc[1]#_g309044_|)) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308883
         (cons (cons 'resume
                     (list |gxc[1]#_g309201_|
                           (list |gxc[1]#_g309200_| |gxc[1]#_g309044_|)))
               '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308883 '() '22 '#f '#f)
        __obj308883))
    (define |gxc[:0:]#@make-flow-abort|
      (let ((__tmp309208
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-abort)))
            (__tmp309207
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-abort)))
            (__tmp309202
             (cons (cons (let ((__tmp309203 |gxc[1]#_g309204_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309203 'resume '#f '#f))
                         (cons (let ((__tmp309205 |gxc[1]#_g309201_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309205 ': '#f '#f))
                               (cons (cons (let ((__tmp309206
                                                  |gxc[1]#_g309200_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp309206
                                              'Maybe
                                              '#f
                                              '#f))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '()))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309208
         __tmp309207
         __tmp309202)))
    (define |gxc[:0:]#@flow-abort-resume-set!|
      (let ((__tmp309217
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-abort-resume-set!)))
            (__tmp309216
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-abort-unchecked-resume-set!)))
            (__tmp309209
             (cons (cons (let ((__tmp309210 |gxc[1]#_g309211_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309210 '$obj '#f '#f))
                         (cons (let ((__tmp309212 |gxc[1]#_g309201_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309212 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-abort))
                                     '())))
                   (cons (cons (let ((__tmp309213 |gxc[1]#_g309204_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309213
                                  'resume
                                  '#f
                                  '#f))
                               (cons (let ((__tmp309214 |gxc[1]#_g309201_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309214
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp309215
                                                        |gxc[1]#_g309200_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp309215
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309217
         __tmp309216
         __tmp309209)))
    (define |gxc[:0:]#@flow-block-normal-successors|
      (let ((__tmp309220
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-block-normal-successors)))
            (__tmp309219
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-block-normal-successors)))
            (__tmp309218
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'block))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-block))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309220
         __tmp309219
         __tmp309218)))
    (define |gxc[:0:]#@flow-graph->syntax|
      (let ((__tmp309223
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph->syntax)))
            (__tmp309222
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-graph->syntax)))
            (__tmp309221
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309223
         __tmp309222
         __tmp309221)))
    (define |gxc[:0:]#@verify-flow-graph|
      (let ((__tmp309226
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-flow-graph)))
            (__tmp309225
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-flow-graph)))
            (__tmp309224
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309226
         __tmp309225
         __tmp309224)))
    (define |gxc[:0:]#flow-value|
      (let ((__obj308884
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
        (##unchecked-structure-set! __obj308884 'gxc#flow-value::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308884 'flow-value '3 '#f '#f)
        (##unchecked-structure-set! __obj308884 |gxc[1]#_g309227_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308884 '(id) '7 '#f '#f)
        (##unchecked-structure-set! __obj308884 '(id) '9 '#f '#f)
        (##unchecked-structure-set! __obj308884 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308884 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308884 '#f '11 '#f '#f)
        (##unchecked-structure-set! __obj308884 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308884 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308884 |gxc[1]#_g309228_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308884 |gxc[1]#_g309229_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308884 |gxc[1]#_g309230_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308884
         (cons (cons 'id |gxc[1]#_g309231_|) '())
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308884
         (cons (cons 'id |gxc[1]#_g309232_|) '())
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308884
         (cons (cons 'id |gxc[1]#_g309233_|) '())
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308884
         (cons (cons 'id |gxc[1]#_g309234_|) '())
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308884
         (cons (cons 'id |gxc[1]#_g309044_|) '())
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308884
         (cons (cons 'id (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|)) '())
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308884 '() '22 '#f '#f)
        __obj308884))
    (define |gxc[:0:]#@make-flow-value|
      (let ((__tmp309240
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value)))
            (__tmp309239
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value)))
            (__tmp309235
             (cons (cons (let ((__tmp309236 |gxc[1]#_g309238_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309236 'id '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309240
         __tmp309239
         __tmp309235)))
    (define |gxc[:0:]#@flow-value-id-set!|
      (let ((__tmp309248
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-id-set!)))
            (__tmp309247
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-value-unchecked-id-set!)))
            (__tmp309241
             (cons (cons (let ((__tmp309242 |gxc[1]#_g309243_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309242 '$obj '#f '#f))
                         (cons (let ((__tmp309244 |gxc[1]#_g309245_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309244 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-value))
                                     '())))
                   (cons (cons (let ((__tmp309246 |gxc[1]#_g309238_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309246 'id '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309248
         __tmp309247
         __tmp309241)))
    (define |gxc[:0:]#flow-bundle|
      (let ((__obj308885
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
        (##unchecked-structure-set! __obj308885 'gxc#flow-bundle::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308885 'flow-bundle '3 '#f '#f)
        (##unchecked-structure-set! __obj308885 |gxc[1]#_g309249_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308885 '(block) '7 '#f '#f)
        (##unchecked-structure-set! __obj308885 '(id block) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj308885
         (cons |gxc[1]#_g309227_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj308885 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308885 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308885 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308885 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308885 |gxc[1]#_g309250_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308885 |gxc[1]#_g309251_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308885 |gxc[1]#_g309252_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308885
         (cons (cons 'block |gxc[1]#_g309253_|)
               (cons (cons 'id |gxc[1]#_g309254_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308885
         (cons (cons 'block |gxc[1]#_g309255_|)
               (cons (cons 'id |gxc[1]#_g309256_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308885
         (cons (cons 'block |gxc[1]#_g309257_|)
               (cons (cons 'id |gxc[1]#_g309258_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308885
         (cons (cons 'block |gxc[1]#_g309259_|)
               (cons (cons 'id |gxc[1]#_g309260_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308885
         (cons (cons 'block |gxc[1]#_g309044_|)
               (cons (cons 'id |gxc[1]#_g309044_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308885
         (cons (cons 'block (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
               (cons (cons 'id (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308885 '() '22 '#f '#f)
        __obj308885))
    (define |gxc[:0:]#@make-flow-bundle|
      (let ((__tmp309268
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-bundle)))
            (__tmp309267
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-bundle)))
            (__tmp309261
             (cons (cons (let ((__tmp309262 |gxc[1]#_g309264_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309262 'id '#f '#f))
                         (cons |gxc[1]#_g309045_|
                               (cons |gxc[1]#_g309044_| '())))
                   (cons (cons (let ((__tmp309265 |gxc[1]#_g309266_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309265
                                  'block
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309268
         __tmp309267
         __tmp309261)))
    (define |gxc[:0:]#@flow-bundle-block-set!|
      (let ((__tmp309276
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-bundle-block-set!)))
            (__tmp309275
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-bundle-unchecked-block-set!)))
            (__tmp309269
             (cons (cons (let ((__tmp309270 |gxc[1]#_g309271_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309270 '$obj '#f '#f))
                         (cons (let ((__tmp309272 |gxc[1]#_g309273_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309272 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-bundle))
                                     '())))
                   (cons (cons (let ((__tmp309274 |gxc[1]#_g309266_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309274
                                  'block
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309276
         __tmp309275
         __tmp309269)))
    (define |gxc[:0:]#@flow-bundle-id-set!|
      (let ((__tmp309282
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-bundle-id-set!)))
            (__tmp309281
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-bundle-unchecked-id-set!)))
            (__tmp309277
             (cons (cons (let ((__tmp309278 |gxc[1]#_g309271_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309278 '$obj '#f '#f))
                         (cons (let ((__tmp309279 |gxc[1]#_g309273_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309279 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-bundle))
                                     '())))
                   (cons (cons (let ((__tmp309280 |gxc[1]#_g309264_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309280 'id '#f '#f))
                               (cons |gxc[1]#_g309045_|
                                     (cons |gxc[1]#_g309044_| '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309282
         __tmp309281
         __tmp309277)))
    (define |gxc[:0:]#flow-value-join|
      (let ((__obj308886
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
         __obj308886
         'gxc#flow-value-join::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj308886 'flow-value-join '3 '#f '#f)
        (##unchecked-structure-set! __obj308886 |gxc[1]#_g309283_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308886 '(branch inputs) '7 '#f '#f)
        (##unchecked-structure-set! __obj308886 '(id branch inputs) '9 '#f '#f)
        (##unchecked-structure-set!
         __obj308886
         (cons |gxc[1]#_g309227_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj308886 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308886 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308886 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308886 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308886 |gxc[1]#_g309284_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308886 |gxc[1]#_g309285_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308886 |gxc[1]#_g309286_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308886
         (cons (cons 'branch |gxc[1]#_g309287_|)
               (cons (cons 'inputs |gxc[1]#_g309288_|)
                     (cons (cons 'id |gxc[1]#_g309289_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308886
         (cons (cons 'branch |gxc[1]#_g309290_|)
               (cons (cons 'inputs |gxc[1]#_g309291_|)
                     (cons (cons 'id |gxc[1]#_g309292_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308886
         (cons (cons 'branch |gxc[1]#_g309293_|)
               (cons (cons 'inputs |gxc[1]#_g309294_|)
                     (cons (cons 'id |gxc[1]#_g309295_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308886
         (cons (cons 'branch |gxc[1]#_g309296_|)
               (cons (cons 'inputs |gxc[1]#_g309297_|)
                     (cons (cons 'id |gxc[1]#_g309298_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308886
         (cons (cons 'branch |gxc[1]#_g309044_|)
               (cons (cons 'inputs |gxc[1]#_g309043_|)
                     (cons (cons 'id |gxc[1]#_g309044_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308886
         (cons (cons 'branch (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
               (cons (cons 'inputs
                           (list |gxc[1]#_g309045_| |gxc[1]#_g309043_|))
                     (cons (cons 'id
                                 (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308886 '() '22 '#f '#f)
        __obj308886))
    (define |gxc[:0:]#@make-flow-value-join|
      (let ((__tmp309308
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value-join)))
            (__tmp309307
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value-join)))
            (__tmp309299
             (cons (cons (let ((__tmp309300 |gxc[1]#_g309302_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309300 'id '#f '#f))
                         (cons |gxc[1]#_g309045_|
                               (cons |gxc[1]#_g309044_| '())))
                   (cons (cons (let ((__tmp309303 |gxc[1]#_g309304_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309303
                                  'branch
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ((__tmp309305 |gxc[1]#_g309306_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309305
                                        'inputs
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309308
         __tmp309307
         __tmp309299)))
    (define |gxc[:0:]#@flow-value-join-branch-set!|
      (let ((__tmp309316
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-branch-set!)))
            (__tmp309315
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-join-unchecked-branch-set!)))
            (__tmp309309
             (cons (cons (let ((__tmp309310 |gxc[1]#_g309311_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309310 '$obj '#f '#f))
                         (cons (let ((__tmp309312 |gxc[1]#_g309313_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309312 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp309314 |gxc[1]#_g309304_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309314
                                  'branch
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309316
         __tmp309315
         __tmp309309)))
    (define |gxc[:0:]#@flow-value-join-inputs-set!|
      (let ((__tmp309322
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-inputs-set!)))
            (__tmp309321
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-join-unchecked-inputs-set!)))
            (__tmp309317
             (cons (cons (let ((__tmp309318 |gxc[1]#_g309311_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309318 '$obj '#f '#f))
                         (cons (let ((__tmp309319 |gxc[1]#_g309313_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309319 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp309320 |gxc[1]#_g309306_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309320
                                  'inputs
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
         __tmp309322
         __tmp309321
         __tmp309317)))
    (define |gxc[:0:]#@flow-value-join-id-set!|
      (let ((__tmp309328
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-join-id-set!)))
            (__tmp309327
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-value-join-unchecked-id-set!)))
            (__tmp309323
             (cons (cons (let ((__tmp309324 |gxc[1]#_g309311_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309324 '$obj '#f '#f))
                         (cons (let ((__tmp309325 |gxc[1]#_g309313_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309325 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-join))
                                     '())))
                   (cons (cons (let ((__tmp309326 |gxc[1]#_g309302_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309326 'id '#f '#f))
                               (cons |gxc[1]#_g309045_|
                                     (cons |gxc[1]#_g309044_| '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309328
         __tmp309327
         __tmp309323)))
    (define |gxc[:0:]#flow-value-input|
      (let ((__obj308887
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
         __obj308887
         'gxc#flow-value-input::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj308887 'flow-value-input '3 '#f '#f)
        (##unchecked-structure-set! __obj308887 |gxc[1]#_g309329_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308887 '(arm value) '7 '#f '#f)
        (##unchecked-structure-set! __obj308887 '(arm value) '9 '#f '#f)
        (##unchecked-structure-set! __obj308887 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308887 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308887 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308887 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308887 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308887 |gxc[1]#_g309330_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308887 |gxc[1]#_g309331_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308887 |gxc[1]#_g309332_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308887
         (cons (cons 'arm |gxc[1]#_g309333_|)
               (cons (cons 'value |gxc[1]#_g309334_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308887
         (cons (cons 'arm |gxc[1]#_g309335_|)
               (cons (cons 'value |gxc[1]#_g309336_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308887
         (cons (cons 'arm |gxc[1]#_g309337_|)
               (cons (cons 'value |gxc[1]#_g309338_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308887
         (cons (cons 'arm |gxc[1]#_g309339_|)
               (cons (cons 'value |gxc[1]#_g309340_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308887
         (cons (cons 'arm |gxc[1]#_g309044_|)
               (cons (cons 'value |gxc[1]#_g309044_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308887
         (cons (cons 'arm (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
               (cons (cons 'value (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308887 '() '22 '#f '#f)
        __obj308887))
    (define |gxc[:0:]#@make-flow-value-input|
      (let ((__tmp309348
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-value-input)))
            (__tmp309347
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-value-input)))
            (__tmp309341
             (cons (cons (let ((__tmp309342 |gxc[1]#_g309344_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309342 'arm '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp309345 |gxc[1]#_g309346_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309345
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309348
         __tmp309347
         __tmp309341)))
    (define |gxc[:0:]#@flow-value-input-arm-set!|
      (let ((__tmp309356
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-arm-set!)))
            (__tmp309355
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-input-unchecked-arm-set!)))
            (__tmp309349
             (cons (cons (let ((__tmp309350 |gxc[1]#_g309351_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309350 '$obj '#f '#f))
                         (cons (let ((__tmp309352 |gxc[1]#_g309353_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309352 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-input))
                                     '())))
                   (cons (cons (let ((__tmp309354 |gxc[1]#_g309344_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309354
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
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309356
         __tmp309355
         __tmp309349)))
    (define |gxc[:0:]#@flow-value-input-value-set!|
      (let ((__tmp309362
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-value-set!)))
            (__tmp309361
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-value-input-unchecked-value-set!)))
            (__tmp309357
             (cons (cons (let ((__tmp309358 |gxc[1]#_g309351_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309358 '$obj '#f '#f))
                         (cons (let ((__tmp309359 |gxc[1]#_g309353_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309359 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-value-input))
                                     '())))
                   (cons (cons (let ((__tmp309360 |gxc[1]#_g309346_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309360
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309362
         __tmp309361
         __tmp309357)))
    (define |gxc[:0:]#flow-discard|
      (let ((__obj308888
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
         __obj308888
         'gxc#flow-discard::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj308888 'flow-discard '3 '#f '#f)
        (##unchecked-structure-set! __obj308888 |gxc[1]#_g309363_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308888 '(value target) '7 '#f '#f)
        (##unchecked-structure-set! __obj308888 '(value target) '9 '#f '#f)
        (##unchecked-structure-set! __obj308888 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308888 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308888 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308888 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308888 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308888 |gxc[1]#_g309364_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308888 |gxc[1]#_g309365_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308888 |gxc[1]#_g309366_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308888
         (cons (cons 'value |gxc[1]#_g309367_|)
               (cons (cons 'target |gxc[1]#_g309368_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308888
         (cons (cons 'value |gxc[1]#_g309369_|)
               (cons (cons 'target |gxc[1]#_g309370_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308888
         (cons (cons 'value |gxc[1]#_g309371_|)
               (cons (cons 'target |gxc[1]#_g309372_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308888
         (cons (cons 'value |gxc[1]#_g309373_|)
               (cons (cons 'target |gxc[1]#_g309374_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308888
         (cons (cons 'value |gxc[1]#_g309044_|)
               (cons (cons 'target |gxc[1]#_g309044_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308888
         (cons (cons 'value (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
               (cons (cons 'target
                           (list |gxc[1]#_g309045_| |gxc[1]#_g309044_|))
                     '()))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308888 '() '22 '#f '#f)
        __obj308888))
    (define |gxc[:0:]#@make-flow-discard|
      (let ((__tmp309382
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-discard)))
            (__tmp309381
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-discard)))
            (__tmp309375
             (cons (cons (let ((__tmp309376 |gxc[1]#_g309378_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309376 'value '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ((__tmp309379 |gxc[1]#_g309380_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309379
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309382
         __tmp309381
         __tmp309375)))
    (define |gxc[:0:]#@flow-discard-value-set!|
      (let ((__tmp309390
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-discard-value-set!)))
            (__tmp309389
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-discard-unchecked-value-set!)))
            (__tmp309383
             (cons (cons (let ((__tmp309384 |gxc[1]#_g309385_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309384 '$obj '#f '#f))
                         (cons (let ((__tmp309386 |gxc[1]#_g309387_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309386 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-discard))
                                     '())))
                   (cons (cons (let ((__tmp309388 |gxc[1]#_g309378_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309388
                                  'value
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309390
         __tmp309389
         __tmp309383)))
    (define |gxc[:0:]#@flow-discard-target-set!|
      (let ((__tmp309396
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-discard-target-set!)))
            (__tmp309395
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-discard-unchecked-target-set!)))
            (__tmp309391
             (cons (cons (let ((__tmp309392 |gxc[1]#_g309385_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309392 '$obj '#f '#f))
                         (cons (let ((__tmp309393 |gxc[1]#_g309387_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309393 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-discard))
                                     '())))
                   (cons (cons (let ((__tmp309394 |gxc[1]#_g309380_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309394
                                  'target
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309396
         __tmp309395
         __tmp309391)))
    (define |gxc[:0:]#flow-values|
      (let ((__obj308889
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
        (##unchecked-structure-set! __obj308889 'gxc#flow-values::t '2 '#f '#f)
        (##unchecked-structure-set! __obj308889 'flow-values '3 '#f '#f)
        (##unchecked-structure-set! __obj308889 |gxc[1]#_g309397_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj308889
         '(graph definitions discards result)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308889
         '(graph definitions discards result)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj308889 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308889 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308889 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308889 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308889 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308889 |gxc[1]#_g309398_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308889 |gxc[1]#_g309399_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308889 |gxc[1]#_g309400_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308889
         (cons (cons 'graph |gxc[1]#_g309401_|)
               (cons (cons 'definitions |gxc[1]#_g309402_|)
                     (cons (cons 'discards |gxc[1]#_g309403_|)
                           (cons (cons 'result |gxc[1]#_g309404_|) '()))))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308889
         (cons (cons 'graph |gxc[1]#_g309405_|)
               (cons (cons 'definitions |gxc[1]#_g309406_|)
                     (cons (cons 'discards |gxc[1]#_g309407_|)
                           (cons (cons 'result |gxc[1]#_g309408_|) '()))))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308889
         (cons (cons 'graph |gxc[1]#_g309409_|)
               (cons (cons 'definitions |gxc[1]#_g309410_|)
                     (cons (cons 'discards |gxc[1]#_g309411_|)
                           (cons (cons 'result |gxc[1]#_g309412_|) '()))))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308889
         (cons (cons 'graph |gxc[1]#_g309413_|)
               (cons (cons 'definitions |gxc[1]#_g309414_|)
                     (cons (cons 'discards |gxc[1]#_g309415_|)
                           (cons (cons 'result |gxc[1]#_g309416_|) '()))))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308889
         (cons (cons 'graph |gxc[1]#_g309031_|)
               (cons (cons 'discards |gxc[1]#_g309043_|)
                     (cons (cons 'result
                                 (list |gxc[1]#_g309418_| |gxc[1]#_g309044_|))
                           (cons (cons 'definitions |gxc[1]#_g309043_|) '()))))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308889
         (cons (cons 'graph (list |gxc[1]#_g309045_| |gxc[1]#_g309031_|))
               (cons (cons 'discards
                           (list |gxc[1]#_g309045_| |gxc[1]#_g309043_|))
                     (cons (cons 'result
                                 (list |gxc[1]#_g309419_|
                                       (list |gxc[1]#_g309418_|
                                             |gxc[1]#_g309044_|)))
                           (cons (cons 'definitions
                                       (list |gxc[1]#_g309045_|
                                             |gxc[1]#_g309043_|))
                                 '()))))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308889 '() '22 '#f '#f)
        __obj308889))
    (define |gxc[:0:]#@make-flow-values|
      (let ((__tmp309432
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-values)))
            (__tmp309431
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-values)))
            (__tmp309420
             (cons (cons (let ((__tmp309421 |gxc[1]#_g309422_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309421 'graph '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ((__tmp309423 |gxc[1]#_g309424_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309423
                                  'definitions
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ((__tmp309425 |gxc[1]#_g309426_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309425
                                        'discards
                                        '#f
                                        '#f))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               (cons (cons (let ((__tmp309427
                                                  |gxc[1]#_g309428_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp309427
                                              'result
                                              '#f
                                              '#f))
                                           (cons (let ((__tmp309429
                                                        |gxc[1]#_g309419_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp309429
                                                    ':
                                                    '#f
                                                    '#f))
                                                 (cons (cons (let ((__tmp309430
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            |gxc[1]#_g309418_|))
                       (declare (not safe))
                       (gx#datum->syntax__% __tmp309430 'Maybe '#f '#f))
                     (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f ':fixnum))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309432
         __tmp309431
         __tmp309420)))
    (define |gxc[:0:]#@flow-values-graph-set!|
      (let ((__tmp309439
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-graph-set!)))
            (__tmp309438
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-values-unchecked-graph-set!)))
            (__tmp309433
             (cons (cons (let ((__tmp309434 |gxc[1]#_g309435_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309434 '$obj '#f '#f))
                         (cons (let ((__tmp309436 |gxc[1]#_g309419_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309436 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp309437 |gxc[1]#_g309422_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309437
                                  'graph
                                  '#f
                                  '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'flow-graph))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309439
         __tmp309438
         __tmp309433)))
    (define |gxc[:0:]#@flow-values-definitions-set!|
      (let ((__tmp309445
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-definitions-set!)))
            (__tmp309444
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-values-unchecked-definitions-set!)))
            (__tmp309440
             (cons (cons (let ((__tmp309441 |gxc[1]#_g309435_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309441 '$obj '#f '#f))
                         (cons (let ((__tmp309442 |gxc[1]#_g309419_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309442 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp309443 |gxc[1]#_g309424_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309443
                                  'definitions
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
         __tmp309445
         __tmp309444
         __tmp309440)))
    (define |gxc[:0:]#@flow-values-discards-set!|
      (let ((__tmp309451
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-discards-set!)))
            (__tmp309450
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-values-unchecked-discards-set!)))
            (__tmp309446
             (cons (cons (let ((__tmp309447 |gxc[1]#_g309435_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309447 '$obj '#f '#f))
                         (cons (let ((__tmp309448 |gxc[1]#_g309419_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309448 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp309449 |gxc[1]#_g309426_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309449
                                  'discards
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
         __tmp309451
         __tmp309450
         __tmp309446)))
    (define |gxc[:0:]#@flow-values-result-set!|
      (let ((__tmp309459
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values-result-set!)))
            (__tmp309458
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-values-unchecked-result-set!)))
            (__tmp309452
             (cons (cons (let ((__tmp309453 |gxc[1]#_g309435_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309453 '$obj '#f '#f))
                         (cons (let ((__tmp309454 |gxc[1]#_g309419_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309454 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   (cons (cons (let ((__tmp309455 |gxc[1]#_g309428_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309455
                                  'result
                                  '#f
                                  '#f))
                               (cons (let ((__tmp309456 |gxc[1]#_g309419_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309456
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp309457
                                                        |gxc[1]#_g309418_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp309457
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309459
         __tmp309458
         __tmp309452)))
    (define |gxc[:0:]#@fold-flow-values|
      (let ((__tmp309462
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'fold-flow-values)))
            (__tmp309461
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__fold-flow-values)))
            (__tmp309460
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'produce))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':procedure))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'merge))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':procedure))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'discard))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':procedure))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309462
         __tmp309461
         __tmp309460)))
    (define |gxc[:0:]#@flow-value-inputs|
      (let ((__tmp309465
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-inputs)))
            (__tmp309464
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-value-inputs)))
            (__tmp309463
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'K-arm))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':fixnum))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'K))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':fixnum))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'E-arm))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':fixnum))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'E))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':?))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':fixnum))
                                                       '())))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309465
         __tmp309464
         __tmp309463)))
    (define |gxc[:0:]#@flow-value-input-pairs|
      (let ((__tmp309468
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-value-input-pairs)))
            (__tmp309467
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-value-input-pairs)))
            (__tmp309466
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'inputs))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309468
         __tmp309467
         __tmp309466)))
    (define |gxc[:0:]#@flow-graph-values|
      (let ((__tmp309471
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-graph-values)))
            (__tmp309470
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-graph-values)))
            (__tmp309469
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309471
         __tmp309470
         __tmp309469)))
    (define |gxc[:0:]#@verify-flow-values|
      (let ((__tmp309474
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'verify-flow-values)))
            (__tmp309473
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__verify-flow-values)))
            (__tmp309472
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'view))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309474
         __tmp309473
         __tmp309472)))
    (define |gxc[:0:]#@flow-values->syntax|
      (let ((__tmp309477
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-values->syntax)))
            (__tmp309476
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__flow-values->syntax)))
            (__tmp309475
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'view))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-values))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309477
         __tmp309476
         __tmp309475)))
    (define |gxc[:0:]#flow-analysis|
      (let ((__obj308891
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
         __obj308891
         'gxc#flow-analysis::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj308891 'flow-analysis '3 '#f '#f)
        (##unchecked-structure-set! __obj308891 |gxc[1]#_g309478_| '5 '#f '#f)
        (##unchecked-structure-set!
         __obj308891
         '(entries exits normal)
         '7
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308891
         '(entries exits normal)
         '9
         '#f
         '#f)
        (##unchecked-structure-set! __obj308891 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj308891 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj308891 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308891 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308891 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308891 |gxc[1]#_g309479_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308891 |gxc[1]#_g309480_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308891 |gxc[1]#_g309481_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj308891
         (cons (cons 'entries |gxc[1]#_g309482_|)
               (cons (cons 'exits |gxc[1]#_g309483_|)
                     (cons (cons 'normal |gxc[1]#_g309484_|) '())))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308891
         (cons (cons 'entries |gxc[1]#_g309485_|)
               (cons (cons 'exits |gxc[1]#_g309486_|)
                     (cons (cons 'normal |gxc[1]#_g309487_|) '())))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308891
         (cons (cons 'entries |gxc[1]#_g309488_|)
               (cons (cons 'exits |gxc[1]#_g309489_|)
                     (cons (cons 'normal |gxc[1]#_g309490_|) '())))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308891
         (cons (cons 'entries |gxc[1]#_g309491_|)
               (cons (cons 'exits |gxc[1]#_g309492_|)
                     (cons (cons 'normal |gxc[1]#_g309493_|) '())))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308891
         (cons (cons 'normal (list |gxc[1]#_g309495_| |gxc[1]#_g309043_|))
               (cons (cons 'entries |gxc[1]#_g309496_|)
                     (cons (cons 'exits |gxc[1]#_g309496_|) '())))
         '21
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308891
         (cons (cons 'normal
                     (list |gxc[1]#_g309497_|
                           (list |gxc[1]#_g309495_| |gxc[1]#_g309043_|)))
               (cons (cons 'entries
                           (list |gxc[1]#_g309045_| |gxc[1]#_g309496_|))
                     (cons (cons 'exits
                                 (list |gxc[1]#_g309045_| |gxc[1]#_g309496_|))
                           '())))
         '23
         '#f
         '#f)
        (##unchecked-structure-set! __obj308891 '() '22 '#f '#f)
        __obj308891))
    (define |gxc[:0:]#@make-flow-analysis|
      (let ((__tmp309508
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'make-flow-analysis)))
            (__tmp309507
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__make-flow-analysis)))
            (__tmp309498
             (cons (cons (let ((__tmp309499 |gxc[1]#_g309500_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309499 'entries '#f '#f))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'HashTable))
                                     '())))
                   (cons (cons (let ((__tmp309501 |gxc[1]#_g309502_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309501
                                  'exits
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
                         (cons (cons (let ((__tmp309503 |gxc[1]#_g309504_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309503
                                        'normal
                                        '#f
                                        '#f))
                                     (cons (let ((__tmp309505
                                                  |gxc[1]#_g309497_|))
                                             (declare (not safe))
                                             (gx#datum->syntax__%
                                              __tmp309505
                                              ':
                                              '#f
                                              '#f))
                                           (cons (cons (let ((__tmp309506
                                                              |gxc[1]#_g309495_|))
                                                         (declare (not safe))
                                                         (gx#datum->syntax__%
                                                          __tmp309506
                                                          'Maybe
                                                          '#f
                                                          '#f))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'List))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309508
         __tmp309507
         __tmp309498)))
    (define |gxc[:0:]#@flow-analysis-entries-set!|
      (let ((__tmp309515
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-entries-set!)))
            (__tmp309514
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-analysis-unchecked-entries-set!)))
            (__tmp309509
             (cons (cons (let ((__tmp309510 |gxc[1]#_g309511_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309510 '$obj '#f '#f))
                         (cons (let ((__tmp309512 |gxc[1]#_g309497_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309512 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp309513 |gxc[1]#_g309500_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309513
                                  'entries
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
         __tmp309515
         __tmp309514
         __tmp309509)))
    (define |gxc[:0:]#@flow-analysis-exits-set!|
      (let ((__tmp309521
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-exits-set!)))
            (__tmp309520
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '&flow-analysis-unchecked-exits-set!)))
            (__tmp309516
             (cons (cons (let ((__tmp309517 |gxc[1]#_g309511_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309517 '$obj '#f '#f))
                         (cons (let ((__tmp309518 |gxc[1]#_g309497_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309518 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp309519 |gxc[1]#_g309502_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309519
                                  'exits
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
         __tmp309521
         __tmp309520
         __tmp309516)))
    (define |gxc[:0:]#@flow-analysis-normal-set!|
      (let ((__tmp309529
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'flow-analysis-normal-set!)))
            (__tmp309528
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0
                '#f
                '&flow-analysis-unchecked-normal-set!)))
            (__tmp309522
             (cons (cons (let ((__tmp309523 |gxc[1]#_g309511_|))
                           (declare (not safe))
                           (gx#datum->syntax__% __tmp309523 '$obj '#f '#f))
                         (cons (let ((__tmp309524 |gxc[1]#_g309497_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__% __tmp309524 ': '#f '#f))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'flow-analysis))
                                     '())))
                   (cons (cons (let ((__tmp309525 |gxc[1]#_g309504_|))
                                 (declare (not safe))
                                 (gx#datum->syntax__%
                                  __tmp309525
                                  'normal
                                  '#f
                                  '#f))
                               (cons (let ((__tmp309526 |gxc[1]#_g309497_|))
                                       (declare (not safe))
                                       (gx#datum->syntax__%
                                        __tmp309526
                                        ':
                                        '#f
                                        '#f))
                                     (cons (cons (let ((__tmp309527
                                                        |gxc[1]#_g309495_|))
                                                   (declare (not safe))
                                                   (gx#datum->syntax__%
                                                    __tmp309527
                                                    'Maybe
                                                    '#f
                                                    '#f))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'List))
                                                       '()))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309529
         __tmp309528
         __tmp309522)))
    (define |gxc[:0:]#@analyze-flow-graph|
      (let ((__tmp309532
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'analyze-flow-graph)))
            (__tmp309531
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__analyze-flow-graph)))
            (__tmp309530
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'graph))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'flow-graph))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'incoming))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':?))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'List))
                                           '())))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'transfer))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':procedure))
                                                 '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'split))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':procedure))
                                                       '())))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'join))
                                                 (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          ':))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f ':procedure))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'visit))
                                                       (cons '#f '()))
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp309532
         __tmp309531
         __tmp309530)))
    (define |gxc[:0:]#::flow-roundtrip|
      (let ((__obj308896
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
         __obj308896
         'gxc#::flow-roundtrip::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj308896 '::flow-roundtrip '3 '#f '#f)
        (##unchecked-structure-set! __obj308896 |gxc[1]#_g309533_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '9 '#f '#f)
        (##unchecked-structure-set!
         __obj308896
         (cons |gxc[1]#_g309534_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj308896 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj308896 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308896 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308896 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308896 |gxc[1]#_g309535_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308896 |gxc[1]#_g309536_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308896 |gxc[1]#_g309537_| '16 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj308896 '() '22 '#f '#f)
        __obj308896))
    (define |gxc[:0:]#::flow-values-roundtrip|
      (let ((__obj308898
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
         __obj308898
         'gxc#::flow-values-roundtrip::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj308898
         '::flow-values-roundtrip
         '3
         '#f
         '#f)
        (##unchecked-structure-set! __obj308898 |gxc[1]#_g309538_| '5 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '7 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '9 '#f '#f)
        (##unchecked-structure-set!
         __obj308898
         (cons |gxc[1]#_g309534_| '())
         '6
         '#f
         '#f)
        (##unchecked-structure-set! __obj308898 '#f '10 '#f '#f)
        (##unchecked-structure-set! __obj308898 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj308898 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj308898 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj308898 |gxc[1]#_g309539_| '4 '#f '#f)
        (##unchecked-structure-set! __obj308898 |gxc[1]#_g309540_| '15 '#f '#f)
        (##unchecked-structure-set! __obj308898 |gxc[1]#_g309541_| '16 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '17 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '18 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '19 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '20 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '21 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj308898 '() '22 '#f '#f)
        __obj308898))))
