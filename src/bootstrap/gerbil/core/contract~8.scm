(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~ClassMeta[1]#meta-object-methods!|
    (lambda (_%meta85160%_)
      (let ((_%$e85163%_
             (let ((__obj160651 _%meta85160%_))
               (if (##structure-direct-instance-of?
                    __obj160651
                    'gerbil/core#meta-object::t)
                   (##unchecked-structure-ref __obj160651 '1 '#f '#f)
                   (class-slot-ref
                    gerbil/core/mop~MOP-2#meta-object::t
                    __obj160651
                    'methods)))))
        (if _%$e85163%_
            _%$e85163%_
            (let ((_%tab85169%_ (make-hash-table-eq)))
              (let ((__obj160652 _%meta85160%_))
                (if (##structure-direct-instance-of?
                     __obj160652
                     'gerbil/core#meta-object::t)
                    (##unchecked-structure-set!
                     __obj160652
                     _%tab85169%_
                     '1
                     '#f
                     '#f)
                    (class-slot-set!
                     gerbil/core/mop~MOP-2#meta-object::t
                     __obj160652
                     'methods
                     _%tab85169%_)))
              _%tab85169%_)))))
  (define |gerbil/core/contract~ClassMeta[:0:]#@call-meta-object|
    (lambda (_%stx85172%_)
      (let* ((_%$%g8517585206%_
              (lambda (_%$%g8517685202%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8517685202%_)))
             (_%$%g8517485318%_
              (lambda (_%$%g8517685210%_)
                (if (gx#stx-pair? _%$%g8517685210%_)
                    (let ((_%$%e8518085213%_ (gx#syntax-e _%$%g8517685210%_)))
                      (let ((_%$%hd8518185217%_ (##car _%$%e8518085213%_))
                            (_%$%tl8518285220%_ (##cdr _%$%e8518085213%_)))
                        (if (gx#stx-pair? _%$%tl8518285220%_)
                            (let ((_%$%e8518385223%_
                                   (gx#syntax-e _%$%tl8518285220%_)))
                              (let ((_%$%hd8518485227%_
                                     (##car _%$%e8518385223%_))
                                    (_%$%tl8518585230%_
                                     (##cdr _%$%e8518385223%_)))
                                (if (gx#stx-pair? _%$%tl8518585230%_)
                                    (let ((_%$%e8518685233%_
                                           (gx#syntax-e _%$%tl8518585230%_)))
                                      (let ((_%$%hd8518785237%_
                                             (##car _%$%e8518685233%_))
                                            (_%$%tl8518885240%_
                                             (##cdr _%$%e8518685233%_)))
                                        (if (gx#stx-pair? _%$%hd8518785237%_)
                                            (let ((_%$%e8518985243%_
                                                   (gx#syntax-e
                                                    _%$%hd8518785237%_)))
                                              (let ((_%$%hd8519085247%_
                                                     (##car _%$%e8518985243%_))
                                                    (_%$%tl8519185250%_
                                                     (##cdr _%$%e8518985243%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8519185250%_)
                                                    (let ((_g162036_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8519185250%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g162037_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g162036_)
                           (##values-length _g162036_)
                           1)))
                  (if (not (##fx= _g162037_ 2))
                      (error "Context expects 2 values" _g162037_)))
                (let ((_%$%target8519285253%_ (##values-ref _g162036_ 0))
                      (_%$%tl8519485256%_ (##values-ref _g162036_ 1)))
                  (if (gx#stx-null? _%$%tl8519485256%_)
                      (letrec ((_%$%loop8519585259%_
                                (lambda (_%$%hd8519385263%_
                                         _%$%arg8519985266%_)
                                  (if (gx#stx-pair? _%$%hd8519385263%_)
                                      (let ((_%$%e8519685268%_
                                             (gx#syntax-e _%$%hd8519385263%_)))
                                        (let ((_%$%lp-hd8519785272%_
                                               (##car _%$%e8519685268%_))
                                              (_%$%lp-tl8519885275%_
                                               (##cdr _%$%e8519685268%_)))
                                          (let ((__tmp162038
                                                 (cons _%$%lp-hd8519785272%_
                                                       _%$%arg8519985266%_)))
                                            (declare (not safe))
                                            (_%$%loop8519585259%_
                                             _%$%lp-tl8519885275%_
                                             __tmp162038))))
                                      (let ((_%$%arg8520085278%_
                                             (reverse _%$%arg8519985266%_)))
                                        (if (gx#stx-null? _%$%tl8518885240%_)
                                            (if (gx#identifier?
                                                 _%$%hd8519085247%_)
                                                (let ((_%meta85307%_
                                                       (gx#syntax-local-value
                                                        _%$%hd8518485227%_
                                                        false)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (class-instance?
                                                         gerbil/core/mop~MOP-2#meta-object::t
                                                         _%meta85307%_))
                                                      '#!void
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"not a meta-object"
                                                       _%stx85172%_
                                                       _%$%hd8518485227%_
                                                       _%meta85307%_))
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'let)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'meta)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         'syntax-local-value)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'syntax)
                                                    (cons _%$%hd8518485227%_
                                                          '()))
                                              '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'call-meta-object)
                                  (cons (gx#datum->syntax '#f 'meta)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'quote)
                                                    (cons _%$%hd8519085247%_
                                                          '()))
                                              (foldr (lambda (_%$%g8530985312%_
                                                              _%$%g8531085315%_)
                                                       (cons _%$%g8530985312%_
                                                             _%$%g8531085315%_))
                                                     '()
                                                     _%$%arg8520085278%_))))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g8517585206%_
                                                   _%$%g8517685210%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8517585206%_
                                               _%$%g8517685210%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8519585259%_ _%$%target8519285253%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8517585206%_ _%$%g8517685210%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8517585206%_
                                                       _%$%g8517685210%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8517585206%_
                                               _%$%g8517685210%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8517585206%_ _%$%g8517685210%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8517585206%_ _%$%g8517685210%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8517585206%_ _%$%g8517685210%_))))))
        (declare (not safe))
        (_%$%g8517485318%_ _%stx85172%_))))
  (define |gerbil/core/contract~ClassMeta[:0:]#defmethod-for-meta|
    (lambda (_%stx85323%_)
      (let* ((_%$%g8532685371%_
              (lambda (_%$%g8532785367%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g8532785367%_)))
             (_%$%g8532585539%_
              (lambda (_%$%g8532785375%_)
                (if (gx#stx-pair? _%$%g8532785375%_)
                    (let ((_%$%e8533385378%_ (gx#syntax-e _%$%g8532785375%_)))
                      (let ((_%$%hd8533485382%_ (##car _%$%e8533385378%_))
                            (_%$%tl8533585385%_ (##cdr _%$%e8533385378%_)))
                        (if (gx#stx-pair? _%$%tl8533585385%_)
                            (let ((_%$%e8533685388%_
                                   (gx#syntax-e _%$%tl8533585385%_)))
                              (let ((_%$%hd8533785392%_
                                     (##car _%$%e8533685388%_))
                                    (_%$%tl8533885395%_
                                     (##cdr _%$%e8533685388%_)))
                                (if (gx#stx-pair? _%$%tl8533885395%_)
                                    (let ((_%$%e8533985398%_
                                           (gx#syntax-e _%$%tl8533885395%_)))
                                      (let ((_%$%hd8534085402%_
                                             (##car _%$%e8533985398%_))
                                            (_%$%tl8534185405%_
                                             (##cdr _%$%e8533985398%_)))
                                        (if (gx#stx-pair? _%$%hd8534085402%_)
                                            (let ((_%$%e8534285408%_
                                                   (gx#syntax-e
                                                    _%$%hd8534085402%_)))
                                              (let ((_%$%hd8534385412%_
                                                     (##car _%$%e8534285408%_))
                                                    (_%$%tl8534485415%_
                                                     (##cdr _%$%e8534285408%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8534485415%_)
                                                    (let ((_g162039_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8534485415%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g162040_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g162039_)
                           (##values-length _g162039_)
                           1)))
                  (if (not (##fx= _g162040_ 2))
                      (error "Context expects 2 values" _g162040_)))
                (let ((_%$%target8534585418%_ (##values-ref _g162039_ 0))
                      (_%$%tl8534785421%_ (##values-ref _g162039_ 1)))
                  (if (gx#stx-null? _%$%tl8534785421%_)
                      (letrec ((_%$%loop8534885424%_
                                (lambda (_%$%hd8534685428%_
                                         _%$%arg8535285431%_)
                                  (if (gx#stx-pair? _%$%hd8534685428%_)
                                      (let ((_%$%e8534985433%_
                                             (gx#syntax-e _%$%hd8534685428%_)))
                                        (let ((_%$%lp-hd8535085437%_
                                               (##car _%$%e8534985433%_))
                                              (_%$%lp-tl8535185440%_
                                               (##cdr _%$%e8534985433%_)))
                                          (let ((__tmp162041
                                                 (cons _%$%lp-hd8535085437%_
                                                       _%$%arg8535285431%_)))
                                            (declare (not safe))
                                            (_%$%loop8534885424%_
                                             _%$%lp-tl8535185440%_
                                             __tmp162041))))
                                      (let ((_%$%arg8535385443%_
                                             (reverse _%$%arg8535285431%_)))
                                        (if (gx#stx-pair? _%$%tl8534185405%_)
                                            (let ((_%$%e8535485446%_
                                                   (gx#syntax-e
                                                    _%$%tl8534185405%_)))
                                              (let ((_%$%hd8535585450%_
                                                     (##car _%$%e8535485446%_))
                                                    (_%$%tl8535685453%_
                                                     (##cdr _%$%e8535485446%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl8535685453%_)
                                                    (let ((_g162042_
                                                           (gx#syntax-split-splice
                                                            _%$%tl8535685453%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g162043_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g162042_)
                           (##values-length _g162042_)
                           1)))
                  (if (not (##fx= _g162043_ 2))
                      (error "Context expects 2 values" _g162043_)))
                (let ((_%$%target8535785456%_ (##values-ref _g162042_ 0))
                      (_%$%tl8535985459%_ (##values-ref _g162042_ 1)))
                  (if (gx#stx-null? _%$%tl8535985459%_)
                      (letrec ((_%$%loop8536085462%_
                                (lambda (_%$%hd8535885466%_
                                         _%$%rest8536485469%_)
                                  (if (gx#stx-pair? _%$%hd8535885466%_)
                                      (let ((_%$%e8536185471%_
                                             (gx#syntax-e _%$%hd8535885466%_)))
                                        (let ((_%$%lp-hd8536285475%_
                                               (##car _%$%e8536185471%_))
                                              (_%$%lp-tl8536385478%_
                                               (##cdr _%$%e8536185471%_)))
                                          (let ((__tmp162044
                                                 (cons _%$%lp-hd8536285475%_
                                                       _%$%rest8536485469%_)))
                                            (declare (not safe))
                                            (_%$%loop8536085462%_
                                             _%$%lp-tl8536385478%_
                                             __tmp162044))))
                                      (let ((_%$%rest8536585481%_
                                             (reverse _%$%rest8536485469%_)))
                                        (if (gx#identifier? _%$%hd8534385412%_)
                                            (let ((_%meta85520%_
                                                   (gx#syntax-local-value
                                                    _%$%hd8533785392%_
                                                    false)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (class-instance?
                                                     gerbil/core/mop~MOP-2#meta-object::t
                                                     _%meta85520%_))
                                                  '#!void
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"not a meta-object"
                                                   _%stx85323%_
                                                   _%$%hd8533785392%_
                                                   _%meta85520%_))
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin-syntax)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'let)
                        (cons (cons (gx#datum->syntax '#f 'tab)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'meta-object-methods!)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'syntax-local-value)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'syntax)
                                (cons _%$%hd8533785392%_ '()))
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'hash-put!)
                                          (cons (gx#datum->syntax '#f 'tab)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd8534385412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons (cons (gx#datum->syntax '#f 'lambda)
                          (cons (foldr (lambda (_%$%g8552285527%_
                                                _%$%g8552385530%_)
                                         (cons _%$%g8552285527%_
                                               _%$%g8552385530%_))
                                       '()
                                       _%$%arg8535385443%_)
                                (cons _%$%hd8535585450%_
                                      (foldr (lambda (_%$%g8552485533%_
                                                      _%$%g8552585536%_)
                                               (cons _%$%g8552485533%_
                                                     _%$%g8552585536%_))
                                             '()
                                             _%$%rest8536585481%_))))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8532685371%_
                                               _%$%g8532785375%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8536085462%_ _%$%target8535785456%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8532685371%_ _%$%g8532785375%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8532685371%_
                                                       _%$%g8532785375%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8532685371%_
                                               _%$%g8532785375%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop8534885424%_ _%$%target8534585418%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g8532685371%_ _%$%g8532785375%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g8532685371%_
                                                       _%$%g8532785375%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g8532685371%_
                                               _%$%g8532785375%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g8532685371%_ _%$%g8532785375%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g8532685371%_ _%$%g8532785375%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g8532685371%_ _%$%g8532785375%_))))))
        (declare (not safe))
        (_%$%g8532585539%_ _%stx85323%_)))))
