(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g203503_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |[:0:]#defpred|
      (lambda (_%stx203014%_)
        (let* ((_%$%g203017203055%_
                (lambda (_%$%g203018203051%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g203018203051%_)))
               (_%$%g203016203222%_
                (lambda (_%$%g203018203059%_)
                  (if (gx#stx-pair? _%$%g203018203059%_)
                      (let ((_%$%e203023203062%_
                             (gx#syntax-e _%$%g203018203059%_)))
                        (let ((_%$%hd203024203066%_
                               (##car _%$%e203023203062%_))
                              (_%$%tl203025203069%_
                               (##cdr _%$%e203023203062%_)))
                          (if (gx#stx-pair? _%$%tl203025203069%_)
                              (let ((_%$%e203026203072%_
                                     (gx#syntax-e _%$%tl203025203069%_)))
                                (let ((_%$%hd203027203076%_
                                       (##car _%$%e203026203072%_))
                                      (_%$%tl203028203079%_
                                       (##cdr _%$%e203026203072%_)))
                                  (if (gx#stx-pair? _%$%hd203027203076%_)
                                      (let ((_%$%e203029203082%_
                                             (gx#syntax-e
                                              _%$%hd203027203076%_)))
                                        (let ((_%$%hd203030203086%_
                                               (##car _%$%e203029203082%_))
                                              (_%$%tl203031203089%_
                                               (##cdr _%$%e203029203082%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl203031203089%_)
                                              (let ((_%$%e203032203092%_
                                                     (gx#syntax-e
                                                      _%$%tl203031203089%_)))
                                                (let ((_%$%hd203033203096%_
                                                       (##car _%$%e203032203092%_))
                                                      (_%$%tl203034203099%_
                                                       (##cdr _%$%e203032203092%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl203034203099%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl203028203079%_)
                                                          (let ((_%$%e203035203102%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl203028203079%_)))
                    (let ((_%$%hd203036203106%_ (##car _%$%e203035203102%_))
                          (_%$%tl203037203109%_ (##cdr _%$%e203035203102%_)))
                      (if (gx#identifier? _%$%hd203036203106%_)
                          (if (gx#free-identifier=?
                               |[1]#_g203503_|
                               _%$%hd203036203106%_)
                              (if (gx#stx-pair? _%$%tl203037203109%_)
                                  (let ((_%$%e203038203112%_
                                         (gx#syntax-e _%$%tl203037203109%_)))
                                    (let ((_%$%hd203039203116%_
                                           (##car _%$%e203038203112%_))
                                          (_%$%tl203040203119%_
                                           (##cdr _%$%e203038203112%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%tl203040203119%_)
                                          (let ((_g203504_
                                                 (gx#syntax-split-splice
                                                  _%$%tl203040203119%_
                                                  '0)))
                                            (begin
                                              (let ((_g203505_
                                                     (if (##values? _g203504_)
                                                         (##values-length
                                                          _g203504_)
                                                         1)))
                                                (if (not (##fx= _g203505_ 2))
                                                    (error "Context expects 2 values"
                                                           _g203505_)))
                                              (let ((_%$%target203041203122%_
                                                     (##values-ref
                                                      _g203504_
                                                      0))
                                                    (_%$%tl203043203125%_
                                                     (##values-ref
                                                      _g203504_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl203043203125%_)
                                                    (letrec ((_%$%loop203044203128%_
                                                              (lambda (_%$%hd203042203132%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body203048203135%_)
                        (if (gx#stx-pair? _%$%hd203042203132%_)
                            (let ((_%$%e203045203137%_
                                   (gx#syntax-e _%$%hd203042203132%_)))
                              (let ((_%$%lp-hd203046203141%_
                                     (##car _%$%e203045203137%_))
                                    (_%$%lp-tl203047203144%_
                                     (##cdr _%$%e203045203137%_)))
                                (let ((__tmp203506
                                       (cons _%$%lp-hd203046203141%_
                                             _%$%body203048203135%_)))
                                  (declare (not safe))
                                  (_%$%loop203044203128%_
                                   _%$%lp-tl203047203144%_
                                   __tmp203506))))
                            (let* ((_%$%body203049203147%_
                                    (reverse _%$%body203048203135%_))
                                   (_%$%g203183203191%_
                                    (lambda (_%$%g203184203187%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g203184203187%_)))
                                   (_%$%g203182203218%_
                                    (lambda (_%$%g203184203195%_)
                                      (cons (gx#datum->syntax '#f 'def)
                                            (cons _%$%hd203030203086%_
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'begin-annotation)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '@predicate)
                                  (cons _%$%g203184203195%_ '()))
                            (cons (cons (gx#datum->syntax '#f 'lambda)
                                        (cons (cons _%$%hd203033203096%_ '())
                                              (let ((__tmp203507
                                                     (lambda (_%$%g203209203212%_
                                                              _%$%g203210203215%_)
                                                       (cons _%$%g203209203212%_
                                                             _%$%g203210203215%_))))
                                                (declare (not safe))
                                                (foldr__0
                                                 __tmp203507
                                                 '()
                                                 _%$%body203049203147%_))))
                                  '())))
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (__tmp203508
                                    (let ()
                                      (declare (not safe))
                                      (|gerbil/core/contract~TypeReference[1]#resolve-type->type-descriptor|
                                       _%stx203014%_
                                       _%$%hd203039203116%_))))
                              (declare (not safe))
                              (_%$%g203182203218%_ __tmp203508))))))
              (let ()
                (declare (not safe))
                (_%$%loop203044203128%_ _%$%target203041203122%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g203017203055%_
                                                       _%$%g203018203059%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g203017203055%_
                                             _%$%g203018203059%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g203017203055%_ _%$%g203018203059%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g203017203055%_ _%$%g203018203059%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g203017203055%_ _%$%g203018203059%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g203017203055%_ _%$%g203018203059%_)))
              (let ()
                (declare (not safe))
                (_%$%g203017203055%_ _%$%g203018203059%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g203017203055%_
                                                 _%$%g203018203059%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g203017203055%_
                                         _%$%g203018203059%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g203017203055%_ _%$%g203018203059%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g203017203055%_ _%$%g203018203059%_))))))
          (declare (not safe))
          (_%$%g203016203222%_ _%stx203014%_))))
    (define |[:0:]#subtype-property-vector|
      (lambda (_%$stx203227%_)
        (let* ((_%$%g203231203251%_
                (lambda (_%$%g203232203247%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g203232203247%_)))
               (_%$%g203230203320%_
                (lambda (_%$%g203232203255%_)
                  (if (gx#stx-pair? _%$%g203232203255%_)
                      (let ((_%$%e203234203258%_
                             (gx#syntax-e _%$%g203232203255%_)))
                        (let ((_%$%hd203235203262%_
                               (##car _%$%e203234203258%_))
                              (_%$%tl203236203265%_
                               (##cdr _%$%e203234203258%_)))
                          (if (gx#stx-pair/null? _%$%tl203236203265%_)
                              (let ((_g203509_
                                     (gx#syntax-split-splice
                                      _%$%tl203236203265%_
                                      '0)))
                                (begin
                                  (let ((_g203510_
                                         (if (##values? _g203509_)
                                             (##values-length _g203509_)
                                             1)))
                                    (if (not (##fx= _g203510_ 2))
                                        (error "Context expects 2 values"
                                               _g203510_)))
                                  (let ((_%$%target203237203268%_
                                         (##values-ref _g203509_ 0))
                                        (_%$%tl203239203271%_
                                         (##values-ref _g203509_ 1)))
                                    (if (gx#stx-null? _%$%tl203239203271%_)
                                        (letrec ((_%$%loop203240203274%_
                                                  (lambda (_%$%hd203238203278%_
                                                           _%$%t203244203281%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd203238203278%_)
                                                        (let ((_%$%e203241203283%_
                                                               (gx#syntax-e
                                                                _%$%hd203238203278%_)))
                                                          (let ((_%$%lp-hd203242203287%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e203241203283%_))
                        (_%$%lp-tl203243203290%_ (##cdr _%$%e203241203283%_)))
                    (let ((__tmp203511
                           (cons _%$%lp-hd203242203287%_ _%$%t203244203281%_)))
                      (declare (not safe))
                      (_%$%loop203240203274%_
                       _%$%lp-tl203243203290%_
                       __tmp203511))))
                (let ((_%$%t203245203293%_ (reverse _%$%t203244203281%_)))
                  (cons (gx#datum->syntax '#f 'let)
                        (cons (cons (gx#datum->syntax '#f 'vec)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'make-vector)
                                                (cons '32 (cons '#f '())))
                                          '()))
                              (let ((__tmp203513
                                     (lambda (_%$%g203311203314%_
                                              _%$%g203312203317%_)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'vector-set!)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'vec)
                                                         (cons _%$%g203311203314%_
                                                               (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%$%g203312203317%_)))
                                    (__tmp203512
                                     (cons (gx#datum->syntax '#f 'vec) '())))
                                (declare (not safe))
                                (foldr__0
                                 __tmp203513
                                 __tmp203512
                                 _%$%t203245203293%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop203240203274%_
                                             _%$%target203237203268%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g203231203251%_
                                           _%$%g203232203255%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g203231203251%_ _%$%g203232203255%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g203231203251%_ _%$%g203232203255%_))))))
          (declare (not safe))
          (_%$%g203230203320%_ _%$stx203227%_))))))
