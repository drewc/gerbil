(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#flow-graph::t
    (let ((__tmp308901 (list))
          (__tmp308900
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-graph::t
       'flow-graph
       __tmp308901
       '(entry blocks)
       __tmp308900
       '#f)))
  (define gxc#flow-graph?
    (let () (##fast-call __make-class-predicate gxc#flow-graph::t)))
  (define gxc#flow-graph-entry
    (let () (##fast-call __make-class-slot-accessor gxc#flow-graph::t 'entry)))
  (define gxc#flow-graph-blocks
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-graph::t 'blocks)))
  (define gxc#flow-graph-unchecked-entry-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-graph::t 'entry)))
  (define gxc#flow-graph-unchecked-blocks-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-graph::t 'blocks)))
  (define gxc#&flow-graph-entry
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-graph::t
       'entry)))
  (define gxc#&flow-graph-blocks
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-graph::t
       'blocks)))
  (define gxc#&flow-graph-unchecked-entry-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-graph::t
       'entry)))
  (define gxc#&flow-graph-unchecked-blocks-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-graph::t
       'blocks)))
  (define gxc#__make-flow-graph
    (lambda (_%entry308700%_ _%blocks308701%_)
      (let* ((_%entry308710%_ _%entry308700%_)
             (_%blocks308715%_ _%blocks308701%_))
        (##structure gxc#flow-graph::t _%entry308710%_ _%blocks308715%_))))
  (define gxc#make-flow-graph
    (lambda (_%entry308667%_ _%blocks308668%_)
      (let* ((_%entry308680%_
              (let ((_%val308677%_ _%entry308667%_))
                (if (fixnum? _%val308677%_)
                    _%val308677%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val308677%_))
                      '#!void))))
             (_%blocks308690%_
              (let ((_%val308685%_ _%blocks308668%_))
                (if (let () (##fast-call list-of?__1 true _%val308685%_))
                    _%val308685%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val308685%_))
                      '#!void)))))
        (gxc#__make-flow-graph _%entry308680%_ _%blocks308690%_))))
  (define gxc#__flow-graph-entry-set!
    (lambda (_%$obj308642%_ _%entry308643%_)
      (let* ((_%$obj308652%_ _%$obj308642%_) (_%entry308657%_ _%entry308643%_))
        (##unchecked-structure-set!
         _%$obj308652%_
         _%entry308657%_
         '1
         '#f
         '#f))))
  (define gxc#flow-graph-entry-set!
    (lambda (_%$obj308610%_ _%entry308611%_)
      (let* ((_%$obj308624%_
              (let ((_%val308621%_ _%$obj308610%_))
                (if (##structure-direct-instance-of?
                     _%val308621%_
                     'gxc#flow-graph::t)
                    _%val308621%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val308621%_))
                      '#!void))))
             (_%entry308632%_
              (let ((_%val308629%_ _%entry308611%_))
                (if (fixnum? _%val308629%_)
                    _%val308629%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val308629%_))
                      '#!void)))))
        (gxc#__flow-graph-entry-set! _%$obj308624%_ _%entry308632%_))))
  (define gxc#__flow-graph-blocks-set!
    (lambda (_%$obj308585%_ _%blocks308586%_)
      (let* ((_%$obj308595%_ _%$obj308585%_)
             (_%blocks308600%_ _%blocks308586%_))
        (##unchecked-structure-set!
         _%$obj308595%_
         _%blocks308600%_
         '2
         '#f
         '#f))))
  (define gxc#flow-graph-blocks-set!
    (lambda (_%$obj308550%_ _%blocks308552%_)
      (let* ((_%$obj308565%_
              (let ((_%val308562%_ _%$obj308550%_))
                (if (##structure-direct-instance-of?
                     _%val308562%_
                     'gxc#flow-graph::t)
                    _%val308562%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val308562%_))
                      '#!void))))
             (_%blocks308575%_
              (let ((_%val308570%_ _%blocks308552%_))
                (if (let () (##fast-call list-of?__1 true _%val308570%_))
                    _%val308570%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val308570%_))
                      '#!void)))))
        (gxc#__flow-graph-blocks-set! _%$obj308565%_ _%blocks308575%_))))
  (define gxc#flow-block::t
    (let ((__tmp308903 (list))
          (__tmp308902
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-block::t
       'flow-block
       __tmp308903
       '(id expression exit source)
       __tmp308902
       '#f)))
  (define gxc#flow-block?
    (let () (##fast-call __make-class-predicate gxc#flow-block::t)))
  (define gxc#flow-block-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-block::t 'id)))
  (define gxc#flow-block-expression
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-block::t 'expression)))
  (define gxc#flow-block-exit
    (let () (##fast-call __make-class-slot-accessor gxc#flow-block::t 'exit)))
  (define gxc#flow-block-source
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-block::t 'source)))
  (define gxc#flow-block-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'id)))
  (define gxc#flow-block-expression-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-block::t 'expression)))
  (define gxc#flow-block-exit-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'exit)))
  (define gxc#flow-block-source-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-block::t 'source)))
  (define gxc#&flow-block-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'id)))
  (define gxc#&flow-block-expression
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'expression)))
  (define gxc#&flow-block-exit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'exit)))
  (define gxc#&flow-block-source
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-block::t
       'source)))
  (define gxc#&flow-block-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#flow-block::t 'id)))
  (define gxc#&flow-block-expression-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'expression)))
  (define gxc#&flow-block-exit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'exit)))
  (define gxc#&flow-block-source-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-block::t
       'source)))
  (define gxc#__make-flow-block
    (lambda (_%id308526%_ _%expression308527%_ _%exit308528%_ _%source308529%_)
      (let ((_%id308538%_ _%id308526%_))
        (##structure
         gxc#flow-block::t
         _%id308538%_
         _%expression308527%_
         _%exit308528%_
         _%source308529%_))))
  (define gxc#make-flow-block
    (lambda (_%id308496%_ _%expression308497%_ _%exit308499%_ _%source308501%_)
      (let ((_%id308514%_
             (let ((_%val308511%_ _%id308496%_))
               (if (fixnum? _%val308511%_)
                   _%val308511%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-flow
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val308511%_))
                     '#!void)))))
        (gxc#__make-flow-block
         _%id308514%_
         _%expression308497%_
         _%exit308499%_
         _%source308501%_))))
  (define gxc#__flow-block-id-set!
    (lambda (_%$obj308471%_ _%id308472%_)
      (let* ((_%$obj308481%_ _%$obj308471%_) (_%id308486%_ _%id308472%_))
        (##unchecked-structure-set! _%$obj308481%_ _%id308486%_ '1 '#f '#f))))
  (define gxc#flow-block-id-set!
    (lambda (_%$obj308438%_ _%id308440%_)
      (let* ((_%$obj308453%_
              (let ((_%val308450%_ _%$obj308438%_))
                (if (##structure-direct-instance-of?
                     _%val308450%_
                     'gxc#flow-block::t)
                    _%val308450%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-block? val)
                         'value:
                         _%val308450%_))
                      '#!void))))
             (_%id308461%_
              (let ((_%val308458%_ _%id308440%_))
                (if (fixnum? _%val308458%_)
                    _%val308458%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val308458%_))
                      '#!void)))))
        (gxc#__flow-block-id-set! _%$obj308453%_ _%id308461%_))))
  (define gxc#flow-return::t
    (let ((__tmp308905 (list))
          (__tmp308904
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-return::t
       'flow-return
       __tmp308905
       '()
       __tmp308904
       '#f)))
  (define gxc#flow-return?
    (let () (##fast-call __make-class-predicate gxc#flow-return::t)))
  (define gxc#make-flow-return
    (lambda _%$args308435%_
      (##apply make-instance gxc#flow-return::t _%$args308435%_)))
  (define gxc#flow-next::t
    (let ((__tmp308907 (list))
          (__tmp308906
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-next::t
       'flow-next
       __tmp308907
       '(target)
       __tmp308906
       '#f)))
  (define gxc#flow-next?
    (let () (##fast-call __make-class-predicate gxc#flow-next::t)))
  (define gxc#flow-next-target
    (let () (##fast-call __make-class-slot-accessor gxc#flow-next::t 'target)))
  (define gxc#flow-next-unchecked-target-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-next::t 'target)))
  (define gxc#&flow-next-target
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-next::t
       'target)))
  (define gxc#&flow-next-unchecked-target-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-next::t
       'target)))
  (define gxc#__make-flow-next
    (lambda (_%target308414%_)
      (let ((_%target308423%_ _%target308414%_))
        (##structure gxc#flow-next::t _%target308423%_))))
  (define gxc#make-flow-next
    (lambda (_%target308390%_)
      (let ((_%target308402%_
             (let ((_%val308399%_ _%target308390%_))
               (if (fixnum? _%val308399%_)
                   _%val308399%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-flow
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val308399%_))
                     '#!void)))))
        (gxc#__make-flow-next _%target308402%_))))
  (define gxc#__flow-next-target-set!
    (lambda (_%$obj308365%_ _%target308366%_)
      (let* ((_%$obj308375%_ _%$obj308365%_)
             (_%target308380%_ _%target308366%_))
        (##unchecked-structure-set!
         _%$obj308375%_
         _%target308380%_
         '1
         '#f
         '#f))))
  (define gxc#flow-next-target-set!
    (lambda (_%$obj308332%_ _%target308334%_)
      (let* ((_%$obj308347%_
              (let ((_%val308344%_ _%$obj308332%_))
                (if (##structure-direct-instance-of?
                     _%val308344%_
                     'gxc#flow-next::t)
                    _%val308344%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-next? val)
                         'value:
                         _%val308344%_))
                      '#!void))))
             (_%target308355%_
              (let ((_%val308352%_ _%target308334%_))
                (if (fixnum? _%val308352%_)
                    _%val308352%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val308352%_))
                      '#!void)))))
        (gxc#__flow-next-target-set! _%$obj308347%_ _%target308355%_))))
  (define gxc#flow-branch::t
    (let ((__tmp308909 (list))
          (__tmp308908
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-branch::t
       'flow-branch
       __tmp308909
       '(test consequent alternate join)
       __tmp308908
       '#f)))
  (define gxc#flow-branch?
    (let () (##fast-call __make-class-predicate gxc#flow-branch::t)))
  (define gxc#flow-branch-test
    (let () (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'test)))
  (define gxc#flow-branch-consequent
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'consequent)))
  (define gxc#flow-branch-alternate
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'alternate)))
  (define gxc#flow-branch-join
    (let () (##fast-call __make-class-slot-accessor gxc#flow-branch::t 'join)))
  (define gxc#flow-branch-test-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'test)))
  (define gxc#flow-branch-unchecked-consequent-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'consequent)))
  (define gxc#flow-branch-unchecked-alternate-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'alternate)))
  (define gxc#flow-branch-unchecked-join-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-branch::t 'join)))
  (define gxc#&flow-branch-test
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'test)))
  (define gxc#&flow-branch-consequent
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'consequent)))
  (define gxc#&flow-branch-alternate
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'alternate)))
  (define gxc#&flow-branch-join
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-branch::t
       'join)))
  (define gxc#&flow-branch-test-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'test)))
  (define gxc#&flow-branch-unchecked-consequent-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'consequent)))
  (define gxc#&flow-branch-unchecked-alternate-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'alternate)))
  (define gxc#&flow-branch-unchecked-join-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-branch::t
       'join)))
  (define gxc#__make-flow-branch
    (lambda (_%test308302%_
             _%consequent308303%_
             _%alternate308304%_
             _%join308305%_)
      (let* ((_%consequent308314%_ _%consequent308303%_)
             (_%alternate308319%_ _%alternate308304%_)
             (_%join308322%_ _%join308305%_))
        (##structure
         gxc#flow-branch::t
         _%test308302%_
         _%consequent308314%_
         _%alternate308319%_
         _%join308322%_))))
  (define gxc#make-flow-branch
    (lambda (_%test308257%_
             _%consequent308259%_
             _%alternate308260%_
             _%join308261%_)
      (let* ((_%consequent308273%_
              (let ((_%val308270%_ _%consequent308259%_))
                (if (fixnum? _%val308270%_)
                    _%val308270%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val308270%_))
                      '#!void))))
             (_%alternate308281%_
              (let ((_%val308278%_ _%alternate308260%_))
                (if (fixnum? _%val308278%_)
                    _%val308278%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val308278%_))
                      '#!void))))
             (_%join308292%_
              (let ((_%val308284%_ _%join308261%_))
                (if (or (not _%val308284%_) (fixnum? _%val308284%_))
                    _%val308284%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val308284%_))
                      '#!void)))))
        (gxc#__make-flow-branch
         _%test308257%_
         _%consequent308273%_
         _%alternate308281%_
         _%join308292%_))))
  (define gxc#__flow-branch-consequent-set!
    (lambda (_%$obj308232%_ _%consequent308233%_)
      (let* ((_%$obj308242%_ _%$obj308232%_)
             (_%consequent308247%_ _%consequent308233%_))
        (##unchecked-structure-set!
         _%$obj308242%_
         _%consequent308247%_
         '2
         '#f
         '#f))))
  (define gxc#flow-branch-consequent-set!
    (lambda (_%$obj308200%_ _%consequent308201%_)
      (let* ((_%$obj308214%_
              (let ((_%val308211%_ _%$obj308200%_))
                (if (##structure-direct-instance-of?
                     _%val308211%_
                     'gxc#flow-branch::t)
                    _%val308211%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-branch? val)
                         'value:
                         _%val308211%_))
                      '#!void))))
             (_%consequent308222%_
              (let ((_%val308219%_ _%consequent308201%_))
                (if (fixnum? _%val308219%_)
                    _%val308219%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val308219%_))
                      '#!void)))))
        (gxc#__flow-branch-consequent-set!
         _%$obj308214%_
         _%consequent308222%_))))
  (define gxc#__flow-branch-alternate-set!
    (lambda (_%$obj308175%_ _%alternate308176%_)
      (let* ((_%$obj308185%_ _%$obj308175%_)
             (_%alternate308190%_ _%alternate308176%_))
        (##unchecked-structure-set!
         _%$obj308185%_
         _%alternate308190%_
         '3
         '#f
         '#f))))
  (define gxc#flow-branch-alternate-set!
    (lambda (_%$obj308143%_ _%alternate308144%_)
      (let* ((_%$obj308157%_
              (let ((_%val308154%_ _%$obj308143%_))
                (if (##structure-direct-instance-of?
                     _%val308154%_
                     'gxc#flow-branch::t)
                    _%val308154%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-branch? val)
                         'value:
                         _%val308154%_))
                      '#!void))))
             (_%alternate308165%_
              (let ((_%val308162%_ _%alternate308144%_))
                (if (fixnum? _%val308162%_)
                    _%val308162%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val308162%_))
                      '#!void)))))
        (gxc#__flow-branch-alternate-set!
         _%$obj308157%_
         _%alternate308165%_))))
  (define gxc#__flow-branch-join-set!
    (lambda (_%$obj308118%_ _%join308119%_)
      (let* ((_%$obj308128%_ _%$obj308118%_) (_%join308133%_ _%join308119%_))
        (##unchecked-structure-set!
         _%$obj308128%_
         _%join308133%_
         '4
         '#f
         '#f))))
  (define gxc#flow-branch-join-set!
    (lambda (_%$obj308080%_ _%join308082%_)
      (let* ((_%$obj308095%_
              (let ((_%val308092%_ _%$obj308080%_))
                (if (##structure-direct-instance-of?
                     _%val308092%_
                     'gxc#flow-branch::t)
                    _%val308092%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-branch? val)
                         'value:
                         _%val308092%_))
                      '#!void))))
             (_%join308108%_
              (let ((_%val308100%_ _%join308082%_))
                (if (or (not _%val308100%_) (fixnum? _%val308100%_))
                    _%val308100%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val308100%_))
                      '#!void)))))
        (gxc#__flow-branch-join-set! _%$obj308095%_ _%join308108%_))))
  (define gxc#flow-abort::t
    (let ((__tmp308911 (list))
          (__tmp308910
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-abort::t
       'flow-abort
       __tmp308911
       '(resume)
       __tmp308910
       '#f)))
  (define gxc#flow-abort?
    (let () (##fast-call __make-class-predicate gxc#flow-abort::t)))
  (define gxc#flow-abort-resume
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-abort::t 'resume)))
  (define gxc#flow-abort-unchecked-resume-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-abort::t 'resume)))
  (define gxc#&flow-abort-resume
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-abort::t
       'resume)))
  (define gxc#&flow-abort-unchecked-resume-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-abort::t
       'resume)))
  (define gxc#__make-flow-abort
    (lambda (_%resume308059%_)
      (let ((_%resume308068%_ _%resume308059%_))
        (##structure gxc#flow-abort::t _%resume308068%_))))
  (define gxc#make-flow-abort
    (lambda (_%resume308030%_)
      (let ((_%resume308047%_
             (let ((_%val308039%_ _%resume308030%_))
               (if (or (not _%val308039%_) (fixnum? _%val308039%_))
                   _%val308039%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-flow
                        'contract:
                        '((lambda (val) (or (not val) (fixnum? val))) val)
                        'value:
                        _%val308039%_))
                     '#!void)))))
        (gxc#__make-flow-abort _%resume308047%_))))
  (define gxc#__flow-abort-resume-set!
    (lambda (_%$obj308005%_ _%resume308006%_)
      (let* ((_%$obj308015%_ _%$obj308005%_)
             (_%resume308020%_ _%resume308006%_))
        (##unchecked-structure-set!
         _%$obj308015%_
         _%resume308020%_
         '1
         '#f
         '#f))))
  (define gxc#flow-abort-resume-set!
    (lambda (_%$obj307967%_ _%resume307969%_)
      (let* ((_%$obj307982%_
              (let ((_%val307979%_ _%$obj307967%_))
                (if (##structure-direct-instance-of?
                     _%val307979%_
                     'gxc#flow-abort::t)
                    _%val307979%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-abort? val)
                         'value:
                         _%val307979%_))
                      '#!void))))
             (_%resume307995%_
              (let ((_%val307987%_ _%resume307969%_))
                (if (or (not _%val307987%_) (fixnum? _%val307987%_))
                    _%val307987%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val307987%_))
                      '#!void)))))
        (gxc#__flow-abort-resume-set! _%$obj307982%_ _%resume307995%_))))
  (define gxc#lower-flow-graph
    (lambda (_%stx307418%_)
      (letrec* ((_%blocks307421%_ '())
                (_%serial307425%_ '0)
                (_%block307426%_
                 (lambda (_%expression307934%_ _%exit307935%_ _%source307936%_)
                   (let ((_%id307938%_ _%serial307425%_))
                     (set! _%serial307425%_ (+ _%serial307425%_ '1))
                     (set! _%blocks307421%_
                           (cons (let* ((_%id307940%_ _%id307938%_)
                                        (_%expression307943%_
                                         _%expression307934%_)
                                        (_%exit307946%_ _%exit307935%_)
                                        (_%source307949%_ _%source307936%_)
                                        (_%id307956%_
                                         (let ((_%val307953%_ _%id307940%_))
                                           (if (fixnum? _%val307953%_)
                                               _%val307953%_
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (raise-contract-violation-error
                                                    '"contract violation"
                                                    'context:
                                                    'gerbil/compiler/optimize-flow
                                                    'contract:
                                                    '(fixnum? val)
                                                    'value:
                                                    _%val307953%_))
                                                 '#!void)))))
                                   (gxc#__make-flow-block
                                    _%id307956%_
                                    _%expression307943%_
                                    _%exit307946%_
                                    _%source307949%_))
                                 _%blocks307421%_))
                     _%id307938%_)))
                (_%__lower307428%_
                 (lambda (_%expr307511%_ _%next307512%_)
                   (let* ((_%next307521%_ _%next307512%_)
                          (_%__stx308731308732%_ _%expr307511%_)
                          (_%$%g307536307587%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx308731308732%_)))))
                     (let ((_%__kont308733308734%_
                            (lambda (_%$%g307538307877%_ _%$%g307539307878%_)
                              (let _%loop307894%_ ((_%rest307896%_
                                                    (reverse (cons _%$%g307539307878%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ((__tmp308914
                                  (lambda (_%$%g307923307926%_
                                           _%$%g307924307928%_)
                                    (cons _%$%g307923307926%_
                                          _%$%g307924307928%_))))
                             (##fast-call
                              foldr__0
                              __tmp308914
                              '()
                              _%$%g307538307877%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%next307897%_
                                                    _%next307521%_))
                                (if (null? _%rest307896%_)
                                    _%next307897%_
                                    (let ((__tmp308913 (cdr _%rest307896%_))
                                          (__tmp308912
                                           (let* ((_%expr307899%_
                                                   (car _%rest307896%_))
                                                  (_%next307902%_
                                                   _%next307897%_)
                                                  (_%next307914%_
                                                   (let ((_%val307906%_
                                                          _%next307902%_))
                                                     (if (or (not _%val307906%_)
                                                             (fixnum? _%val307906%_))
                                                         _%val307906%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (raise-contract-violation-error
                                                              '"contract violation"
                                                              'context:
                                                              'gerbil/compiler/optimize-flow
                                                              'contract:
                                                              '((lambda (val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (or (not val) (fixnum? val)))
                        val)
                      'value:
                      _%val307906%_))
                   '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%__lower307428%_
                                              _%expr307899%_
                                              _%next307914%_))))
                                      (declare (not safe))
                                      (_%loop307894%_
                                       __tmp308913
                                       __tmp308912))))))
                           (_%__kont308737308738%_
                            (lambda (_%$%g307555307720%_
                                     _%$%g307556307721%_
                                     _%$%g307557307722%_)
                              (let* ((_%K307762%_
                                      (let* ((_%expr307739%_
                                              _%$%g307556307721%_)
                                             (_%next307742%_ _%next307521%_)
                                             (_%next307754%_ _%next307742%_))
                                        (declare (not safe))
                                        (_%__lower307428%_
                                         _%expr307739%_
                                         _%next307754%_)))
                                     (_%E307787%_
                                      (let* ((_%expr307764%_
                                              _%$%g307555307720%_)
                                             (_%next307767%_ _%next307521%_)
                                             (_%next307779%_ _%next307767%_))
                                        (declare (not safe))
                                        (_%__lower307428%_
                                         _%expr307764%_
                                         _%next307779%_)))
                                     (__tmp308915
                                      (let* ((_%test307790%_
                                              _%$%g307557307722%_)
                                             (_%consequent307793%_ _%K307762%_)
                                             (_%alternate307796%_ _%E307787%_)
                                             (_%join307799%_ _%next307521%_)
                                             (_%consequent307806%_
                                              (let ((_%val307803%_
                                                     _%consequent307793%_))
                                                (if (fixnum? _%val307803%_)
                                                    _%val307803%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/compiler/optimize-flow
                                                         'contract:
                                                         '(fixnum? val)
                                                         'value:
                                                         _%val307803%_))
                                                      '#!void))))
                                             (_%alternate307819%_
                                              (let ((_%val307816%_
                                                     _%alternate307796%_))
                                                (if (fixnum? _%val307816%_)
                                                    _%val307816%_
                                                    (begin
                                                      (let ()
                                                        (declare (not safe))
                                                        (raise-contract-violation-error
                                                         '"contract violation"
                                                         'context:
                                                         'gerbil/compiler/optimize-flow
                                                         'contract:
                                                         '(fixnum? val)
                                                         'value:
                                                         _%val307816%_))
                                                      '#!void))))
                                             (_%join307830%_ _%join307799%_))
                                        (gxc#__make-flow-branch
                                         _%test307790%_
                                         _%consequent307806%_
                                         _%alternate307819%_
                                         _%join307830%_))))
                                (declare (not safe))
                                (_%block307426%_
                                 '#f
                                 __tmp308915
                                 _%expr307511%_))))
                           (_%__kont308739308740%_
                            (lambda (_%$%g307570307649%_)
                              (let ((__tmp308916
                                     (let* ((_%resume307664%_ _%next307521%_)
                                            (_%resume307676%_
                                             _%resume307664%_))
                                       (gxc#__make-flow-abort
                                        _%resume307676%_))))
                                (declare (not safe))
                                (_%block307426%_
                                 _%expr307511%_
                                 __tmp308916
                                 _%expr307511%_))))
                           (_%__kont308741308742%_
                            (lambda ()
                              (let ((__tmp308917
                                     (if _%next307521%_
                                         (let* ((_%target307594%_
                                                 _%next307521%_)
                                                (_%target307601%_
                                                 (let ((_%val307598%_
                                                        _%target307594%_))
                                                   _%val307598%_)))
                                           (gxc#__make-flow-next
                                            _%target307601%_))
                                         (##structure gxc#flow-return::t))))
                                (declare (not safe))
                                (_%block307426%_
                                 _%expr307511%_
                                 __tmp308917
                                 _%expr307511%_)))))
                       (let* ((_%__match308804308805%_
                               (lambda (_%$%e307571307617%_
                                        _%$%hd307572307620%_
                                        _%$%tl307573307622%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin-annotation
                                        _%$%hd307572307620%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl307573307622%_))
                                         (let ((_%$%e307574307625%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl307573307622%_))))
                                           (let ((_%$%tl307576307630%_
                                                  (##cdr _%$%e307574307625%_))
                                                 (_%$%hd307575307628%_
                                                  (##car _%$%e307574307625%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd307575307628%_))
                                                 (let ((_%$%e307577307633%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd307575307628%_))))
                                                   (let ((_%$%tl307579307638%_
                                                          (##cdr _%$%e307577307633%_))
                                                         (_%$%hd307578307636%_
                                                          (##car _%$%e307577307633%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd307578307636%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '@abort
                                                                _%$%hd307578307636%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl307579307638%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl307576307630%_))
                             (let ((_%$%e307580307641%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl307576307630%_))))
                               (let ((_%$%tl307582307646%_
                                      (##cdr _%$%e307580307641%_))
                                     (_%$%hd307581307644%_
                                      (##car _%$%e307580307641%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl307582307646%_))
                                     (_%__kont308739308740%_
                                      _%$%hd307581307644%_)
                                     (_%__kont308741308742%_))))
                             (_%__kont308741308742%_))
                         (_%__kont308741308742%_))
                     (_%__kont308741308742%_))
                 (_%__kont308741308742%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont308741308742%_))))
                                         (_%__kont308741308742%_))
                                     (_%__kont308741308742%_))))
                              (_%__match308774308775%_
                               (lambda (_%$%e307558307688%_
                                        _%$%hd307559307691%_
                                        _%$%tl307560307693%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#if
                                        _%$%hd307559307691%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl307560307693%_))
                                         (let ((_%$%e307561307696%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl307560307693%_))))
                                           (let ((_%$%tl307563307701%_
                                                  (##cdr _%$%e307561307696%_))
                                                 (_%$%hd307562307699%_
                                                  (##car _%$%e307561307696%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl307563307701%_))
                                                 (let ((_%$%e307564307704%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl307563307701%_))))
                                                   (let ((_%$%tl307566307709%_
                                                          (##cdr _%$%e307564307704%_))
                                                         (_%$%hd307565307707%_
                                                          (##car _%$%e307564307704%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl307566307709%_))
                                                         (let ((_%$%e307567307712%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl307566307709%_))))
                   (let ((_%$%tl307569307717%_ (##cdr _%$%e307567307712%_))
                         (_%$%hd307568307715%_ (##car _%$%e307567307712%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl307569307717%_))
                         (_%__kont308737308738%_
                          _%$%hd307568307715%_
                          _%$%hd307565307707%_
                          _%$%hd307562307699%_)
                         (_%__kont308741308742%_))))
                 (_%__kont308741308742%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont308741308742%_))))
                                         (_%__kont308741308742%_))
                                     (_%__match308804308805%_
                                      _%$%e307558307688%_
                                      _%$%hd307559307691%_
                                      _%$%tl307560307693%_))))
                              (_%__match308766308767%_
                               (lambda (_%$%e307540307839%_
                                        _%$%hd307541307842%_
                                        _%$%tl307542307844%_
                                        _%$%e307543307847%_
                                        _%$%hd307544307850%_
                                        _%$%tl307545307852%_
                                        _%__splice308735308736%_
                                        _%$%target307546307855%_
                                        _%$%tl307548307857%_)
                                 (letrec ((_%$%loop307549307860%_
                                           (lambda (_%$%hd307547307863%_
                                                    _%$%rest307553307865%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd307547307863%_))
                                                 (let ((_%$%e307550307867%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd307547307863%_))))
                                                   (let ((_%$%lp-tl307552307872%_
                                                          (##cdr _%$%e307550307867%_))
                                                         (_%$%lp-hd307551307870%_
                                                          (##car _%$%e307550307867%_)))
                                                     (let ((__tmp308918
                                                            (cons _%$%lp-hd307551307870%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%rest307553307865%_)))
               (declare (not safe))
               (_%$%loop307549307860%_ _%$%lp-tl307552307872%_ __tmp308918))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rest307554307875%_
                                                        (reverse _%$%rest307553307865%_)))
                                                   (_%__kont308733308734%_
                                                    _%$%rest307554307875%_
                                                    _%$%hd307544307850%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop307549307860%_
                                      _%$%target307546307855%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx308731308732%_))
                             (let ((_%$%e307540307839%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx308731308732%_))))
                               (let ((_%$%tl307542307844%_
                                      (##cdr _%$%e307540307839%_))
                                     (_%$%hd307541307842%_
                                      (##car _%$%e307540307839%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd307541307842%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#begin
                                            _%$%hd307541307842%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl307542307844%_))
                                             (let ((_%$%e307543307847%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl307542307844%_))))
                                               (let ((_%$%tl307545307852%_
                                                      (##cdr _%$%e307543307847%_))
                                                     (_%$%hd307544307850%_
                                                      (##car _%$%e307543307847%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl307545307852%_))
                                                     (let ((_%__splice308735308736%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice->vector
                                                               _%$%tl307545307852%_
                                                               '0))))
                                                       (let ((_%$%tl307548307857%_
                                                              (##vector-ref
                                                               _%__splice308735308736%_
                                                               '1))
                                                             (_%$%target307546307855%_
                                                              (##vector-ref
                                                               _%__splice308735308736%_
                                                               '0)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl307548307857%_))
                                                             (_%__match308766308767%_
                                                              _%$%e307540307839%_
                                                              _%$%hd307541307842%_
                                                              _%$%tl307542307844%_
                                                              _%$%e307543307847%_
                                                              _%$%hd307544307850%_
                                                              _%$%tl307545307852%_
                                                              _%__splice308735308736%_
                                                              _%$%target307546307855%_
                                                              _%$%tl307548307857%_)
                                                             (_%__kont308741308742%_))))
                                                     (_%__kont308741308742%_))))
                                             (_%__kont308741308742%_))
                                         (_%__match308774308775%_
                                          _%$%e307540307839%_
                                          _%$%hd307541307842%_
                                          _%$%tl307542307844%_))
                                     (_%__kont308741308742%_))))
                             (_%__kont308741308742%_)))))))
                (_%lower307429%_
                 (lambda (_%expr307481%_ _%next307482%_)
                   (let ((_%next307499%_
                          (let ((_%val307491%_ _%next307482%_))
                            (if (or (not _%val307491%_)
                                    (fixnum? _%val307491%_))
                                _%val307491%_
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (raise-contract-violation-error
                                     '"contract violation"
                                     'context:
                                     '"\"gerbil/compiler/optimize-flow.ss\"@35.21-35.25"
                                     'contract:
                                     '((lambda (val)
                                         (or (not val) (fixnum? val)))
                                       val)
                                     'value:
                                     _%val307491%_))
                                  '#!void)))))
                     (declare (not safe))
                     (_%__lower307428%_ _%expr307481%_ _%next307499%_)))))
        (let* ((_%entry307453%_
                (let* ((_%expr307431%_ _%stx307418%_)
                       (_%next307434%_ '#f)
                       (_%next307446%_ _%next307434%_))
                  (declare (not safe))
                  (_%__lower307428%_ _%expr307431%_ _%next307446%_)))
               (_%entry307455%_ _%entry307453%_)
               (_%blocks307458%_ (reverse! _%blocks307421%_))
               (_%entry307465%_
                (let ((_%val307462%_ _%entry307455%_))
                  (if (fixnum? _%val307462%_)
                      _%val307462%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           'gerbil/compiler/optimize-flow
                           'contract:
                           '(fixnum? val)
                           'value:
                           _%val307462%_))
                        '#!void))))
               (_%blocks307477%_ _%blocks307458%_))
          (gxc#__make-flow-graph _%entry307465%_ _%blocks307477%_)))))
  (define gxc#__flow-block-normal-successors
    (lambda (_%block307328%_)
      (let ((_%val307408%_
             (let* ((_%block307337%_ _%block307328%_)
                    (_%exit307349%_
                     (##unchecked-structure-ref _%block307337%_ '3 '#f '#f)))
               (if (##structure-direct-instance-of?
                    _%exit307349%_
                    'gxc#flow-next::t)
                   (let ((_%exit307355%_
                          (let ((_%val307352%_ _%exit307349%_))
                            _%val307352%_)))
                     (list (##unchecked-structure-ref
                            _%exit307355%_
                            '1
                            '#f
                            '#f)))
                   (if (##structure-direct-instance-of?
                        _%exit307349%_
                        'gxc#flow-branch::t)
                       (let ((_%exit307365%_
                              (let ((_%val307362%_ _%exit307349%_))
                                _%val307362%_)))
                         (list (##unchecked-structure-ref
                                _%exit307365%_
                                '2
                                '#f
                                '#f)
                               (##unchecked-structure-ref
                                _%exit307365%_
                                '3
                                '#f
                                '#f)))
                       (if (or (##structure-direct-instance-of?
                                _%exit307349%_
                                'gxc#flow-return::t)
                               (##structure-direct-instance-of?
                                _%exit307349%_
                                'gxc#flow-abort::t))
                           '()
                           (let* ((_%where307374%_
                                   '"\"gerbil/compiler/optimize-flow.ss\"@60.17-60.45")
                                  (_%origin307377%_
                                   'flow-block-normal-successors)
                                  (_%message307380%_ '"invalid flow exit")
                                  (_%irritants307383%_
                                   (cons _%exit307349%_ '()))
                                  (_%message307390%_
                                   (let ((_%val307387%_ _%message307380%_))
                                     _%val307387%_))
                                  (_%irritants307404%_ _%irritants307383%_))
                             (##fast-call
                              gxc#__raise-compiler-bug
                              _%where307374%_
                              _%origin307377%_
                              _%message307390%_
                              _%irritants307404%_))))))))
        (if (let () (##fast-call list-of?__1 true _%val307408%_))
            _%val307408%_
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/optimize-flow
                 'contract:
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 'value:
                 _%val307408%_))
              '#!void)))))
  (define gxc#flow-block-normal-successors
    (lambda (_%block307299%_)
      (let ((_%block307311%_
             (let ((_%val307308%_ _%block307299%_))
               (if (##structure-direct-instance-of?
                    _%val307308%_
                    'gxc#flow-block::t)
                   _%val307308%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@52.37-52.42"
                        'contract:
                        '(flow-block? val)
                        'value:
                        _%val307308%_))
                     '#!void)))))
        (gxc#__flow-block-normal-successors _%block307311%_))))
  (define gxc#__flow-graph->syntax
    (lambda (_%graph306087%_)
      (let ((_%graph306096%_ _%graph306087%_))
        (let ((_%blocks306108%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen306109%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup306115%_
                    (lambda (_%id307206%_)
                      (let* ((_%id307215%_ _%id307206%_)
                             (_%val307296%_
                              (let ((_%$e307259%_
                                     (let* ((_%h307233%_ _%blocks306108%_)
                                            (_%key307236%_ _%id307215%_)
                                            (_%key307257%_
                                             (let ((_%owner307249%_
                                                    _%h307233%_)
                                                   (_%candidate307251%_
                                                    _%key307236%_))
                                               _%candidate307251%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h307233%_
                                        _%key307257%_))))
                                (if _%$e307259%_
                                    _%$e307259%_
                                    (let* ((_%where307262%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@70.40-70.46")
                                           (_%origin307265%_ 'lookup)
                                           (_%message307268%_
                                            '"missing flow block")
                                           (_%irritants307271%_
                                            (cons _%id307215%_ '()))
                                           (_%message307278%_
                                            (let ((_%val307275%_
                                                   _%message307268%_))
                                              _%val307275%_))
                                           (_%irritants307292%_
                                            _%irritants307271%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where307262%_
                                       _%origin307265%_
                                       _%message307278%_
                                       _%irritants307292%_))))))
                        (if (##structure-direct-instance-of?
                             _%val307296%_
                             'gxc#flow-block::t)
                            _%val307296%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@70.10-70.72"
                                 'contract:
                                 '(flow-block? val)
                                 'value:
                                 _%val307296%_))
                              '#!void)))))
                   (_%lookup306116%_
                    (lambda (_%id307182%_)
                      (let ((_%id307194%_
                             (let ((_%val307191%_ _%id307182%_))
                               (if (fixnum? _%val307191%_)
                                   _%val307191%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@69.19-69.21"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val307191%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup306115%_ _%id307194%_))))
                   (_%wrap306117%_
                    (lambda (_%form307179%_ _%source307180%_)
                      (let ()
                        (##fast-call
                         gxc#xform-wrap-source
                         _%form307179%_
                         _%source307180%_))))
                   (_%__sequence306119%_
                    (lambda (_%expression307123%_
                             _%next307124%_
                             _%stop307125%_
                             _%source307126%_)
                      (let* ((_%next307135%_ _%next307124%_)
                             (_%stop307140%_ _%stop307125%_))
                        (if (eqv? _%next307135%_ _%stop307140%_)
                            _%expression307123%_
                            (let ((__tmp308919
                                   (cons '%#begin
                                         (cons _%expression307123%_
                                               (cons (let* ((_%id307150%_
                                                             _%next307135%_)
                                                            (_%stop307153%_
                                                             _%stop307140%_)
                                                            (_%id307160%_
                                                             (let ((_%val307157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%id307150%_))
                       (if (fixnum? _%val307157%_)
                           _%val307157%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/compiler/optimize-flow
                                'contract:
                                '(fixnum? val)
                                'value:
                                _%val307157%_))
                             '#!void))))
                    (_%stop307175%_ _%stop307153%_))
               (declare (not safe))
               (_%__region306122%_ _%id307160%_ _%stop307175%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))))
                              (##fast-call
                               gxc#xform-wrap-source
                               __tmp308919
                               _%source307126%_))))))
                   (_%sequence306120%_
                    (lambda (_%expression307080%_
                             _%next307081%_
                             _%stop307082%_
                             _%source307083%_)
                      (let* ((_%next307100%_
                              (let ((_%val307092%_ _%next307081%_))
                                (if (or (not _%val307092%_)
                                        (fixnum? _%val307092%_))
                                    _%val307092%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@72.32-72.36"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val307092%_))
                                      '#!void))))
                             (_%stop307113%_
                              (let ((_%val307105%_ _%stop307082%_))
                                (if (or (not _%val307105%_)
                                        (fixnum? _%val307105%_))
                                    _%val307105%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@72.50-72.54"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val307105%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__sequence306119%_
                         _%expression307080%_
                         _%next307100%_
                         _%stop307113%_
                         _%source307083%_))))
                   (_%__region306122%_
                    (lambda (_%id306429%_ _%stop306430%_)
                      (let* ((_%id306439%_ _%id306429%_)
                             (_%stop306444%_ _%stop306430%_))
                        (if (eqv? _%id306439%_ _%stop306444%_)
                            (let* ((_%where306454%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@78.14-78.20")
                                   (_%origin306457%_ 'region)
                                   (_%message306460%_ '"empty flow region")
                                   (_%irritants306463%_
                                    (cons _%id306439%_ '()))
                                   (_%message306470%_
                                    (let ((_%val306467%_ _%message306460%_))
                                      _%val306467%_))
                                   (_%irritants306484%_ _%irritants306463%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where306454%_
                               _%origin306457%_
                               _%message306470%_
                               _%irritants306484%_))
                            '#!void)
                        (let* ((_%block306501%_
                                (let* ((_%id306488%_ _%id306439%_)
                                       (_%id306495%_
                                        (let ((_%val306492%_ _%id306488%_))
                                          _%val306492%_)))
                                  (declare (not safe))
                                  (_%__lookup306115%_ _%id306495%_)))
                               (_%block306506%_
                                (let ((_%val306503%_ _%block306501%_))
                                  _%val306503%_)))
                          (let ((_%expression306510%_
                                 (##unchecked-structure-ref
                                  _%block306506%_
                                  '2
                                  '#f
                                  '#f))
                                (_%exit306511%_
                                 (##unchecked-structure-ref
                                  _%block306506%_
                                  '3
                                  '#f
                                  '#f))
                                (_%source306512%_
                                 (##unchecked-structure-ref
                                  _%block306506%_
                                  '4
                                  '#f
                                  '#f)))
                            (if (let* ((_%h306520%_ _%seen306109%_)
                                       (_%key306523%_ _%id306439%_)
                                       (_%key306544%_
                                        (let ((_%owner306536%_ _%h306520%_)
                                              (_%candidate306538%_
                                               _%key306523%_))
                                          _%candidate306538%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h306520%_
                                   _%key306544%_))
                                (let* ((_%where306546%_
                                        '"\"gerbil/compiler/optimize-flow.ss\"@82.18-82.24")
                                       (_%origin306549%_ 'region)
                                       (_%message306552%_
                                        '"cyclic or shared flow region")
                                       (_%irritants306555%_
                                        (cons _%id306439%_ '()))
                                       (_%message306562%_
                                        (let ((_%val306559%_
                                               _%message306552%_))
                                          _%val306559%_))
                                       (_%irritants306575%_
                                        _%irritants306555%_))
                                  (##fast-call
                                   gxc#__raise-compiler-bug
                                   _%where306546%_
                                   _%origin306549%_
                                   _%message306562%_
                                   _%irritants306575%_))
                                '#!void)
                            (let* ((_%h306584%_ _%seen306109%_)
                                   (_%key306587%_ _%id306439%_)
                                   (_%value306590%_ '#t)
                                   (_%key306612%_
                                    (let ((_%owner306604%_ _%h306584%_)
                                          (_%candidate306606%_ _%key306587%_))
                                      _%candidate306606%_))
                                   (_%value306622%_
                                    (let ((_%owner306614%_ _%h306584%_)
                                          (_%candidate306616%_
                                           _%value306590%_))
                                      _%candidate306616%_)))
                              (##fast-call
                               __hash-put!
                               _%h306584%_
                               _%key306612%_
                               _%value306622%_))
                            (if (##structure-direct-instance-of?
                                 _%exit306511%_
                                 'gxc#flow-branch::t)
                                (let ()
                                  (if _%expression306510%_
                                      (let* ((_%where306625%_
                                              '"\"gerbil/compiler/optimize-flow.ss\"@86.35-86.41")
                                             (_%origin306628%_ 'region)
                                             (_%message306631%_
                                              '"branch block has an expression")
                                             (_%irritants306634%_
                                              (cons _%id306439%_ '()))
                                             (_%message306641%_
                                              (let ((_%val306638%_
                                                     _%message306631%_))
                                                _%val306638%_))
                                             (_%irritants306655%_
                                              _%irritants306634%_))
                                        (##fast-call
                                         gxc#__raise-compiler-bug
                                         _%where306625%_
                                         _%origin306628%_
                                         _%message306641%_
                                         _%irritants306655%_))
                                      '#!void)
                                  (let* ((_%exit306662%_
                                          (let ((_%val306659%_ _%exit306511%_))
                                            _%val306659%_))
                                         (_%join306665%_
                                          (##unchecked-structure-ref
                                           _%exit306662%_
                                           '4
                                           '#f
                                           '#f))
                                         (_%K306696%_
                                          (let* ((_%id306668%_
                                                  (##unchecked-structure-ref
                                                   _%exit306662%_
                                                   '2
                                                   '#f
                                                   '#f))
                                                 (_%stop306671%_
                                                  _%join306665%_)
                                                 (_%id306678%_
                                                  (let ((_%val306675%_
                                                         _%id306668%_))
                                                    _%val306675%_))
                                                 (_%stop306692%_
                                                  _%stop306671%_))
                                            (declare (not safe))
                                            (_%__region306122%_
                                             _%id306678%_
                                             _%stop306692%_)))
                                         (_%E306727%_
                                          (let* ((_%id306698%_
                                                  (##unchecked-structure-ref
                                                   _%exit306662%_
                                                   '3
                                                   '#f
                                                   '#f))
                                                 (_%stop306701%_
                                                  _%join306665%_)
                                                 (_%id306708%_
                                                  (let ((_%val306705%_
                                                         _%id306698%_))
                                                    _%val306705%_))
                                                 (_%stop306723%_
                                                  _%stop306701%_))
                                            (declare (not safe))
                                            (_%__region306122%_
                                             _%id306708%_
                                             _%stop306723%_)))
                                         (_%branch306729%_
                                          (let ((__tmp308920
                                                 (cons '%#if
                                                       (cons (##unchecked-structure-ref
                                                              _%exit306662%_
                                                              '1
                                                              '#f
                                                              '#f)
                                                             (cons _%K306696%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%E306727%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp308920
                                             _%source306512%_)))
                                         (_%expression306732%_
                                          _%branch306729%_)
                                         (_%next306735%_ _%join306665%_)
                                         (_%stop306738%_ _%stop306444%_)
                                         (_%source306741%_ _%source306512%_)
                                         (_%next306753%_ _%next306735%_)
                                         (_%stop306772%_ _%stop306738%_))
                                    (declare (not safe))
                                    (_%__sequence306119%_
                                     _%expression306732%_
                                     _%next306753%_
                                     _%stop306772%_
                                     _%source306741%_)))
                                (let ()
                                  (if _%expression306510%_
                                      '#!void
                                      (let* ((_%where306777%_
                                              '"\"gerbil/compiler/optimize-flow.ss\"@94.37-94.43")
                                             (_%origin306780%_ 'region)
                                             (_%message306783%_
                                              '"flow block has no expression")
                                             (_%irritants306786%_
                                              (cons _%id306439%_ '()))
                                             (_%message306793%_
                                              (let ((_%val306790%_
                                                     _%message306783%_))
                                                _%val306790%_))
                                             (_%irritants306807%_
                                              _%irritants306786%_))
                                        (##fast-call
                                         gxc#__raise-compiler-bug
                                         _%where306777%_
                                         _%origin306780%_
                                         _%message306793%_
                                         _%irritants306807%_)))
                                  (if (##structure-direct-instance-of?
                                       _%exit306511%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (if _%stop306444%_
                                            (let* ((_%where306812%_
                                                    '"\"gerbil/compiler/optimize-flow.ss\"@97.31-97.37")
                                                   (_%origin306815%_ 'region)
                                                   (_%message306818%_
                                                    '"return before flow join")
                                                   (_%irritants306821%_
                                                    (cons _%id306439%_
                                                          (cons _%stop306444%_
                                                                '())))
                                                   (_%message306828%_
                                                    (let ((_%val306825%_
                                                           _%message306818%_))
                                                      _%val306825%_))
                                                   (_%irritants306842%_
                                                    _%irritants306821%_))
                                              (##fast-call
                                               gxc#__raise-compiler-bug
                                               _%where306812%_
                                               _%origin306815%_
                                               _%message306828%_
                                               _%irritants306842%_))
                                            '#!void)
                                        _%expression306510%_)
                                      (if (##structure-direct-instance-of?
                                           _%exit306511%_
                                           'gxc#flow-next::t)
                                          (let* ((_%exit306850%_
                                                  (let ((_%val306847%_
                                                         _%exit306511%_))
                                                    _%val306847%_))
                                                 (_%expression306854%_
                                                  _%expression306510%_)
                                                 (_%next306857%_
                                                  (##unchecked-structure-ref
                                                   _%exit306850%_
                                                   '1
                                                   '#f
                                                   '#f))
                                                 (_%stop306860%_
                                                  _%stop306444%_)
                                                 (_%source306863%_
                                                  _%source306512%_)
                                                 (_%next306875%_
                                                  _%next306857%_)
                                                 (_%stop306891%_
                                                  _%stop306860%_))
                                            (declare (not safe))
                                            (_%__sequence306119%_
                                             _%expression306854%_
                                             _%next306875%_
                                             _%stop306891%_
                                             _%source306863%_))
                                          (if (##structure-direct-instance-of?
                                               _%exit306511%_
                                               'gxc#flow-abort::t)
                                              (let ()
                                                (if (let* ((_%__stx308835308836%_
                                                            _%expression306510%_)
                                                           (_%$%g306897306915%_
                                                            (lambda ()
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%__stx308835308836%_)))))
              (let ((_%__kont308837308838%_ (lambda () '#t))
                    (_%__kont308839308840%_ (lambda () '#f)))
                (if (let () (##fast-call gx#stx-pair? _%__stx308835308836%_))
                    (let ((_%$%e306899306927%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx308835308836%_))))
                      (let ((_%$%tl306901306932%_ (##cdr _%$%e306899306927%_))
                            (_%$%hd306900306930%_ (##car _%$%e306899306927%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd306900306930%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#begin-annotation
                                   _%$%hd306900306930%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl306901306932%_))
                                    (let ((_%$%e306902306935%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl306901306932%_))))
                                      (let ((_%$%tl306904306940%_
                                             (##cdr _%$%e306902306935%_))
                                            (_%$%hd306903306938%_
                                             (##car _%$%e306902306935%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd306903306938%_))
                                            (let ((_%$%e306905306943%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd306903306938%_))))
                                              (let ((_%$%tl306907306948%_
                                                     (##cdr _%$%e306905306943%_))
                                                    (_%$%hd306906306946%_
                                                     (##car _%$%e306905306943%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd306906306946%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@abort
                                                           _%$%hd306906306946%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl306907306948%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl306904306940%_))
                        (let ((_%$%e306908306951%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl306904306940%_))))
                          (let ((_%$%tl306910306956%_
                                 (##cdr _%$%e306908306951%_))
                                (_%$%hd306909306954%_
                                 (##car _%$%e306908306951%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl306910306956%_))
                                (_%__kont308837308838%_)
                                (_%__kont308839308840%_))))
                        (_%__kont308839308840%_))
                    (_%__kont308839308840%_))
                (_%__kont308839308840%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont308839308840%_))))
                                            (_%__kont308839308840%_))))
                                    (_%__kont308839308840%_))
                                (_%__kont308839308840%_))
                            (_%__kont308839308840%_))))
                    (_%__kont308839308840%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void
                                                    (let* ((_%where306964%_
                                                            '"\"gerbil/compiler/optimize-flow.ss\"@106.22-106.28")
                                                           (_%origin306967%_
                                                            'region)
                                                           (_%message306970%_
                                                            '"flow abort lacks nonreturn evidence")
                                                           (_%irritants306973%_
                                                            (cons _%id306439%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
                   (_%message306980%_
                    (let ((_%val306977%_ _%message306970%_)) _%val306977%_))
                   (_%irritants306994%_ _%irritants306973%_))
              (##fast-call
               gxc#__raise-compiler-bug
               _%where306964%_
               _%origin306967%_
               _%message306980%_
               _%irritants306994%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let* ((_%exit307001%_
                                                        (let ((_%val306998%_
                                                               _%exit306511%_))
                                                          _%val306998%_))
                                                       (_%expression307004%_
                                                        _%expression306510%_)
                                                       (_%next307007%_
                                                        (##unchecked-structure-ref
                                                         _%exit307001%_
                                                         '1
                                                         '#f
                                                         '#f))
                                                       (_%stop307010%_
                                                        _%stop306444%_)
                                                       (_%source307013%_
                                                        _%source306512%_)
                                                       (_%next307025%_
                                                        _%next307007%_)
                                                       (_%stop307041%_
                                                        _%stop307010%_))
                                                  (declare (not safe))
                                                  (_%__sequence306119%_
                                                   _%expression307004%_
                                                   _%next307025%_
                                                   _%stop307041%_
                                                   _%source307013%_)))
                                              (let* ((_%where307046%_
                                                      '"\"gerbil/compiler/optimize-flow.ss\"@109.25-109.31")
                                                     (_%origin307049%_ 'region)
                                                     (_%message307052%_
                                                      '"invalid flow exit")
                                                     (_%irritants307055%_
                                                      (cons _%exit306511%_
                                                            '()))
                                                     (_%message307062%_
                                                      (let ((_%val307059%_
                                                             _%message307052%_))
                                                        _%val307059%_))
                                                     (_%irritants307076%_
                                                      _%irritants307055%_))
                                                (##fast-call
                                                 gxc#__raise-compiler-bug
                                                 _%where307046%_
                                                 _%origin307049%_
                                                 _%message307062%_
                                                 _%irritants307076%_))))))))))))
                   (_%region306123%_
                    (lambda (_%id306393%_ _%stop306394%_)
                      (let* ((_%id306406%_
                              (let ((_%val306403%_ _%id306393%_))
                                (if (fixnum? _%val306403%_)
                                    _%val306403%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@76.19-76.21"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val306403%_))
                                      '#!void))))
                             (_%stop306419%_
                              (let ((_%val306411%_ _%stop306394%_))
                                (if (or (not _%val306411%_)
                                        (fixnum? _%val306411%_))
                                    _%val306411%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@76.34-76.38"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val306411%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__region306122%_ _%id306406%_ _%stop306419%_)))))
            (for-each
             (lambda (_%block306125%_)
               (let* ((_%block306137%_
                       (let ((_%val306134%_ _%block306125%_))
                         (if (##structure-direct-instance-of?
                              _%val306134%_
                              'gxc#flow-block::t)
                             _%val306134%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  '"\"gerbil/compiler/optimize-flow.ss\"@111.17-111.22"
                                  'contract:
                                  '(flow-block? val)
                                  'value:
                                  _%val306134%_))
                               '#!void))))
                      (_%id306149%_
                       (##unchecked-structure-ref _%block306137%_ '1 '#f '#f)))
                 (if (##fx< _%id306149%_ '0)
                     (let* ((_%where306153%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@113.31-113.49")
                            (_%origin306156%_ 'flow-graph->syntax)
                            (_%message306159%_ '"invalid flow block id")
                            (_%irritants306162%_ (cons _%id306149%_ '()))
                            (_%message306169%_
                             (let ((_%val306166%_ _%message306159%_))
                               _%val306166%_))
                            (_%irritants306182%_ _%irritants306162%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where306153%_
                        _%origin306156%_
                        _%message306169%_
                        _%irritants306182%_))
                     '#!void)
                 (if (let* ((_%h306191%_ _%blocks306108%_)
                            (_%key306194%_ _%id306149%_)
                            (_%key306215%_
                             (let ((_%owner306207%_ _%h306191%_)
                                   (_%candidate306209%_ _%key306194%_))
                               _%candidate306209%_)))
                       (##fast-call __hash-get _%h306191%_ _%key306215%_))
                     (let* ((_%where306217%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@114.43-114.61")
                            (_%origin306220%_ 'flow-graph->syntax)
                            (_%message306223%_ '"duplicate flow block")
                            (_%irritants306226%_ (cons _%id306149%_ '()))
                            (_%message306233%_
                             (let ((_%val306230%_ _%message306223%_))
                               _%val306230%_))
                            (_%irritants306246%_ _%irritants306226%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where306217%_
                        _%origin306220%_
                        _%message306233%_
                        _%irritants306246%_))
                     '#!void)
                 (let* ((_%h306255%_ _%blocks306108%_)
                        (_%key306258%_ _%id306149%_)
                        (_%value306261%_ _%block306137%_)
                        (_%key306283%_
                         (let ((_%owner306275%_ _%h306255%_)
                               (_%candidate306277%_ _%key306258%_))
                           _%candidate306277%_))
                        (_%value306293%_
                         (let ((_%owner306285%_ _%h306255%_)
                               (_%candidate306287%_ _%value306261%_))
                           _%candidate306287%_)))
                   (##fast-call
                    __hash-put!
                    _%h306255%_
                    _%key306283%_
                    _%value306293%_))))
             (##unchecked-structure-ref _%graph306096%_ '2 '#f '#f))
            (let ((_%result306323%_
                   (let* ((_%id306295%_
                           (##unchecked-structure-ref
                            _%graph306096%_
                            '1
                            '#f
                            '#f))
                          (_%stop306298%_ '#f)
                          (_%id306305%_
                           (let ((_%val306302%_ _%id306295%_)) _%val306302%_))
                          (_%stop306319%_ _%stop306298%_))
                     (declare (not safe))
                     (_%__region306122%_ _%id306305%_ _%stop306319%_))))
              (if (##fx= (let ((_%h306331%_ _%seen306109%_))
                           (##fast-call __hash-length _%h306331%_))
                         (let ((_%h306348%_ _%blocks306108%_))
                           (##fast-call __hash-length _%h306348%_)))
                  '#!void
                  (let* ((_%where306360%_
                          '"\"gerbil/compiler/optimize-flow.ss\"@119.14-119.32")
                         (_%origin306363%_ 'flow-graph->syntax)
                         (_%message306366%_ '"orphan flow blocks")
                         (_%irritants306369%_ (cons _%graph306096%_ '()))
                         (_%message306376%_
                          (let ((_%val306373%_ _%message306366%_))
                            _%val306373%_))
                         (_%irritants306389%_ _%irritants306369%_))
                    (##fast-call
                     gxc#__raise-compiler-bug
                     _%where306360%_
                     _%origin306363%_
                     _%message306376%_
                     _%irritants306389%_)))
              _%result306323%_))))))
  (define gxc#flow-graph->syntax
    (lambda (_%graph306063%_)
      (let ((_%graph306075%_
             (let ((_%val306072%_ _%graph306063%_))
               (if (##structure-direct-instance-of?
                    _%val306072%_
                    'gxc#flow-graph::t)
                   _%val306072%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@67.27-67.32"
                        'contract:
                        '(flow-graph? val)
                        'value:
                        _%val306072%_))
                     '#!void)))))
        (gxc#__flow-graph->syntax _%graph306075%_))))
  (define gxc#__verify-flow-graph
    (lambda (_%graph306028%_)
      (let ((_%graph306037%_ _%graph306028%_))
        (let* ((_%graph306049%_ _%graph306037%_)
               (_%graph306056%_
                (let ((_%val306053%_ _%graph306049%_)) _%val306053%_)))
          (gxc#__flow-graph->syntax _%graph306056%_))
        '#t)))
  (define gxc#verify-flow-graph
    (lambda (_%graph306004%_)
      (let ((_%graph306016%_
             (let ((_%val306013%_ _%graph306004%_))
               (if (##structure-direct-instance-of?
                    _%val306013%_
                    'gxc#flow-graph::t)
                   _%val306013%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@122.26-122.31"
                        'contract:
                        '(flow-graph? val)
                        'value:
                        _%val306013%_))
                     '#!void)))))
        (gxc#__verify-flow-graph _%graph306016%_))))
  (define gxc#flow-value::t
    (let ((__tmp308922 (list)) (__tmp308921 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#flow-value::t
       'flow-value
       __tmp308922
       '(id)
       __tmp308921
       '#f)))
  (define gxc#flow-value?
    (let () (##fast-call __make-class-predicate gxc#flow-value::t)))
  (define gxc#flow-value-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-value::t 'id)))
  (define gxc#flow-value-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-value::t 'id)))
  (define gxc#&flow-value-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value::t
       'id)))
  (define gxc#&flow-value-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#flow-value::t 'id)))
  (define gxc#__make-flow-value
    (lambda (_%id305983%_)
      (let ((_%id305992%_ _%id305983%_))
        (##structure gxc#flow-value::t _%id305992%_))))
  (define gxc#make-flow-value
    (lambda (_%id305959%_)
      (let ((_%id305971%_
             (let ((_%val305968%_ _%id305959%_))
               (if (fixnum? _%val305968%_)
                   _%val305968%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-flow
                        'contract:
                        '(fixnum? val)
                        'value:
                        _%val305968%_))
                     '#!void)))))
        (gxc#__make-flow-value _%id305971%_))))
  (define gxc#__flow-value-id-set!
    (lambda (_%$obj305934%_ _%id305935%_)
      (let* ((_%$obj305944%_ _%$obj305934%_) (_%id305949%_ _%id305935%_))
        (##unchecked-structure-set! _%$obj305944%_ _%id305949%_ '1 '#f '#f))))
  (define gxc#flow-value-id-set!
    (lambda (_%$obj305901%_ _%id305903%_)
      (let* ((_%$obj305916%_
              (let ((_%val305913%_ _%$obj305901%_))
                (if (##structure-instance-of? _%val305913%_ 'gxc#flow-value::t)
                    _%val305913%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value? val)
                         'value:
                         _%val305913%_))
                      '#!void))))
             (_%id305924%_
              (let ((_%val305921%_ _%id305903%_))
                (if (fixnum? _%val305921%_)
                    _%val305921%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305921%_))
                      '#!void)))))
        (gxc#__flow-value-id-set! _%$obj305916%_ _%id305924%_))))
  (define gxc#flow-bundle::t
    (let ((__tmp308924 (list gxc#flow-value::t))
          (__tmp308923
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-bundle::t
       'flow-bundle
       __tmp308924
       '(block)
       __tmp308923
       '#f)))
  (define gxc#flow-bundle?
    (let () (##fast-call __make-class-predicate gxc#flow-bundle::t)))
  (define gxc#flow-bundle-block
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-bundle::t 'block)))
  (define gxc#flow-bundle-id
    (let () (##fast-call __make-class-slot-accessor gxc#flow-bundle::t 'id)))
  (define gxc#flow-bundle-unchecked-block-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-bundle::t 'block)))
  (define gxc#flow-bundle-unchecked-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-bundle::t 'id)))
  (define gxc#&flow-bundle-block
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-bundle::t
       'block)))
  (define gxc#&flow-bundle-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-bundle::t
       'id)))
  (define gxc#&flow-bundle-unchecked-block-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-bundle::t
       'block)))
  (define gxc#&flow-bundle-unchecked-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-bundle::t
       'id)))
  (define gxc#__make-flow-bundle
    (lambda (_%id305876%_ _%block305877%_)
      (let* ((_%id305886%_ _%id305876%_) (_%block305891%_ _%block305877%_))
        (##structure gxc#flow-bundle::t _%id305886%_ _%block305891%_))))
  (define gxc#make-flow-bundle
    (lambda (_%id305845%_ _%block305846%_)
      (let* ((_%id305858%_
              (let ((_%val305855%_ _%id305845%_))
                (if (fixnum? _%val305855%_)
                    _%val305855%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305855%_))
                      '#!void))))
             (_%block305866%_
              (let ((_%val305863%_ _%block305846%_))
                (if (fixnum? _%val305863%_)
                    _%val305863%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305863%_))
                      '#!void)))))
        (gxc#__make-flow-bundle _%id305858%_ _%block305866%_))))
  (define gxc#__flow-bundle-block-set!
    (lambda (_%$obj305820%_ _%block305821%_)
      (let* ((_%$obj305830%_ _%$obj305820%_) (_%block305835%_ _%block305821%_))
        (##unchecked-structure-set!
         _%$obj305830%_
         _%block305835%_
         '2
         '#f
         '#f))))
  (define gxc#flow-bundle-block-set!
    (lambda (_%$obj305788%_ _%block305789%_)
      (let* ((_%$obj305802%_
              (let ((_%val305799%_ _%$obj305788%_))
                (if (##structure-direct-instance-of?
                     _%val305799%_
                     'gxc#flow-bundle::t)
                    _%val305799%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-bundle? val)
                         'value:
                         _%val305799%_))
                      '#!void))))
             (_%block305810%_
              (let ((_%val305807%_ _%block305789%_))
                (if (fixnum? _%val305807%_)
                    _%val305807%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305807%_))
                      '#!void)))))
        (gxc#__flow-bundle-block-set! _%$obj305802%_ _%block305810%_))))
  (define gxc#__flow-bundle-id-set!
    (lambda (_%$obj305763%_ _%id305764%_)
      (let* ((_%$obj305773%_ _%$obj305763%_) (_%id305778%_ _%id305764%_))
        (##unchecked-structure-set! _%$obj305773%_ _%id305778%_ '1 '#f '#f))))
  (define gxc#flow-bundle-id-set!
    (lambda (_%$obj305730%_ _%id305732%_)
      (let* ((_%$obj305745%_
              (let ((_%val305742%_ _%$obj305730%_))
                (if (##structure-direct-instance-of?
                     _%val305742%_
                     'gxc#flow-bundle::t)
                    _%val305742%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-bundle? val)
                         'value:
                         _%val305742%_))
                      '#!void))))
             (_%id305753%_
              (let ((_%val305750%_ _%id305732%_))
                (if (fixnum? _%val305750%_)
                    _%val305750%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305750%_))
                      '#!void)))))
        (gxc#__flow-bundle-id-set! _%$obj305745%_ _%id305753%_))))
  (define gxc#flow-value-join::t
    (let ((__tmp308926 (list gxc#flow-value::t))
          (__tmp308925
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-value-join::t
       'flow-value-join
       __tmp308926
       '(branch inputs)
       __tmp308925
       '#f)))
  (define gxc#flow-value-join?
    (let () (##fast-call __make-class-predicate gxc#flow-value-join::t)))
  (define gxc#flow-value-join-branch
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'branch)))
  (define gxc#flow-value-join-inputs
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'inputs)))
  (define gxc#flow-value-join-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-join::t 'id)))
  (define gxc#flow-value-join-unchecked-branch-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'branch)))
  (define gxc#flow-value-join-unchecked-inputs-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'inputs)))
  (define gxc#flow-value-join-unchecked-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-join::t 'id)))
  (define gxc#&flow-value-join-branch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'branch)))
  (define gxc#&flow-value-join-inputs
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'inputs)))
  (define gxc#&flow-value-join-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-join::t
       'id)))
  (define gxc#&flow-value-join-unchecked-branch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'branch)))
  (define gxc#&flow-value-join-unchecked-inputs-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'inputs)))
  (define gxc#&flow-value-join-unchecked-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-join::t
       'id)))
  (define gxc#__make-flow-value-join
    (lambda (_%id305701%_ _%branch305702%_ _%inputs305703%_)
      (let* ((_%id305712%_ _%id305701%_)
             (_%branch305717%_ _%branch305702%_)
             (_%inputs305720%_ _%inputs305703%_))
        (##structure
         gxc#flow-value-join::t
         _%id305712%_
         _%branch305717%_
         _%inputs305720%_))))
  (define gxc#make-flow-value-join
    (lambda (_%id305661%_ _%branch305662%_ _%inputs305663%_)
      (let* ((_%id305675%_
              (let ((_%val305672%_ _%id305661%_))
                (if (fixnum? _%val305672%_)
                    _%val305672%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305672%_))
                      '#!void))))
             (_%branch305683%_
              (let ((_%val305680%_ _%branch305662%_))
                (if (fixnum? _%val305680%_)
                    _%val305680%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305680%_))
                      '#!void))))
             (_%inputs305691%_
              (let ((_%val305686%_ _%inputs305663%_))
                (if (let () (##fast-call list-of?__1 true _%val305686%_))
                    _%val305686%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val305686%_))
                      '#!void)))))
        (gxc#__make-flow-value-join
         _%id305675%_
         _%branch305683%_
         _%inputs305691%_))))
  (define gxc#__flow-value-join-branch-set!
    (lambda (_%$obj305636%_ _%branch305637%_)
      (let* ((_%$obj305646%_ _%$obj305636%_)
             (_%branch305651%_ _%branch305637%_))
        (##unchecked-structure-set!
         _%$obj305646%_
         _%branch305651%_
         '2
         '#f
         '#f))))
  (define gxc#flow-value-join-branch-set!
    (lambda (_%$obj305604%_ _%branch305605%_)
      (let* ((_%$obj305618%_
              (let ((_%val305615%_ _%$obj305604%_))
                (if (##structure-direct-instance-of?
                     _%val305615%_
                     'gxc#flow-value-join::t)
                    _%val305615%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-join? val)
                         'value:
                         _%val305615%_))
                      '#!void))))
             (_%branch305626%_
              (let ((_%val305623%_ _%branch305605%_))
                (if (fixnum? _%val305623%_)
                    _%val305623%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305623%_))
                      '#!void)))))
        (gxc#__flow-value-join-branch-set! _%$obj305618%_ _%branch305626%_))))
  (define gxc#__flow-value-join-inputs-set!
    (lambda (_%$obj305579%_ _%inputs305580%_)
      (let* ((_%$obj305589%_ _%$obj305579%_)
             (_%inputs305594%_ _%inputs305580%_))
        (##unchecked-structure-set!
         _%$obj305589%_
         _%inputs305594%_
         '3
         '#f
         '#f))))
  (define gxc#flow-value-join-inputs-set!
    (lambda (_%$obj305545%_ _%inputs305546%_)
      (let* ((_%$obj305559%_
              (let ((_%val305556%_ _%$obj305545%_))
                (if (##structure-direct-instance-of?
                     _%val305556%_
                     'gxc#flow-value-join::t)
                    _%val305556%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-join? val)
                         'value:
                         _%val305556%_))
                      '#!void))))
             (_%inputs305569%_
              (let ((_%val305564%_ _%inputs305546%_))
                (if (let () (##fast-call list-of?__1 true _%val305564%_))
                    _%val305564%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val305564%_))
                      '#!void)))))
        (gxc#__flow-value-join-inputs-set! _%$obj305559%_ _%inputs305569%_))))
  (define gxc#__flow-value-join-id-set!
    (lambda (_%$obj305520%_ _%id305521%_)
      (let* ((_%$obj305530%_ _%$obj305520%_) (_%id305535%_ _%id305521%_))
        (##unchecked-structure-set! _%$obj305530%_ _%id305535%_ '1 '#f '#f))))
  (define gxc#flow-value-join-id-set!
    (lambda (_%$obj305487%_ _%id305489%_)
      (let* ((_%$obj305502%_
              (let ((_%val305499%_ _%$obj305487%_))
                (if (##structure-direct-instance-of?
                     _%val305499%_
                     'gxc#flow-value-join::t)
                    _%val305499%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-join? val)
                         'value:
                         _%val305499%_))
                      '#!void))))
             (_%id305510%_
              (let ((_%val305507%_ _%id305489%_))
                (if (fixnum? _%val305507%_)
                    _%val305507%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305507%_))
                      '#!void)))))
        (gxc#__flow-value-join-id-set! _%$obj305502%_ _%id305510%_))))
  (define gxc#flow-value-input::t
    (let ((__tmp308928 (list))
          (__tmp308927
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-value-input::t
       'flow-value-input
       __tmp308928
       '(arm value)
       __tmp308927
       '#f)))
  (define gxc#flow-value-input?
    (let () (##fast-call __make-class-predicate gxc#flow-value-input::t)))
  (define gxc#flow-value-input-arm
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-input::t 'arm)))
  (define gxc#flow-value-input-value
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-value-input::t 'value)))
  (define gxc#flow-value-input-unchecked-arm-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-input::t 'arm)))
  (define gxc#flow-value-input-unchecked-value-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-value-input::t 'value)))
  (define gxc#&flow-value-input-arm
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-input::t
       'arm)))
  (define gxc#&flow-value-input-value
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-value-input::t
       'value)))
  (define gxc#&flow-value-input-unchecked-arm-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-input::t
       'arm)))
  (define gxc#&flow-value-input-unchecked-value-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-value-input::t
       'value)))
  (define gxc#__make-flow-value-input
    (lambda (_%arm305462%_ _%value305463%_)
      (let* ((_%arm305472%_ _%arm305462%_) (_%value305477%_ _%value305463%_))
        (##structure gxc#flow-value-input::t _%arm305472%_ _%value305477%_))))
  (define gxc#make-flow-value-input
    (lambda (_%arm305431%_ _%value305432%_)
      (let* ((_%arm305444%_
              (let ((_%val305441%_ _%arm305431%_))
                (if (fixnum? _%val305441%_)
                    _%val305441%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305441%_))
                      '#!void))))
             (_%value305452%_
              (let ((_%val305449%_ _%value305432%_))
                (if (fixnum? _%val305449%_)
                    _%val305449%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305449%_))
                      '#!void)))))
        (gxc#__make-flow-value-input _%arm305444%_ _%value305452%_))))
  (define gxc#__flow-value-input-arm-set!
    (lambda (_%$obj305406%_ _%arm305407%_)
      (let* ((_%$obj305416%_ _%$obj305406%_) (_%arm305421%_ _%arm305407%_))
        (##unchecked-structure-set! _%$obj305416%_ _%arm305421%_ '1 '#f '#f))))
  (define gxc#flow-value-input-arm-set!
    (lambda (_%$obj305374%_ _%arm305375%_)
      (let* ((_%$obj305388%_
              (let ((_%val305385%_ _%$obj305374%_))
                (if (##structure-direct-instance-of?
                     _%val305385%_
                     'gxc#flow-value-input::t)
                    _%val305385%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-input? val)
                         'value:
                         _%val305385%_))
                      '#!void))))
             (_%arm305396%_
              (let ((_%val305393%_ _%arm305375%_))
                (if (fixnum? _%val305393%_)
                    _%val305393%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305393%_))
                      '#!void)))))
        (gxc#__flow-value-input-arm-set! _%$obj305388%_ _%arm305396%_))))
  (define gxc#__flow-value-input-value-set!
    (lambda (_%$obj305349%_ _%value305350%_)
      (let* ((_%$obj305359%_ _%$obj305349%_) (_%value305364%_ _%value305350%_))
        (##unchecked-structure-set!
         _%$obj305359%_
         _%value305364%_
         '2
         '#f
         '#f))))
  (define gxc#flow-value-input-value-set!
    (lambda (_%$obj305316%_ _%value305318%_)
      (let* ((_%$obj305331%_
              (let ((_%val305328%_ _%$obj305316%_))
                (if (##structure-direct-instance-of?
                     _%val305328%_
                     'gxc#flow-value-input::t)
                    _%val305328%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-value-input? val)
                         'value:
                         _%val305328%_))
                      '#!void))))
             (_%value305339%_
              (let ((_%val305336%_ _%value305318%_))
                (if (fixnum? _%val305336%_)
                    _%val305336%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305336%_))
                      '#!void)))))
        (gxc#__flow-value-input-value-set! _%$obj305331%_ _%value305339%_))))
  (define gxc#flow-discard::t
    (let ((__tmp308930 (list))
          (__tmp308929
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-discard::t
       'flow-discard
       __tmp308930
       '(value target)
       __tmp308929
       '#f)))
  (define gxc#flow-discard?
    (let () (##fast-call __make-class-predicate gxc#flow-discard::t)))
  (define gxc#flow-discard-value
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-discard::t 'value)))
  (define gxc#flow-discard-target
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-discard::t 'target)))
  (define gxc#flow-discard-unchecked-value-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-discard::t 'value)))
  (define gxc#flow-discard-unchecked-target-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-discard::t 'target)))
  (define gxc#&flow-discard-value
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-discard::t
       'value)))
  (define gxc#&flow-discard-target
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-discard::t
       'target)))
  (define gxc#&flow-discard-unchecked-value-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-discard::t
       'value)))
  (define gxc#&flow-discard-unchecked-target-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-discard::t
       'target)))
  (define gxc#__make-flow-discard
    (lambda (_%value305291%_ _%target305292%_)
      (let* ((_%value305301%_ _%value305291%_)
             (_%target305306%_ _%target305292%_))
        (##structure gxc#flow-discard::t _%value305301%_ _%target305306%_))))
  (define gxc#make-flow-discard
    (lambda (_%value305260%_ _%target305261%_)
      (let* ((_%value305273%_
              (let ((_%val305270%_ _%value305260%_))
                (if (fixnum? _%val305270%_)
                    _%val305270%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305270%_))
                      '#!void))))
             (_%target305281%_
              (let ((_%val305278%_ _%target305261%_))
                (if (fixnum? _%val305278%_)
                    _%val305278%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305278%_))
                      '#!void)))))
        (gxc#__make-flow-discard _%value305273%_ _%target305281%_))))
  (define gxc#__flow-discard-value-set!
    (lambda (_%$obj305235%_ _%value305236%_)
      (let* ((_%$obj305245%_ _%$obj305235%_) (_%value305250%_ _%value305236%_))
        (##unchecked-structure-set!
         _%$obj305245%_
         _%value305250%_
         '1
         '#f
         '#f))))
  (define gxc#flow-discard-value-set!
    (lambda (_%$obj305203%_ _%value305204%_)
      (let* ((_%$obj305217%_
              (let ((_%val305214%_ _%$obj305203%_))
                (if (##structure-direct-instance-of?
                     _%val305214%_
                     'gxc#flow-discard::t)
                    _%val305214%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-discard? val)
                         'value:
                         _%val305214%_))
                      '#!void))))
             (_%value305225%_
              (let ((_%val305222%_ _%value305204%_))
                (if (fixnum? _%val305222%_)
                    _%val305222%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305222%_))
                      '#!void)))))
        (gxc#__flow-discard-value-set! _%$obj305217%_ _%value305225%_))))
  (define gxc#__flow-discard-target-set!
    (lambda (_%$obj305178%_ _%target305179%_)
      (let* ((_%$obj305188%_ _%$obj305178%_)
             (_%target305193%_ _%target305179%_))
        (##unchecked-structure-set!
         _%$obj305188%_
         _%target305193%_
         '2
         '#f
         '#f))))
  (define gxc#flow-discard-target-set!
    (lambda (_%$obj305145%_ _%target305147%_)
      (let* ((_%$obj305160%_
              (let ((_%val305157%_ _%$obj305145%_))
                (if (##structure-direct-instance-of?
                     _%val305157%_
                     'gxc#flow-discard::t)
                    _%val305157%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-discard? val)
                         'value:
                         _%val305157%_))
                      '#!void))))
             (_%target305168%_
              (let ((_%val305165%_ _%target305147%_))
                (if (fixnum? _%val305165%_)
                    _%val305165%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val305165%_))
                      '#!void)))))
        (gxc#__flow-discard-target-set! _%$obj305160%_ _%target305168%_))))
  (define gxc#flow-values::t
    (let ((__tmp308932 (list))
          (__tmp308931
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-values::t
       'flow-values
       __tmp308932
       '(graph definitions discards result)
       __tmp308931
       '#f)))
  (define gxc#flow-values?
    (let () (##fast-call __make-class-predicate gxc#flow-values::t)))
  (define gxc#flow-values-graph
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'graph)))
  (define gxc#flow-values-definitions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#flow-values::t
       'definitions)))
  (define gxc#flow-values-discards
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'discards)))
  (define gxc#flow-values-result
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-values::t 'result)))
  (define gxc#flow-values-unchecked-graph-set!
    (let () (##fast-call __make-class-slot-mutator gxc#flow-values::t 'graph)))
  (define gxc#flow-values-unchecked-definitions-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'definitions)))
  (define gxc#flow-values-unchecked-discards-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'discards)))
  (define gxc#flow-values-unchecked-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-values::t 'result)))
  (define gxc#&flow-values-graph
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'graph)))
  (define gxc#&flow-values-definitions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'definitions)))
  (define gxc#&flow-values-discards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'discards)))
  (define gxc#&flow-values-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-values::t
       'result)))
  (define gxc#&flow-values-unchecked-graph-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'graph)))
  (define gxc#&flow-values-unchecked-definitions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'definitions)))
  (define gxc#&flow-values-unchecked-discards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'discards)))
  (define gxc#&flow-values-unchecked-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-values::t
       'result)))
  (define gxc#__make-flow-values
    (lambda (_%graph305112%_
             _%definitions305113%_
             _%discards305114%_
             _%result305115%_)
      (let* ((_%graph305124%_ _%graph305112%_)
             (_%definitions305129%_ _%definitions305113%_)
             (_%discards305132%_ _%discards305114%_)
             (_%result305135%_ _%result305115%_))
        (##structure
         gxc#flow-values::t
         _%graph305124%_
         _%definitions305129%_
         _%discards305132%_
         _%result305135%_))))
  (define gxc#make-flow-values
    (lambda (_%graph305058%_
             _%definitions305059%_
             _%discards305060%_
             _%result305061%_)
      (let* ((_%graph305073%_
              (let ((_%val305070%_ _%graph305058%_))
                (if (##structure-direct-instance-of?
                     _%val305070%_
                     'gxc#flow-graph::t)
                    _%val305070%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val305070%_))
                      '#!void))))
             (_%definitions305083%_
              (let ((_%val305078%_ _%definitions305059%_))
                (if (let () (##fast-call list-of?__1 true _%val305078%_))
                    _%val305078%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val305078%_))
                      '#!void))))
             (_%discards305091%_
              (let ((_%val305086%_ _%discards305060%_))
                (if (let () (##fast-call list-of?__1 true _%val305086%_))
                    _%val305086%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val305086%_))
                      '#!void))))
             (_%result305102%_
              (let ((_%val305094%_ _%result305061%_))
                (if (or (not _%val305094%_) (fixnum? _%val305094%_))
                    _%val305094%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val305094%_))
                      '#!void)))))
        (gxc#__make-flow-values
         _%graph305073%_
         _%definitions305083%_
         _%discards305091%_
         _%result305102%_))))
  (define gxc#__flow-values-graph-set!
    (lambda (_%$obj305033%_ _%graph305034%_)
      (let* ((_%$obj305043%_ _%$obj305033%_) (_%graph305048%_ _%graph305034%_))
        (##unchecked-structure-set!
         _%$obj305043%_
         _%graph305048%_
         '1
         '#f
         '#f))))
  (define gxc#flow-values-graph-set!
    (lambda (_%$obj305001%_ _%graph305002%_)
      (let* ((_%$obj305015%_
              (let ((_%val305012%_ _%$obj305001%_))
                (if (##structure-direct-instance-of?
                     _%val305012%_
                     'gxc#flow-values::t)
                    _%val305012%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-values? val)
                         'value:
                         _%val305012%_))
                      '#!void))))
             (_%graph305023%_
              (let ((_%val305020%_ _%graph305002%_))
                (if (##structure-direct-instance-of?
                     _%val305020%_
                     'gxc#flow-graph::t)
                    _%val305020%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val305020%_))
                      '#!void)))))
        (gxc#__flow-values-graph-set! _%$obj305015%_ _%graph305023%_))))
  (define gxc#__flow-values-definitions-set!
    (lambda (_%$obj304976%_ _%definitions304977%_)
      (let* ((_%$obj304986%_ _%$obj304976%_)
             (_%definitions304991%_ _%definitions304977%_))
        (##unchecked-structure-set!
         _%$obj304986%_
         _%definitions304991%_
         '2
         '#f
         '#f))))
  (define gxc#flow-values-definitions-set!
    (lambda (_%$obj304942%_ _%definitions304943%_)
      (let* ((_%$obj304956%_
              (let ((_%val304953%_ _%$obj304942%_))
                (if (##structure-direct-instance-of?
                     _%val304953%_
                     'gxc#flow-values::t)
                    _%val304953%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-values? val)
                         'value:
                         _%val304953%_))
                      '#!void))))
             (_%definitions304966%_
              (let ((_%val304961%_ _%definitions304943%_))
                (if (let () (##fast-call list-of?__1 true _%val304961%_))
                    _%val304961%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val304961%_))
                      '#!void)))))
        (gxc#__flow-values-definitions-set!
         _%$obj304956%_
         _%definitions304966%_))))
  (define gxc#__flow-values-discards-set!
    (lambda (_%$obj304917%_ _%discards304918%_)
      (let* ((_%$obj304927%_ _%$obj304917%_)
             (_%discards304932%_ _%discards304918%_))
        (##unchecked-structure-set!
         _%$obj304927%_
         _%discards304932%_
         '3
         '#f
         '#f))))
  (define gxc#flow-values-discards-set!
    (lambda (_%$obj304883%_ _%discards304884%_)
      (let* ((_%$obj304897%_
              (let ((_%val304894%_ _%$obj304883%_))
                (if (##structure-direct-instance-of?
                     _%val304894%_
                     'gxc#flow-values::t)
                    _%val304894%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-values? val)
                         'value:
                         _%val304894%_))
                      '#!void))))
             (_%discards304907%_
              (let ((_%val304902%_ _%discards304884%_))
                (if (let () (##fast-call list-of?__1 true _%val304902%_))
                    _%val304902%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (and (true val) (list-of? true val)))
                           val)
                         'value:
                         _%val304902%_))
                      '#!void)))))
        (gxc#__flow-values-discards-set! _%$obj304897%_ _%discards304907%_))))
  (define gxc#__flow-values-result-set!
    (lambda (_%$obj304858%_ _%result304859%_)
      (let* ((_%$obj304868%_ _%$obj304858%_)
             (_%result304873%_ _%result304859%_))
        (##unchecked-structure-set!
         _%$obj304868%_
         _%result304873%_
         '4
         '#f
         '#f))))
  (define gxc#flow-values-result-set!
    (lambda (_%$obj304820%_ _%result304822%_)
      (let* ((_%$obj304835%_
              (let ((_%val304832%_ _%$obj304820%_))
                (if (##structure-direct-instance-of?
                     _%val304832%_
                     'gxc#flow-values::t)
                    _%val304832%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-values? val)
                         'value:
                         _%val304832%_))
                      '#!void))))
             (_%result304848%_
              (let ((_%val304840%_ _%result304822%_))
                (if (or (not _%val304840%_) (fixnum? _%val304840%_))
                    _%val304840%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val304840%_))
                      '#!void)))))
        (gxc#__flow-values-result-set! _%$obj304835%_ _%result304848%_))))
  (define gxc#__fold-flow-values
    (lambda (_%graph304047%_
             _%produce304048%_
             _%merge304049%_
             _%discard304050%_)
      (let* ((_%graph304059%_ _%graph304047%_)
             (_%produce304064%_ _%produce304048%_)
             (_%merge304067%_ _%merge304049%_)
             (_%discard304070%_ _%discard304050%_))
        (let* ((_%graph304080%_ _%graph304059%_)
               (_%graph304087%_
                (let ((_%val304084%_ _%graph304080%_)) _%val304084%_)))
          (gxc#__verify-flow-graph _%graph304087%_))
        (let ((_%blocks304094%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup304099%_
                    (lambda (_%id304711%_)
                      (let* ((_%id304720%_ _%id304711%_)
                             (_%val304801%_
                              (let ((_%$e304764%_
                                     (let* ((_%h304738%_ _%blocks304094%_)
                                            (_%key304741%_ _%id304720%_)
                                            (_%key304762%_
                                             (let ((_%owner304754%_
                                                    _%h304738%_)
                                                   (_%candidate304756%_
                                                    _%key304741%_))
                                               _%candidate304756%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h304738%_
                                        _%key304762%_))))
                                (if _%$e304764%_
                                    _%$e304764%_
                                    (let* ((_%where304767%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@149.40-149.46")
                                           (_%origin304770%_ 'lookup)
                                           (_%message304773%_
                                            '"missing value-flow block")
                                           (_%irritants304776%_
                                            (cons _%id304720%_ '()))
                                           (_%message304783%_
                                            (let ((_%val304780%_
                                                   _%message304773%_))
                                              _%val304780%_))
                                           (_%irritants304797%_
                                            _%irritants304776%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where304767%_
                                       _%origin304770%_
                                       _%message304783%_
                                       _%irritants304797%_))))))
                        (if (##structure-direct-instance-of?
                             _%val304801%_
                             'gxc#flow-block::t)
                            _%val304801%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@149.10-149.78"
                                 'contract:
                                 '(flow-block? val)
                                 'value:
                                 _%val304801%_))
                              '#!void)))))
                   (_%lookup304100%_
                    (lambda (_%id304687%_)
                      (let ((_%id304699%_
                             (let ((_%val304696%_ _%id304687%_))
                               (if (fixnum? _%val304696%_)
                                   _%val304696%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@148.19-148.21"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val304696%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup304099%_ _%id304699%_))))
                   (_%__finish304102%_
                    (lambda (_%value304582%_ _%next304583%_ _%stop304584%_)
                      (let* ((_%value304593%_ _%value304582%_)
                             (_%next304598%_ _%next304583%_)
                             (_%stop304601%_ _%stop304584%_))
                        (if _%value304593%_
                            (if (eqv? _%next304598%_ _%stop304601%_)
                                _%value304593%_
                                (let ((_%next304656%_
                                       (let ((_%val304653%_
                                              (let ((_%$e304614%_
                                                     _%next304598%_))
                                                (if _%$e304614%_
                                                    _%$e304614%_
                                                    (let* ((_%where304617%_
                                                            '"\"gerbil/compiler/optimize-flow.ss\"@155.37-155.43")
                                                           (_%origin304620%_
                                                            'finish)
                                                           (_%message304623%_
                                                            '"missing value continuation")
                                                           (_%irritants304626%_
                                                            (cons _%value304593%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%stop304601%_ '())))
                   (_%message304633%_
                    (let ((_%val304630%_ _%message304623%_)) _%val304630%_))
                   (_%irritants304649%_ _%irritants304626%_))
              (##fast-call
               gxc#__raise-compiler-bug
               _%where304617%_
               _%origin304620%_
               _%message304633%_
               _%irritants304649%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%val304653%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%discard304070%_
                                     _%value304593%_
                                     _%next304656%_))
                                  (let* ((_%id304659%_ _%next304656%_)
                                         (_%stop304662%_ _%stop304601%_)
                                         (_%id304669%_
                                          (let ((_%val304666%_ _%id304659%_))
                                            _%val304666%_))
                                         (_%stop304683%_ _%stop304662%_))
                                    (declare (not safe))
                                    (_%__walk304105%_
                                     _%id304669%_
                                     _%stop304683%_))))
                            '#f))))
                   (_%finish304103%_
                    (lambda (_%value304529%_ _%next304530%_ _%stop304531%_)
                      (let* ((_%value304548%_
                              (let ((_%val304540%_ _%value304529%_))
                                (if (or (not _%val304540%_)
                                        (fixnum? _%val304540%_))
                                    _%val304540%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.19-150.24"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val304540%_))
                                      '#!void))))
                             (_%next304561%_
                              (let ((_%val304553%_ _%next304530%_))
                                (if (or (not _%val304553%_)
                                        (fixnum? _%val304553%_))
                                    _%val304553%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.38-150.42"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val304553%_))
                                      '#!void))))
                             (_%stop304572%_
                              (let ((_%val304564%_ _%stop304531%_))
                                (if (or (not _%val304564%_)
                                        (fixnum? _%val304564%_))
                                    _%val304564%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@150.56-150.60"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val304564%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__finish304102%_
                         _%value304548%_
                         _%next304561%_
                         _%stop304572%_))))
                   (_%__walk304105%_
                    (lambda (_%id304250%_ _%stop304251%_)
                      (let* ((_%id304260%_ _%id304250%_)
                             (_%stop304265%_ _%stop304251%_)
                             (_%block304289%_
                              (let* ((_%id304275%_ _%id304260%_)
                                     (_%id304282%_
                                      (let ((_%val304279%_ _%id304275%_))
                                        _%val304279%_)))
                                (declare (not safe))
                                (_%__lookup304099%_ _%id304282%_)))
                             (_%block304294%_
                              (let ((_%val304291%_ _%block304289%_))
                                _%val304291%_))
                             (_%exit304298%_
                              (##unchecked-structure-ref
                               _%block304294%_
                               '3
                               '#f
                               '#f)))
                        (if (##structure-direct-instance-of?
                             _%exit304298%_
                             'gxc#flow-abort::t)
                            '#f
                            (if (##structure-direct-instance-of?
                                 _%exit304298%_
                                 'gxc#flow-branch::t)
                                (let* ((_%exit304305%_
                                        (let ((_%val304302%_ _%exit304298%_))
                                          _%val304302%_))
                                       (_%K304338%_
                                        (let* ((_%id304310%_
                                                (##unchecked-structure-ref
                                                 _%exit304305%_
                                                 '2
                                                 '#f
                                                 '#f))
                                               (_%stop304313%_
                                                (##unchecked-structure-ref
                                                 _%exit304305%_
                                                 '4
                                                 '#f
                                                 '#f))
                                               (_%id304320%_
                                                (let ((_%val304317%_
                                                       _%id304310%_))
                                                  _%val304317%_))
                                               (_%stop304334%_ _%stop304313%_))
                                          (declare (not safe))
                                          (_%__walk304105%_
                                           _%id304320%_
                                           _%stop304334%_)))
                                       (_%E304369%_
                                        (let* ((_%id304340%_
                                                (##unchecked-structure-ref
                                                 _%exit304305%_
                                                 '3
                                                 '#f
                                                 '#f))
                                               (_%stop304343%_
                                                (##unchecked-structure-ref
                                                 _%exit304305%_
                                                 '4
                                                 '#f
                                                 '#f))
                                               (_%id304350%_
                                                (let ((_%val304347%_
                                                       _%id304340%_))
                                                  _%val304347%_))
                                               (_%stop304365%_ _%stop304343%_))
                                          (declare (not safe))
                                          (_%__walk304105%_
                                           _%id304350%_
                                           _%stop304365%_)))
                                       (_%value304377%_
                                        (if (or _%K304338%_ _%E304369%_)
                                            (let ((_%val304374%_
                                                   (let ((__tmp308935
                                                          (##unchecked-structure-ref
                                                           _%block304294%_
                                                           '1
                                                           '#f
                                                           '#f))
                                                         (__tmp308934
                                                          (##unchecked-structure-ref
                                                           _%exit304305%_
                                                           '2
                                                           '#f
                                                           '#f))
                                                         (__tmp308933
                                                          (##unchecked-structure-ref
                                                           _%exit304305%_
                                                           '3
                                                           '#f
                                                           '#f)))
                                                     (declare (not safe))
                                                     (_%merge304067%_
                                                      __tmp308935
                                                      __tmp308934
                                                      _%K304338%_
                                                      __tmp308933
                                                      _%E304369%_))))
                                              (if (fixnum? _%val304374%_)
                                                  _%val304374%_
                                                  (begin
                                                    (let ()
                                                      (declare (not safe))
                                                      (raise-contract-violation-error
                                                       '"contract violation"
                                                       'context:
                                                       '"\"gerbil/compiler/optimize-flow.ss\"@168.37-168.88"
                                                       'contract:
                                                       '(fixnum? val)
                                                       'value:
                                                       _%val304374%_))
                                                    '#!void)))
                                            '#f))
                                       (_%value304380%_ _%value304377%_)
                                       (_%next304383%_
                                        (##unchecked-structure-ref
                                         _%exit304305%_
                                         '4
                                         '#f
                                         '#f))
                                       (_%stop304386%_ _%stop304265%_)
                                       (_%value304398%_ _%value304380%_)
                                       (_%next304416%_ _%next304383%_)
                                       (_%stop304427%_ _%stop304386%_))
                                  (declare (not safe))
                                  (_%__finish304102%_
                                   _%value304398%_
                                   _%next304416%_
                                   _%stop304427%_))
                                (if (##structure-direct-instance-of?
                                     _%exit304298%_
                                     'gxc#flow-return::t)
                                    (let ((_%val304432%_
                                           (let ((__tmp308936
                                                  (##unchecked-structure-ref
                                                   _%block304294%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (declare (not safe))
                                             (_%produce304064%_ __tmp308936))))
                                      (if (fixnum? _%val304432%_)
                                          _%val304432%_
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               '"\"gerbil/compiler/optimize-flow.ss\"@170.36-170.54"
                                               'contract:
                                               '(fixnum? val)
                                               'value:
                                               _%val304432%_))
                                            '#!void)))
                                    (if (##structure-direct-instance-of?
                                         _%exit304298%_
                                         'gxc#flow-next::t)
                                        (let* ((_%exit304439%_
                                                (let ((_%val304436%_
                                                       _%exit304298%_))
                                                  _%val304436%_))
                                               (_%value304446%_
                                                (let ((_%val304443%_
                                                       (let ((__tmp308937
                                                              (##unchecked-structure-ref
                                                               _%block304294%_
                                                               '1
                                                               '#f
                                                               '#f)))
                                                         (declare (not safe))
                                                         (_%produce304064%_
                                                          __tmp308937))))
                                                  (if (fixnum? _%val304443%_)
                                                      _%val304443%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (raise-contract-violation-error
                                                           '"contract violation"
                                                           'context:
                                                           '"\"gerbil/compiler/optimize-flow.ss\"@173.26-173.44"
                                                           'contract:
                                                           '(fixnum? val)
                                                           'value:
                                                           _%val304443%_))
                                                        '#!void))))
                                               (_%next304449%_
                                                (##unchecked-structure-ref
                                                 _%exit304439%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%stop304452%_ _%stop304265%_)
                                               (_%value304464%_
                                                _%value304446%_)
                                               (_%next304479%_ _%next304449%_)
                                               (_%stop304490%_ _%stop304452%_))
                                          (declare (not safe))
                                          (_%__finish304102%_
                                           _%value304464%_
                                           _%next304479%_
                                           _%stop304490%_))
                                        (let* ((_%where304495%_
                                                '"\"gerbil/compiler/optimize-flow.ss\"@174.23-174.27")
                                               (_%origin304498%_ 'walk)
                                               (_%message304501%_
                                                '"invalid value-flow exit")
                                               (_%irritants304504%_
                                                (cons _%exit304298%_ '()))
                                               (_%message304511%_
                                                (let ((_%val304508%_
                                                       _%message304501%_))
                                                  _%val304508%_))
                                               (_%irritants304525%_
                                                _%irritants304504%_))
                                          (##fast-call
                                           gxc#__raise-compiler-bug
                                           _%where304495%_
                                           _%origin304498%_
                                           _%message304511%_
                                           _%irritants304525%_)))))))))
                   (_%walk304106%_
                    (lambda (_%id304214%_ _%stop304215%_)
                      (let* ((_%id304227%_
                              (let ((_%val304224%_ _%id304214%_))
                                (if (fixnum? _%val304224%_)
                                    _%val304224%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@158.17-158.19"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val304224%_))
                                      '#!void))))
                             (_%stop304240%_
                              (let ((_%val304232%_ _%stop304215%_))
                                (if (or (not _%val304232%_)
                                        (fixnum? _%val304232%_))
                                    _%val304232%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@158.32-158.36"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val304232%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__walk304105%_ _%id304227%_ _%stop304240%_)))))
            (for-each
             (lambda (_%block304108%_)
               (let* ((_%block304120%_
                       (let ((_%val304117%_ _%block304108%_))
                         (if (##structure-direct-instance-of?
                              _%val304117%_
                              'gxc#flow-block::t)
                             _%val304117%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  '"\"gerbil/compiler/optimize-flow.ss\"@176.17-176.22"
                                  'contract:
                                  '(flow-block? val)
                                  'value:
                                  _%val304117%_))
                               '#!void))))
                      (_%h304138%_ _%blocks304094%_)
                      (_%key304141%_
                       (##unchecked-structure-ref _%block304120%_ '1 '#f '#f))
                      (_%value304144%_ _%block304120%_)
                      (_%key304166%_
                       (let ((_%owner304158%_ _%h304138%_)
                             (_%candidate304160%_ _%key304141%_))
                         _%candidate304160%_))
                      (_%value304176%_
                       (let ((_%owner304168%_ _%h304138%_)
                             (_%candidate304170%_ _%value304144%_))
                         _%candidate304170%_)))
                 (##fast-call
                  __hash-put!
                  _%h304138%_
                  _%key304166%_
                  _%value304176%_)))
             (##unchecked-structure-ref _%graph304059%_ '2 '#f '#f))
            (let* ((_%id304178%_
                    (##unchecked-structure-ref _%graph304059%_ '1 '#f '#f))
                   (_%stop304181%_ '#f)
                   (_%id304188%_
                    (let ((_%val304185%_ _%id304178%_)) _%val304185%_))
                   (_%stop304202%_ _%stop304181%_))
              (declare (not safe))
              (_%__walk304105%_ _%id304188%_ _%stop304202%_)))))))
  (define gxc#fold-flow-values
    (lambda (_%graph303994%_
             _%produce303995%_
             _%merge303996%_
             _%discard303997%_)
      (let* ((_%graph304009%_
              (let ((_%val304006%_ _%graph303994%_))
                (if (##structure-direct-instance-of?
                     _%val304006%_
                     'gxc#flow-graph::t)
                    _%val304006%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@144.25-144.30"
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val304006%_))
                      '#!void))))
             (_%produce304017%_
              (let ((_%val304014%_ _%produce303995%_))
                (if (procedure? _%val304014%_)
                    _%val304014%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@144.46-144.53"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val304014%_))
                      '#!void))))
             (_%merge304023%_
              (let ((_%val304020%_ _%merge303996%_))
                (if (procedure? _%val304020%_)
                    _%val304020%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@145.25-145.30"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val304020%_))
                      '#!void))))
             (_%discard304029%_
              (let ((_%val304026%_ _%discard303997%_))
                (if (procedure? _%val304026%_)
                    _%val304026%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@145.46-145.53"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val304026%_))
                      '#!void)))))
        (gxc#__fold-flow-values
         _%graph304009%_
         _%produce304017%_
         _%merge304023%_
         _%discard304029%_))))
  (define gxc#__flow-value-inputs
    (lambda (_%K-arm303904%_ _%K303905%_ _%E-arm303906%_ _%E303907%_)
      (let ((_%val303984%_
             (let* ((_%K-arm303916%_ _%K-arm303904%_)
                    (_%K303921%_ _%K303905%_)
                    (_%E-arm303924%_ _%E-arm303906%_)
                    (_%E303927%_ _%E303907%_))
               (append (if _%K303921%_
                           (list (let* ((_%arm303937%_ _%K-arm303916%_)
                                        (_%value303940%_ _%K303921%_)
                                        (_%arm303947%_
                                         (let ((_%val303944%_ _%arm303937%_))
                                           _%val303944%_))
                                        (_%value303957%_
                                         (let ((_%val303954%_ _%value303940%_))
                                           _%val303954%_)))
                                   (gxc#__make-flow-value-input
                                    _%arm303947%_
                                    _%value303957%_)))
                           '())
                       (if _%E303927%_
                           (list (let* ((_%arm303961%_ _%E-arm303924%_)
                                        (_%value303964%_ _%E303927%_)
                                        (_%arm303971%_
                                         (let ((_%val303968%_ _%arm303961%_))
                                           _%val303968%_))
                                        (_%value303980%_
                                         (let ((_%val303977%_ _%value303964%_))
                                           _%val303977%_)))
                                   (gxc#__make-flow-value-input
                                    _%arm303971%_
                                    _%value303980%_)))
                           '())))))
        (if (let () (##fast-call list-of?__1 true _%val303984%_))
            _%val303984%_
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/optimize-flow
                 'contract:
                 '((lambda (val) (and (true val) (list-of? true val))) val)
                 'value:
                 _%val303984%_))
              '#!void)))))
  (define gxc#flow-value-inputs
    (lambda (_%K-arm303844%_ _%K303845%_ _%E-arm303846%_ _%E303847%_)
      (let* ((_%K-arm303859%_
              (let ((_%val303856%_ _%K-arm303844%_))
                (if (fixnum? _%val303856%_)
                    _%val303856%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@180.26-180.31"
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303856%_))
                      '#!void))))
             (_%K303872%_
              (let ((_%val303864%_ _%K303845%_))
                (if (or (not _%val303864%_) (fixnum? _%val303864%_))
                    _%val303864%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@180.44-180.45"
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val303864%_))
                      '#!void))))
             (_%E-arm303878%_
              (let ((_%val303875%_ _%E-arm303846%_))
                (if (fixnum? _%val303875%_)
                    _%val303875%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@181.25-181.30"
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val303875%_))
                      '#!void))))
             (_%E303889%_
              (let ((_%val303881%_ _%E303847%_))
                (if (or (not _%val303881%_) (fixnum? _%val303881%_))
                    _%val303881%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@181.43-181.44"
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val303881%_))
                      '#!void)))))
        (gxc#__flow-value-inputs
         _%K-arm303859%_
         _%K303872%_
         _%E-arm303878%_
         _%E303889%_))))
  (define gxc#__flow-value-input-pairs
    (lambda (_%inputs303788%_)
      (let ((_%inputs303797%_ _%inputs303788%_))
        (map (lambda (_%input303809%_)
               (let ((_%input303822%_
                      (let ((_%val303819%_ _%input303809%_))
                        (if (##structure-direct-instance-of?
                             _%val303819%_
                             'gxc#flow-value-input::t)
                            _%val303819%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@186.18-186.23"
                                 'contract:
                                 '(flow-value-input? val)
                                 'value:
                                 _%val303819%_))
                              '#!void)))))
                 (cons (##unchecked-structure-ref _%input303822%_ '1 '#f '#f)
                       (##unchecked-structure-ref
                        _%input303822%_
                        '2
                        '#f
                        '#f))))
             _%inputs303797%_))))
  (define gxc#flow-value-input-pairs
    (lambda (_%inputs303757%_)
      (let ((_%inputs303771%_
             (let ((_%val303766%_ _%inputs303757%_))
               (if (let () (##fast-call list-of?__1 true _%val303766%_))
                   _%val303766%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@185.31-185.37"
                        'contract:
                        '((lambda (val) (and (true val) (list-of? true val)))
                          val)
                        'value:
                        _%val303766%_))
                     '#!void)))))
        (gxc#__flow-value-input-pairs _%inputs303771%_))))
  (define gxc#__flow-graph-values
    (lambda (_%graph303276%_)
      (let ((_%graph303285%_ _%graph303276%_))
        (letrec* ((_%serial303297%_ '0)
                  (_%definitions303298%_ '())
                  (_%discards303301%_ '())
                  (_%fresh303302%_
                   (lambda ()
                     (let ((_%id303755%_ _%serial303297%_))
                       (set! _%serial303297%_ (+ _%serial303297%_ '1))
                       _%id303755%_)))
                  (_%__produce303304%_
                   (lambda (_%block303706%_)
                     (let* ((_%block303715%_ _%block303706%_)
                            (_%id303727%_
                             (let () (declare (not safe)) (_%fresh303302%_))))
                       (set! _%definitions303298%_
                             (cons (let* ((_%id303729%_ _%id303727%_)
                                          (_%block303732%_ _%block303715%_)
                                          (_%id303739%_
                                           (let ((_%val303736%_ _%id303729%_))
                                             (if (fixnum? _%val303736%_)
                                                 _%val303736%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/compiler/optimize-flow
                                                      'contract:
                                                      '(fixnum? val)
                                                      'value:
                                                      _%val303736%_))
                                                   '#!void))))
                                          (_%block303750%_
                                           (let ((_%val303747%_
                                                  _%block303732%_))
                                             _%val303747%_)))
                                     (gxc#__make-flow-bundle
                                      _%id303739%_
                                      _%block303750%_))
                                   _%definitions303298%_))
                       _%id303727%_)))
                  (_%produce303305%_
                   (lambda (_%block303682%_)
                     (let ((_%block303694%_
                            (let ((_%val303691%_ _%block303682%_))
                              (if (fixnum? _%val303691%_)
                                  _%val303691%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       '"\"gerbil/compiler/optimize-flow.ss\"@194.18-194.23"
                                       'contract:
                                       '(fixnum? val)
                                       'value:
                                       _%val303691%_))
                                    '#!void)))))
                       (declare (not safe))
                       (_%__produce303304%_ _%block303694%_))))
                  (_%__merge303307%_
                   (lambda (_%branch303553%_
                            _%K-arm303554%_
                            _%K303555%_
                            _%E-arm303556%_
                            _%E303557%_)
                     (let* ((_%branch303566%_ _%branch303553%_)
                            (_%K-arm303571%_ _%K-arm303554%_)
                            (_%K303574%_ _%K303555%_)
                            (_%E-arm303577%_ _%E-arm303556%_)
                            (_%E303580%_ _%E303557%_)
                            (_%id303590%_
                             (let () (declare (not safe)) (_%fresh303302%_))))
                       (set! _%definitions303298%_
                             (cons (let* ((_%id303592%_ _%id303590%_)
                                          (_%branch303595%_ _%branch303566%_)
                                          (_%inputs303655%_
                                           (let* ((_%K-arm303598%_
                                                   _%K-arm303571%_)
                                                  (_%K303601%_ _%K303574%_)
                                                  (_%E-arm303604%_
                                                   _%E-arm303577%_)
                                                  (_%E303607%_ _%E303580%_)
                                                  (_%K-arm303614%_
                                                   (let ((_%val303611%_
                                                          _%K-arm303598%_))
                                                     _%val303611%_))
                                                  (_%K303634%_ _%K303601%_)
                                                  (_%E-arm303640%_
                                                   (let ((_%val303637%_
                                                          _%E-arm303604%_))
                                                     _%val303637%_))
                                                  (_%E303651%_ _%E303607%_))
                                             (gxc#__flow-value-inputs
                                              _%K-arm303614%_
                                              _%K303634%_
                                              _%E-arm303640%_
                                              _%E303651%_)))
                                          (_%id303662%_
                                           (let ((_%val303659%_ _%id303592%_))
                                             (if (fixnum? _%val303659%_)
                                                 _%val303659%_
                                                 (begin
                                                   (let ()
                                                     (declare (not safe))
                                                     (raise-contract-violation-error
                                                      '"contract violation"
                                                      'context:
                                                      'gerbil/compiler/optimize-flow
                                                      'contract:
                                                      '(fixnum? val)
                                                      'value:
                                                      _%val303659%_))
                                                   '#!void))))
                                          (_%branch303670%_
                                           (let ((_%val303667%_
                                                  _%branch303595%_))
                                             _%val303667%_))
                                          (_%inputs303678%_ _%inputs303655%_))
                                     (gxc#__make-flow-value-join
                                      _%id303662%_
                                      _%branch303670%_
                                      _%inputs303678%_))
                                   _%definitions303298%_))
                       _%id303590%_)))
                  (_%merge303308%_
                   (lambda (_%branch303491%_
                            _%K-arm303492%_
                            _%K303493%_
                            _%E-arm303494%_
                            _%E303495%_)
                     (let* ((_%branch303507%_
                             (let ((_%val303504%_ _%branch303491%_))
                               (if (fixnum? _%val303504%_)
                                   _%val303504%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.16-198.22"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val303504%_))
                                     '#!void))))
                            (_%K-arm303515%_
                             (let ((_%val303512%_ _%K-arm303492%_))
                               (if (fixnum? _%val303512%_)
                                   _%val303512%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.35-198.40"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val303512%_))
                                     '#!void))))
                            (_%K303526%_
                             (let ((_%val303518%_ _%K303493%_))
                               (if (or (not _%val303518%_)
                                       (fixnum? _%val303518%_))
                                   _%val303518%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@198.53-198.54"
                                        'contract:
                                        '((lambda (val)
                                            (or (not val) (fixnum? val)))
                                          val)
                                        'value:
                                        _%val303518%_))
                                     '#!void))))
                            (_%E-arm303532%_
                             (let ((_%val303529%_ _%E-arm303494%_))
                               (if (fixnum? _%val303529%_)
                                   _%val303529%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@199.16-199.21"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val303529%_))
                                     '#!void))))
                            (_%E303543%_
                             (let ((_%val303535%_ _%E303495%_))
                               (if (or (not _%val303535%_)
                                       (fixnum? _%val303535%_))
                                   _%val303535%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@199.34-199.35"
                                        'contract:
                                        '((lambda (val)
                                            (or (not val) (fixnum? val)))
                                          val)
                                        'value:
                                        _%val303535%_))
                                     '#!void)))))
                       (declare (not safe))
                       (_%__merge303307%_
                        _%branch303507%_
                        _%K-arm303515%_
                        _%K303526%_
                        _%E-arm303532%_
                        _%E303543%_))))
                  (_%__discard303310%_
                   (lambda (_%value303442%_ _%target303443%_)
                     (let* ((_%value303452%_ _%value303442%_)
                            (_%target303457%_ _%target303443%_))
                       (set! _%discards303301%_
                             (cons (let* ((_%value303467%_ _%value303452%_)
                                          (_%target303470%_ _%target303457%_)
                                          (_%value303477%_
                                           (let ((_%val303474%_
                                                  _%value303467%_))
                                             _%val303474%_))
                                          (_%target303487%_
                                           (let ((_%val303484%_
                                                  _%target303470%_))
                                             _%val303484%_)))
                                     (gxc#__make-flow-discard
                                      _%value303477%_
                                      _%target303487%_))
                                   _%discards303301%_)))))
                  (_%discard303311%_
                   (lambda (_%value303411%_ _%target303412%_)
                     (let* ((_%value303424%_
                             (let ((_%val303421%_ _%value303411%_))
                               (if (fixnum? _%val303421%_)
                                   _%val303421%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@205.18-205.23"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val303421%_))
                                     '#!void))))
                            (_%target303432%_
                             (let ((_%val303429%_ _%target303412%_))
                               (if (fixnum? _%val303429%_)
                                   _%val303429%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@205.36-205.42"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val303429%_))
                                     '#!void)))))
                       (declare (not safe))
                       (_%__discard303310%_
                        _%value303424%_
                        _%target303432%_)))))
          (let* ((_%result303356%_
                  (let* ((_%graph303313%_ _%graph303285%_)
                         (_%produce303316%_ _%produce303305%_)
                         (_%merge303319%_ _%merge303308%_)
                         (_%discard303322%_ _%discard303311%_)
                         (_%graph303329%_
                          (let ((_%val303326%_ _%graph303313%_))
                            _%val303326%_))
                         (_%produce303340%_
                          (let ((_%val303337%_ _%produce303316%_))
                            _%val303337%_))
                         (_%merge303346%_
                          (let ((_%val303343%_ _%merge303319%_))
                            _%val303343%_))
                         (_%discard303352%_
                          (let ((_%val303349%_ _%discard303322%_))
                            _%val303349%_)))
                    (gxc#__fold-flow-values
                     _%graph303329%_
                     _%produce303340%_
                     _%merge303346%_
                     _%discard303352%_)))
                 (_%graph303359%_ _%graph303285%_)
                 (_%definitions303362%_ (reverse! _%definitions303298%_))
                 (_%discards303365%_ (reverse! _%discards303301%_))
                 (_%result303368%_ _%result303356%_)
                 (_%graph303375%_
                  (let ((_%val303372%_ _%graph303359%_)) _%val303372%_))
                 (_%definitions303388%_
                  (let ((_%val303383%_ _%definitions303362%_))
                    (if (let () (##fast-call list-of?__1 true _%val303383%_))
                        _%val303383%_
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/optimize-flow
                             'contract:
                             '((lambda (val)
                                 (and (true val) (list-of? true val)))
                               val)
                             'value:
                             _%val303383%_))
                          '#!void))))
                 (_%discards303396%_ _%discards303365%_)
                 (_%result303407%_ _%result303368%_))
            (gxc#__make-flow-values
             _%graph303375%_
             _%definitions303388%_
             _%discards303396%_
             _%result303407%_))))))
  (define gxc#flow-graph-values
    (lambda (_%graph303252%_)
      (let ((_%graph303264%_
             (let ((_%val303261%_ _%graph303252%_))
               (if (##structure-direct-instance-of?
                    _%val303261%_
                    'gxc#flow-graph::t)
                   _%val303261%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@188.26-188.31"
                        'contract:
                        '(flow-graph? val)
                        'value:
                        _%val303261%_))
                     '#!void)))))
        (gxc#__flow-graph-values _%graph303264%_))))
  (define gxc#lower-flow-values
    (lambda (_%stx303234%_)
      (let* ((_%graph303237%_ (gxc#lower-flow-graph _%stx303234%_))
             (_%graph303244%_
              (let ((_%val303241%_ _%graph303237%_)) _%val303241%_)))
        (gxc#__flow-graph-values _%graph303244%_))))
  (define gxc#__verify-flow-values
    (lambda (_%view301769%_)
      (let ((_%view301778%_ _%view301769%_))
        (let ((_%definitions301790%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%producers301791%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%joins301792%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%discards301793%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen301794%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%seen-discards301795%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__register!301801%_
                    (lambda (_%table303101%_ _%key303102%_ _%value303103%_)
                      (let ((_%table303112%_ _%table303101%_))
                        (if (let* ((_%h303130%_ _%table303112%_)
                                   (_%key303133%_ _%key303102%_)
                                   (_%key303154%_
                                    (let ((_%owner303146%_ _%h303130%_)
                                          (_%candidate303148%_ _%key303133%_))
                                      _%candidate303148%_)))
                              (##fast-call
                               __hash-get
                               _%h303130%_
                               _%key303154%_))
                            (let* ((_%where303156%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@225.39-225.48")
                                   (_%origin303159%_ 'register!)
                                   (_%message303162%_
                                    '"duplicate value-flow definition")
                                   (_%irritants303165%_
                                    (cons _%key303102%_ '()))
                                   (_%message303172%_
                                    (let ((_%val303169%_ _%message303162%_))
                                      _%val303169%_))
                                   (_%irritants303185%_ _%irritants303165%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where303156%_
                               _%origin303159%_
                               _%message303172%_
                               _%irritants303185%_))
                            '#!void)
                        (let* ((_%h303194%_ _%table303112%_)
                               (_%key303197%_ _%key303102%_)
                               (_%value303200%_ _%value303103%_)
                               (_%key303222%_
                                (let ((_%owner303214%_ _%h303194%_)
                                      (_%candidate303216%_ _%key303197%_))
                                  _%candidate303216%_))
                               (_%value303232%_
                                (let ((_%owner303224%_ _%h303194%_)
                                      (_%candidate303226%_ _%value303200%_))
                                  _%candidate303226%_)))
                          (##fast-call
                           __hash-put!
                           _%h303194%_
                           _%key303222%_
                           _%value303232%_)))))
                   (_%register!301802%_
                    (lambda (_%table303078%_ _%key303079%_ _%value303080%_)
                      (let ((_%table303089%_
                             (let ((_g308890_ _%table303078%_))
                               (if (##structure-direct-instance-of?
                                    _g308890_
                                    'HashTable::t)
                                   _g308890_
                                   (let ()
                                     (##fast-call
                                      cast-adapt
                                      HashTable::interface
                                      _g308890_))))))
                        (declare (not safe))
                        (_%__register!301801%_
                         _%table303089%_
                         _%key303079%_
                         _%value303080%_))))
                   (_%__use301804%_
                    (lambda (_%value302947%_)
                      (let ((_%value302956%_ _%value302947%_))
                        (if (let* ((_%h302974%_ _%seen301794%_)
                                   (_%key302977%_
                                    (##unchecked-structure-ref
                                     _%value302956%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%key302998%_
                                    (let ((_%owner302990%_ _%h302974%_)
                                          (_%candidate302992%_ _%key302977%_))
                                      _%candidate302992%_)))
                              (##fast-call
                               __hash-get
                               _%h302974%_
                               _%key302998%_))
                            (let* ((_%where303000%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@228.43-228.46")
                                   (_%origin303003%_ 'use)
                                   (_%message303006%_
                                    '"shared value-flow definition")
                                   (_%irritants303009%_
                                    (cons (##unchecked-structure-ref
                                           _%value302956%_
                                           '1
                                           '#f
                                           '#f)
                                          '()))
                                   (_%message303016%_
                                    (let ((_%val303013%_ _%message303006%_))
                                      _%val303013%_))
                                   (_%irritants303029%_ _%irritants303009%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where303000%_
                               _%origin303003%_
                               _%message303016%_
                               _%irritants303029%_))
                            '#!void)
                        (let* ((_%h303038%_ _%seen301794%_)
                               (_%key303041%_
                                (##unchecked-structure-ref
                                 _%value302956%_
                                 '1
                                 '#f
                                 '#f))
                               (_%value303044%_ '#t)
                               (_%key303066%_
                                (let ((_%owner303058%_ _%h303038%_)
                                      (_%candidate303060%_ _%key303041%_))
                                  _%candidate303060%_))
                               (_%value303076%_
                                (let ((_%owner303068%_ _%h303038%_)
                                      (_%candidate303070%_ _%value303044%_))
                                  _%candidate303070%_)))
                          (##fast-call
                           __hash-put!
                           _%h303038%_
                           _%key303066%_
                           _%value303076%_))
                        (##unchecked-structure-ref
                         _%value302956%_
                         '1
                         '#f
                         '#f))))
                   (_%use301805%_
                    (lambda (_%value302923%_)
                      (let ((_%value302935%_
                             (let ((_%val302932%_ _%value302923%_))
                               (if (##structure-instance-of?
                                    _%val302932%_
                                    'gxc#flow-value::t)
                                   _%val302932%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@227.16-227.21"
                                        'contract:
                                        '(flow-value? val)
                                        'value:
                                        _%val302932%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__use301804%_ _%value302935%_))))
                   (_%__produce301807%_
                    (lambda (_%block302817%_)
                      (let* ((_%block302826%_ _%block302817%_)
                             (_%value302910%_
                              (let ((_%val302907%_
                                     (let ((_%$e302870%_
                                            (let* ((_%h302844%_
                                                    _%producers301791%_)
                                                   (_%key302847%_
                                                    _%block302826%_)
                                                   (_%key302868%_
                                                    (let ((_%owner302860%_
                                                           _%h302844%_)
                                                          (_%candidate302862%_
                                                           _%key302847%_))
                                                      _%candidate302862%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h302844%_
                                               _%key302868%_))))
                                       (if _%$e302870%_
                                           _%$e302870%_
                                           (let* ((_%where302873%_
                                                   '"\"gerbil/compiler/optimize-flow.ss\"@233.24-233.31")
                                                  (_%origin302876%_ 'produce)
                                                  (_%message302879%_
                                                   '"missing bundle producer")
                                                  (_%irritants302882%_
                                                   (cons _%block302826%_ '()))
                                                  (_%message302889%_
                                                   (let ((_%val302886%_
                                                          _%message302879%_))
                                                     _%val302886%_))
                                                  (_%irritants302903%_
                                                   _%irritants302882%_))
                                             (##fast-call
                                              gxc#__raise-compiler-bug
                                              _%where302873%_
                                              _%origin302876%_
                                              _%message302889%_
                                              _%irritants302903%_))))))
                                (if (##structure-direct-instance-of?
                                     _%val302907%_
                                     'gxc#flow-bundle::t)
                                    _%val302907%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@232.15-233.65"
                                         'contract:
                                         '(flow-bundle? val)
                                         'value:
                                         _%val302907%_))
                                      '#!void))))
                             (_%value302917%_
                              (let ((_%val302914%_ _%value302910%_))
                                _%val302914%_)))
                        (declare (not safe))
                        (_%__use301804%_ _%value302917%_))))
                   (_%produce301808%_
                    (lambda (_%block302793%_)
                      (let ((_%block302805%_
                             (let ((_%val302802%_ _%block302793%_))
                               (if (fixnum? _%val302802%_)
                                   _%val302802%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@231.20-231.25"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val302802%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__produce301807%_ _%block302805%_))))
                   (_%__merge301810%_
                    (lambda (_%branch302546%_
                             _%K-arm302547%_
                             _%K302548%_
                             _%E-arm302549%_
                             _%E302550%_)
                      (let* ((_%branch302559%_ _%branch302546%_)
                             (_%K-arm302564%_ _%K-arm302547%_)
                             (_%K302567%_ _%K302548%_)
                             (_%E-arm302570%_ _%E-arm302549%_)
                             (_%E302573%_ _%E302550%_)
                             (_%node302652%_
                              (let ((_%$e302615%_
                                     (let* ((_%h302589%_ _%joins301792%_)
                                            (_%key302592%_ _%branch302559%_)
                                            (_%key302613%_
                                             (let ((_%owner302605%_
                                                    _%h302589%_)
                                                   (_%candidate302607%_
                                                    _%key302592%_))
                                               _%candidate302607%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h302589%_
                                        _%key302613%_))))
                                (if _%$e302615%_
                                    _%$e302615%_
                                    (let* ((_%where302618%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@237.28-237.33")
                                           (_%origin302621%_ 'merge)
                                           (_%message302624%_
                                            '"missing bundle join")
                                           (_%irritants302627%_
                                            (cons _%branch302559%_ '()))
                                           (_%message302634%_
                                            (let ((_%val302631%_
                                                   _%message302624%_))
                                              _%val302631%_))
                                           (_%irritants302648%_
                                            _%irritants302627%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where302618%_
                                       _%origin302621%_
                                       _%message302634%_
                                       _%irritants302648%_)))))
                             (_%node302657%_
                              (let ((_%val302654%_ _%node302652%_))
                                (if (##structure-direct-instance-of?
                                     _%val302654%_
                                     'gxc#flow-value-join::t)
                                    _%val302654%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@236.15-236.19"
                                         'contract:
                                         '(flow-value-join? val)
                                         'value:
                                         _%val302654%_))
                                      '#!void)))))
                        (let ((_%expected302729%_
                               (let* ((_%inputs302714%_
                                       (let* ((_%K-arm302661%_ _%K-arm302564%_)
                                              (_%K302664%_ _%K302567%_)
                                              (_%E-arm302667%_ _%E-arm302570%_)
                                              (_%E302670%_ _%E302573%_)
                                              (_%K-arm302677%_
                                               (let ((_%val302674%_
                                                      _%K-arm302661%_))
                                                 _%val302674%_))
                                              (_%K302693%_ _%K302664%_)
                                              (_%E-arm302699%_
                                               (let ((_%val302696%_
                                                      _%E-arm302667%_))
                                                 _%val302696%_))
                                              (_%E302710%_ _%E302670%_))
                                         (gxc#__flow-value-inputs
                                          _%K-arm302677%_
                                          _%K302693%_
                                          _%E-arm302699%_
                                          _%E302710%_)))
                                      (_%inputs302723%_ _%inputs302714%_))
                                 (gxc#__flow-value-input-pairs
                                  _%inputs302723%_))))
                          (if (equal? (let* ((_%inputs302732%_
                                              (##unchecked-structure-ref
                                               _%node302657%_
                                               '3
                                               '#f
                                               '#f))
                                             (_%inputs302741%_
                                              _%inputs302732%_))
                                        (gxc#__flow-value-input-pairs
                                         _%inputs302741%_))
                                      _%expected302729%_)
                              '#!void
                              (let* ((_%where302747%_
                                      '"\"gerbil/compiler/optimize-flow.ss\"@240.18-240.23")
                                     (_%origin302750%_ 'merge)
                                     (_%message302753%_
                                      '"invalid bundle join inputs")
                                     (_%irritants302756%_
                                      (cons _%node302657%_
                                            (cons _%expected302729%_ '())))
                                     (_%message302763%_
                                      (let ((_%val302760%_ _%message302753%_))
                                        _%val302760%_))
                                     (_%irritants302776%_ _%irritants302756%_))
                                (##fast-call
                                 gxc#__raise-compiler-bug
                                 _%where302747%_
                                 _%origin302750%_
                                 _%message302763%_
                                 _%irritants302776%_))))
                        (let* ((_%value302780%_ _%node302657%_)
                               (_%value302787%_
                                (let ((_%val302784%_ _%value302780%_))
                                  _%val302784%_)))
                          (declare (not safe))
                          (_%__use301804%_ _%value302787%_)))))
                   (_%merge301811%_
                    (lambda (_%branch302484%_
                             _%K-arm302485%_
                             _%K302486%_
                             _%E-arm302487%_
                             _%E302488%_)
                      (let* ((_%branch302500%_
                              (let ((_%val302497%_ _%branch302484%_))
                                (if (fixnum? _%val302497%_)
                                    _%val302497%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.18-234.24"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val302497%_))
                                      '#!void))))
                             (_%K-arm302508%_
                              (let ((_%val302505%_ _%K-arm302485%_))
                                (if (fixnum? _%val302505%_)
                                    _%val302505%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.37-234.42"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val302505%_))
                                      '#!void))))
                             (_%K302519%_
                              (let ((_%val302511%_ _%K302486%_))
                                (if (or (not _%val302511%_)
                                        (fixnum? _%val302511%_))
                                    _%val302511%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@234.55-234.56"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val302511%_))
                                      '#!void))))
                             (_%E-arm302525%_
                              (let ((_%val302522%_ _%E-arm302487%_))
                                (if (fixnum? _%val302522%_)
                                    _%val302522%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@235.18-235.23"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val302522%_))
                                      '#!void))))
                             (_%E302536%_
                              (let ((_%val302528%_ _%E302488%_))
                                (if (or (not _%val302528%_)
                                        (fixnum? _%val302528%_))
                                    _%val302528%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@235.36-235.37"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val302528%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__merge301810%_
                         _%branch302500%_
                         _%K-arm302508%_
                         _%K302519%_
                         _%E-arm302525%_
                         _%E302536%_))))
                   (_%__discard301813%_
                    (lambda (_%value302330%_ _%target302331%_)
                      (let* ((_%value302340%_ _%value302330%_)
                             (_%target302345%_ _%target302331%_)
                             (_%node302424%_
                              (let ((_%$e302387%_
                                     (let* ((_%h302361%_ _%discards301793%_)
                                            (_%key302364%_ _%value302340%_)
                                            (_%key302385%_
                                             (let ((_%owner302377%_
                                                    _%h302361%_)
                                                   (_%candidate302379%_
                                                    _%key302364%_))
                                               _%candidate302379%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h302361%_
                                        _%key302385%_))))
                                (if _%$e302387%_
                                    _%$e302387%_
                                    (let* ((_%where302390%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@244.28-244.35")
                                           (_%origin302393%_ 'discard)
                                           (_%message302396%_
                                            '"missing bundle discard")
                                           (_%irritants302399%_
                                            (cons _%value302340%_
                                                  (cons _%target302345%_ '())))
                                           (_%message302406%_
                                            (let ((_%val302403%_
                                                   _%message302396%_))
                                              _%val302403%_))
                                           (_%irritants302420%_
                                            _%irritants302399%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where302390%_
                                       _%origin302393%_
                                       _%message302406%_
                                       _%irritants302420%_)))))
                             (_%node302429%_
                              (let ((_%val302426%_ _%node302424%_))
                                (if (##structure-direct-instance-of?
                                     _%val302426%_
                                     'gxc#flow-discard::t)
                                    _%val302426%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@243.15-243.19"
                                         'contract:
                                         '(flow-discard? val)
                                         'value:
                                         _%val302426%_))
                                      '#!void)))))
                        (if (eqv? (##unchecked-structure-ref
                                   _%node302429%_
                                   '2
                                   '#f
                                   '#f)
                                  _%target302345%_)
                            '#!void
                            (let* ((_%where302433%_
                                    '"\"gerbil/compiler/optimize-flow.ss\"@246.16-246.23")
                                   (_%origin302436%_ 'discard)
                                   (_%message302439%_
                                    '"invalid bundle discard target")
                                   (_%irritants302442%_
                                    (cons _%node302429%_
                                          (cons _%target302345%_ '())))
                                   (_%message302449%_
                                    (let ((_%val302446%_ _%message302439%_))
                                      _%val302446%_))
                                   (_%irritants302462%_ _%irritants302442%_))
                              (##fast-call
                               gxc#__raise-compiler-bug
                               _%where302433%_
                               _%origin302436%_
                               _%message302449%_
                               _%irritants302462%_)))
                        (let* ((_%table302466%_ _%seen-discards301795%_)
                               (_%key302469%_ _%value302340%_)
                               (_%value302472%_ '#t)
                               (_%table302476%_ _%table302466%_))
                          (declare (not safe))
                          (_%__register!301801%_
                           _%table302476%_
                           _%key302469%_
                           _%value302472%_)))))
                   (_%discard301814%_
                    (lambda (_%value302299%_ _%target302300%_)
                      (let* ((_%value302312%_
                              (let ((_%val302309%_ _%value302299%_))
                                (if (fixnum? _%val302309%_)
                                    _%val302309%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@242.20-242.25"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val302309%_))
                                      '#!void))))
                             (_%target302320%_
                              (let ((_%val302317%_ _%target302300%_))
                                (if (fixnum? _%val302317%_)
                                    _%val302317%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@242.38-242.44"
                                         'contract:
                                         '(fixnum? val)
                                         'value:
                                         _%val302317%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__discard301813%_
                         _%value302312%_
                         _%target302320%_)))))
            (for-each
             (lambda (_%node301816%_)
               (let ((_%node301828%_
                      (let ((_%val301825%_ _%node301816%_))
                        (if (##structure-instance-of?
                             _%val301825%_
                             'gxc#flow-value::t)
                            _%val301825%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@249.17-249.21"
                                 'contract:
                                 '(flow-value? val)
                                 'value:
                                 _%val301825%_))
                              '#!void)))))
                 (if (##fx< (##unchecked-structure-ref
                             _%node301828%_
                             '1
                             '#f
                             '#f)
                            '0)
                     (let* ((_%where301840%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@250.34-250.52")
                            (_%origin301843%_ 'verify-flow-values)
                            (_%message301846%_ '"negative value id")
                            (_%irritants301849%_
                             (cons (##unchecked-structure-ref
                                    _%node301828%_
                                    '1
                                    '#f
                                    '#f)
                                   '()))
                            (_%message301856%_
                             (let ((_%val301853%_ _%message301846%_))
                               _%val301853%_))
                            (_%irritants301870%_ _%irritants301849%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where301840%_
                        _%origin301843%_
                        _%message301856%_
                        _%irritants301870%_))
                     '#!void)
                 (let* ((_%table301874%_ _%definitions301790%_)
                        (_%key301877%_
                         (##unchecked-structure-ref _%node301828%_ '1 '#f '#f))
                        (_%value301880%_ _%node301828%_)
                        (_%table301884%_ _%table301874%_))
                   (declare (not safe))
                   (_%__register!301801%_
                    _%table301884%_
                    _%key301877%_
                    _%value301880%_))
                 (if (##structure-direct-instance-of?
                      _%node301828%_
                      'gxc#flow-bundle::t)
                     (let* ((_%node301896%_
                             (let ((_%val301893%_ _%node301828%_))
                               _%val301893%_))
                            (_%table301900%_ _%producers301791%_)
                            (_%key301903%_
                             (##unchecked-structure-ref
                              _%node301896%_
                              '2
                              '#f
                              '#f))
                            (_%value301906%_ _%node301896%_)
                            (_%table301910%_ _%table301900%_))
                       (declare (not safe))
                       (_%__register!301801%_
                        _%table301910%_
                        _%key301903%_
                        _%value301906%_))
                     (if (##structure-direct-instance-of?
                          _%node301828%_
                          'gxc#flow-value-join::t)
                         (let* ((_%node301922%_
                                 (let ((_%val301919%_ _%node301828%_))
                                   _%val301919%_))
                                (_%table301926%_ _%joins301792%_)
                                (_%key301929%_
                                 (##unchecked-structure-ref
                                  _%node301922%_
                                  '2
                                  '#f
                                  '#f))
                                (_%value301932%_ _%node301922%_)
                                (_%table301936%_ _%table301926%_))
                           (declare (not safe))
                           (_%__register!301801%_
                            _%table301936%_
                            _%key301929%_
                            _%value301932%_))
                         (let* ((_%where301945%_
                                 '"\"gerbil/compiler/optimize-flow.ss\"@257.21-257.39")
                                (_%origin301948%_ 'verify-flow-values)
                                (_%message301951%_
                                 '"invalid bundle definition")
                                (_%irritants301954%_ (cons _%node301828%_ '()))
                                (_%message301961%_
                                 (let ((_%val301958%_ _%message301951%_))
                                   _%val301958%_))
                                (_%irritants301975%_ _%irritants301954%_))
                           (##fast-call
                            gxc#__raise-compiler-bug
                            _%where301945%_
                            _%origin301948%_
                            _%message301961%_
                            _%irritants301975%_))))))
             (##unchecked-structure-ref _%view301778%_ '2 '#f '#f))
            (for-each
             (lambda (_%node301979%_)
               (let ((_%node301991%_
                      (let ((_%val301988%_ _%node301979%_))
                        (if (##structure-direct-instance-of?
                             _%val301988%_
                             'gxc#flow-discard::t)
                            _%val301988%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@260.17-260.21"
                                 'contract:
                                 '(flow-discard? val)
                                 'value:
                                 _%val301988%_))
                              '#!void)))))
                 (if (let* ((_%h302009%_ _%definitions301790%_)
                            (_%key302012%_
                             (##unchecked-structure-ref
                              _%node301991%_
                              '1
                              '#f
                              '#f))
                            (_%key302033%_
                             (let ((_%owner302025%_ _%h302009%_)
                                   (_%candidate302027%_ _%key302012%_))
                               _%candidate302027%_)))
                       (##fast-call __hash-get _%h302009%_ _%key302033%_))
                     '#!void
                     (let* ((_%where302035%_
                             '"\"gerbil/compiler/optimize-flow.ss\"@262.16-262.34")
                            (_%origin302038%_ 'verify-flow-values)
                            (_%message302041%_ '"undefined discarded bundle")
                            (_%irritants302044%_
                             (cons (##unchecked-structure-ref
                                    _%node301991%_
                                    '1
                                    '#f
                                    '#f)
                                   '()))
                            (_%message302051%_
                             (let ((_%val302048%_ _%message302041%_))
                               _%val302048%_))
                            (_%irritants302064%_ _%irritants302044%_))
                       (##fast-call
                        gxc#__raise-compiler-bug
                        _%where302035%_
                        _%origin302038%_
                        _%message302051%_
                        _%irritants302064%_)))
                 (let* ((_%table302068%_ _%discards301793%_)
                        (_%key302071%_
                         (##unchecked-structure-ref _%node301991%_ '1 '#f '#f))
                        (_%value302074%_ _%node301991%_)
                        (_%table302078%_ _%table302068%_))
                   (declare (not safe))
                   (_%__register!301801%_
                    _%table302078%_
                    _%key302071%_
                    _%value302074%_))))
             (##unchecked-structure-ref _%view301778%_ '3 '#f '#f))
            (let ((_%result302129%_
                   (let* ((_%graph302086%_
                           (##unchecked-structure-ref
                            _%view301778%_
                            '1
                            '#f
                            '#f))
                          (_%produce302089%_ _%produce301808%_)
                          (_%merge302092%_ _%merge301811%_)
                          (_%discard302095%_ _%discard301814%_)
                          (_%graph302102%_
                           (let ((_%val302099%_ _%graph302086%_))
                             _%val302099%_))
                          (_%produce302113%_
                           (let ((_%val302110%_ _%produce302089%_))
                             _%val302110%_))
                          (_%merge302119%_
                           (let ((_%val302116%_ _%merge302092%_))
                             _%val302116%_))
                          (_%discard302125%_
                           (let ((_%val302122%_ _%discard302095%_))
                             _%val302122%_)))
                     (gxc#__fold-flow-values
                      _%graph302102%_
                      _%produce302113%_
                      _%merge302119%_
                      _%discard302125%_))))
              (if (eqv? _%result302129%_
                        (##unchecked-structure-ref _%view301778%_ '4 '#f '#f))
                  '#!void
                  (let* ((_%where302132%_
                          '"\"gerbil/compiler/optimize-flow.ss\"@267.14-267.32")
                         (_%origin302135%_ 'verify-flow-values)
                         (_%message302138%_ '"invalid returned bundle")
                         (_%irritants302141%_
                          (cons (##unchecked-structure-ref
                                 _%view301778%_
                                 '4
                                 '#f
                                 '#f)
                                (cons _%result302129%_ '())))
                         (_%message302148%_
                          (let ((_%val302145%_ _%message302138%_))
                            _%val302145%_))
                         (_%irritants302161%_ _%irritants302141%_))
                    (##fast-call
                     gxc#__raise-compiler-bug
                     _%where302132%_
                     _%origin302135%_
                     _%message302148%_
                     _%irritants302161%_))))
            (if (##fx= (let ((_%h302170%_ _%definitions301790%_))
                         (##fast-call __hash-length _%h302170%_))
                       (let ((_%h302187%_ _%seen301794%_))
                         (##fast-call __hash-length _%h302187%_)))
                '#!void
                (let* ((_%where302199%_
                        '"\"gerbil/compiler/optimize-flow.ss\"@269.12-269.30")
                       (_%origin302202%_ 'verify-flow-values)
                       (_%message302205%_ '"orphan bundle definitions")
                       (_%irritants302208%_ (cons _%view301778%_ '()))
                       (_%message302215%_
                        (let ((_%val302212%_ _%message302205%_))
                          _%val302212%_))
                       (_%irritants302228%_ _%irritants302208%_))
                  (##fast-call
                   gxc#__raise-compiler-bug
                   _%where302199%_
                   _%origin302202%_
                   _%message302215%_
                   _%irritants302228%_)))
            (if (##fx= (let ((_%h302237%_ _%discards301793%_))
                         (##fast-call __hash-length _%h302237%_))
                       (let ((_%h302254%_ _%seen-discards301795%_))
                         (##fast-call __hash-length _%h302254%_)))
                '#!void
                (let* ((_%where302266%_
                        '"\"gerbil/compiler/optimize-flow.ss\"@271.12-271.30")
                       (_%origin302269%_ 'verify-flow-values)
                       (_%message302272%_ '"orphan bundle discards")
                       (_%irritants302275%_ (cons _%view301778%_ '()))
                       (_%message302282%_
                        (let ((_%val302279%_ _%message302272%_))
                          _%val302279%_))
                       (_%irritants302295%_ _%irritants302275%_))
                  (##fast-call
                   gxc#__raise-compiler-bug
                   _%where302266%_
                   _%origin302269%_
                   _%message302282%_
                   _%irritants302295%_)))
            '#t)))))
  (define gxc#verify-flow-values
    (lambda (_%view301745%_)
      (let ((_%view301757%_
             (let ((_%val301754%_ _%view301745%_))
               (if (##structure-direct-instance-of?
                    _%val301754%_
                    'gxc#flow-values::t)
                   _%val301754%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@217.27-217.31"
                        'contract:
                        '(flow-values? val)
                        'value:
                        _%val301754%_))
                     '#!void)))))
        (gxc#__verify-flow-values _%view301757%_))))
  (define gxc#__flow-values->syntax
    (lambda (_%view301697%_)
      (let ((_%view301706%_ _%view301697%_))
        (let* ((_%view301718%_ _%view301706%_)
               (_%view301725%_
                (let ((_%val301722%_ _%view301718%_)) _%val301722%_)))
          (gxc#__verify-flow-values _%view301725%_))
        (let* ((_%graph301732%_
                (##unchecked-structure-ref _%view301706%_ '1 '#f '#f))
               (_%graph301739%_
                (let ((_%val301736%_ _%graph301732%_)) _%val301736%_)))
          (gxc#__flow-graph->syntax _%graph301739%_)))))
  (define gxc#flow-values->syntax
    (lambda (_%view301673%_)
      (let ((_%view301685%_
             (let ((_%val301682%_ _%view301673%_))
               (if (##structure-direct-instance-of?
                    _%val301682%_
                    'gxc#flow-values::t)
                   _%val301682%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-flow.ss\"@274.28-274.32"
                        'contract:
                        '(flow-values? val)
                        'value:
                        _%val301682%_))
                     '#!void)))))
        (gxc#__flow-values->syntax _%view301685%_))))
  (define gxc#flow-analysis::t
    (let ((__tmp308939 (list))
          (__tmp308938
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#flow-analysis::t
       'flow-analysis
       __tmp308939
       '(entries exits normal)
       __tmp308938
       '#f)))
  (define gxc#flow-analysis?
    (let () (##fast-call __make-class-predicate gxc#flow-analysis::t)))
  (define gxc#flow-analysis-entries
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'entries)))
  (define gxc#flow-analysis-exits
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'exits)))
  (define gxc#flow-analysis-normal
    (let ()
      (##fast-call __make-class-slot-accessor gxc#flow-analysis::t 'normal)))
  (define gxc#flow-analysis-unchecked-entries-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'entries)))
  (define gxc#flow-analysis-unchecked-exits-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'exits)))
  (define gxc#flow-analysis-unchecked-normal-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#flow-analysis::t 'normal)))
  (define gxc#&flow-analysis-entries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'entries)))
  (define gxc#&flow-analysis-exits
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'exits)))
  (define gxc#&flow-analysis-normal
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#flow-analysis::t
       'normal)))
  (define gxc#&flow-analysis-unchecked-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'entries)))
  (define gxc#&flow-analysis-unchecked-exits-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'exits)))
  (define gxc#&flow-analysis-unchecked-normal-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#flow-analysis::t
       'normal)))
  (define gxc#__make-flow-analysis
    (lambda (_%entries301644%_ _%exits301645%_ _%normal301646%_)
      (let* ((_%entries301655%_ _%entries301644%_)
             (_%exits301660%_ _%exits301645%_)
             (_%normal301663%_ _%normal301646%_))
        (##structure
         gxc#flow-analysis::t
         _%entries301655%_
         _%exits301660%_
         _%normal301663%_))))
  (define gxc#make-flow-analysis
    (lambda (_%entries301605%_ _%exits301606%_ _%normal301607%_)
      (let* ((_%entries301616%_
              (let ((_g308892_ _%entries301605%_))
                (if (##structure-direct-instance-of? _g308892_ 'HashTable::t)
                    _g308892_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g308892_)))))
             (_%exits301621%_
              (let ((_g308893_ _%exits301606%_))
                (if (##structure-direct-instance-of? _g308893_ 'HashTable::t)
                    _g308893_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g308893_)))))
             (_%normal301634%_
              (let ((_%val301624%_ _%normal301607%_))
                (if (or (not _%val301624%_)
                        (let () (##fast-call list-of?__1 true _%val301624%_)))
                    _%val301624%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         'value:
                         _%val301624%_))
                      '#!void)))))
        (gxc#__make-flow-analysis
         _%entries301616%_
         _%exits301621%_
         _%normal301634%_))))
  (define gxc#__flow-analysis-entries-set!
    (lambda (_%$obj301580%_ _%entries301581%_)
      (let* ((_%$obj301590%_ _%$obj301580%_)
             (_%entries301595%_ _%entries301581%_))
        (##unchecked-structure-set!
         _%$obj301590%_
         _%entries301595%_
         '1
         '#f
         '#f))))
  (define gxc#flow-analysis-entries-set!
    (lambda (_%$obj301551%_ _%entries301552%_)
      (let* ((_%$obj301565%_
              (let ((_%val301562%_ _%$obj301551%_))
                (if (##structure-direct-instance-of?
                     _%val301562%_
                     'gxc#flow-analysis::t)
                    _%val301562%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-analysis? val)
                         'value:
                         _%val301562%_))
                      '#!void))))
             (_%entries301570%_
              (let ((_g308894_ _%entries301552%_))
                (if (##structure-direct-instance-of? _g308894_ 'HashTable::t)
                    _g308894_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g308894_))))))
        (gxc#__flow-analysis-entries-set! _%$obj301565%_ _%entries301570%_))))
  (define gxc#__flow-analysis-exits-set!
    (lambda (_%$obj301526%_ _%exits301527%_)
      (let* ((_%$obj301536%_ _%$obj301526%_) (_%exits301541%_ _%exits301527%_))
        (##unchecked-structure-set!
         _%$obj301536%_
         _%exits301541%_
         '2
         '#f
         '#f))))
  (define gxc#flow-analysis-exits-set!
    (lambda (_%$obj301497%_ _%exits301498%_)
      (let* ((_%$obj301511%_
              (let ((_%val301508%_ _%$obj301497%_))
                (if (##structure-direct-instance-of?
                     _%val301508%_
                     'gxc#flow-analysis::t)
                    _%val301508%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-analysis? val)
                         'value:
                         _%val301508%_))
                      '#!void))))
             (_%exits301516%_
              (let ((_g308895_ _%exits301498%_))
                (if (##structure-direct-instance-of? _g308895_ 'HashTable::t)
                    _g308895_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g308895_))))))
        (gxc#__flow-analysis-exits-set! _%$obj301511%_ _%exits301516%_))))
  (define gxc#__flow-analysis-normal-set!
    (lambda (_%$obj301472%_ _%normal301473%_)
      (let* ((_%$obj301482%_ _%$obj301472%_)
             (_%normal301487%_ _%normal301473%_))
        (##unchecked-structure-set!
         _%$obj301482%_
         _%normal301487%_
         '3
         '#f
         '#f))))
  (define gxc#flow-analysis-normal-set!
    (lambda (_%$obj301432%_ _%normal301434%_)
      (let* ((_%$obj301447%_
              (let ((_%val301444%_ _%$obj301432%_))
                (if (##structure-direct-instance-of?
                     _%val301444%_
                     'gxc#flow-analysis::t)
                    _%val301444%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '(flow-analysis? val)
                         'value:
                         _%val301444%_))
                      '#!void))))
             (_%normal301462%_
              (let ((_%val301452%_ _%normal301434%_))
                (if (or (not _%val301452%_)
                        (let () (##fast-call list-of?__1 true _%val301452%_)))
                    _%val301452%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-flow
                         'contract:
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         'value:
                         _%val301452%_))
                      '#!void)))))
        (gxc#__flow-analysis-normal-set! _%$obj301447%_ _%normal301462%_))))
  (define gxc#__analyze-flow-graph__%
    (lambda (_%graph300485%_
             _%incoming300486%_
             _%transfer300487%_
             _%split300488%_
             _%join300489%_
             _%visit300490%_)
      (let* ((_%graph300499%_ _%graph300485%_)
             (_%incoming300504%_ _%incoming300486%_)
             (_%transfer300507%_ _%transfer300487%_)
             (_%split300510%_ _%split300488%_)
             (_%join300513%_ _%join300489%_))
        (let* ((_%graph300523%_ _%graph300499%_)
               (_%graph300530%_
                (let ((_%val300527%_ _%graph300523%_)) _%val300527%_)))
          (gxc#__verify-flow-graph _%graph300530%_))
        (let ((_%blocks300537%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%entries300538%_
               (let () (declare (not safe)) (make-hash-table-eq)))
              (_%exits300539%_
               (let () (declare (not safe)) (make-hash-table-eq))))
          (letrec ((_%__lookup300544%_
                    (lambda (_%id301321%_)
                      (let* ((_%id301330%_ _%id301321%_)
                             (_%val301411%_
                              (let ((_%$e301374%_
                                     (let* ((_%h301348%_ _%blocks300537%_)
                                            (_%key301351%_ _%id301330%_)
                                            (_%key301372%_
                                             (let ((_%owner301364%_
                                                    _%h301348%_)
                                                   (_%candidate301366%_
                                                    _%key301351%_))
                                               _%candidate301366%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h301348%_
                                        _%key301372%_))))
                                (if _%$e301374%_
                                    _%$e301374%_
                                    (let* ((_%where301377%_
                                            '"\"gerbil/compiler/optimize-flow.ss\"@301.40-301.46")
                                           (_%origin301380%_ 'lookup)
                                           (_%message301383%_
                                            '"missing flow block")
                                           (_%irritants301386%_
                                            (cons _%id301330%_ '()))
                                           (_%message301393%_
                                            (let ((_%val301390%_
                                                   _%message301383%_))
                                              _%val301390%_))
                                           (_%irritants301407%_
                                            _%irritants301386%_))
                                      (##fast-call
                                       gxc#__raise-compiler-bug
                                       _%where301377%_
                                       _%origin301380%_
                                       _%message301393%_
                                       _%irritants301407%_))))))
                        (if (##structure-direct-instance-of?
                             _%val301411%_
                             'gxc#flow-block::t)
                            _%val301411%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 '"\"gerbil/compiler/optimize-flow.ss\"@301.10-301.72"
                                 'contract:
                                 '(flow-block? val)
                                 'value:
                                 _%val301411%_))
                              '#!void)))))
                   (_%lookup300545%_
                    (lambda (_%id301297%_)
                      (let ((_%id301309%_
                             (let ((_%val301306%_ _%id301297%_))
                               (if (fixnum? _%val301306%_)
                                   _%val301306%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        '"\"gerbil/compiler/optimize-flow.ss\"@300.19-300.21"
                                        'contract:
                                        '(fixnum? val)
                                        'value:
                                        _%val301306%_))
                                     '#!void)))))
                        (declare (not safe))
                        (_%__lookup300544%_ _%id301309%_))))
                   (_%__walk300547%_
                    (lambda (_%id300759%_ _%stop300760%_ _%path300761%_)
                      (let* ((_%id300770%_ _%id300759%_)
                             (_%stop300775%_ _%stop300760%_)
                             (_%path300778%_ _%path300761%_))
                        (if _%path300778%_
                            (if (eqv? _%id300770%_ _%stop300775%_)
                                _%path300778%_
                                (let* ((_%block300806%_
                                        (let* ((_%id300791%_ _%id300770%_)
                                               (_%id300798%_
                                                (let ((_%val300795%_
                                                       _%id300791%_))
                                                  (if (fixnum? _%val300795%_)
                                                      _%val300795%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (raise-contract-violation-error
                                                           '"contract violation"
                                                           'context:
                                                           'gerbil/compiler/optimize-flow
                                                           'contract:
                                                           '(fixnum? val)
                                                           'value:
                                                           _%val300795%_))
                                                        '#!void)))))
                                          (declare (not safe))
                                          (_%__lookup300544%_ _%id300798%_)))
                                       (_%block300811%_
                                        (let ((_%val300808%_ _%block300806%_))
                                          _%val300808%_)))
                                  (let* ((_%h300820%_ _%entries300538%_)
                                         (_%key300823%_ _%id300770%_)
                                         (_%value300826%_ _%path300778%_)
                                         (_%key300848%_
                                          (let ((_%owner300840%_ _%h300820%_)
                                                (_%candidate300842%_
                                                 _%key300823%_))
                                            _%candidate300842%_))
                                         (_%value300858%_
                                          (let ((_%owner300850%_ _%h300820%_)
                                                (_%candidate300852%_
                                                 _%value300826%_))
                                            _%candidate300852%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h300820%_
                                     _%key300848%_
                                     _%value300858%_))
                                  (let* ((_%exit300860%_
                                          (##unchecked-structure-ref
                                           _%block300811%_
                                           '3
                                           '#f
                                           '#f))
                                         (_%test300862%_
                                          (if (##structure-direct-instance-of?
                                               _%exit300860%_
                                               'gxc#flow-branch::t)
                                              (##unchecked-structure-ref
                                               _%exit300860%_
                                               '1
                                               '#f
                                               '#f)
                                              '#f)))
                                    (if _%visit300490%_
                                        (_%visit300490%_
                                         _%block300811%_
                                         _%path300778%_)
                                        '#!void)
                                    (if (##structure-direct-instance-of?
                                         _%exit300860%_
                                         'gxc#flow-abort::t)
                                        (let ()
                                          (let* ((_%h300875%_ _%exits300539%_)
                                                 (_%key300878%_ _%id300770%_)
                                                 (_%value300881%_ '#f)
                                                 (_%key300903%_
                                                  (let ((_%owner300895%_
                                                         _%h300875%_)
                                                        (_%candidate300897%_
                                                         _%key300878%_))
                                                    _%candidate300897%_))
                                                 (_%value300913%_
                                                  (let ((_%owner300905%_
                                                         _%h300875%_)
                                                        (_%candidate300907%_
                                                         _%value300881%_))
                                                    _%candidate300907%_)))
                                            (##fast-call
                                             __hash-put!
                                             _%h300875%_
                                             _%key300903%_
                                             _%value300913%_))
                                          '#f)
                                        (if (##structure-direct-instance-of?
                                             _%exit300860%_
                                             'gxc#flow-branch::t)
                                            (let* ((_%exit300919%_
                                                    (let ((_%val300916%_
                                                           _%exit300860%_))
                                                      _%val300916%_))
                                                   (_%out300933%_
                                                    (let ((_%val300923%_
                                                           (let ((__tmp308940
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##unchecked-structure-ref
                           _%exit300919%_
                           '1
                           '#f
                           '#f)))
                     (declare (not safe))
                     (_%transfer300507%_ __tmp308940 _%path300778%_))))
              (if (or (not _%val300923%_)
                      (let () (##fast-call list-of?__1 true _%val300923%_)))
                  _%val300923%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       '"\"gerbil/compiler/optimize-flow.ss\"@319.31-319.56"
                       'contract:
                       '((lambda (val)
                           (or (not val)
                               ((lambda (val)
                                  (and (true val) (list-of? true val)))
                                val)))
                         val)
                       'value:
                       _%val300923%_))
                    '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%h300941%_
                                                      _%exits300539%_)
                                                     (_%key300944%_
                                                      _%id300770%_)
                                                     (_%value300947%_
                                                      _%out300933%_)
                                                     (_%key300969%_
                                                      (let ((_%owner300961%_
                                                             _%h300941%_)
                                                            (_%candidate300963%_
                                                             _%key300944%_))
                                                        _%candidate300963%_))
                                                     (_%value300979%_
                                                      (let ((_%owner300971%_
                                                             _%h300941%_)
                                                            (_%candidate300973%_
                                                             _%value300947%_))
                                                        _%candidate300973%_)))
                                                (##fast-call
                                                 __hash-put!
                                                 _%h300941%_
                                                 _%key300969%_
                                                 _%value300979%_))
                                              (if _%out300933%_
                                                  (let ((_g308941_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%split300510%_
                                                            _%test300862%_
                                                            _%out300933%_))))
                                                    (begin
                                                      (let ((_g308942_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g308941_)
                         (##values-length _g308941_)
                         1)))
                (if (not (##fx= _g308942_ 2))
                    (error "Context expects 2 values" _g308942_)))
              (let ((_%K300981%_ (##values-ref _g308941_ 0))
                    (_%E300982%_ (##values-ref _g308941_ 1)))
                (let* ((_%K-out301035%_
                        (let* ((_%id300984%_
                                (##unchecked-structure-ref
                                 _%exit300919%_
                                 '2
                                 '#f
                                 '#f))
                               (_%stop300987%_
                                (##unchecked-structure-ref
                                 _%exit300919%_
                                 '4
                                 '#f
                                 '#f))
                               (_%path300990%_ _%K300981%_)
                               (_%id301002%_ _%id300984%_)
                               (_%stop301018%_ _%stop300987%_)
                               (_%path301031%_
                                (let ((_%val301021%_ _%path300990%_))
                                  (if (or (not _%val301021%_)
                                          (let ()
                                            (##fast-call
                                             list-of?__1
                                             true
                                             _%val301021%_)))
                                      _%val301021%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/compiler/optimize-flow
                                           'contract:
                                           '((lambda (val)
                                               (or (not val)
                                                   ((lambda (val)
                                                      (and (true val)
                                                           (list-of?
                                                            true
                                                            val)))
                                                    val)))
                                             val)
                                           'value:
                                           _%val301021%_))
                                        '#!void)))))
                          (declare (not safe))
                          (_%__walk300547%_
                           _%id301002%_
                           _%stop301018%_
                           _%path301031%_)))
                       (_%E-out301088%_
                        (let* ((_%id301037%_
                                (##unchecked-structure-ref
                                 _%exit300919%_
                                 '3
                                 '#f
                                 '#f))
                               (_%stop301040%_
                                (##unchecked-structure-ref
                                 _%exit300919%_
                                 '4
                                 '#f
                                 '#f))
                               (_%path301043%_ _%E300982%_)
                               (_%id301055%_ _%id301037%_)
                               (_%stop301071%_ _%stop301040%_)
                               (_%path301084%_
                                (let ((_%val301074%_ _%path301043%_))
                                  (if (or (not _%val301074%_)
                                          (let ()
                                            (##fast-call
                                             list-of?__1
                                             true
                                             _%val301074%_)))
                                      _%val301074%_
                                      (begin
                                        (let ()
                                          (declare (not safe))
                                          (raise-contract-violation-error
                                           '"contract violation"
                                           'context:
                                           'gerbil/compiler/optimize-flow
                                           'contract:
                                           '((lambda (val)
                                               (or (not val)
                                                   ((lambda (val)
                                                      (and (true val)
                                                           (list-of?
                                                            true
                                                            val)))
                                                    val)))
                                             val)
                                           'value:
                                           _%val301074%_))
                                        '#!void)))))
                          (declare (not safe))
                          (_%__walk300547%_
                           _%id301055%_
                           _%stop301071%_
                           _%path301084%_)))
                       (_%id301091%_
                        (##unchecked-structure-ref _%exit300919%_ '4 '#f '#f))
                       (_%stop301094%_ _%stop300775%_)
                       (_%path301097%_
                        (let ()
                          (declare (not safe))
                          (_%join300513%_ _%K-out301035%_ _%E-out301088%_)))
                       (_%id301109%_ _%id301091%_)
                       (_%stop301126%_ _%stop301094%_)
                       (_%path301139%_
                        (let ((_%val301129%_ _%path301097%_))
                          (if (or (not _%val301129%_)
                                  (let ()
                                    (##fast-call
                                     list-of?__1
                                     true
                                     _%val301129%_)))
                              _%val301129%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/compiler/optimize-flow
                                   'contract:
                                   '((lambda (val)
                                       (or (not val)
                                           ((lambda (val)
                                              (and (true val)
                                                   (list-of? true val)))
                                            val)))
                                     val)
                                   'value:
                                   _%val301129%_))
                                '#!void)))))
                  (declare (not safe))
                  (_%__walk300547%_
                   _%id301109%_
                   _%stop301126%_
                   _%path301139%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            (let ((_%out301154%_
                                                   (let ((_%val301144%_
                                                          (let ((__tmp308943
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##unchecked-structure-ref
                          _%block300811%_
                          '2
                          '#f
                          '#f)))
                    (declare (not safe))
                    (_%transfer300507%_ __tmp308943 _%path300778%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (or (not _%val301144%_)
                                                             (let ()
                                                               (##fast-call
                                                                list-of?__1
                                                                true
                                                                _%val301144%_)))
                                                         _%val301144%_
                                                         (begin
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (raise-contract-violation-error
                                                              '"contract violation"
                                                              'context:
                                                              '"\"gerbil/compiler/optimize-flow.ss\"@327.29-327.61"
                                                              'contract:
                                                              '((lambda (val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (or (not val)
                              ((lambda (val)
                                 (and (true val) (list-of? true val)))
                               val)))
                        val)
                      'value:
                      _%val301144%_))
                   '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%h301163%_
                                                      _%exits300539%_)
                                                     (_%key301166%_
                                                      _%id300770%_)
                                                     (_%value301169%_
                                                      _%out301154%_)
                                                     (_%key301191%_
                                                      (let ((_%owner301183%_
                                                             _%h301163%_)
                                                            (_%candidate301185%_
                                                             _%key301166%_))
                                                        _%candidate301185%_))
                                                     (_%value301201%_
                                                      (let ((_%owner301193%_
                                                             _%h301163%_)
                                                            (_%candidate301195%_
                                                             _%value301169%_))
                                                        _%candidate301195%_)))
                                                (##fast-call
                                                 __hash-put!
                                                 _%h301163%_
                                                 _%key301191%_
                                                 _%value301201%_))
                                              (if (##structure-direct-instance-of?
                                                   _%exit300860%_
                                                   'gxc#flow-return::t)
                                                  _%out301154%_
                                                  (if (##structure-direct-instance-of?
                                                       _%exit300860%_
                                                       'gxc#flow-next::t)
                                                      (let* ((_%exit301208%_
                                                              (let ((_%val301205%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%exit300860%_))
                        _%val301205%_))
                     (_%id301212%_
                      (##unchecked-structure-ref _%exit301208%_ '1 '#f '#f))
                     (_%stop301215%_ _%stop300775%_)
                     (_%path301218%_ _%out301154%_)
                     (_%id301230%_ _%id301212%_)
                     (_%stop301245%_ _%stop301215%_)
                     (_%path301258%_ _%path301218%_))
                (declare (not safe))
                (_%__walk300547%_ _%id301230%_ _%stop301245%_ _%path301258%_))
              (let* ((_%where301263%_
                      '"\"gerbil/compiler/optimize-flow.ss\"@333.29-333.33")
                     (_%origin301266%_ 'walk)
                     (_%message301269%_ '"invalid flow exit")
                     (_%irritants301272%_ (cons _%exit300860%_ '()))
                     (_%message301279%_
                      (let ((_%val301276%_ _%message301269%_)) _%val301276%_))
                     (_%irritants301293%_ _%irritants301272%_))
                (##fast-call
                 gxc#__raise-compiler-bug
                 _%where301263%_
                 _%origin301266%_
                 _%message301279%_
                 _%irritants301293%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                            '#f))))
                   (_%walk300548%_
                    (lambda (_%id300704%_ _%stop300705%_ _%path300706%_)
                      (let* ((_%id300723%_
                              (let ((_%val300715%_ _%id300704%_))
                                (if (or (not _%val300715%_)
                                        (fixnum? _%val300715%_))
                                    _%val300715%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.17-302.19"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val300715%_))
                                      '#!void))))
                             (_%stop300736%_
                              (let ((_%val300728%_ _%stop300705%_))
                                (if (or (not _%val300728%_)
                                        (fixnum? _%val300728%_))
                                    _%val300728%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.33-302.37"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val) (fixnum? val)))
                                           val)
                                         'value:
                                         _%val300728%_))
                                      '#!void))))
                             (_%path300749%_
                              (let ((_%val300739%_ _%path300706%_))
                                (if (or (not _%val300739%_)
                                        (let ()
                                          (##fast-call
                                           list-of?__1
                                           true
                                           _%val300739%_)))
                                    _%val300739%_
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (raise-contract-violation-error
                                         '"contract violation"
                                         'context:
                                         '"\"gerbil/compiler/optimize-flow.ss\"@302.51-302.55"
                                         'contract:
                                         '((lambda (val)
                                             (or (not val)
                                                 ((lambda (val)
                                                    (and (true val)
                                                         (list-of? true val)))
                                                  val)))
                                           val)
                                         'value:
                                         _%val300739%_))
                                      '#!void)))))
                        (declare (not safe))
                        (_%__walk300547%_
                         _%id300723%_
                         _%stop300736%_
                         _%path300749%_)))))
            (for-each
             (lambda (_%block300550%_)
               (let* ((_%block300562%_
                       (let ((_%val300559%_ _%block300550%_))
                         (if (##structure-direct-instance-of?
                              _%val300559%_
                              'gxc#flow-block::t)
                             _%val300559%_
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  '"\"gerbil/compiler/optimize-flow.ss\"@335.17-335.22"
                                  'contract:
                                  '(flow-block? val)
                                  'value:
                                  _%val300559%_))
                               '#!void))))
                      (_%h300580%_ _%blocks300537%_)
                      (_%key300583%_
                       (##unchecked-structure-ref _%block300562%_ '1 '#f '#f))
                      (_%value300586%_ _%block300562%_)
                      (_%key300608%_
                       (let ((_%owner300600%_ _%h300580%_)
                             (_%candidate300602%_ _%key300583%_))
                         _%candidate300602%_))
                      (_%value300618%_
                       (let ((_%owner300610%_ _%h300580%_)
                             (_%candidate300612%_ _%value300586%_))
                         _%candidate300612%_)))
                 (##fast-call
                  __hash-put!
                  _%h300580%_
                  _%key300608%_
                  _%value300618%_)))
             (##unchecked-structure-ref _%graph300499%_ '2 '#f '#f))
            (let* ((_%entries300620%_ _%entries300538%_)
                   (_%exits300623%_ _%exits300539%_)
                   (_%normal300678%_
                    (let* ((_%id300626%_
                            (##unchecked-structure-ref
                             _%graph300499%_
                             '1
                             '#f
                             '#f))
                           (_%stop300629%_ '#f)
                           (_%path300632%_ _%incoming300504%_)
                           (_%id300644%_ _%id300626%_)
                           (_%stop300661%_ _%stop300629%_)
                           (_%path300674%_ _%path300632%_))
                      (declare (not safe))
                      (_%__walk300547%_
                       _%id300644%_
                       _%stop300661%_
                       _%path300674%_)))
                   (_%entries300682%_ _%entries300620%_)
                   (_%exits300687%_ _%exits300623%_)
                   (_%normal300700%_ _%normal300678%_))
              (gxc#__make-flow-analysis
               _%entries300682%_
               _%exits300687%_
               _%normal300700%_)))))))
  (define gxc#__analyze-flow-graph__0
    (lambda (_%graph301417%_
             _%incoming301418%_
             _%transfer301419%_
             _%split301420%_
             _%join301421%_)
      (let ((_%visit301423%_ '#f))
        (gxc#__analyze-flow-graph__%
         _%graph301417%_
         _%incoming301418%_
         _%transfer301419%_
         _%split301420%_
         _%join301421%_
         _%visit301423%_))))
  (define gxc#__analyze-flow-graph
    (lambda (_g308944_
             _g308945_
             _g308946_
             _g308947_
             _g308948_
             #!optional
             (_g308949_ '#!missing-argument))
      (cond ((##eq? _g308949_ '#!missing-argument)
             (gxc#__analyze-flow-graph__0
              _g308944_
              _g308945_
              _g308946_
              _g308947_
              _g308948_))
            (else
             (gxc#__analyze-flow-graph__%
              _g308944_
              _g308945_
              _g308946_
              _g308947_
              _g308948_
              _g308949_)))))
  (define gxc#analyze-flow-graph__%
    (lambda (_%graph300406%_
             _%incoming300407%_
             _%transfer300408%_
             _%split300409%_
             _%join300410%_
             _%visit300411%_)
      (let* ((_%graph300423%_
              (let ((_%val300420%_ _%graph300406%_))
                (if (##structure-direct-instance-of?
                     _%val300420%_
                     'gxc#flow-graph::t)
                    _%val300420%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@293.27-293.32"
                         'contract:
                         '(flow-graph? val)
                         'value:
                         _%val300420%_))
                      '#!void))))
             (_%incoming300438%_
              (let ((_%val300428%_ _%incoming300407%_))
                (if (or (not _%val300428%_)
                        (let () (##fast-call list-of?__1 true _%val300428%_)))
                    _%val300428%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@293.48-293.56"
                         'contract:
                         '((lambda (val)
                             (or (not val)
                                 ((lambda (val)
                                    (and (true val) (list-of? true val)))
                                  val)))
                           val)
                         'value:
                         _%val300428%_))
                      '#!void))))
             (_%transfer300444%_
              (let ((_%val300441%_ _%transfer300408%_))
                (if (procedure? _%val300441%_)
                    _%val300441%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@294.27-294.35"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val300441%_))
                      '#!void))))
             (_%split300450%_
              (let ((_%val300447%_ _%split300409%_))
                (if (procedure? _%val300447%_)
                    _%val300447%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@294.51-294.56"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val300447%_))
                      '#!void))))
             (_%join300456%_
              (let ((_%val300453%_ _%join300410%_))
                (if (procedure? _%val300453%_)
                    _%val300453%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-flow.ss\"@295.27-295.31"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val300453%_))
                      '#!void)))))
        (gxc#__analyze-flow-graph__%
         _%graph300423%_
         _%incoming300438%_
         _%transfer300444%_
         _%split300450%_
         _%join300456%_
         _%visit300411%_))))
  (define gxc#analyze-flow-graph__0
    (lambda (_%graph300469%_
             _%incoming300470%_
             _%transfer300471%_
             _%split300472%_
             _%join300473%_)
      (let ((_%visit300475%_ '#f))
        (gxc#analyze-flow-graph__%
         _%graph300469%_
         _%incoming300470%_
         _%transfer300471%_
         _%split300472%_
         _%join300473%_
         _%visit300475%_))))
  (define gxc#analyze-flow-graph
    (lambda (_g308950_
             _g308951_
             _g308952_
             _g308953_
             _g308954_
             #!optional
             (_g308955_ '#!missing-argument))
      (cond ((##eq? _g308955_ '#!missing-argument)
             (gxc#analyze-flow-graph__0
              _g308950_
              _g308951_
              _g308952_
              _g308953_
              _g308954_))
            (else
             (gxc#analyze-flow-graph__%
              _g308950_
              _g308951_
              _g308952_
              _g308953_
              _g308954_
              _g308955_)))))
  (define gxc#::flow-roundtrip::t
    (let ((__tmp308957 (list gxc#::basic-xform::t))
          (__tmp308956 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::flow-roundtrip::t
       '::flow-roundtrip
       __tmp308957
       '()
       __tmp308956
       '#f)))
  (define gxc#::flow-roundtrip?
    (let () (##fast-call __make-class-predicate gxc#::flow-roundtrip::t)))
  (define gxc#make-::flow-roundtrip
    (lambda _%$args300402%_
      (##apply make-instance gxc#::flow-roundtrip::t _%$args300402%_)))
  (define gxc#::flow-roundtrip-bind-methods!
    (let ((__tmp308958
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-roundtrip::t
                '%#begin
                gxc#flow-roundtrip%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-roundtrip::t
                '%#if
                gxc#flow-roundtrip%))
             (let () (##fast-call __seal-class! gxc#::flow-roundtrip::t)))))
      (##fast-call make-atomic-promise __tmp308958)))
  (define gxc#apply-flow-roundtrip
    (lambda (_%stx300392%_)
      (force gxc#::flow-roundtrip-bind-methods!)
      (let* ((_%self300395%_
              (let ((__obj308897 (##structure gxc#::flow-roundtrip::t)))
                __obj308897))
             (__tmp308959
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self300395%_
                   _%stx300392%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp308959
         gxc#current-compile-method
         _%self300395%_))))
  (define gxc#flow-roundtrip%
    (lambda (_%self300375%_ _%stx300376%_)
      (let* ((_%graph300378%_
              (gxc#lower-flow-graph
               (let ()
                 (##fast-call
                  gxc#xform-operands
                  _%self300375%_
                  _%stx300376%_))))
             (_%graph300385%_
              (let ((_%val300382%_ _%graph300378%_)) _%val300382%_)))
        (gxc#__flow-graph->syntax _%graph300385%_))))
  (define gxc#::flow-values-roundtrip::t
    (let ((__tmp308961 (list gxc#::basic-xform::t))
          (__tmp308960 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::flow-values-roundtrip::t
       '::flow-values-roundtrip
       __tmp308961
       '()
       __tmp308960
       '#f)))
  (define gxc#::flow-values-roundtrip?
    (let ()
      (##fast-call __make-class-predicate gxc#::flow-values-roundtrip::t)))
  (define gxc#make-::flow-values-roundtrip
    (lambda _%$args300372%_
      (##apply make-instance gxc#::flow-values-roundtrip::t _%$args300372%_)))
  (define gxc#::flow-values-roundtrip-bind-methods!
    (let ((__tmp308962
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-values-roundtrip::t
                '%#begin
                gxc#flow-values-roundtrip%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::flow-values-roundtrip::t
                '%#if
                gxc#flow-values-roundtrip%))
             (let ()
               (##fast-call __seal-class! gxc#::flow-values-roundtrip::t)))))
      (##fast-call make-atomic-promise __tmp308962)))
  (define gxc#apply-flow-values-roundtrip
    (lambda (_%stx300362%_)
      (force gxc#::flow-values-roundtrip-bind-methods!)
      (let* ((_%self300365%_
              (let ((__obj308899 (##structure gxc#::flow-values-roundtrip::t)))
                __obj308899))
             (__tmp308963
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self300365%_
                   _%stx300362%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp308963
         gxc#current-compile-method
         _%self300365%_))))
  (define gxc#flow-values-roundtrip%
    (lambda (_%self300345%_ _%stx300346%_)
      (let* ((_%view300348%_
              (gxc#lower-flow-values
               (let ()
                 (##fast-call
                  gxc#xform-operands
                  _%self300345%_
                  _%stx300346%_))))
             (_%view300355%_
              (let ((_%val300352%_ _%view300348%_)) _%val300352%_)))
        (gxc#__flow-values->syntax _%view300355%_)))))
