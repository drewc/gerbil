(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/contract~ClassMeta#!class-precedence-list
    (lambda (_%klass85742%_)
      (let ((_%$e85744%_
             (let ((__obj160645 _%klass85742%_))
               (if (##structure-direct-instance-of?
                    __obj160645
                    'gerbil/core#class-type-info::t)
                   (##unchecked-structure-ref __obj160645 '8 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#class-type-info::t
                    __obj160645
                    'precedence-list)))))
        (if _%$e85744%_
            _%$e85744%_
            (let ((_g160790_
                   (c4-linearize
                    '()
                    (let ((__obj160646 _%klass85742%_))
                      (if (##structure-direct-instance-of?
                           __obj160646
                           'gerbil/core#class-type-info::t)
                          (##unchecked-structure-ref __obj160646 '6 '#f '#f)
                          (class-slot-ref
                           gerbil/core/mop~MOP-2#class-type-info::t
                           __obj160646
                           'super)))
                    'get-precedence-list:
                    (lambda (_%klass-id85748%_)
                      (cons _%klass-id85748%_
                            (gerbil/core/contract~ClassMeta#!class-precedence-list
                             (gx#syntax-local-value _%klass-id85748%_))))
                    'struct:
                    (lambda (_%klass-id85750%_)
                      (let ((__obj160647
                             (gx#syntax-local-value _%klass-id85750%_)))
                        (if (##structure-direct-instance-of?
                             __obj160647
                             'gerbil/core#class-type-info::t)
                            (##unchecked-structure-ref __obj160647 '10 '#f '#f)
                            (class-slot-ref
                             gerbil/core/mop~MOP-2#class-type-info::t
                             __obj160647
                             'struct?))))
                    'eq:
                    gx#free-identifier=?
                    'get-name:
                    gx#stx-e)))
              (begin
                (let ((_g160791_
                       (if (##values? _g160790_)
                           (##values-length _g160790_)
                           1)))
                  (if (not (##fx= _g160791_ 2))
                      (error "Context expects 2 values" _g160791_)))
                (let ((_%precedence-list85752%_ (##values-ref _g160790_ 0))
                      (_%base-struct85753%_ (##values-ref _g160790_ 1)))
                  (let ((_%precedence-list85797%_
                         (if (memq (let ((__obj160648 _%klass85742%_))
                                     (if (##structure-direct-instance-of?
                                          __obj160648
                                          'gerbil/core#class-type-info::t)
                                         (##unchecked-structure-ref
                                          __obj160648
                                          '2
                                          '#f
                                          '#f)
                                         (class-slot-ref
                                          gerbil/core/mop~MOP-2#class-type-info::t
                                          __obj160648
                                          'id)))
                                   '(t object class))
                             _%precedence-list85752%_
                             (if (member ':object
                                         _%precedence-list85752%_
                                         gx#free-identifier=?)
                                 _%precedence-list85752%_
                                 (if (let ((__obj160649 _%klass85742%_))
                                       (if (##structure-direct-instance-of?
                                            __obj160649
                                            'gerbil/core#class-type-info::t)
                                           (##unchecked-structure-ref
                                            __obj160649
                                            '12
                                            '#f
                                            '#f)
                                           (class-slot-ref
                                            gerbil/core/mop~MOP-2#class-type-info::t
                                            __obj160649
                                            'system?)))
                                     (if (member ':t
                                                 _%precedence-list85752%_
                                                 gx#free-identifier=?)
                                         _%precedence-list85752%_
                                         (append _%precedence-list85752%_
                                                 (cons (gx#core-quote-syntax
                                                        ':t)
                                                       '())))
                                     (let _%loop85759%_ ((_%tail85761%_
                                                          _%precedence-list85752%_)
                                                         (_%head85762%_ '()))
                                       (let* ((_%$%tail8576385771%_
                                               _%tail85761%_)
                                              (_%$%else8576585779%_
                                               (lambda ()
                                                 (foldl cons
                                                        (cons (gx#core-quote-syntax
                                                               ':object)
                                                              (cons (gx#core-quote-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             ':t)
                            '()))
                _%head85762%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%K8576785785%_
                                               (lambda (_%rest85782%_
                                                        _%hd85783%_)
                                                 (if (gx#free-identifier=?
                                                      _%hd85783%_
                                                      ':t)
                                                     (foldl cons
                                                            (cons (gx#core-quote-syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           ':object)
                          _%tail85761%_)
                    _%head85762%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((__tmp160792
                                                            (cons _%hd85783%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%head85762%_)))
               (declare (not safe))
               (_%loop85759%_ _%rest85782%_ __tmp160792))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (if (pair? _%$%tail8576385771%_)
                                             (let ((_%$%hd8576885788%_
                                                    (##car _%$%tail8576385771%_))
                                                   (_%$%tl8576985790%_
                                                    (##cdr _%$%tail8576385771%_)))
                                               (let* ((_%hd85793%_
                                                       _%$%hd8576885788%_)
                                                      (_%rest85795%_
                                                       _%$%tl8576985790%_))
                                                 (declare (not safe))
                                                 (_%$%K8576785785%_
                                                  _%rest85795%_
                                                  _%hd85793%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else8576585779%_))))))))))
                    (let ((__obj160650 _%klass85742%_))
                      (if (##structure-direct-instance-of?
                           __obj160650
                           'gerbil/core#class-type-info::t)
                          (##unchecked-structure-set!
                           __obj160650
                           _%precedence-list85797%_
                           '8
                           '#f
                           '#f)
                          (class-slot-set!
                           gerbil/core/mop~MOP-2#class-type-info::t
                           __obj160650
                           'precedence-list
                           _%precedence-list85797%_)))
                    _%precedence-list85797%_))))))))
  (define gerbil/core/contract~ClassMeta#class-type-info::precedence-list
    gerbil/core/contract~ClassMeta#!class-precedence-list)
  (bind-method!
   gerbil/core/mop~MOP-2#class-type-info::t
   'precedence-list
   gerbil/core/contract~ClassMeta#class-type-info::precedence-list
   '#f)
  (define gerbil/core/contract~ClassMeta#meta-object-method-ref
    (lambda (_%meta85612%_ _%method85613%_)
      (let ((_%$%tab8561485616%_
             (let ((__obj160653 _%meta85612%_))
               (if (##structure-direct-instance-of?
                    __obj160653
                    'gerbil/core#meta-object::t)
                   (##unchecked-structure-ref __obj160653 '1 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#meta-object::t
                    __obj160653
                    'methods)))))
        (if _%$%tab8561485616%_
            (let ((_%tab85618%_ _%$%tab8561485616%_))
              (hash-get _%tab85618%_ _%method85613%_))
            '#f))))
  (define gerbil/core/contract~ClassMeta#get-meta-object-method
    (lambda (_%meta85606%_ _%method85607%_)
      (let ((_%$e85609%_
             (gerbil/core/contract~ClassMeta#meta-object-method-ref
              _%meta85606%_
              _%method85607%_)))
        (if _%$e85609%_
            _%$e85609%_
            (gerbil/core/contract~ClassMeta#get-meta-object-method-mixin
             _%meta85606%_
             _%method85607%_)))))
  (define gerbil/core/contract~ClassMeta#get-meta-object-method-mixin
    (lambda (_%meta85555%_ _%method85556%_)
      (let ((_%$e85558%_ (method-ref _%meta85555%_ 'precedence-list)))
        (if _%$e85558%_
            (let _%loop85563%_ ((_%rest85565%_ (_%$e85558%_ _%meta85555%_)))
              (let* ((_%$%rest8556685574%_ _%rest85565%_)
                     (_%$%else8556885582%_ (lambda () '#f))
                     (_%$%K8557085593%_
                      (lambda (_%rest85585%_ _%klass85586%_)
                        (let* ((_%meta85588%_
                                (gx#syntax-local-value _%klass85586%_))
                               (_%$e85590%_
                                (if (let ()
                                      (declare (not safe))
                                      (class-instance?
                                       gerbil/core/mop~MOP-2#meta-object::t
                                       _%meta85588%_))
                                    (gerbil/core/contract~ClassMeta#meta-object-method-ref
                                     _%meta85588%_
                                     _%method85556%_)
                                    '#f)))
                          (if _%$e85590%_
                              _%$e85590%_
                              (let ()
                                (declare (not safe))
                                (_%loop85563%_ _%rest85585%_)))))))
                (if (pair? _%$%rest8556685574%_)
                    (let ((_%$%hd8557185596%_ (##car _%$%rest8556685574%_))
                          (_%$%tl8557285598%_ (##cdr _%$%rest8556685574%_)))
                      (let* ((_%klass85601%_ _%$%hd8557185596%_)
                             (_%rest85603%_ _%$%tl8557285598%_))
                        (declare (not safe))
                        (_%$%K8557085593%_ _%rest85603%_ _%klass85601%_)))
                    (let () (declare (not safe)) (_%$%else8556885582%_)))))
            '#f))))
  (define gerbil/core/contract~ClassMeta#call-meta-object
    (lambda (_%meta85545%_ _%method85546%_ . _%args85547%_)
      (let ((_%$e85549%_
             (gerbil/core/contract~ClassMeta#get-meta-object-method
              _%meta85545%_
              _%method85546%_)))
        (if _%$e85549%_
            (apply _%$e85549%_ _%meta85545%_ _%args85547%_)
            (error '"missing meta object method"
                   'meta-object:
                   _%meta85545%_
                   'method:
                   'method))))))
