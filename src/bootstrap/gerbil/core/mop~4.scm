(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-5[1]#generate-simple-system-class|
    (lambda (_%stx30184%_ _%klass30186%_)
      (|gerbil/core/mop~MOP-5[1]#emit-system-class|
       _%stx30184%_
       _%klass30186%_
       '()
       '())))
  (define |gerbil/core/mop~MOP-5[1]#generate-system-class-with-fields|
    (lambda (_%stx30141%_ _%klass30143%_ _%fields30144%_)
      (let* ((_%fields30176%_
              (let _%loop30146%_ ((_%rest30149%_ _%fields30144%_)
                                  (_%normalized30151%_ '()))
                (if (pair? _%rest30149%_)
                    (let ((_%field30153%_ (##car _%rest30149%_))
                          (_%rest30155%_ (##cdr _%rest30149%_)))
                      (if (memq _%field30153%_ _%rest30155%_)
                          (let ((_%$e30157%_
                                 (agetq _%field30153%_ _%normalized30151%_)))
                            (if _%$e30157%_
                                (let* ((_%normalized-field30164%_
                                        (make-symbol '"super-" _%$e30157%_))
                                       (__tmp31058
                                        (cons (cons _%field30153%_
                                                    _%normalized-field30164%_)
                                              _%normalized30151%_)))
                                  (declare (not safe))
                                  (_%loop30146%_ _%rest30155%_ __tmp31058))
                                (let* ((_%normalized-field30169%_
                                        (make-symbol '"super-" _%field30153%_))
                                       (__tmp31059
                                        (cons (cons _%field30153%_
                                                    _%normalized-field30169%_)
                                              _%normalized30151%_)))
                                  (declare (not safe))
                                  (_%loop30146%_ _%rest30155%_ __tmp31059))))
                          (let ((__tmp31060
                                 (cons (cons _%field30153%_ _%field30153%_)
                                       _%normalized30151%_)))
                            (declare (not safe))
                            (_%loop30146%_ _%rest30155%_ __tmp31060))))
                    (foldl (lambda (_%n30172%_ _%r30174%_)
                             (cons (cdr _%n30172%_) _%r30174%_))
                           '()
                           _%normalized30151%_))))
             (_%field-offsets30179%_ (##iota (length _%fields30176%_) '1)))
        (|gerbil/core/mop~MOP-5[1]#emit-system-class|
         _%stx30141%_
         _%klass30143%_
         _%fields30176%_
         _%field-offsets30179%_))))
  (define |gerbil/core/mop~MOP-5[1]#emit-system-class|
    (lambda (_%stx29790%_
             _%klass29792%_
             _%fields29793%_
             _%field-offsets29794%_)
      (let* ((_%$%g2979629868%_
              (lambda (_%$%g2979729864%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g2979729864%_)))
             (_%$%g2979530137%_
              (lambda (_%$%g2979729872%_)
                (if (gx#stx-pair? _%$%g2979729872%_)
                    (let ((_%$%e2980629875%_ (gx#syntax-e _%$%g2979729872%_)))
                      (let ((_%$%hd2980729879%_ (##car _%$%e2980629875%_))
                            (_%$%tl2980829882%_ (##cdr _%$%e2980629875%_)))
                        (if (gx#stx-pair? _%$%tl2980829882%_)
                            (let ((_%$%e2980929885%_
                                   (gx#syntax-e _%$%tl2980829882%_)))
                              (let ((_%$%hd2981029889%_
                                     (##car _%$%e2980929885%_))
                                    (_%$%tl2981129892%_
                                     (##cdr _%$%e2980929885%_)))
                                (if (gx#stx-pair? _%$%tl2981129892%_)
                                    (let ((_%$%e2981229895%_
                                           (gx#syntax-e _%$%tl2981129892%_)))
                                      (let ((_%$%hd2981329899%_
                                             (##car _%$%e2981229895%_))
                                            (_%$%tl2981429902%_
                                             (##cdr _%$%e2981229895%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%hd2981329899%_)
                                            (let ((_g31061_
                                                   (gx#syntax-split-splice
                                                    _%$%hd2981329899%_
                                                    '0)))
                                              (begin
                                                (let ((_g31062_
                                                       (if (##values? _g31061_)
                                                           (##values-length
                                                            _g31061_)
                                                           1)))
                                                  (if (not (##fx= _g31062_ 2))
                                                      (error "Context expects 2 values"
                                                             _g31062_)))
                                                (let ((_%$%target2981529905%_
                                                       (##values-ref
                                                        _g31061_
                                                        0))
                                                      (_%$%tl2981729908%_
                                                       (##values-ref
                                                        _g31061_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2981729908%_)
                                                      (letrec ((_%$%loop2981829911%_
                                                                (lambda (_%$%hd2981629915%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%field2982229918%_)
                          (if (gx#stx-pair? _%$%hd2981629915%_)
                              (let ((_%$%e2981929920%_
                                     (gx#syntax-e _%$%hd2981629915%_)))
                                (let ((_%$%lp-hd2982029924%_
                                       (##car _%$%e2981929920%_))
                                      (_%$%lp-tl2982129927%_
                                       (##cdr _%$%e2981929920%_)))
                                  (let ((__tmp31063
                                         (cons _%$%lp-hd2982029924%_
                                               _%$%field2982229918%_)))
                                    (declare (not safe))
                                    (_%$%loop2981829911%_
                                     _%$%lp-tl2982129927%_
                                     __tmp31063))))
                              (let ((_%$%field2982329930%_
                                     (reverse _%$%field2982229918%_)))
                                (if (gx#stx-pair? _%$%tl2981429902%_)
                                    (let ((_%$%e2982429933%_
                                           (gx#syntax-e _%$%tl2981429902%_)))
                                      (let ((_%$%hd2982529937%_
                                             (##car _%$%e2982429933%_))
                                            (_%$%tl2982629940%_
                                             (##cdr _%$%e2982429933%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%hd2982529937%_)
                                            (let ((_g31064_
                                                   (gx#syntax-split-splice
                                                    _%$%hd2982529937%_
                                                    '0)))
                                              (begin
                                                (let ((_g31065_
                                                       (if (##values? _g31064_)
                                                           (##values-length
                                                            _g31064_)
                                                           1)))
                                                  (if (not (##fx= _g31065_ 2))
                                                      (error "Context expects 2 values"
                                                             _g31065_)))
                                                (let ((_%$%target2982729943%_
                                                       (##values-ref
                                                        _g31064_
                                                        0))
                                                      (_%$%tl2982929946%_
                                                       (##values-ref
                                                        _g31064_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl2982929946%_)
                                                      (letrec ((_%$%loop2983029949%_
                                                                (lambda (_%$%hd2982829953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%field-offset2983429956%_)
                          (if (gx#stx-pair? _%$%hd2982829953%_)
                              (let ((_%$%e2983129958%_
                                     (gx#syntax-e _%$%hd2982829953%_)))
                                (let ((_%$%lp-hd2983229962%_
                                       (##car _%$%e2983129958%_))
                                      (_%$%lp-tl2983329965%_
                                       (##cdr _%$%e2983129958%_)))
                                  (let ((__tmp31066
                                         (cons _%$%lp-hd2983229962%_
                                               _%$%field-offset2983429956%_)))
                                    (declare (not safe))
                                    (_%$%loop2983029949%_
                                     _%$%lp-tl2983329965%_
                                     __tmp31066))))
                              (let ((_%$%field-offset2983529968%_
                                     (reverse _%$%field-offset2983429956%_)))
                                (if (gx#stx-pair? _%$%tl2982629940%_)
                                    (let ((_%$%e2983629971%_
                                           (gx#syntax-e _%$%tl2982629940%_)))
                                      (let ((_%$%hd2983729975%_
                                             (##car _%$%e2983629971%_))
                                            (_%$%tl2983829978%_
                                             (##cdr _%$%e2983629971%_)))
                                        (if (gx#stx-pair? _%$%hd2983729975%_)
                                            (let ((_%$%e2983929981%_
                                                   (gx#syntax-e
                                                    _%$%hd2983729975%_)))
                                              (let ((_%$%hd2984029985%_
                                                     (##car _%$%e2983929981%_))
                                                    (_%$%tl2984129988%_
                                                     (##cdr _%$%e2983929981%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl2984129988%_)
                                                    (let ((_%$%e2984229991%_
                                                           (gx#syntax-e
                                                            _%$%tl2984129988%_)))
                                                      (let ((_%$%hd2984329995%_
                                                             (##car _%$%e2984229991%_))
                                                            (_%$%tl2984429998%_
                                                             (##cdr _%$%e2984229991%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl2984429998%_)
                                                            (let ((_%$%e2984530001%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl2984429998%_)))
                      (let ((_%$%hd2984630005%_ (##car _%$%e2984530001%_))
                            (_%$%tl2984730008%_ (##cdr _%$%e2984530001%_)))
                        (if (gx#stx-pair? _%$%tl2984730008%_)
                            (let ((_%$%e2984830011%_
                                   (gx#syntax-e _%$%tl2984730008%_)))
                              (let ((_%$%hd2984930015%_
                                     (##car _%$%e2984830011%_))
                                    (_%$%tl2985030018%_
                                     (##cdr _%$%e2984830011%_)))
                                (if (gx#stx-pair/null? _%$%hd2984930015%_)
                                    (let ((_g31067_
                                           (gx#syntax-split-splice
                                            _%$%hd2984930015%_
                                            '0)))
                                      (begin
                                        (let ((_g31068_
                                               (if (##values? _g31067_)
                                                   (##values-length _g31067_)
                                                   1)))
                                          (if (not (##fx= _g31068_ 2))
                                              (error "Context expects 2 values"
                                                     _g31068_)))
                                        (let ((_%$%target2985130021%_
                                               (##values-ref _g31067_ 0))
                                              (_%$%tl2985330024%_
                                               (##values-ref _g31067_ 1)))
                                          (if (gx#stx-null? _%$%tl2985330024%_)
                                              (letrec ((_%$%loop2985430027%_
                                                        (lambda (_%$%hd2985230031%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%super2985830034%_)
                  (if (gx#stx-pair? _%$%hd2985230031%_)
                      (let ((_%$%e2985530036%_
                             (gx#syntax-e _%$%hd2985230031%_)))
                        (let ((_%$%lp-hd2985630040%_ (##car _%$%e2985530036%_))
                              (_%$%lp-tl2985730043%_
                               (##cdr _%$%e2985530036%_)))
                          (let ((__tmp31069
                                 (cons _%$%lp-hd2985630040%_
                                       _%$%super2985830034%_)))
                            (declare (not safe))
                            (_%$%loop2985430027%_
                             _%$%lp-tl2985730043%_
                             __tmp31069))))
                      (let ((_%$%super2985930046%_
                             (reverse _%$%super2985830034%_)))
                        (if (gx#stx-pair? _%$%tl2985030018%_)
                            (let ((_%$%e2986030049%_
                                   (gx#syntax-e _%$%tl2985030018%_)))
                              (let ((_%$%hd2986130053%_
                                     (##car _%$%e2986030049%_))
                                    (_%$%tl2986230056%_
                                     (##cdr _%$%e2986030049%_)))
                                (if (gx#stx-null? _%$%tl2986230056%_)
                                    (if (gx#stx-null? _%$%tl2983829978%_)
                                        (gx#stx-wrap-source
                                         (cons (gx#datum->syntax
                                                '#f
                                                'defsyntax)
                                               (cons _%$%hd2984329995%_
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'make-class-type-info)
                         (cons 'id:
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%hd2980729879%_ '()))
                                     (cons 'name:
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'quote)
                                                       (cons _%$%hd2981029889%_
                                                             '()))
                                                 (cons 'type-identifier:
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote-syntax)
                           (cons _%$%hd2984329995%_ '()))
                     (cons 'super:
                           (cons (cons (gx#datum->syntax '#f '@list)
                                       (foldr (lambda (_%$%g3011730123%_
                                                       _%$%g3011830126%_)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote-syntax)
                                                            (cons _%$%g3011730123%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%$%g3011830126%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%super2985930046%_))
                                 (cons 'slots:
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '@list)
                                                   '())
                                             (cons 'system?:
                                                   (cons '#t
                                                         (cons 'type-descriptor:
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'quote-syntax)
                                   (cons _%$%hd2984630005%_ '()))
                             (cons 'predicate:
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%hd2986130053%_ '()))
                                         (cons 'accessors:
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            '@list)
                                                           '())
                                                     (cons 'mutators:
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                '@list)
                               '())
                         (cons 'unchecked-accessors:
                               (cons (cons (gx#datum->syntax '#f '@list) '())
                                     (cons 'unchecked-mutators:
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       '())
                                                 (cons 'slot-offsets:
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '@list)
                           (begin
                             (gx#syntax-check-splice-targets
                              _%$%field-offset2983529968%_
                              _%$%field2982329930%_)
                             (foldr (lambda (_%$%g3011930129%_
                                             _%$%g3012030132%_
                                             _%$%g3012130134%_)
                                      (cons (cons (gx#datum->syntax '#f '@list)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'quote)
                                                              (cons _%$%g3012030132%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons ':: (cons _%$%g3011930129%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%$%g3012130134%_))
                                    '()
                                    _%$%field-offset2983529968%_
                                    _%$%field2982329930%_)))
                     '())))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (gx#stx-source _%stx29790%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2979629868%_
                                           _%$%g2979729872%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2979629868%_ _%$%g2979729872%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2979629868%_ _%$%g2979729872%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop2985430027%_
                                                   _%$%target2985130021%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g2979629868%_
                                                 _%$%g2979729872%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2979629868%_ _%$%g2979729872%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2979629868%_ _%$%g2979729872%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2979629868%_ _%$%g2979729872%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g2979629868%_
                                                       _%$%g2979729872%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2979629868%_
                                               _%$%g2979729872%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2979629868%_
                                       _%$%g2979729872%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop2983029949%_ _%$%target2982729943%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g2979629868%_ _%$%g2979729872%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2979629868%_
                                               _%$%g2979729872%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2979629868%_
                                       _%$%g2979729872%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop2981829911%_ _%$%target2981529905%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g2979629868%_ _%$%g2979729872%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g2979629868%_
                                               _%$%g2979729872%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g2979629868%_ _%$%g2979729872%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2979629868%_ _%$%g2979729872%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g2979629868%_ _%$%g2979729872%_)))))
             (__tmp31070
              (list (class-type-id _%klass29792%_)
                    (class-type-name _%klass29792%_)
                    _%fields29793%_
                    _%field-offsets29794%_
                    _%stx29790%_)))
        (declare (not safe))
        (_%$%g2979530137%_ __tmp31070))))
  (define |gerbil/core/mop~MOP-5[:0:]#defsystem-class-info|
    (lambda (_%stx30191%_)
      (let* ((_%$%g3019430229%_
              (lambda (_%$%g3019530225%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g3019530225%_)))
             (_%$%g3019330372%_
              (lambda (_%$%g3019530233%_)
                (if (gx#stx-pair? _%$%g3019530233%_)
                    (let ((_%$%e3020030236%_ (gx#syntax-e _%$%g3019530233%_)))
                      (let ((_%$%hd3020130240%_ (##car _%$%e3020030236%_))
                            (_%$%tl3020230243%_ (##cdr _%$%e3020030236%_)))
                        (if (gx#stx-pair? _%$%tl3020230243%_)
                            (let ((_%$%e3020330246%_
                                   (gx#syntax-e _%$%tl3020230243%_)))
                              (let ((_%$%hd3020430250%_
                                     (##car _%$%e3020330246%_))
                                    (_%$%tl3020530253%_
                                     (##cdr _%$%e3020330246%_)))
                                (if (gx#stx-pair? _%$%tl3020530253%_)
                                    (let ((_%$%e3020630256%_
                                           (gx#syntax-e _%$%tl3020530253%_)))
                                      (let ((_%$%hd3020730260%_
                                             (##car _%$%e3020630256%_))
                                            (_%$%tl3020830263%_
                                             (##cdr _%$%e3020630256%_)))
                                        (if (gx#stx-pair? _%$%tl3020830263%_)
                                            (let ((_%$%e3020930266%_
                                                   (gx#syntax-e
                                                    _%$%tl3020830263%_)))
                                              (let ((_%$%hd3021030270%_
                                                     (##car _%$%e3020930266%_))
                                                    (_%$%tl3021130273%_
                                                     (##cdr _%$%e3020930266%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd3021030270%_)
                                                    (let ((_g31071_
                                                           (gx#syntax-split-splice
                                                            _%$%hd3021030270%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g31072_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g31071_)
                           (##values-length _g31071_)
                           1)))
                  (if (not (##fx= _g31072_ 2))
                      (error "Context expects 2 values" _g31072_)))
                (let ((_%$%target3021230276%_ (##values-ref _g31071_ 0))
                      (_%$%tl3021430279%_ (##values-ref _g31071_ 1)))
                  (if (gx#stx-null? _%$%tl3021430279%_)
                      (letrec ((_%$%loop3021530282%_
                                (lambda (_%$%hd3021330286%_
                                         _%$%super3021930289%_)
                                  (if (gx#stx-pair? _%$%hd3021330286%_)
                                      (let ((_%$%e3021630291%_
                                             (gx#syntax-e _%$%hd3021330286%_)))
                                        (let ((_%$%lp-hd3021730295%_
                                               (##car _%$%e3021630291%_))
                                              (_%$%lp-tl3021830298%_
                                               (##cdr _%$%e3021630291%_)))
                                          (let ((__tmp31073
                                                 (cons _%$%lp-hd3021730295%_
                                                       _%$%super3021930289%_)))
                                            (declare (not safe))
                                            (_%$%loop3021530282%_
                                             _%$%lp-tl3021830298%_
                                             __tmp31073))))
                                      (let ((_%$%super3022030301%_
                                             (reverse _%$%super3021930289%_)))
                                        (if (gx#stx-pair? _%$%tl3021130273%_)
                                            (let ((_%$%e3022130304%_
                                                   (gx#syntax-e
                                                    _%$%tl3021130273%_)))
                                              (let ((_%$%hd3022230308%_
                                                     (##car _%$%e3022130304%_))
                                                    (_%$%tl3022330311%_
                                                     (##cdr _%$%e3022130304%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl3022330311%_)
                                                    (if (and (gx#identifier?
                                                              _%$%hd3020430250%_)
                                                             (gx#identifier?
                                                              _%$%hd3020730260%_)
                                                             (andmap gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (foldr (lambda (_%$%g3034330346%_
                                             _%$%g3034430349%_)
                                      (cons _%$%g3034330346%_
                                            _%$%g3034430349%_))
                                    '()
                                    _%$%super3022030301%_))
                     (gx#identifier? _%$%hd3022230308%_))
                (let* ((_%klass30352%_ (gx#eval-syntax _%$%hd3020730260%_))
                       (_%props30355%_ (class-type-properties _%klass30352%_))
                       (_%$e30360%_ (agetq 'system-type: _%props30355%_)))
                  (if _%$e30360%_
                      (let ((_%fields30367%_ (type-field-list _%$e30360%_)))
                        (|gerbil/core/mop~MOP-5[1]#generate-system-class-with-fields|
                         _%stx30191%_
                         _%klass30352%_
                         _%fields30367%_))
                      (|gerbil/core/mop~MOP-5[1]#generate-simple-system-class|
                       _%stx30191%_
                       _%klass30352%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g3019430229%_ _%$%g3019530233%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g3019430229%_
                                                       _%$%g3019530233%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g3019430229%_
                                               _%$%g3019530233%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop3021530282%_ _%$%target3021230276%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g3019430229%_ _%$%g3019530233%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g3019430229%_
                                                       _%$%g3019530233%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g3019430229%_
                                               _%$%g3019530233%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g3019430229%_ _%$%g3019530233%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g3019430229%_ _%$%g3019530233%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g3019430229%_ _%$%g3019530233%_))))))
        (declare (not safe))
        (_%$%g3019330372%_ _%stx30191%_)))))
