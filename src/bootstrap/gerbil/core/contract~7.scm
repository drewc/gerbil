(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~ContractRules[:0:]#maybe|
    (lambda (_%$stx84696%_)
      (let* ((_%$%g8470084714%_
              (lambda (_%$%g8470184710%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8470184710%_)))
             (_%$%g8469984756%_
              (lambda (_%$%g8470184718%_)
                (if (gx#stx-pair? _%$%g8470184718%_)
                    (let ((_%$%e8470384721%_ (gx#syntax-e _%$%g8470184718%_)))
                      (let ((_%$%hd8470484725%_ (##car _%$%e8470384721%_))
                            (_%$%tl8470584728%_ (##cdr _%$%e8470384721%_)))
                        (if (gx#stx-pair? _%$%tl8470584728%_)
                            (let ((_%$%e8470684731%_
                                   (gx#syntax-e _%$%tl8470584728%_)))
                              (let ((_%$%hd8470784735%_
                                     (##car _%$%e8470684731%_))
                                    (_%$%tl8470884738%_
                                     (##cdr _%$%e8470684731%_)))
                                (if (gx#stx-null? _%$%tl8470884738%_)
                                    (cons (gx#datum->syntax '#f '?)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'or)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'not)
                                                            (cons _%$%hd8470784735%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8470084714%_ _%$%g8470184718%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8470084714%_ _%$%g8470184718%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8470084714%_ _%$%g8470184718%_))))))
        (declare (not safe))
        (_%$%g8469984756%_ _%$stx84696%_))))
  (define |gerbil/core/contract~ContractRules[:0:]#in-range?|
    (lambda (_%$stx84760%_)
      (let* ((_%__stx151627151629%_ _%$stx84760%_)
             (_%$%g8476584794%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%__stx151627151629%_))))
        (let ((_%__kont151630151631%_
               (lambda (_%$%g8476784890%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8476784890%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
              (_%__kont151632151633%_
               (lambda (_%$%g8477884831%_ _%$%g8477984833%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx>=)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8477984833%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'fx<)
                         (cons (gx#datum->syntax '#f 'o)
                               (cons _%$%g8477884831%_ '())))
                   '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   '()))))))
          (let ((_%__match151672151673%_
                 (lambda (_%$%e8478084801%_
                          _%$%hd8478184805%_
                          _%$%tl8478284808%_
                          _%$%e8478384811%_
                          _%$%hd8478484815%_
                          _%$%tl8478584818%_)
                   (if (gx#stx-pair? _%$%tl8478584818%_)
                       (let ((_%$%e8478684821%_
                              (gx#syntax-e _%$%tl8478584818%_)))
                         (let ((_%$%tl8478884828%_ (##cdr _%$%e8478684821%_))
                               (_%$%hd8478784825%_ (##car _%$%e8478684821%_)))
                           (if (gx#stx-null? _%$%tl8478884828%_)
                               (_%__kont151632151633%_
                                _%$%hd8478784825%_
                                _%$%hd8478484815%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g8476584794%_)))))
                       (let () (declare (not safe)) (_%$%g8476584794%_))))))
            (if (gx#stx-pair? _%__stx151627151629%_)
                (let ((_%$%e8476884856%_ (gx#syntax-e _%__stx151627151629%_)))
                  (let ((_%$%tl8477084863%_ (##cdr _%$%e8476884856%_))
                        (_%$%hd8476984860%_ (##car _%$%e8476884856%_)))
                    (if (gx#stx-pair? _%$%tl8477084863%_)
                        (let ((_%$%e8477184866%_
                               (gx#syntax-e _%$%tl8477084863%_)))
                          (let ((_%$%tl8477384873%_ (##cdr _%$%e8477184866%_))
                                (_%$%hd8477284870%_ (##car _%$%e8477184866%_)))
                            (if (gx#stx-datum? _%$%hd8477284870%_)
                                (let ((_%$%e8477484876%_
                                       (gx#stx-e _%$%hd8477284870%_)))
                                  (if (equal? _%$%e8477484876%_ '#f)
                                      (if (gx#stx-pair? _%$%tl8477384873%_)
                                          (let ((_%$%e8477584880%_
                                                 (gx#syntax-e
                                                  _%$%tl8477384873%_)))
                                            (let ((_%$%tl8477784887%_
                                                   (##cdr _%$%e8477584880%_))
                                                  (_%$%hd8477684884%_
                                                   (##car _%$%e8477584880%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl8477784887%_)
                                                  (_%__kont151630151631%_
                                                   _%$%hd8477684884%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g8476584794%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g8476584794%_)))
                                      (_%__match151672151673%_
                                       _%$%e8476884856%_
                                       _%$%hd8476984860%_
                                       _%$%tl8477084863%_
                                       _%$%e8477184866%_
                                       _%$%hd8477284870%_
                                       _%$%tl8477384873%_)))
                                (_%__match151672151673%_
                                 _%$%e8476884856%_
                                 _%$%hd8476984860%_
                                 _%$%tl8477084863%_
                                 _%$%e8477184866%_
                                 _%$%hd8477284870%_
                                 _%$%tl8477384873%_))))
                        (let () (declare (not safe)) (_%$%g8476584794%_)))))
                (let () (declare (not safe)) (_%$%g8476584794%_))))))))
  (define |gerbil/core/contract~ContractRules[:0:]#in-range-inclusive?|
    (lambda (_%$stx84910%_)
      (let* ((_%__stx151683151685%_ _%$stx84910%_)
             (_%$%g8491584944%_
              (lambda ()
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%__stx151683151685%_))))
        (let ((_%__kont151686151687%_
               (lambda (_%$%g8491785040%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<=)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'o)
                         (cons _%$%g8491785040%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
              (_%__kont151688151689%_
               (lambda (_%$%g8492884981%_ _%$%g8492984983%_)
                 (cons (gx#datum->syntax '#f 'lambda)
                       (cons (cons (gx#datum->syntax '#f 'o) '())
                             (cons (cons (gx#datum->syntax '#f 'and)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'fixnum?)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'o)
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'fx<=)
                                                           (cons _%$%g8492984983%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (gx#datum->syntax '#f 'o)
                               (cons _%$%g8492884981%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '()))))))
          (let ((_%__match151728151729%_
                 (lambda (_%$%e8493084951%_
                          _%$%hd8493184955%_
                          _%$%tl8493284958%_
                          _%$%e8493384961%_
                          _%$%hd8493484965%_
                          _%$%tl8493584968%_)
                   (if (gx#stx-pair? _%$%tl8493584968%_)
                       (let ((_%$%e8493684971%_
                              (gx#syntax-e _%$%tl8493584968%_)))
                         (let ((_%$%tl8493884978%_ (##cdr _%$%e8493684971%_))
                               (_%$%hd8493784975%_ (##car _%$%e8493684971%_)))
                           (if (gx#stx-null? _%$%tl8493884978%_)
                               (_%__kont151688151689%_
                                _%$%hd8493784975%_
                                _%$%hd8493484965%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g8491584944%_)))))
                       (let () (declare (not safe)) (_%$%g8491584944%_))))))
            (if (gx#stx-pair? _%__stx151683151685%_)
                (let ((_%$%e8491885006%_ (gx#syntax-e _%__stx151683151685%_)))
                  (let ((_%$%tl8492085013%_ (##cdr _%$%e8491885006%_))
                        (_%$%hd8491985010%_ (##car _%$%e8491885006%_)))
                    (if (gx#stx-pair? _%$%tl8492085013%_)
                        (let ((_%$%e8492185016%_
                               (gx#syntax-e _%$%tl8492085013%_)))
                          (let ((_%$%tl8492385023%_ (##cdr _%$%e8492185016%_))
                                (_%$%hd8492285020%_ (##car _%$%e8492185016%_)))
                            (if (gx#stx-datum? _%$%hd8492285020%_)
                                (let ((_%$%e8492485026%_
                                       (gx#stx-e _%$%hd8492285020%_)))
                                  (if (equal? _%$%e8492485026%_ '#f)
                                      (if (gx#stx-pair? _%$%tl8492385023%_)
                                          (let ((_%$%e8492585030%_
                                                 (gx#syntax-e
                                                  _%$%tl8492385023%_)))
                                            (let ((_%$%tl8492785037%_
                                                   (##cdr _%$%e8492585030%_))
                                                  (_%$%hd8492685034%_
                                                   (##car _%$%e8492585030%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl8492785037%_)
                                                  (_%__kont151686151687%_
                                                   _%$%hd8492685034%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g8491584944%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g8491584944%_)))
                                      (_%__match151728151729%_
                                       _%$%e8491885006%_
                                       _%$%hd8491985010%_
                                       _%$%tl8492085013%_
                                       _%$%e8492185016%_
                                       _%$%hd8492285020%_
                                       _%$%tl8492385023%_)))
                                (_%__match151728151729%_
                                 _%$%e8491885006%_
                                 _%$%hd8491985010%_
                                 _%$%tl8492085013%_
                                 _%$%e8492185016%_
                                 _%$%hd8492285020%_
                                 _%$%tl8492385023%_))))
                        (let () (declare (not safe)) (_%$%g8491584944%_)))))
                (let () (declare (not safe)) (_%$%g8491584944%_))))))))
  (define |gerbil/core/contract~ContractRules[:0:]#one-of|
    (lambda (_%$stx85060%_)
      (let* ((_%$%g8506485084%_
              (lambda (_%$%g8506585080%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8506585080%_)))
             (_%$%g8506385153%_
              (lambda (_%$%g8506585088%_)
                (if (gx#stx-pair? _%$%g8506585088%_)
                    (let ((_%$%e8506785091%_ (gx#syntax-e _%$%g8506585088%_)))
                      (let ((_%$%hd8506885095%_ (##car _%$%e8506785091%_))
                            (_%$%tl8506985098%_ (##cdr _%$%e8506785091%_)))
                        (if (gx#stx-pair/null? _%$%tl8506985098%_)
                            (let ((_g162033_
                                   (gx#syntax-split-splice
                                    _%$%tl8506985098%_
                                    '0)))
                              (begin
                                (let ((_g162034_
                                       (if (##values? _g162033_)
                                           (##values-length _g162033_)
                                           1)))
                                  (if (not (##fx= _g162034_ 2))
                                      (error "Context expects 2 values"
                                             _g162034_)))
                                (let ((_%$%target8507085101%_
                                       (##values-ref _g162033_ 0))
                                      (_%$%tl8507285104%_
                                       (##values-ref _g162033_ 1)))
                                  (if (gx#stx-null? _%$%tl8507285104%_)
                                      (letrec ((_%$%loop8507385107%_
                                                (lambda (_%$%hd8507185111%_
                                                         _%$%val8507785114%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd8507185111%_)
                                                      (let ((_%$%e8507485116%_
                                                             (gx#syntax-e
                                                              _%$%hd8507185111%_)))
                                                        (let ((_%$%lp-hd8507585120%_
                                                               (##car _%$%e8507485116%_))
                                                              (_%$%lp-tl8507685123%_
                                                               (##cdr _%$%e8507485116%_)))
                                                          (let ((__tmp162035
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd8507585120%_ _%$%val8507785114%_)))
                    (declare (not safe))
                    (_%$%loop8507385107%_ _%$%lp-tl8507685123%_ __tmp162035))))
              (let ((_%$%val8507885126%_ (reverse _%$%val8507785114%_)))
                (cons (gx#datum->syntax '#f 'lambda)
                      (cons (cons (gx#datum->syntax '#f 'o) '())
                            (cons (cons (gx#datum->syntax '#f 'or)
                                        (foldr (lambda (_%$%g8514485147%_
                                                        _%$%g8514585150%_)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'eq?)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'o)
                           (cons (cons (gx#datum->syntax '#f 'quasiquote)
                                       (cons _%$%g8514485147%_ '()))
                                 '())))
               _%$%g8514585150%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()
                                               _%$%val8507885126%_))
                                  '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop8507385107%_
                                           _%$%target8507085101%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g8506485084%_
                                         _%$%g8506585088%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8506485084%_ _%$%g8506585088%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8506485084%_ _%$%g8506585088%_))))))
        (declare (not safe))
        (_%$%g8506385153%_ _%$stx85060%_)))))
