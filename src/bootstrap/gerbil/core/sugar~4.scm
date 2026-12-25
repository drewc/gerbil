(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-quote|
    (lambda (_%$stx19085%_)
      (let* ((_%$%g1908919103%_
              (lambda (_%$%g1909019099%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1909019099%_)))
             (_%$%g1908819145%_
              (lambda (_%$%g1909019107%_)
                (if (gx#stx-pair? _%$%g1909019107%_)
                    (let ((_%$%e1909219110%_ (gx#syntax-e _%$%g1909019107%_)))
                      (let ((_%$%hd1909319114%_ (##car _%$%e1909219110%_))
                            (_%$%tl1909419117%_ (##cdr _%$%e1909219110%_)))
                        (if (gx#stx-pair? _%$%tl1909419117%_)
                            (let ((_%$%e1909519120%_
                                   (gx#syntax-e _%$%tl1909419117%_)))
                              (let ((_%$%hd1909619124%_
                                     (##car _%$%e1909519120%_))
                                    (_%$%tl1909719127%_
                                     (##cdr _%$%e1909519120%_)))
                                (if (gx#stx-null? _%$%tl1909719127%_)
                                    (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%hd1909619124%_ '()))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1908919103%_ _%$%g1909019107%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1908919103%_ _%$%g1909019107%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1908919103%_ _%$%g1909019107%_))))))
        (declare (not safe))
        (_%$%g1908819145%_ _%$stx19085%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-list|
    (lambda (_%$stx19149%_)
      (let* ((_%$%g1915319173%_
              (lambda (_%$%g1915419169%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1915419169%_)))
             (_%$%g1915219242%_
              (lambda (_%$%g1915419177%_)
                (if (gx#stx-pair? _%$%g1915419177%_)
                    (let ((_%$%e1915619180%_ (gx#syntax-e _%$%g1915419177%_)))
                      (let ((_%$%hd1915719184%_ (##car _%$%e1915619180%_))
                            (_%$%tl1915819187%_ (##cdr _%$%e1915619180%_)))
                        (if (gx#stx-pair/null? _%$%tl1915819187%_)
                            (let ((_g24085_
                                   (gx#syntax-split-splice
                                    _%$%tl1915819187%_
                                    '0)))
                              (begin
                                (let ((_g24086_
                                       (if (##values? _g24085_)
                                           (##values-length _g24085_)
                                           1)))
                                  (if (not (##fx= _g24086_ 2))
                                      (error "Context expects 2 values"
                                             _g24086_)))
                                (let ((_%$%target1915919190%_
                                       (##values-ref _g24085_ 0))
                                      (_%$%tl1916119193%_
                                       (##values-ref _g24085_ 1)))
                                  (if (gx#stx-null? _%$%tl1916119193%_)
                                      (letrec ((_%$%loop1916219196%_
                                                (lambda (_%$%hd1916019200%_
                                                         _%$%x1916619203%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd1916019200%_)
                                                      (let ((_%$%e1916319205%_
                                                             (gx#syntax-e
                                                              _%$%hd1916019200%_)))
                                                        (let ((_%$%lp-hd1916419209%_
                                                               (##car _%$%e1916319205%_))
                                                              (_%$%lp-tl1916519212%_
                                                               (##cdr _%$%e1916319205%_)))
                                                          (let ((__tmp24087
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd1916419209%_ _%$%x1916619203%_)))
                    (declare (not safe))
                    (_%$%loop1916219196%_ _%$%lp-tl1916519212%_ __tmp24087))))
              (let ((_%$%x1916719215%_ (reverse _%$%x1916619203%_)))
                (cons (gx#datum->syntax '#f 'list)
                      (foldr (lambda (_%$%g1923319236%_ _%$%g1923419239%_)
                               (cons _%$%g1923319236%_ _%$%g1923419239%_))
                             '()
                             _%$%x1916719215%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop1916219196%_
                                           _%$%target1915919190%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1915319173%_
                                         _%$%g1915419177%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1915319173%_ _%$%g1915419177%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1915319173%_ _%$%g1915419177%_))))))
        (declare (not safe))
        (_%$%g1915219242%_ _%$stx19149%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-list*|
    (lambda (_%$stx19247%_)
      (let* ((_%$%g1925119275%_
              (lambda (_%$%g1925219271%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1925219271%_)))
             (_%$%g1925019358%_
              (lambda (_%$%g1925219279%_)
                (if (gx#stx-pair? _%$%g1925219279%_)
                    (let ((_%$%e1925519282%_ (gx#syntax-e _%$%g1925219279%_)))
                      (let ((_%$%hd1925619286%_ (##car _%$%e1925519282%_))
                            (_%$%tl1925719289%_ (##cdr _%$%e1925519282%_)))
                        (if (gx#stx-pair? _%$%tl1925719289%_)
                            (let ((_%$%e1925819292%_
                                   (gx#syntax-e _%$%tl1925719289%_)))
                              (let ((_%$%hd1925919296%_
                                     (##car _%$%e1925819292%_))
                                    (_%$%tl1926019299%_
                                     (##cdr _%$%e1925819292%_)))
                                (if (gx#stx-pair/null? _%$%tl1926019299%_)
                                    (let ((_g24088_
                                           (gx#syntax-split-splice
                                            _%$%tl1926019299%_
                                            '0)))
                                      (begin
                                        (let ((_g24089_
                                               (if (##values? _g24088_)
                                                   (##values-length _g24088_)
                                                   1)))
                                          (if (not (##fx= _g24089_ 2))
                                              (error "Context expects 2 values"
                                                     _g24089_)))
                                        (let ((_%$%target1926119302%_
                                               (##values-ref _g24088_ 0))
                                              (_%$%tl1926319305%_
                                               (##values-ref _g24088_ 1)))
                                          (if (gx#stx-null? _%$%tl1926319305%_)
                                              (letrec ((_%$%loop1926419308%_
                                                        (lambda (_%$%hd1926219312%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%y1926819315%_)
                  (if (gx#stx-pair? _%$%hd1926219312%_)
                      (let ((_%$%e1926519317%_
                             (gx#syntax-e _%$%hd1926219312%_)))
                        (let ((_%$%lp-hd1926619321%_ (##car _%$%e1926519317%_))
                              (_%$%lp-tl1926719324%_
                               (##cdr _%$%e1926519317%_)))
                          (let ((__tmp24090
                                 (cons _%$%lp-hd1926619321%_
                                       _%$%y1926819315%_)))
                            (declare (not safe))
                            (_%$%loop1926419308%_
                             _%$%lp-tl1926719324%_
                             __tmp24090))))
                      (let ((_%$%y1926919327%_ (reverse _%$%y1926819315%_)))
                        (cons (gx#datum->syntax '#f 'cons*)
                              (cons _%$%hd1925919296%_
                                    (foldr (lambda (_%$%g1934919352%_
                                                    _%$%g1935019355%_)
                                             (cons _%$%g1934919352%_
                                                   _%$%g1935019355%_))
                                           '()
                                           _%$%y1926919327%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop1926419308%_
                                                   _%$%target1926119302%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1925119275%_
                                                 _%$%g1925219279%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1925119275%_ _%$%g1925219279%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1925119275%_ _%$%g1925219279%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1925119275%_ _%$%g1925219279%_))))))
        (declare (not safe))
        (_%$%g1925019358%_ _%$stx19247%_))))
  (define |gerbil/core/sugar~QuasiquoteRuntime[:0:]#qq-append|
    (lambda (_%$stx19363%_)
      (let* ((_%$%g1936719387%_
              (lambda (_%$%g1936819383%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g1936819383%_)))
             (_%$%g1936619456%_
              (lambda (_%$%g1936819391%_)
                (if (gx#stx-pair? _%$%g1936819391%_)
                    (let ((_%$%e1937019394%_ (gx#syntax-e _%$%g1936819391%_)))
                      (let ((_%$%hd1937119398%_ (##car _%$%e1937019394%_))
                            (_%$%tl1937219401%_ (##cdr _%$%e1937019394%_)))
                        (if (gx#stx-pair/null? _%$%tl1937219401%_)
                            (let ((_g24091_
                                   (gx#syntax-split-splice
                                    _%$%tl1937219401%_
                                    '0)))
                              (begin
                                (let ((_g24092_
                                       (if (##values? _g24091_)
                                           (##values-length _g24091_)
                                           1)))
                                  (if (not (##fx= _g24092_ 2))
                                      (error "Context expects 2 values"
                                             _g24092_)))
                                (let ((_%$%target1937319404%_
                                       (##values-ref _g24091_ 0))
                                      (_%$%tl1937519407%_
                                       (##values-ref _g24091_ 1)))
                                  (if (gx#stx-null? _%$%tl1937519407%_)
                                      (letrec ((_%$%loop1937619410%_
                                                (lambda (_%$%hd1937419414%_
                                                         _%$%x1938019417%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd1937419414%_)
                                                      (let ((_%$%e1937719419%_
                                                             (gx#syntax-e
                                                              _%$%hd1937419414%_)))
                                                        (let ((_%$%lp-hd1937819423%_
                                                               (##car _%$%e1937719419%_))
                                                              (_%$%lp-tl1937919426%_
                                                               (##cdr _%$%e1937719419%_)))
                                                          (let ((__tmp24093
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd1937819423%_ _%$%x1938019417%_)))
                    (declare (not safe))
                    (_%$%loop1937619410%_ _%$%lp-tl1937919426%_ __tmp24093))))
              (let ((_%$%x1938119429%_ (reverse _%$%x1938019417%_)))
                (cons (gx#datum->syntax '#f 'append)
                      (foldr (lambda (_%$%g1944719450%_ _%$%g1944819453%_)
                               (cons _%$%g1944719450%_ _%$%g1944819453%_))
                             '()
                             _%$%x1938119429%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop1937619410%_
                                           _%$%target1937319404%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1936719387%_
                                         _%$%g1936819391%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1936719387%_ _%$%g1936819391%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1936719387%_ _%$%g1936819391%_))))))
        (declare (not safe))
        (_%$%g1936619456%_ _%$stx19363%_)))))
