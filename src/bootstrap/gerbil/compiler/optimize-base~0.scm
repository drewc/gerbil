(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#current-compile-optimizer-info (make-parameter '#f))
  (define gxc#current-compile-local-type (make-parameter '#f))
  (define gxc#current-compile-path-type (make-parameter '()))
  (define gxc#optimizer-info::t
    (let ((__tmp296830 (list)) (__tmp296829 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#optimizer-info::t
       'optimizer-info
       __tmp296830
       '(type classes
              ssxi
              methods
              nominal-types
              rigid-parameters
              case-dispatch
              fixed-entries
              inference-rules
              predicates
              higher-order-summaries
              structural-families
              component-operations)
       __tmp296829
       ':init!)))
  (define gxc#optimizer-info?
    (let () (##fast-call __make-class-predicate gxc#optimizer-info::t)))
  (define gxc#make-optimizer-info
    (lambda _%$args296191%_
      (##apply make-instance gxc#optimizer-info::t _%$args296191%_)))
  (define gxc#optimizer-info-type
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'type)))
  (define gxc#optimizer-info-classes
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'classes)))
  (define gxc#optimizer-info-ssxi
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'ssxi)))
  (define gxc#optimizer-info-methods
    (let ()
      (##fast-call __make-class-slot-accessor gxc#optimizer-info::t 'methods)))
  (define gxc#optimizer-info-nominal-types
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#optimizer-info-rigid-parameters
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#optimizer-info-case-dispatch
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#optimizer-info-fixed-entries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#optimizer-info-inference-rules
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#optimizer-info-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#optimizer-info-higher-order-summaries
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#optimizer-info-structural-families
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#optimizer-info-component-operations
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#optimizer-info-unchecked-type-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'type)))
  (define gxc#optimizer-info-unchecked-classes-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'classes)))
  (define gxc#optimizer-info-unchecked-ssxi-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'ssxi)))
  (define gxc#optimizer-info-unchecked-methods-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#optimizer-info::t 'methods)))
  (define gxc#optimizer-info-unchecked-nominal-types-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#optimizer-info-unchecked-rigid-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#optimizer-info-unchecked-case-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#optimizer-info-unchecked-fixed-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#optimizer-info-unchecked-inference-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#optimizer-info-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#optimizer-info-unchecked-higher-order-summaries-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#optimizer-info-unchecked-structural-families-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#optimizer-info-unchecked-component-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#&optimizer-info-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'type)))
  (define gxc#&optimizer-info-classes
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'classes)))
  (define gxc#&optimizer-info-ssxi
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'ssxi)))
  (define gxc#&optimizer-info-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'methods)))
  (define gxc#&optimizer-info-nominal-types
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#&optimizer-info-rigid-parameters
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#&optimizer-info-case-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#&optimizer-info-fixed-entries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#&optimizer-info-inference-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#&optimizer-info-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#&optimizer-info-higher-order-summaries
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#&optimizer-info-structural-families
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#&optimizer-info-component-operations
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#&optimizer-info-unchecked-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'type)))
  (define gxc#&optimizer-info-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'classes)))
  (define gxc#&optimizer-info-unchecked-ssxi-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'ssxi)))
  (define gxc#&optimizer-info-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'methods)))
  (define gxc#&optimizer-info-unchecked-nominal-types-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'nominal-types)))
  (define gxc#&optimizer-info-unchecked-rigid-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'rigid-parameters)))
  (define gxc#&optimizer-info-unchecked-case-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'case-dispatch)))
  (define gxc#&optimizer-info-unchecked-fixed-entries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'fixed-entries)))
  (define gxc#&optimizer-info-unchecked-inference-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'inference-rules)))
  (define gxc#&optimizer-info-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'predicates)))
  (define gxc#&optimizer-info-unchecked-higher-order-summaries-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'higher-order-summaries)))
  (define gxc#&optimizer-info-unchecked-structural-families-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'structural-families)))
  (define gxc#&optimizer-info-unchecked-component-operations-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#optimizer-info::t
       'component-operations)))
  (define gxc#__optimizer-info-type-set!
    (lambda (_%$obj296166%_ _%type296167%_)
      (let* ((_%$obj296176%_ _%$obj296166%_) (_%type296181%_ _%type296167%_))
        (##unchecked-structure-set!
         _%$obj296176%_
         _%type296181%_
         '1
         '#f
         '#f))))
  (define gxc#optimizer-info-type-set!
    (lambda (_%$obj296137%_ _%type296138%_)
      (let* ((_%$obj296151%_
              (let ((_%val296148%_ _%$obj296137%_))
                (if (##structure-instance-of?
                     _%val296148%_
                     'gxc#optimizer-info::t)
                    _%val296148%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val296148%_))
                      '#!void))))
             (_%type296156%_
              (let ((_g296754_ _%type296138%_))
                (if (##structure-direct-instance-of? _g296754_ 'HashTable::t)
                    _g296754_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296754_))))))
        (gxc#__optimizer-info-type-set! _%$obj296151%_ _%type296156%_))))
  (define gxc#__optimizer-info-classes-set!
    (lambda (_%$obj296112%_ _%classes296113%_)
      (let* ((_%$obj296122%_ _%$obj296112%_)
             (_%classes296127%_ _%classes296113%_))
        (##unchecked-structure-set!
         _%$obj296122%_
         _%classes296127%_
         '2
         '#f
         '#f))))
  (define gxc#optimizer-info-classes-set!
    (lambda (_%$obj296083%_ _%classes296084%_)
      (let* ((_%$obj296097%_
              (let ((_%val296094%_ _%$obj296083%_))
                (if (##structure-instance-of?
                     _%val296094%_
                     'gxc#optimizer-info::t)
                    _%val296094%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val296094%_))
                      '#!void))))
             (_%classes296102%_
              (let ((_g296755_ _%classes296084%_))
                (if (##structure-direct-instance-of? _g296755_ 'HashTable::t)
                    _g296755_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296755_))))))
        (gxc#__optimizer-info-classes-set! _%$obj296097%_ _%classes296102%_))))
  (define gxc#__optimizer-info-ssxi-set!
    (lambda (_%$obj296058%_ _%ssxi296059%_)
      (let* ((_%$obj296068%_ _%$obj296058%_) (_%ssxi296073%_ _%ssxi296059%_))
        (##unchecked-structure-set!
         _%$obj296068%_
         _%ssxi296073%_
         '3
         '#f
         '#f))))
  (define gxc#optimizer-info-ssxi-set!
    (lambda (_%$obj296029%_ _%ssxi296030%_)
      (let* ((_%$obj296043%_
              (let ((_%val296040%_ _%$obj296029%_))
                (if (##structure-instance-of?
                     _%val296040%_
                     'gxc#optimizer-info::t)
                    _%val296040%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val296040%_))
                      '#!void))))
             (_%ssxi296048%_
              (let ((_g296756_ _%ssxi296030%_))
                (if (##structure-direct-instance-of? _g296756_ 'HashTable::t)
                    _g296756_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296756_))))))
        (gxc#__optimizer-info-ssxi-set! _%$obj296043%_ _%ssxi296048%_))))
  (define gxc#__optimizer-info-methods-set!
    (lambda (_%$obj296004%_ _%methods296005%_)
      (let* ((_%$obj296014%_ _%$obj296004%_)
             (_%methods296019%_ _%methods296005%_))
        (##unchecked-structure-set!
         _%$obj296014%_
         _%methods296019%_
         '4
         '#f
         '#f))))
  (define gxc#optimizer-info-methods-set!
    (lambda (_%$obj295975%_ _%methods295976%_)
      (let* ((_%$obj295989%_
              (let ((_%val295986%_ _%$obj295975%_))
                (if (##structure-instance-of?
                     _%val295986%_
                     'gxc#optimizer-info::t)
                    _%val295986%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295986%_))
                      '#!void))))
             (_%methods295994%_
              (let ((_g296757_ _%methods295976%_))
                (if (##structure-direct-instance-of? _g296757_ 'HashTable::t)
                    _g296757_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296757_))))))
        (gxc#__optimizer-info-methods-set! _%$obj295989%_ _%methods295994%_))))
  (define gxc#__optimizer-info-nominal-types-set!
    (lambda (_%$obj295950%_ _%nominal-types295951%_)
      (let* ((_%$obj295960%_ _%$obj295950%_)
             (_%nominal-types295965%_ _%nominal-types295951%_))
        (##unchecked-structure-set!
         _%$obj295960%_
         _%nominal-types295965%_
         '5
         '#f
         '#f))))
  (define gxc#optimizer-info-nominal-types-set!
    (lambda (_%$obj295921%_ _%nominal-types295922%_)
      (let* ((_%$obj295935%_
              (let ((_%val295932%_ _%$obj295921%_))
                (if (##structure-instance-of?
                     _%val295932%_
                     'gxc#optimizer-info::t)
                    _%val295932%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295932%_))
                      '#!void))))
             (_%nominal-types295940%_
              (let ((_g296758_ _%nominal-types295922%_))
                (if (##structure-direct-instance-of? _g296758_ 'HashTable::t)
                    _g296758_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296758_))))))
        (gxc#__optimizer-info-nominal-types-set!
         _%$obj295935%_
         _%nominal-types295940%_))))
  (define gxc#__optimizer-info-rigid-parameters-set!
    (lambda (_%$obj295896%_ _%rigid-parameters295897%_)
      (let* ((_%$obj295906%_ _%$obj295896%_)
             (_%rigid-parameters295911%_ _%rigid-parameters295897%_))
        (##unchecked-structure-set!
         _%$obj295906%_
         _%rigid-parameters295911%_
         '6
         '#f
         '#f))))
  (define gxc#optimizer-info-rigid-parameters-set!
    (lambda (_%$obj295867%_ _%rigid-parameters295868%_)
      (let* ((_%$obj295881%_
              (let ((_%val295878%_ _%$obj295867%_))
                (if (##structure-instance-of?
                     _%val295878%_
                     'gxc#optimizer-info::t)
                    _%val295878%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295878%_))
                      '#!void))))
             (_%rigid-parameters295886%_
              (let ((_g296759_ _%rigid-parameters295868%_))
                (if (##structure-direct-instance-of? _g296759_ 'HashTable::t)
                    _g296759_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296759_))))))
        (gxc#__optimizer-info-rigid-parameters-set!
         _%$obj295881%_
         _%rigid-parameters295886%_))))
  (define gxc#__optimizer-info-case-dispatch-set!
    (lambda (_%$obj295842%_ _%case-dispatch295843%_)
      (let* ((_%$obj295852%_ _%$obj295842%_)
             (_%case-dispatch295857%_ _%case-dispatch295843%_))
        (##unchecked-structure-set!
         _%$obj295852%_
         _%case-dispatch295857%_
         '7
         '#f
         '#f))))
  (define gxc#optimizer-info-case-dispatch-set!
    (lambda (_%$obj295813%_ _%case-dispatch295814%_)
      (let* ((_%$obj295827%_
              (let ((_%val295824%_ _%$obj295813%_))
                (if (##structure-instance-of?
                     _%val295824%_
                     'gxc#optimizer-info::t)
                    _%val295824%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295824%_))
                      '#!void))))
             (_%case-dispatch295832%_
              (let ((_g296760_ _%case-dispatch295814%_))
                (if (##structure-direct-instance-of? _g296760_ 'HashTable::t)
                    _g296760_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296760_))))))
        (gxc#__optimizer-info-case-dispatch-set!
         _%$obj295827%_
         _%case-dispatch295832%_))))
  (define gxc#__optimizer-info-fixed-entries-set!
    (lambda (_%$obj295788%_ _%fixed-entries295789%_)
      (let* ((_%$obj295798%_ _%$obj295788%_)
             (_%fixed-entries295803%_ _%fixed-entries295789%_))
        (##unchecked-structure-set!
         _%$obj295798%_
         _%fixed-entries295803%_
         '8
         '#f
         '#f))))
  (define gxc#optimizer-info-fixed-entries-set!
    (lambda (_%$obj295759%_ _%fixed-entries295760%_)
      (let* ((_%$obj295773%_
              (let ((_%val295770%_ _%$obj295759%_))
                (if (##structure-instance-of?
                     _%val295770%_
                     'gxc#optimizer-info::t)
                    _%val295770%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295770%_))
                      '#!void))))
             (_%fixed-entries295778%_
              (let ((_g296761_ _%fixed-entries295760%_))
                (if (##structure-direct-instance-of? _g296761_ 'HashTable::t)
                    _g296761_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296761_))))))
        (gxc#__optimizer-info-fixed-entries-set!
         _%$obj295773%_
         _%fixed-entries295778%_))))
  (define gxc#__optimizer-info-inference-rules-set!
    (lambda (_%$obj295734%_ _%inference-rules295735%_)
      (let* ((_%$obj295744%_ _%$obj295734%_)
             (_%inference-rules295749%_ _%inference-rules295735%_))
        (##unchecked-structure-set!
         _%$obj295744%_
         _%inference-rules295749%_
         '9
         '#f
         '#f))))
  (define gxc#optimizer-info-inference-rules-set!
    (lambda (_%$obj295705%_ _%inference-rules295706%_)
      (let* ((_%$obj295719%_
              (let ((_%val295716%_ _%$obj295705%_))
                (if (##structure-instance-of?
                     _%val295716%_
                     'gxc#optimizer-info::t)
                    _%val295716%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295716%_))
                      '#!void))))
             (_%inference-rules295724%_
              (let ((_g296762_ _%inference-rules295706%_))
                (if (##structure-direct-instance-of? _g296762_ 'HashTable::t)
                    _g296762_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296762_))))))
        (gxc#__optimizer-info-inference-rules-set!
         _%$obj295719%_
         _%inference-rules295724%_))))
  (define gxc#__optimizer-info-predicates-set!
    (lambda (_%$obj295680%_ _%predicates295681%_)
      (let* ((_%$obj295690%_ _%$obj295680%_)
             (_%predicates295695%_ _%predicates295681%_))
        (##unchecked-structure-set!
         _%$obj295690%_
         _%predicates295695%_
         '10
         '#f
         '#f))))
  (define gxc#optimizer-info-predicates-set!
    (lambda (_%$obj295651%_ _%predicates295652%_)
      (let* ((_%$obj295665%_
              (let ((_%val295662%_ _%$obj295651%_))
                (if (##structure-instance-of?
                     _%val295662%_
                     'gxc#optimizer-info::t)
                    _%val295662%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295662%_))
                      '#!void))))
             (_%predicates295670%_
              (let ((_g296763_ _%predicates295652%_))
                (if (##structure-direct-instance-of? _g296763_ 'HashTable::t)
                    _g296763_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296763_))))))
        (gxc#__optimizer-info-predicates-set!
         _%$obj295665%_
         _%predicates295670%_))))
  (define gxc#__optimizer-info-higher-order-summaries-set!
    (lambda (_%$obj295626%_ _%higher-order-summaries295627%_)
      (let* ((_%$obj295636%_ _%$obj295626%_)
             (_%higher-order-summaries295641%_
              _%higher-order-summaries295627%_))
        (##unchecked-structure-set!
         _%$obj295636%_
         _%higher-order-summaries295641%_
         '11
         '#f
         '#f))))
  (define gxc#optimizer-info-higher-order-summaries-set!
    (lambda (_%$obj295597%_ _%higher-order-summaries295598%_)
      (let* ((_%$obj295611%_
              (let ((_%val295608%_ _%$obj295597%_))
                (if (##structure-instance-of?
                     _%val295608%_
                     'gxc#optimizer-info::t)
                    _%val295608%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295608%_))
                      '#!void))))
             (_%higher-order-summaries295616%_
              (let ((_g296764_ _%higher-order-summaries295598%_))
                (if (##structure-direct-instance-of? _g296764_ 'HashTable::t)
                    _g296764_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296764_))))))
        (gxc#__optimizer-info-higher-order-summaries-set!
         _%$obj295611%_
         _%higher-order-summaries295616%_))))
  (define gxc#__optimizer-info-structural-families-set!
    (lambda (_%$obj295572%_ _%structural-families295573%_)
      (let* ((_%$obj295582%_ _%$obj295572%_)
             (_%structural-families295587%_ _%structural-families295573%_))
        (##unchecked-structure-set!
         _%$obj295582%_
         _%structural-families295587%_
         '12
         '#f
         '#f))))
  (define gxc#optimizer-info-structural-families-set!
    (lambda (_%$obj295543%_ _%structural-families295544%_)
      (let* ((_%$obj295557%_
              (let ((_%val295554%_ _%$obj295543%_))
                (if (##structure-instance-of?
                     _%val295554%_
                     'gxc#optimizer-info::t)
                    _%val295554%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295554%_))
                      '#!void))))
             (_%structural-families295562%_
              (let ((_g296765_ _%structural-families295544%_))
                (if (##structure-direct-instance-of? _g296765_ 'HashTable::t)
                    _g296765_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296765_))))))
        (gxc#__optimizer-info-structural-families-set!
         _%$obj295557%_
         _%structural-families295562%_))))
  (define gxc#__optimizer-info-component-operations-set!
    (lambda (_%$obj295518%_ _%component-operations295519%_)
      (let* ((_%$obj295528%_ _%$obj295518%_)
             (_%component-operations295533%_ _%component-operations295519%_))
        (##unchecked-structure-set!
         _%$obj295528%_
         _%component-operations295533%_
         '13
         '#f
         '#f))))
  (define gxc#optimizer-info-component-operations-set!
    (lambda (_%$obj295488%_ _%component-operations295490%_)
      (let* ((_%$obj295503%_
              (let ((_%val295500%_ _%$obj295488%_))
                (if (##structure-instance-of?
                     _%val295500%_
                     'gxc#optimizer-info::t)
                    _%val295500%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(optimizer-info? val)
                         'value:
                         _%val295500%_))
                      '#!void))))
             (_%component-operations295508%_
              (let ((_g296766_ _%component-operations295490%_))
                (if (##structure-direct-instance-of? _g296766_ 'HashTable::t)
                    _g296766_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g296766_))))))
        (gxc#__optimizer-info-component-operations-set!
         _%$obj295503%_
         _%component-operations295508%_))))
  (define gxc#optimizer-info:::init!
    (lambda (_%self295203%_)
      (let ((_%self295213%_ _%self295203%_))
        (let* ((_%$obj295226%_ _%self295213%_)
               (_%type295229%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295236%_
                (let ((_%val295233%_ _%$obj295226%_)) _%val295233%_))
               (_%type295244%_ _%type295229%_))
          (##unchecked-structure-set!
           _%$obj295236%_
           _%type295244%_
           '1
           '#f
           '#f))
        (let* ((_%$obj295248%_ _%self295213%_)
               (_%classes295251%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295258%_
                (let ((_%val295255%_ _%$obj295248%_)) _%val295255%_))
               (_%classes295264%_ _%classes295251%_))
          (##unchecked-structure-set!
           _%$obj295258%_
           _%classes295264%_
           '2
           '#f
           '#f))
        (let* ((_%$obj295268%_ _%self295213%_)
               (_%ssxi295271%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295278%_
                (let ((_%val295275%_ _%$obj295268%_)) _%val295275%_))
               (_%ssxi295284%_ _%ssxi295271%_))
          (##unchecked-structure-set!
           _%$obj295278%_
           _%ssxi295284%_
           '3
           '#f
           '#f))
        (let* ((_%$obj295288%_ _%self295213%_)
               (_%methods295291%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295298%_
                (let ((_%val295295%_ _%$obj295288%_)) _%val295295%_))
               (_%methods295304%_ _%methods295291%_))
          (##unchecked-structure-set!
           _%$obj295298%_
           _%methods295304%_
           '4
           '#f
           '#f))
        (let* ((_%$obj295308%_ _%self295213%_)
               (_%nominal-types295311%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295318%_
                (let ((_%val295315%_ _%$obj295308%_)) _%val295315%_))
               (_%nominal-types295324%_ _%nominal-types295311%_))
          (##unchecked-structure-set!
           _%$obj295318%_
           _%nominal-types295324%_
           '5
           '#f
           '#f))
        (let* ((_%$obj295328%_ _%self295213%_)
               (_%rigid-parameters295331%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295338%_
                (let ((_%val295335%_ _%$obj295328%_)) _%val295335%_))
               (_%rigid-parameters295344%_ _%rigid-parameters295331%_))
          (##unchecked-structure-set!
           _%$obj295338%_
           _%rigid-parameters295344%_
           '6
           '#f
           '#f))
        (let* ((_%$obj295348%_ _%self295213%_)
               (_%case-dispatch295351%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295358%_
                (let ((_%val295355%_ _%$obj295348%_)) _%val295355%_))
               (_%case-dispatch295364%_ _%case-dispatch295351%_))
          (##unchecked-structure-set!
           _%$obj295358%_
           _%case-dispatch295364%_
           '7
           '#f
           '#f))
        (let* ((_%$obj295368%_ _%self295213%_)
               (_%fixed-entries295371%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295378%_
                (let ((_%val295375%_ _%$obj295368%_)) _%val295375%_))
               (_%fixed-entries295384%_ _%fixed-entries295371%_))
          (##unchecked-structure-set!
           _%$obj295378%_
           _%fixed-entries295384%_
           '8
           '#f
           '#f))
        (let* ((_%$obj295388%_ _%self295213%_)
               (_%inference-rules295391%_
                (let () (##fast-call gxc#make-inference-rules)))
               (_%$obj295398%_
                (let ((_%val295395%_ _%$obj295388%_)) _%val295395%_))
               (_%inference-rules295404%_ _%inference-rules295391%_))
          (##unchecked-structure-set!
           _%$obj295398%_
           _%inference-rules295404%_
           '9
           '#f
           '#f))
        (let* ((_%$obj295408%_ _%self295213%_)
               (_%predicates295411%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295418%_
                (let ((_%val295415%_ _%$obj295408%_)) _%val295415%_))
               (_%predicates295424%_ _%predicates295411%_))
          (##unchecked-structure-set!
           _%$obj295418%_
           _%predicates295424%_
           '10
           '#f
           '#f))
        (let* ((_%$obj295428%_ _%self295213%_)
               (_%higher-order-summaries295431%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295438%_
                (let ((_%val295435%_ _%$obj295428%_)) _%val295435%_))
               (_%higher-order-summaries295444%_
                _%higher-order-summaries295431%_))
          (##unchecked-structure-set!
           _%$obj295438%_
           _%higher-order-summaries295444%_
           '11
           '#f
           '#f))
        (let* ((_%$obj295448%_ _%self295213%_)
               (_%structural-families295451%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295458%_
                (let ((_%val295455%_ _%$obj295448%_)) _%val295455%_))
               (_%structural-families295464%_ _%structural-families295451%_))
          (##unchecked-structure-set!
           _%$obj295458%_
           _%structural-families295464%_
           '12
           '#f
           '#f))
        (let* ((_%$obj295468%_ _%self295213%_)
               (_%component-operations295471%_
                (let () (declare (not safe)) (make-hash-table-eq)))
               (_%$obj295478%_
                (let ((_%val295475%_ _%$obj295468%_)) _%val295475%_))
               (_%component-operations295484%_ _%component-operations295471%_))
          (##unchecked-structure-set!
           _%$obj295478%_
           _%component-operations295484%_
           '13
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#optimizer-info::t
     ':init!
     gxc#optimizer-info:::init!
     '#f))
  (define gxc#optimizer-higher-order-summaries
    (lambda ()
      (##structure-ref
       (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
       '11
       gxc#optimizer-info::t
       '#f)))
  (define gxc#optimizer-case-dispatch
    (lambda ()
      (##structure-ref
       (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
       '7
       gxc#optimizer-info::t
       '#f)))
  (define gxc#binding-unchecked-entry
    (lambda (_%id295063%_)
      (let ((_%$%binding295064295066%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id295063%_))))
        (if _%$%binding295064295066%_
            (let* ((_%binding295070%_ _%$%binding295064295066%_)
                   (_%$%props295072295074%_
                    (##unchecked-structure-ref _%binding295070%_ '4 '#f '#f)))
              (if _%$%props295072295074%_
                  (let ((_%props295076%_ _%$%props295072295074%_))
                    (##fast-call pgetq__0 'unchecked-entry: _%props295076%_))
                  '#f))
            '#f))))
  (define gxc#!type::t
    (let ((__tmp296832 (list))
          (__tmp296831
           (cons (cons 'struct: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!type::t
       '!type
       __tmp296832
       '(id)
       __tmp296831
       '#f)))
  (define gxc#!type?
    (let () (##fast-call __make-class-predicate gxc#!type::t)))
  (define gxc#make-!type
    (lambda _%$args295060%_
      (##apply make-instance gxc#!type::t _%$args295060%_)))
  (define gxc#!type-id
    (let () (##fast-call __make-class-slot-accessor gxc#!type::t 'id)))
  (define gxc#!type-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!type::t 'id)))
  (define gxc#&!type-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!type::t 'id)))
  (define gxc#&!type-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!type::t 'id)))
  (define gxc#!abort::t
    (let ((__tmp296834 (list gxc#!type::t))
          (__tmp296833 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!abort::t
       '!abort
       __tmp296834
       '()
       __tmp296833
       ':init!)))
  (define gxc#!abort?
    (let () (##fast-call __make-class-predicate gxc#!abort::t)))
  (define gxc#make-!abort
    (lambda _%$args295057%_
      (##apply make-instance gxc#!abort::t _%$args295057%_)))
  (define gxc#!abort-id
    (let () (##fast-call __make-class-slot-accessor gxc#!abort::t 'id)))
  (define gxc#!abort-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!abort::t 'id)))
  (define gxc#&!abort-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!abort::t 'id)))
  (define gxc#&!abort-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!abort::t 'id)))
  (define gxc#!unspecified::t
    (let ((__tmp296836 (list gxc#!type::t))
          (__tmp296835
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#!unspecified::t
       '!unspecified
       __tmp296836
       '()
       __tmp296835
       '#f)))
  (define gxc#!unspecified?
    (let () (##fast-call __make-class-predicate gxc#!unspecified::t)))
  (define gxc#make-!unspecified
    (lambda _%$args295054%_
      (##apply make-instance gxc#!unspecified::t _%$args295054%_)))
  (define gxc#!unspecified-id
    (let () (##fast-call __make-class-slot-accessor gxc#!unspecified::t 'id)))
  (define gxc#!unspecified-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!unspecified::t 'id)))
  (define gxc#&!unspecified-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!unspecified::t
       'id)))
  (define gxc#&!unspecified-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!unspecified::t
       'id)))
  (define gxc#unspecified-result
    (##structure gxc#!unspecified::t 'unspecified))
  (define gxc#!alias::t
    (let ((__tmp296838 (list gxc#!type::t))
          (__tmp296837 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!alias::t
       '!alias
       __tmp296838
       '()
       __tmp296837
       '#f)))
  (define gxc#!alias?
    (let () (##fast-call __make-class-predicate gxc#!alias::t)))
  (define gxc#make-!alias
    (lambda _%$args295051%_
      (##apply make-instance gxc#!alias::t _%$args295051%_)))
  (define gxc#!alias-id
    (let () (##fast-call __make-class-slot-accessor gxc#!alias::t 'id)))
  (define gxc#!alias-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!alias::t 'id)))
  (define gxc#&!alias-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!alias::t 'id)))
  (define gxc#&!alias-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!alias::t 'id)))
  (define gxc#!union::t
    (let ((__tmp296840 (list gxc#!type::t))
          (__tmp296839 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!union::t
       '!union
       __tmp296840
       '(members)
       __tmp296839
       '#f)))
  (define gxc#!union?
    (let () (##fast-call __make-class-predicate gxc#!union::t)))
  (define gxc#make-!union
    (lambda _%$args295048%_
      (##apply make-instance gxc#!union::t _%$args295048%_)))
  (define gxc#!union-members
    (let () (##fast-call __make-class-slot-accessor gxc#!union::t 'members)))
  (define gxc#!union-id
    (let () (##fast-call __make-class-slot-accessor gxc#!union::t 'id)))
  (define gxc#!union-members-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!union::t 'members)))
  (define gxc#!union-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!union::t 'id)))
  (define gxc#&!union-members
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!union::t
       'members)))
  (define gxc#&!union-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!union::t 'id)))
  (define gxc#&!union-members-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!union::t
       'members)))
  (define gxc#&!union-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!union::t 'id)))
  (define gxc#union-type
    (lambda (_%types294975%_)
      (letrec* ((_%nullable?294977%_ '#f)
                (_%add294978%_
                 (lambda (_%type295033%_ _%members295034%_)
                   (if (##structure-instance-of? _%type295033%_ 'gxc#!abort::t)
                       _%members295034%_
                       (if (##structure-instance-of?
                            _%type295033%_
                            'gxc#!union::t)
                           (let ((__tmp296841
                                  (##unchecked-structure-ref
                                   _%type295033%_
                                   '2
                                   '#f
                                   '#f)))
                             (##fast-call
                              foldl__0
                              _%add294978%_
                              _%members295034%_
                              __tmp296841))
                           (if (##structure-instance-of?
                                _%type295033%_
                                'gxc#!nullable::t)
                               (let ()
                                 (set! _%nullable?294977%_ '#t)
                                 (let ((__tmp296842
                                        (##unchecked-structure-ref
                                         _%type295033%_
                                         '2
                                         '#f
                                         '#f)))
                                   (declare (not safe))
                                   (_%add294978%_
                                    __tmp296842
                                    _%members295034%_)))
                               (if (eq? (##structure-ref
                                         _%type295033%_
                                         '1
                                         gxc#!type::t
                                         '#f)
                                        'false)
                                   (let ()
                                     (set! _%nullable?294977%_ '#t)
                                     _%members295034%_)
                                   (if (let ((__tmp296843
                                              (lambda (_%$%g295039295041%_)
                                                (gxc#!type-subtype?
                                                 _%type295033%_
                                                 _%$%g295039295041%_))))
                                         (##fast-call
                                          ormap__0
                                          __tmp296843
                                          _%members295034%_))
                                       _%members295034%_
                                       (cons _%type295033%_
                                             (filter (lambda (_%old295046%_)
                                                       (not (gxc#!type-subtype?
                                                             _%old295046%_
                                                             _%type295033%_)))
                                                     _%members295034%_))))))))))
        (if (memq gxc#unspecified-result _%types294975%_)
            gxc#unspecified-result
            (if (memq '#f _%types294975%_)
                '#f
                (let ((_%base295031%_
                       (let* ((_%$%g294982294993%_
                               (let ()
                                 (##fast-call
                                  foldl__0
                                  _%add294978%_
                                  '()
                                  _%types294975%_)))
                              (_%$%E294986294997%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%g294982294993%_
                                          '([])
                                          '([type])
                                          '(members)))
                                 '#!void)))
                         (let ((_%$%K294991295028%_
                                (lambda ()
                                  (let ((__obj296772
                                         (##structure gxc#!abort::t '#f)))
                                    (gxc#!abort:::init! __obj296772)
                                    __obj296772)))
                               (_%$%K294988295014%_
                                (lambda (_%type295012%_) _%type295012%_))
                               (_%$%K294987295003%_
                                (lambda (_%members295001%_)
                                  (##structure
                                   gxc#!union::t
                                   'union
                                   (reverse! _%members295001%_)))))
                           (let ((_%$%try-match294984295024%_
                                  (lambda ()
                                    (if (pair? _%$%g294982294993%_)
                                        (let ((_%$%tl294990295019%_
                                               (##cdr _%$%g294982294993%_))
                                              (_%$%hd294989295017%_
                                               (##car _%$%g294982294993%_)))
                                          (if (null? _%$%tl294990295019%_)
                                              (let ((_%type295022%_
                                                     _%$%hd294989295017%_))
                                                (declare (not safe))
                                                (_%$%K294988295014%_
                                                 _%type295022%_))
                                              (let ((_%members295006%_
                                                     _%$%g294982294993%_))
                                                (declare (not safe))
                                                (_%$%K294987295003%_
                                                 _%members295006%_))))
                                        (let ((_%members295006%_
                                               _%$%g294982294993%_))
                                          (declare (not safe))
                                          (_%$%K294987295003%_
                                           _%members295006%_))))))
                             (if (null? _%$%g294982294993%_)
                                 (let ((__obj296773
                                        (##structure gxc#!abort::t '#f)))
                                   (gxc#!abort:::init! __obj296773)
                                   __obj296773)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%try-match294984295024%_))))))))
                  (if _%nullable?294977%_
                      (gxc#nullable-type _%base295031%_)
                      _%base295031%_)))))))
  (define gxc#!values::t
    (let ((__tmp296845 (list gxc#!type::t))
          (__tmp296844 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!values::t
       '!values
       __tmp296845
       '(components)
       __tmp296844
       '#f)))
  (define gxc#!values?
    (let () (##fast-call __make-class-predicate gxc#!values::t)))
  (define gxc#make-!values
    (lambda _%$args294972%_
      (##apply make-instance gxc#!values::t _%$args294972%_)))
  (define gxc#!values-components
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!values::t 'components)))
  (define gxc#!values-id
    (let () (##fast-call __make-class-slot-accessor gxc#!values::t 'id)))
  (define gxc#!values-components-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!values::t 'components)))
  (define gxc#!values-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!values::t 'id)))
  (define gxc#&!values-components
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!values::t
       'components)))
  (define gxc#&!values-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!values::t 'id)))
  (define gxc#&!values-components-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!values::t
       'components)))
  (define gxc#&!values-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!values::t 'id)))
  (define gxc#!application::t
    (let ((__tmp296847 (list gxc#!type::t))
          (__tmp296846 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!application::t
       '!application
       __tmp296847
       '(constructor runtime arguments)
       __tmp296846
       '#f)))
  (define gxc#!application?
    (let () (##fast-call __make-class-predicate gxc#!application::t)))
  (define gxc#make-!application
    (lambda _%$args294969%_
      (##apply make-instance gxc#!application::t _%$args294969%_)))
  (define gxc#!application-constructor
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!application::t
       'constructor)))
  (define gxc#!application-runtime
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!application::t 'runtime)))
  (define gxc#!application-arguments
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!application::t 'arguments)))
  (define gxc#!application-id
    (let () (##fast-call __make-class-slot-accessor gxc#!application::t 'id)))
  (define gxc#!application-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!application::t
       'constructor)))
  (define gxc#!application-runtime-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!application::t 'runtime)))
  (define gxc#!application-arguments-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!application::t 'arguments)))
  (define gxc#!application-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!application::t 'id)))
  (define gxc#&!application-constructor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'constructor)))
  (define gxc#&!application-runtime
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'runtime)))
  (define gxc#&!application-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'arguments)))
  (define gxc#&!application-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!application::t
       'id)))
  (define gxc#&!application-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'constructor)))
  (define gxc#&!application-runtime-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'runtime)))
  (define gxc#&!application-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'arguments)))
  (define gxc#&!application-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!application::t
       'id)))
  (define gxc#values-type
    (lambda (_%components294967%_)
      (if (and (pair? _%components294967%_)
               (null? (##cdr _%components294967%_)))
          (##car _%components294967%_)
          (##structure gxc#!values::t 'values-type _%components294967%_))))
  (define gxc#!nullable::t
    (let ((__tmp296849 (list gxc#!type::t))
          (__tmp296848 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!nullable::t
       '!nullable
       __tmp296849
       '(base)
       __tmp296848
       '#f)))
  (define gxc#!nullable?
    (let () (##fast-call __make-class-predicate gxc#!nullable::t)))
  (define gxc#make-!nullable
    (lambda _%$args294964%_
      (##apply make-instance gxc#!nullable::t _%$args294964%_)))
  (define gxc#!nullable-base
    (let () (##fast-call __make-class-slot-accessor gxc#!nullable::t 'base)))
  (define gxc#!nullable-id
    (let () (##fast-call __make-class-slot-accessor gxc#!nullable::t 'id)))
  (define gxc#!nullable-base-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!nullable::t 'base)))
  (define gxc#!nullable-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!nullable::t 'id)))
  (define gxc#&!nullable-base
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!nullable::t
       'base)))
  (define gxc#&!nullable-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!nullable::t 'id)))
  (define gxc#&!nullable-base-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!nullable::t
       'base)))
  (define gxc#&!nullable-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!nullable::t 'id)))
  (define gxc#nullable-type
    (lambda (_%type294954%_)
      (if (or (not _%type294954%_)
              (##structure-direct-instance-of?
               _%type294954%_
               'gxc#!unspecified::t))
          _%type294954%_
          (if (##structure-instance-of? _%type294954%_ 'gxc#!abort::t)
              (gxc#optimizer-resolve-class 'nullable-type 'false::t)
              (if (##structure-instance-of? _%type294954%_ 'gxc#!nullable::t)
                  _%type294954%_
                  (if (gxc#!type-subtype?
                       (gxc#optimizer-resolve-class 'nullable-type 'false::t)
                       _%type294954%_)
                      _%type294954%_
                      (##structure
                       gxc#!nullable::t
                       'nullable
                       _%type294954%_)))))))
  (define gxc#!signature::t
    (let ((__tmp296851 (list))
          (__tmp296850
           (cons (cons 'final: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!signature::t
       '!signature
       __tmp296851
       '(return effect arguments unchecked origin declared-return?)
       __tmp296850
       '#f)))
  (define gxc#!signature?
    (let () (##fast-call __make-class-predicate gxc#!signature::t)))
  (define gxc#make-!signature
    (lambda _%$args294951%_
      (##apply make-instance gxc#!signature::t _%$args294951%_)))
  (define gxc#!signature-return
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'return)))
  (define gxc#!signature-effect
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'effect)))
  (define gxc#!signature-arguments
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'arguments)))
  (define gxc#!signature-unchecked
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'unchecked)))
  (define gxc#!signature-origin
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!signature::t 'origin)))
  (define gxc#!signature-declared-return?
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!signature::t
       'declared-return?)))
  (define gxc#!signature-return-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'return)))
  (define gxc#!signature-effect-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'effect)))
  (define gxc#!signature-arguments-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!signature::t 'arguments)))
  (define gxc#!signature-unchecked-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!signature::t 'unchecked)))
  (define gxc#!signature-origin-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!signature::t 'origin)))
  (define gxc#!signature-declared-return?-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!signature::t
       'declared-return?)))
  (define gxc#&!signature-return
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'return)))
  (define gxc#&!signature-effect
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'effect)))
  (define gxc#&!signature-arguments
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'arguments)))
  (define gxc#&!signature-unchecked
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'unchecked)))
  (define gxc#&!signature-origin
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'origin)))
  (define gxc#&!signature-declared-return?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!signature::t
       'declared-return?)))
  (define gxc#&!signature-return-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'return)))
  (define gxc#&!signature-effect-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'effect)))
  (define gxc#&!signature-arguments-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'arguments)))
  (define gxc#&!signature-unchecked-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'unchecked)))
  (define gxc#&!signature-origin-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'origin)))
  (define gxc#&!signature-declared-return?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!signature::t
       'declared-return?)))
  (define gxc#!procedure::t
    (let ((__tmp296853 (list gxc#!type::t))
          (__tmp296852
           (cons (cons 'struct: '#t) '((equal: . #t) (print: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!procedure::t
       '!procedure
       __tmp296853
       '(signature)
       __tmp296852
       '#f)))
  (define gxc#!procedure?
    (let () (##fast-call __make-class-predicate gxc#!procedure::t)))
  (define gxc#!procedure-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!procedure::t 'signature)))
  (define gxc#!procedure-id
    (let () (##fast-call __make-class-slot-accessor gxc#!procedure::t 'id)))
  (define gxc#!procedure-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!procedure::t 'signature)))
  (define gxc#!procedure-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!procedure::t 'id)))
  (define gxc#&!procedure-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!procedure::t
       'signature)))
  (define gxc#&!procedure-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!procedure::t
       'id)))
  (define gxc#&!procedure-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!procedure::t
       'signature)))
  (define gxc#&!procedure-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!procedure::t 'id)))
  (define gxc#__make-!procedure
    (lambda (_%id294929%_ _%signature294930%_)
      (let ((_%signature294939%_ _%signature294930%_))
        (##structure gxc#!procedure::t _%id294929%_ _%signature294939%_))))
  (define gxc#make-!procedure
    (lambda (_%id294898%_ _%signature294900%_)
      (let ((_%signature294917%_
             (let ((_%val294909%_ _%signature294900%_))
               (if (or (not _%val294909%_)
                       (##structure-direct-instance-of?
                        _%val294909%_
                        'gxc#!signature::t))
                   _%val294909%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-base
                        'contract:
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        'value:
                        _%val294909%_))
                     '#!void)))))
        (gxc#__make-!procedure _%id294898%_ _%signature294917%_))))
  (define gxc#__!procedure-signature-set!
    (lambda (_%$obj294873%_ _%signature294874%_)
      (let* ((_%$obj294883%_ _%$obj294873%_)
             (_%signature294888%_ _%signature294874%_))
        (##unchecked-structure-set!
         _%$obj294883%_
         _%signature294888%_
         '2
         '#f
         '#f))))
  (define gxc#!procedure-signature-set!
    (lambda (_%$obj294835%_ _%signature294837%_)
      (let* ((_%$obj294850%_
              (let ((_%val294847%_ _%$obj294835%_))
                (if (##structure-instance-of? _%val294847%_ 'gxc#!procedure::t)
                    _%val294847%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!procedure? val)
                         'value:
                         _%val294847%_))
                      '#!void))))
             (_%signature294863%_
              (let ((_%val294855%_ _%signature294837%_))
                (if (or (not _%val294855%_)
                        (##structure-direct-instance-of?
                         _%val294855%_
                         'gxc#!signature::t))
                    _%val294855%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294855%_))
                      '#!void)))))
        (gxc#__!procedure-signature-set! _%$obj294850%_ _%signature294863%_))))
  (define gxc#!class-meta::t
    (let ((__tmp296855 (list gxc#!type::t))
          (__tmp296854 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!class-meta::t
       '!class-meta
       __tmp296855
       '(class)
       __tmp296854
       ':init!)))
  (define gxc#!class-meta?
    (let () (##fast-call __make-class-predicate gxc#!class-meta::t)))
  (define gxc#make-!class-meta
    (lambda _%$args294832%_
      (##apply make-instance gxc#!class-meta::t _%$args294832%_)))
  (define gxc#!class-meta-class
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class-meta::t 'class)))
  (define gxc#!class-meta-id
    (let () (##fast-call __make-class-slot-accessor gxc#!class-meta::t 'id)))
  (define gxc#!class-meta-class-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class-meta::t 'class)))
  (define gxc#!class-meta-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class-meta::t 'id)))
  (define gxc#&!class-meta-class
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class-meta::t
       'class)))
  (define gxc#&!class-meta-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class-meta::t
       'id)))
  (define gxc#&!class-meta-class-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class-meta::t
       'class)))
  (define gxc#&!class-meta-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class-meta::t
       'id)))
  (define gxc#!class::t
    (let ((__tmp296857 (list gxc#!type::t))
          (__tmp296856
           (cons (cons 'struct: '#t)
                 '((equal: . #t) (print: super precedence-list)))))
      (##fast-call
       make-class-type
       'gxc#!class::t
       '!class
       __tmp296857
       '(super precedence-list
               slots
               fields
               constructor
               struct?
               final?
               system?
               metaclass
               methods
               template
               interface-descriptor)
       __tmp296856
       ':init!)))
  (define gxc#!class?
    (let () (##fast-call __make-class-predicate gxc#!class::t)))
  (define gxc#make-!class
    (lambda _%$args294829%_
      (##apply make-instance gxc#!class::t _%$args294829%_)))
  (define gxc#!class-super
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'super)))
  (define gxc#!class-precedence-list
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class::t 'precedence-list)))
  (define gxc#!class-slots
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'slots)))
  (define gxc#!class-fields
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'fields)))
  (define gxc#!class-constructor
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!class::t 'constructor)))
  (define gxc#!class-struct?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'struct?)))
  (define gxc#!class-final?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'final?)))
  (define gxc#!class-system?
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'system?)))
  (define gxc#!class-metaclass
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'metaclass)))
  (define gxc#!class-methods
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'methods)))
  (define gxc#!class-template
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'template)))
  (define gxc#!class-interface-descriptor
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#!class-id
    (let () (##fast-call __make-class-slot-accessor gxc#!class::t 'id)))
  (define gxc#!class-super-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'super)))
  (define gxc#!class-precedence-list-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!class::t 'precedence-list)))
  (define gxc#!class-slots-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'slots)))
  (define gxc#!class-fields-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'fields)))
  (define gxc#!class-constructor-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!class::t 'constructor)))
  (define gxc#!class-struct?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'struct?)))
  (define gxc#!class-final?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'final?)))
  (define gxc#!class-system?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'system?)))
  (define gxc#!class-metaclass-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'metaclass)))
  (define gxc#!class-unchecked-methods-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'methods)))
  (define gxc#!class-template-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'template)))
  (define gxc#!class-interface-descriptor-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#!class-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!class::t 'id)))
  (define gxc#&!class-super
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'super)))
  (define gxc#&!class-precedence-list
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'precedence-list)))
  (define gxc#&!class-slots
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'slots)))
  (define gxc#&!class-fields
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'fields)))
  (define gxc#&!class-constructor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'constructor)))
  (define gxc#&!class-struct?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'struct?)))
  (define gxc#&!class-final?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'final?)))
  (define gxc#&!class-system?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'system?)))
  (define gxc#&!class-metaclass
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'metaclass)))
  (define gxc#&!class-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'methods)))
  (define gxc#&!class-template
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'template)))
  (define gxc#&!class-interface-descriptor
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#&!class-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!class::t 'id)))
  (define gxc#&!class-super-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'super)))
  (define gxc#&!class-precedence-list-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'precedence-list)))
  (define gxc#&!class-slots-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'slots)))
  (define gxc#&!class-fields-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'fields)))
  (define gxc#&!class-constructor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'constructor)))
  (define gxc#&!class-struct?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'struct?)))
  (define gxc#&!class-final?-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'final?)))
  (define gxc#&!class-system?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'system?)))
  (define gxc#&!class-metaclass-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'metaclass)))
  (define gxc#&!class-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'methods)))
  (define gxc#&!class-template-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'template)))
  (define gxc#&!class-interface-descriptor-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!class::t
       'interface-descriptor)))
  (define gxc#&!class-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!class::t 'id)))
  (define gxc#__!class-methods-set!
    (lambda (_%$obj294804%_ _%methods294805%_)
      (let* ((_%$obj294814%_ _%$obj294804%_)
             (_%methods294819%_ _%methods294805%_))
        (##unchecked-structure-set!
         _%$obj294814%_
         _%methods294819%_
         '11
         '#f
         '#f))))
  (define gxc#!class-methods-set!
    (lambda (_%$obj294766%_ _%methods294768%_)
      (let* ((_%$obj294781%_
              (let ((_%val294778%_ _%$obj294766%_))
                (if (##structure-instance-of? _%val294778%_ 'gxc#!class::t)
                    _%val294778%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!class? val)
                         'value:
                         _%val294778%_))
                      '#!void))))
             (_%methods294794%_
              (let ((_%val294786%_ _%methods294768%_))
                (if (or (not _%val294786%_)
                        (##structure-direct-instance-of?
                         _%val294786%_
                         'HashTable::t))
                    _%val294786%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         'value:
                         _%val294786%_))
                      '#!void)))))
        (gxc#__!class-methods-set! _%$obj294781%_ _%methods294794%_))))
  (define gxc#!predicate::t
    (let ((__tmp296859 (list gxc#!procedure::t))
          (__tmp296858 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!predicate::t
       '!predicate
       __tmp296859
       '()
       __tmp296858
       ':init!)))
  (define gxc#!predicate?
    (let () (##fast-call __make-class-predicate gxc#!predicate::t)))
  (define gxc#make-!predicate
    (lambda _%$args294763%_
      (##apply make-instance gxc#!predicate::t _%$args294763%_)))
  (define gxc#!predicate-id
    (let () (##fast-call __make-class-slot-accessor gxc#!predicate::t 'id)))
  (define gxc#!predicate-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!predicate::t 'signature)))
  (define gxc#!predicate-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!predicate::t 'id)))
  (define gxc#!predicate-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!predicate::t 'signature)))
  (define gxc#&!predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!predicate::t
       'id)))
  (define gxc#&!predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!predicate::t
       'signature)))
  (define gxc#&!predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!predicate::t 'id)))
  (define gxc#&!predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!predicate::t
       'signature)))
  (define gxc#__!predicate-signature-set!
    (lambda (_%$obj294738%_ _%signature294739%_)
      (let* ((_%$obj294748%_ _%$obj294738%_)
             (_%signature294753%_ _%signature294739%_))
        (##unchecked-structure-set!
         _%$obj294748%_
         _%signature294753%_
         '2
         '#f
         '#f))))
  (define gxc#!predicate-signature-set!
    (lambda (_%$obj294700%_ _%signature294702%_)
      (let* ((_%$obj294715%_
              (let ((_%val294712%_ _%$obj294700%_))
                (if (##structure-instance-of? _%val294712%_ 'gxc#!predicate::t)
                    _%val294712%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!predicate? val)
                         'value:
                         _%val294712%_))
                      '#!void))))
             (_%signature294728%_
              (let ((_%val294720%_ _%signature294702%_))
                (if (or (not _%val294720%_)
                        (##structure-direct-instance-of?
                         _%val294720%_
                         'gxc#!signature::t))
                    _%val294720%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294720%_))
                      '#!void)))))
        (gxc#__!predicate-signature-set! _%$obj294715%_ _%signature294728%_))))
  (define gxc#!instance-predicate::t
    (let ((__tmp296861 (list gxc#!predicate::t))
          (__tmp296860 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!instance-predicate::t
       '!instance-predicate
       __tmp296861
       '()
       __tmp296860
       ':init!)))
  (define gxc#!instance-predicate?
    (let () (##fast-call __make-class-predicate gxc#!instance-predicate::t)))
  (define gxc#make-!instance-predicate
    (lambda _%$args294697%_
      (##apply make-instance gxc#!instance-predicate::t _%$args294697%_)))
  (define gxc#!instance-predicate-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!instance-predicate::t 'id)))
  (define gxc#!instance-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#!instance-predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!instance-predicate::t 'id)))
  (define gxc#!instance-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#&!instance-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!instance-predicate::t
       'id)))
  (define gxc#&!instance-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#&!instance-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!instance-predicate::t
       'id)))
  (define gxc#&!instance-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!instance-predicate::t
       'signature)))
  (define gxc#__!instance-predicate-signature-set!
    (lambda (_%$obj294672%_ _%signature294673%_)
      (let* ((_%$obj294682%_ _%$obj294672%_)
             (_%signature294687%_ _%signature294673%_))
        (##unchecked-structure-set!
         _%$obj294682%_
         _%signature294687%_
         '2
         '#f
         '#f))))
  (define gxc#!instance-predicate-signature-set!
    (lambda (_%$obj294634%_ _%signature294636%_)
      (let* ((_%$obj294649%_
              (let ((_%val294646%_ _%$obj294634%_))
                (if (##structure-instance-of?
                     _%val294646%_
                     'gxc#!instance-predicate::t)
                    _%val294646%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!instance-predicate? val)
                         'value:
                         _%val294646%_))
                      '#!void))))
             (_%signature294662%_
              (let ((_%val294654%_ _%signature294636%_))
                (if (or (not _%val294654%_)
                        (##structure-direct-instance-of?
                         _%val294654%_
                         'gxc#!signature::t))
                    _%val294654%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294654%_))
                      '#!void)))))
        (gxc#__!instance-predicate-signature-set!
         _%$obj294649%_
         _%signature294662%_))))
  (define gxc#!interface-satisfiability-predicate::t
    (let ((__tmp296863 (list gxc#!procedure::t))
          (__tmp296862 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!interface-satisfiability-predicate::t
       '!interface-satisfiability-predicate
       __tmp296863
       '()
       __tmp296862
       ':init!)))
  (define gxc#!interface-satisfiability-predicate?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#!interface-satisfiability-predicate::t)))
  (define gxc#make-!interface-satisfiability-predicate
    (lambda _%$args294631%_
      (##apply make-instance
               gxc#!interface-satisfiability-predicate::t
               _%$args294631%_)))
  (define gxc#!interface-satisfiability-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#!interface-satisfiability-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#!interface-satisfiability-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#!interface-satisfiability-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#&!interface-satisfiability-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#&!interface-satisfiability-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#&!interface-satisfiability-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface-satisfiability-predicate::t
       'id)))
  (define gxc#&!interface-satisfiability-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface-satisfiability-predicate::t
       'signature)))
  (define gxc#__!interface-satisfiability-predicate-signature-set!
    (lambda (_%$obj294606%_ _%signature294607%_)
      (let* ((_%$obj294616%_ _%$obj294606%_)
             (_%signature294621%_ _%signature294607%_))
        (##unchecked-structure-set!
         _%$obj294616%_
         _%signature294621%_
         '2
         '#f
         '#f))))
  (define gxc#!interface-satisfiability-predicate-signature-set!
    (lambda (_%$obj294568%_ _%signature294570%_)
      (let* ((_%$obj294583%_
              (let ((_%val294580%_ _%$obj294568%_))
                (if (##structure-instance-of?
                     _%val294580%_
                     'gxc#!interface-satisfiability-predicate::t)
                    _%val294580%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!interface-satisfiability-predicate? val)
                         'value:
                         _%val294580%_))
                      '#!void))))
             (_%signature294596%_
              (let ((_%val294588%_ _%signature294570%_))
                (if (or (not _%val294588%_)
                        (##structure-direct-instance-of?
                         _%val294588%_
                         'gxc#!signature::t))
                    _%val294588%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294588%_))
                      '#!void)))))
        (gxc#__!interface-satisfiability-predicate-signature-set!
         _%$obj294583%_
         _%signature294596%_))))
  (define gxc#!constructor::t
    (let ((__tmp296865 (list gxc#!procedure::t))
          (__tmp296864 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!constructor::t
       '!constructor
       __tmp296865
       '()
       __tmp296864
       ':init!)))
  (define gxc#!constructor?
    (let () (##fast-call __make-class-predicate gxc#!constructor::t)))
  (define gxc#make-!constructor
    (lambda _%$args294565%_
      (##apply make-instance gxc#!constructor::t _%$args294565%_)))
  (define gxc#!constructor-id
    (let () (##fast-call __make-class-slot-accessor gxc#!constructor::t 'id)))
  (define gxc#!constructor-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!constructor::t 'signature)))
  (define gxc#!constructor-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!constructor::t 'id)))
  (define gxc#!constructor-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!constructor::t 'signature)))
  (define gxc#&!constructor-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!constructor::t
       'id)))
  (define gxc#&!constructor-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!constructor::t
       'signature)))
  (define gxc#&!constructor-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!constructor::t
       'id)))
  (define gxc#&!constructor-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!constructor::t
       'signature)))
  (define gxc#__!constructor-signature-set!
    (lambda (_%$obj294540%_ _%signature294541%_)
      (let* ((_%$obj294550%_ _%$obj294540%_)
             (_%signature294555%_ _%signature294541%_))
        (##unchecked-structure-set!
         _%$obj294550%_
         _%signature294555%_
         '2
         '#f
         '#f))))
  (define gxc#!constructor-signature-set!
    (lambda (_%$obj294502%_ _%signature294504%_)
      (let* ((_%$obj294517%_
              (let ((_%val294514%_ _%$obj294502%_))
                (if (##structure-instance-of?
                     _%val294514%_
                     'gxc#!constructor::t)
                    _%val294514%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!constructor? val)
                         'value:
                         _%val294514%_))
                      '#!void))))
             (_%signature294530%_
              (let ((_%val294522%_ _%signature294504%_))
                (if (or (not _%val294522%_)
                        (##structure-direct-instance-of?
                         _%val294522%_
                         'gxc#!signature::t))
                    _%val294522%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294522%_))
                      '#!void)))))
        (gxc#__!constructor-signature-set!
         _%$obj294517%_
         _%signature294530%_))))
  (define gxc#!accessor::t
    (let ((__tmp296867 (list gxc#!procedure::t))
          (__tmp296866 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!accessor::t
       '!accessor
       __tmp296867
       '(slot checked?)
       __tmp296866
       ':init!)))
  (define gxc#!accessor?
    (let () (##fast-call __make-class-predicate gxc#!accessor::t)))
  (define gxc#make-!accessor
    (lambda _%$args294499%_
      (##apply make-instance gxc#!accessor::t _%$args294499%_)))
  (define gxc#!accessor-slot
    (let () (##fast-call __make-class-slot-accessor gxc#!accessor::t 'slot)))
  (define gxc#!accessor-checked?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!accessor::t 'checked?)))
  (define gxc#!accessor-id
    (let () (##fast-call __make-class-slot-accessor gxc#!accessor::t 'id)))
  (define gxc#!accessor-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!accessor::t 'signature)))
  (define gxc#!accessor-slot-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!accessor::t 'slot)))
  (define gxc#!accessor-checked?-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!accessor::t 'checked?)))
  (define gxc#!accessor-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!accessor::t 'id)))
  (define gxc#!accessor-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!accessor::t 'signature)))
  (define gxc#&!accessor-slot
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'slot)))
  (define gxc#&!accessor-checked?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'checked?)))
  (define gxc#&!accessor-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!accessor::t 'id)))
  (define gxc#&!accessor-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!accessor::t
       'signature)))
  (define gxc#&!accessor-slot-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'slot)))
  (define gxc#&!accessor-checked?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'checked?)))
  (define gxc#&!accessor-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!accessor::t 'id)))
  (define gxc#&!accessor-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!accessor::t
       'signature)))
  (define gxc#__!accessor-signature-set!
    (lambda (_%$obj294474%_ _%signature294475%_)
      (let* ((_%$obj294484%_ _%$obj294474%_)
             (_%signature294489%_ _%signature294475%_))
        (##unchecked-structure-set!
         _%$obj294484%_
         _%signature294489%_
         '2
         '#f
         '#f))))
  (define gxc#!accessor-signature-set!
    (lambda (_%$obj294436%_ _%signature294438%_)
      (let* ((_%$obj294451%_
              (let ((_%val294448%_ _%$obj294436%_))
                (if (##structure-instance-of? _%val294448%_ 'gxc#!accessor::t)
                    _%val294448%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!accessor? val)
                         'value:
                         _%val294448%_))
                      '#!void))))
             (_%signature294464%_
              (let ((_%val294456%_ _%signature294438%_))
                (if (or (not _%val294456%_)
                        (##structure-direct-instance-of?
                         _%val294456%_
                         'gxc#!signature::t))
                    _%val294456%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294456%_))
                      '#!void)))))
        (gxc#__!accessor-signature-set! _%$obj294451%_ _%signature294464%_))))
  (define gxc#!mutator::t
    (let ((__tmp296869 (list gxc#!procedure::t))
          (__tmp296868 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!mutator::t
       '!mutator
       __tmp296869
       '(slot checked?)
       __tmp296868
       ':init!)))
  (define gxc#!mutator?
    (let () (##fast-call __make-class-predicate gxc#!mutator::t)))
  (define gxc#make-!mutator
    (lambda _%$args294433%_
      (##apply make-instance gxc#!mutator::t _%$args294433%_)))
  (define gxc#!mutator-slot
    (let () (##fast-call __make-class-slot-accessor gxc#!mutator::t 'slot)))
  (define gxc#!mutator-checked?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!mutator::t 'checked?)))
  (define gxc#!mutator-id
    (let () (##fast-call __make-class-slot-accessor gxc#!mutator::t 'id)))
  (define gxc#!mutator-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!mutator::t 'signature)))
  (define gxc#!mutator-slot-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'slot)))
  (define gxc#!mutator-checked?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'checked?)))
  (define gxc#!mutator-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!mutator::t 'id)))
  (define gxc#!mutator-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!mutator::t 'signature)))
  (define gxc#&!mutator-slot
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'slot)))
  (define gxc#&!mutator-checked?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'checked?)))
  (define gxc#&!mutator-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!mutator::t 'id)))
  (define gxc#&!mutator-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!mutator::t
       'signature)))
  (define gxc#&!mutator-slot-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!mutator::t 'slot)))
  (define gxc#&!mutator-checked?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!mutator::t
       'checked?)))
  (define gxc#&!mutator-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!mutator::t 'id)))
  (define gxc#&!mutator-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!mutator::t
       'signature)))
  (define gxc#__!mutator-signature-set!
    (lambda (_%$obj294408%_ _%signature294409%_)
      (let* ((_%$obj294418%_ _%$obj294408%_)
             (_%signature294423%_ _%signature294409%_))
        (##unchecked-structure-set!
         _%$obj294418%_
         _%signature294423%_
         '2
         '#f
         '#f))))
  (define gxc#!mutator-signature-set!
    (lambda (_%$obj294370%_ _%signature294372%_)
      (let* ((_%$obj294385%_
              (let ((_%val294382%_ _%$obj294370%_))
                (if (##structure-instance-of? _%val294382%_ 'gxc#!mutator::t)
                    _%val294382%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!mutator? val)
                         'value:
                         _%val294382%_))
                      '#!void))))
             (_%signature294398%_
              (let ((_%val294390%_ _%signature294372%_))
                (if (or (not _%val294390%_)
                        (##structure-direct-instance-of?
                         _%val294390%_
                         'gxc#!signature::t))
                    _%val294390%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294390%_))
                      '#!void)))))
        (gxc#__!mutator-signature-set! _%$obj294385%_ _%signature294398%_))))
  (define gxc#!fn::t
    (let ((__tmp296871 (list gxc#!procedure::t))
          (__tmp296870 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!fn::t
       '!fn
       __tmp296871
       '(arms verified?)
       __tmp296870
       '#f)))
  (define gxc#!fn? (let () (##fast-call __make-class-predicate gxc#!fn::t)))
  (define gxc#!fn-arms
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'arms)))
  (define gxc#!fn-verified?
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'verified?)))
  (define gxc#!fn-id
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'id)))
  (define gxc#!fn-signature
    (let () (##fast-call __make-class-slot-accessor gxc#!fn::t 'signature)))
  (define gxc#!fn-arms-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'arms)))
  (define gxc#!fn-verified?-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'verified?)))
  (define gxc#!fn-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'id)))
  (define gxc#!fn-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn::t 'signature)))
  (define gxc#&!fn-arms
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!fn::t 'arms)))
  (define gxc#&!fn-verified?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn::t
       'verified?)))
  (define gxc#&!fn-id
    (let () (##fast-call __make-class-slot-unchecked-accessor gxc#!fn::t 'id)))
  (define gxc#&!fn-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn::t
       'signature)))
  (define gxc#&!fn-arms-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'arms)))
  (define gxc#&!fn-verified?-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'verified?)))
  (define gxc#&!fn-id-set!
    (let () (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'id)))
  (define gxc#&!fn-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn::t 'signature)))
  (define gxc#__make-!fn
    (lambda (_%id294346%_
             _%signature294347%_
             _%arms294348%_
             _%verified?294349%_)
      (let ((_%signature294358%_ _%signature294347%_))
        (##structure
         gxc#!fn::t
         _%id294346%_
         _%signature294358%_
         _%arms294348%_
         _%verified?294349%_))))
  (define gxc#make-!fn
    (lambda (_%id294311%_
             _%signature294313%_
             _%arms294314%_
             _%verified?294316%_)
      (let ((_%signature294334%_
             (let ((_%val294326%_ _%signature294313%_))
               (if (or (not _%val294326%_)
                       (##structure-direct-instance-of?
                        _%val294326%_
                        'gxc#!signature::t))
                   _%val294326%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-base
                        'contract:
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        'value:
                        _%val294326%_))
                     '#!void)))))
        (gxc#__make-!fn
         _%id294311%_
         _%signature294334%_
         _%arms294314%_
         _%verified?294316%_))))
  (define gxc#__!fn-signature-set!
    (lambda (_%$obj294286%_ _%signature294287%_)
      (let* ((_%$obj294296%_ _%$obj294286%_)
             (_%signature294301%_ _%signature294287%_))
        (##unchecked-structure-set!
         _%$obj294296%_
         _%signature294301%_
         '2
         '#f
         '#f))))
  (define gxc#!fn-signature-set!
    (lambda (_%$obj294248%_ _%signature294250%_)
      (let* ((_%$obj294263%_
              (let ((_%val294260%_ _%$obj294248%_))
                (if (##structure-instance-of? _%val294260%_ 'gxc#!fn::t)
                    _%val294260%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!fn? val)
                         'value:
                         _%val294260%_))
                      '#!void))))
             (_%signature294276%_
              (let ((_%val294268%_ _%signature294250%_))
                (if (or (not _%val294268%_)
                        (##structure-direct-instance-of?
                         _%val294268%_
                         'gxc#!signature::t))
                    _%val294268%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294268%_))
                      '#!void)))))
        (gxc#__!fn-signature-set! _%$obj294263%_ _%signature294276%_))))
  (define gxc#!fn-arm::t
    (let ((__tmp296873 (list))
          (__tmp296872 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!fn-arm::t
       '!fn-arm
       __tmp296873
       '(minimum positional rest keywords other-keys? result)
       __tmp296872
       '#f)))
  (define gxc#!fn-arm?
    (let () (##fast-call __make-class-predicate gxc#!fn-arm::t)))
  (define gxc#make-!fn-arm
    (lambda _%$args294245%_
      (##apply make-instance gxc#!fn-arm::t _%$args294245%_)))
  (define gxc#!fn-arm-minimum
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'minimum)))
  (define gxc#!fn-arm-positional
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'positional)))
  (define gxc#!fn-arm-rest
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'rest)))
  (define gxc#!fn-arm-keywords
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'keywords)))
  (define gxc#!fn-arm-other-keys?
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'other-keys?)))
  (define gxc#!fn-arm-result
    (let () (##fast-call __make-class-slot-accessor gxc#!fn-arm::t 'result)))
  (define gxc#!fn-arm-minimum-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'minimum)))
  (define gxc#!fn-arm-positional-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'positional)))
  (define gxc#!fn-arm-rest-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'rest)))
  (define gxc#!fn-arm-keywords-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'keywords)))
  (define gxc#!fn-arm-other-keys?-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'other-keys?)))
  (define gxc#!fn-arm-result-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!fn-arm::t 'result)))
  (define gxc#&!fn-arm-minimum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'minimum)))
  (define gxc#&!fn-arm-positional
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'positional)))
  (define gxc#&!fn-arm-rest
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!fn-arm::t 'rest)))
  (define gxc#&!fn-arm-keywords
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'keywords)))
  (define gxc#&!fn-arm-other-keys?
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'other-keys?)))
  (define gxc#&!fn-arm-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!fn-arm::t
       'result)))
  (define gxc#&!fn-arm-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'minimum)))
  (define gxc#&!fn-arm-positional-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'positional)))
  (define gxc#&!fn-arm-rest-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!fn-arm::t 'rest)))
  (define gxc#&!fn-arm-keywords-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'keywords)))
  (define gxc#&!fn-arm-other-keys?-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'other-keys?)))
  (define gxc#&!fn-arm-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!fn-arm::t
       'result)))
  (define gxc#!parameter::t
    (let ((__tmp296875 (list gxc#!type::t))
          (__tmp296874 (cons (cons 'struct: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#!parameter::t
       '!parameter
       __tmp296875
       '()
       __tmp296874
       '#f)))
  (define gxc#!parameter?
    (let () (##fast-call __make-class-predicate gxc#!parameter::t)))
  (define gxc#make-!parameter
    (lambda _%$args294242%_
      (##apply make-instance gxc#!parameter::t _%$args294242%_)))
  (define gxc#!parameter-id
    (let () (##fast-call __make-class-slot-accessor gxc#!parameter::t 'id)))
  (define gxc#!parameter-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!parameter::t 'id)))
  (define gxc#&!parameter-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!parameter::t
       'id)))
  (define gxc#&!parameter-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!parameter::t 'id)))
  (define gxc#!forall::t
    (let ((__tmp296877 (list gxc#!procedure::t))
          (__tmp296876 (cons (cons 'struct: '#t) '((equal: comparison-key)))))
      (##fast-call
       make-class-type
       'gxc#!forall::t
       '!forall
       __tmp296877
       '(parameters body comparison-key)
       __tmp296876
       '#f)))
  (define gxc#!forall?
    (let () (##fast-call __make-class-predicate gxc#!forall::t)))
  (define gxc#!forall-parameters
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'parameters)))
  (define gxc#!forall-body
    (let () (##fast-call __make-class-slot-accessor gxc#!forall::t 'body)))
  (define gxc#!forall-comparison-key
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'comparison-key)))
  (define gxc#!forall-id
    (let () (##fast-call __make-class-slot-accessor gxc#!forall::t 'id)))
  (define gxc#!forall-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!forall::t 'signature)))
  (define gxc#!forall-parameters-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!forall::t 'parameters)))
  (define gxc#!forall-body-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'body)))
  (define gxc#!forall-comparison-key-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!forall::t 'comparison-key)))
  (define gxc#!forall-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'id)))
  (define gxc#!forall-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!forall::t 'signature)))
  (define gxc#&!forall-parameters
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'parameters)))
  (define gxc#&!forall-body
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!forall::t 'body)))
  (define gxc#&!forall-comparison-key
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'comparison-key)))
  (define gxc#&!forall-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!forall::t 'id)))
  (define gxc#&!forall-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!forall::t
       'signature)))
  (define gxc#&!forall-parameters-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'parameters)))
  (define gxc#&!forall-body-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!forall::t 'body)))
  (define gxc#&!forall-comparison-key-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'comparison-key)))
  (define gxc#&!forall-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!forall::t 'id)))
  (define gxc#&!forall-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!forall::t
       'signature)))
  (define gxc#__make-!forall
    (lambda (_%id294217%_
             _%signature294218%_
             _%parameters294219%_
             _%body294220%_
             _%comparison-key294221%_)
      (let ((_%signature294230%_ _%signature294218%_))
        (##structure
         gxc#!forall::t
         _%id294217%_
         _%signature294230%_
         _%parameters294219%_
         _%body294220%_
         _%comparison-key294221%_))))
  (define gxc#make-!forall
    (lambda (_%id294180%_
             _%signature294182%_
             _%parameters294183%_
             _%body294185%_
             _%comparison-key294187%_)
      (let ((_%signature294205%_
             (let ((_%val294197%_ _%signature294182%_))
               (if (or (not _%val294197%_)
                       (##structure-direct-instance-of?
                        _%val294197%_
                        'gxc#!signature::t))
                   _%val294197%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        'gerbil/compiler/optimize-base
                        'contract:
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        'value:
                        _%val294197%_))
                     '#!void)))))
        (gxc#__make-!forall
         _%id294180%_
         _%signature294205%_
         _%parameters294183%_
         _%body294185%_
         _%comparison-key294187%_))))
  (define gxc#__!forall-signature-set!
    (lambda (_%$obj294155%_ _%signature294156%_)
      (let* ((_%$obj294165%_ _%$obj294155%_)
             (_%signature294170%_ _%signature294156%_))
        (##unchecked-structure-set!
         _%$obj294165%_
         _%signature294170%_
         '2
         '#f
         '#f))))
  (define gxc#!forall-signature-set!
    (lambda (_%$obj294117%_ _%signature294119%_)
      (let* ((_%$obj294132%_
              (let ((_%val294129%_ _%$obj294117%_))
                (if (##structure-instance-of? _%val294129%_ 'gxc#!forall::t)
                    _%val294129%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!forall? val)
                         'value:
                         _%val294129%_))
                      '#!void))))
             (_%signature294145%_
              (let ((_%val294137%_ _%signature294119%_))
                (if (or (not _%val294137%_)
                        (##structure-direct-instance-of?
                         _%val294137%_
                         'gxc#!signature::t))
                    _%val294137%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val294137%_))
                      '#!void)))))
        (gxc#__!forall-signature-set! _%$obj294132%_ _%signature294145%_))))
  (define gxc#map-fn-type-operands__%
    (lambda (_%transform293981%_ _%arm293982%_ _%transform-result293983%_)
      (let* ((_%$%arm293984294001%_ _%arm293982%_)
             (_%$%E293986294004%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%arm293984294001%_
                         '([minimum
                            positional
                            rest
                            keywords
                            other-keys?
                            result])))
                '#!void))
             (_%$%K293987294060%_
              (lambda (_%result294007%_
                       _%other-keys?294008%_
                       _%keywords294009%_
                       _%rest294010%_
                       _%positional294011%_
                       _%minimum294012%_)
                (cons _%minimum294012%_
                      (cons (map _%transform293981%_ _%positional294011%_)
                            (cons (if _%rest294010%_
                                      (_%transform293981%_ _%rest294010%_)
                                      '#f)
                                  (cons (map (lambda (_%entry294014%_)
                                               (let* ((_%$%entry294015294026%_
                                                       _%entry294014%_)
                                                      (_%$%E294017294029%_
                                                       (lambda ()
                                                         (let ()
                                                           (declare (not safe))
                                                           (error '"No clause matching"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%entry294015294026%_
                          '([key required? type])))
                 '#!void))
              (_%$%K294018294036%_
               (lambda (_%type294032%_ _%required?294033%_ _%key294034%_)
                 (cons _%key294034%_
                       (cons _%required?294033%_
                             (cons (_%transform293981%_ _%type294032%_)
                                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (pair? _%$%entry294015294026%_)
                                                     (let ((_%$%hd294019294039%_
                                                            (##car _%$%entry294015294026%_))
                                                           (_%$%tl294020294041%_
                                                            (##cdr _%$%entry294015294026%_)))
                                                       (let ((_%key294044%_
                                                              _%$%hd294019294039%_))
                                                         (if (pair? _%$%tl294020294041%_)
                                                             (let ((_%$%hd294021294046%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl294020294041%_))
                           (_%$%tl294022294048%_ (##cdr _%$%tl294020294041%_)))
                       (let ((_%required?294051%_ _%$%hd294021294046%_))
                         (if (pair? _%$%tl294022294048%_)
                             (let ((_%$%hd294023294053%_
                                    (##car _%$%tl294022294048%_))
                                   (_%$%tl294024294055%_
                                    (##cdr _%$%tl294022294048%_)))
                               (let ((_%type294058%_ _%$%hd294023294053%_))
                                 (if (null? _%$%tl294024294055%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K294018294036%_
                                        _%type294058%_
                                        _%required?294051%_
                                        _%key294044%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E294017294029%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E294017294029%_)))))
                     (let () (declare (not safe)) (_%$%E294017294029%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%E294017294029%_)))))
                                             _%keywords294009%_)
                                        (cons _%other-keys?294008%_
                                              (cons (if _%result294007%_
                                                        (_%transform-result293983%_
                                                         _%result294007%_)
                                                        '#f)
                                                    '())))))))))
        (if (pair? _%$%arm293984294001%_)
            (let ((_%$%hd293988294063%_ (##car _%$%arm293984294001%_))
                  (_%$%tl293989294065%_ (##cdr _%$%arm293984294001%_)))
              (let ((_%minimum294068%_ _%$%hd293988294063%_))
                (if (pair? _%$%tl293989294065%_)
                    (let ((_%$%hd293990294070%_ (##car _%$%tl293989294065%_))
                          (_%$%tl293991294072%_ (##cdr _%$%tl293989294065%_)))
                      (let ((_%positional294075%_ _%$%hd293990294070%_))
                        (if (pair? _%$%tl293991294072%_)
                            (let ((_%$%hd293992294077%_
                                   (##car _%$%tl293991294072%_))
                                  (_%$%tl293993294079%_
                                   (##cdr _%$%tl293991294072%_)))
                              (let ((_%rest294082%_ _%$%hd293992294077%_))
                                (if (pair? _%$%tl293993294079%_)
                                    (let ((_%$%hd293994294084%_
                                           (##car _%$%tl293993294079%_))
                                          (_%$%tl293995294086%_
                                           (##cdr _%$%tl293993294079%_)))
                                      (let ((_%keywords294089%_
                                             _%$%hd293994294084%_))
                                        (if (pair? _%$%tl293995294086%_)
                                            (let ((_%$%hd293996294091%_
                                                   (##car _%$%tl293995294086%_))
                                                  (_%$%tl293997294093%_
                                                   (##cdr _%$%tl293995294086%_)))
                                              (let ((_%other-keys?294096%_
                                                     _%$%hd293996294091%_))
                                                (if (pair? _%$%tl293997294093%_)
                                                    (let ((_%$%hd293998294098%_
                                                           (##car _%$%tl293997294093%_))
                                                          (_%$%tl293999294100%_
                                                           (##cdr _%$%tl293997294093%_)))
                                                      (let ((_%result294103%_
                                                             _%$%hd293998294098%_))
                                                        (if (null? _%$%tl293999294100%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%K293987294060%_
                                                               _%result294103%_
                                                               _%other-keys?294096%_
                                                               _%keywords294089%_
                                                               _%rest294082%_
                                                               _%positional294075%_
                                                               _%minimum294068%_))
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%E293986294004%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E293986294004%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E293986294004%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E293986294004%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%E293986294004%_)))))
                    (let () (declare (not safe)) (_%$%E293986294004%_)))))
            (let () (declare (not safe)) (_%$%E293986294004%_))))))
  (define gxc#map-fn-type-operands__0
    (lambda (_%transform294108%_ _%arm294109%_)
      (let ((_%transform-result294111%_ _%transform294108%_))
        (gxc#map-fn-type-operands__%
         _%transform294108%_
         _%arm294109%_
         _%transform-result294111%_))))
  (define gxc#map-fn-type-operands
    (lambda (_g296878_ _g296879_ #!optional (_g296880_ '#!missing-argument))
      (cond ((##eq? _g296880_ '#!missing-argument)
             (gxc#map-fn-type-operands__0 _g296878_ _g296879_))
            (else
             (gxc#map-fn-type-operands__% _g296878_ _g296879_ _g296880_)))))
  (define gxc#map-signature-type
    (lambda (_%transform293871%_ _%expr293872%_)
      (let* ((_%$%expr293873293893%_ _%expr293872%_)
             (_%$%else293877293901%_ (lambda () _%expr293872%_)))
        (let ((_%$%K293885293956%_
               (lambda (_%args293952%_ _%runtime293953%_ _%name293954%_)
                 (cons 'application
                       (cons _%name293954%_
                             (cons (_%transform293871%_ _%runtime293953%_)
                                   (map _%transform293871%_
                                        _%args293952%_))))))
              (_%$%K293882293935%_
               (lambda (_%arms293928%_ _%tag293929%_)
                 (cons _%tag293929%_
                       (map (lambda (_%$%g293930293932%_)
                              (gxc#map-fn-type-operands__0
                               _%transform293871%_
                               _%$%g293930293932%_))
                            _%arms293928%_))))
              (_%$%K293879293908%_
               (lambda (_%types293905%_ _%tag293906%_)
                 (cons _%tag293906%_
                       (map _%transform293871%_ _%types293905%_)))))
          (let ((_%__match296239296240%_
                 (lambda (_%$%hd293883293938%_ _%$%tl293884293940%_)
                   (if (##eq? _%$%hd293883293938%_ 'verified-fn)
                       (let ((_%tag293943%_ _%$%hd293883293938%_)
                             (_%arms293947%_ _%$%tl293884293940%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K293882293935%_ _%arms293947%_ _%tag293943%_)))
                       (if (memq _%$%hd293883293938%_
                                 '(union nullable values refined soft repeat))
                           (let ((_%tag293916%_ _%$%hd293883293938%_)
                                 (_%types293922%_ _%$%tl293884293940%_))
                             (let ()
                               (declare (not safe))
                               (_%$%K293879293908%_
                                _%types293922%_
                                _%tag293916%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else293877293901%_)))))))
            (if (pair? _%$%expr293873293893%_)
                (let ((_%$%tl293887293961%_ (##cdr _%$%expr293873293893%_))
                      (_%$%hd293886293959%_ (##car _%$%expr293873293893%_)))
                  (if (##eq? _%$%hd293886293959%_ 'application)
                      (if (pair? _%$%tl293887293961%_)
                          (let ((_%$%tl293889293966%_
                                 (##cdr _%$%tl293887293961%_))
                                (_%$%hd293888293964%_
                                 (##car _%$%tl293887293961%_)))
                            (if (pair? _%$%tl293889293966%_)
                                (let ((_%$%tl293891293973%_
                                       (##cdr _%$%tl293889293966%_))
                                      (_%$%hd293890293971%_
                                       (##car _%$%tl293889293966%_)))
                                  (let ((_%name293969%_ _%$%hd293888293964%_)
                                        (_%runtime293976%_
                                         _%$%hd293890293971%_)
                                        (_%args293978%_ _%$%tl293891293973%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K293885293956%_
                                       _%args293978%_
                                       _%runtime293976%_
                                       _%name293969%_))))
                                (if (memq _%$%hd293886293959%_
                                          '(union nullable
                                                  values
                                                  refined
                                                  soft
                                                  repeat))
                                    (let ((_%tag293916%_ _%$%hd293886293959%_)
                                          (_%types293922%_
                                           _%$%tl293887293961%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K293879293908%_
                                         _%types293922%_
                                         _%tag293916%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else293877293901%_)))))
                          (if (memq _%$%hd293886293959%_
                                    '(union nullable
                                            values
                                            refined
                                            soft
                                            repeat))
                              (let ((_%tag293916%_ _%$%hd293886293959%_)
                                    (_%types293922%_ _%$%tl293887293961%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K293879293908%_
                                   _%types293922%_
                                   _%tag293916%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else293877293901%_))))
                      (if (##eq? _%$%hd293886293959%_ 'fn)
                          (let ((_%tag293943%_ _%$%hd293886293959%_)
                                (_%arms293945%_ _%$%tl293887293961%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K293882293935%_
                               _%arms293945%_
                               _%tag293943%_)))
                          (_%__match296239296240%_
                           _%$%hd293886293959%_
                           _%$%tl293887293961%_))))
                (let () (declare (not safe)) (_%$%else293877293901%_))))))))
  (define gxc#read-quantified-type
    (lambda (_%where293751%_ _%expr293752%_)
      (letrec ((_%read-type293754%_
                (lambda (_%expr293756%_ _%scopes293757%_)
                  (let* ((_%$%expr293758293784%_ _%expr293756%_)
                         (_%$%else293762293796%_
                          (lambda ()
                            (gxc#map-signature-type
                             (lambda (_%$%g293791293793%_)
                               (let ()
                                 (declare (not safe))
                                 (_%read-type293754%_
                                  _%$%g293791293793%_
                                  _%scopes293757%_)))
                             _%expr293756%_))))
                    (let ((_%$%K293774293846%_
                           (lambda (_%body293839%_ _%count293840%_)
                             (if (and (fixnum? _%count293840%_)
                                      (##fxpositive? _%count293840%_))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Expected a positive type parameter count"
                                    _%where293751%_
                                    _%expr293756%_)))
                             (let ((_%parameters293844%_
                                    (map (lambda (_%_293842%_)
                                           (##structure
                                            gxc#!parameter::t
                                            (##gensym 'parameter)))
                                         (##iota _%count293840%_))))
                               (gxc#make-quantified-type
                                _%parameters293844%_
                                (let ((__tmp296881
                                       (cons _%parameters293844%_
                                             _%scopes293757%_)))
                                  (declare (not safe))
                                  (_%read-type293754%_
                                   _%body293839%_
                                   __tmp296881))))))
                          (_%$%K293767293814%_
                           (lambda (_%index293811%_ _%depth293812%_)
                             (if (and (fixnum? _%depth293812%_)
                                      (##fx<= '0 _%depth293812%_)
                                      (##fx< _%depth293812%_
                                             (length _%scopes293757%_))
                                      (fixnum? _%index293811%_)
                                      (##fx<= '0 _%index293811%_)
                                      (##fx< _%index293811%_
                                             (length (list-ref
                                                      _%scopes293757%_
                                                      _%depth293812%_))))
                                 '#!void
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Type parameter is outside its binder"
                                    _%where293751%_
                                    _%expr293756%_)))
                             (list-ref
                              (list-ref _%scopes293757%_ _%depth293812%_)
                              _%index293811%_)))
                          (_%$%K293764293801%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gxc#raise-compile-error
                                '"Malformed quantified type"
                                _%where293751%_
                                _%expr293756%_)))))
                      (if (pair? _%$%expr293758293784%_)
                          (let ((_%$%tl293776293851%_
                                 (##cdr _%$%expr293758293784%_))
                                (_%$%hd293775293849%_
                                 (##car _%$%expr293758293784%_)))
                            (if (##eq? _%$%hd293775293849%_ 'forall)
                                (if (pair? _%$%tl293776293851%_)
                                    (let ((_%$%tl293778293856%_
                                           (##cdr _%$%tl293776293851%_))
                                          (_%$%hd293777293854%_
                                           (##car _%$%tl293776293851%_)))
                                      (if (pair? _%$%tl293778293856%_)
                                          (let ((_%$%tl293780293863%_
                                                 (##cdr _%$%tl293778293856%_))
                                                (_%$%hd293779293861%_
                                                 (##car _%$%tl293778293856%_)))
                                            (if (pair? _%$%hd293779293861%_)
                                                (let ((_%$%hd293781293868%_
                                                       (##car _%$%hd293779293861%_)))
                                                  (if (##eq? _%$%hd293781293868%_
                                                             'fn)
                                                      (if (null? _%$%tl293780293863%_)
                                                          (let ((_%count293859%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd293777293854%_)
                        (_%body293866%_ _%$%hd293779293861%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K293774293846%_ _%body293866%_ _%count293859%_)))
                  (let () (declare (not safe)) (_%$%K293764293801%_)))
              (let () (declare (not safe)) (_%$%K293764293801%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K293764293801%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K293764293801%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K293764293801%_)))
                                (if (##eq? _%$%hd293775293849%_ 'parameter)
                                    (if (pair? _%$%tl293776293851%_)
                                        (let ((_%$%tl293771293824%_
                                               (##cdr _%$%tl293776293851%_))
                                              (_%$%hd293770293822%_
                                               (##car _%$%tl293776293851%_)))
                                          (if (pair? _%$%tl293771293824%_)
                                              (let ((_%$%tl293773293831%_
                                                     (##cdr _%$%tl293771293824%_))
                                                    (_%$%hd293772293829%_
                                                     (##car _%$%tl293771293824%_)))
                                                (if (null? _%$%tl293773293831%_)
                                                    (let ((_%depth293827%_
                                                           _%$%hd293770293822%_)
                                                          (_%index293834%_
                                                           _%$%hd293772293829%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K293767293814%_
                                                         _%index293834%_
                                                         _%depth293827%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K293764293801%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K293764293801%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K293764293801%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else293762293796%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%else293762293796%_))))))))
        (let ()
          (declare (not safe))
          (_%read-type293754%_ _%expr293752%_ '())))))
  (define gxc#parameter-reference
    (lambda (_%parameter293699%_ _%scopes293700%_)
      (let _%loop293702%_ ((_%scopes293704%_ _%scopes293700%_)
                           (_%depth293705%_ '0))
        (let* ((_%$%scopes293706293715%_ _%scopes293704%_)
               (_%$%E293709293719%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%scopes293706293715%_
                           '([parameters . outer])
                           '([])))
                  '#!void)))
          (let ((_%$%K293711293739%_
                 (lambda (_%outer293730%_ _%parameters293731%_)
                   (let ((_%$e293733%_
                          (memq _%parameter293699%_ _%parameters293731%_)))
                     (if _%$e293733%_
                         (let ((_%tail293736%_ _%$e293733%_))
                           (cons 'parameter
                                 (cons _%depth293705%_
                                       (cons (let ((_g296206_
                                                    (length _%parameters293731%_))
                                                   (_g296207_
                                                    (length _%tail293736%_)))
                                               (let ((_g296208_
                                                      (##fx-? _g296206_
                                                              _g296207_)))
                                                 (if _g296208_
                                                     _g296208_
                                                     (- _g296206_ _g296207_))))
                                             '()))))
                         (let ((__tmp296882 (fx+ _%depth293705%_ '1)))
                           (declare (not safe))
                           (_%loop293702%_ _%outer293730%_ __tmp296882))))))
                (_%$%K293710293724%_ (lambda () '#f)))
            (let ((_%$%try-match293708293727%_
                   (lambda ()
                     (if (null? _%$%scopes293706293715%_)
                         (let () (declare (not safe)) (_%$%K293710293724%_))
                         (let ()
                           (declare (not safe))
                           (_%$%E293709293719%_))))))
              (if (pair? _%$%scopes293706293715%_)
                  (let ((_%$%tl293713293744%_ (##cdr _%$%scopes293706293715%_))
                        (_%$%hd293712293742%_
                         (##car _%$%scopes293706293715%_)))
                    (let ((_%parameters293747%_ _%$%hd293712293742%_)
                          (_%outer293749%_ _%$%tl293713293744%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K293711293739%_
                         _%outer293749%_
                         _%parameters293747%_))))
                  (let ()
                    (declare (not safe))
                    (_%$%try-match293708293727%_)))))))))
  (define gxc#write-quantified-type__%
    (lambda (_%type293666%_ _%local?293667%_)
      (letrec ((_%write-type293669%_
                (lambda (_%expr293671%_ _%scopes293672%_)
                  (if (##structure-instance-of? _%expr293671%_ 'gxc#!forall::t)
                      (let ((_%parameters293675%_
                             (##unchecked-structure-ref
                              _%expr293671%_
                              '3
                              '#f
                              '#f)))
                        (cons 'forall
                              (cons (length _%parameters293675%_)
                                    (cons (let ((__tmp296884
                                                 (##unchecked-structure-ref
                                                  _%expr293671%_
                                                  '4
                                                  '#f
                                                  '#f))
                                                (__tmp296883
                                                 (cons _%parameters293675%_
                                                       _%scopes293672%_)))
                                            (declare (not safe))
                                            (_%write-type293669%_
                                             __tmp296884
                                             __tmp296883))
                                          '()))))
                      (if (##structure-instance-of?
                           _%expr293671%_
                           'gxc#!parameter::t)
                          (let ((_%$e293678%_
                                 (gxc#parameter-reference
                                  _%expr293671%_
                                  _%scopes293672%_)))
                            (if _%$e293678%_
                                _%$e293678%_
                                (let ((_%$e293681%_
                                       (if _%local?293667%_
                                           _%expr293671%_
                                           '#f)))
                                  (if _%$e293681%_
                                      _%$e293681%_
                                      (let ()
                                        (declare (not safe))
                                        (gxc#raise-compile-error
                                         '"Cannot publish a free type parameter"
                                         _%expr293671%_))))))
                          (gxc#map-signature-type
                           (lambda (_%$%g293684293686%_)
                             (let ()
                               (declare (not safe))
                               (_%write-type293669%_
                                _%$%g293684293686%_
                                _%scopes293672%_)))
                           _%expr293671%_))))))
        (let ()
          (declare (not safe))
          (_%write-type293669%_ _%type293666%_ '())))))
  (define gxc#write-quantified-type__0
    (lambda (_%type293692%_)
      (let ((_%local?293694%_ '#f))
        (gxc#write-quantified-type__% _%type293692%_ _%local?293694%_))))
  (define gxc#write-quantified-type
    (lambda (_g296885_ #!optional (_g296886_ '#!missing-argument))
      (cond ((##eq? _g296886_ '#!missing-argument)
             (gxc#write-quantified-type__0 _g296885_))
            (else (gxc#write-quantified-type__% _g296885_ _g296886_)))))
  (define gxc#make-quantified-type
    (lambda (_%parameters293624%_ _%body293625%_)
      (let ((_%type293662%_
             (let* ((_%id293627%_ 'procedure)
                    (_%signature293630%_ '#f)
                    (_%parameters293633%_ _%parameters293624%_)
                    (_%body293636%_ _%body293625%_)
                    (_%comparison-key293639%_ '#f)
                    (_%signature293651%_ _%signature293630%_))
               (gxc#__make-!forall
                _%id293627%_
                _%signature293651%_
                _%parameters293633%_
                _%body293636%_
                _%comparison-key293639%_))))
        (##unchecked-structure-set!
         _%type293662%_
         (gxc#write-quantified-type__% _%type293662%_ '#t)
         '5
         '#f
         '#f)
        _%type293662%_)))
  (define gxc#repeated-input?
    (lambda (_%term293622%_)
      (if (pair? _%term293622%_) (eq? (##car _%term293622%_) 'repeat) '#f)))
  (define gxc#__variadic-quantified-type?
    (lambda (_%type293599%_)
      (let ((_%type293608%_ _%type293599%_))
        (let ((__tmp296888
               (lambda (_%arm293620%_)
                 (let ((__tmp296889 (cadr _%arm293620%_)))
                   (##fast-call ormap__0 gxc#repeated-input? __tmp296889))))
              (__tmp296887
               (cdr (##unchecked-structure-ref _%type293608%_ '4 '#f '#f))))
          (##fast-call ormap__0 __tmp296888 __tmp296887)))))
  (define gxc#variadic-quantified-type?
    (lambda (_%type293578%_)
      (let ((_%type293587%_ _%type293578%_))
        (gxc#__variadic-quantified-type? _%type293587%_))))
  (define gxc#__expand-variadic-arm
    (lambda (_%arm293428%_ _%parameter293429%_ _%count293430%_)
      (let ((_%arm293439%_ _%arm293428%_))
        (letrec* ((_%positions293451%_
                   (map (lambda (_%_293576%_)
                          (##structure
                           gxc#!parameter::t
                           (##gensym 'parameter)))
                        (iota _%count293430%_)))
                  (_%expand293454%_
                   (lambda (_%type293544%_)
                     (let* ((_%$%type293545293553%_ _%type293544%_)
                            (_%$%else293547293561%_
                             (lambda ()
                               (gxc#map-signature-type
                                _%expand293454%_
                                _%type293544%_)))
                            (_%$%K293549293566%_
                             (lambda (_%arms293564%_)
                               (cons 'fn
                                     (map _%expand-arm293456%_
                                          _%arms293564%_)))))
                       (if (pair? _%$%type293545293553%_)
                           (let ((_%$%hd293550293569%_
                                  (##car _%$%type293545293553%_))
                                 (_%$%tl293551293571%_
                                  (##cdr _%$%type293545293553%_)))
                             (if (##eq? _%$%hd293550293569%_ 'fn)
                                 (let ((_%arms293574%_ _%$%tl293551293571%_))
                                   (declare (not safe))
                                   (_%$%K293549293566%_ _%arms293574%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else293547293561%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%else293547293561%_))))))
                  (_%expand-input293455%_
                   (lambda (_%input293534%_ _%rest293535%_)
                     (if (gxc#repeated-input? _%input293534%_)
                         (let ((__tmp296890
                                (lambda (_%position293537%_ _%tail293538%_)
                                  (letrec ((_%subst293540%_
                                            (lambda (_%type293542%_)
                                              (if (eq? _%type293542%_
                                                       _%parameter293429%_)
                                                  _%position293537%_
                                                  (gxc#map-signature-type
                                                   _%subst293540%_
                                                   _%type293542%_)))))
                                    (cons (let ((__tmp296891
                                                 (cadr _%input293534%_)))
                                            (declare (not safe))
                                            (_%subst293540%_ __tmp296891))
                                          _%tail293538%_)))))
                           (##fast-call
                            foldr__0
                            __tmp296890
                            _%rest293535%_
                            _%positions293451%_))
                         (cons (let ()
                                 (declare (not safe))
                                 (_%expand293454%_ _%input293534%_))
                               _%rest293535%_))))
                  (_%expand-arm293456%_
                   (lambda (_%fields293458%_)
                     (let* ((_%$%fields293459293476%_ _%fields293458%_)
                            (_%$%E293461293479%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (error '"No clause matching"
                                        _%$%fields293459293476%_
                                        '([minimum
                                           inputs
                                           rest
                                           keys
                                           others?
                                           result])))
                               '#!void))
                            (_%$%K293462293489%_
                             (lambda (_%result293482%_
                                      _%others?293483%_
                                      _%keys293484%_
                                      _%rest293485%_
                                      _%inputs293486%_
                                      _%minimum293487%_)
                               (cons (if (let ()
                                           (##fast-call
                                            ormap__0
                                            gxc#repeated-input?
                                            _%inputs293486%_))
                                         (+ _%minimum293487%_ _%count293430%_)
                                         _%minimum293487%_)
                                     (cons (let ()
                                             (##fast-call
                                              foldr__0
                                              _%expand-input293455%_
                                              '()
                                              _%inputs293486%_))
                                           (cons _%rest293485%_
                                                 (cons _%keys293484%_
                                                       (cons _%others?293483%_
                                                             (cons (if _%result293482%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (let ()
                                 (declare (not safe))
                                 (_%expand293454%_ _%result293482%_))
                               '#f)
                           '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                       (if (pair? _%$%fields293459293476%_)
                           (let ((_%$%hd293463293492%_
                                  (##car _%$%fields293459293476%_))
                                 (_%$%tl293464293494%_
                                  (##cdr _%$%fields293459293476%_)))
                             (let ((_%minimum293497%_ _%$%hd293463293492%_))
                               (if (pair? _%$%tl293464293494%_)
                                   (let ((_%$%hd293465293499%_
                                          (##car _%$%tl293464293494%_))
                                         (_%$%tl293466293501%_
                                          (##cdr _%$%tl293464293494%_)))
                                     (let ((_%inputs293504%_
                                            _%$%hd293465293499%_))
                                       (if (pair? _%$%tl293466293501%_)
                                           (let ((_%$%hd293467293506%_
                                                  (##car _%$%tl293466293501%_))
                                                 (_%$%tl293468293508%_
                                                  (##cdr _%$%tl293466293501%_)))
                                             (let ((_%rest293511%_
                                                    _%$%hd293467293506%_))
                                               (if (pair? _%$%tl293468293508%_)
                                                   (let ((_%$%hd293469293513%_
                                                          (##car _%$%tl293468293508%_))
                                                         (_%$%tl293470293515%_
                                                          (##cdr _%$%tl293468293508%_)))
                                                     (let ((_%keys293518%_
                                                            _%$%hd293469293513%_))
                                                       (if (pair? _%$%tl293470293515%_)
                                                           (let ((_%$%hd293471293520%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl293470293515%_))
                         (_%$%tl293472293522%_ (##cdr _%$%tl293470293515%_)))
                     (let ((_%others?293525%_ _%$%hd293471293520%_))
                       (if (pair? _%$%tl293472293522%_)
                           (let ((_%$%hd293473293527%_
                                  (##car _%$%tl293472293522%_))
                                 (_%$%tl293474293529%_
                                  (##cdr _%$%tl293472293522%_)))
                             (let ((_%result293532%_ _%$%hd293473293527%_))
                               (if (null? _%$%tl293474293529%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K293462293489%_
                                      _%result293532%_
                                      _%others?293525%_
                                      _%keys293518%_
                                      _%rest293511%_
                                      _%inputs293504%_
                                      _%minimum293497%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E293461293479%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E293461293479%_)))))
                   (let () (declare (not safe)) (_%$%E293461293479%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E293461293479%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E293461293479%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E293461293479%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%E293461293479%_)))))))
          (let ((_g296791_ gxc#make-!fn-arm)
                (_g296792_
                 (let ((__tmp296892
                        (cdr (let ()
                               (##fast-call __struct->list _%arm293439%_)))))
                   (declare (not safe))
                   (_%expand-arm293456%_ __tmp296892))))
            (if (list? _g296792_)
                (##apply _g296791_ _g296792_)
                (apply _g296791_ _g296792_)))))))
  (define gxc#expand-variadic-arm
    (lambda (_%arm293405%_ _%parameter293406%_ _%count293407%_)
      (let ((_%arm293416%_ _%arm293405%_))
        (gxc#__expand-variadic-arm
         _%arm293416%_
         _%parameter293406%_
         _%count293407%_))))
  (define gxc#__instantiate-quantified-type
    (lambda (_%where293373%_ _%type293374%_ _%actuals293375%_)
      (let ((_%type293384%_ _%type293374%_))
        (if (##fx= (length (##unchecked-structure-ref
                            _%type293384%_
                            '3
                            '#f
                            '#f))
                   (length _%actuals293375%_))
            '#!void
            (let ((__tmp296893
                   (length (##unchecked-structure-ref
                            _%type293384%_
                            '3
                            '#f
                            '#f))))
              (declare (not safe))
              (gxc#raise-compile-error
               '"Wrong number of type arguments"
               _%where293373%_
               __tmp296893
               _%actuals293375%_)))
        (let ((_%bindings293396%_
               (map cons
                    (##unchecked-structure-ref _%type293384%_ '3 '#f '#f)
                    _%actuals293375%_)))
          (letrec ((_%subst293398%_
                    (lambda (_%expr293400%_)
                      (if (##structure-instance-of?
                           _%expr293400%_
                           'gxc#!parameter::t)
                          (let ()
                            (##fast-call
                             agetq__case1
                             _%expr293400%_
                             _%bindings293396%_
                             _%expr293400%_))
                          (if (##structure-instance-of?
                               _%expr293400%_
                               'gxc#!forall::t)
                              (gxc#make-quantified-type
                               (##unchecked-structure-ref
                                _%expr293400%_
                                '3
                                '#f
                                '#f)
                               (let ((__tmp296894
                                      (##unchecked-structure-ref
                                       _%expr293400%_
                                       '4
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%subst293398%_ __tmp296894)))
                              (gxc#map-signature-type
                               _%subst293398%_
                               _%expr293400%_))))))
            (gxc#optimizer-resolve-type-expression
             _%where293373%_
             (let ((__tmp296895
                    (##unchecked-structure-ref _%type293384%_ '4 '#f '#f)))
               (declare (not safe))
               (_%subst293398%_ __tmp296895))))))))
  (define gxc#instantiate-quantified-type
    (lambda (_%where293350%_ _%type293351%_ _%actuals293352%_)
      (let ((_%type293361%_ _%type293351%_))
        (gxc#__instantiate-quantified-type
         _%where293350%_
         _%type293361%_
         _%actuals293352%_))))
  (define gxc#!interface::t
    (let ((__tmp296897 (list gxc#!type::t))
          (__tmp296896 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!interface::t
       '!interface
       __tmp296897
       '(methods)
       __tmp296896
       '#f)))
  (define gxc#!interface?
    (let () (##fast-call __make-class-predicate gxc#!interface::t)))
  (define gxc#make-!interface
    (lambda _%$args293347%_
      (##apply make-instance gxc#!interface::t _%$args293347%_)))
  (define gxc#!interface-methods
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!interface::t 'methods)))
  (define gxc#!interface-id
    (let () (##fast-call __make-class-slot-accessor gxc#!interface::t 'id)))
  (define gxc#!interface-methods-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!interface::t 'methods)))
  (define gxc#!interface-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!interface::t 'id)))
  (define gxc#&!interface-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface::t
       'methods)))
  (define gxc#&!interface-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!interface::t
       'id)))
  (define gxc#&!interface-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!interface::t
       'methods)))
  (define gxc#&!interface-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!interface::t 'id)))
  (define gxc#!lambda::t
    (let ((__tmp296899 (list gxc#!procedure::t))
          (__tmp296898 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!lambda::t
       '!lambda
       __tmp296899
       '(arity dispatch inline inline-typedecl)
       __tmp296898
       ':init!)))
  (define gxc#!lambda?
    (let () (##fast-call __make-class-predicate gxc#!lambda::t)))
  (define gxc#make-!lambda
    (lambda _%$args293344%_
      (##apply make-instance gxc#!lambda::t _%$args293344%_)))
  (define gxc#!lambda-arity
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'arity)))
  (define gxc#!lambda-dispatch
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'dispatch)))
  (define gxc#!lambda-inline
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'inline)))
  (define gxc#!lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#!lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!lambda::t 'id)))
  (define gxc#!lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!lambda::t 'signature)))
  (define gxc#!lambda-arity-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'arity)))
  (define gxc#!lambda-dispatch-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'dispatch)))
  (define gxc#!lambda-inline-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'inline)))
  (define gxc#!lambda-inline-typedecl-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!lambda::t 'inline-typedecl)))
  (define gxc#!lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'id)))
  (define gxc#!lambda-unchecked-signature-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!lambda::t 'signature)))
  (define gxc#&!lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'arity)))
  (define gxc#&!lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'dispatch)))
  (define gxc#&!lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'inline)))
  (define gxc#&!lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#&!lambda-id
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor gxc#!lambda::t 'id)))
  (define gxc#&!lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!lambda::t
       'signature)))
  (define gxc#&!lambda-arity-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!lambda::t 'arity)))
  (define gxc#&!lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'dispatch)))
  (define gxc#&!lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'inline)))
  (define gxc#&!lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'inline-typedecl)))
  (define gxc#&!lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!lambda::t 'id)))
  (define gxc#&!lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!lambda::t
       'signature)))
  (define gxc#__!lambda-signature-set!
    (lambda (_%$obj293319%_ _%signature293320%_)
      (let* ((_%$obj293329%_ _%$obj293319%_)
             (_%signature293334%_ _%signature293320%_))
        (##unchecked-structure-set!
         _%$obj293329%_
         _%signature293334%_
         '2
         '#f
         '#f))))
  (define gxc#!lambda-signature-set!
    (lambda (_%$obj293281%_ _%signature293283%_)
      (let* ((_%$obj293296%_
              (let ((_%val293293%_ _%$obj293281%_))
                (if (##structure-instance-of? _%val293293%_ 'gxc#!lambda::t)
                    _%val293293%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!lambda? val)
                         'value:
                         _%val293293%_))
                      '#!void))))
             (_%signature293309%_
              (let ((_%val293301%_ _%signature293283%_))
                (if (or (not _%val293301%_)
                        (##structure-direct-instance-of?
                         _%val293301%_
                         'gxc#!signature::t))
                    _%val293301%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val293301%_))
                      '#!void)))))
        (gxc#__!lambda-signature-set! _%$obj293296%_ _%signature293309%_))))
  (define gxc#!case-lambda::t
    (let ((__tmp296901 (list gxc#!procedure::t))
          (__tmp296900 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!case-lambda::t
       '!case-lambda
       __tmp296901
       '(clauses)
       __tmp296900
       ':init!)))
  (define gxc#!case-lambda?
    (let () (##fast-call __make-class-predicate gxc#!case-lambda::t)))
  (define gxc#make-!case-lambda
    (lambda _%$args293278%_
      (##apply make-instance gxc#!case-lambda::t _%$args293278%_)))
  (define gxc#!case-lambda-clauses
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'clauses)))
  (define gxc#!case-lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'id)))
  (define gxc#!case-lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!case-lambda::t 'signature)))
  (define gxc#!case-lambda-clauses-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'clauses)))
  (define gxc#!case-lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'id)))
  (define gxc#!case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!case-lambda::t 'signature)))
  (define gxc#&!case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'clauses)))
  (define gxc#&!case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'id)))
  (define gxc#&!case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!case-lambda::t
       'signature)))
  (define gxc#&!case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'clauses)))
  (define gxc#&!case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'id)))
  (define gxc#&!case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!case-lambda::t
       'signature)))
  (define gxc#__!case-lambda-signature-set!
    (lambda (_%$obj293253%_ _%signature293254%_)
      (let* ((_%$obj293263%_ _%$obj293253%_)
             (_%signature293268%_ _%signature293254%_))
        (##unchecked-structure-set!
         _%$obj293263%_
         _%signature293268%_
         '2
         '#f
         '#f))))
  (define gxc#!case-lambda-signature-set!
    (lambda (_%$obj293215%_ _%signature293217%_)
      (let* ((_%$obj293230%_
              (let ((_%val293227%_ _%$obj293215%_))
                (if (##structure-instance-of?
                     _%val293227%_
                     'gxc#!case-lambda::t)
                    _%val293227%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!case-lambda? val)
                         'value:
                         _%val293227%_))
                      '#!void))))
             (_%signature293243%_
              (let ((_%val293235%_ _%signature293217%_))
                (if (or (not _%val293235%_)
                        (##structure-direct-instance-of?
                         _%val293235%_
                         'gxc#!signature::t))
                    _%val293235%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val293235%_))
                      '#!void)))))
        (gxc#__!case-lambda-signature-set!
         _%$obj293230%_
         _%signature293243%_))))
  (define gxc#!kw-lambda::t
    (let ((__tmp296903 (list gxc#!procedure::t))
          (__tmp296902 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!kw-lambda::t
       '!kw-lambda
       __tmp296903
       '(table dispatch)
       __tmp296902
       ':init!)))
  (define gxc#!kw-lambda?
    (let () (##fast-call __make-class-predicate gxc#!kw-lambda::t)))
  (define gxc#make-!kw-lambda
    (lambda _%$args293212%_
      (##apply make-instance gxc#!kw-lambda::t _%$args293212%_)))
  (define gxc#!kw-lambda-table
    (let () (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'table)))
  (define gxc#!kw-lambda-dispatch
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'dispatch)))
  (define gxc#!kw-lambda-id
    (let () (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'id)))
  (define gxc#!kw-lambda-signature
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda::t 'signature)))
  (define gxc#!kw-lambda-table-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'table)))
  (define gxc#!kw-lambda-dispatch-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'dispatch)))
  (define gxc#!kw-lambda-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'id)))
  (define gxc#!kw-lambda-unchecked-signature-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda::t 'signature)))
  (define gxc#&!kw-lambda-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'table)))
  (define gxc#&!kw-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'dispatch)))
  (define gxc#&!kw-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'id)))
  (define gxc#&!kw-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda::t
       'signature)))
  (define gxc#&!kw-lambda-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'table)))
  (define gxc#&!kw-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'dispatch)))
  (define gxc#&!kw-lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator gxc#!kw-lambda::t 'id)))
  (define gxc#&!kw-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda::t
       'signature)))
  (define gxc#__!kw-lambda-signature-set!
    (lambda (_%$obj293187%_ _%signature293188%_)
      (let* ((_%$obj293197%_ _%$obj293187%_)
             (_%signature293202%_ _%signature293188%_))
        (##unchecked-structure-set!
         _%$obj293197%_
         _%signature293202%_
         '2
         '#f
         '#f))))
  (define gxc#!kw-lambda-signature-set!
    (lambda (_%$obj293149%_ _%signature293151%_)
      (let* ((_%$obj293164%_
              (let ((_%val293161%_ _%$obj293149%_))
                (if (##structure-instance-of? _%val293161%_ 'gxc#!kw-lambda::t)
                    _%val293161%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!kw-lambda? val)
                         'value:
                         _%val293161%_))
                      '#!void))))
             (_%signature293177%_
              (let ((_%val293169%_ _%signature293151%_))
                (if (or (not _%val293169%_)
                        (##structure-direct-instance-of?
                         _%val293169%_
                         'gxc#!signature::t))
                    _%val293169%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val293169%_))
                      '#!void)))))
        (gxc#__!kw-lambda-signature-set! _%$obj293164%_ _%signature293177%_))))
  (define gxc#!kw-lambda-primary::t
    (let ((__tmp296905 (list gxc#!procedure::t))
          (__tmp296904 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!kw-lambda-primary::t
       '!kw-lambda-primary
       __tmp296905
       '(keys main)
       __tmp296904
       ':init!)))
  (define gxc#!kw-lambda-primary?
    (let () (##fast-call __make-class-predicate gxc#!kw-lambda-primary::t)))
  (define gxc#make-!kw-lambda-primary
    (lambda _%$args293146%_
      (##apply make-instance gxc#!kw-lambda-primary::t _%$args293146%_)))
  (define gxc#!kw-lambda-primary-keys
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#!kw-lambda-primary-main
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#!kw-lambda-primary-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!kw-lambda-primary::t 'id)))
  (define gxc#!kw-lambda-primary-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#!kw-lambda-primary-keys-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'keys)))
  (define gxc#!kw-lambda-primary-main-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'main)))
  (define gxc#!kw-lambda-primary-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!kw-lambda-primary::t 'id)))
  (define gxc#!kw-lambda-primary-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#&!kw-lambda-primary-keys
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#&!kw-lambda-primary-main
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#&!kw-lambda-primary-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'id)))
  (define gxc#&!kw-lambda-primary-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#&!kw-lambda-primary-keys-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'keys)))
  (define gxc#&!kw-lambda-primary-main-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'main)))
  (define gxc#&!kw-lambda-primary-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'id)))
  (define gxc#&!kw-lambda-primary-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!kw-lambda-primary::t
       'signature)))
  (define gxc#__!kw-lambda-primary-signature-set!
    (lambda (_%$obj293121%_ _%signature293122%_)
      (let* ((_%$obj293131%_ _%$obj293121%_)
             (_%signature293136%_ _%signature293122%_))
        (##unchecked-structure-set!
         _%$obj293131%_
         _%signature293136%_
         '2
         '#f
         '#f))))
  (define gxc#!kw-lambda-primary-signature-set!
    (lambda (_%$obj293083%_ _%signature293085%_)
      (let* ((_%$obj293098%_
              (let ((_%val293095%_ _%$obj293083%_))
                (if (##structure-instance-of?
                     _%val293095%_
                     'gxc#!kw-lambda-primary::t)
                    _%val293095%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!kw-lambda-primary? val)
                         'value:
                         _%val293095%_))
                      '#!void))))
             (_%signature293111%_
              (let ((_%val293103%_ _%signature293085%_))
                (if (or (not _%val293103%_)
                        (##structure-direct-instance-of?
                         _%val293103%_
                         'gxc#!signature::t))
                    _%val293103%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val293103%_))
                      '#!void)))))
        (gxc#__!kw-lambda-primary-signature-set!
         _%$obj293098%_
         _%signature293111%_))))
  (define gxc#!primitive::t
    (let ((__tmp296906 (list)))
      (##fast-call
       make-class-type
       'gxc#!primitive::t
       '!primitive
       __tmp296906
       '()
       '((equal: . #t))
       '#f)))
  (define gxc#!primitive?
    (let () (##fast-call __make-class-predicate gxc#!primitive::t)))
  (define gxc#make-!primitive
    (lambda _%$args293080%_
      (##apply make-instance gxc#!primitive::t _%$args293080%_)))
  (define gxc#!primitive-predicate::t
    (let ((__tmp296908 (list gxc#!primitive::t gxc#!procedure::t))
          (__tmp296907 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-predicate::t
       '!primitive-predicate
       __tmp296908
       '()
       __tmp296907
       ':init!)))
  (define gxc#!primitive-predicate?
    (let () (##fast-call __make-class-predicate gxc#!primitive-predicate::t)))
  (define gxc#make-!primitive-predicate
    (lambda _%$args293077%_
      (##apply make-instance gxc#!primitive-predicate::t _%$args293077%_)))
  (define gxc#!primitive-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#!primitive-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#!primitive-predicate-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-predicate::t 'id)))
  (define gxc#!primitive-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#&!primitive-predicate-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#&!primitive-predicate-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#&!primitive-predicate-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-predicate::t
       'id)))
  (define gxc#&!primitive-predicate-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-predicate::t
       'signature)))
  (define gxc#__!primitive-predicate-signature-set!
    (lambda (_%$obj293052%_ _%signature293053%_)
      (let* ((_%$obj293062%_ _%$obj293052%_)
             (_%signature293067%_ _%signature293053%_))
        (##unchecked-structure-set!
         _%$obj293062%_
         _%signature293067%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-predicate-signature-set!
    (lambda (_%$obj293014%_ _%signature293016%_)
      (let* ((_%$obj293029%_
              (let ((_%val293026%_ _%$obj293014%_))
                (if (##structure-instance-of?
                     _%val293026%_
                     'gxc#!primitive-predicate::t)
                    _%val293026%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!primitive-predicate? val)
                         'value:
                         _%val293026%_))
                      '#!void))))
             (_%signature293042%_
              (let ((_%val293034%_ _%signature293016%_))
                (if (or (not _%val293034%_)
                        (##structure-direct-instance-of?
                         _%val293034%_
                         'gxc#!signature::t))
                    _%val293034%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val293034%_))
                      '#!void)))))
        (gxc#__!primitive-predicate-signature-set!
         _%$obj293029%_
         _%signature293042%_))))
  (define gxc#!primitive-lambda::t
    (let ((__tmp296910 (list gxc#!primitive::t gxc#!lambda::t))
          (__tmp296909 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-lambda::t
       '!primitive-lambda
       __tmp296910
       '()
       __tmp296909
       ':init!)))
  (define gxc#!primitive-lambda?
    (let () (##fast-call __make-class-predicate gxc#!primitive-lambda::t)))
  (define gxc#make-!primitive-lambda
    (lambda _%$args293011%_
      (##apply make-instance gxc#!primitive-lambda::t _%$args293011%_)))
  (define gxc#!primitive-lambda-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#!primitive-lambda::t 'id)))
  (define gxc#!primitive-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#!primitive-lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#!primitive-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#!primitive-lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#!primitive-lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#!primitive-lambda-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-lambda::t 'id)))
  (define gxc#!primitive-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#!primitive-lambda-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#!primitive-lambda::t 'arity)))
  (define gxc#!primitive-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#!primitive-lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#!primitive-lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#&!primitive-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'id)))
  (define gxc#&!primitive-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#&!primitive-lambda-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#&!primitive-lambda-dispatch
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#&!primitive-lambda-inline
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#&!primitive-lambda-inline-typedecl
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#&!primitive-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'id)))
  (define gxc#&!primitive-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'signature)))
  (define gxc#&!primitive-lambda-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'arity)))
  (define gxc#&!primitive-lambda-dispatch-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'dispatch)))
  (define gxc#&!primitive-lambda-inline-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'inline)))
  (define gxc#&!primitive-lambda-inline-typedecl-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-lambda::t
       'inline-typedecl)))
  (define gxc#__!primitive-lambda-signature-set!
    (lambda (_%$obj292986%_ _%signature292987%_)
      (let* ((_%$obj292996%_ _%$obj292986%_)
             (_%signature293001%_ _%signature292987%_))
        (##unchecked-structure-set!
         _%$obj292996%_
         _%signature293001%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-lambda-signature-set!
    (lambda (_%$obj292948%_ _%signature292950%_)
      (let* ((_%$obj292963%_
              (let ((_%val292960%_ _%$obj292948%_))
                (if (##structure-instance-of?
                     _%val292960%_
                     'gxc#!primitive-lambda::t)
                    _%val292960%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!primitive-lambda? val)
                         'value:
                         _%val292960%_))
                      '#!void))))
             (_%signature292976%_
              (let ((_%val292968%_ _%signature292950%_))
                (if (or (not _%val292968%_)
                        (##structure-direct-instance-of?
                         _%val292968%_
                         'gxc#!signature::t))
                    _%val292968%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val292968%_))
                      '#!void)))))
        (gxc#__!primitive-lambda-signature-set!
         _%$obj292963%_
         _%signature292976%_))))
  (define gxc#!primitive-case-lambda::t
    (let ((__tmp296912 (list gxc#!primitive::t gxc#!case-lambda::t))
          (__tmp296911 (cons (cons 'struct: '#t) '((equal: . #t)))))
      (##fast-call
       make-class-type
       'gxc#!primitive-case-lambda::t
       '!primitive-case-lambda
       __tmp296912
       '()
       __tmp296911
       ':init!)))
  (define gxc#!primitive-case-lambda?
    (let ()
      (##fast-call __make-class-predicate gxc#!primitive-case-lambda::t)))
  (define gxc#make-!primitive-case-lambda
    (lambda _%$args292945%_
      (##apply make-instance gxc#!primitive-case-lambda::t _%$args292945%_)))
  (define gxc#!primitive-case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#!primitive-case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#!primitive-case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#!primitive-case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#!primitive-case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#!primitive-case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#&!primitive-case-lambda-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#&!primitive-case-lambda-signature
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#&!primitive-case-lambda-clauses
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#&!primitive-case-lambda-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'id)))
  (define gxc#&!primitive-case-lambda-unchecked-signature-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'signature)))
  (define gxc#&!primitive-case-lambda-clauses-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#!primitive-case-lambda::t
       'clauses)))
  (define gxc#__!primitive-case-lambda-signature-set!
    (lambda (_%$obj292920%_ _%signature292921%_)
      (let* ((_%$obj292930%_ _%$obj292920%_)
             (_%signature292935%_ _%signature292921%_))
        (##unchecked-structure-set!
         _%$obj292930%_
         _%signature292935%_
         '2
         '#f
         '#f))))
  (define gxc#!primitive-case-lambda-signature-set!
    (lambda (_%$obj292882%_ _%signature292884%_)
      (let* ((_%$obj292897%_
              (let ((_%val292894%_ _%$obj292882%_))
                (if (##structure-instance-of?
                     _%val292894%_
                     'gxc#!primitive-case-lambda::t)
                    _%val292894%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '(!primitive-case-lambda? val)
                         'value:
                         _%val292894%_))
                      '#!void))))
             (_%signature292910%_
              (let ((_%val292902%_ _%signature292884%_))
                (if (or (not _%val292902%_)
                        (##structure-direct-instance-of?
                         _%val292902%_
                         'gxc#!signature::t))
                    _%val292902%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-base
                         'contract:
                         '((lambda (val) (or (not val) (!signature? val))) val)
                         'value:
                         _%val292902%_))
                      '#!void)))))
        (gxc#__!primitive-case-lambda-signature-set!
         _%$obj292897%_
         _%signature292910%_))))
  (define gxc#!abort:::init!
    (lambda (_%self292860%_)
      (let ((_%self292870%_ _%self292860%_))
        (##unchecked-structure-set! _%self292870%_ 'abort '1 '#f '#f))))
  (let ()
    (##fast-call bind-method!__% gxc#!abort::t ':init! gxc#!abort:::init! '#f))
  (define gxc#!class-meta:::init!
    (lambda (_%self292714%_ _%klass292715%_)
      (let ((_%self292725%_ _%self292714%_))
        (##unchecked-structure-set! _%self292725%_ 'class '1 '#f '#f)
        (##unchecked-structure-set!
         _%self292725%_
         _%klass292715%_
         '2
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!class-meta::t
     ':init!
     gxc#!class-meta:::init!
     '#f))
  (define gxc#!class:::init!__0
    (lambda (_%self292346%_
             _%id292347%_
             _%super292348%_
             _%slots292349%_
             _%ctor-method292350%_
             _%struct?292351%_
             _%final?292352%_
             _%system?292353%_
             _%metaclass292354%_)
      (let ((_%self292364%_ _%self292346%_))
        (let _%lp292377%_ ((_%rest292379%_ _%super292348%_))
          (let* ((_%$%rest292380292388%_ _%rest292379%_)
                 (_%$%else292382292396%_ (lambda () '#!void))
                 (_%$%K292384292402%_
                  (lambda (_%rest292399%_ _%super-id292400%_)
                    (if (##unchecked-structure-ref
                         (gxc#optimizer-resolve-class
                          (list '!class _%id292347%_)
                          _%super-id292400%_)
                         '8
                         '#f
                         '#f)
                        (let ((__tmp296913 (list '!class _%id292347%_)))
                          (declare (not safe))
                          (gxc#raise-compile-error
                           '"cannot extend final class"
                           __tmp296913
                           _%super-id292400%_))
                        '#!void)
                    (let ()
                      (declare (not safe))
                      (_%lp292377%_ _%rest292399%_)))))
            (if (pair? _%$%rest292380292388%_)
                (let ((_%$%hd292385292405%_ (##car _%$%rest292380292388%_))
                      (_%$%tl292386292407%_ (##cdr _%$%rest292380292388%_)))
                  (let* ((_%super-id292410%_ _%$%hd292385292405%_)
                         (_%rest292412%_ _%$%tl292386292407%_))
                    (declare (not safe))
                    (_%$%K292384292402%_ _%rest292412%_ _%super-id292410%_)))
                '#!void)))
        (let* ((_%ctor-method292473%_
                (let ((_%$e292414%_ _%ctor-method292350%_))
                  (if _%$e292414%_
                      _%$e292414%_
                      (let _%lp292417%_ ((_%rest292419%_ _%super292348%_)
                                         (_%method292420%_ '#f))
                        (let* ((_%$%rest292421292429%_ _%rest292419%_)
                               (_%$%else292423292437%_
                                (lambda () _%method292420%_))
                               (_%$%K292425292461%_
                                (lambda (_%rest292440%_ _%super-id292441%_)
                                  (let* ((_%klass292443%_
                                          (gxc#optimizer-resolve-class
                                           (list '!class _%id292347%_)
                                           _%super-id292441%_))
                                         (_%$e292455%_
                                          (##unchecked-structure-ref
                                           _%klass292443%_
                                           '6
                                           '#f
                                           '#f)))
                                    (if _%$e292455%_
                                        (let ((_%ctor-method292458%_
                                               _%$e292455%_))
                                          (if _%method292420%_
                                              (if (eq? _%ctor-method292458%_
                                                       _%method292420%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%lp292417%_
                                                     _%rest292440%_
                                                     _%ctor-method292458%_))
                                                  (let ((__tmp296914
                                                         (list '!class
                                                               _%id292347%_)))
                                                    (declare (not safe))
                                                    (gxc#raise-compile-error
                                                     '"conflicting implicit constructor methods"
                                                     __tmp296914
                                                     _%method292420%_
                                                     _%ctor-method292458%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%lp292417%_
                                                 _%rest292440%_
                                                 _%ctor-method292458%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%lp292417%_
                                           _%rest292440%_
                                           _%method292420%_)))))))
                          (if (pair? _%$%rest292421292429%_)
                              (let ((_%$%hd292426292464%_
                                     (##car _%$%rest292421292429%_))
                                    (_%$%tl292427292466%_
                                     (##cdr _%$%rest292421292429%_)))
                                (let* ((_%super-id292469%_
                                        _%$%hd292426292464%_)
                                       (_%rest292471%_ _%$%tl292427292466%_))
                                  (declare (not safe))
                                  (_%$%K292425292461%_
                                   _%rest292471%_
                                   _%super-id292469%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else292423292437%_))))))))
               (_g296915_
                (let ((__tmp296917
                       (lambda (_%klass-id292475%_)
                         (cons _%klass-id292475%_
                               (##unchecked-structure-ref
                                (gxc#optimizer-resolve-class
                                 (list '!class _%id292347%_)
                                 _%klass-id292475%_)
                                '3
                                '#f
                                '#f))))
                      (__tmp296916
                       (lambda (_%klass-id292477%_)
                         (##unchecked-structure-ref
                          (gxc#optimizer-resolve-class
                           (list '!class _%id292347%_)
                           _%klass-id292477%_)
                          '7
                          '#f
                          '#f))))
                  (##fast-call
                   c4-linearize__%
                   '#f
                   __tmp296917
                   __tmp296916
                   eq?
                   identity
                   '()
                   _%super292348%_))))
          (begin
            #!void
            (let ((_%precedence-list292479%_ (##values-ref _g296915_ 0))
                  (_%base-struct292480%_ (##values-ref _g296915_ 1)))
              (let* ((_%precedence-list292524%_
                      (if (memq _%id292347%_ '(t object class))
                          _%precedence-list292479%_
                          (if (memq 'object::t _%precedence-list292479%_)
                              _%precedence-list292479%_
                              (if _%system?292353%_
                                  (if (memq 't::t _%precedence-list292479%_)
                                      _%precedence-list292479%_
                                      (append _%precedence-list292479%_
                                              '(t::t)))
                                  (let _%loop292486%_ ((_%tail292488%_
                                                        _%precedence-list292479%_)
                                                       (_%head292489%_ '()))
                                    (let* ((_%$%tail292490292498%_
                                            _%tail292488%_)
                                           (_%$%else292492292506%_
                                            (lambda ()
                                              (let ()
                                                (##fast-call
                                                 foldl__0
                                                 cons
                                                 '(object::t t::t)
                                                 _%head292489%_))))
                                           (_%$%K292494292512%_
                                            (lambda (_%rest292509%_
                                                     _%hd292510%_)
                                              (if (eq? _%hd292510%_ 't::t)
                                                  (let ((__tmp296918
                                                         (cons 'object::t
                                                               _%tail292488%_)))
                                                    (##fast-call
                                                     foldl__0
                                                     cons
                                                     __tmp296918
                                                     _%head292489%_))
                                                  (let ((__tmp296919
                                                         (cons _%hd292510%_
                                                               _%head292489%_)))
                                                    (declare (not safe))
                                                    (_%loop292486%_
                                                     _%rest292509%_
                                                     __tmp296919))))))
                                      (if (pair? _%$%tail292490292498%_)
                                          (let ((_%$%hd292495292515%_
                                                 (##car _%$%tail292490292498%_))
                                                (_%$%tl292496292517%_
                                                 (##cdr _%$%tail292490292498%_)))
                                            (let* ((_%hd292520%_
                                                    _%$%hd292495292515%_)
                                                   (_%rest292522%_
                                                    _%$%tl292496292517%_))
                                              (declare (not safe))
                                              (_%$%K292494292512%_
                                               _%rest292522%_
                                               _%hd292520%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else292492292506%_)))))))))
                     (_%fields292526%_
                      (gxc#compute-class-fields
                       (list '!class _%id292347%_)
                       _%precedence-list292524%_
                       _%slots292349%_)))
                (##unchecked-structure-set!
                 _%self292364%_
                 _%id292347%_
                 '1
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%super292348%_
                 '2
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%precedence-list292524%_
                 '3
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%slots292349%_
                 '4
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%fields292526%_
                 '5
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%ctor-method292473%_
                 '6
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%struct?292351%_
                 '7
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%final?292352%_
                 '8
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%system?292353%_
                 '9
                 '#f
                 '#f)
                (##unchecked-structure-set!
                 _%self292364%_
                 _%metaclass292354%_
                 '10
                 '#f
                 '#f))))))))
  (define gxc#!class:::init!__1
    (lambda (_%self292529%_
             _%id292530%_
             _%super292531%_
             _%precedence-list292532%_
             _%slots292533%_
             _%fields292534%_
             _%constructor292535%_
             _%struct?292536%_
             _%final?292537%_
             _%system?292538%_
             _%metaclass292539%_
             _%methods292540%_)
      (let ((_%self292549%_ _%self292529%_))
        (##unchecked-structure-set! _%self292549%_ _%id292530%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self292549%_ _%super292531%_ '2 '#f '#f)
        (##unchecked-structure-set!
         _%self292549%_
         _%precedence-list292532%_
         '3
         '#f
         '#f)
        (##unchecked-structure-set! _%self292549%_ _%slots292533%_ '4 '#f '#f)
        (##unchecked-structure-set! _%self292549%_ _%fields292534%_ '5 '#f '#f)
        (##unchecked-structure-set!
         _%self292549%_
         _%constructor292535%_
         '6
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self292549%_
         _%struct?292536%_
         '7
         '#f
         '#f)
        (##unchecked-structure-set! _%self292549%_ _%final?292537%_ '8 '#f '#f)
        (##unchecked-structure-set!
         _%self292549%_
         _%system?292538%_
         '9
         '#f
         '#f)
        (##unchecked-structure-set!
         _%self292549%_
         _%metaclass292539%_
         '10
         '#f
         '#f)
        (if _%methods292540%_
            (let* ((_%$obj292562%_ _%self292549%_)
                   (_%methods292565%_
                    (let ()
                      (declare (not safe))
                      (list->hash-table-eq _%methods292540%_ 'seed: '0)))
                   (_%$obj292572%_
                    (let ((_%val292569%_ _%$obj292562%_)) _%val292569%_))
                   (_%methods292588%_ _%methods292565%_))
              (##unchecked-structure-set!
               _%$obj292572%_
               _%methods292588%_
               '11
               '#f
               '#f))
            '#!void))))
  (define gxc#!class:::init!
    (lambda _g296920_
      (let ((_g296921_ (##length _g296920_)))
        (cond ((##fx= _g296921_ 9) (apply gxc#!class:::init!__0 _g296920_))
              ((##fx= _g296921_ 12) (apply gxc#!class:::init!__1 _g296920_))
              (else
               (##raise-wrong-number-of-arguments-exception
                gxc#!class:::init!
                _g296920_))))))
  (let ()
    (##fast-call bind-method!__% gxc#!class::t ':init! gxc#!class:::init! '#f))
  (define gxc#compute-class-fields
    (lambda (_%where292215%_ _%precedence-list292216%_ _%direct-slots292217%_)
      (let ((__tmp296923
             (lambda (_%mixin292219%_)
               (##unchecked-structure-ref
                (gxc#optimizer-resolve-class _%where292215%_ _%mixin292219%_)
                '5
                '#f
                '#f)))
            (__tmp296922
             (lambda (_%slot-list292221%_ _%slot-table292222%_)
               (cdr _%slot-list292221%_))))
        (##fast-call
         c4-compute-class-slots
         _%precedence-list292216%_
         _%direct-slots292217%_
         __tmp296923
         __tmp296922))))
  (define gxc#!class-slot->field-offset
    (lambda (_%klass292174%_ _%slot292175%_)
      (let _%lp292177%_ ((_%rest292179%_
                          (##structure-ref
                           _%klass292174%_
                           '5
                           gxc#!class::t
                           '#f))
                         (_%offset292180%_ '1))
        (let* ((_%$%rest292181292189%_ _%rest292179%_)
               (_%$%else292183292197%_
                (lambda ()
                  (let ((__tmp296925
                         (##structure-ref _%klass292174%_ '1 gxc#!type::t '#f))
                        (__tmp296924
                         (##structure-ref
                          _%klass292174%_
                          '5
                          gxc#!class::t
                          '#f)))
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"unknown class slot"
                     __tmp296925
                     __tmp296924
                     _%slot292175%_))))
               (_%$%K292185292203%_
                (lambda (_%rest292200%_ _%s292201%_)
                  (if (eq? _%s292201%_ _%slot292175%_)
                      _%offset292180%_
                      (let ((__tmp296926 (fx+ _%offset292180%_ '1)))
                        (declare (not safe))
                        (_%lp292177%_ _%rest292200%_ __tmp296926))))))
          (if (pair? _%$%rest292181292189%_)
              (let ((_%$%hd292186292206%_ (##car _%$%rest292181292189%_))
                    (_%$%tl292187292208%_ (##cdr _%$%rest292181292189%_)))
                (let* ((_%s292211%_ _%$%hd292186292206%_)
                       (_%rest292213%_ _%$%tl292187292208%_))
                  (declare (not safe))
                  (_%$%K292185292203%_ _%rest292213%_ _%s292211%_)))
              (let () (declare (not safe)) (_%$%else292183292197%_)))))))
  (define gxc#!class-slot-find-struct
    (lambda (_%klass292124%_ _%slot292125%_)
      (if (gxc#!class-struct-slot? _%klass292124%_ _%slot292125%_)
          _%klass292124%_
          (let _%lp292127%_ ((_%rest292129%_
                              (##structure-ref
                               _%klass292124%_
                               '3
                               gxc#!class::t
                               '#f)))
            (let* ((_%$%rest292130292138%_ _%rest292129%_)
                   (_%$%else292132292146%_ (lambda () '#f))
                   (_%$%K292134292162%_
                    (lambda (_%rest292149%_ _%super292150%_)
                      (let ((_%super-class292152%_
                             (gxc#optimizer-resolve-class
                              (list '!class-slot-find-struct
                                    (##structure-ref
                                     _%klass292124%_
                                     '1
                                     gxc#!type::t
                                     '#f)
                                    _%slot292125%_)
                              _%super292150%_)))
                        (if (gxc#!class-struct-slot?
                             _%super-class292152%_
                             _%slot292125%_)
                            _%super-class292152%_
                            (let ()
                              (declare (not safe))
                              (_%lp292127%_ _%rest292149%_)))))))
              (if (pair? _%$%rest292130292138%_)
                  (let ((_%$%hd292135292165%_ (##car _%$%rest292130292138%_))
                        (_%$%tl292136292167%_ (##cdr _%$%rest292130292138%_)))
                    (let* ((_%super292170%_ _%$%hd292135292165%_)
                           (_%rest292172%_ _%$%tl292136292167%_))
                      (declare (not safe))
                      (_%$%K292134292162%_ _%rest292172%_ _%super292170%_)))
                  (let () (declare (not safe)) (_%$%else292132292146%_))))))))
  (define gxc#!class-struct-slot?
    (lambda (_%klass292121%_ _%slot292122%_)
      (if (##structure-ref _%klass292121%_ '7 gxc#!class::t '#f)
          (memq _%slot292122%_
                (##structure-ref _%klass292121%_ '5 gxc#!class::t '#f))
          '#f)))
  (define gxc#!predicate:::init!
    (lambda (_%self292067%_ _%id292068%_)
      (let ((_%self292078%_ _%self292067%_))
        (##unchecked-structure-set! _%self292078%_ _%id292068%_ '1 '#f '#f)
        (let* ((_%$obj292091%_ _%self292078%_)
               (_%signature292094%_
                (let ((__obj296802
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj296802
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj296802
                   '(pure predicate)
                   '2
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj296802 '(t::t) '3 '#f '#f)
                  __obj296802))
               (_%$obj292101%_
                (let ((_%val292098%_ _%$obj292091%_)) _%val292098%_))
               (_%signature292117%_ _%signature292094%_))
          (##unchecked-structure-set!
           _%$obj292101%_
           _%signature292117%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!predicate::t
     ':init!
     gxc#!predicate:::init!
     '#f))
  (define gxc#!instance-predicate:::init! gxc#!predicate:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!instance-predicate::t
     ':init!
     gxc#!instance-predicate:::init!
     '#f))
  (define gxc#!constructor:::init!
    (lambda (_%self291769%_ _%id291770%_)
      (let ((_%self291780%_ _%self291769%_))
        (##unchecked-structure-set! _%self291780%_ _%id291770%_ '1 '#f '#f)
        (let* ((_%$obj291793%_ _%self291780%_)
               (_%signature291796%_
                (let ((__obj296803
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj296803
                   _%id291770%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj296803 '(alloc) '2 '#f '#f)
                  __obj296803))
               (_%$obj291803%_
                (let ((_%val291800%_ _%$obj291793%_)) _%val291800%_))
               (_%signature291819%_ _%signature291796%_))
          (##unchecked-structure-set!
           _%$obj291803%_
           _%signature291819%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!constructor::t
     ':init!
     gxc#!constructor:::init!
     '#f))
  (define gxc#!interface-satisfiability-predicate:::init!
    (lambda (_%self291593%_ _%id291594%_)
      (let ((_%self291604%_ _%self291593%_))
        (##unchecked-structure-set! _%self291604%_ _%id291594%_ '1 '#f '#f)
        (let* ((_%$obj291617%_ _%self291604%_)
               (_%signature291620%_
                (let ((__obj296804
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj296804
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj296804 '(t::t) '3 '#f '#f)
                  __obj296804))
               (_%$obj291627%_
                (let ((_%val291624%_ _%$obj291617%_)) _%val291624%_))
               (_%signature291643%_ _%signature291620%_))
          (##unchecked-structure-set!
           _%$obj291627%_
           _%signature291643%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface-satisfiability-predicate::t
     ':init!
     gxc#!interface-satisfiability-predicate:::init!
     '#f))
  (define gxc#!accessor:::init!
    (lambda (_%self291415%_ _%id291416%_ _%slot291417%_ _%checked?291418%_)
      (let ((_%self291428%_ _%self291415%_))
        (##unchecked-structure-set! _%self291428%_ _%id291416%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self291428%_ _%slot291417%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self291428%_
         _%checked?291418%_
         '4
         '#f
         '#f)
        (let* ((_%$obj291441%_ _%self291428%_)
               (_%signature291444%_
                (let ((__obj296805
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set! __obj296805 't::t '1 '#f '#f)
                  (##unchecked-structure-set! __obj296805 '(pure) '2 '#f '#f)
                  (##unchecked-structure-set!
                   __obj296805
                   (cons _%id291416%_ '())
                   '3
                   '#f
                   '#f)
                  __obj296805))
               (_%$obj291451%_
                (let ((_%val291448%_ _%$obj291441%_)) _%val291448%_))
               (_%signature291467%_ _%signature291444%_))
          (##unchecked-structure-set!
           _%$obj291451%_
           _%signature291467%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!accessor::t
     ':init!
     gxc#!accessor:::init!
     '#f))
  (define gxc#!mutator:::init!
    (lambda (_%self291237%_ _%id291238%_ _%slot291239%_ _%checked?291240%_)
      (let ((_%self291250%_ _%self291237%_))
        (##unchecked-structure-set! _%self291250%_ _%id291238%_ '1 '#f '#f)
        (##unchecked-structure-set! _%self291250%_ _%slot291239%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self291250%_
         _%checked?291240%_
         '4
         '#f
         '#f)
        (let* ((_%$obj291263%_ _%self291250%_)
               (_%signature291266%_
                (let ((__obj296806
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set! __obj296806 'void::t '1 '#f '#f)
                  (##unchecked-structure-set! __obj296806 '(mut) '2 '#f '#f)
                  (##unchecked-structure-set!
                   __obj296806
                   (cons _%id291238%_ (cons 't::t '()))
                   '3
                   '#f
                   '#f)
                  __obj296806))
               (_%$obj291273%_
                (let ((_%val291270%_ _%$obj291263%_)) _%val291270%_))
               (_%signature291289%_ _%signature291266%_))
          (##unchecked-structure-set!
           _%$obj291273%_
           _%signature291289%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!mutator::t
     ':init!
     gxc#!mutator:::init!
     '#f))
  (define gxc#!lambda:::init!__%
    (lambda (_%@@keywords291042%_
             _%$%signature291039291043%_
             _%self291044%_
             _%arity291045%_
             _%dispatch291046%_)
      (let* ((_%signature291048%_
              (if (eq? _%$%signature291039291043%_ absent-value)
                  '#f
                  _%$%signature291039291043%_))
             (_%self291059%_ _%self291044%_))
        (##unchecked-structure-set! _%self291059%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self291059%_ _%arity291045%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self291059%_
         _%dispatch291046%_
         '4
         '#f
         '#f)
        (let* ((_%$obj291072%_ _%self291059%_)
               (_%signature291075%_ _%signature291048%_)
               (_%$obj291082%_
                (let ((_%val291079%_ _%$obj291072%_)) _%val291079%_))
               (_%signature291098%_
                (let ((_%val291090%_ _%signature291075%_))
                  (if (or (not _%val291090%_)
                          (##structure-direct-instance-of?
                           _%val291090%_
                           'gxc#!signature::t))
                      _%val291090%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           'gerbil/compiler/optimize-base
                           'contract:
                           '((lambda (val) (or (not val) (!signature? val)))
                             val)
                           'value:
                           _%val291090%_))
                        '#!void)))))
          (##unchecked-structure-set!
           _%$obj291082%_
           _%signature291098%_
           '2
           '#f
           '#f)))))
  (define gxc#!lambda:::init!__@
    (letrec ((_g296928_
              (lambda (_g296929_
                       #!optional
                       (_g296931_ '#!missing-argument)
                       #!rest
                       _g296930_)
                (if (##vector? _g296929_)
                    (let _g296932_ ((_g296934_ _g296931_) (_g296935_ #f))
                      (cond ((##not (##pair? _g296934_))
                             (##apply gxc#!lambda:::init!__%
                                      #f
                                      absent-value
                                      _g296931_))
                            ((##keyword? (##car _g296934_))
                             (let _g296933_ ((_g296934_ _g296934_)
                                             (_g296927_ absent-value))
                               (if (##pair? _g296934_)
                                   (let ((_g296936_ (##car _g296934_))
                                         (_g296937_ (##cdr _g296934_)))
                                     (cond ((##not (##pair? _g296937_))
                                            (##apply keyword-dispatch
                                                     _g296929_
                                                     _g296928_
                                                     _g296931_))
                                           ((and (##eq? _g296936_ 'signature:)
                                                 (##eq? _g296927_
                                                        absent-value))
                                            (_g296933_
                                             (##cdr _g296937_)
                                             (##car _g296937_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296929_
                                                     _g296928_
                                                     _g296931_))))
                                   (if _g296935_
                                       (begin
                                         (##set-cdr! _g296935_ '())
                                         (##apply gxc#!lambda:::init!__%
                                                  #f
                                                  _g296927_
                                                  _g296931_))
                                       (gxc#!lambda:::init!__%
                                        #f
                                        _g296927_)))))
                            ((or (##eq? (##car _g296934_) '#!key)
                                 (##eq? (##car _g296934_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296929_
                                      _g296928_
                                      _g296931_))
                            (else (_g296932_ (##cdr _g296934_) _g296934_))))
                    (##apply gxc#!lambda:::init!__%
                             _g296929_
                             (symbolic-table-ref
                              _g296929_
                              'signature:
                              absent-value)
                             (if (##eq? _g296931_ '#!missing-argument)
                                 _g296930_
                                 (##cons _g296931_ _g296930_)))))))
      _g296928_))
  (define gxc#!lambda:::init!
    (lambda _%$%args291040291112%_
      (gxc#!lambda:::init!__@ '#(signature:) _%$%args291040291112%_)))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     ':init!
     gxc#!lambda:::init!
     '#f))
  (define gxc#!case-lambda:::init!__%
    (lambda (_%@@keywords290844%_
             _%$%signature290841290845%_
             _%self290846%_
             _%clauses290847%_)
      (let* ((_%signature290849%_
              (if (eq? _%$%signature290841290845%_ absent-value)
                  '#f
                  _%$%signature290841290845%_))
             (_%self290860%_ _%self290846%_))
        (##unchecked-structure-set! _%self290860%_ 'procedure '1 '#f '#f)
        (let* ((_%$obj290873%_ _%self290860%_)
               (_%signature290876%_ _%signature290849%_)
               (_%$obj290883%_
                (let ((_%val290880%_ _%$obj290873%_)) _%val290880%_))
               (_%signature290899%_
                (let ((_%val290891%_ _%signature290876%_))
                  (if (or (not _%val290891%_)
                          (##structure-direct-instance-of?
                           _%val290891%_
                           'gxc#!signature::t))
                      _%val290891%_
                      (begin
                        (let ()
                          (declare (not safe))
                          (raise-contract-violation-error
                           '"contract violation"
                           'context:
                           'gerbil/compiler/optimize-base
                           'contract:
                           '((lambda (val) (or (not val) (!signature? val)))
                             val)
                           'value:
                           _%val290891%_))
                        '#!void)))))
          (##unchecked-structure-set!
           _%$obj290883%_
           _%signature290899%_
           '2
           '#f
           '#f))
        (##unchecked-structure-set!
         _%self290860%_
         _%clauses290847%_
         '3
         '#f
         '#f))))
  (define gxc#!case-lambda:::init!__@
    (letrec ((_g296939_
              (lambda (_g296940_
                       #!optional
                       (_g296942_ '#!missing-argument)
                       #!rest
                       _g296941_)
                (if (##vector? _g296940_)
                    (let _g296943_ ((_g296945_ _g296942_) (_g296946_ #f))
                      (cond ((##not (##pair? _g296945_))
                             (##apply gxc#!case-lambda:::init!__%
                                      #f
                                      absent-value
                                      _g296942_))
                            ((##keyword? (##car _g296945_))
                             (let _g296944_ ((_g296945_ _g296945_)
                                             (_g296938_ absent-value))
                               (if (##pair? _g296945_)
                                   (let ((_g296947_ (##car _g296945_))
                                         (_g296948_ (##cdr _g296945_)))
                                     (cond ((##not (##pair? _g296948_))
                                            (##apply keyword-dispatch
                                                     _g296940_
                                                     _g296939_
                                                     _g296942_))
                                           ((and (##eq? _g296947_ 'signature:)
                                                 (##eq? _g296938_
                                                        absent-value))
                                            (_g296944_
                                             (##cdr _g296948_)
                                             (##car _g296948_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g296940_
                                                     _g296939_
                                                     _g296942_))))
                                   (if _g296946_
                                       (begin
                                         (##set-cdr! _g296946_ '())
                                         (##apply gxc#!case-lambda:::init!__%
                                                  #f
                                                  _g296938_
                                                  _g296942_))
                                       (gxc#!case-lambda:::init!__%
                                        #f
                                        _g296938_)))))
                            ((or (##eq? (##car _g296945_) '#!key)
                                 (##eq? (##car _g296945_) '#!rest))
                             (##apply keyword-dispatch
                                      _g296940_
                                      _g296939_
                                      _g296942_))
                            (else (_g296943_ (##cdr _g296945_) _g296945_))))
                    (##apply gxc#!case-lambda:::init!__%
                             _g296940_
                             (symbolic-table-ref
                              _g296940_
                              'signature:
                              absent-value)
                             (if (##eq? _g296942_ '#!missing-argument)
                                 _g296941_
                                 (##cons _g296942_ _g296941_)))))))
      _g296939_))
  (define gxc#!case-lambda:::init!
    (lambda _%$%args290842290913%_
      (gxc#!case-lambda:::init!__@ '#(signature:) _%$%args290842290913%_)))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!case-lambda::t
     ':init!
     gxc#!case-lambda:::init!
     '#f))
  (define gxc#!kw-lambda:::init!
    (lambda (_%self290693%_ _%tab290694%_ _%dispatch290695%_)
      (let ((_%self290705%_ _%self290693%_))
        (##unchecked-structure-set! _%self290705%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self290705%_ _%tab290694%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self290705%_
         _%dispatch290695%_
         '4
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda::t
     ':init!
     gxc#!kw-lambda:::init!
     '#f))
  (define gxc#!kw-lambda-primary:::init!
    (lambda (_%self290546%_ _%keys290547%_ _%main290548%_)
      (let ((_%self290558%_ _%self290546%_))
        (##unchecked-structure-set! _%self290558%_ 'procedure '1 '#f '#f)
        (##unchecked-structure-set! _%self290558%_ _%keys290547%_ '3 '#f '#f)
        (##unchecked-structure-set!
         _%self290558%_
         _%main290548%_
         '4
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda-primary::t
     ':init!
     gxc#!kw-lambda-primary:::init!
     '#f))
  (define gxc#!primitive-lambda:::init! gxc#!lambda:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-lambda::t
     ':init!
     gxc#!primitive-lambda:::init!
     '#f))
  (define gxc#!primitive-case-lambda:::init! gxc#!case-lambda:::init!)
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-case-lambda::t
     ':init!
     gxc#!primitive-case-lambda:::init!
     '#f))
  (define gxc#!primitive-predicate:::init!
    (lambda (_%self290126%_ _%id290127%_)
      (let ((_%self290137%_ _%self290126%_))
        (##unchecked-structure-set! _%self290137%_ _%id290127%_ '1 '#f '#f)
        (let* ((_%$obj290150%_ _%self290137%_)
               (_%signature290153%_
                (let ((__obj296807
                       (##structure
                        gxc#!signature::t
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f
                        '#f)))
                  (##unchecked-structure-set!
                   __obj296807
                   'boolean::t
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set! __obj296807 '(pure) '2 '#f '#f)
                  (##unchecked-structure-set! __obj296807 '(t::t) '3 '#f '#f)
                  __obj296807))
               (_%$obj290160%_
                (let ((_%val290157%_ _%$obj290150%_)) _%val290157%_))
               (_%signature290176%_ _%signature290153%_))
          (##unchecked-structure-set!
           _%$obj290160%_
           _%signature290176%_
           '2
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-predicate::t
     ':init!
     gxc#!primitive-predicate:::init!
     '#f))
  (define gxc#!class-method-table
    (lambda (_%klass289963%_)
      (let ((_%$e289965%_
             (##structure-ref _%klass289963%_ '11 gxc#!class::t '#f)))
        (if _%$e289965%_
            _%$e289965%_
            (let ((_%tab289969%_
                   (let ()
                     (declare (not safe))
                     (make-hash-table-eq 'seed: '0))))
              (let* ((_%$obj289971%_ _%klass289963%_)
                     (_%methods289974%_ _%tab289969%_)
                     (_%$obj289981%_
                      (let ((_%val289978%_ _%$obj289971%_))
                        (if (##structure-instance-of?
                             _%val289978%_
                             'gxc#!class::t)
                            _%val289978%_
                            (begin
                              (let ()
                                (declare (not safe))
                                (raise-contract-violation-error
                                 '"contract violation"
                                 'context:
                                 'gerbil/compiler/optimize-base
                                 'contract:
                                 '(!class? val)
                                 'value:
                                 _%val289978%_))
                              '#!void))))
                     (_%methods289999%_ _%methods289974%_))
                (##unchecked-structure-set!
                 _%$obj289981%_
                 _%methods289999%_
                 '11
                 '#f
                 '#f))
              _%tab289969%_)))))
  (define gxc#!class-lookup-method
    (lambda (_%klass289921%_ _%method289922%_)
      (let ((_%$%tab289923289925%_
             (##structure-ref _%klass289921%_ '11 gxc#!class::t '#f)))
        (if _%$%tab289923289925%_
            (let* ((_%tab289929%_ _%$%tab289923289925%_)
                   (_%h289937%_ _%tab289929%_)
                   (_%key289940%_ _%method289922%_)
                   (_%key289961%_
                    (let ((_%owner289953%_ _%h289937%_)
                          (_%candidate289955%_ _%key289940%_))
                      _%candidate289955%_)))
              (##fast-call __hash-get _%h289937%_ _%key289961%_))
            '#f))))
  (define gxc#!application-view
    (lambda (_%type289907%_ _%family289908%_)
      (letrec ((_%view289910%_
                (lambda (_%type289919%_)
                  (if (##structure-instance-of?
                       _%type289919%_
                       'gxc#!application::t)
                      (if (equal? _%family289908%_
                                  (##unchecked-structure-ref
                                   _%type289919%_
                                   '2
                                   '#f
                                   '#f))
                          _%type289919%_
                          (let ((__tmp296949
                                 (##unchecked-structure-ref
                                  _%type289919%_
                                  '3
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%view289910%_ __tmp296949)))
                      '#f))))
        (if (##structure-instance-of? _%type289907%_ 'gxc#!class::t)
            (let ((_%$e289913%_
                   (let ((__tmp296950
                          (##unchecked-structure-ref
                           _%type289907%_
                           '12
                           '#f
                           '#f)))
                     (declare (not safe))
                     (_%view289910%_ __tmp296950))))
              (if _%$e289913%_
                  _%$e289913%_
                  (let ((__tmp296952
                         (lambda (_%super289916%_)
                           (let ((__tmp296953
                                  (##unchecked-structure-ref
                                   (gxc#optimizer-resolve-class
                                    'template
                                    _%super289916%_)
                                   '12
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%view289910%_ __tmp296953))))
                        (__tmp296951
                         (##unchecked-structure-ref
                          _%type289907%_
                          '3
                          '#f
                          '#f)))
                    (##fast-call ormap__0 __tmp296952 __tmp296951))))
            (let () (declare (not safe)) (_%view289910%_ _%type289907%_))))))
  (define gxc#!type-subtype?
    (lambda (_%type-a289852%_ _%type-b289853%_)
      (if _%type-a289852%_
          (if _%type-b289853%_
              (let ((_%$e289855%_ (eq? _%type-a289852%_ _%type-b289853%_)))
                (if _%$e289855%_
                    _%$e289855%_
                    (let ((_%$e289858%_
                           (eq? (##structure-ref
                                 _%type-b289853%_
                                 '1
                                 gxc#!type::t
                                 '#f)
                                't)))
                      (if _%$e289858%_
                          _%$e289858%_
                          (let ((_%$e289866%_
                                 (if (##structure-instance-of?
                                      _%type-a289852%_
                                      'gxc#!class::t)
                                     (if (##structure-instance-of?
                                          _%type-b289853%_
                                          'gxc#!application::t)
                                         (let ((_%$%view289860289862%_
                                                (gxc#!application-view
                                                 _%type-a289852%_
                                                 (##unchecked-structure-ref
                                                  _%type-b289853%_
                                                  '2
                                                  '#f
                                                  '#f))))
                                           (if _%$%view289860289862%_
                                               (let ((_%view289864%_
                                                      _%$%view289860289862%_))
                                                 (gxc#!type-subtype?
                                                  _%view289864%_
                                                  _%type-b289853%_))
                                               '#f))
                                         '#f)
                                     '#f)))
                            (if _%$e289866%_
                                _%$e289866%_
                                (let ((_%$e289869%_
                                       (if (##structure-instance-of?
                                            _%type-a289852%_
                                            'gxc#!application::t)
                                           (if (##structure-instance-of?
                                                _%type-b289853%_
                                                'gxc#!application::t)
                                               (if (equal? (##unchecked-structure-ref
                                                            _%type-a289852%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           (##unchecked-structure-ref
                                                            _%type-b289853%_
                                                            '2
                                                            '#f
                                                            '#f))
                                                   (if (##fx= (length (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type-a289852%_
                               '4
                               '#f
                               '#f))
                      (length (##unchecked-structure-ref
                               _%type-b289853%_
                               '4
                               '#f
                               '#f)))
               (let ((__tmp296955
                      (##unchecked-structure-ref _%type-a289852%_ '4 '#f '#f))
                     (__tmp296954
                      (##unchecked-structure-ref _%type-b289853%_ '4 '#f '#f)))
                 (##fast-call
                  andmap__1
                  gxc#!invariant-argument=?
                  __tmp296955
                  __tmp296954))
               '#f)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#f)
                                               (gxc#!type-subtype?
                                                (##unchecked-structure-ref
                                                 _%type-a289852%_
                                                 '3
                                                 '#f
                                                 '#f)
                                                _%type-b289853%_))
                                           '#f)))
                                  (if _%$e289869%_
                                      _%$e289869%_
                                      (let ((_%$e289875%_
                                             (if (##structure-instance-of?
                                                  _%type-a289852%_
                                                  'gxc#!values::t)
                                                 (if (##structure-instance-of?
                                                      _%type-b289853%_
                                                      'gxc#!values::t)
                                                     (let ((_%a289872%_
                                                            (##unchecked-structure-ref
                                                             _%type-a289852%_
                                                             '2
                                                             '#f
                                                             '#f))
                                                           (_%b289873%_
                                                            (##unchecked-structure-ref
                                                             _%type-b289853%_
                                                             '2
                                                             '#f
                                                             '#f)))
                                                       (if (##fx= (length _%a289872%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (length _%b289873%_))
                   (let ()
                     (##fast-call
                      andmap__1
                      gxc#!type-subtype?
                      _%a289872%_
                      _%b289873%_))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##structure-instance-of?
                                                          _%type-b289853%_
                                                          'gxc#!class::t)
                                                         (gxc#!class-subclass?
                                                          (gxc#optimizer-resolve-class
                                                           'subtype
                                                           'values::t)
                                                          _%type-b289853%_)
                                                         '#f))
                                                 '#f)))
                                        (if _%$e289875%_
                                            _%$e289875%_
                                            (let ((_%$e289882%_
                                                   (if (##structure-instance-of?
                                                        _%type-a289852%_
                                                        'gxc#!union::t)
                                                       (let ((__tmp296957
                                                              (lambda (_%$%g289877289879%_)
                                                                (gxc#!type-subtype?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g289877289879%_
                         _%type-b289853%_)))
                     (__tmp296956
                      (##unchecked-structure-ref _%type-a289852%_ '2 '#f '#f)))
                 (##fast-call andmap__0 __tmp296957 __tmp296956))
               '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$e289882%_
                                                  _%$e289882%_
                                                  (let ((_%$e289889%_
                                                         (if (##structure-instance-of?
                                                              _%type-b289853%_
                                                              'gxc#!union::t)
                                                             (let ((__tmp296959
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g289884289886%_)
                              (gxc#!type-subtype?
                               _%type-a289852%_
                               _%$%g289884289886%_)))
                           (__tmp296958
                            (##unchecked-structure-ref
                             _%type-b289853%_
                             '2
                             '#f
                             '#f)))
                       (##fast-call ormap__0 __tmp296959 __tmp296958))
                     '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$e289889%_
                                                        _%$e289889%_
                                                        (let ((_%$e289892%_
                                                               (if (##structure-instance-of?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%type-a289852%_
                            'gxc#!nullable::t)
                           (if (##structure-instance-of?
                                _%type-b289853%_
                                'gxc#!nullable::t)
                               '#f
                               (if (gxc#!type-subtype?
                                    (##unchecked-structure-ref
                                     _%type-a289852%_
                                     '2
                                     '#f
                                     '#f)
                                    _%type-b289853%_)
                                   (gxc#!type-subtype?
                                    (gxc#optimizer-resolve-class
                                     'subtype
                                     'false::t)
                                    _%type-b289853%_)
                                   '#f))
                           '#f)))
                  (if _%$e289892%_
                      _%$e289892%_
                      (let ((_%$e289898%_
                             (if (##structure-instance-of?
                                  _%type-b289853%_
                                  'gxc#!nullable::t)
                                 (let ((_%$e289895%_
                                        (eq? (##structure-ref
                                              _%type-a289852%_
                                              '1
                                              gxc#!type::t
                                              '#f)
                                             'false)))
                                   (if _%$e289895%_
                                       _%$e289895%_
                                       (gxc#!type-subtype?
                                        (if (##structure-instance-of?
                                             _%type-a289852%_
                                             'gxc#!nullable::t)
                                            (##unchecked-structure-ref
                                             _%type-a289852%_
                                             '2
                                             '#f
                                             '#f)
                                            _%type-a289852%_)
                                        (##unchecked-structure-ref
                                         _%type-b289853%_
                                         '2
                                         '#f
                                         '#f))))
                                 '#f)))
                        (if _%$e289898%_
                            _%$e289898%_
                            (let ((_%$e289901%_
                                   (if (##structure-instance-of?
                                        _%type-a289852%_
                                        'gxc#!procedure::t)
                                       (if (##structure-instance-of?
                                            _%type-b289853%_
                                            'gxc#!class::t)
                                           (eq? (##unchecked-structure-ref
                                                 _%type-b289853%_
                                                 '1
                                                 '#f
                                                 '#f)
                                                'procedure)
                                           '#f)
                                       '#f)))
                              (if _%$e289901%_
                                  _%$e289901%_
                                  (let ((_%$e289904%_
                                         (if (##structure-instance-of?
                                              _%type-a289852%_
                                              'gxc#!class::t)
                                             (if (##structure-instance-of?
                                                  _%type-b289853%_
                                                  'gxc#!class::t)
                                                 (gxc#!class-subclass?
                                                  _%type-a289852%_
                                                  _%type-b289853%_)
                                                 '#f)
                                             '#f)))
                                    (if _%$e289904%_
                                        _%$e289904%_
                                        (if (##structure-instance-of?
                                             _%type-a289852%_
                                             'gxc#!interface::t)
                                            (eq? (##structure-ref
                                                  _%type-b289853%_
                                                  '1
                                                  gxc#!type::t
                                                  '#f)
                                                 'interface-descriptor::t)
                                            '#f)))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
              '#f)
          '#f)))
  (define gxc#!invariant-argument=?
    (lambda (_%a289843%_ _%b289844%_)
      (if (gxc#!type-subtype? _%a289843%_ _%b289844%_)
          (let ((_%$e289846%_ (eq? _%a289843%_ _%b289844%_)))
            (if _%$e289846%_
                _%$e289846%_
                (let ((_%$e289849%_
                       (if (##structure-instance-of?
                            _%a289843%_
                            'gxc#!application::t)
                           (##structure-instance-of?
                            _%b289844%_
                            'gxc#!application::t)
                           '#f)))
                  (if _%$e289849%_
                      _%$e289849%_
                      (gxc#!type-subtype? _%b289844%_ _%a289843%_)))))
          '#f)))
  (define gxc#!class-subclass?
    (lambda (_%klass-a289794%_ _%klass-b289795%_)
      (let ((_%$e289797%_
             (eq? (##structure-ref _%klass-a289794%_ '1 gxc#!type::t '#f)
                  (##structure-ref _%klass-b289795%_ '1 gxc#!type::t '#f))))
        (if _%$e289797%_
            _%$e289797%_
            (let ((_%klass-id-b289800%_
                   (##structure-ref _%klass-b289795%_ '1 gxc#!type::t '#f))
                  (_%precedence-list289801%_
                   (##structure-ref _%klass-a289794%_ '3 gxc#!class::t '#f)))
              (let _%loop289803%_ ((_%rest289805%_ _%precedence-list289801%_))
                (let* ((_%$%rest289806289814%_ _%rest289805%_)
                       (_%$%else289808289822%_ (lambda () '#f))
                       (_%$%K289810289831%_
                        (lambda (_%rest289825%_ _%klass-name289826%_)
                          (let ((_%$e289828%_
                                 (eq? (##unchecked-structure-ref
                                       (gxc#optimizer-resolve-class
                                        (list 'subclass?
                                              _%klass-a289794%_
                                              _%klass-b289795%_)
                                        _%klass-name289826%_)
                                       '1
                                       '#f
                                       '#f)
                                      _%klass-id-b289800%_)))
                            (if _%$e289828%_
                                _%$e289828%_
                                (let ()
                                  (declare (not safe))
                                  (_%loop289803%_ _%rest289825%_)))))))
                  (if (pair? _%$%rest289806289814%_)
                      (let ((_%$%hd289811289834%_
                             (##car _%$%rest289806289814%_))
                            (_%$%tl289812289836%_
                             (##cdr _%$%rest289806289814%_)))
                        (let* ((_%klass-name289839%_ _%$%hd289811289834%_)
                               (_%rest289841%_ _%$%tl289812289836%_))
                          (declare (not safe))
                          (_%$%K289810289831%_
                           _%rest289841%_
                           _%klass-name289839%_)))
                      (let ()
                        (declare (not safe))
                        (_%$%else289808289822%_))))))))))
  (define gxc#!class-primitive-leaf?
    (lambda (_%klass289792%_)
      (memq (##structure-ref _%klass289792%_ '1 gxc#!type::t '#f)
            '(char true
                   false
                   eof
                   void
                   null
                   fixnum
                   bignum
                   ratnum
                   cpxnum
                   stflonum
                   haflonum
                   symbol
                   keyword
                   pair
                   vector
                   string
                   values
                   u8vector
                   s8vector
                   u16vector
                   s16vector
                   u32vector
                   s32vector
                   u64vector
                   s64vector
                   f32vector
                   f64vector))))
  (define gxc#!class-struct-base
    (lambda (_%klass289743%_)
      (if (##structure-ref _%klass289743%_ '7 gxc#!class::t '#f)
          _%klass289743%_
          (let _%loop289745%_ ((_%rest289747%_
                                (##structure-ref
                                 _%klass289743%_
                                 '3
                                 gxc#!class::t
                                 '#f)))
            (let* ((_%$%rest289748289756%_ _%rest289747%_)
                   (_%$%else289750289764%_ (lambda () '#f))
                   (_%$%K289752289780%_
                    (lambda (_%rest289767%_ _%name289768%_)
                      (let ((_%super289770%_
                             (gxc#optimizer-resolve-class
                              'struct-base
                              _%name289768%_)))
                        (if (##unchecked-structure-ref
                             _%super289770%_
                             '7
                             '#f
                             '#f)
                            _%super289770%_
                            (let ()
                              (declare (not safe))
                              (_%loop289745%_ _%rest289767%_)))))))
              (if (pair? _%$%rest289748289756%_)
                  (let ((_%$%hd289753289783%_ (##car _%$%rest289748289756%_))
                        (_%$%tl289754289785%_ (##cdr _%$%rest289748289756%_)))
                    (let* ((_%name289788%_ _%$%hd289753289783%_)
                           (_%rest289790%_ _%$%tl289754289785%_))
                      (declare (not safe))
                      (_%$%K289752289780%_ _%rest289790%_ _%name289788%_)))
                  (let () (declare (not safe)) (_%$%else289750289764%_))))))))
  (define gxc#!type-disjoint?
    (lambda (_%type-a289681%_ _%type-b289682%_)
      (if (or (not _%type-a289681%_)
              (not _%type-b289682%_)
              (##structure-instance-of? _%type-a289681%_ 'gxc#!abort::t)
              (##structure-instance-of? _%type-b289682%_ 'gxc#!abort::t)
              (##structure-instance-of? _%type-a289681%_ 'gxc#!nullable::t)
              (##structure-instance-of? _%type-b289682%_ 'gxc#!nullable::t))
          '#f
          (if (##structure-instance-of? _%type-a289681%_ 'gxc#!union::t)
              (let ((__tmp296961
                     (lambda (_%$%g289700289702%_)
                       (gxc#!type-disjoint?
                        _%$%g289700289702%_
                        _%type-b289682%_)))
                    (__tmp296960
                     (##unchecked-structure-ref _%type-a289681%_ '2 '#f '#f)))
                (##fast-call andmap__0 __tmp296961 __tmp296960))
              (if (##structure-instance-of? _%type-b289682%_ 'gxc#!union::t)
                  (let ((__tmp296963
                         (lambda (_%$%g289705289707%_)
                           (gxc#!type-disjoint?
                            _%type-a289681%_
                            _%$%g289705289707%_)))
                        (__tmp296962
                         (##unchecked-structure-ref
                          _%type-b289682%_
                          '2
                          '#f
                          '#f)))
                    (##fast-call andmap__0 __tmp296963 __tmp296962))
                  (if (or (gxc#!type-subtype?
                           _%type-a289681%_
                           _%type-b289682%_)
                          (gxc#!type-subtype?
                           _%type-b289682%_
                           _%type-a289681%_))
                      '#f
                      (if (##structure-instance-of?
                           _%type-a289681%_
                           'gxc#!application::t)
                          (gxc#!type-disjoint?
                           (##unchecked-structure-ref
                            _%type-a289681%_
                            '3
                            '#f
                            '#f)
                           _%type-b289682%_)
                          (if (##structure-instance-of?
                               _%type-b289682%_
                               'gxc#!application::t)
                              (gxc#!type-disjoint?
                               _%type-a289681%_
                               (##unchecked-structure-ref
                                _%type-b289682%_
                                '3
                                '#f
                                '#f))
                              (if (and (##structure-instance-of?
                                        _%type-a289681%_
                                        'gxc#!values::t)
                                       (##structure-instance-of?
                                        _%type-b289682%_
                                        'gxc#!values::t))
                                  (let ((_%a289717%_
                                         (##unchecked-structure-ref
                                          _%type-a289681%_
                                          '2
                                          '#f
                                          '#f))
                                        (_%b289718%_
                                         (##unchecked-structure-ref
                                          _%type-b289682%_
                                          '2
                                          '#f
                                          '#f)))
                                    (let ((_%$e289720%_
                                           (not (##fx= (length _%a289717%_)
                                                       (length _%b289718%_)))))
                                      (if _%$e289720%_
                                          _%$e289720%_
                                          (let ()
                                            (##fast-call
                                             ormap__1
                                             gxc#!type-disjoint?
                                             _%a289717%_
                                             _%b289718%_)))))
                                  (if (##structure-instance-of?
                                       _%type-a289681%_
                                       'gxc#!values::t)
                                      (gxc#!type-disjoint?
                                       (gxc#optimizer-resolve-class
                                        'disjoint
                                        'values::t)
                                       _%type-b289682%_)
                                      (if (##structure-instance-of?
                                           _%type-b289682%_
                                           'gxc#!values::t)
                                          (gxc#!type-disjoint?
                                           _%type-b289682%_
                                           _%type-a289681%_)
                                          (if (##structure-instance-of?
                                               _%type-a289681%_
                                               'gxc#!procedure::t)
                                              (gxc#!type-disjoint?
                                               (gxc#optimizer-resolve-class
                                                'disjoint
                                                'procedure::t)
                                               _%type-b289682%_)
                                              (if (##structure-instance-of?
                                                   _%type-b289682%_
                                                   'gxc#!procedure::t)
                                                  (gxc#!type-disjoint?
                                                   _%type-a289681%_
                                                   (gxc#optimizer-resolve-class
                                                    'disjoint
                                                    'procedure::t))
                                                  (if (and (##structure-instance-of?
                                                            _%type-a289681%_
                                                            'gxc#!class::t)
                                                           (##structure-instance-of?
                                                            _%type-b289682%_
                                                            'gxc#!class::t))
                                                      (if (or (##unchecked-structure-ref
                                                               _%type-a289681%_
                                                               '8
                                                               '#f
                                                               '#f)
                                                              (##unchecked-structure-ref
                                                               _%type-b289682%_
                                                               '8
                                                               '#f
                                                               '#f)
                                                              (gxc#!class-primitive-leaf?
                                                               _%type-a289681%_)
                                                              (gxc#!class-primitive-leaf?
                                                               _%type-b289682%_))
                                                          '#t
                                                          (let ((_%base-a289739%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#!class-struct-base _%type-a289681%_))
                        (_%base-b289740%_
                         (gxc#!class-struct-base _%type-b289682%_)))
                    (if _%base-a289739%_
                        (if _%base-b289740%_
                            (if (gxc#!class-subclass?
                                 _%base-a289739%_
                                 _%base-b289740%_)
                                '#f
                                (not (gxc#!class-subclass?
                                      _%base-b289740%_
                                      _%base-a289739%_)))
                            '#f)
                        '#f)))
              '#f))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
  (define gxc#!interface-instance?
    (lambda (_%type289679%_)
      (if (##structure-instance-of? _%type289679%_ 'gxc#!class::t)
          (memq 'interface-instance::t
                (##unchecked-structure-ref _%type289679%_ '3 '#f '#f))
          '#f)))
  (define gxc#!procedure-origin
    (lambda (_%proc289670%_)
      (let ((_%proc289675%_
             (let ((_%val289672%_ _%proc289670%_))
               (if (##structure-instance-of? _%val289672%_ 'gxc#!procedure::t)
                   _%val289672%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-base.ss\"@767.11-767.15"
                        'contract:
                        '(!procedure? val)
                        'value:
                        _%val289672%_))
                     '#!void)))))
        (if (##unchecked-structure-ref _%proc289675%_ '2 '#f '#f)
            (##direct-structure-ref
             (##unchecked-structure-ref _%proc289675%_ '2 '#f '#f)
             '5
             gxc#!signature::t
             '#f)
            '#f))))
  (define gxc#optimizer-type-table
    (lambda (_%local?289668%_)
      (if _%local?289668%_
          (let () (declare (not safe)) (gxc#current-compile-local-type))
          (##structure-ref
           (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
           '1
           gxc#optimizer-info::t
           '#f))))
  (define gxc#optimizer-declare-type!__%
    (lambda (_%sym289606%_ _%type289607%_ _%local?289608%_)
      (if (##structure-instance-of? _%type289607%_ 'gxc#!type::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !type"
                   _%sym289606%_
                   _%type289607%_)))
      (let ()
        (declare (not safe))
        (gxc#verbose '"declare-type " _%sym289606%_ '" " _%type289607%_))
      (let* ((_%h289616%_ (gxc#optimizer-type-table _%local?289608%_))
             (_%key289619%_ _%sym289606%_)
             (_%value289622%_ _%type289607%_))
        (if (##structure-instance-of? _%h289616%_ 'Table::template::t)
            (let* ((_%key289644%_
                    (let ((_%owner289636%_ _%h289616%_)
                          (_%candidate289638%_ _%key289619%_))
                      ((let* ((_%obj289641%_ _%owner289636%_)
                              (__method296808
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj289641%_
                                  '|[:0:]#Table::check-argument-0|))))
                         (if __method296808
                             (let ()
                               (declare (not safe))
                               (__method296808 _%obj289641%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj289641%_
                                        '|[:0:]#Table::check-argument-0|))
                               '#!void)))
                       _%candidate289638%_)))
                   (_%value289654%_
                    (let ((_%owner289646%_ _%h289616%_)
                          (_%candidate289648%_ _%value289622%_))
                      ((let* ((_%obj289651%_ _%owner289646%_)
                              (__method296809
                               (let ()
                                 (##fast-call
                                  method-ref
                                  _%obj289651%_
                                  '|[:0:]#Table::check-argument-1|))))
                         (if __method296809
                             (let ()
                               (declare (not safe))
                               (__method296809 _%obj289651%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (error '"Missing method"
                                        _%obj289651%_
                                        '|[:0:]#Table::check-argument-1|))
                               '#!void)))
                       _%candidate289648%_))))
              (##fast-call
               __hash-put!
               _%h289616%_
               _%key289644%_
               _%value289654%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/optimize-base
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h289616%_))
              '#!void)))))
  (define gxc#optimizer-declare-type!__0
    (lambda (_%sym289659%_ _%type289660%_)
      (let ((_%local?289662%_ '#f))
        (gxc#optimizer-declare-type!__%
         _%sym289659%_
         _%type289660%_
         _%local?289662%_))))
  (define gxc#optimizer-declare-type!
    (lambda (_g296964_ _g296965_ #!optional (_g296966_ '#!missing-argument))
      (cond ((##eq? _g296966_ '#!missing-argument)
             (gxc#optimizer-declare-type!__0 _g296964_ _g296965_))
            (else
             (gxc#optimizer-declare-type!__% _g296964_ _g296965_ _g296966_)))))
  (define gxc#optimizer-declare-class!
    (lambda (_%sym289463%_ _%type289464%_)
      (if (##structure-instance-of? _%type289464%_ 'gxc#!class::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !class"
                   _%sym289463%_
                   _%type289464%_)))
      (let ((_%table289466%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '2
              gxc#optimizer-info::t
              '#f)))
        (let ((__tmp296967
               (let () (##fast-call __struct->list _%type289464%_))))
          (declare (not safe))
          (gxc#verbose '"declare-class " _%sym289463%_ '" " __tmp296967))
        (let* ((_%h289475%_
                (##structure-ref
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info))
                 '5
                 gxc#optimizer-info::t
                 '#f))
               (_%key289478%_
                (##unchecked-structure-ref _%type289464%_ '1 '#f '#f))
               (_%value289481%_ _%type289464%_)
               (_%key289503%_
                (let ((_%owner289495%_ _%h289475%_)
                      (_%candidate289497%_ _%key289478%_))
                  _%candidate289497%_))
               (_%value289513%_
                (let ((_%owner289505%_ _%h289475%_)
                      (_%candidate289507%_ _%value289481%_))
                  _%candidate289507%_)))
          (##fast-call __hash-put! _%h289475%_ _%key289503%_ _%value289513%_))
        (let* ((_%h289520%_ _%table289466%_)
               (_%key289523%_ _%sym289463%_)
               (_%value289526%_ _%type289464%_)
               (_%key289548%_
                (let ((_%owner289540%_ _%h289520%_)
                      (_%candidate289542%_ _%key289523%_))
                  _%candidate289542%_))
               (_%value289558%_
                (let ((_%owner289550%_ _%h289520%_)
                      (_%candidate289552%_ _%value289526%_))
                  _%candidate289552%_)))
          (##fast-call __hash-put! _%h289520%_ _%key289548%_ _%value289558%_))
        (let* ((_%h289565%_ _%table289466%_)
               (_%key289568%_ _%type289464%_)
               (_%value289571%_ _%sym289463%_)
               (_%key289593%_
                (let ((_%owner289585%_ _%h289565%_)
                      (_%candidate289587%_ _%key289568%_))
                  _%candidate289587%_))
               (_%value289603%_
                (let ((_%owner289595%_ _%h289565%_)
                      (_%candidate289597%_ _%value289571%_))
                  _%candidate289597%_)))
          (##fast-call
           __hash-put!
           _%h289565%_
           _%key289593%_
           _%value289603%_)))))
  (define gxc#optimizer-declare-builtin-class!
    (lambda (_%sym289425%_ _%type289426%_)
      (if (##structure-instance-of? _%type289426%_ 'gxc#!class::t)
          '#!void
          (let ()
            (declare (not safe))
            (error '"bad declaration: expected !class"
                   _%sym289425%_
                   _%type289426%_)))
      (let ((_%table289428%_
             (##structure-ref
              (let ()
                (declare (not safe))
                (gxc#current-compile-optimizer-info))
              '2
              gxc#optimizer-info::t
              '#f)))
        (if (let* ((_%h289437%_ _%table289428%_)
                   (_%key289440%_ _%sym289425%_)
                   (_%key289461%_
                    (let ((_%owner289453%_ _%h289437%_)
                          (_%candidate289455%_ _%key289440%_))
                      _%candidate289455%_)))
              (##fast-call __hash-get _%h289437%_ _%key289461%_))
            '#!void
            (gxc#optimizer-declare-class! _%sym289425%_ _%type289426%_)))))
  (define gxc#optimizer-clear-type!
    (lambda (_%sym289360%_)
      (let () (declare (not safe)) (gxc#verbose '"clear-type " _%sym289360%_))
      (let* ((_%h289368%_
              (let () (declare (not safe)) (gxc#current-compile-local-type)))
             (_%key289371%_ _%sym289360%_))
        (if (##structure-instance-of? _%h289368%_ 'Table::template::t)
            (let ((_%key289392%_
                   (let ((_%owner289384%_ _%h289368%_)
                         (_%candidate289386%_ _%key289371%_))
                     ((let* ((_%obj289389%_ _%owner289384%_)
                             (__method296810
                              (let ()
                                (##fast-call
                                 method-ref
                                 _%obj289389%_
                                 '|[:0:]#Table::check-argument-0|))))
                        (if __method296810
                            (let ()
                              (declare (not safe))
                              (__method296810 _%obj289389%_))
                            (begin
                              (let ()
                                (declare (not safe))
                                (error '"Missing method"
                                       _%obj289389%_
                                       '|[:0:]#Table::check-argument-0|))
                              '#!void)))
                      _%candidate289386%_))))
              (##fast-call __hash-remove! _%h289368%_ _%key289392%_))
            (begin
              (let ()
                (declare (not safe))
                (raise-contract-violation-error
                 '"contract violation"
                 'context:
                 'gerbil/compiler/optimize-base
                 'contract:
                 '(Table::template? h)
                 'value:
                 _%h289368%_))
              '#!void)))
      (let* ((_%h289399%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '1
               gxc#optimizer-info::t
               '#f))
             (_%key289402%_ _%sym289360%_)
             (_%key289423%_
              (let ((_%owner289415%_ _%h289399%_)
                    (_%candidate289417%_ _%key289402%_))
                _%candidate289417%_)))
        (##fast-call __hash-remove! _%h289399%_ _%key289423%_))))
  (define gxc#optimizer-declare-method!__%
    (lambda (_%type-t289155%_ _%method289156%_ _%sym289157%_ _%rebind?289158%_)
      (let* ((_%h289166%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '4
               gxc#optimizer-info::t
               '#f))
             (_%key289169%_ _%sym289157%_)
             (_%value289172%_ '#t)
             (_%key289194%_
              (let ((_%owner289186%_ _%h289166%_)
                    (_%candidate289188%_ _%key289169%_))
                _%candidate289188%_))
             (_%value289204%_
              (let ((_%owner289196%_ _%h289166%_)
                    (_%candidate289198%_ _%value289172%_))
                _%candidate289198%_)))
        (##fast-call __hash-put! _%h289166%_ _%key289194%_ _%value289204%_))
      (let ((_%klass289206%_ (gxc#optimizer-lookup-class _%type-t289155%_)))
        (if _%klass289206%_
            (let* ((_%vtab289208%_ (gxc#!class-method-table _%klass289206%_))
                   (_%$e289243%_
                    (let* ((_%h289217%_ _%vtab289208%_)
                           (_%key289220%_ _%method289156%_)
                           (_%key289241%_
                            (let ((_%owner289233%_ _%h289217%_)
                                  (_%candidate289235%_ _%key289220%_))
                              _%candidate289235%_)))
                      (##fast-call __hash-get _%h289217%_ _%key289241%_))))
              (if _%$e289243%_
                  (let ((_%existing289246%_ _%$e289243%_))
                    (if _%rebind?289158%_
                        (let ()
                          (let ()
                            (declare (not safe))
                            (gxc#verbose
                             '"declare-method: rebind existing method"
                             _%type-t289155%_
                             '" "
                             _%method289156%_))
                          (let* ((_%h289257%_ _%vtab289208%_)
                                 (_%key289260%_ _%method289156%_)
                                 (_%value289263%_ _%sym289157%_)
                                 (_%key289285%_
                                  (let ((_%owner289277%_ _%h289257%_)
                                        (_%candidate289279%_ _%key289260%_))
                                    _%candidate289279%_))
                                 (_%value289295%_
                                  (let ((_%owner289287%_ _%h289257%_)
                                        (_%candidate289289%_ _%value289263%_))
                                    _%candidate289289%_)))
                            (##fast-call
                             __hash-put!
                             _%h289257%_
                             _%key289285%_
                             _%value289295%_)))
                        (if (eq? _%existing289246%_ _%sym289157%_)
                            '#!void
                            (let ((__tmp296968
                                   (list 'bind-method!
                                         _%type-t289155%_
                                         _%method289156%_
                                         _%sym289157%_)))
                              (declare (not safe))
                              (gxc#raise-compile-error
                               '"declare-method: duplicate method declaration"
                               __tmp296968
                               _%method289156%_)))))
                  (let ()
                    (let ()
                      (declare (not safe))
                      (gxc#verbose
                       '"declare-method "
                       _%type-t289155%_
                       '" "
                       _%method289156%_
                       '" => "
                       _%sym289157%_))
                    (let* ((_%h289306%_ _%vtab289208%_)
                           (_%key289309%_ _%method289156%_)
                           (_%value289312%_ _%sym289157%_)
                           (_%key289334%_
                            (let ((_%owner289326%_ _%h289306%_)
                                  (_%candidate289328%_ _%key289309%_))
                              _%candidate289328%_))
                           (_%value289344%_
                            (let ((_%owner289336%_ _%h289306%_)
                                  (_%candidate289338%_ _%value289312%_))
                              _%candidate289338%_)))
                      (##fast-call
                       __hash-put!
                       _%h289306%_
                       _%key289334%_
                       _%value289344%_)))))
            (let ()
              (declare (not safe))
              (gxc#verbose
               '"declare-method: unknown class"
               _%type-t289155%_))))))
  (define gxc#optimizer-declare-method!__0
    (lambda (_%type-t289349%_ _%method289350%_ _%sym289351%_)
      (let ((_%rebind?289353%_ '#f))
        (gxc#optimizer-declare-method!__%
         _%type-t289349%_
         _%method289350%_
         _%sym289351%_
         _%rebind?289353%_))))
  (define gxc#optimizer-declare-method!
    (lambda (_g296969_
             _g296970_
             _g296971_
             #!optional
             (_g296972_ '#!missing-argument))
      (cond ((##eq? _g296972_ '#!missing-argument)
             (gxc#optimizer-declare-method!__0 _g296969_ _g296970_ _g296971_))
            (else
             (gxc#optimizer-declare-method!__%
              _g296969_
              _g296970_
              _g296971_
              _g296972_)))))
  (define gxc#optimizer-lookup-type
    (lambda (_%sym289074%_)
      (let ((_%$e289076%_
             (let ((__tmp296973
                    (let ()
                      (declare (not safe))
                      (gxc#current-compile-path-type))))
               (##fast-call agetq__0 _%sym289074%_ __tmp296973))))
        (if _%$e289076%_
            _%$e289076%_
            (let ((_%$e289119%_
                   (let ((_%$%ht289078289080%_
                          (let ()
                            (declare (not safe))
                            (gxc#current-compile-local-type))))
                     (if _%$%ht289078289080%_
                         (let* ((_%ht289082%_ _%$%ht289078289080%_)
                                (_%h289093%_ _%ht289082%_)
                                (_%key289096%_ _%sym289074%_))
                           (if (##structure-instance-of?
                                _%h289093%_
                                'Table::template::t)
                               (let ((_%key289117%_
                                      (let ((_%owner289109%_ _%h289093%_)
                                            (_%candidate289111%_
                                             _%key289096%_))
                                        ((let* ((_%obj289114%_ _%owner289109%_)
                                                (__method296811
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%obj289114%_
                                                    '|[:0:]#Table::check-argument-0|))))
                                           (if __method296811
                                               (let ()
                                                 (declare (not safe))
                                                 (__method296811
                                                  _%obj289114%_))
                                               (begin
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"Missing method"
                                                          _%obj289114%_
                                                          '|[:0:]#Table::check-argument-0|))
                                                 '#!void)))
                                         _%candidate289111%_))))
                                 (##fast-call
                                  __hash-get
                                  _%h289093%_
                                  _%key289117%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/compiler/optimize-base
                                    'contract:
                                    '(Table::template? h)
                                    'value:
                                    _%h289093%_))
                                 '#!void)))
                         '#f))))
              (if _%$e289119%_
                  _%$e289119%_
                  (let* ((_%h289128%_
                          (##structure-ref
                           (let ()
                             (declare (not safe))
                             (gxc#current-compile-optimizer-info))
                           '1
                           gxc#optimizer-info::t
                           '#f))
                         (_%key289131%_ _%sym289074%_)
                         (_%key289152%_
                          (let ((_%owner289144%_ _%h289128%_)
                                (_%candidate289146%_ _%key289131%_))
                            _%candidate289146%_)))
                    (##fast-call __hash-get _%h289128%_ _%key289152%_))))))))
  (define gxc#optimizer-resolve-type
    (lambda (_%sym289067%_)
      (let ((_%$%type289068289070%_ (gxc#optimizer-lookup-type _%sym289067%_)))
        (if _%$%type289068289070%_
            (let ((_%type289072%_ _%$%type289068289070%_))
              (if (##structure-instance-of? _%type289072%_ 'gxc#!alias::t)
                  (gxc#optimizer-resolve-type
                   (##unchecked-structure-ref _%type289072%_ '1 '#f '#f))
                  _%type289072%_))
            '#f))))
  (define gxc#optimizer-lookup-class
    (lambda (_%sym289030%_)
      (let* ((_%table289032%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '2
               gxc#optimizer-info::t
               '#f))
             (_%h289041%_ _%table289032%_)
             (_%key289044%_ _%sym289030%_)
             (_%key289065%_
              (let ((_%owner289057%_ _%h289041%_)
                    (_%candidate289059%_ _%key289044%_))
                _%candidate289059%_)))
        (##fast-call __hash-get _%h289041%_ _%key289065%_))))
  (define gxc#optimizer-resolve-class
    (lambda (_%where289015%_ _%sym289016%_)
      (let ((_%$e289019%_ (gxc#optimizer-lookup-class _%sym289016%_)))
        (if _%$e289019%_
            (let ((_%val289026%_ _%$e289019%_))
              (if (##structure-instance-of? _%val289026%_ 'gxc#!class::t)
                  _%val289026%_
                  (begin
                    (let ()
                      (declare (not safe))
                      (raise-contract-violation-error
                       '"contract violation"
                       'context:
                       'gerbil/compiler/optimize-base
                       'contract:
                       '(!class? val)
                       'value:
                       _%val289026%_))
                    '#!void)))
            (let ()
              (let ()
                (declare (not safe))
                (gxc#raise-compile-error
                 '"unknown class"
                 _%where289015%_
                 _%sym289016%_))
              '#!void)))))
  (define gxc#proof-arm::t
    (let ((__tmp296975 (list))
          (__tmp296974
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#proof-arm::t
       'proof-arm
       __tmp296975
       '(arity atoms)
       __tmp296974
       '#f)))
  (define gxc#proof-arm?
    (let () (##fast-call __make-class-predicate gxc#proof-arm::t)))
  (define gxc#make-proof-arm
    (lambda _%$args289012%_
      (##apply make-instance gxc#proof-arm::t _%$args289012%_)))
  (define gxc#proof-arm-arity
    (let () (##fast-call __make-class-slot-accessor gxc#proof-arm::t 'arity)))
  (define gxc#proof-arm-atoms
    (let () (##fast-call __make-class-slot-accessor gxc#proof-arm::t 'atoms)))
  (define gxc#proof-arm-arity-set!
    (let () (##fast-call __make-class-slot-mutator gxc#proof-arm::t 'arity)))
  (define gxc#proof-arm-atoms-set!
    (let () (##fast-call __make-class-slot-mutator gxc#proof-arm::t 'atoms)))
  (define gxc#&proof-arm-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#proof-arm::t
       'arity)))
  (define gxc#&proof-arm-atoms
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#proof-arm::t
       'atoms)))
  (define gxc#&proof-arm-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#proof-arm::t
       'arity)))
  (define gxc#&proof-arm-atoms-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#proof-arm::t
       'atoms)))
  (define gxc#proof-arm-accepts?
    (lambda (_%arm289007%_ _%n289008%_)
      (let ((_%arity289010%_
             (##direct-structure-ref _%arm289007%_ '1 gxc#proof-arm::t '#f)))
        (if (fixnum? _%arity289010%_)
            (fx= _%n289008%_ _%arity289010%_)
            (fx>= _%n289008%_ (car _%arity289010%_))))))
  (define gxc#nominal-predicate-class
    (lambda (_%name288997%_)
      (let ((_%$%type288998289000%_
             (gxc#optimizer-resolve-type _%name288997%_)))
        (if _%$%type288998289000%_
            (let ((_%type289002%_ _%$%type288998289000%_))
              (if (or (##structure-instance-of?
                       _%type289002%_
                       'gxc#!predicate::t)
                      (##structure-instance-of?
                       _%type289002%_
                       'gxc#!primitive-predicate::t))
                  (gxc#optimizer-lookup-class
                   (##structure-ref _%type289002%_ '1 gxc#!type::t '#f))
                  '#f))
            '#f))))
  (define gxc#narrower-known-type
    (lambda (_%known288988%_ _%learned288989%_)
      (if (or (not _%learned288989%_)
              (##structure-instance-of? _%known288988%_ 'gxc#!parameter::t)
              (and _%known288988%_
                   (gxc#!type-subtype? _%known288988%_ _%learned288989%_)))
          _%known288988%_
          _%learned288989%_)))
  (define gxc#predicate-domain-types
    (lambda (_%name288703%_ _%arity288704%_)
      (letrec* ((_%info288706%_
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info))))
        (let ((_%$e288710%_
               (if (= _%arity288704%_ '1)
                   (gxc#nominal-predicate-class _%name288703%_)
                   '#f)))
          (if _%$e288710%_
              (let ((_%klass288713%_ _%$e288710%_))
                (cons (cons '0 _%klass288713%_) '()))
              (let ((_%$e288758%_
                     (let ((_%$%arms288714288748%_
                            (let* ((_%h288722%_
                                    (##structure-ref
                                     _%info288706%_
                                     '10
                                     gxc#optimizer-info::t
                                     '#f))
                                   (_%key288725%_ _%name288703%_)
                                   (_%key288746%_
                                    (let ((_%owner288738%_ _%h288722%_)
                                          (_%candidate288740%_ _%key288725%_))
                                      _%candidate288740%_)))
                              (##fast-call
                               __hash-get
                               _%h288722%_
                               _%key288746%_))))
                       (if _%$%arms288714288748%_
                           (let* ((_%arms288751%_ _%$%arms288714288748%_)
                                  (__tmp296976
                                   (lambda (_%$%g288753288755%_)
                                     (gxc#proof-arm-accepts?
                                      _%$%g288753288755%_
                                      _%arity288704%_))))
                             (##fast-call find __tmp296976 _%arms288751%_))
                           '#f))))
                (if _%$e288758%_
                    (let ((_%arm288761%_ _%$e288758%_))
                      (let ((__tmp296978
                             (lambda (_%atom288763%_)
                               (let* ((_%$%atom288764288778%_ _%atom288763%_)
                                      (_%$%else288766288786%_ (lambda () '#f))
                                      (_%$%K288768288797%_
                                       (lambda (_%index288789%_ _%pred288790%_)
                                         (let ((_%$%klass288791288793%_
                                                (gxc#nominal-predicate-class
                                                 _%pred288790%_)))
                                           (if _%$%klass288791288793%_
                                               (let ((_%klass288795%_
                                                      _%$%klass288791288793%_))
                                                 (cons _%index288789%_
                                                       _%klass288795%_))
                                               '#f)))))
                                 (if (pair? _%$%atom288764288778%_)
                                     (let ((_%$%hd288769288800%_
                                            (##car _%$%atom288764288778%_))
                                           (_%$%tl288770288802%_
                                            (##cdr _%$%atom288764288778%_)))
                                       (let ((_%pred288805%_
                                              _%$%hd288769288800%_))
                                         (if (pair? _%$%tl288770288802%_)
                                             (let ((_%$%hd288771288807%_
                                                    (##car _%$%tl288770288802%_))
                                                   (_%$%tl288772288809%_
                                                    (##cdr _%$%tl288770288802%_)))
                                               (if (pair? _%$%hd288771288807%_)
                                                   (let ((_%$%hd288773288812%_
                                                          (##car _%$%hd288771288807%_))
                                                         (_%$%tl288774288814%_
                                                          (##cdr _%$%hd288771288807%_)))
                                                     (if (##eq? _%$%hd288773288812%_
                                                                'arg)
                                                         (if (pair? _%$%tl288774288814%_)
                                                             (let ((_%$%hd288775288817%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl288774288814%_))
                           (_%$%tl288776288819%_ (##cdr _%$%tl288774288814%_)))
                       (let ((_%index288822%_ _%$%hd288775288817%_))
                         (if (null? _%$%tl288776288819%_)
                             (if (null? _%$%tl288772288809%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%$%K288768288797%_
                                    _%index288822%_
                                    _%pred288805%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else288766288786%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else288766288786%_)))))
                     (let () (declare (not safe)) (_%$%else288766288786%_)))
                 (let () (declare (not safe)) (_%$%else288766288786%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else288766288786%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else288766288786%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else288766288786%_))))))
                            (__tmp296977
                             (let ((_%$e288824%_
                                    (##direct-structure-ref
                                     _%arm288761%_
                                     '2
                                     gxc#proof-arm::t
                                     '#f)))
                               (if _%$e288824%_ _%$e288824%_ '()))))
                        (##fast-call filter-map__0 __tmp296978 __tmp296977)))
                    (let ((_%$e288982%_
                           (if (= _%arity288704%_ '1)
                               (let ((__tmp296980
                                      (lambda (_%rule288827%_)
                                        (let* ((_%$%rule288828288858%_
                                                _%rule288827%_)
                                               (_%$%else288831288866%_
                                                (lambda () '#f)))
                                          (let ((_%$%K288844288909%_
                                                 (lambda (_%klass288906%_
                                                          _%p288907%_)
                                                   (if (eq? _%p288907%_
                                                            _%name288703%_)
                                                       (gxc#optimizer-resolve-type-expression
                                                        _%name288703%_
                                                        _%klass288906%_)
                                                       '#f)))
                                                (_%$%K288833288873%_
                                                 (lambda (_%term288870%_
                                                          _%p288871%_)
                                                   (if (eq? _%p288871%_
                                                            _%name288703%_)
                                                       (gxc#optimizer-resolve-type-expression
                                                        _%name288703%_
                                                        _%term288870%_)
                                                       '#f))))
                                            (if (pair? _%$%rule288828288858%_)
                                                (let ((_%$%tl288846288912%_
                                                       (##cdr _%$%rule288828288858%_)))
                                                  (if (pair? _%$%tl288846288912%_)
                                                      (let ((_%$%tl288848288917%_
                                                             (##cdr _%$%tl288846288912%_))
                                                            (_%$%hd288847288915%_
                                                             (##car _%$%tl288846288912%_)))
                                                        (if (pair? _%$%hd288847288915%_)
                                                            (let ((_%$%tl288852288922%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%hd288847288915%_))
                          (_%$%hd288851288920%_ (##car _%$%hd288847288915%_)))
                      (if (##eq? _%$%hd288851288920%_ 'predicate-domain)
                          (if (pair? _%$%tl288852288922%_)
                              (let ((_%$%tl288854288927%_
                                     (##cdr _%$%tl288852288922%_))
                                    (_%$%hd288853288925%_
                                     (##car _%$%tl288852288922%_)))
                                (if (pair? _%$%tl288854288927%_)
                                    (let ((_%$%tl288856288934%_
                                           (##cdr _%$%tl288854288927%_))
                                          (_%$%hd288855288932%_
                                           (##car _%$%tl288854288927%_)))
                                      (if (null? _%$%tl288856288934%_)
                                          (if (pair? _%$%tl288848288917%_)
                                              (let ((_%$%tl288850288941%_
                                                     (##cdr _%$%tl288848288917%_))
                                                    (_%$%hd288849288939%_
                                                     (##car _%$%tl288848288917%_)))
                                                (if (null? _%$%hd288849288939%_)
                                                    (if (null? _%$%tl288850288941%_)
                                                        (let ((_%p288930%_
                                                               _%$%hd288853288925%_)
                                                              (_%klass288937%_
                                                               _%$%hd288855288932%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K288844288909%_
                                                             _%klass288937%_
                                                             _%p288930%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else288831288866%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else288831288866%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else288831288866%_)))
                                          (if (pair? _%$%tl288848288917%_)
                                              (let ((_%$%tl288839288900%_
                                                     (##cdr _%$%tl288848288917%_))
                                                    (_%$%hd288838288898%_
                                                     (##car _%$%tl288848288917%_)))
                                                (if (null? _%$%hd288838288898%_)
                                                    (if (null? _%$%tl288839288900%_)
                                                        (let ((_%p288894%_
                                                               _%$%hd288853288925%_)
                                                              (_%term288896%_
                                                               _%$%tl288854288927%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K288833288873%_
                                                             _%term288896%_
                                                             _%p288894%_)))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else288831288866%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else288831288866%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else288831288866%_)))))
                                    (if (pair? _%$%tl288848288917%_)
                                        (let ((_%$%tl288839288900%_
                                               (##cdr _%$%tl288848288917%_))
                                              (_%$%hd288838288898%_
                                               (##car _%$%tl288848288917%_)))
                                          (if (null? _%$%hd288838288898%_)
                                              (if (null? _%$%tl288839288900%_)
                                                  (let ((_%p288894%_
                                                         _%$%hd288853288925%_)
                                                        (_%term288896%_
                                                         _%$%tl288854288927%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K288833288873%_
                                                       _%term288896%_
                                                       _%p288894%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else288831288866%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else288831288866%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else288831288866%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else288831288866%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else288831288866%_))))
                    (let () (declare (not safe)) (_%$%else288831288866%_))))
              (let () (declare (not safe)) (_%$%else288831288866%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else288831288866%_)))))))
                                     (__tmp296979
                                      (let* ((_%h288952%_
                                              (##structure-ref
                                               _%info288706%_
                                               '9
                                               gxc#optimizer-info::t
                                               '#f))
                                             (_%key288955%_ 'predicate-domain)
                                             (_%default288958%_ '())
                                             (_%key288980%_
                                              (let ((_%owner288972%_
                                                     _%h288952%_)
                                                    (_%candidate288974%_
                                                     _%key288955%_))
                                                _%candidate288974%_)))
                                        (##fast-call
                                         __hash-ref__case1
                                         _%h288952%_
                                         _%key288980%_
                                         _%default288958%_))))
                                 (##fast-call
                                  ormap__0
                                  __tmp296980
                                  __tmp296979))
                               '#f)))
                      (if _%$e288982%_
                          (let ((_%klass288985%_ _%$e288982%_))
                            (cons (cons '0 _%klass288985%_) '()))
                          '())))))))))
  (define gxc#unary-predicate-domain
    (lambda (_%name288698%_)
      (let ((__tmp296982
             (lambda (_%entry288700%_ _%type288701%_)
               (gxc#narrower-known-type _%type288701%_ (cdr _%entry288700%_))))
            (__tmp296981 (gxc#predicate-domain-types _%name288698%_ '1)))
        (##fast-call foldl__0 __tmp296982 '#f __tmp296981))))
  (define gxc#optimizer-lookup-class-name
    (lambda (_%klass288664%_)
      (let* ((_%h288672%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '2
               gxc#optimizer-info::t
               '#f))
             (_%key288675%_ _%klass288664%_)
             (_%key288696%_
              (let ((_%owner288688%_ _%h288672%_)
                    (_%candidate288690%_ _%key288675%_))
                _%candidate288690%_)))
        (##fast-call __hash-get _%h288672%_ _%key288696%_))))
  (define gxc#admit-type-operation-rules!
    (lambda (_%name288380%_ _%meta288381%_)
      (letrec* ((_%info288383%_
                 (let ()
                   (declare (not safe))
                   (gxc#current-compile-optimizer-info)))
                (_%family288386%_
                 (if (pair? _%name288380%_)
                     (##last _%name288380%_)
                     _%name288380%_)))
        (if (let* ((_%h288393%_
                    (##structure-ref
                     _%info288383%_
                     '12
                     gxc#optimizer-info::t
                     '#f))
                   (_%key288396%_ _%family288386%_)
                   (_%key288417%_
                    (let ((_%owner288409%_ _%h288393%_)
                          (_%candidate288411%_ _%key288396%_))
                      _%candidate288411%_)))
              (##fast-call __hash-get _%h288393%_ _%key288417%_))
            '#!void
            (let ((_%$%project288418288420%_
                   (let ()
                     (##fast-call
                      method-ref
                      _%meta288381%_
                      ':type-operation-rules))))
              (if _%$%project288418288420%_
                  (let ((_%project288422%_ _%$%project288418288420%_))
                    (for-each
                     (lambda (_%rule288424%_)
                       (let* ((_%$%rule288425288444%_ _%rule288424%_)
                              (_%$%E288427288447%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (error '"No clause matching"
                                          _%$%rule288425288444%_
                                          '([_
                                             relation
                                             arity
                                             'component
                                             family
                                             receiver
                                             field
                                             .
                                             value])))
                                 '#!void))
                              (_%$%K288428288571%_
                               (lambda (_%value288450%_
                                        _%field288451%_
                                        _%receiver288452%_
                                        _%family288453%_
                                        _%arity288454%_
                                        _%relation288455%_)
                                 (let ((_%op288457%_
                                        (let ((__tmp296983
                                               (car _%rule288424%_)))
                                          (##fast-call
                                           gxc#identifier-symbol
                                           __tmp296983)))
                                       (_%table288458%_
                                        (##structure-ref
                                         _%info288383%_
                                         '13
                                         gxc#optimizer-info::t
                                         '#f)))
                                   (let* ((_%h288472%_ _%table288458%_)
                                          (_%key288475%_ _%op288457%_)
                                          (_%value288518%_
                                           (cons (cons _%arity288454%_
                                                       (cons _%family288453%_
                                                             (cons _%receiver288452%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%field288451%_ _%value288450%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let* ((_%h288488%_
                                                         _%table288458%_)
                                                        (_%key288491%_
                                                         _%op288457%_)
                                                        (_%default288494%_ '())
                                                        (_%key288516%_
                                                         (let ((_%owner288508%_
                                                                _%h288488%_)
                                                               (_%candidate288510%_
                                                                _%key288491%_))
                                                           _%candidate288510%_)))
                                                   (##fast-call
                                                    __hash-ref__case1
                                                    _%h288488%_
                                                    _%key288516%_
                                                    _%default288494%_))))
                                          (_%key288537%_
                                           (let ((_%owner288529%_ _%h288472%_)
                                                 (_%candidate288531%_
                                                  _%key288475%_))
                                             _%candidate288531%_))
                                          (_%value288547%_
                                           (let ((_%owner288539%_ _%h288472%_)
                                                 (_%candidate288541%_
                                                  _%value288518%_))
                                             _%candidate288541%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h288472%_
                                      _%key288537%_
                                      _%value288547%_))
                                   (let* ((_%rules288549%_
                                           (##structure-ref
                                            _%info288383%_
                                            '9
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%name288552%_ _%op288457%_)
                                          (_%head288555%_
                                           (cons _%op288457%_
                                                 (cdr _%rule288424%_)))
                                          (_%premises288558%_ '())
                                          (_%rules288562%_ _%rules288549%_))
                                     (##fast-call
                                      gxc#__inference-add-rule!
                                      _%rules288562%_
                                      _%name288552%_
                                      _%head288555%_
                                      _%premises288558%_))))))
                         (if (pair? _%$%rule288425288444%_)
                             (let ((_%$%tl288430288574%_
                                    (##cdr _%$%rule288425288444%_)))
                               (if (pair? _%$%tl288430288574%_)
                                   (let ((_%$%hd288431288577%_
                                          (##car _%$%tl288430288574%_))
                                         (_%$%tl288432288579%_
                                          (##cdr _%$%tl288430288574%_)))
                                     (let ((_%relation288582%_
                                            _%$%hd288431288577%_))
                                       (if (pair? _%$%tl288432288579%_)
                                           (let ((_%$%hd288433288584%_
                                                  (##car _%$%tl288432288579%_))
                                                 (_%$%tl288434288586%_
                                                  (##cdr _%$%tl288432288579%_)))
                                             (let ((_%arity288589%_
                                                    _%$%hd288433288584%_))
                                               (if (pair? _%$%tl288434288586%_)
                                                   (let ((_%$%hd288435288591%_
                                                          (##car _%$%tl288434288586%_))
                                                         (_%$%tl288436288593%_
                                                          (##cdr _%$%tl288434288586%_)))
                                                     (if (##eq? _%$%hd288435288591%_
                                                                'component)
                                                         (if (pair? _%$%tl288436288593%_)
                                                             (let ((_%$%hd288437288596%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl288436288593%_))
                           (_%$%tl288438288598%_ (##cdr _%$%tl288436288593%_)))
                       (let ((_%family288601%_ _%$%hd288437288596%_))
                         (if (pair? _%$%tl288438288598%_)
                             (let ((_%$%hd288439288603%_
                                    (##car _%$%tl288438288598%_))
                                   (_%$%tl288440288605%_
                                    (##cdr _%$%tl288438288598%_)))
                               (let ((_%receiver288608%_ _%$%hd288439288603%_))
                                 (if (pair? _%$%tl288440288605%_)
                                     (let ((_%$%hd288441288610%_
                                            (##car _%$%tl288440288605%_))
                                           (_%$%tl288442288612%_
                                            (##cdr _%$%tl288440288605%_)))
                                       (let* ((_%field288615%_
                                               _%$%hd288441288610%_)
                                              (_%value288617%_
                                               _%$%tl288442288612%_))
                                         (declare (not safe))
                                         (_%$%K288428288571%_
                                          _%value288617%_
                                          _%field288615%_
                                          _%receiver288608%_
                                          _%family288601%_
                                          _%arity288589%_
                                          _%relation288582%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E288427288447%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%E288427288447%_)))))
                     (let () (declare (not safe)) (_%$%E288427288447%_)))
                 (let () (declare (not safe)) (_%$%E288427288447%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E288427288447%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%E288427288447%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E288427288447%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%E288427288447%_)))))
                     (let ()
                       (declare (not safe))
                       (_%project288422%_ _%meta288381%_)))
                    (let* ((_%h288624%_
                            (##structure-ref
                             _%info288383%_
                             '12
                             gxc#optimizer-info::t
                             '#f))
                           (_%key288627%_ _%family288386%_)
                           (_%value288630%_ '#t)
                           (_%key288652%_
                            (let ((_%owner288644%_ _%h288624%_)
                                  (_%candidate288646%_ _%key288627%_))
                              _%candidate288646%_))
                           (_%value288662%_
                            (let ((_%owner288654%_ _%h288624%_)
                                  (_%candidate288656%_ _%value288630%_))
                              _%candidate288656%_)))
                      (##fast-call
                       __hash-put!
                       _%h288624%_
                       _%key288652%_
                       _%value288662%_)))
                  '#f))))))
  (define gxc#optimizer-admit-type
    (lambda (_%where287654%_ _%meta287655%_)
      (letrec ((_%super-descriptor287657%_
                (lambda (_%id288376%_)
                  (let ((_%super288378%_
                         (let ()
                           (##fast-call
                            gxc#compile-syntax-local-value
                            _%id288376%_
                            false))))
                    (if _%super288378%_
                        (gxc#optimizer-lookup-class-name
                         (gxc#optimizer-admit-type
                          _%where287654%_
                          _%super288378%_))
                        (let ()
                          (##fast-call gxc#identifier-symbol _%id288376%_))))))
               (_%intern-class287658%_
                (lambda (_%id288299%_ _%descriptor288300%_ _%make288301%_)
                  (let ((_%name288303%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%descriptor288300%_)))
                        (_%info288304%_
                         (let ()
                           (declare (not safe))
                           (gxc#current-compile-optimizer-info))))
                    (let ((_%klass288348%_
                           (let ((_%$e288306%_
                                  (gxc#optimizer-lookup-class _%name288303%_)))
                             (if _%$e288306%_
                                 _%$e288306%_
                                 (let ((_%klass288346%_
                                        (let ((_%$e288343%_
                                               (let* ((_%h288317%_
                                                       (##structure-ref
                                                        _%info288304%_
                                                        '5
                                                        gxc#optimizer-info::t
                                                        '#f))
                                                      (_%key288320%_
                                                       _%id288299%_)
                                                      (_%key288341%_
                                                       (let ((_%owner288333%_
                                                              _%h288317%_)
                                                             (_%candidate288335%_
                                                              _%key288320%_))
                                                         _%candidate288335%_)))
                                                 (##fast-call
                                                  __hash-get
                                                  _%h288317%_
                                                  _%key288341%_))))
                                          (if _%$e288343%_
                                              _%$e288343%_
                                              (_%make288301%_)))))
                                   (gxc#optimizer-declare-class!
                                    _%name288303%_
                                    _%klass288346%_)
                                   _%klass288346%_)))))
                      (let ((_%$%_288349288351%_
                             (not (##structure-ref
                                   _%klass288348%_
                                   '12
                                   gxc#!class::t
                                   '#f))))
                        (if _%$%_288349288351%_
                            (let* ((_%_288353%_ _%$%_288349288351%_)
                                   (_%$%binding288354288356%_
                                    (let ()
                                      (##fast-call
                                       gxc#compile-resolve-identifier
                                       _%descriptor288300%_))))
                              (if _%$%binding288354288356%_
                                  (let* ((_%binding288362%_
                                          _%$%binding288354288356%_)
                                         (_%$%properties288364288366%_
                                          (##unchecked-structure-ref
                                           _%binding288362%_
                                           '4
                                           '#f
                                           '#f)))
                                    (if _%$%properties288364288366%_
                                        (let* ((_%properties288368%_
                                                _%$%properties288364288366%_)
                                               (_%$%application288369288371%_
                                                (let ()
                                                  (##fast-call
                                                   pgetq__0
                                                   'template-type:
                                                   _%properties288368%_))))
                                          (if _%$%application288369288371%_
                                              (let ((_%application288373%_
                                                     _%$%application288369288371%_))
                                                (##structure-set!
                                                 _%klass288348%_
                                                 (gxc#optimizer-admit-type
                                                  _%where287654%_
                                                  _%application288373%_)
                                                 '12
                                                 gxc#!class::t
                                                 '#f))
                                              '#f))
                                        '#f))
                                  '#f))
                            '#f))
                      _%klass288348%_)))))
        (let* ((_%$%g287659287764%_
                (let ((__method296813
                       (let ()
                         (##fast-call method-ref _%meta287655%_ ':type))))
                  (if __method296813
                      (let ()
                        (declare (not safe))
                        (__method296813 _%meta287655%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (error '"Missing method" _%meta287655%_ ':type))
                        '#!void))))
               (_%$%E287672287768%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%g287659287764%_
                           '(['application name runtime . args])
                           '(['rigid])
                           '(['forall parameters signature])
                           '(['class
                              id
                              descriptor
                              supers
                              slots
                              constructor
                              struct?
                              final?
                              system?
                              metaclass])
                           '(['interface id wrapper descriptor base methods])
                           '([(and kind
                                   (? (cut memq <> '(union nullable values))))
                              .
                              members])
                           '(['predicate klass])
                           '(['instance-predicate klass])
                           '(['interface-satisfiability-predicate klass])
                           '(['accessor klass slot checked?])
                           '(['mutator klass slot checked? contract?])
                           '(decl)))
                  '#!void)))
          (let ((_%$%K287756288275%_
                 (lambda (_%args288267%_ _%runtime288268%_ _%name288269%_)
                   (gxc#admit-type-operation-rules!
                    _%name288269%_
                    _%meta287655%_)
                   (gxc#optimizer-resolve-type-expression
                    _%where287654%_
                    (cons 'application
                          (cons _%name288269%_
                                (cons (gxc#optimizer-meta-type-expression
                                       _%where287654%_
                                       _%runtime288268%_)
                                      (map (lambda (_%$%g288270288272%_)
                                             (gxc#optimizer-meta-type-expression
                                              _%where287654%_
                                              _%$%g288270288272%_))
                                           _%args288267%_)))))))
                (_%$%K287753288256%_
                 (lambda ()
                   (let* ((_%parameters288165%_
                           (##structure-ref
                            (let ()
                              (declare (not safe))
                              (gxc#current-compile-optimizer-info))
                            '6
                            gxc#optimizer-info::t
                            '#f))
                          (_%$e288204%_
                           (let* ((_%h288178%_ _%parameters288165%_)
                                  (_%key288181%_ _%meta287655%_)
                                  (_%key288202%_
                                   (let ((_%owner288194%_ _%h288178%_)
                                         (_%candidate288196%_ _%key288181%_))
                                     _%candidate288196%_)))
                             (##fast-call
                              __hash-get
                              _%h288178%_
                              _%key288202%_))))
                     (if _%$e288204%_
                         _%$e288204%_
                         (let ((_%type288207%_
                                (##structure
                                 gxc#!parameter::t
                                 (##gensym 'parameter))))
                           (let* ((_%h288216%_ _%parameters288165%_)
                                  (_%key288219%_ _%meta287655%_)
                                  (_%value288222%_ _%type288207%_)
                                  (_%key288244%_
                                   (let ((_%owner288236%_ _%h288216%_)
                                         (_%candidate288238%_ _%key288219%_))
                                     _%candidate288238%_))
                                  (_%value288254%_
                                   (let ((_%owner288246%_ _%h288216%_)
                                         (_%candidate288248%_ _%value288222%_))
                                     _%candidate288248%_)))
                             (##fast-call
                              __hash-put!
                              _%h288216%_
                              _%key288244%_
                              _%value288254%_))
                           _%type288207%_)))))
                (_%$%K287746288138%_
                 (lambda (_%signature288135%_ _%parameters288136%_)
                   (gxc#read-quantified-type
                    _%where287654%_
                    (gxc#quantified-signature-expression
                     _%where287654%_
                     _%parameters288136%_
                     _%signature288135%_
                     '()))))
                (_%$%K287725288060%_
                 (lambda (_%metaclass288049%_
                          _%system?288050%_
                          _%final?288051%_
                          _%struct?288052%_
                          _%constructor288053%_
                          _%slots288054%_
                          _%supers288055%_
                          _%descriptor288056%_
                          _%id288057%_)
                   (let ((__tmp296984
                          (lambda ()
                            (let ((__obj296814
                                   (##structure
                                    gxc#!class::t
                                    '#f
                                    '#f
                                    '#f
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
                              (gxc#!class:::init!__0
                               __obj296814
                               _%id288057%_
                               (map _%super-descriptor287657%_
                                    _%supers288055%_)
                               _%slots288054%_
                               _%constructor288053%_
                               _%struct?288052%_
                               _%final?288051%_
                               _%system?288050%_
                               (if _%metaclass288049%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%metaclass288049%_))
                                   '#f))
                              __obj296814))))
                     (declare (not safe))
                     (_%intern-class287658%_
                      _%id288057%_
                      _%descriptor288056%_
                      __tmp296984))))
                (_%$%K287712288002%_
                 (lambda (_%methods287979%_
                          _%base287980%_
                          _%descriptor287981%_
                          _%wrapper287982%_
                          _%id287983%_)
                   (let ((_%name287985%_
                          (let ()
                            (##fast-call
                             gxc#identifier-symbol
                             _%descriptor287981%_))))
                     (if (##structure-instance-of?
                          (gxc#optimizer-lookup-type _%name287985%_)
                          'gxc#!interface::t)
                         '#!void
                         (gxc#optimizer-declare-type!__0
                          _%name287985%_
                          (##structure
                           gxc#!interface::t
                           (let ()
                             (##fast-call
                              gxc#identifier-symbol
                              _%wrapper287982%_))
                           _%methods287979%_)))
                     (let ((_%klass287988%_
                            (let ((__tmp296985
                                   (lambda ()
                                     (let ((__obj296815
                                            (##structure
                                             gxc#!class::t
                                             '#f
                                             '#f
                                             '#f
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
                                       (gxc#!class:::init!__0
                                        __obj296815
                                        _%id287983%_
                                        (cons (let ()
                                                (##fast-call
                                                 gxc#identifier-symbol
                                                 _%base287980%_))
                                              '())
                                        _%methods287979%_
                                        '#f
                                        '#t
                                        '#t
                                        '#f
                                        '#f)
                                       __obj296815))))
                              (declare (not safe))
                              (_%intern-class287658%_
                               _%id287983%_
                               _%wrapper287982%_
                               __tmp296985))))
                       (let ((_%binding287990%_
                              (let ()
                                (##fast-call
                                 gxc#compile-resolve-identifier
                                 _%descriptor287981%_))))
                         (if (and (##structure-instance-of?
                                   _%binding287990%_
                                   'gx#module-binding::t)
                                  (not (##unchecked-structure-ref
                                        _%binding287990%_
                                        '7
                                        '#f
                                        '#f)))
                             (##structure-set!
                              _%klass287988%_
                              _%name287985%_
                              '13
                              gxc#!class::t
                              '#f)
                             '#!void))
                       _%klass287988%_))))
                (_%$%K287709287959%_
                 (lambda (_%members287952%_ _%kind287953%_)
                   (gxc#optimizer-resolve-type-expression
                    _%where287654%_
                    (cons _%kind287953%_
                          (map (lambda (_%$%g287954287956%_)
                                 (gxc#optimizer-meta-type-expression
                                  _%where287654%_
                                  _%$%g287954287956%_))
                               _%members287952%_)))))
                (_%$%K287704287933%_
                 (lambda (_%klass287931%_)
                   (let ((__obj296816 (##structure gxc#!predicate::t '#f '#f)))
                     (gxc#!predicate:::init!
                      __obj296816
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where287654%_
                        _%klass287931%_)))
                     __obj296816)))
                (_%$%K287699287912%_
                 (lambda (_%klass287910%_)
                   (let ((__obj296817
                          (##structure gxc#!instance-predicate::t '#f '#f)))
                     (gxc#!instance-predicate:::init!
                      __obj296817
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where287654%_
                        _%klass287910%_)))
                     __obj296817)))
                (_%$%K287694287891%_
                 (lambda (_%klass287889%_)
                   (let ((__obj296818
                          (##structure
                           gxc#!interface-satisfiability-predicate::t
                           '#f
                           '#f)))
                     (gxc#!interface-satisfiability-predicate:::init!
                      __obj296818
                      (gxc#optimizer-lookup-class-name
                       (gxc#optimizer-admit-type
                        _%where287654%_
                        _%klass287889%_)))
                     __obj296818)))
                (_%$%K287685287856%_
                 (lambda (_%checked?287830%_ _%slot287831%_ _%klass287832%_)
                   (let ((_%accessor287834%_
                          (let ((__obj296819
                                 (##structure
                                  gxc#!accessor::t
                                  '#f
                                  '#f
                                  '#f
                                  '#f)))
                            (gxc#!accessor:::init!
                             __obj296819
                             (gxc#optimizer-lookup-class-name
                              (gxc#optimizer-admit-type
                               _%where287654%_
                               _%klass287832%_))
                             _%slot287831%_
                             _%checked?287830%_)
                            __obj296819)))
                     (let ((_%$%results287844287846%_
                            (let ()
                              (##fast-call
                               method-ref
                               _%meta287655%_
                               ':declared-results))))
                       (if _%$%results287844287846%_
                           (let* ((_%results287848%_ _%$%results287844287846%_)
                                  (_%$%types287849287851%_
                                   (let ()
                                     (declare (not safe))
                                     (_%results287848%_ _%meta287655%_))))
                             (if _%$%types287849287851%_
                                 (let ((_%types287853%_
                                        _%$%types287849287851%_))
                                   (##direct-structure-set!
                                    (##unchecked-structure-ref
                                     _%accessor287834%_
                                     '2
                                     '#f
                                     '#f)
                                    (gxc#optimizer-meta-type-expression
                                     _%where287654%_
                                     (car _%types287853%_))
                                    '1
                                    gxc#!signature::t
                                    '#f))
                                 '#f))
                           '#f))
                     _%accessor287834%_)))
                (_%$%K287674287790%_
                 (lambda (_%contract?287783%_
                          _%checked?287784%_
                          _%slot287785%_
                          _%klass287786%_)
                   (let ((_%name287788%_
                          (gxc#optimizer-lookup-class-name
                           (gxc#optimizer-admit-type
                            _%where287654%_
                            _%klass287786%_))))
                     (if _%contract?287783%_
                         (let ((__obj296822
                                (##structure
                                 gxc#!lambda::t
                                 '#f
                                 '#f
                                 '#f
                                 '#f
                                 '#f
                                 '#f)))
                           (gxc#!lambda:::init!__%
                            '#f
                            (let ((__obj296821
                                   (##structure
                                    gxc#!signature::t
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f
                                    '#f)))
                              (##unchecked-structure-set!
                               __obj296821
                               'void::t
                               '1
                               '#f
                               '#f)
                              (##unchecked-structure-set!
                               __obj296821
                               (cons _%name287788%_ (cons 't::t '()))
                               '3
                               '#f
                               '#f)
                              __obj296821)
                            __obj296822
                            '2
                            '#f)
                           __obj296822)
                         (let ((__obj296820
                                (##structure gxc#!mutator::t '#f '#f '#f '#f)))
                           (gxc#!mutator:::init!
                            __obj296820
                            _%name287788%_
                            _%slot287785%_
                            _%checked?287784%_)
                           __obj296820)))))
                (_%$%K287673287774%_
                 (lambda (_%decl287772%_)
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Unsupported type declaration"
                      _%where287654%_
                      _%decl287772%_)))))
            (if (pair? _%$%g287659287764%_)
                (let ((_%$%tl287758288280%_ (##cdr _%$%g287659287764%_))
                      (_%$%hd287757288278%_ (##car _%$%g287659287764%_)))
                  (if (##eq? _%$%hd287757288278%_ 'application)
                      (if (pair? _%$%tl287758288280%_)
                          (let ((_%$%tl287760288285%_
                                 (##cdr _%$%tl287758288280%_))
                                (_%$%hd287759288283%_
                                 (##car _%$%tl287758288280%_)))
                            (if (pair? _%$%tl287760288285%_)
                                (let ((_%$%tl287762288292%_
                                       (##cdr _%$%tl287760288285%_))
                                      (_%$%hd287761288290%_
                                       (##car _%$%tl287760288285%_)))
                                  (let ((_%name288288%_ _%$%hd287759288283%_)
                                        (_%runtime288295%_
                                         _%$%hd287761288290%_)
                                        (_%args288297%_ _%$%tl287762288292%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K287756288275%_
                                       _%args288297%_
                                       _%runtime288295%_
                                       _%name288288%_))))
                                (if (memq _%$%hd287757288278%_
                                          '(union nullable values))
                                    (let ((_%kind287967%_ _%$%hd287757288278%_)
                                          (_%members287973%_
                                           _%$%tl287758288280%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K287709287959%_
                                         _%members287973%_
                                         _%kind287967%_)))
                                    (let ((_%decl287777%_ _%$%g287659287764%_))
                                      (declare (not safe))
                                      (_%$%K287673287774%_ _%decl287777%_)))))
                          (if (memq _%$%hd287757288278%_
                                    '(union nullable values))
                              (let ((_%kind287967%_ _%$%hd287757288278%_)
                                    (_%members287973%_ _%$%tl287758288280%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K287709287959%_
                                   _%members287973%_
                                   _%kind287967%_)))
                              (let ((_%decl287777%_ _%$%g287659287764%_))
                                (declare (not safe))
                                (_%$%K287673287774%_ _%decl287777%_))))
                      (if (##eq? _%$%hd287757288278%_ 'rigid)
                          (if (null? _%$%tl287758288280%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K287753288256%_))
                              (if (memq _%$%hd287757288278%_
                                        '(union nullable values))
                                  (let ((_%kind287967%_ _%$%hd287757288278%_)
                                        (_%members287973%_
                                         _%$%tl287758288280%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K287709287959%_
                                       _%members287973%_
                                       _%kind287967%_)))
                                  (let ((_%decl287777%_ _%$%g287659287764%_))
                                    (declare (not safe))
                                    (_%$%K287673287774%_ _%decl287777%_))))
                          (if (##eq? _%$%hd287757288278%_ 'forall)
                              (if (pair? _%$%tl287758288280%_)
                                  (let ((_%$%tl287750288148%_
                                         (##cdr _%$%tl287758288280%_))
                                        (_%$%hd287749288146%_
                                         (##car _%$%tl287758288280%_)))
                                    (if (pair? _%$%tl287750288148%_)
                                        (let ((_%$%tl287752288155%_
                                               (##cdr _%$%tl287750288148%_))
                                              (_%$%hd287751288153%_
                                               (##car _%$%tl287750288148%_)))
                                          (if (null? _%$%tl287752288155%_)
                                              (let ((_%parameters288151%_
                                                     _%$%hd287749288146%_)
                                                    (_%signature288158%_
                                                     _%$%hd287751288153%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K287746288138%_
                                                   _%signature288158%_
                                                   _%parameters288151%_)))
                                              (if (memq _%$%hd287757288278%_
                                                        '(union nullable
                                                                values))
                                                  (let ((_%kind287967%_
                                                         _%$%hd287757288278%_)
                                                        (_%members287973%_
                                                         _%$%tl287758288280%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K287709287959%_
                                                       _%members287973%_
                                                       _%kind287967%_)))
                                                  (let ((_%decl287777%_
                                                         _%$%g287659287764%_))
                                                    (declare (not safe))
                                                    (_%$%K287673287774%_
                                                     _%decl287777%_)))))
                                        (if (memq _%$%hd287757288278%_
                                                  '(union nullable values))
                                            (let ((_%kind287967%_
                                                   _%$%hd287757288278%_)
                                                  (_%members287973%_
                                                   _%$%tl287758288280%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K287709287959%_
                                                 _%members287973%_
                                                 _%kind287967%_)))
                                            (let ((_%decl287777%_
                                                   _%$%g287659287764%_))
                                              (declare (not safe))
                                              (_%$%K287673287774%_
                                               _%decl287777%_)))))
                                  (if (memq _%$%hd287757288278%_
                                            '(union nullable values))
                                      (let ((_%kind287967%_
                                             _%$%hd287757288278%_)
                                            (_%members287973%_
                                             _%$%tl287758288280%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K287709287959%_
                                           _%members287973%_
                                           _%kind287967%_)))
                                      (let ((_%decl287777%_
                                             _%$%g287659287764%_))
                                        (declare (not safe))
                                        (_%$%K287673287774%_ _%decl287777%_))))
                              (if (##eq? _%$%hd287757288278%_ 'class)
                                  (if (pair? _%$%tl287758288280%_)
                                      (let ((_%$%tl287729288070%_
                                             (##cdr _%$%tl287758288280%_))
                                            (_%$%hd287728288068%_
                                             (##car _%$%tl287758288280%_)))
                                        (if (pair? _%$%tl287729288070%_)
                                            (let ((_%$%tl287731288077%_
                                                   (##cdr _%$%tl287729288070%_))
                                                  (_%$%hd287730288075%_
                                                   (##car _%$%tl287729288070%_)))
                                              (if (pair? _%$%tl287731288077%_)
                                                  (let ((_%$%tl287733288084%_
                                                         (##cdr _%$%tl287731288077%_))
                                                        (_%$%hd287732288082%_
                                                         (##car _%$%tl287731288077%_)))
                                                    (if (pair? _%$%tl287733288084%_)
                                                        (let ((_%$%tl287735288091%_
                                                               (##cdr _%$%tl287733288084%_))
                                                              (_%$%hd287734288089%_
                                                               (##car _%$%tl287733288084%_)))
                                                          (if (pair? _%$%tl287735288091%_)
                                                              (let ((_%$%tl287737288098%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl287735288091%_))
                            (_%$%hd287736288096%_
                             (##car _%$%tl287735288091%_)))
                        (if (pair? _%$%tl287737288098%_)
                            (let ((_%$%tl287739288105%_
                                   (##cdr _%$%tl287737288098%_))
                                  (_%$%hd287738288103%_
                                   (##car _%$%tl287737288098%_)))
                              (if (pair? _%$%tl287739288105%_)
                                  (let ((_%$%tl287741288112%_
                                         (##cdr _%$%tl287739288105%_))
                                        (_%$%hd287740288110%_
                                         (##car _%$%tl287739288105%_)))
                                    (if (pair? _%$%tl287741288112%_)
                                        (let ((_%$%tl287743288119%_
                                               (##cdr _%$%tl287741288112%_))
                                              (_%$%hd287742288117%_
                                               (##car _%$%tl287741288112%_)))
                                          (if (pair? _%$%tl287743288119%_)
                                              (let ((_%$%tl287745288126%_
                                                     (##cdr _%$%tl287743288119%_))
                                                    (_%$%hd287744288124%_
                                                     (##car _%$%tl287743288119%_)))
                                                (if (null? _%$%tl287745288126%_)
                                                    (let ((_%id288073%_
                                                           _%$%hd287728288068%_)
                                                          (_%descriptor288080%_
                                                           _%$%hd287730288075%_)
                                                          (_%supers288087%_
                                                           _%$%hd287732288082%_)
                                                          (_%slots288094%_
                                                           _%$%hd287734288089%_)
                                                          (_%constructor288101%_
                                                           _%$%hd287736288096%_)
                                                          (_%struct?288108%_
                                                           _%$%hd287738288103%_)
                                                          (_%final?288115%_
                                                           _%$%hd287740288110%_)
                                                          (_%system?288122%_
                                                           _%$%hd287742288117%_)
                                                          (_%metaclass288129%_
                                                           _%$%hd287744288124%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K287725288060%_
                                                         _%metaclass288129%_
                                                         _%system?288122%_
                                                         _%final?288115%_
                                                         _%struct?288108%_
                                                         _%constructor288101%_
                                                         _%slots288094%_
                                                         _%supers288087%_
                                                         _%descriptor288080%_
                                                         _%id288073%_)))
                                                    (if (memq _%$%hd287757288278%_
                                                              '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              values))
                (let ((_%kind287967%_ _%$%hd287757288278%_)
                      (_%members287973%_ _%$%tl287758288280%_))
                  (let ()
                    (declare (not safe))
                    (_%$%K287709287959%_ _%members287973%_ _%kind287967%_)))
                (let ((_%decl287777%_ _%$%g287659287764%_))
                  (declare (not safe))
                  (_%$%K287673287774%_ _%decl287777%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (memq _%$%hd287757288278%_
                                                        '(union nullable
                                                                values))
                                                  (let ((_%kind287967%_
                                                         _%$%hd287757288278%_)
                                                        (_%members287973%_
                                                         _%$%tl287758288280%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K287709287959%_
                                                       _%members287973%_
                                                       _%kind287967%_)))
                                                  (let ((_%decl287777%_
                                                         _%$%g287659287764%_))
                                                    (declare (not safe))
                                                    (_%$%K287673287774%_
                                                     _%decl287777%_)))))
                                        (if (memq _%$%hd287757288278%_
                                                  '(union nullable values))
                                            (let ((_%kind287967%_
                                                   _%$%hd287757288278%_)
                                                  (_%members287973%_
                                                   _%$%tl287758288280%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K287709287959%_
                                                 _%members287973%_
                                                 _%kind287967%_)))
                                            (let ((_%decl287777%_
                                                   _%$%g287659287764%_))
                                              (declare (not safe))
                                              (_%$%K287673287774%_
                                               _%decl287777%_)))))
                                  (if (memq _%$%hd287757288278%_
                                            '(union nullable values))
                                      (let ((_%kind287967%_
                                             _%$%hd287757288278%_)
                                            (_%members287973%_
                                             _%$%tl287758288280%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K287709287959%_
                                           _%members287973%_
                                           _%kind287967%_)))
                                      (let ((_%decl287777%_
                                             _%$%g287659287764%_))
                                        (declare (not safe))
                                        (_%$%K287673287774%_
                                         _%decl287777%_)))))
                            (if (memq _%$%hd287757288278%_
                                      '(union nullable values))
                                (let ((_%kind287967%_ _%$%hd287757288278%_)
                                      (_%members287973%_ _%$%tl287758288280%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K287709287959%_
                                     _%members287973%_
                                     _%kind287967%_)))
                                (let ((_%decl287777%_ _%$%g287659287764%_))
                                  (declare (not safe))
                                  (_%$%K287673287774%_ _%decl287777%_)))))
                      (if (memq _%$%hd287757288278%_ '(union nullable values))
                          (let ((_%kind287967%_ _%$%hd287757288278%_)
                                (_%members287973%_ _%$%tl287758288280%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K287709287959%_
                               _%members287973%_
                               _%kind287967%_)))
                          (let ((_%decl287777%_ _%$%g287659287764%_))
                            (declare (not safe))
                            (_%$%K287673287774%_ _%decl287777%_)))))
                (if (memq _%$%hd287757288278%_ '(union nullable values))
                    (let ((_%kind287967%_ _%$%hd287757288278%_)
                          (_%members287973%_ _%$%tl287758288280%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K287709287959%_
                         _%members287973%_
                         _%kind287967%_)))
                    (let ((_%decl287777%_ _%$%g287659287764%_))
                      (declare (not safe))
                      (_%$%K287673287774%_ _%decl287777%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd287757288278%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%kind287967%_ _%$%hd287757288278%_)
                    (_%members287973%_ _%$%tl287758288280%_))
                (let ()
                  (declare (not safe))
                  (_%$%K287709287959%_ _%members287973%_ _%kind287967%_)))
              (let ((_%decl287777%_ _%$%g287659287764%_))
                (declare (not safe))
                (_%$%K287673287774%_ _%decl287777%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (memq _%$%hd287757288278%_
                                                      '(union nullable values))
                                                (let ((_%kind287967%_
                                                       _%$%hd287757288278%_)
                                                      (_%members287973%_
                                                       _%$%tl287758288280%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K287709287959%_
                                                     _%members287973%_
                                                     _%kind287967%_)))
                                                (let ((_%decl287777%_
                                                       _%$%g287659287764%_))
                                                  (declare (not safe))
                                                  (_%$%K287673287774%_
                                                   _%decl287777%_)))))
                                      (if (memq _%$%hd287757288278%_
                                                '(union nullable values))
                                          (let ((_%kind287967%_
                                                 _%$%hd287757288278%_)
                                                (_%members287973%_
                                                 _%$%tl287758288280%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K287709287959%_
                                               _%members287973%_
                                               _%kind287967%_)))
                                          (let ((_%decl287777%_
                                                 _%$%g287659287764%_))
                                            (declare (not safe))
                                            (_%$%K287673287774%_
                                             _%decl287777%_))))
                                  (if (##eq? _%$%hd287757288278%_ 'interface)
                                      (if (pair? _%$%tl287758288280%_)
                                          (let ((_%$%tl287716288012%_
                                                 (##cdr _%$%tl287758288280%_))
                                                (_%$%hd287715288010%_
                                                 (##car _%$%tl287758288280%_)))
                                            (if (pair? _%$%tl287716288012%_)
                                                (let ((_%$%tl287718288019%_
                                                       (##cdr _%$%tl287716288012%_))
                                                      (_%$%hd287717288017%_
                                                       (##car _%$%tl287716288012%_)))
                                                  (if (pair? _%$%tl287718288019%_)
                                                      (let ((_%$%tl287720288026%_
                                                             (##cdr _%$%tl287718288019%_))
                                                            (_%$%hd287719288024%_
                                                             (##car _%$%tl287718288019%_)))
                                                        (if (pair? _%$%tl287720288026%_)
                                                            (let ((_%$%tl287722288033%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl287720288026%_))
                          (_%$%hd287721288031%_ (##car _%$%tl287720288026%_)))
                      (if (pair? _%$%tl287722288033%_)
                          (let ((_%$%tl287724288040%_
                                 (##cdr _%$%tl287722288033%_))
                                (_%$%hd287723288038%_
                                 (##car _%$%tl287722288033%_)))
                            (if (null? _%$%tl287724288040%_)
                                (let ((_%id288015%_ _%$%hd287715288010%_)
                                      (_%wrapper288022%_ _%$%hd287717288017%_)
                                      (_%descriptor288029%_
                                       _%$%hd287719288024%_)
                                      (_%base288036%_ _%$%hd287721288031%_)
                                      (_%methods288043%_ _%$%hd287723288038%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K287712288002%_
                                     _%methods288043%_
                                     _%base288036%_
                                     _%descriptor288029%_
                                     _%wrapper288022%_
                                     _%id288015%_)))
                                (if (memq _%$%hd287757288278%_
                                          '(union nullable values))
                                    (let ((_%kind287967%_ _%$%hd287757288278%_)
                                          (_%members287973%_
                                           _%$%tl287758288280%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K287709287959%_
                                         _%members287973%_
                                         _%kind287967%_)))
                                    (let ((_%decl287777%_ _%$%g287659287764%_))
                                      (declare (not safe))
                                      (_%$%K287673287774%_ _%decl287777%_)))))
                          (if (memq _%$%hd287757288278%_
                                    '(union nullable values))
                              (let ((_%kind287967%_ _%$%hd287757288278%_)
                                    (_%members287973%_ _%$%tl287758288280%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K287709287959%_
                                   _%members287973%_
                                   _%kind287967%_)))
                              (let ((_%decl287777%_ _%$%g287659287764%_))
                                (declare (not safe))
                                (_%$%K287673287774%_ _%decl287777%_)))))
                    (if (memq _%$%hd287757288278%_ '(union nullable values))
                        (let ((_%kind287967%_ _%$%hd287757288278%_)
                              (_%members287973%_ _%$%tl287758288280%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K287709287959%_
                             _%members287973%_
                             _%kind287967%_)))
                        (let ((_%decl287777%_ _%$%g287659287764%_))
                          (declare (not safe))
                          (_%$%K287673287774%_ _%decl287777%_)))))
              (if (memq _%$%hd287757288278%_ '(union nullable values))
                  (let ((_%kind287967%_ _%$%hd287757288278%_)
                        (_%members287973%_ _%$%tl287758288280%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K287709287959%_ _%members287973%_ _%kind287967%_)))
                  (let ((_%decl287777%_ _%$%g287659287764%_))
                    (declare (not safe))
                    (_%$%K287673287774%_ _%decl287777%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (memq _%$%hd287757288278%_
                                                          '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          values))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%kind287967%_
                                                           _%$%hd287757288278%_)
                                                          (_%members287973%_
                                                           _%$%tl287758288280%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%K287709287959%_
                                                         _%members287973%_
                                                         _%kind287967%_)))
                                                    (let ((_%decl287777%_
                                                           _%$%g287659287764%_))
                                                      (declare (not safe))
                                                      (_%$%K287673287774%_
                                                       _%decl287777%_)))))
                                          (if (memq _%$%hd287757288278%_
                                                    '(union nullable values))
                                              (let ((_%kind287967%_
                                                     _%$%hd287757288278%_)
                                                    (_%members287973%_
                                                     _%$%tl287758288280%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%K287709287959%_
                                                   _%members287973%_
                                                   _%kind287967%_)))
                                              (let ((_%decl287777%_
                                                     _%$%g287659287764%_))
                                                (declare (not safe))
                                                (_%$%K287673287774%_
                                                 _%decl287777%_))))
                                      (if (memq _%$%hd287757288278%_
                                                '(union nullable values))
                                          (let ((_%kind287967%_
                                                 _%$%hd287757288278%_)
                                                (_%members287973%_
                                                 _%$%tl287758288280%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K287709287959%_
                                               _%members287973%_
                                               _%kind287967%_)))
                                          (if (##eq? _%$%hd287757288278%_
                                                     'predicate)
                                              (if (pair? _%$%tl287758288280%_)
                                                  (let ((_%$%tl287708287943%_
                                                         (##cdr _%$%tl287758288280%_))
                                                        (_%$%hd287707287941%_
                                                         (##car _%$%tl287758288280%_)))
                                                    (if (null? _%$%tl287708287943%_)
                                                        (let ((_%klass287946%_
                                                               _%$%hd287707287941%_))
                                                          (declare (not safe))
                                                          (_%$%K287704287933%_
                                                           _%klass287946%_))
                                                        (let ((_%decl287777%_
                                                               _%$%g287659287764%_))
                                                          (declare (not safe))
                                                          (_%$%K287673287774%_
                                                           _%decl287777%_))))
                                                  (let ((_%decl287777%_
                                                         _%$%g287659287764%_))
                                                    (declare (not safe))
                                                    (_%$%K287673287774%_
                                                     _%decl287777%_)))
                                              (if (##eq? _%$%hd287757288278%_
                                                         'instance-predicate)
                                                  (if (pair? _%$%tl287758288280%_)
                                                      (let ((_%$%tl287703287922%_
                                                             (##cdr _%$%tl287758288280%_))
                                                            (_%$%hd287702287920%_
                                                             (##car _%$%tl287758288280%_)))
                                                        (if (null? _%$%tl287703287922%_)
                                                            (let ((_%klass287925%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%hd287702287920%_))
                      (declare (not safe))
                      (_%$%K287699287912%_ _%klass287925%_))
                    (let ((_%decl287777%_ _%$%g287659287764%_))
                      (declare (not safe))
                      (_%$%K287673287774%_ _%decl287777%_))))
              (let ((_%decl287777%_ _%$%g287659287764%_))
                (declare (not safe))
                (_%$%K287673287774%_ _%decl287777%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (##eq? _%$%hd287757288278%_
                                                             'interface-satisfiability-predicate)
                                                      (if (pair? _%$%tl287758288280%_)
                                                          (let ((_%$%tl287698287901%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl287758288280%_))
                        (_%$%hd287697287899%_ (##car _%$%tl287758288280%_)))
                    (if (null? _%$%tl287698287901%_)
                        (let ((_%klass287904%_ _%$%hd287697287899%_))
                          (declare (not safe))
                          (_%$%K287694287891%_ _%klass287904%_))
                        (let ((_%decl287777%_ _%$%g287659287764%_))
                          (declare (not safe))
                          (_%$%K287673287774%_ _%decl287777%_))))
                  (let ((_%decl287777%_ _%$%g287659287764%_))
                    (declare (not safe))
                    (_%$%K287673287774%_ _%decl287777%_)))
              (if (##eq? _%$%hd287757288278%_ 'accessor)
                  (if (pair? _%$%tl287758288280%_)
                      (let ((_%$%tl287689287866%_ (##cdr _%$%tl287758288280%_))
                            (_%$%hd287688287864%_
                             (##car _%$%tl287758288280%_)))
                        (if (pair? _%$%tl287689287866%_)
                            (let ((_%$%tl287691287873%_
                                   (##cdr _%$%tl287689287866%_))
                                  (_%$%hd287690287871%_
                                   (##car _%$%tl287689287866%_)))
                              (if (pair? _%$%tl287691287873%_)
                                  (let ((_%$%tl287693287880%_
                                         (##cdr _%$%tl287691287873%_))
                                        (_%$%hd287692287878%_
                                         (##car _%$%tl287691287873%_)))
                                    (if (null? _%$%tl287693287880%_)
                                        (let ((_%klass287869%_
                                               _%$%hd287688287864%_)
                                              (_%slot287876%_
                                               _%$%hd287690287871%_)
                                              (_%checked?287883%_
                                               _%$%hd287692287878%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K287685287856%_
                                             _%checked?287883%_
                                             _%slot287876%_
                                             _%klass287869%_)))
                                        (let ((_%decl287777%_
                                               _%$%g287659287764%_))
                                          (declare (not safe))
                                          (_%$%K287673287774%_
                                           _%decl287777%_))))
                                  (let ((_%decl287777%_ _%$%g287659287764%_))
                                    (declare (not safe))
                                    (_%$%K287673287774%_ _%decl287777%_))))
                            (let ((_%decl287777%_ _%$%g287659287764%_))
                              (declare (not safe))
                              (_%$%K287673287774%_ _%decl287777%_))))
                      (let ((_%decl287777%_ _%$%g287659287764%_))
                        (declare (not safe))
                        (_%$%K287673287774%_ _%decl287777%_)))
                  (if (##eq? _%$%hd287757288278%_ 'mutator)
                      (if (pair? _%$%tl287758288280%_)
                          (let ((_%$%tl287678287800%_
                                 (##cdr _%$%tl287758288280%_))
                                (_%$%hd287677287798%_
                                 (##car _%$%tl287758288280%_)))
                            (if (pair? _%$%tl287678287800%_)
                                (let ((_%$%tl287680287807%_
                                       (##cdr _%$%tl287678287800%_))
                                      (_%$%hd287679287805%_
                                       (##car _%$%tl287678287800%_)))
                                  (if (pair? _%$%tl287680287807%_)
                                      (let ((_%$%tl287682287814%_
                                             (##cdr _%$%tl287680287807%_))
                                            (_%$%hd287681287812%_
                                             (##car _%$%tl287680287807%_)))
                                        (if (pair? _%$%tl287682287814%_)
                                            (let ((_%$%tl287684287821%_
                                                   (##cdr _%$%tl287682287814%_))
                                                  (_%$%hd287683287819%_
                                                   (##car _%$%tl287682287814%_)))
                                              (if (null? _%$%tl287684287821%_)
                                                  (let ((_%klass287803%_
                                                         _%$%hd287677287798%_)
                                                        (_%slot287810%_
                                                         _%$%hd287679287805%_)
                                                        (_%checked?287817%_
                                                         _%$%hd287681287812%_)
                                                        (_%contract?287824%_
                                                         _%$%hd287683287819%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K287674287790%_
                                                       _%contract?287824%_
                                                       _%checked?287817%_
                                                       _%slot287810%_
                                                       _%klass287803%_)))
                                                  (let ((_%decl287777%_
                                                         _%$%g287659287764%_))
                                                    (declare (not safe))
                                                    (_%$%K287673287774%_
                                                     _%decl287777%_))))
                                            (let ((_%decl287777%_
                                                   _%$%g287659287764%_))
                                              (declare (not safe))
                                              (_%$%K287673287774%_
                                               _%decl287777%_))))
                                      (let ((_%decl287777%_
                                             _%$%g287659287764%_))
                                        (declare (not safe))
                                        (_%$%K287673287774%_ _%decl287777%_))))
                                (let ((_%decl287777%_ _%$%g287659287764%_))
                                  (declare (not safe))
                                  (_%$%K287673287774%_ _%decl287777%_))))
                          (let ((_%decl287777%_ _%$%g287659287764%_))
                            (declare (not safe))
                            (_%$%K287673287774%_ _%decl287777%_)))
                      (let ((_%decl287777%_ _%$%g287659287764%_))
                        (declare (not safe))
                        (_%$%K287673287774%_ _%decl287777%_))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (let ((_%decl287777%_ _%$%g287659287764%_))
                  (declare (not safe))
                  (_%$%K287673287774%_ _%decl287777%_))))))))
  (define gxc#application-type
    (lambda (_%name287650%_ _%runtime287651%_ _%args287652%_)
      (if (and (pair? _%name287650%_)
               (eq? (##car _%name287650%_) 'flatten)
               (##structure-instance-of?
                (car _%args287652%_)
                'gxc#!application::t)
               (equal? _%name287650%_
                       (##structure-ref
                        (car _%args287652%_)
                        '2
                        gxc#!application::t
                        '#f)))
          (car _%args287652%_)
          (##structure
           gxc#!application::t
           'application
           _%name287650%_
           _%runtime287651%_
           _%args287652%_))))
  (define gxc#optimizer-resolve-type-expression
    (lambda (_%where287345%_ _%expr287346%_)
      (let* ((_%$%expr287347287401%_ _%expr287346%_)
             (_%$%else287360287409%_
              (lambda ()
                (gxc#optimizer-resolve-class _%where287345%_ _%expr287346%_))))
        (let ((_%$%K287393287626%_
               (lambda (_%args287618%_ _%runtime287619%_ _%name287620%_)
                 (gxc#application-type
                  _%name287620%_
                  (gxc#optimizer-resolve-type-expression
                   _%where287345%_
                   _%runtime287619%_)
                  (map (lambda (_%$%g287621287623%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where287345%_
                          _%$%g287621287623%_))
                       _%args287618%_))))
              (_%$%K287390287609%_
               (lambda ()
                 (gxc#read-quantified-type _%where287345%_ _%expr287346%_)))
              (_%$%K287389287601%_ (lambda () _%expr287346%_))
              (_%$%K287388287593%_ (lambda () _%expr287346%_))
              (_%$%K287385287574%_
               (lambda (_%arms287524%_ _%tag287525%_)
                 (let* ((_%id287527%_ 'procedure)
                        (_%signature287530%_ '#f)
                        (_%arms287537%_
                         (map (lambda (_%$%g287532287534%_)
                                (let ((_g296823_ gxc#make-!fn-arm)
                                      (_g296824_ _%$%g287532287534%_))
                                  (if (list? _g296824_)
                                      (##apply _g296823_ _g296824_)
                                      (apply _g296823_ _g296824_))))
                              _%arms287524%_))
                        (_%verified?287540%_ (eq? _%tag287525%_ 'verified-fn))
                        (_%signature287552%_ _%signature287530%_))
                   (gxc#__make-!fn
                    _%id287527%_
                    _%signature287552%_
                    _%arms287537%_
                    _%verified?287540%_))))
              (_%$%K287382287512%_
               (lambda ()
                 (let ((__obj296825 (##structure gxc#!abort::t '#f)))
                   (gxc#!abort:::init! __obj296825)
                   __obj296825)))
              (_%$%K287379287499%_ (lambda () gxc#unspecified-result))
              (_%$%K287374287483%_ (lambda () '#f))
              (_%$%K287371287468%_
               (lambda (_%components287462%_)
                 (gxc#values-type
                  (map (lambda (_%$%g287463287465%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where287345%_
                          _%$%g287463287465%_))
                       _%components287462%_))))
              (_%$%K287368287448%_
               (lambda (_%members287442%_)
                 (gxc#union-type
                  (map (lambda (_%$%g287443287445%_)
                         (gxc#optimizer-resolve-type-expression
                          _%where287345%_
                          _%$%g287443287445%_))
                       _%members287442%_))))
              (_%$%K287363287423%_
               (lambda (_%base287421%_)
                 (gxc#nullable-type
                  (gxc#optimizer-resolve-type-expression
                   _%where287345%_
                   _%base287421%_))))
              (_%$%K287362287414%_ (lambda () '#f)))
          (let* ((_%$%try-match287359287417%_
                  (lambda ()
                    (if (##eq? _%$%expr287347287401%_ '#f)
                        (let () (declare (not safe)) (_%$%K287362287414%_))
                        (let ()
                          (declare (not safe))
                          (_%$%else287360287409%_)))))
                 (_%__match296598296599%_
                  (lambda (_%$%hd287386287577%_ _%$%tl287387287579%_)
                    (if (##eq? _%$%hd287386287577%_ 'verified-fn)
                        (let ((_%tag287582%_ _%$%hd287386287577%_)
                              (_%arms287586%_ _%$%tl287387287579%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K287385287574%_
                             _%arms287586%_
                             _%tag287582%_)))
                        (if (##eq? _%$%hd287386287577%_ 'abort)
                            (if (null? _%$%tl287387287579%_)
                                (let ((__obj296826
                                       (##structure gxc#!abort::t '#f)))
                                  (gxc#!abort:::init! __obj296826)
                                  __obj296826)
                                (if (##eq? _%$%expr287347287401%_ '#f)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K287362287414%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else287360287409%_))))
                            (if (##eq? _%$%hd287386287577%_ 'unspecified)
                                (if (null? _%$%tl287387287579%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K287379287499%_))
                                    (if (##eq? _%$%expr287347287401%_ '#f)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K287362287414%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else287360287409%_))))
                                (if (##eq? _%$%hd287386287577%_ 'soft)
                                    (if (pair? _%$%tl287387287579%_)
                                        (let ((_%$%tl287378287491%_
                                               (##cdr _%$%tl287387287579%_)))
                                          (if (null? _%$%tl287378287491%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K287374287483%_))
                                              (if (##eq? _%$%expr287347287401%_
                                                         '#f)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K287362287414%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else287360287409%_)))))
                                        (if (##eq? _%$%expr287347287401%_ '#f)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K287362287414%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else287360287409%_))))
                                    (if (##eq? _%$%hd287386287577%_ 'values)
                                        (let ((_%components287476%_
                                               _%$%tl287387287579%_))
                                          (declare (not safe))
                                          (_%$%K287371287468%_
                                           _%components287476%_))
                                        (if (##eq? _%$%hd287386287577%_ 'union)
                                            (let ((_%members287456%_
                                                   _%$%tl287387287579%_))
                                              (declare (not safe))
                                              (_%$%K287368287448%_
                                               _%members287456%_))
                                            (if (##eq? _%$%hd287386287577%_
                                                       'nullable)
                                                (if (pair? _%$%tl287387287579%_)
                                                    (let ((_%$%tl287367287433%_
                                                           (##cdr _%$%tl287387287579%_))
                                                          (_%$%hd287366287431%_
                                                           (##car _%$%tl287387287579%_)))
                                                      (if (null? _%$%tl287367287433%_)
                                                          (let ((_%base287436%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd287366287431%_))
                    (declare (not safe))
                    (_%$%K287363287423%_ _%base287436%_))
                  (let () (declare (not safe)) (_%$%try-match287359287417%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%try-match287359287417%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%try-match287359287417%_)))))))))))
                 (_%$%try-match287352287588%_
                  (lambda ()
                    (if (pair? _%$%expr287347287401%_)
                        (let ((_%$%tl287387287579%_
                               (##cdr _%$%expr287347287401%_))
                              (_%$%hd287386287577%_
                               (##car _%$%expr287347287401%_)))
                          (if (##eq? _%$%hd287386287577%_ 'fn)
                              (let ((_%tag287582%_ _%$%hd287386287577%_)
                                    (_%arms287584%_ _%$%tl287387287579%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K287385287574%_
                                   _%arms287584%_
                                   _%tag287582%_)))
                              (_%__match296598296599%_
                               _%$%hd287386287577%_
                               _%$%tl287387287579%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match287359287417%_)))))
                 (_%$%try-match287351287596%_
                  (lambda ()
                    (if (##structure-instance-of?
                         _%$%expr287347287401%_
                         'gxc#!forall::t)
                        (let () (declare (not safe)) (_%$%K287388287593%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match287352287588%_)))))
                 (_%$%try-match287350287604%_
                  (lambda ()
                    (if (##structure-instance-of?
                         _%$%expr287347287401%_
                         'gxc#!parameter::t)
                        (let () (declare (not safe)) (_%$%K287389287601%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match287351287596%_)))))
                 (_%__match296584296585%_
                  (lambda (_%$%hd287391287612%_)
                    (if (##eq? _%$%hd287391287612%_ 'parameter)
                        (let () (declare (not safe)) (_%$%K287390287609%_))
                        (let ()
                          (declare (not safe))
                          (_%$%try-match287350287604%_))))))
            (if (pair? _%$%expr287347287401%_)
                (let ((_%$%tl287395287631%_ (##cdr _%$%expr287347287401%_))
                      (_%$%hd287394287629%_ (##car _%$%expr287347287401%_)))
                  (if (##eq? _%$%hd287394287629%_ 'application)
                      (if (pair? _%$%tl287395287631%_)
                          (let ((_%$%tl287397287636%_
                                 (##cdr _%$%tl287395287631%_))
                                (_%$%hd287396287634%_
                                 (##car _%$%tl287395287631%_)))
                            (if (pair? _%$%tl287397287636%_)
                                (let ((_%$%tl287399287643%_
                                       (##cdr _%$%tl287397287636%_))
                                      (_%$%hd287398287641%_
                                       (##car _%$%tl287397287636%_)))
                                  (let ((_%name287639%_ _%$%hd287396287634%_)
                                        (_%runtime287646%_
                                         _%$%hd287398287641%_)
                                        (_%args287648%_ _%$%tl287399287643%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%K287393287626%_
                                       _%args287648%_
                                       _%runtime287646%_
                                       _%name287639%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match287351287596%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match287351287596%_)))
                      (if (##eq? _%$%hd287394287629%_ 'forall)
                          (let () (declare (not safe)) (_%$%K287390287609%_))
                          (_%__match296584296585%_ _%$%hd287394287629%_))))
                (let ()
                  (declare (not safe))
                  (_%$%try-match287350287604%_))))))))
  (define gxc#optimizer-type-expression__%
    (lambda (_%type287296%_ _%local?287297%_)
      (if (or (##structure-instance-of? _%type287296%_ 'gxc#!parameter::t)
              (##structure-instance-of? _%type287296%_ 'gxc#!forall::t))
          (gxc#write-quantified-type__% _%type287296%_ _%local?287297%_)
          (if (##structure-instance-of? _%type287296%_ 'gxc#!abort::t)
              '(abort)
              (if (##structure-direct-instance-of?
                   _%type287296%_
                   'gxc#!unspecified::t)
                  '(unspecified)
                  (if (##structure-instance-of?
                       _%type287296%_
                       'gxc#!application::t)
                      (cons 'application
                            (cons (##unchecked-structure-ref
                                   _%type287296%_
                                   '2
                                   '#f
                                   '#f)
                                  (cons (gxc#optimizer-type-expression__%
                                         (##unchecked-structure-ref
                                          _%type287296%_
                                          '3
                                          '#f
                                          '#f)
                                         _%local?287297%_)
                                        (map (lambda (_%$%g287305287307%_)
                                               (gxc#optimizer-type-expression__%
                                                _%$%g287305287307%_
                                                _%local?287297%_))
                                             (##unchecked-structure-ref
                                              _%type287296%_
                                              '4
                                              '#f
                                              '#f)))))
                      (if (##structure-instance-of?
                           _%type287296%_
                           'gxc#!values::t)
                          (cons 'values
                                (map (lambda (_%$%g287310287312%_)
                                       (gxc#optimizer-type-expression__%
                                        _%$%g287310287312%_
                                        _%local?287297%_))
                                     (##unchecked-structure-ref
                                      _%type287296%_
                                      '2
                                      '#f
                                      '#f)))
                          (if (##structure-instance-of?
                               _%type287296%_
                               'gxc#!union::t)
                              (cons 'union
                                    (map (lambda (_%$%g287315287317%_)
                                           (gxc#optimizer-type-expression__%
                                            _%$%g287315287317%_
                                            _%local?287297%_))
                                         (##unchecked-structure-ref
                                          _%type287296%_
                                          '2
                                          '#f
                                          '#f)))
                              (if (##structure-instance-of?
                                   _%type287296%_
                                   'gxc#!nullable::t)
                                  (let ((_%$%base287320287322%_
                                         (gxc#optimizer-type-expression__%
                                          (##unchecked-structure-ref
                                           _%type287296%_
                                           '2
                                           '#f
                                           '#f)
                                          _%local?287297%_)))
                                    (if _%$%base287320287322%_
                                        (let ((_%base287324%_
                                               _%$%base287320287322%_))
                                          (cons 'nullable
                                                (cons _%base287324%_ '())))
                                        '#f))
                                  (if (##structure-instance-of?
                                       _%type287296%_
                                       'gxc#!fn::t)
                                      (cons (if (##unchecked-structure-ref
                                                 _%type287296%_
                                                 '4
                                                 '#f
                                                 '#f)
                                                'verified-fn
                                                'fn)
                                            (map (lambda (_%arm287327%_)
                                                   (gxc#map-fn-type-operands__0
                                                    (lambda (_%$%g287328287330%_)
                                                      (gxc#write-quantified-type__%
                                                       _%$%g287328287330%_
                                                       _%local?287297%_))
                                                    (cdr (let ()
                                                           (##fast-call
                                                            struct->list
                                                            _%arm287327%_)))))
                                                 (##unchecked-structure-ref
                                                  _%type287296%_
                                                  '3
                                                  '#f
                                                  '#f)))
                                      (if (##structure-instance-of?
                                           _%type287296%_
                                           'gxc#!procedure::t)
                                          'procedure::t
                                          (gxc#optimizer-lookup-class-name
                                           _%type287296%_))))))))))))
  (define gxc#optimizer-type-expression__0
    (lambda (_%type287338%_)
      (let ((_%local?287340%_ '#f))
        (gxc#optimizer-type-expression__% _%type287338%_ _%local?287340%_))))
  (define gxc#optimizer-type-expression
    (lambda (_g296986_ #!optional (_g296987_ '#!missing-argument))
      (cond ((##eq? _g296987_ '#!missing-argument)
             (gxc#optimizer-type-expression__0 _g296986_))
            (else (gxc#optimizer-type-expression__% _g296986_ _g296987_)))))
  (define gxc#quantified-signature-expression
    (lambda (_%where287161%_
             _%parameters287162%_
             _%signature287163%_
             _%outer287164%_)
      (let ((_%scopes287166%_ (cons _%parameters287162%_ _%outer287164%_)))
        (letrec ((_%project287168%_
                  (lambda (_%meta287170%_)
                    (let ((_%$e287172%_
                           (gxc#parameter-reference
                            _%meta287170%_
                            _%scopes287166%_)))
                      (if _%$e287172%_
                          _%$e287172%_
                          (let ((_%$e287175%_
                                 (let ()
                                   (##fast-call
                                    method-ref
                                    _%meta287170%_
                                    ':cast-signature))))
                            (if _%$e287175%_
                                (let ((_%arms287178%_ _%$e287175%_))
                                  (cons 'fn
                                        (let ()
                                          (declare (not safe))
                                          (_%arms287178%_
                                           _%meta287170%_
                                           _%project287168%_))))
                                (let* ((_%$%g287180287204%_
                                        (let ((__method296827
                                               (let ()
                                                 (##fast-call
                                                  method-ref
                                                  _%meta287170%_
                                                  ':type))))
                                          (if __method296827
                                              (let ()
                                                (declare (not safe))
                                                (__method296827
                                                 _%meta287170%_))
                                              (begin
                                                (let ()
                                                  (declare (not safe))
                                                  (error '"Missing method"
                                                         _%meta287170%_
                                                         ':type))
                                                '#!void))))
                                       (_%$%else287184287212%_
                                        (lambda ()
                                          (gxc#optimizer-meta-type-expression
                                           _%where287161%_
                                           _%meta287170%_))))
                                  (let ((_%$%K287196287271%_
                                         (lambda (_%args287267%_
                                                  _%runtime287268%_
                                                  _%name287269%_)
                                           (gxc#admit-type-operation-rules!
                                            _%name287269%_
                                            _%meta287170%_)
                                           (cons 'application
                                                 (cons _%name287269%_
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%project287168%_ _%runtime287268%_))
                     (map _%project287168%_ _%args287267%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (_%$%K287189287242%_
                                         (lambda (_%body287239%_
                                                  _%params287240%_)
                                           (gxc#quantified-signature-expression
                                            _%where287161%_
                                            _%params287240%_
                                            _%body287239%_
                                            _%scopes287166%_)))
                                        (_%$%K287186287219%_
                                         (lambda (_%members287216%_
                                                  _%tag287217%_)
                                           (cons _%tag287217%_
                                                 (map _%project287168%_
                                                      _%members287216%_)))))
                                    (if (pair? _%$%g287180287204%_)
                                        (let ((_%$%tl287198287276%_
                                               (##cdr _%$%g287180287204%_))
                                              (_%$%hd287197287274%_
                                               (##car _%$%g287180287204%_)))
                                          (if (##eq? _%$%hd287197287274%_
                                                     'application)
                                              (if (pair? _%$%tl287198287276%_)
                                                  (let ((_%$%tl287200287281%_
                                                         (##cdr _%$%tl287198287276%_))
                                                        (_%$%hd287199287279%_
                                                         (##car _%$%tl287198287276%_)))
                                                    (if (pair? _%$%tl287200287281%_)
                                                        (let ((_%$%tl287202287288%_
                                                               (##cdr _%$%tl287200287281%_))
                                                              (_%$%hd287201287286%_
                                                               (##car _%$%tl287200287281%_)))
                                                          (let ((_%name287284%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd287199287279%_)
                        (_%runtime287291%_ _%$%hd287201287286%_)
                        (_%args287293%_ _%$%tl287202287288%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K287196287271%_
                       _%args287293%_
                       _%runtime287291%_
                       _%name287284%_))))
                (if (memq _%$%hd287197287274%_ '(union nullable values))
                    (let ((_%tag287227%_ _%$%hd287197287274%_)
                          (_%members287233%_ _%$%tl287198287276%_))
                      (let ()
                        (declare (not safe))
                        (_%$%K287186287219%_ _%members287233%_ _%tag287227%_)))
                    (let () (declare (not safe)) (_%$%else287184287212%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd287197287274%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%tag287227%_ _%$%hd287197287274%_)
                    (_%members287233%_ _%$%tl287198287276%_))
                (let ()
                  (declare (not safe))
                  (_%$%K287186287219%_ _%members287233%_ _%tag287227%_)))
              (let () (declare (not safe)) (_%$%else287184287212%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (##eq? _%$%hd287197287274%_
                                                         'forall)
                                                  (if (pair? _%$%tl287198287276%_)
                                                      (let ((_%$%tl287193287252%_
                                                             (##cdr _%$%tl287198287276%_))
                                                            (_%$%hd287192287250%_
                                                             (##car _%$%tl287198287276%_)))
                                                        (if (pair? _%$%tl287193287252%_)
                                                            (let ((_%$%tl287195287259%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl287193287252%_))
                          (_%$%hd287194287257%_ (##car _%$%tl287193287252%_)))
                      (if (null? _%$%tl287195287259%_)
                          (let ((_%params287255%_ _%$%hd287192287250%_)
                                (_%body287262%_ _%$%hd287194287257%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K287189287242%_
                               _%body287262%_
                               _%params287255%_)))
                          (if (memq _%$%hd287197287274%_
                                    '(union nullable values))
                              (let ((_%tag287227%_ _%$%hd287197287274%_)
                                    (_%members287233%_ _%$%tl287198287276%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K287186287219%_
                                   _%members287233%_
                                   _%tag287227%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else287184287212%_)))))
                    (if (memq _%$%hd287197287274%_ '(union nullable values))
                        (let ((_%tag287227%_ _%$%hd287197287274%_)
                              (_%members287233%_ _%$%tl287198287276%_))
                          (let ()
                            (declare (not safe))
                            (_%$%K287186287219%_
                             _%members287233%_
                             _%tag287227%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else287184287212%_)))))
              (if (memq _%$%hd287197287274%_ '(union nullable values))
                  (let ((_%tag287227%_ _%$%hd287197287274%_)
                        (_%members287233%_ _%$%tl287198287276%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K287186287219%_ _%members287233%_ _%tag287227%_)))
                  (let () (declare (not safe)) (_%$%else287184287212%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if (memq _%$%hd287197287274%_
                                                            '(union nullable
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            values))
              (let ((_%tag287227%_ _%$%hd287197287274%_)
                    (_%members287233%_ _%$%tl287198287276%_))
                (let ()
                  (declare (not safe))
                  (_%$%K287186287219%_ _%members287233%_ _%tag287227%_)))
              (let () (declare (not safe)) (_%$%else287184287212%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else287184287212%_))))))))))))
          (cons 'forall
                (cons (length _%parameters287162%_)
                      (cons (let ()
                              (declare (not safe))
                              (_%project287168%_ _%signature287163%_))
                            '())))))))
  (define gxc#optimizer-meta-type-expression
    (lambda (_%where287146%_ _%meta287147%_)
      (let ((_%$e287149%_
             (let ()
               (##fast-call method-ref _%meta287147%_ ':cast-signature))))
        (if _%$e287149%_
            (let ((_%project287152%_ _%$e287149%_))
              (cons 'fn
                    (let ((__tmp296988
                           (lambda (_%$%g287153287155%_)
                             (gxc#optimizer-meta-type-expression
                              _%where287146%_
                              _%$%g287153287155%_))))
                      (declare (not safe))
                      (_%project287152%_ _%meta287147%_ __tmp296988))))
            (let ((_%type287159%_
                   (gxc#optimizer-admit-type _%where287146%_ _%meta287147%_)))
              (gxc#optimizer-type-expression__% _%type287159%_ '#t))))))
  (define gxc#type-expression->datum
    (lambda (_%stx286959%_)
      (let* ((_%__stx296694296695%_ _%stx286959%_)
             (_%$%g286965287001%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx296694296695%_)))))
        (let ((_%__kont296696296697%_
               (lambda (_%$%g286967287124%_
                        _%$%g286968287125%_
                        _%$%g286969287126%_
                        _%$%g286970287127%_)
                 (cons 'application
                       (cons (let ()
                               (##fast-call
                                gx#syntax->datum
                                _%$%g286969287126%_))
                             (cons (gxc#type-expression->datum
                                    _%$%g286968287125%_)
                                   (let ()
                                     (##fast-call
                                      gx#stx-map1
                                      gxc#type-expression->datum
                                      _%$%g286967287124%_)))))))
              (_%__kont296698296699%_ (lambda (_%$%g286980287086%_) '(abort)))
              (_%__kont296700296701%_
               (lambda (_%$%g286984287062%_ _%$%g286985287063%_)
                 (cons (let () (##fast-call gx#stx-e _%$%g286985287063%_))
                       (let ()
                         (##fast-call
                          gx#stx-map1
                          gxc#type-expression->datum
                          _%$%g286984287062%_)))))
              (_%__kont296702296703%_
               (lambda (_%$%g286989287034%_ _%$%g286990287035%_)
                 (cons 'nullable
                       (cons (gxc#type-expression->datum _%$%g286989287034%_)
                             '()))))
              (_%__kont296704296705%_
               (lambda ()
                 (let ((_%value287008%_
                        (let ()
                          (##fast-call gxc#identifier-symbol _%stx286959%_))))
                   (if (and (let () (##fast-call object? _%value287008%_))
                            (or (let ()
                                  (##fast-call
                                   method-ref
                                   _%value287008%_
                                   ':type))
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%value287008%_
                                   ':cast-signature))))
                       (gxc#optimizer-meta-type-expression
                        _%stx286959%_
                        _%value287008%_)
                       _%value287008%_)))))
          (let* ((_%__match296751296752%_
                  (lambda (_%$%e286991287018%_
                           _%$%hd286992287021%_
                           _%$%tl286993287023%_
                           _%$%e286994287026%_
                           _%$%hd286995287029%_
                           _%$%tl286996287031%_)
                    (let ((_%$%g286989287034%_ _%$%hd286995287029%_)
                          (_%$%g286990287035%_ _%$%hd286992287021%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g286990287035%_))
                               'nullable)
                          (_%__kont296702296703%_
                           _%$%g286989287034%_
                           _%$%g286990287035%_)
                          (_%__kont296704296705%_)))))
                 (_%__match296743296744%_
                  (lambda (_%$%e286991287018%_
                           _%$%hd286992287021%_
                           _%$%tl286993287023%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl286993287023%_))
                        (let ((_%$%e286994287026%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl286993287023%_))))
                          (let ((_%$%tl286996287031%_
                                 (##cdr _%$%e286994287026%_))
                                (_%$%hd286995287029%_
                                 (##car _%$%e286994287026%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl286996287031%_))
                                (_%__match296751296752%_
                                 _%$%e286991287018%_
                                 _%$%hd286992287021%_
                                 _%$%tl286993287023%_
                                 _%$%e286994287026%_
                                 _%$%hd286995287029%_
                                 _%$%tl286996287031%_)
                                (_%__kont296704296705%_))))
                        (_%__kont296704296705%_))))
                 (_%__match296737296738%_
                  (lambda (_%$%e286986287054%_
                           _%$%hd286987287057%_
                           _%$%tl286988287059%_)
                    (let ((_%$%g286984287062%_ _%$%tl286988287059%_)
                          (_%$%g286985287063%_ _%$%hd286987287057%_))
                      (if (memq (let ()
                                  (##fast-call gx#stx-e _%$%g286985287063%_))
                                '(union values))
                          (_%__kont296700296701%_
                           _%$%g286984287062%_
                           _%$%g286985287063%_)
                          (_%__match296743296744%_
                           _%$%e286986287054%_
                           _%$%hd286987287057%_
                           _%$%tl286988287059%_)))))
                 (_%__match296731296732%_
                  (lambda (_%$%e286981287078%_
                           _%$%hd286982287081%_
                           _%$%tl286983287083%_)
                    (let ((_%$%g286980287086%_ _%$%hd286982287081%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g286980287086%_))
                               'abort)
                          (_%__kont296698296699%_ _%$%g286980287086%_)
                          (_%__match296737296738%_
                           _%$%e286981287078%_
                           _%$%hd286982287081%_
                           _%$%tl286983287083%_)))))
                 (_%__match296729296730%_
                  (lambda (_%$%e286981287078%_
                           _%$%hd286982287081%_
                           _%$%tl286983287083%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl286983287083%_))
                        (_%__match296731296732%_
                         _%$%e286981287078%_
                         _%$%hd286982287081%_
                         _%$%tl286983287083%_)
                        (_%__match296737296738%_
                         _%$%e286981287078%_
                         _%$%hd286982287081%_
                         _%$%tl286983287083%_))))
                 (_%__match296723296724%_
                  (lambda (_%$%e286971287100%_
                           _%$%hd286972287103%_
                           _%$%tl286973287105%_
                           _%$%e286974287108%_
                           _%$%hd286975287111%_
                           _%$%tl286976287113%_
                           _%$%e286977287116%_
                           _%$%hd286978287119%_
                           _%$%tl286979287121%_)
                    (let ((_%$%g286967287124%_ _%$%tl286979287121%_)
                          (_%$%g286968287125%_ _%$%hd286978287119%_)
                          (_%$%g286969287126%_ _%$%hd286975287111%_)
                          (_%$%g286970287127%_ _%$%hd286972287103%_))
                      (if (eq? (let ()
                                 (##fast-call gx#stx-e _%$%g286970287127%_))
                               'application)
                          (_%__kont296696296697%_
                           _%$%g286967287124%_
                           _%$%g286968287125%_
                           _%$%g286969287126%_
                           _%$%g286970287127%_)
                          (_%__match296737296738%_
                           _%$%e286971287100%_
                           _%$%hd286972287103%_
                           _%$%tl286973287105%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx296694296695%_))
                (let ((_%$%e286971287100%_
                       (let () (##fast-call gx#stx-e _%__stx296694296695%_))))
                  (let ((_%$%tl286973287105%_ (##cdr _%$%e286971287100%_))
                        (_%$%hd286972287103%_ (##car _%$%e286971287100%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl286973287105%_))
                        (let ((_%$%e286974287108%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl286973287105%_))))
                          (let ((_%$%tl286976287113%_
                                 (##cdr _%$%e286974287108%_))
                                (_%$%hd286975287111%_
                                 (##car _%$%e286974287108%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl286976287113%_))
                                (let ((_%$%e286977287116%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl286976287113%_))))
                                  (let ((_%$%tl286979287121%_
                                         (##cdr _%$%e286977287116%_))
                                        (_%$%hd286978287119%_
                                         (##car _%$%e286977287116%_)))
                                    (_%__match296723296724%_
                                     _%$%e286971287100%_
                                     _%$%hd286972287103%_
                                     _%$%tl286973287105%_
                                     _%$%e286974287108%_
                                     _%$%hd286975287111%_
                                     _%$%tl286976287113%_
                                     _%$%e286977287116%_
                                     _%$%hd286978287119%_
                                     _%$%tl286979287121%_)))
                                (_%__match296737296738%_
                                 _%$%e286971287100%_
                                 _%$%hd286972287103%_
                                 _%$%tl286973287105%_))))
                        (_%__match296729296730%_
                         _%$%e286971287100%_
                         _%$%hd286972287103%_
                         _%$%tl286973287105%_))))
                (_%__kont296704296705%_)))))))
  (define gxc#optimizer-result-type
    (lambda (_%where286956%_ _%declared286957%_)
      (if (eq? _%declared286957%_ 'void::t)
          gxc#unspecified-result
          (gxc#optimizer-resolve-type-expression
           _%where286956%_
           _%declared286957%_))))
  (define gxc#optimizer-result-type-expression
    (lambda (_%type286954%_)
      (if (##structure-direct-instance-of? _%type286954%_ 'gxc#!unspecified::t)
          'void::t
          (gxc#optimizer-type-expression__% _%type286954%_ '#t))))
  (define gxc#__optimizer-signature-return-type
    (lambda (_%where286925%_ _%signature286926%_)
      (let ((_%signature286935%_ _%signature286926%_))
        (if _%signature286935%_
            (if (memq 'abort
                      (or (##unchecked-structure-ref
                           _%signature286935%_
                           '2
                           '#f
                           '#f)
                          '()))
                (let ((__obj296828 (##structure gxc#!abort::t '#f)))
                  (gxc#!abort:::init! __obj296828)
                  __obj296828)
                (if (eq? (##unchecked-structure-ref
                          _%signature286935%_
                          '5
                          '#f
                          '#f)
                         'builtin)
                    (gxc#optimizer-resolve-type-expression
                     _%where286925%_
                     (##unchecked-structure-ref
                      _%signature286935%_
                      '1
                      '#f
                      '#f))
                    (if (and (##unchecked-structure-ref
                              _%signature286935%_
                              '6
                              '#f
                              '#f)
                             (pair? (##unchecked-structure-ref
                                     _%signature286935%_
                                     '1
                                     '#f
                                     '#f))
                             (eq? (car (##unchecked-structure-ref
                                        _%signature286935%_
                                        '1
                                        '#f
                                        '#f))
                                  'fn))
                        (gxc#optimizer-resolve-type-expression
                         _%where286925%_
                         (cons 'verified-fn
                               (cdr (##unchecked-structure-ref
                                     _%signature286935%_
                                     '1
                                     '#f
                                     '#f))))
                        (gxc#optimizer-result-type
                         _%where286925%_
                         (##unchecked-structure-ref
                          _%signature286935%_
                          '1
                          '#f
                          '#f)))))
            '#f))))
  (define gxc#optimizer-signature-return-type
    (lambda (_%where286895%_ _%signature286896%_)
      (let ((_%signature286913%_
             (let ((_%val286905%_ _%signature286896%_))
               (if (or (not _%val286905%_)
                       (##structure-direct-instance-of?
                        _%val286905%_
                        'gxc#!signature::t))
                   _%val286905%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/compiler/optimize-base.ss\"@1118.46-1118.55"
                        'contract:
                        '((lambda (val) (or (not val) (!signature? val))) val)
                        'value:
                        _%val286905%_))
                     '#!void)))))
        (gxc#__optimizer-signature-return-type
         _%where286895%_
         _%signature286913%_))))
  (define gxc#optimizer-lookup-method
    (lambda (_%type-t286892%_ _%method286893%_)
      (gxc#!class-lookup-method
       (gxc#optimizer-resolve-class 'lookup-method _%type-t286892%_)
       _%method286893%_)))
  (define gxc#optimizer-top-level-method?
    (lambda (_%sym286858%_)
      (let* ((_%h286866%_
              (##structure-ref
               (let ()
                 (declare (not safe))
                 (gxc#current-compile-optimizer-info))
               '4
               gxc#optimizer-info::t
               '#f))
             (_%key286869%_ _%sym286858%_)
             (_%key286890%_
              (let ((_%owner286882%_ _%h286866%_)
                    (_%candidate286884%_ _%key286869%_))
                _%candidate286884%_)))
        (##fast-call __hash-get _%h286866%_ _%key286890%_)))))
