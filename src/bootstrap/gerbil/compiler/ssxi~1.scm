(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g487818_|
    (##structure
     gx#syntax-quote::t
     '@list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487823_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487830_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487840_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487842_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487844_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487846_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487848_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487850_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487852_|
    (##structure
     gx#syntax-quote::t
     ':
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487854_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487856_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487883_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487885_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487887_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487889_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g487891_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#declare-inference-rules|
      (lambda (_%$stx479582%_)
        (let* ((_%$%g479586479627%_
                (lambda (_%$%g479587479623%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g479587479623%_))))
               (_%$%g479585479766%_
                (lambda (_%$%g479587479631%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g479587479631%_))
                      (let ((_%$%e479591479634%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g479587479631%_))))
                        (let ((_%$%hd479592479638%_
                               (##car _%$%e479591479634%_))
                              (_%$%tl479593479641%_
                               (##cdr _%$%e479591479634%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl479593479641%_))
                              (let ((_g487780_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl479593479641%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target479594479644%_
                                         (##values-ref _g487780_ 0))
                                        (_%$%tl479596479647%_
                                         (##values-ref _g487780_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl479596479647%_))
                                        (letrec ((_%$%loop479597479650%_
                                                  (lambda (_%$%hd479595479654%_
                                                           _%$%premise479601479657%_
                                                           _%$%head479602479658%_
                                                           _%$%name479603479659%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd479595479654%_))
                                                        (let ((_%$%e479598479661%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd479595479654%_))))
                  (let ((_%$%lp-hd479599479665%_ (##car _%$%e479598479661%_))
                        (_%$%lp-tl479600479668%_ (##cdr _%$%e479598479661%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd479599479665%_))
                        (let ((_%$%e479607479671%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd479599479665%_))))
                          (let ((_%$%hd479608479675%_
                                 (##car _%$%e479607479671%_))
                                (_%$%tl479609479678%_
                                 (##cdr _%$%e479607479671%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl479609479678%_))
                                (let ((_%$%e479610479681%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl479609479678%_))))
                                  (let ((_%$%hd479611479685%_
                                         (##car _%$%e479610479681%_))
                                        (_%$%tl479612479688%_
                                         (##cdr _%$%e479610479681%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair/null?
                                           _%$%tl479612479688%_))
                                        (let ((_g487781_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-split-splice
                                                  _%$%tl479612479688%_
                                                  '0))))
                                          (begin
                                            #!void
                                            (let ((_%$%target479613479691%_
                                                   (##values-ref _g487781_ 0))
                                                  (_%$%tl479615479694%_
                                                   (##values-ref _g487781_ 1)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl479615479694%_))
                                                  (letrec ((_%$%loop479616479697%_
                                                            (lambda (_%$%hd479614479701%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%premise479620479704%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%hd479614479701%_))
                          (let ((_%$%e479617479706%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%hd479614479701%_))))
                            (let ((_%$%lp-hd479618479710%_
                                   (##car _%$%e479617479706%_))
                                  (_%$%lp-tl479619479713%_
                                   (##cdr _%$%e479617479706%_)))
                              (let ((__tmp487782
                                     (cons _%$%lp-hd479618479710%_
                                           _%$%premise479620479704%_)))
                                (declare (not safe))
                                (_%$%loop479616479697%_
                                 _%$%lp-tl479619479713%_
                                 __tmp487782))))
                          (let ((_%$%premise479621479716%_
                                 (reverse _%$%premise479620479704%_)))
                            (let ((__tmp487785
                                   (cons _%$%premise479621479716%_
                                         _%$%premise479601479657%_))
                                  (__tmp487784
                                   (cons _%$%hd479611479685%_
                                         _%$%head479602479658%_))
                                  (__tmp487783
                                   (cons _%$%hd479608479675%_
                                         _%$%name479603479659%_)))
                              (declare (not safe))
                              (_%$%loop479597479650%_
                               _%$%lp-tl479600479668%_
                               __tmp487785
                               __tmp487784
                               __tmp487783)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop479616479697%_
                                                       _%$%target479613479691%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g479586479627%_
                                                     _%$%g479587479631%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g479586479627%_
                                           _%$%g479587479631%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g479586479627%_ _%$%g479587479631%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g479586479627%_ _%$%g479587479631%_)))))
                (let ((_%$%premise479604479719%_
                       (reverse _%$%premise479601479657%_))
                      (_%$%head479605479721%_ (reverse _%$%head479602479658%_))
                      (_%$%name479606479722%_
                       (reverse _%$%name479603479659%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'let))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'rules))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'optimizer-info-inference-rules))
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'current-compile-optimizer-info))
                                                            '())
                                                      '()))
                                          '()))
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (gx#syntax-check-splice-targets
                                   _%$%premise479604479719%_
                                   _%$%head479605479721%_
                                   _%$%name479606479722%_))
                                (let ((__tmp487786
                                       (lambda (_%$%g479743479750%_
                                                _%$%g479744479753%_
                                                _%$%g479745479755%_
                                                _%$%g479746479757%_)
                                         (cons (cons (let ()
                                                       (declare (not safe))
                                                       (gx#datum->syntax__0
                                                        '#f
                                                        'inference-add-rule!))
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#datum->syntax__0
                                                              '#f
                                                              'rules))
                                                           (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'quote))
                               (cons _%$%g479745479755%_ '()))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g479744479753%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons (let ((__tmp487787
                                                        (lambda (_%$%g479747479760%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g479748479763%_)
                  (cons _%$%g479747479760%_ _%$%g479748479763%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp487787
                                                    '()
                                                    _%$%g479743479750%_))
                                                 '()))
                                     '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%$%g479746479757%_))))
                                  (declare (not safe))
                                  (foldr__2
                                   __tmp487786
                                   '()
                                   _%$%premise479604479719%_
                                   _%$%head479605479721%_
                                   _%$%name479606479722%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop479597479650%_
                                             _%$%target479594479644%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g479586479627%_
                                           _%$%g479587479631%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g479586479627%_ _%$%g479587479631%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g479586479627%_ _%$%g479587479631%_))))))
          (declare (not safe))
          (_%$%g479585479766%_ _%$stx479582%_))))
    (define |gxc[:0:]#declare-type|
      (lambda (_%$stx479772%_)
        (let* ((_%$%g479776479794%_
                (lambda (_%$%g479777479790%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g479777479790%_))))
               (_%$%g479775479849%_
                (lambda (_%$%g479777479798%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g479777479798%_))
                      (let ((_%$%e479780479801%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g479777479798%_))))
                        (let ((_%$%hd479781479805%_
                               (##car _%$%e479780479801%_))
                              (_%$%tl479782479808%_
                               (##cdr _%$%e479780479801%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl479782479808%_))
                              (let ((_%$%e479783479811%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl479782479808%_))))
                                (let ((_%$%hd479784479815%_
                                       (##car _%$%e479783479811%_))
                                      (_%$%tl479785479818%_
                                       (##cdr _%$%e479783479811%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl479785479818%_))
                                      (let ((_%$%e479786479821%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl479785479818%_))))
                                        (let ((_%$%hd479787479825%_
                                               (##car _%$%e479786479821%_))
                                              (_%$%tl479788479828%_
                                               (##cdr _%$%e479786479821%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl479788479828%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd479784479815%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-type!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd479784479815%_ '()))
                      (cons _%$%hd479787479825%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g479776479794%_
                                                     _%$%g479777479798%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g479776479794%_
                                                 _%$%g479777479798%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g479776479794%_
                                         _%$%g479777479798%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g479776479794%_ _%$%g479777479798%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g479776479794%_ _%$%g479777479798%_))))))
          (declare (not safe))
          (_%$%g479775479849%_ _%$stx479772%_))))
    (define |gxc[:0:]#declare-class|
      (lambda (_%$stx479853%_)
        (let* ((_%$%g479857479875%_
                (lambda (_%$%g479858479871%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g479858479871%_))))
               (_%$%g479856479930%_
                (lambda (_%$%g479858479879%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g479858479879%_))
                      (let ((_%$%e479861479882%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g479858479879%_))))
                        (let ((_%$%hd479862479886%_
                               (##car _%$%e479861479882%_))
                              (_%$%tl479863479889%_
                               (##cdr _%$%e479861479882%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl479863479889%_))
                              (let ((_%$%e479864479892%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl479863479889%_))))
                                (let ((_%$%hd479865479896%_
                                       (##car _%$%e479864479892%_))
                                      (_%$%tl479866479899%_
                                       (##cdr _%$%e479864479892%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl479866479899%_))
                                      (let ((_%$%e479867479902%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl479866479899%_))))
                                        (let ((_%$%hd479868479906%_
                                               (##car _%$%e479867479902%_))
                                              (_%$%tl479869479909%_
                                               (##cdr _%$%e479867479902%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl479869479909%_))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd479865479896%_))
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'optimizer-declare-class!))
                                                        (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd479865479896%_ '()))
                      (cons _%$%hd479868479906%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g479857479875%_
                                                     _%$%g479858479879%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g479857479875%_
                                                 _%$%g479858479879%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g479857479875%_
                                         _%$%g479858479879%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g479857479875%_ _%$%g479858479879%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g479857479875%_ _%$%g479858479879%_))))))
          (declare (not safe))
          (_%$%g479856479930%_ _%$stx479853%_))))
    (define |gxc[:0:]#declare-type*|
      (lambda (_%$stx479934%_)
        (let* ((_%$%g479938479967%_
                (lambda (_%$%g479939479963%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g479939479963%_))))
               (_%$%g479937480063%_
                (lambda (_%$%g479939479971%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g479939479971%_))
                      (let ((_%$%e479942479974%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g479939479971%_))))
                        (let ((_%$%hd479943479978%_
                               (##car _%$%e479942479974%_))
                              (_%$%tl479944479981%_
                               (##cdr _%$%e479942479974%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl479944479981%_))
                              (let ((_g487788_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl479944479981%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target479945479984%_
                                         (##values-ref _g487788_ 0))
                                        (_%$%tl479947479987%_
                                         (##values-ref _g487788_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl479947479987%_))
                                        (letrec ((_%$%loop479948479990%_
                                                  (lambda (_%$%hd479946479994%_
                                                           _%$%type479952479997%_
                                                           _%$%symbol479953479998%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd479946479994%_))
                                                        (let ((_%$%e479949480000%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd479946479994%_))))
                  (let ((_%$%lp-hd479950480004%_ (##car _%$%e479949480000%_))
                        (_%$%lp-tl479951480007%_ (##cdr _%$%e479949480000%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd479950480004%_))
                        (let ((_%$%e479956480010%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd479950480004%_))))
                          (let ((_%$%hd479957480014%_
                                 (##car _%$%e479956480010%_))
                                (_%$%tl479958480017%_
                                 (##cdr _%$%e479956480010%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl479958480017%_))
                                (let ((_%$%e479959480020%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl479958480017%_))))
                                  (let ((_%$%hd479960480024%_
                                         (##car _%$%e479959480020%_))
                                        (_%$%tl479961480027%_
                                         (##cdr _%$%e479959480020%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl479961480027%_))
                                        (let ((__tmp487790
                                               (cons _%$%hd479960480024%_
                                                     _%$%type479952479997%_))
                                              (__tmp487789
                                               (cons _%$%hd479957480014%_
                                                     _%$%symbol479953479998%_)))
                                          (declare (not safe))
                                          (_%$%loop479948479990%_
                                           _%$%lp-tl479951480007%_
                                           __tmp487790
                                           __tmp487789))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g479938479967%_
                                           _%$%g479939479971%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g479938479967%_ _%$%g479939479971%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g479938479967%_ _%$%g479939479971%_)))))
                (let ((_%$%type479954480030%_ (reverse _%$%type479952479997%_))
                      (_%$%symbol479955480032%_
                       (reverse _%$%symbol479953479998%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%type479954480030%_
                             _%$%symbol479955480032%_))
                          (let ((__tmp487791
                                 (lambda (_%$%g480051480055%_
                                          _%$%g480052480058%_
                                          _%$%g480053480060%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-type))
                                               (cons _%$%g480052480058%_
                                                     (cons _%$%g480051480055%_
                                                           '())))
                                         _%$%g480053480060%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp487791
                             '()
                             _%$%type479954480030%_
                             _%$%symbol479955480032%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop479948479990%_
                                             _%$%target479945479984%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g479938479967%_
                                           _%$%g479939479971%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g479938479967%_ _%$%g479939479971%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g479938479967%_ _%$%g479939479971%_))))))
          (declare (not safe))
          (_%$%g479937480063%_ _%$stx479934%_))))
    (define |gxc[:0:]#declare-method|
      (lambda (_%$stx480068%_)
        (let* ((_%__stx486872486874%_ _%$stx480068%_)
               (_%$%g480073480115%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx486872486874%_)))))
          (let ((_%__kont486875486876%_
                 (lambda (_%$%g480075480243%_
                          _%$%g480076480245%_
                          _%$%g480077480246%_
                          _%$%g480078480247%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-method!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g480078480247%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g480077480246%_ '()))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'quote))
                                                 (cons _%$%g480076480245%_
                                                       '()))
                                           (cons _%$%g480075480243%_ '())))))))
                (_%__kont486877486878%_
                 (lambda (_%$%g480094480162%_
                          _%$%g480095480164%_
                          _%$%g480096480165%_
                          _%$%g480097480166%_)
                   (cons _%$%g480097480166%_
                         (cons _%$%g480096480165%_
                               (cons _%$%g480095480164%_
                                     (cons _%$%g480094480162%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'rebind?))
                                                 '()))))))))
            (let* ((_%__match486935486936%_
                    (lambda (_%$%e480098480122%_
                             _%$%hd480099480126%_
                             _%$%tl480100480129%_
                             _%$%e480101480132%_
                             _%$%hd480102480136%_
                             _%$%tl480103480139%_
                             _%$%e480104480142%_
                             _%$%hd480105480146%_
                             _%$%tl480106480149%_
                             _%$%e480107480152%_
                             _%$%hd480108480156%_
                             _%$%tl480109480159%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl480109480159%_))
                          (_%__kont486877486878%_
                           _%$%hd480108480156%_
                           _%$%hd480105480146%_
                           _%$%hd480102480136%_
                           _%$%hd480099480126%_)
                          (let ()
                            (declare (not safe))
                            (_%$%g480073480115%_)))))
                   (_%__match486911486912%_
                    (lambda (_%$%e480079480193%_
                             _%$%hd480080480197%_
                             _%$%tl480081480200%_
                             _%$%e480082480203%_
                             _%$%hd480083480207%_
                             _%$%tl480084480210%_
                             _%$%e480085480213%_
                             _%$%hd480086480217%_
                             _%$%tl480087480220%_
                             _%$%e480088480223%_
                             _%$%hd480089480227%_
                             _%$%tl480090480230%_
                             _%$%e480091480233%_
                             _%$%hd480092480237%_
                             _%$%tl480093480240%_)
                      (let ((_%$%g480075480243%_ _%$%hd480092480237%_)
                            (_%$%g480076480245%_ _%$%hd480089480227%_)
                            (_%$%g480077480246%_ _%$%hd480086480217%_)
                            (_%$%g480078480247%_ _%$%hd480083480207%_))
                        (if (and (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g480078480247%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g480077480246%_))
                                 (let ()
                                   (declare (not safe))
                                   (gx#identifier? _%$%g480076480245%_)))
                            (_%__kont486875486876%_
                             _%$%g480075480243%_
                             _%$%g480076480245%_
                             _%$%g480077480246%_
                             _%$%g480078480247%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g480073480115%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx486872486874%_))
                  (let ((_%$%e480079480193%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx486872486874%_))))
                    (let ((_%$%tl480081480200%_ (##cdr _%$%e480079480193%_))
                          (_%$%hd480080480197%_ (##car _%$%e480079480193%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl480081480200%_))
                          (let ((_%$%e480082480203%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl480081480200%_))))
                            (let ((_%$%tl480084480210%_
                                   (##cdr _%$%e480082480203%_))
                                  (_%$%hd480083480207%_
                                   (##car _%$%e480082480203%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl480084480210%_))
                                  (let ((_%$%e480085480213%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl480084480210%_))))
                                    (let ((_%$%tl480087480220%_
                                           (##cdr _%$%e480085480213%_))
                                          (_%$%hd480086480217%_
                                           (##car _%$%e480085480213%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl480087480220%_))
                                          (let ((_%$%e480088480223%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl480087480220%_))))
                                            (let ((_%$%tl480090480230%_
                                                   (##cdr _%$%e480088480223%_))
                                                  (_%$%hd480089480227%_
                                                   (##car _%$%e480088480223%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl480090480230%_))
                                                  (let ((_%$%e480091480233%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl480090480230%_))))
                                                    (let ((_%$%tl480093480240%_
                                                           (##cdr _%$%e480091480233%_))
                                                          (_%$%hd480092480237%_
                                                           (##car _%$%e480091480233%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-null?
                                                             _%$%tl480093480240%_))
                                                          (_%__match486911486912%_
                                                           _%$%e480079480193%_
                                                           _%$%hd480080480197%_
                                                           _%$%tl480081480200%_
                                                           _%$%e480082480203%_
                                                           _%$%hd480083480207%_
                                                           _%$%tl480084480210%_
                                                           _%$%e480085480213%_
                                                           _%$%hd480086480217%_
                                                           _%$%tl480087480220%_
                                                           _%$%e480088480223%_
                                                           _%$%hd480089480227%_
                                                           _%$%tl480090480230%_
                                                           _%$%e480091480233%_
                                                           _%$%hd480092480237%_
                                                           _%$%tl480093480240%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g480073480115%_)))))
                                                  (_%__match486935486936%_
                                                   _%$%e480079480193%_
                                                   _%$%hd480080480197%_
                                                   _%$%tl480081480200%_
                                                   _%$%e480082480203%_
                                                   _%$%hd480083480207%_
                                                   _%$%tl480084480210%_
                                                   _%$%e480085480213%_
                                                   _%$%hd480086480217%_
                                                   _%$%tl480087480220%_
                                                   _%$%e480088480223%_
                                                   _%$%hd480089480227%_
                                                   _%$%tl480090480230%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g480073480115%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g480073480115%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g480073480115%_)))))
                  (let () (declare (not safe)) (_%$%g480073480115%_))))))))
    (define |gxc[:0:]#declare-method*|
      (lambda (_%$stx480272%_)
        (let* ((_%$%g480276480311%_
                (lambda (_%$%g480277480307%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g480277480307%_))))
               (_%$%g480275480424%_
                (lambda (_%$%g480277480315%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g480277480315%_))
                      (let ((_%$%e480281480318%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g480277480315%_))))
                        (let ((_%$%hd480282480322%_
                               (##car _%$%e480281480318%_))
                              (_%$%tl480283480325%_
                               (##cdr _%$%e480281480318%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl480283480325%_))
                              (let ((_g487792_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl480283480325%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target480284480328%_
                                         (##values-ref _g487792_ 0))
                                        (_%$%tl480286480331%_
                                         (##values-ref _g487792_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl480286480331%_))
                                        (letrec ((_%$%loop480287480334%_
                                                  (lambda (_%$%hd480285480338%_
                                                           _%$%symbol480291480341%_
                                                           _%$%method480292480342%_
                                                           _%$%type-t480293480343%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd480285480338%_))
                                                        (let ((_%$%e480288480345%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd480285480338%_))))
                  (let ((_%$%lp-hd480289480349%_ (##car _%$%e480288480345%_))
                        (_%$%lp-tl480290480352%_ (##cdr _%$%e480288480345%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd480289480349%_))
                        (let ((_%$%e480297480355%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd480289480349%_))))
                          (let ((_%$%hd480298480359%_
                                 (##car _%$%e480297480355%_))
                                (_%$%tl480299480362%_
                                 (##cdr _%$%e480297480355%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl480299480362%_))
                                (let ((_%$%e480300480365%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl480299480362%_))))
                                  (let ((_%$%hd480301480369%_
                                         (##car _%$%e480300480365%_))
                                        (_%$%tl480302480372%_
                                         (##cdr _%$%e480300480365%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl480302480372%_))
                                        (let ((_%$%e480303480375%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl480302480372%_))))
                                          (let ((_%$%hd480304480379%_
                                                 (##car _%$%e480303480375%_))
                                                (_%$%tl480305480382%_
                                                 (##cdr _%$%e480303480375%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl480305480382%_))
                                                (let ((__tmp487795
                                                       (cons _%$%hd480304480379%_
                                                             _%$%symbol480291480341%_))
                                                      (__tmp487794
                                                       (cons _%$%hd480301480369%_
                                                             _%$%method480292480342%_))
                                                      (__tmp487793
                                                       (cons _%$%hd480298480359%_
                                                             _%$%type-t480293480343%_)))
                                                  (declare (not safe))
                                                  (_%$%loop480287480334%_
                                                   _%$%lp-tl480290480352%_
                                                   __tmp487795
                                                   __tmp487794
                                                   __tmp487793))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g480276480311%_
                                                   _%$%g480277480315%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g480276480311%_
                                           _%$%g480277480315%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g480276480311%_ _%$%g480277480315%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g480276480311%_ _%$%g480277480315%_)))))
                (let ((_%$%symbol480294480385%_
                       (reverse _%$%symbol480291480341%_))
                      (_%$%method480295480387%_
                       (reverse _%$%method480292480342%_))
                      (_%$%type-t480296480388%_
                       (reverse _%$%type-t480293480343%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%symbol480294480385%_
                             _%$%method480295480387%_
                             _%$%type-t480296480388%_))
                          (let ((__tmp487796
                                 (lambda (_%$%g480409480414%_
                                          _%$%g480410480417%_
                                          _%$%g480411480419%_
                                          _%$%g480412480421%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-method))
                                               (cons _%$%g480411480419%_
                                                     (cons _%$%g480410480417%_
                                                           (cons _%$%g480409480414%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g480412480421%_))))
                            (declare (not safe))
                            (foldr__2
                             __tmp487796
                             '()
                             _%$%symbol480294480385%_
                             _%$%method480295480387%_
                             _%$%type-t480296480388%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop480287480334%_
                                             _%$%target480284480328%_
                                             '()
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g480276480311%_
                                           _%$%g480277480315%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g480276480311%_ _%$%g480277480315%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g480276480311%_ _%$%g480277480315%_))))))
          (declare (not safe))
          (_%$%g480275480424%_ _%$stx480272%_))))
    (define |gxc[:0:]#declare-methods|
      (lambda (_%$stx480429%_)
        (let* ((_%$%g480433480466%_
                (lambda (_%$%g480434480462%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g480434480462%_))))
               (_%$%g480432480576%_
                (lambda (_%$%g480434480470%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g480434480470%_))
                      (let ((_%$%e480438480473%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g480434480470%_))))
                        (let ((_%$%hd480439480477%_
                               (##car _%$%e480438480473%_))
                              (_%$%tl480440480480%_
                               (##cdr _%$%e480438480473%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl480440480480%_))
                              (let ((_%$%e480441480483%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl480440480480%_))))
                                (let ((_%$%hd480442480487%_
                                       (##car _%$%e480441480483%_))
                                      (_%$%tl480443480490%_
                                       (##cdr _%$%e480441480483%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl480443480490%_))
                                      (let ((_g487797_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl480443480490%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target480444480493%_
                                                 (##values-ref _g487797_ 0))
                                                (_%$%tl480446480496%_
                                                 (##values-ref _g487797_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl480446480496%_))
                                                (letrec ((_%$%loop480447480499%_
                                                          (lambda (_%$%hd480445480503%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%symbol480451480506%_
                           _%$%method480452480507%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd480445480503%_))
                        (let ((_%$%e480448480509%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd480445480503%_))))
                          (let ((_%$%lp-hd480449480513%_
                                 (##car _%$%e480448480509%_))
                                (_%$%lp-tl480450480516%_
                                 (##cdr _%$%e480448480509%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd480449480513%_))
                                (let ((_%$%e480455480519%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd480449480513%_))))
                                  (let ((_%$%hd480456480523%_
                                         (##car _%$%e480455480519%_))
                                        (_%$%tl480457480526%_
                                         (##cdr _%$%e480455480519%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl480457480526%_))
                                        (let ((_%$%e480458480529%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl480457480526%_))))
                                          (let ((_%$%hd480459480533%_
                                                 (##car _%$%e480458480529%_))
                                                (_%$%tl480460480536%_
                                                 (##cdr _%$%e480458480529%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl480460480536%_))
                                                (let ((__tmp487799
                                                       (cons _%$%hd480459480533%_
                                                             _%$%symbol480451480506%_))
                                                      (__tmp487798
                                                       (cons _%$%hd480456480523%_
                                                             _%$%method480452480507%_)))
                                                  (declare (not safe))
                                                  (_%$%loop480447480499%_
                                                   _%$%lp-tl480450480516%_
                                                   __tmp487799
                                                   __tmp487798))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g480433480466%_
                                                   _%$%g480434480470%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g480433480466%_
                                           _%$%g480434480470%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g480433480466%_ _%$%g480434480470%_)))))
                        (let ((_%$%symbol480453480539%_
                               (reverse _%$%symbol480451480506%_))
                              (_%$%method480454480541%_
                               (reverse _%$%method480452480507%_)))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                (begin
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-check-splice-targets
                                     _%$%symbol480453480539%_
                                     _%$%method480454480541%_))
                                  (let ((__tmp487800
                                         (lambda (_%$%g480564480568%_
                                                  _%$%g480565480571%_
                                                  _%$%g480566480573%_)
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'declare-method))
                                                       (cons _%$%hd480442480487%_
                                                             (cons _%$%g480565480571%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%g480564480568%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g480566480573%_))))
                                    (declare (not safe))
                                    (foldr__1
                                     __tmp487800
                                     '()
                                     _%$%symbol480453480539%_
                                     _%$%method480454480541%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop480447480499%_
                                                     _%$%target480444480493%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g480433480466%_
                                                   _%$%g480434480470%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g480433480466%_
                                         _%$%g480434480470%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g480433480466%_ _%$%g480434480470%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g480433480466%_ _%$%g480434480470%_))))))
          (declare (not safe))
          (_%$%g480432480576%_ _%$stx480429%_))))
    (define |gxc[:0:]#@alias|
      (lambda (_%$stx480581%_)
        (let* ((_%$%g480585480599%_
                (lambda (_%$%g480586480595%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g480586480595%_))))
               (_%$%g480584480640%_
                (lambda (_%$%g480586480603%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g480586480603%_))
                      (let ((_%$%e480588480606%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g480586480603%_))))
                        (let ((_%$%hd480589480610%_
                               (##car _%$%e480588480606%_))
                              (_%$%tl480590480613%_
                               (##cdr _%$%e480588480606%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl480590480613%_))
                              (let ((_%$%e480591480616%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl480590480613%_))))
                                (let ((_%$%hd480592480620%_
                                       (##car _%$%e480591480616%_))
                                      (_%$%tl480593480623%_
                                       (##cdr _%$%e480591480616%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl480593480623%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!alias))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd480592480620%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g480585480599%_
                                         _%$%g480586480603%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g480585480599%_ _%$%g480586480603%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g480585480599%_ _%$%g480586480603%_))))))
          (declare (not safe))
          (_%$%g480584480640%_ _%$stx480581%_))))
    (define |gxc[:0:]#@class|
      (lambda (_%$stx480644%_)
        (let* ((_%$%g480648480702%_
                (lambda (_%$%g480649480698%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g480649480698%_))))
               (_%$%g480647480883%_
                (lambda (_%$%g480649480706%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g480649480706%_))
                      (let ((_%$%e480661480709%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g480649480706%_))))
                        (let ((_%$%hd480662480713%_
                               (##car _%$%e480661480709%_))
                              (_%$%tl480663480716%_
                               (##cdr _%$%e480661480709%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl480663480716%_))
                              (let ((_%$%e480664480719%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl480663480716%_))))
                                (let ((_%$%hd480665480723%_
                                       (##car _%$%e480664480719%_))
                                      (_%$%tl480666480726%_
                                       (##cdr _%$%e480664480719%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl480666480726%_))
                                      (let ((_%$%e480667480729%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl480666480726%_))))
                                        (let ((_%$%hd480668480733%_
                                               (##car _%$%e480667480729%_))
                                              (_%$%tl480669480736%_
                                               (##cdr _%$%e480667480729%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl480669480736%_))
                                              (let ((_%$%e480670480739%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl480669480736%_))))
                                                (let ((_%$%hd480671480743%_
                                                       (##car _%$%e480670480739%_))
                                                      (_%$%tl480672480746%_
                                                       (##cdr _%$%e480670480739%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl480672480746%_))
                                                      (let ((_%$%e480673480749%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl480672480746%_))))
                (let ((_%$%hd480674480753%_ (##car _%$%e480673480749%_))
                      (_%$%tl480675480756%_ (##cdr _%$%e480673480749%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl480675480756%_))
                      (let ((_%$%e480676480759%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl480675480756%_))))
                        (let ((_%$%hd480677480763%_
                               (##car _%$%e480676480759%_))
                              (_%$%tl480678480766%_
                               (##cdr _%$%e480676480759%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl480678480766%_))
                              (let ((_%$%e480679480769%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl480678480766%_))))
                                (let ((_%$%hd480680480773%_
                                       (##car _%$%e480679480769%_))
                                      (_%$%tl480681480776%_
                                       (##cdr _%$%e480679480769%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl480681480776%_))
                                      (let ((_%$%e480682480779%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl480681480776%_))))
                                        (let ((_%$%hd480683480783%_
                                               (##car _%$%e480682480779%_))
                                              (_%$%tl480684480786%_
                                               (##cdr _%$%e480682480779%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl480684480786%_))
                                              (let ((_%$%e480685480789%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl480684480786%_))))
                                                (let ((_%$%hd480686480793%_
                                                       (##car _%$%e480685480789%_))
                                                      (_%$%tl480687480796%_
                                                       (##cdr _%$%e480685480789%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl480687480796%_))
                                                      (let ((_%$%e480688480799%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl480687480796%_))))
                (let ((_%$%hd480689480803%_ (##car _%$%e480688480799%_))
                      (_%$%tl480690480806%_ (##cdr _%$%e480688480799%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl480690480806%_))
                      (let ((_%$%e480691480809%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl480690480806%_))))
                        (let ((_%$%hd480692480813%_
                               (##car _%$%e480691480809%_))
                              (_%$%tl480693480816%_
                               (##cdr _%$%e480691480809%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl480693480816%_))
                              (let ((_%$%e480694480819%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl480693480816%_))))
                                (let ((_%$%hd480695480823%_
                                       (##car _%$%e480694480819%_))
                                      (_%$%tl480696480826%_
                                       (##cdr _%$%e480694480819%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl480696480826%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!class))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd480665480723%_
                                                              '()))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd480668480733%_ '()))
                (cons (cons (let ()
                              (declare (not safe))
                              (gx#datum->syntax__0 '#f 'quote))
                            (cons _%$%hd480671480743%_ '()))
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'quote))
                                  (cons _%$%hd480674480753%_ '()))
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'quote))
                                        (cons _%$%hd480677480763%_ '()))
                                  (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'quote))
                                              (cons _%$%hd480680480773%_ '()))
                                        (cons _%$%hd480683480783%_
                                              (cons _%$%hd480686480793%_
                                                    (cons _%$%hd480689480803%_
                                                          (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd480692480813%_ '()))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f 'quote))
                                    (cons _%$%hd480695480823%_ '()))
                              '()))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g480648480702%_
                                         _%$%g480649480706%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g480648480702%_ _%$%g480649480706%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g480648480702%_ _%$%g480649480706%_)))))
              (let ()
                (declare (not safe))
                (_%$%g480648480702%_ _%$%g480649480706%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g480648480702%_
                                                 _%$%g480649480706%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g480648480702%_
                                         _%$%g480649480706%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g480648480702%_ _%$%g480649480706%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g480648480702%_ _%$%g480649480706%_)))))
              (let ()
                (declare (not safe))
                (_%$%g480648480702%_ _%$%g480649480706%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g480648480702%_
                                                 _%$%g480649480706%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g480648480702%_
                                         _%$%g480649480706%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g480648480702%_ _%$%g480649480706%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g480648480702%_ _%$%g480649480706%_))))))
          (declare (not safe))
          (_%$%g480647480883%_ _%$stx480644%_))))
    (define |gxc[:0:]#@predicate|
      (lambda (_%$stx480887%_)
        (let* ((_%$%g480891480905%_
                (lambda (_%$%g480892480901%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g480892480901%_))))
               (_%$%g480890480946%_
                (lambda (_%$%g480892480909%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g480892480909%_))
                      (let ((_%$%e480894480912%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g480892480909%_))))
                        (let ((_%$%hd480895480916%_
                               (##car _%$%e480894480912%_))
                              (_%$%tl480896480919%_
                               (##cdr _%$%e480894480912%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl480896480919%_))
                              (let ((_%$%e480897480922%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl480896480919%_))))
                                (let ((_%$%hd480898480926%_
                                       (##car _%$%e480897480922%_))
                                      (_%$%tl480899480929%_
                                       (##cdr _%$%e480897480922%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl480899480929%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd480898480926%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g480891480905%_
                                         _%$%g480892480909%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g480891480905%_ _%$%g480892480909%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g480891480905%_ _%$%g480892480909%_))))))
          (declare (not safe))
          (_%$%g480890480946%_ _%$stx480887%_))))
    (define |gxc[:0:]#@instance-predicate|
      (lambda (_%$stx480950%_)
        (let* ((_%$%g480954480968%_
                (lambda (_%$%g480955480964%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g480955480964%_))))
               (_%$%g480953481009%_
                (lambda (_%$%g480955480972%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g480955480972%_))
                      (let ((_%$%e480957480975%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g480955480972%_))))
                        (let ((_%$%hd480958480979%_
                               (##car _%$%e480957480975%_))
                              (_%$%tl480959480982%_
                               (##cdr _%$%e480957480975%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl480959480982%_))
                              (let ((_%$%e480960480985%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl480959480982%_))))
                                (let ((_%$%hd480961480989%_
                                       (##car _%$%e480960480985%_))
                                      (_%$%tl480962480992%_
                                       (##cdr _%$%e480960480985%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl480962480992%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!instance-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd480961480989%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g480954480968%_
                                         _%$%g480955480972%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g480954480968%_ _%$%g480955480972%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g480954480968%_ _%$%g480955480972%_))))))
          (declare (not safe))
          (_%$%g480953481009%_ _%$stx480950%_))))
    (define |gxc[:0:]#@interface-satisfiability-predicate|
      (lambda (_%$stx481013%_)
        (let* ((_%$%g481017481031%_
                (lambda (_%$%g481018481027%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g481018481027%_))))
               (_%$%g481016481072%_
                (lambda (_%$%g481018481035%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g481018481035%_))
                      (let ((_%$%e481020481038%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g481018481035%_))))
                        (let ((_%$%hd481021481042%_
                               (##car _%$%e481020481038%_))
                              (_%$%tl481022481045%_
                               (##cdr _%$%e481020481038%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl481022481045%_))
                              (let ((_%$%e481023481048%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl481022481045%_))))
                                (let ((_%$%hd481024481052%_
                                       (##car _%$%e481023481048%_))
                                      (_%$%tl481025481055%_
                                       (##cdr _%$%e481023481048%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl481025481055%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!interface-satisfiability-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd481024481052%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g481017481031%_
                                         _%$%g481018481035%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g481017481031%_ _%$%g481018481035%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g481017481031%_ _%$%g481018481035%_))))))
          (declare (not safe))
          (_%$%g481016481072%_ _%$stx481013%_))))
    (define |gxc[:0:]#@constructor|
      (lambda (_%$stx481076%_)
        (let* ((_%$%g481080481094%_
                (lambda (_%$%g481081481090%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g481081481090%_))))
               (_%$%g481079481135%_
                (lambda (_%$%g481081481098%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g481081481098%_))
                      (let ((_%$%e481083481101%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g481081481098%_))))
                        (let ((_%$%hd481084481105%_
                               (##car _%$%e481083481101%_))
                              (_%$%tl481085481108%_
                               (##cdr _%$%e481083481101%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl481085481108%_))
                              (let ((_%$%e481086481111%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl481085481108%_))))
                                (let ((_%$%hd481087481115%_
                                       (##car _%$%e481086481111%_))
                                      (_%$%tl481088481118%_
                                       (##cdr _%$%e481086481111%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl481088481118%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!constructor))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd481087481115%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g481080481094%_
                                         _%$%g481081481098%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g481080481094%_ _%$%g481081481098%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g481080481094%_ _%$%g481081481098%_))))))
          (declare (not safe))
          (_%$%g481079481135%_ _%$stx481076%_))))
    (define |gxc[:0:]#@accessor|
      (lambda (_%$stx481139%_)
        (let* ((_%$%g481143481165%_
                (lambda (_%$%g481144481161%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g481144481161%_))))
               (_%$%g481142481234%_
                (lambda (_%$%g481144481169%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g481144481169%_))
                      (let ((_%$%e481148481172%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g481144481169%_))))
                        (let ((_%$%hd481149481176%_
                               (##car _%$%e481148481172%_))
                              (_%$%tl481150481179%_
                               (##cdr _%$%e481148481172%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl481150481179%_))
                              (let ((_%$%e481151481182%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl481150481179%_))))
                                (let ((_%$%hd481152481186%_
                                       (##car _%$%e481151481182%_))
                                      (_%$%tl481153481189%_
                                       (##cdr _%$%e481151481182%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl481153481189%_))
                                      (let ((_%$%e481154481192%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl481153481189%_))))
                                        (let ((_%$%hd481155481196%_
                                               (##car _%$%e481154481192%_))
                                              (_%$%tl481156481199%_
                                               (##cdr _%$%e481154481192%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl481156481199%_))
                                              (let ((_%$%e481157481202%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl481156481199%_))))
                                                (let ((_%$%hd481158481206%_
                                                       (##car _%$%e481157481202%_))
                                                      (_%$%tl481159481209%_
                                                       (##cdr _%$%e481157481202%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl481159481209%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!accessor))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd481152481186%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd481155481196%_ '()))
                                (cons _%$%hd481158481206%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g481143481165%_ _%$%g481144481169%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g481143481165%_
                                                 _%$%g481144481169%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g481143481165%_
                                         _%$%g481144481169%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g481143481165%_ _%$%g481144481169%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g481143481165%_ _%$%g481144481169%_))))))
          (declare (not safe))
          (_%$%g481142481234%_ _%$stx481139%_))))
    (define |gxc[:0:]#@mutator|
      (lambda (_%$stx481238%_)
        (let* ((_%$%g481242481264%_
                (lambda (_%$%g481243481260%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g481243481260%_))))
               (_%$%g481241481333%_
                (lambda (_%$%g481243481268%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g481243481268%_))
                      (let ((_%$%e481247481271%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g481243481268%_))))
                        (let ((_%$%hd481248481275%_
                               (##car _%$%e481247481271%_))
                              (_%$%tl481249481278%_
                               (##cdr _%$%e481247481271%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl481249481278%_))
                              (let ((_%$%e481250481281%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl481249481278%_))))
                                (let ((_%$%hd481251481285%_
                                       (##car _%$%e481250481281%_))
                                      (_%$%tl481252481288%_
                                       (##cdr _%$%e481250481281%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl481252481288%_))
                                      (let ((_%$%e481253481291%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl481252481288%_))))
                                        (let ((_%$%hd481254481295%_
                                               (##car _%$%e481253481291%_))
                                              (_%$%tl481255481298%_
                                               (##cdr _%$%e481253481291%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl481255481298%_))
                                              (let ((_%$%e481256481301%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl481255481298%_))))
                                                (let ((_%$%hd481257481305%_
                                                       (##car _%$%e481256481301%_))
                                                      (_%$%tl481258481308%_
                                                       (##cdr _%$%e481256481301%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl481258481308%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!mutator))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd481251481285%_ '()))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd481254481295%_ '()))
                                (cons _%$%hd481257481305%_ '()))))
              (let ()
                (declare (not safe))
                (_%$%g481242481264%_ _%$%g481243481268%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g481242481264%_
                                                 _%$%g481243481268%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g481242481264%_
                                         _%$%g481243481268%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g481242481264%_ _%$%g481243481268%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g481242481264%_ _%$%g481243481268%_))))))
          (declare (not safe))
          (_%$%g481241481333%_ _%$stx481238%_))))
    (define |gxc[:0:]#@primitive-predicate|
      (lambda (_%$stx481337%_)
        (let* ((_%$%g481341481355%_
                (lambda (_%$%g481342481351%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g481342481351%_))))
               (_%$%g481340481396%_
                (lambda (_%$%g481342481359%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g481342481359%_))
                      (let ((_%$%e481344481362%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g481342481359%_))))
                        (let ((_%$%hd481345481366%_
                               (##car _%$%e481344481362%_))
                              (_%$%tl481346481369%_
                               (##cdr _%$%e481344481362%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl481346481369%_))
                              (let ((_%$%e481347481372%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl481346481369%_))))
                                (let ((_%$%hd481348481376%_
                                       (##car _%$%e481347481372%_))
                                      (_%$%tl481349481379%_
                                       (##cdr _%$%e481347481372%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl481349481379%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'make-!primitive-predicate))
                                            (cons (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'quote))
                                                        (cons _%$%hd481348481376%_
                                                              '()))
                                                  '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g481341481355%_
                                         _%$%g481342481359%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g481341481355%_ _%$%g481342481359%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g481341481355%_ _%$%g481342481359%_))))))
          (declare (not safe))
          (_%$%g481340481396%_ _%$stx481337%_))))
    (define |gxc[:0:]#@interface|
      (lambda (_%$stx481400%_)
        (let* ((_%$%g481404481422%_
                (lambda (_%$%g481405481418%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g481405481418%_))))
               (_%$%g481403481477%_
                (lambda (_%$%g481405481426%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g481405481426%_))
                      (let ((_%$%e481408481429%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g481405481426%_))))
                        (let ((_%$%hd481409481433%_
                               (##car _%$%e481408481429%_))
                              (_%$%tl481410481436%_
                               (##cdr _%$%e481408481429%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl481410481436%_))
                              (let ((_%$%e481411481439%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl481410481436%_))))
                                (let ((_%$%hd481412481443%_
                                       (##car _%$%e481411481439%_))
                                      (_%$%tl481413481446%_
                                       (##cdr _%$%e481411481439%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl481413481446%_))
                                      (let ((_%$%e481414481449%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl481413481446%_))))
                                        (let ((_%$%hd481415481453%_
                                               (##car _%$%e481414481449%_))
                                              (_%$%tl481416481456%_
                                               (##cdr _%$%e481414481449%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl481416481456%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!interface))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd481412481443%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd481415481453%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g481404481422%_
                                                 _%$%g481405481426%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g481404481422%_
                                         _%$%g481405481426%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g481404481422%_ _%$%g481405481426%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g481404481422%_ _%$%g481405481426%_))))))
          (declare (not safe))
          (_%$%g481403481477%_ _%$stx481400%_))))
    (define |gxc[:0:]#@lambda|
      (lambda (_%$stx481481%_)
        (let* ((_%__stx486940486942%_ _%$stx481481%_)
               (_%$%g481488481549%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx486940486942%_)))))
          (let ((_%__kont486943486944%_
                 (lambda (_%$%g481490481787%_ _%$%g481491481789%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g481491481789%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g481490481787%_ '()))
                                     '())))))
                (_%__kont486945486946%_
                 (lambda (_%$%g481501481726%_
                          _%$%g481502481728%_
                          _%$%g481503481729%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'make-!lambda))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g481503481729%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f 'quote))
                                           (cons _%$%g481502481728%_ '()))
                                     (cons 'signature:
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'apply))
                                                       (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'make-!signature))
                     (cons (cons (let ()
                                   (declare (not safe))
                                   (gx#datum->syntax__0 '#f 'quote))
                                 (cons _%$%g481501481726%_ '()))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))))))
                (_%__kont486947486948%_
                 (lambda (_%$%g481520481650%_ _%$%g481521481652%_)
                   (cons _%$%g481521481652%_
                         (cons _%$%g481520481650%_ (cons '#f '())))))
                (_%__kont486949486950%_
                 (lambda (_%$%g481528481600%_
                          _%$%g481529481602%_
                          _%$%g481530481603%_)
                   (cons _%$%g481530481603%_
                         (cons _%$%g481529481602%_
                               (cons '#f
                                     (cons 'signature:
                                           (cons _%$%g481528481600%_
                                                 '()))))))))
            (let* ((_%__match487041487042%_
                    (lambda (_%$%e481531481556%_
                             _%$%hd481532481560%_
                             _%$%tl481533481563%_
                             _%$%e481534481566%_
                             _%$%hd481535481570%_
                             _%$%tl481536481573%_
                             _%$%e481537481576%_
                             _%$%hd481538481580%_
                             _%$%tl481539481583%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd481538481580%_))
                          (let ((_%$%e481540481586%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd481538481580%_))))
                            (if (equal? _%$%e481540481586%_ 'signature:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl481539481583%_))
                                    (let ((_%$%e481541481590%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl481539481583%_))))
                                      (let ((_%$%tl481543481597%_
                                             (##cdr _%$%e481541481590%_))
                                            (_%$%hd481542481594%_
                                             (##car _%$%e481541481590%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl481543481597%_))
                                            (_%__kont486949486950%_
                                             _%$%hd481542481594%_
                                             _%$%hd481535481570%_
                                             _%$%hd481532481560%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g481488481549%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g481488481549%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g481488481549%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g481488481549%_)))))
                   (_%__match487035487036%_
                    (lambda (_%$%e481531481556%_
                             _%$%hd481532481560%_
                             _%$%tl481533481563%_
                             _%$%e481534481566%_
                             _%$%hd481535481570%_
                             _%$%tl481536481573%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl481536481573%_))
                          (let ((_%$%e481537481576%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl481536481573%_))))
                            (let ((_%$%tl481539481583%_
                                   (##cdr _%$%e481537481576%_))
                                  (_%$%hd481538481580%_
                                   (##car _%$%e481537481576%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd481538481580%_))
                                  (let ((_%$%e481540481586%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd481538481580%_))))
                                    (if (equal? _%$%e481540481586%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl481539481583%_))
                                            (let ((_%$%e481541481590%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl481539481583%_))))
                                              (let ((_%$%tl481543481597%_
                                                     (##cdr _%$%e481541481590%_))
                                                    (_%$%hd481542481594%_
                                                     (##car _%$%e481541481590%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl481543481597%_))
                                                    (_%__kont486949486950%_
                                                     _%$%hd481542481594%_
                                                     _%$%hd481535481570%_
                                                     _%$%hd481532481560%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g481488481549%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g481488481549%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g481488481549%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g481488481549%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g481488481549%_)))))
                   (_%__match487021487022%_
                    (lambda (_%$%e481522481630%_
                             _%$%hd481523481634%_
                             _%$%tl481524481637%_
                             _%$%e481525481640%_
                             _%$%hd481526481644%_
                             _%$%tl481527481647%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl481527481647%_))
                          (_%__kont486947486948%_
                           _%$%hd481526481644%_
                           _%$%hd481523481634%_)
                          (_%__match487035487036%_
                           _%$%e481522481630%_
                           _%$%hd481523481634%_
                           _%$%tl481524481637%_
                           _%$%e481525481640%_
                           _%$%hd481526481644%_
                           _%$%tl481527481647%_))))
                   (_%__match486989486990%_
                    (lambda (_%$%e481504481672%_
                             _%$%hd481505481676%_
                             _%$%tl481506481679%_
                             _%$%e481507481682%_
                             _%$%hd481508481686%_
                             _%$%tl481509481689%_
                             _%$%e481510481692%_
                             _%$%hd481511481696%_
                             _%$%tl481512481699%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl481512481699%_))
                          (let ((_%$%e481513481702%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl481512481699%_))))
                            (let ((_%$%tl481515481709%_
                                   (##cdr _%$%e481513481702%_))
                                  (_%$%hd481514481706%_
                                   (##car _%$%e481513481702%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd481514481706%_))
                                  (let ((_%$%e481516481712%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd481514481706%_))))
                                    (if (equal? _%$%e481516481712%_
                                                'signature:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl481515481709%_))
                                            (let ((_%$%e481517481716%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl481515481709%_))))
                                              (let ((_%$%tl481519481723%_
                                                     (##cdr _%$%e481517481716%_))
                                                    (_%$%hd481518481720%_
                                                     (##car _%$%e481517481716%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl481519481723%_))
                                                    (_%__kont486945486946%_
                                                     _%$%hd481518481720%_
                                                     _%$%hd481511481696%_
                                                     _%$%hd481508481686%_)
                                                    (_%__match487041487042%_
                                                     _%$%e481504481672%_
                                                     _%$%hd481505481676%_
                                                     _%$%tl481506481679%_
                                                     _%$%e481507481682%_
                                                     _%$%hd481508481686%_
                                                     _%$%tl481509481689%_
                                                     _%$%e481510481692%_
                                                     _%$%hd481511481696%_
                                                     _%$%tl481512481699%_))))
                                            (_%__match487041487042%_
                                             _%$%e481504481672%_
                                             _%$%hd481505481676%_
                                             _%$%tl481506481679%_
                                             _%$%e481507481682%_
                                             _%$%hd481508481686%_
                                             _%$%tl481509481689%_
                                             _%$%e481510481692%_
                                             _%$%hd481511481696%_
                                             _%$%tl481512481699%_))
                                        (_%__match487041487042%_
                                         _%$%e481504481672%_
                                         _%$%hd481505481676%_
                                         _%$%tl481506481679%_
                                         _%$%e481507481682%_
                                         _%$%hd481508481686%_
                                         _%$%tl481509481689%_
                                         _%$%e481510481692%_
                                         _%$%hd481511481696%_
                                         _%$%tl481512481699%_)))
                                  (_%__match487041487042%_
                                   _%$%e481504481672%_
                                   _%$%hd481505481676%_
                                   _%$%tl481506481679%_
                                   _%$%e481507481682%_
                                   _%$%hd481508481686%_
                                   _%$%tl481509481689%_
                                   _%$%e481510481692%_
                                   _%$%hd481511481696%_
                                   _%$%tl481512481699%_))))
                          (_%__match487041487042%_
                           _%$%e481504481672%_
                           _%$%hd481505481676%_
                           _%$%tl481506481679%_
                           _%$%e481507481682%_
                           _%$%hd481508481686%_
                           _%$%tl481509481689%_
                           _%$%e481510481692%_
                           _%$%hd481511481696%_
                           _%$%tl481512481699%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx486940486942%_))
                  (let ((_%$%e481492481757%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx486940486942%_))))
                    (let ((_%$%tl481494481764%_ (##cdr _%$%e481492481757%_))
                          (_%$%hd481493481761%_ (##car _%$%e481492481757%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl481494481764%_))
                          (let ((_%$%e481495481767%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl481494481764%_))))
                            (let ((_%$%tl481497481774%_
                                   (##cdr _%$%e481495481767%_))
                                  (_%$%hd481496481771%_
                                   (##car _%$%e481495481767%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl481497481774%_))
                                  (let ((_%$%e481498481777%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl481497481774%_))))
                                    (let ((_%$%tl481500481784%_
                                           (##cdr _%$%e481498481777%_))
                                          (_%$%hd481499481781%_
                                           (##car _%$%e481498481777%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl481500481784%_))
                                          (_%__kont486943486944%_
                                           _%$%hd481499481781%_
                                           _%$%hd481496481771%_)
                                          (_%__match486989486990%_
                                           _%$%e481492481757%_
                                           _%$%hd481493481761%_
                                           _%$%tl481494481764%_
                                           _%$%e481495481767%_
                                           _%$%hd481496481771%_
                                           _%$%tl481497481774%_
                                           _%$%e481498481777%_
                                           _%$%hd481499481781%_
                                           _%$%tl481500481784%_))))
                                  (_%__match487021487022%_
                                   _%$%e481492481757%_
                                   _%$%hd481493481761%_
                                   _%$%tl481494481764%_
                                   _%$%e481495481767%_
                                   _%$%hd481496481771%_
                                   _%$%tl481497481774%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g481488481549%_)))))
                  (let () (declare (not safe)) (_%$%g481488481549%_))))))))
    (define |gxc[:0:]#@case-lambda|
      (lambda (_%$stx481808%_)
        (let* ((_%$%g481812481841%_
                (lambda (_%$%g481813481837%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g481813481837%_))))
               (_%$%g481811481946%_
                (lambda (_%$%g481813481845%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g481813481845%_))
                      (let ((_%$%e481815481848%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g481813481845%_))))
                        (let ((_%$%hd481816481852%_
                               (##car _%$%e481815481848%_))
                              (_%$%tl481817481855%_
                               (##cdr _%$%e481815481848%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl481817481855%_))
                              (let ((_g487801_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl481817481855%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target481818481858%_
                                         (##values-ref _g487801_ 0))
                                        (_%$%tl481820481861%_
                                         (##values-ref _g487801_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl481820481861%_))
                                        (letrec ((_%$%loop481821481864%_
                                                  (lambda (_%$%hd481819481868%_
                                                           _%$%clause481825481871%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd481819481868%_))
                                                        (let ((_%$%e481822481873%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd481819481868%_))))
                  (let ((_%$%lp-hd481823481877%_ (##car _%$%e481822481873%_))
                        (_%$%lp-tl481824481880%_ (##cdr _%$%e481822481873%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair/null? _%$%lp-hd481823481877%_))
                        (let ((_g487802_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-split-splice
                                  _%$%lp-hd481823481877%_
                                  '0))))
                          (begin
                            #!void
                            (let ((_%$%target481827481883%_
                                   (##values-ref _g487802_ 0))
                                  (_%$%tl481829481886%_
                                   (##values-ref _g487802_ 1)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl481829481886%_))
                                  (letrec ((_%$%loop481830481889%_
                                            (lambda (_%$%hd481828481893%_
                                                     _%$%clause481834481896%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%hd481828481893%_))
                                                  (let ((_%$%e481831481898%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%hd481828481893%_))))
                                                    (let ((_%$%lp-hd481832481902%_
                                                           (##car _%$%e481831481898%_))
                                                          (_%$%lp-tl481833481905%_
                                                           (##cdr _%$%e481831481898%_)))
                                                      (let ((__tmp487803
                                                             (cons _%$%lp-hd481832481902%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause481834481896%_)))
                (declare (not safe))
                (_%$%loop481830481889%_ _%$%lp-tl481833481905%_ __tmp487803))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let* ((_%$%clause481835481908%_
                                                          (reverse _%$%clause481834481896%_))
                                                         (__tmp487804
                                                          (cons _%$%clause481835481908%_
                                                                _%$%clause481825481871%_)))
                                                    (declare (not safe))
                                                    (_%$%loop481821481864%_
                                                     _%$%lp-tl481824481880%_
                                                     __tmp487804))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop481830481889%_
                                       _%$%target481827481883%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g481812481841%_
                                     _%$%g481813481845%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g481812481841%_ _%$%g481813481845%_)))))
                (let ((_%$%clause481826481911%_
                       (reverse _%$%clause481825481871%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'make-!case-lambda))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f '@list))
                                    (let ((__tmp487805
                                           (lambda (_%$%g481929481934%_
                                                    _%$%g481930481937%_)
                                             (cons (cons (let ()
                                                           (declare (not safe))
                                                           (gx#datum->syntax__0
                                                            '#f
                                                            '@lambda))
                                                         (let ((__tmp487806
                                                                (lambda (_%$%g481931481940%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g481932481943%_)
                          (cons _%$%g481931481940%_ _%$%g481932481943%_))))
                   (declare (not safe))
                   (foldr__0 __tmp487806 '() _%$%g481929481934%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g481930481937%_))))
                                      (declare (not safe))
                                      (foldr__0
                                       __tmp487805
                                       '()
                                       _%$%clause481826481911%_)))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop481821481864%_
                                             _%$%target481818481858%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g481812481841%_
                                           _%$%g481813481845%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g481812481841%_ _%$%g481813481845%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g481812481841%_ _%$%g481813481845%_))))))
          (declare (not safe))
          (_%$%g481811481946%_ _%$stx481808%_))))
    (define |gxc[:0:]#@kw-lambda|
      (lambda (_%$stx481952%_)
        (let* ((_%$%g481956481974%_
                (lambda (_%$%g481957481970%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g481957481970%_))))
               (_%$%g481955482029%_
                (lambda (_%$%g481957481978%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g481957481978%_))
                      (let ((_%$%e481960481981%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g481957481978%_))))
                        (let ((_%$%hd481961481985%_
                               (##car _%$%e481960481981%_))
                              (_%$%tl481962481988%_
                               (##cdr _%$%e481960481981%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl481962481988%_))
                              (let ((_%$%e481963481991%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl481962481988%_))))
                                (let ((_%$%hd481964481995%_
                                       (##car _%$%e481963481991%_))
                                      (_%$%tl481965481998%_
                                       (##cdr _%$%e481963481991%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl481965481998%_))
                                      (let ((_%$%e481966482001%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl481965481998%_))))
                                        (let ((_%$%hd481967482005%_
                                               (##car _%$%e481966482001%_))
                                              (_%$%tl481968482008%_
                                               (##cdr _%$%e481966482001%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl481968482008%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd481964481995%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd481967482005%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g481956481974%_
                                                 _%$%g481957481978%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g481956481974%_
                                         _%$%g481957481978%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g481956481974%_ _%$%g481957481978%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g481956481974%_ _%$%g481957481978%_))))))
          (declare (not safe))
          (_%$%g481955482029%_ _%$stx481952%_))))
    (define |gxc[:0:]#@kw-lambda-dispatch|
      (lambda (_%$stx482033%_)
        (let* ((_%$%g482037482055%_
                (lambda (_%$%g482038482051%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g482038482051%_))))
               (_%$%g482036482110%_
                (lambda (_%$%g482038482059%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g482038482059%_))
                      (let ((_%$%e482041482062%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g482038482059%_))))
                        (let ((_%$%hd482042482066%_
                               (##car _%$%e482041482062%_))
                              (_%$%tl482043482069%_
                               (##cdr _%$%e482041482062%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl482043482069%_))
                              (let ((_%$%e482044482072%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl482043482069%_))))
                                (let ((_%$%hd482045482076%_
                                       (##car _%$%e482044482072%_))
                                      (_%$%tl482046482079%_
                                       (##cdr _%$%e482044482072%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl482046482079%_))
                                      (let ((_%$%e482047482082%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl482046482079%_))))
                                        (let ((_%$%hd482048482086%_
                                               (##car _%$%e482047482082%_))
                                              (_%$%tl482049482089%_
                                               (##cdr _%$%e482047482082%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl482049482089%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'make-!kw-lambda-primary))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'quote))
                        (cons _%$%hd482045482076%_ '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'quote))
                              (cons _%$%hd482048482086%_ '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g482037482055%_
                                                 _%$%g482038482059%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g482037482055%_
                                         _%$%g482038482059%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482037482055%_ _%$%g482038482059%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482037482055%_ _%$%g482038482059%_))))))
          (declare (not safe))
          (_%$%g482036482110%_ _%$stx482033%_))))
    (define |gxc[:0:]#declare-inline-rules!|
      (lambda (_%$stx482114%_)
        (let* ((_%$%g482118482147%_
                (lambda (_%$%g482119482143%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g482119482143%_))))
               (_%$%g482117482243%_
                (lambda (_%$%g482119482151%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g482119482151%_))
                      (let ((_%$%e482122482154%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g482119482151%_))))
                        (let ((_%$%hd482123482158%_
                               (##car _%$%e482122482154%_))
                              (_%$%tl482124482161%_
                               (##cdr _%$%e482122482154%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl482124482161%_))
                              (let ((_g487807_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl482124482161%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target482125482164%_
                                         (##values-ref _g487807_ 0))
                                        (_%$%tl482127482167%_
                                         (##values-ref _g487807_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl482127482167%_))
                                        (letrec ((_%$%loop482128482170%_
                                                  (lambda (_%$%hd482126482174%_
                                                           _%$%rule482132482177%_
                                                           _%$%proc482133482178%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd482126482174%_))
                                                        (let ((_%$%e482129482180%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd482126482174%_))))
                  (let ((_%$%lp-hd482130482184%_ (##car _%$%e482129482180%_))
                        (_%$%lp-tl482131482187%_ (##cdr _%$%e482129482180%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%lp-hd482130482184%_))
                        (let ((_%$%e482136482190%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%lp-hd482130482184%_))))
                          (let ((_%$%hd482137482194%_
                                 (##car _%$%e482136482190%_))
                                (_%$%tl482138482197%_
                                 (##cdr _%$%e482136482190%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl482138482197%_))
                                (let ((_%$%e482139482200%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl482138482197%_))))
                                  (let ((_%$%hd482140482204%_
                                         (##car _%$%e482139482200%_))
                                        (_%$%tl482141482207%_
                                         (##cdr _%$%e482139482200%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl482141482207%_))
                                        (let ((__tmp487809
                                               (cons _%$%hd482140482204%_
                                                     _%$%rule482132482177%_))
                                              (__tmp487808
                                               (cons _%$%hd482137482194%_
                                                     _%$%proc482133482178%_)))
                                          (declare (not safe))
                                          (_%$%loop482128482170%_
                                           _%$%lp-tl482131482187%_
                                           __tmp487809
                                           __tmp487808))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482118482147%_
                                           _%$%g482119482151%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g482118482147%_ _%$%g482119482151%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g482118482147%_ _%$%g482119482151%_)))))
                (let ((_%$%rule482134482210%_ (reverse _%$%rule482132482177%_))
                      (_%$%proc482135482212%_
                       (reverse _%$%proc482133482178%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (begin
                          (let ()
                            (declare (not safe))
                            (gx#syntax-check-splice-targets
                             _%$%rule482134482210%_
                             _%$%proc482135482212%_))
                          (let ((__tmp487810
                                 (lambda (_%$%g482231482235%_
                                          _%$%g482232482238%_
                                          _%$%g482233482240%_)
                                   (cons (cons (let ()
                                                 (declare (not safe))
                                                 (gx#datum->syntax__0
                                                  '#f
                                                  'declare-inline-rule!))
                                               (cons _%$%g482232482238%_
                                                     (cons _%$%g482231482235%_
                                                           '())))
                                         _%$%g482233482240%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp487810
                             '()
                             _%$%rule482134482210%_
                             _%$%proc482135482212%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop482128482170%_
                                             _%$%target482125482164%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482118482147%_
                                           _%$%g482119482151%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482118482147%_ _%$%g482119482151%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482118482147%_ _%$%g482119482151%_))))))
          (declare (not safe))
          (_%$%g482117482243%_ _%$stx482114%_))))
    (define |gxc[:0:]#declare-inline-rule!|
      (lambda (_%$stx482248%_)
        (let* ((_%$%g482252482270%_
                (lambda (_%$%g482253482266%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g482253482266%_))))
               (_%$%g482251482325%_
                (lambda (_%$%g482253482274%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g482253482274%_))
                      (let ((_%$%e482256482277%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g482253482274%_))))
                        (let ((_%$%hd482257482281%_
                               (##car _%$%e482256482277%_))
                              (_%$%tl482258482284%_
                               (##cdr _%$%e482256482277%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl482258482284%_))
                              (let ((_%$%e482259482287%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl482258482284%_))))
                                (let ((_%$%hd482260482291%_
                                       (##car _%$%e482259482287%_))
                                      (_%$%tl482261482294%_
                                       (##cdr _%$%e482259482287%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl482261482294%_))
                                      (let ((_%$%e482262482297%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl482261482294%_))))
                                        (let ((_%$%hd482263482301%_
                                               (##car _%$%e482262482297%_))
                                              (_%$%tl482264482304%_
                                               (##cdr _%$%e482262482297%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl482264482304%_))
                                              (cons (let ()
                                                      (declare (not safe))
                                                      (gx#datum->syntax__0
                                                       '#f
                                                       'let))
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'type))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0
                                       '#f
                                       'optimizer-lookup-type))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'quote))
                                                (cons _%$%hd482260482291%_
                                                      '()))
                                          '()))
                              '()))
                  (cons (cons (let ()
                                (declare (not safe))
                                (gx#datum->syntax__0 '#f 'if))
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             '!lambda?))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'type))
                                                '()))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'compile-inline-rule!))
                                                (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'type))
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd482263482301%_ '()))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'displayln))
                                                      (cons '"*** WARNING unknown procedure "
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd482260482291%_ '()))
                          (cons '"; ignoring inline rule" '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g482252482270%_
                                                 _%$%g482253482274%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g482252482270%_
                                         _%$%g482253482274%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482252482270%_ _%$%g482253482274%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482252482270%_ _%$%g482253482274%_))))))
          (declare (not safe))
          (_%$%g482251482325%_ _%$stx482248%_))))
    (define |gxc[:0:]#declare-primitive-predicates|
      (lambda (_%$stx482329%_)
        (let* ((_%__stx487058487060%_ _%$stx482329%_)
               (_%$%g482334482359%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx487058487060%_)))))
          (let ((_%__kont487061487062%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont487063487064%_
                 (lambda (_%$%g482339482406%_
                          _%$%g482340482408%_
                          _%$%g482341482409%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-predicate))
                                     (cons _%$%g482341482409%_
                                           (cons _%$%g482340482408%_ '())))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-predicates))
                                           _%$%g482339482406%_)
                                     '()))))))
            (let ((_%__match487079487080%_
                   (lambda (_%$%e482342482366%_
                            _%$%hd482343482370%_
                            _%$%tl482344482373%_)
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-pair? _%$%tl482344482373%_))
                         (let ((_%$%e482345482376%_
                                (let ()
                                  (declare (not safe))
                                  (gx#syntax-e _%$%tl482344482373%_))))
                           (let ((_%$%tl482347482383%_
                                  (##cdr _%$%e482345482376%_))
                                 (_%$%hd482346482380%_
                                  (##car _%$%e482345482376%_)))
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%hd482346482380%_))
                                 (let ((_%$%e482348482386%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%hd482346482380%_))))
                                   (let ((_%$%tl482350482393%_
                                          (##cdr _%$%e482348482386%_))
                                         (_%$%hd482349482390%_
                                          (##car _%$%e482348482386%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl482350482393%_))
                                         (let ((_%$%e482351482396%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl482350482393%_))))
                                           (let ((_%$%tl482353482403%_
                                                  (##cdr _%$%e482351482396%_))
                                                 (_%$%hd482352482400%_
                                                  (##car _%$%e482351482396%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-null?
                                                    _%$%tl482353482403%_))
                                                 (_%__kont487063487064%_
                                                  _%$%tl482347482383%_
                                                  _%$%hd482352482400%_
                                                  _%$%hd482349482390%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g482334482359%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g482334482359%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g482334482359%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g482334482359%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx487058487060%_))
                  (let ((_%$%e482336482435%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx487058487060%_))))
                    (let ((_%$%tl482338482442%_ (##cdr _%$%e482336482435%_))
                          (_%$%hd482337482439%_ (##car _%$%e482336482435%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl482338482442%_))
                          (_%__kont487061487062%_)
                          (_%__match487079487080%_
                           _%$%e482336482435%_
                           _%$%hd482337482439%_
                           _%$%tl482338482442%_))))
                  (let () (declare (not safe)) (_%$%g482334482359%_))))))))
    (define |gxc[:0:]#declare-primitive-procedures|
      (lambda (_%$stx482453%_)
        (let* ((_%__stx487102487104%_ _%$stx482453%_)
               (_%$%g482458482489%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx487102487104%_)))))
          (let ((_%__kont487105487106%_
                 (lambda ()
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         '())))
                (_%__kont487107487108%_
                 (lambda (_%$%g482463482554%_
                          _%$%g482464482556%_
                          _%$%g482465482557%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'begin))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-primitive-procedure))
                                     (cons _%$%g482465482557%_
                                           (let ((__tmp487811
                                                  (lambda (_%$%g482577482580%_
                                                           _%$%g482578482583%_)
                                                    (cons _%$%g482577482580%_
                                                          _%$%g482578482583%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp487811
                                              '()
                                              _%$%g482464482556%_))))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'declare-primitive-procedures))
                                           _%$%g482463482554%_)
                                     '()))))))
            (let* ((_%__match487145487146%_
                    (lambda (_%$%e482466482496%_
                             _%$%hd482467482500%_
                             _%$%tl482468482503%_
                             _%$%e482469482506%_
                             _%$%hd482470482510%_
                             _%$%tl482471482513%_
                             _%$%e482472482516%_
                             _%$%hd482473482520%_
                             _%$%tl482474482523%_
                             _%__splice487109487110%_
                             _%$%target482475482526%_
                             _%$%tl482477482529%_)
                      (letrec ((_%$%loop482478482532%_
                                (lambda (_%$%hd482476482536%_
                                         _%$%sig482482482539%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd482476482536%_))
                                      (let ((_%$%e482479482541%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd482476482536%_))))
                                        (let ((_%$%lp-tl482481482548%_
                                               (##cdr _%$%e482479482541%_))
                                              (_%$%lp-hd482480482545%_
                                               (##car _%$%e482479482541%_)))
                                          (let ((__tmp487812
                                                 (cons _%$%lp-hd482480482545%_
                                                       _%$%sig482482482539%_)))
                                            (declare (not safe))
                                            (_%$%loop482478482532%_
                                             _%$%lp-tl482481482548%_
                                             __tmp487812))))
                                      (let ((_%$%sig482483482551%_
                                             (reverse _%$%sig482482482539%_)))
                                        (_%__kont487107487108%_
                                         _%$%tl482471482513%_
                                         _%$%sig482483482551%_
                                         _%$%hd482473482520%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop482478482532%_
                           _%$%target482475482526%_
                           '())))))
                   (_%__match487125487126%_
                    (lambda (_%$%e482466482496%_
                             _%$%hd482467482500%_
                             _%$%tl482468482503%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl482468482503%_))
                          (let ((_%$%e482469482506%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl482468482503%_))))
                            (let ((_%$%tl482471482513%_
                                   (##cdr _%$%e482469482506%_))
                                  (_%$%hd482470482510%_
                                   (##car _%$%e482469482506%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%hd482470482510%_))
                                  (let ((_%$%e482472482516%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%hd482470482510%_))))
                                    (let ((_%$%tl482474482523%_
                                           (##cdr _%$%e482472482516%_))
                                          (_%$%hd482473482520%_
                                           (##car _%$%e482472482516%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair/null?
                                             _%$%tl482474482523%_))
                                          (let ((_%__splice487109487110%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl482474482523%_
                                                    '0))))
                                            (let ((_%$%tl482477482529%_
                                                   (##vector-ref
                                                    _%__splice487109487110%_
                                                    '1))
                                                  (_%$%target482475482526%_
                                                   (##vector-ref
                                                    _%__splice487109487110%_
                                                    '0)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-null?
                                                     _%$%tl482477482529%_))
                                                  (_%__match487145487146%_
                                                   _%$%e482466482496%_
                                                   _%$%hd482467482500%_
                                                   _%$%tl482468482503%_
                                                   _%$%e482469482506%_
                                                   _%$%hd482470482510%_
                                                   _%$%tl482471482513%_
                                                   _%$%e482472482516%_
                                                   _%$%hd482473482520%_
                                                   _%$%tl482474482523%_
                                                   _%__splice487109487110%_
                                                   _%$%target482475482526%_
                                                   _%$%tl482477482529%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g482458482489%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g482458482489%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g482458482489%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g482458482489%_))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx487102487104%_))
                  (let ((_%$%e482460482593%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx487102487104%_))))
                    (let ((_%$%tl482462482600%_ (##cdr _%$%e482460482593%_))
                          (_%$%hd482461482597%_ (##car _%$%e482460482593%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl482462482600%_))
                          (_%__kont487105487106%_)
                          (_%__match487125487126%_
                           _%$%e482460482593%_
                           _%$%hd482461482597%_
                           _%$%tl482462482600%_))))
                  (let () (declare (not safe)) (_%$%g482458482489%_))))))))
    (define |gxc[:0:]#declare-primitive-procedure|
      (lambda (_%$stx482612%_)
        (let* ((_%__stx487148487150%_ _%$stx482612%_)
               (_%$%g482617482664%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx487148487150%_)))))
          (let ((_%__kont487151487152%_
                 (lambda (_%$%g482619482822%_ _%$%g482620482824%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'declare-primitive-case-lambda))
                         (cons _%$%g482620482824%_
                               (let ((__tmp487813
                                      (lambda (_%$%g482844482847%_
                                               _%$%g482845482850%_)
                                        (cons _%$%g482844482847%_
                                              _%$%g482845482850%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp487813
                                  '()
                                  _%$%g482619482822%_))))))
                (_%__kont487155487156%_
                 (lambda (_%$%g482642482719%_ _%$%g482643482721%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'declare-primitive-lambda))
                         (cons _%$%g482643482721%_
                               (let ((__tmp487814
                                      (lambda (_%$%g482738482741%_
                                               _%$%g482739482744%_)
                                        (cons _%$%g482738482741%_
                                              _%$%g482739482744%_))))
                                 (declare (not safe))
                                 (foldr__0
                                  __tmp487814
                                  '()
                                  _%$%g482642482719%_)))))))
            (let* ((_%__match487215487216%_
                    (lambda (_%$%e482644482671%_
                             _%$%hd482645482675%_
                             _%$%tl482646482678%_
                             _%$%e482647482681%_
                             _%$%hd482648482685%_
                             _%$%tl482649482688%_
                             _%__splice487157487158%_
                             _%$%target482650482691%_
                             _%$%tl482652482694%_)
                      (letrec ((_%$%loop482653482697%_
                                (lambda (_%$%hd482651482701%_
                                         _%$%sig482657482704%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd482651482701%_))
                                      (let ((_%$%e482654482706%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd482651482701%_))))
                                        (let ((_%$%lp-tl482656482713%_
                                               (##cdr _%$%e482654482706%_))
                                              (_%$%lp-hd482655482710%_
                                               (##car _%$%e482654482706%_)))
                                          (let ((__tmp487815
                                                 (cons _%$%lp-hd482655482710%_
                                                       _%$%sig482657482704%_)))
                                            (declare (not safe))
                                            (_%$%loop482653482697%_
                                             _%$%lp-tl482656482713%_
                                             __tmp487815))))
                                      (let ((_%$%sig482658482716%_
                                             (reverse _%$%sig482657482704%_)))
                                        (_%__kont487155487156%_
                                         _%$%sig482658482716%_
                                         _%$%hd482648482685%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop482653482697%_
                           _%$%target482650482691%_
                           '())))))
                   (_%__match487207487208%_
                    (lambda (_%$%e482644482671%_
                             _%$%hd482645482675%_
                             _%$%tl482646482678%_
                             _%$%e482647482681%_
                             _%$%hd482648482685%_
                             _%$%tl482649482688%_)
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair/null? _%$%tl482649482688%_))
                          (let ((_%__splice487157487158%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-split-splice->vector
                                    _%$%tl482649482688%_
                                    '0))))
                            (let ((_%$%tl482652482694%_
                                   (##vector-ref _%__splice487157487158%_ '1))
                                  (_%$%target482650482691%_
                                   (##vector-ref _%__splice487157487158%_ '0)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-null? _%$%tl482652482694%_))
                                  (_%__match487215487216%_
                                   _%$%e482644482671%_
                                   _%$%hd482645482675%_
                                   _%$%tl482646482678%_
                                   _%$%e482647482681%_
                                   _%$%hd482648482685%_
                                   _%$%tl482649482688%_
                                   _%__splice487157487158%_
                                   _%$%target482650482691%_
                                   _%$%tl482652482694%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g482617482664%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g482617482664%_)))))
                   (_%__match487195487196%_
                    (lambda (_%$%e482621482754%_
                             _%$%hd482622482758%_
                             _%$%tl482623482761%_
                             _%$%e482624482764%_
                             _%$%hd482625482768%_
                             _%$%tl482626482771%_
                             _%$%e482627482774%_
                             _%$%hd482628482778%_
                             _%$%tl482629482781%_
                             _%$%e482630482784%_
                             _%$%hd482631482788%_
                             _%$%tl482632482791%_
                             _%__splice487153487154%_
                             _%$%target482633482794%_
                             _%$%tl482635482797%_)
                      (letrec ((_%$%loop482636482800%_
                                (lambda (_%$%hd482634482804%_
                                         _%$%sig482640482807%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%hd482634482804%_))
                                      (let ((_%$%e482637482809%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%hd482634482804%_))))
                                        (let ((_%$%lp-tl482639482816%_
                                               (##cdr _%$%e482637482809%_))
                                              (_%$%lp-hd482638482813%_
                                               (##car _%$%e482637482809%_)))
                                          (let ((__tmp487816
                                                 (cons _%$%lp-hd482638482813%_
                                                       _%$%sig482640482807%_)))
                                            (declare (not safe))
                                            (_%$%loop482636482800%_
                                             _%$%lp-tl482639482816%_
                                             __tmp487816))))
                                      (let ((_%$%sig482641482819%_
                                             (reverse _%$%sig482640482807%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-null?
                                               _%$%tl482629482781%_))
                                            (_%__kont487151487152%_
                                             _%$%sig482641482819%_
                                             _%$%hd482625482768%_)
                                            (_%__match487207487208%_
                                             _%$%e482621482754%_
                                             _%$%hd482622482758%_
                                             _%$%tl482623482761%_
                                             _%$%e482624482764%_
                                             _%$%hd482625482768%_
                                             _%$%tl482626482771%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop482636482800%_
                           _%$%target482633482794%_
                           '()))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx487148487150%_))
                  (let ((_%$%e482621482754%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx487148487150%_))))
                    (let ((_%$%tl482623482761%_ (##cdr _%$%e482621482754%_))
                          (_%$%hd482622482758%_ (##car _%$%e482621482754%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl482623482761%_))
                          (let ((_%$%e482624482764%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl482623482761%_))))
                            (let ((_%$%tl482626482771%_
                                   (##cdr _%$%e482624482764%_))
                                  (_%$%hd482625482768%_
                                   (##car _%$%e482624482764%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl482626482771%_))
                                  (let ((_%$%e482627482774%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl482626482771%_))))
                                    (let ((_%$%tl482629482781%_
                                           (##cdr _%$%e482627482774%_))
                                          (_%$%hd482628482778%_
                                           (##car _%$%e482627482774%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd482628482778%_))
                                          (let ((_%$%e482630482784%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd482628482778%_))))
                                            (let ((_%$%tl482632482791%_
                                                   (##cdr _%$%e482630482784%_))
                                                  (_%$%hd482631482788%_
                                                   (##car _%$%e482630482784%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#identifier?
                                                     _%$%hd482631482788%_))
                                                  (if (let ((__tmp487817
                                                             |gxc[1]#_g487818_|))
                                                        (declare (not safe))
                                                        (gx#free-identifier=?
                                                         __tmp487817
                                                         _%$%hd482631482788%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair/null?
                                                             _%$%tl482632482791%_))
                                                          (let ((_%__splice487153487154%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-split-splice->vector
                            _%$%tl482632482791%_
                            '0))))
                    (let ((_%$%tl482635482797%_
                           (##vector-ref _%__splice487153487154%_ '1))
                          (_%$%target482633482794%_
                           (##vector-ref _%__splice487153487154%_ '0)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl482635482797%_))
                          (_%__match487195487196%_
                           _%$%e482621482754%_
                           _%$%hd482622482758%_
                           _%$%tl482623482761%_
                           _%$%e482624482764%_
                           _%$%hd482625482768%_
                           _%$%tl482626482771%_
                           _%$%e482627482774%_
                           _%$%hd482628482778%_
                           _%$%tl482629482781%_
                           _%$%e482630482784%_
                           _%$%hd482631482788%_
                           _%$%tl482632482791%_
                           _%__splice487153487154%_
                           _%$%target482633482794%_
                           _%$%tl482635482797%_)
                          (_%__match487207487208%_
                           _%$%e482621482754%_
                           _%$%hd482622482758%_
                           _%$%tl482623482761%_
                           _%$%e482624482764%_
                           _%$%hd482625482768%_
                           _%$%tl482626482771%_))))
                  (_%__match487207487208%_
                   _%$%e482621482754%_
                   _%$%hd482622482758%_
                   _%$%tl482623482761%_
                   _%$%e482624482764%_
                   _%$%hd482625482768%_
                   _%$%tl482626482771%_))
              (_%__match487207487208%_
               _%$%e482621482754%_
               _%$%hd482622482758%_
               _%$%tl482623482761%_
               _%$%e482624482764%_
               _%$%hd482625482768%_
               _%$%tl482626482771%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match487207487208%_
                                                   _%$%e482621482754%_
                                                   _%$%hd482622482758%_
                                                   _%$%tl482623482761%_
                                                   _%$%e482624482764%_
                                                   _%$%hd482625482768%_
                                                   _%$%tl482626482771%_))))
                                          (_%__match487207487208%_
                                           _%$%e482621482754%_
                                           _%$%hd482622482758%_
                                           _%$%tl482623482761%_
                                           _%$%e482624482764%_
                                           _%$%hd482625482768%_
                                           _%$%tl482626482771%_))))
                                  (_%__match487207487208%_
                                   _%$%e482621482754%_
                                   _%$%hd482622482758%_
                                   _%$%tl482623482761%_
                                   _%$%e482624482764%_
                                   _%$%hd482625482768%_
                                   _%$%tl482626482771%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g482617482664%_)))))
                  (let () (declare (not safe)) (_%$%g482617482664%_))))))))
    (define |gxc[1]#verify-procedure!|
      (lambda (_%ctx484300%_ _%id484302%_)
        (let ((_%proc484306%_
               (let ((__tmp487819
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id484302%_)))))
                 (declare (not safe))
                 (with-catch false __tmp487819))))
          (if (procedure? _%proc484306%_)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown procedure"
                 _%ctx484300%_
                 _%id484302%_))))))
    (define |gxc[1]#verify-class!|
      (lambda (_%ctx484291%_ _%id484293%_)
        (let ((_%klass484297%_
               (let ((__tmp487820
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#eval-syntax__0 _%id484293%_)))))
                 (declare (not safe))
                 (with-catch false __tmp487820))))
          (if (##structure-instance-of? _%klass484297%_ 'class)
              '#!void
              (let ()
                (declare (not safe))
                (gx#raise-syntax-error
                 '#f
                 '"unknown class"
                 _%ctx484291%_
                 _%id484293%_))))))
    (define |gxc[1]#primitive-type-term|
      (lambda (_%ctx484067%_ _%spec484069%_)
        (letrec ((_%project484071%_
                  (lambda (_%type484151%_)
                    (let* ((_%$%g484153484177%_
                            (let ((__method487779
                                   (let ()
                                     (declare (not safe))
                                     (method-ref _%type484151%_ ':type))))
                              (if __method487779
                                  (let ()
                                    (declare (not safe))
                                    (__method487779 _%type484151%_))
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (error '"Missing method"
                                             _%type484151%_
                                             ':type))
                                    '#!void))))
                           (_%$%else484157484189%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Unsupported primitive signature type"
                                 _%ctx484067%_
                                 _%spec484069%_)))))
                      (let ((_%$%K484169484260%_
                             (lambda (_%args484255%_
                                      _%base484257%_
                                      _%name484258%_)
                               (cons 'application
                                     (cons _%name484258%_
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (_%project484071%_
                                                    _%base484257%_))
                                                 (map _%project484071%_
                                                      _%args484255%_))))))
                            (_%$%K484162484230%_
                             (lambda (_%descriptor484227%_)
                               (##structure-ref
                                (let ()
                                  (declare (not safe))
                                  (gx#resolve-identifier__0
                                   _%descriptor484227%_))
                                '1
                                gx#binding::t
                                '#f)))
                            (_%$%K484159484199%_
                             (lambda (_%args484195%_ _%tag484197%_)
                               (cons _%tag484197%_
                                     (map _%project484071%_ _%args484195%_)))))
                        (let* ((_%__match487257487258%_
                                (lambda (_%$%hd484160484203%_
                                         _%$%tl484161484206%_)
                                  (if (##eq? _%$%hd484160484203%_ 'values)
                                      (let ((_%tag484209%_
                                             _%$%hd484160484203%_)
                                            (_%args484218%_
                                             _%$%tl484161484206%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K484159484199%_
                                           _%args484218%_
                                           _%tag484209%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else484157484189%_)))))
                               (_%__match487253487254%_
                                (lambda (_%$%hd484160484203%_
                                         _%$%tl484161484206%_)
                                  (if (##eq? _%$%hd484160484203%_ 'union)
                                      (let ((_%tag484209%_
                                             _%$%hd484160484203%_)
                                            (_%args484215%_
                                             _%$%tl484161484206%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K484159484199%_
                                           _%args484215%_
                                           _%tag484209%_)))
                                      (_%__match487257487258%_
                                       _%$%hd484160484203%_
                                       _%$%tl484161484206%_)))))
                          (if (pair? _%$%g484153484177%_)
                              (let ((_%$%tl484171484267%_
                                     (##cdr _%$%g484153484177%_))
                                    (_%$%hd484170484264%_
                                     (##car _%$%g484153484177%_)))
                                (if (##eq? _%$%hd484170484264%_ 'application)
                                    (if (pair? _%$%tl484171484267%_)
                                        (let ((_%$%tl484173484273%_
                                               (##cdr _%$%tl484171484267%_))
                                              (_%$%hd484172484270%_
                                               (##car _%$%tl484171484267%_)))
                                          (if (pair? _%$%tl484173484273%_)
                                              (let ((_%$%tl484175484282%_
                                                     (##cdr _%$%tl484173484273%_))
                                                    (_%$%hd484174484279%_
                                                     (##car _%$%tl484173484273%_)))
                                                (let ((_%name484276%_
                                                       _%$%hd484172484270%_)
                                                      (_%base484285%_
                                                       _%$%hd484174484279%_)
                                                      (_%args484288%_
                                                       _%$%tl484175484282%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%K484169484260%_
                                                     _%args484288%_
                                                     _%base484285%_
                                                     _%name484276%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else484157484189%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else484157484189%_)))
                                    (if (##eq? _%$%hd484170484264%_ 'class)
                                        (if (pair? _%$%tl484171484267%_)
                                            (let ((_%$%tl484166484240%_
                                                   (##cdr _%$%tl484171484267%_)))
                                              (if (pair? _%$%tl484166484240%_)
                                                  (let* ((_%$%hd484167484244%_
                                                          (##car _%$%tl484166484240%_))
                                                         (_%descriptor484248%_
                                                          _%$%hd484167484244%_))
                                                    (declare (not safe))
                                                    (_%$%K484162484230%_
                                                     _%descriptor484248%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else484157484189%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else484157484189%_)))
                                        (if (##eq? _%$%hd484170484264%_
                                                   'nullable)
                                            (let ((_%tag484209%_
                                                   _%$%hd484170484264%_)
                                                  (_%args484212%_
                                                   _%$%tl484171484267%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%K484159484199%_
                                                 _%args484212%_
                                                 _%tag484209%_)))
                                            (_%__match487253487254%_
                                             _%$%hd484170484264%_
                                             _%$%tl484171484267%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%else484157484189%_)))))))))
          (let* ((_%__stx487262487264%_ _%spec484069%_)
                 (_%$%g484075484089%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx487262487264%_)))))
            (let ((_%__kont487265487266%_
                   (lambda (_%$%g484077484131%_)
                     (cons 'soft
                           (cons (|gxc[1]#primitive-type-term|
                                  _%ctx484067%_
                                  _%$%g484077484131%_)
                                 '()))))
                  (_%__kont487267487268%_
                   (lambda ()
                     (if (or (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%spec484069%_))
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeReference[1]#type-identifier?|
                                _%spec484069%_)))
                         (let ((__tmp487821
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                   _%ctx484067%_
                                   _%spec484069%_))))
                           (declare (not safe))
                           (_%project484071%_ __tmp487821))
                         (begin
                           (|gxc[1]#verify-class!|
                            _%ctx484067%_
                            _%spec484069%_)
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%spec484069%_)))))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx487262487264%_))
                  (let ((_%$%e484078484111%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx487262487264%_))))
                    (let ((_%$%tl484080484118%_ (##cdr _%$%e484078484111%_))
                          (_%$%hd484079484115%_ (##car _%$%e484078484111%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd484079484115%_))
                          (if (let ((__tmp487822 |gxc[1]#_g487823_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp487822
                                 _%$%hd484079484115%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl484080484118%_))
                                  (let ((_%$%e484081484121%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl484080484118%_))))
                                    (let ((_%$%tl484083484128%_
                                           (##cdr _%$%e484081484121%_))
                                          (_%$%hd484082484125%_
                                           (##car _%$%e484081484121%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl484083484128%_))
                                          (_%__kont487265487266%_
                                           _%$%hd484082484125%_)
                                          (_%__kont487267487268%_))))
                                  (_%__kont487267487268%_))
                              (_%__kont487267487268%_))
                          (_%__kont487267487268%_))))
                  (_%__kont487267487268%_)))))))
    (define |gxc[1]#parse-signature|
      (lambda (_%ctx483248%_ _%proc483250%_ _%sig483251%_)
        (letrec ((_%signature-arity483253%_
                  (lambda (_%args483999%_)
                    (let _%loop484002%_ ((_%rest484005%_ _%args483999%_)
                                         (_%count484007%_ '0))
                      (let* ((_%$%rest484008484019%_ _%rest484005%_)
                             (_%$%E484012484025%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (error '"No clause matching"
                                         _%$%rest484008484019%_
                                         '([_ . rest])
                                         '([])
                                         '(_)))
                                '#!void)))
                        (let ((_%$%K484015484056%_
                               (lambda (_%rest484053%_)
                                 (let ((__tmp487824 (fx+ _%count484007%_ '1)))
                                   (declare (not safe))
                                   (_%loop484002%_
                                    _%rest484053%_
                                    __tmp487824))))
                              (_%$%K484014484045%_ (lambda () _%count484007%_))
                              (_%$%K484013484033%_
                               (lambda () (cons _%count484007%_ '()))))
                          (let ((_%$%try-match484010484049%_
                                 (lambda ()
                                   (if (null? _%$%rest484008484019%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K484014484045%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K484013484033%_))))))
                            (if (pair? _%$%rest484008484019%_)
                                (let* ((_%$%tl484017484060%_
                                        (##cdr _%$%rest484008484019%_))
                                       (_%rest484064%_ _%$%tl484017484060%_))
                                  (declare (not safe))
                                  (_%$%K484015484056%_ _%rest484064%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%try-match484010484049%_)))))))))
                 (_%make-signature483255%_
                  (lambda (_%args483812%_
                           _%return483814%_
                           _%effect483815%_
                           _%unchecked483816%_)
                    (letrec* ((_%domain483818%_
                               (lambda (_%formals483990%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%formals483990%_))
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%ctx483248%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-car _%formals483990%_)))
                                           (let ((__tmp487825
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-cdr
                                                     _%formals483990%_))))
                                             (declare (not safe))
                                             (_%domain483818%_ __tmp487825)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-null? _%formals483990%_))
                                         '()
                                         (|gxc[1]#primitive-type-term|
                                          _%ctx483248%_
                                          _%formals483990%_)))))
                              (_g487826_
                               (let ((_g487827_
                                      (if _%unchecked483816%_
                                          (|gxc[1]#verify-procedure!|
                                           _%ctx483248%_
                                           _%unchecked483816%_)
                                          '#!void)))
                                 #!void
                                 _g487827_))
                              (_%soft-rest?483820%_
                               (let* ((_%__stx487298487300%_ _%args483812%_)
                                      (_%$%g483931483944%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx487298487300%_)))))
                                 (let ((_%__kont487301487302%_ (lambda () '#t))
                                       (_%__kont487303487304%_
                                        (lambda () '#f)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-pair? _%__stx487298487300%_))
                                       (let ((_%$%e483933483962%_
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-e
                                                 _%__stx487298487300%_))))
                                         (let ((_%$%tl483935483969%_
                                                (##cdr _%$%e483933483962%_))
                                               (_%$%hd483934483966%_
                                                (##car _%$%e483933483962%_)))
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#identifier?
                                                  _%$%hd483934483966%_))
                                               (if (let ((__tmp487829
                                                          |gxc[1]#_g487830_|))
                                                     (declare (not safe))
                                                     (gx#free-identifier=?
                                                      __tmp487829
                                                      _%$%hd483934483966%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl483935483969%_))
                                                       (let ((_%$%e483936483972%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl483935483969%_))))
                 (let ((_%$%tl483938483979%_ (##cdr _%$%e483936483972%_))
                       (_%$%hd483937483976%_ (##car _%$%e483936483972%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-null? _%$%tl483938483979%_))
                       (_%__kont487301487302%_)
                       (_%__kont487303487304%_))))
               (_%__kont487303487304%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont487303487304%_))
                                               (_%__kont487303487304%_))))
                                       (_%__kont487303487304%_))))))
                      (let ((_%arity483824%_
                             (if _%soft-rest?483820%_
                                 (cons '0 '())
                                 (let ((__tmp487831
                                        (let ()
                                          (declare (not safe))
                                          (gx#stx-map1
                                           gx#stx-e
                                           _%args483812%_))))
                                   (declare (not safe))
                                   (_%signature-arity483253%_ __tmp487831)))))
                        (if _%effect483815%_
                            (let ((_%effect483827%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax->datum _%effect483815%_))))
                              (if (and (list? _%effect483827%_)
                                       (let ()
                                         (declare (not safe))
                                         (andmap__0 symbol? _%effect483827%_)))
                                  '#!void
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"bad effect"
                                     _%ctx483248%_
                                     _%proc483250%_
                                     _%effect483827%_))))
                            '#!void)
                        (cons _%arity483824%_
                              (cons (let* ((_%$%g483830483853%_
                                            (lambda (_%$%g483831483849%_)
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g483831483849%_))))
                                           (_%$%g483829483926%_
                                            (lambda (_%$%g483831483857%_)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%g483831483857%_))
                                                  (let ((_%$%e483836483860%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%g483831483857%_))))
                                                    (let ((_%$%hd483837483864%_
                                                           (##car _%$%e483836483860%_))
                                                          (_%$%tl483838483867%_
                                                           (##cdr _%$%e483836483860%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl483838483867%_))
                                                          (let ((_%$%e483839483870%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl483838483867%_))))
                    (let ((_%$%hd483840483874%_ (##car _%$%e483839483870%_))
                          (_%$%tl483841483877%_ (##cdr _%$%e483839483870%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl483841483877%_))
                          (let ((_%$%e483842483880%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl483841483877%_))))
                            (let ((_%$%hd483843483884%_
                                   (##car _%$%e483842483880%_))
                                  (_%$%tl483844483887%_
                                   (##cdr _%$%e483842483880%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl483844483887%_))
                                  (let ((_%$%e483845483890%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl483844483887%_))))
                                    (let ((_%$%hd483846483894%_
                                           (##car _%$%e483845483890%_))
                                          (_%$%tl483847483897%_
                                           (##cdr _%$%e483845483890%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl483847483897%_))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'make-!signature))
                                                (cons 'arguments:
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd483837483864%_ '()))
                    (cons 'return:
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f 'quote))
                                      (cons _%$%hd483840483874%_ '()))
                                (cons 'effect:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'quote))
                                                  (cons _%$%hd483843483884%_
                                                        '()))
                                            (cons 'unchecked:
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons _%$%hd483846483894%_ '()))
                (cons 'origin:
                      (cons (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0 '#f 'quote))
                                  (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0 '#f 'builtin))
                                        '()))
                            '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g483830483853%_
                                             _%$%g483831483857%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g483830483853%_
                                     _%$%g483831483857%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g483830483853%_ _%$%g483831483857%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g483830483853%_ _%$%g483831483857%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g483830483853%_
                                                     _%$%g483831483857%_)))))
                                           (__tmp487832
                                            (list (if _%soft-rest?483820%_
                                                      (|gxc[1]#primitive-type-term|
                                                       _%ctx483248%_
                                                       _%args483812%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%domain483818%_
                                                         _%args483812%_)))
                                                  (|gxc[1]#primitive-type-term|
                                                   _%ctx483248%_
                                                   _%return483814%_)
                                                  _%effect483815%_
                                                  _%unchecked483816%_)))
                                      (declare (not safe))
                                      (_%$%g483829483926%_ __tmp487832))
                                    '())))))))
          (|gxc[1]#verify-procedure!| _%ctx483248%_ _%proc483250%_)
          (let* ((_%__stx487326487328%_ _%sig483251%_)
                 (_%$%g483262483365%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx487326487328%_)))))
            (let ((_%__kont487329487330%_
                   (lambda (_%$%g483264483793%_ _%$%g483265483795%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature483255%_
                        _%$%g483265483795%_
                        _%$%g483264483793%_
                        '#f
                        '#f))))
                  (_%__kont487331487332%_
                   (lambda (_%$%g483272483744%_
                            _%$%g483273483746%_
                            _%$%g483274483747%_)
                     (let ()
                       (declare (not safe))
                       (_%make-signature483255%_
                        _%$%g483274483747%_
                        _%$%g483273483746%_
                        _%$%g483272483744%_
                        '#f))))
                  (_%__kont487333487334%_
                   (lambda (_%$%g483288483668%_
                            _%$%g483289483670%_
                            _%$%g483290483671%_)
                     (let ((__tmp487833
                            (let ((__tmp487834
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc483250%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp487834))))
                       (declare (not safe))
                       (_%make-signature483255%_
                        _%$%g483290483671%_
                        _%$%g483289483670%_
                        _%$%g483288483668%_
                        __tmp487833))))
                  (_%__kont487335487336%_
                   (lambda (_%$%g483308483574%_
                            _%$%g483309483576%_
                            _%$%g483310483577%_
                            _%$%g483311483578%_)
                     (let ((__tmp487835
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g483308483574%_))))
                       (declare (not safe))
                       (_%make-signature483255%_
                        _%$%g483311483578%_
                        _%$%g483310483577%_
                        _%$%g483309483576%_
                        __tmp487835))))
                  (_%__kont487337487338%_
                   (lambda (_%$%g483332483481%_ _%$%g483333483483%_)
                     (let ((__tmp487836
                            (let ((__tmp487837
                                   (let ()
                                     (declare (not safe))
                                     (gx#stx-e _%proc483250%_))))
                              (declare (not safe))
                              (make-symbol__1 '"##" __tmp487837))))
                       (declare (not safe))
                       (_%make-signature483255%_
                        _%$%g483333483483%_
                        _%$%g483332483481%_
                        '#f
                        __tmp487836))))
                  (_%__kont487339487340%_
                   (lambda (_%$%g483344483416%_
                            _%$%g483345483418%_
                            _%$%g483346483419%_)
                     (let ((__tmp487838
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%g483344483416%_))))
                       (declare (not safe))
                       (_%make-signature483255%_
                        _%$%g483346483419%_
                        _%$%g483345483418%_
                        '#f
                        __tmp487838)))))
              (let* ((_%__match487531487532%_
                      (lambda (_%$%e483347483372%_
                               _%$%hd483348483376%_
                               _%$%tl483349483379%_
                               _%$%e483350483382%_
                               _%$%hd483351483386%_
                               _%$%tl483352483389%_
                               _%$%e483353483392%_
                               _%$%hd483354483396%_
                               _%$%tl483355483399%_
                               _%$%e483356483402%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl483355483399%_))
                            (let ((_%$%e483357483406%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl483355483399%_))))
                              (let ((_%$%tl483359483413%_
                                     (##cdr _%$%e483357483406%_))
                                    (_%$%hd483358483410%_
                                     (##car _%$%e483357483406%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl483359483413%_))
                                    (_%__kont487339487340%_
                                     _%$%hd483358483410%_
                                     _%$%hd483351483386%_
                                     _%$%hd483348483376%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g483262483365%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g483262483365%_)))))
                     (_%__match487503487504%_
                      (lambda (_%$%e483334483447%_
                               _%$%hd483335483451%_
                               _%$%tl483336483454%_
                               _%$%e483337483457%_
                               _%$%hd483338483461%_
                               _%$%tl483339483464%_
                               _%$%e483340483467%_
                               _%$%hd483341483471%_
                               _%$%tl483342483474%_
                               _%$%e483343483477%_)
                        (if (equal? _%$%e483343483477%_ 'unchecked:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl483342483474%_))
                                (_%__kont487337487338%_
                                 _%$%hd483338483461%_
                                 _%$%hd483335483451%_)
                                (_%__match487531487532%_
                                 _%$%e483334483447%_
                                 _%$%hd483335483451%_
                                 _%$%tl483336483454%_
                                 _%$%e483337483457%_
                                 _%$%hd483338483461%_
                                 _%$%tl483339483464%_
                                 _%$%e483340483467%_
                                 _%$%hd483341483471%_
                                 _%$%tl483342483474%_
                                 _%$%e483343483477%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g483262483365%_)))))
                     (_%__match487473487474%_
                      (lambda (_%$%e483312483506%_
                               _%$%hd483313483510%_
                               _%$%tl483314483513%_
                               _%$%e483315483516%_
                               _%$%hd483316483520%_
                               _%$%tl483317483523%_
                               _%$%e483318483526%_
                               _%$%hd483319483530%_
                               _%$%tl483320483533%_
                               _%$%e483321483536%_
                               _%$%e483322483540%_
                               _%$%hd483323483544%_
                               _%$%tl483324483547%_
                               _%$%e483325483550%_
                               _%$%hd483326483554%_
                               _%$%tl483327483557%_
                               _%$%e483328483560%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl483327483557%_))
                            (let ((_%$%e483329483564%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl483327483557%_))))
                              (let ((_%$%tl483331483571%_
                                     (##cdr _%$%e483329483564%_))
                                    (_%$%hd483330483568%_
                                     (##car _%$%e483329483564%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl483331483571%_))
                                    (_%__kont487335487336%_
                                     _%$%hd483330483568%_
                                     _%$%hd483323483544%_
                                     _%$%hd483316483520%_
                                     _%$%hd483313483510%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g483262483365%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g483262483365%_)))))
                     (_%__match487417487418%_
                      (lambda (_%$%e483291483610%_
                               _%$%hd483292483614%_
                               _%$%tl483293483617%_
                               _%$%e483294483620%_
                               _%$%hd483295483624%_
                               _%$%tl483296483627%_
                               _%$%e483297483630%_
                               _%$%hd483298483634%_
                               _%$%tl483299483637%_
                               _%$%e483300483640%_
                               _%$%e483301483644%_
                               _%$%hd483302483648%_
                               _%$%tl483303483651%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl483303483651%_))
                            (let ((_%$%e483304483654%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl483303483651%_))))
                              (let ((_%$%tl483306483661%_
                                     (##cdr _%$%e483304483654%_))
                                    (_%$%hd483305483658%_
                                     (##car _%$%e483304483654%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd483305483658%_))
                                    (let ((_%$%e483307483664%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd483305483658%_))))
                                      (if (equal? _%$%e483307483664%_
                                                  'unchecked:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl483306483661%_))
                                              (_%__kont487333487334%_
                                               _%$%hd483302483648%_
                                               _%$%hd483295483624%_
                                               _%$%hd483292483614%_)
                                              (_%__match487473487474%_
                                               _%$%e483291483610%_
                                               _%$%hd483292483614%_
                                               _%$%tl483293483617%_
                                               _%$%e483294483620%_
                                               _%$%hd483295483624%_
                                               _%$%tl483296483627%_
                                               _%$%e483297483630%_
                                               _%$%hd483298483634%_
                                               _%$%tl483299483637%_
                                               _%$%e483300483640%_
                                               _%$%e483301483644%_
                                               _%$%hd483302483648%_
                                               _%$%tl483303483651%_
                                               _%$%e483304483654%_
                                               _%$%hd483305483658%_
                                               _%$%tl483306483661%_
                                               _%$%e483307483664%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g483262483365%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g483262483365%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g483262483365%_)))))
                     (_%__match487367487368%_
                      (lambda (_%$%e483275483700%_
                               _%$%hd483276483704%_
                               _%$%tl483277483707%_
                               _%$%e483278483710%_
                               _%$%hd483279483714%_
                               _%$%tl483280483717%_)
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl483280483717%_))
                            (let ((_%$%e483281483720%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl483280483717%_))))
                              (let ((_%$%tl483283483727%_
                                     (##cdr _%$%e483281483720%_))
                                    (_%$%hd483282483724%_
                                     (##car _%$%e483281483720%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-datum? _%$%hd483282483724%_))
                                    (let ((_%$%e483284483730%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#stx-e _%$%hd483282483724%_))))
                                      (if (equal? _%$%e483284483730%_ 'effect:)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl483283483727%_))
                                              (let ((_%$%e483285483734%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl483283483727%_))))
                                                (let ((_%$%tl483287483741%_
                                                       (##cdr _%$%e483285483734%_))
                                                      (_%$%hd483286483738%_
                                                       (##car _%$%e483285483734%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl483287483741%_))
                                                      (_%__kont487331487332%_
                                                       _%$%hd483286483738%_
                                                       _%$%hd483279483714%_
                                                       _%$%hd483276483704%_)
                                                      (_%__match487417487418%_
                                                       _%$%e483275483700%_
                                                       _%$%hd483276483704%_
                                                       _%$%tl483277483707%_
                                                       _%$%e483278483710%_
                                                       _%$%hd483279483714%_
                                                       _%$%tl483280483717%_
                                                       _%$%e483281483720%_
                                                       _%$%hd483282483724%_
                                                       _%$%tl483283483727%_
                                                       _%$%e483284483730%_
                                                       _%$%e483285483734%_
                                                       _%$%hd483286483738%_
                                                       _%$%tl483287483741%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g483262483365%_)))
                                          (_%__match487503487504%_
                                           _%$%e483275483700%_
                                           _%$%hd483276483704%_
                                           _%$%tl483277483707%_
                                           _%$%e483278483710%_
                                           _%$%hd483279483714%_
                                           _%$%tl483280483717%_
                                           _%$%e483281483720%_
                                           _%$%hd483282483724%_
                                           _%$%tl483283483727%_
                                           _%$%e483284483730%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g483262483365%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g483262483365%_))))))
                (if (let ()
                      (declare (not safe))
                      (gx#stx-pair? _%__stx487326487328%_))
                    (let ((_%$%e483266483773%_
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%__stx487326487328%_))))
                      (let ((_%$%tl483268483780%_ (##cdr _%$%e483266483773%_))
                            (_%$%hd483267483777%_ (##car _%$%e483266483773%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%$%tl483268483780%_))
                            (let ((_%$%e483269483783%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%$%tl483268483780%_))))
                              (let ((_%$%tl483271483790%_
                                     (##cdr _%$%e483269483783%_))
                                    (_%$%hd483270483787%_
                                     (##car _%$%e483269483783%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-null? _%$%tl483271483790%_))
                                    (_%__kont487329487330%_
                                     _%$%hd483270483787%_
                                     _%$%hd483267483777%_)
                                    (_%__match487367487368%_
                                     _%$%e483266483773%_
                                     _%$%hd483267483777%_
                                     _%$%tl483268483780%_
                                     _%$%e483269483783%_
                                     _%$%hd483270483787%_
                                     _%$%tl483271483790%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g483262483365%_)))))
                    (let () (declare (not safe)) (_%$%g483262483365%_)))))))))
    (define |gxc[1]#signature->unchecked-signature|
      (lambda (_%sig482859%_)
        (let* ((_%$%g482862482942%_
                (lambda (_%$%g482863482938%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g482863482938%_))))
               (_%$%g482861483244%_
                (lambda (_%$%g482863482946%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g482863482946%_))
                      (let ((_%$%e482869482949%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g482863482946%_))))
                        (let ((_%$%hd482870482953%_
                               (##car _%$%e482869482949%_))
                              (_%$%tl482871482956%_
                               (##cdr _%$%e482869482949%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl482871482956%_))
                              (let ((_%$%e482872482959%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl482871482956%_))))
                                (let ((_%$%hd482873482963%_
                                       (##car _%$%e482872482959%_))
                                      (_%$%tl482874482966%_
                                       (##cdr _%$%e482872482959%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-datum? _%$%hd482873482963%_))
                                      (let ((_%$%e482875482969%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#stx-e
                                                _%$%hd482873482963%_))))
                                        (if (equal? _%$%e482875482969%_
                                                    'arguments:)
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl482874482966%_))
                                                (let ((_%$%e482876482973%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl482874482966%_))))
                                                  (let ((_%$%hd482877482977%_
                                                         (##car _%$%e482876482973%_))
                                                        (_%$%tl482878482980%_
                                                         (##cdr _%$%e482876482973%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd482877482977%_))
                                                        (let ((_%$%e482879482983%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd482877482977%_))))
                  (let ((_%$%hd482880482987%_ (##car _%$%e482879482983%_))
                        (_%$%tl482881482990%_ (##cdr _%$%e482879482983%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#identifier? _%$%hd482880482987%_))
                        (if (let ((__tmp487839 |gxc[1]#_g487840_|))
                              (declare (not safe))
                              (gx#free-identifier=?
                               __tmp487839
                               _%$%hd482880482987%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl482881482990%_))
                                (let ((_%$%e482882482993%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl482881482990%_))))
                                  (let ((_%$%hd482883482997%_
                                         (##car _%$%e482882482993%_))
                                        (_%$%tl482884483000%_
                                         (##cdr _%$%e482882482993%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl482884483000%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl482878482980%_))
                                            (let ((_%$%e482885483003%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl482878482980%_))))
                                              (let ((_%$%hd482886483007%_
                                                     (##car _%$%e482885483003%_))
                                                    (_%$%tl482887483010%_
                                                     (##cdr _%$%e482885483003%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-datum?
                                                       _%$%hd482886483007%_))
                                                    (let ((_%$%e482888483013%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-e
                                                              _%$%hd482886483007%_))))
                                                      (if (equal? _%$%e482888483013%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          'return:)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%tl482887483010%_))
                      (let ((_%$%e482889483017%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%tl482887483010%_))))
                        (let ((_%$%hd482890483021%_
                               (##car _%$%e482889483017%_))
                              (_%$%tl482891483024%_
                               (##cdr _%$%e482889483017%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd482890483021%_))
                              (let ((_%$%e482892483027%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd482890483021%_))))
                                (let ((_%$%hd482893483031%_
                                       (##car _%$%e482892483027%_))
                                      (_%$%tl482894483034%_
                                       (##cdr _%$%e482892483027%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd482893483031%_))
                                      (if (let ((__tmp487841
                                                 |gxc[1]#_g487842_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp487841
                                             _%$%hd482893483031%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl482894483034%_))
                                              (let ((_%$%e482895483037%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl482894483034%_))))
                                                (let ((_%$%hd482896483041%_
                                                       (##car _%$%e482895483037%_))
                                                      (_%$%tl482897483044%_
                                                       (##cdr _%$%e482895483037%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl482897483044%_))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl482891483024%_))
                                                          (let ((_%$%e482898483047%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl482891483024%_))))
                    (let ((_%$%hd482899483051%_ (##car _%$%e482898483047%_))
                          (_%$%tl482900483054%_ (##cdr _%$%e482898483047%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-datum? _%$%hd482899483051%_))
                          (let ((_%$%e482901483057%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#stx-e _%$%hd482899483051%_))))
                            (if (equal? _%$%e482901483057%_ 'effect:)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%tl482900483054%_))
                                    (let ((_%$%e482902483061%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%tl482900483054%_))))
                                      (let ((_%$%hd482903483065%_
                                             (##car _%$%e482902483061%_))
                                            (_%$%tl482904483068%_
                                             (##cdr _%$%e482902483061%_)))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%hd482903483065%_))
                                            (let ((_%$%e482905483071%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%hd482903483065%_))))
                                              (let ((_%$%hd482906483075%_
                                                     (##car _%$%e482905483071%_))
                                                    (_%$%tl482907483078%_
                                                     (##cdr _%$%e482905483071%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#identifier?
                                                       _%$%hd482906483075%_))
                                                    (if (let ((__tmp487843
                                                               |gxc[1]#_g487844_|))
                                                          (declare (not safe))
                                                          (gx#free-identifier=?
                                                           __tmp487843
                                                           _%$%hd482906483075%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-pair?
                                                               _%$%tl482907483078%_))
                                                            (let ((_%$%e482908483081%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#syntax-e _%$%tl482907483078%_))))
                      (let ((_%$%hd482909483085%_ (##car _%$%e482908483081%_))
                            (_%$%tl482910483088%_ (##cdr _%$%e482908483081%_)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-null? _%$%tl482910483088%_))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl482904483068%_))
                                (let ((_%$%e482911483091%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl482904483068%_))))
                                  (let ((_%$%hd482912483095%_
                                         (##car _%$%e482911483091%_))
                                        (_%$%tl482913483098%_
                                         (##cdr _%$%e482911483091%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-datum? _%$%hd482912483095%_))
                                        (let ((_%$%e482914483101%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#stx-e
                                                  _%$%hd482912483095%_))))
                                          (if (equal? _%$%e482914483101%_
                                                      'unchecked:)
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair?
                                                     _%$%tl482913483098%_))
                                                  (let ((_%$%e482915483105%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-e
                                                            _%$%tl482913483098%_))))
                                                    (let ((_%$%hd482916483109%_
                                                           (##car _%$%e482915483105%_))
                                                          (_%$%tl482917483112%_
                                                           (##cdr _%$%e482915483105%_)))
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%hd482916483109%_))
                                                          (let ((_%$%e482918483115%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%hd482916483109%_))))
                    (let ((_%$%hd482919483119%_ (##car _%$%e482918483115%_))
                          (_%$%tl482920483122%_ (##cdr _%$%e482918483115%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#identifier? _%$%hd482919483119%_))
                          (if (let ((__tmp487845 |gxc[1]#_g487846_|))
                                (declare (not safe))
                                (gx#free-identifier=?
                                 __tmp487845
                                 _%$%hd482919483119%_))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%tl482920483122%_))
                                  (let ((_%$%e482921483125%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e
                                            _%$%tl482920483122%_))))
                                    (let ((_%$%hd482922483129%_
                                           (##car _%$%e482921483125%_))
                                          (_%$%tl482923483132%_
                                           (##cdr _%$%e482921483125%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl482923483132%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl482917483112%_))
                                              (let ((_%$%e482924483135%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl482917483112%_))))
                                                (let ((_%$%hd482925483139%_
                                                       (##car _%$%e482924483135%_))
                                                      (_%$%tl482926483142%_
                                                       (##cdr _%$%e482924483135%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-datum?
                                                         _%$%hd482925483139%_))
                                                      (let ((_%$%e482927483145%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-e _%$%hd482925483139%_))))
                (if (equal? _%$%e482927483145%_ 'origin:)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl482926483142%_))
                        (let ((_%$%e482928483149%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl482926483142%_))))
                          (let ((_%$%hd482929483153%_
                                 (##car _%$%e482928483149%_))
                                (_%$%tl482930483156%_
                                 (##cdr _%$%e482928483149%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%hd482929483153%_))
                                (let ((_%$%e482931483159%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%hd482929483153%_))))
                                  (let ((_%$%hd482932483163%_
                                         (##car _%$%e482931483159%_))
                                        (_%$%tl482933483166%_
                                         (##cdr _%$%e482931483159%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#identifier?
                                           _%$%hd482932483163%_))
                                        (if (let ((__tmp487847
                                                   |gxc[1]#_g487848_|))
                                              (declare (not safe))
                                              (gx#free-identifier=?
                                               __tmp487847
                                               _%$%hd482932483163%_))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl482933483166%_))
                                                (let ((_%$%e482934483169%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl482933483166%_))))
                                                  (let ((_%$%hd482935483173%_
                                                         (##car _%$%e482934483169%_))
                                                        (_%$%tl482936483176%_
                                                         (##cdr _%$%e482934483169%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-null?
                                                           _%$%tl482936483176%_))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl482930483156%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#stx-e _%$%hd482922483129%_))
                        (cons _%$%hd482922483129%_
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             'make-!signature))
                                          (cons 'return:
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'quote))
                                                            (cons _%$%hd482896483041%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons 'effect:
                    (cons (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd482909483085%_ '()))
                          (cons 'origin:
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd482935483173%_ '()))
                                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '#f)
                    (let ()
                      (declare (not safe))
                      (_%$%g482862482942%_ _%$%g482863482946%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g482862482942%_ _%$%g482863482946%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g482862482942%_
                                                   _%$%g482863482946%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g482862482942%_
                                               _%$%g482863482946%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482862482942%_
                                           _%$%g482863482946%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g482862482942%_ _%$%g482863482946%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g482862482942%_ _%$%g482863482946%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%g482862482942%_ _%$%g482863482946%_))))
              (let ()
                (declare (not safe))
                (_%$%g482862482942%_ _%$%g482863482946%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g482862482942%_
                                                 _%$%g482863482946%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g482862482942%_
                                             _%$%g482863482946%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g482862482942%_ _%$%g482863482946%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%g482862482942%_ _%$%g482863482946%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g482862482942%_ _%$%g482863482946%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g482862482942%_ _%$%g482863482946%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g482862482942%_
                                                     _%$%g482863482946%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g482862482942%_
                                                 _%$%g482863482946%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482862482942%_
                                           _%$%g482863482946%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g482862482942%_ _%$%g482863482946%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g482862482942%_ _%$%g482863482946%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g482862482942%_ _%$%g482863482946%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g482862482942%_ _%$%g482863482946%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g482862482942%_
                                                       _%$%g482863482946%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g482862482942%_
                                               _%$%g482863482946%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g482862482942%_
                                       _%$%g482863482946%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g482862482942%_ _%$%g482863482946%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g482862482942%_ _%$%g482863482946%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g482862482942%_ _%$%g482863482946%_)))
              (let ()
                (declare (not safe))
                (_%$%g482862482942%_ _%$%g482863482946%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g482862482942%_
                                                 _%$%g482863482946%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g482862482942%_
                                             _%$%g482863482946%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g482862482942%_
                                         _%$%g482863482946%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482862482942%_ _%$%g482863482946%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482862482942%_ _%$%g482863482946%_)))
                  (let ()
                    (declare (not safe))
                    (_%$%g482862482942%_ _%$%g482863482946%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g482862482942%_
                                                       _%$%g482863482946%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g482862482942%_
                                               _%$%g482863482946%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g482862482942%_
                                           _%$%g482863482946%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g482862482942%_ _%$%g482863482946%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g482862482942%_ _%$%g482863482946%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g482862482942%_ _%$%g482863482946%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g482862482942%_ _%$%g482863482946%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g482862482942%_
                                                   _%$%g482863482946%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g482862482942%_
                                               _%$%g482863482946%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g482862482942%_
                                         _%$%g482863482946%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g482862482942%_ _%$%g482863482946%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g482862482942%_ _%$%g482863482946%_))))))
          (declare (not safe))
          (_%$%g482861483244%_ _%sig482859%_))))
    (define |gxc[:0:]#declare-primitive-predicate|
      (lambda (_%stx484310%_)
        (let* ((_%$%g484313484331%_
                (lambda (_%$%g484314484327%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g484314484327%_))))
               (_%$%g484312484386%_
                (lambda (_%$%g484314484335%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g484314484335%_))
                      (let ((_%$%e484317484338%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g484314484335%_))))
                        (let ((_%$%hd484318484342%_
                               (##car _%$%e484317484338%_))
                              (_%$%tl484319484345%_
                               (##cdr _%$%e484317484338%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl484319484345%_))
                              (let ((_%$%e484320484348%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl484319484345%_))))
                                (let ((_%$%hd484321484352%_
                                       (##car _%$%e484320484348%_))
                                      (_%$%tl484322484355%_
                                       (##cdr _%$%e484320484348%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl484322484355%_))
                                      (let ((_%$%e484323484358%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl484322484355%_))))
                                        (let ((_%$%hd484324484362%_
                                               (##car _%$%e484323484358%_))
                                              (_%$%tl484325484365%_
                                               (##cdr _%$%e484323484358%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-null?
                                                 _%$%tl484325484365%_))
                                              (if (and (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd484321484352%_))
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#identifier?
                                                          _%$%hd484324484362%_)))
                                                  (begin
                                                    (|gxc[1]#verify-procedure!|
                                                     _%stx484310%_
                                                     _%$%hd484321484352%_)
                                                    (|gxc[1]#verify-class!|
                                                     _%stx484310%_
                                                     _%$%hd484324484362%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'declare-type))
                                                          (cons _%$%hd484321484352%_
                                                                (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (declare (not safe))
                                      (gx#datum->syntax__0
                                       '#f
                                       'make-!primitive-predicate))
                                    (cons (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'quote))
                                                (cons _%$%hd484324484362%_
                                                      '()))
                                          '()))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g484313484331%_
                                                     _%$%g484314484335%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g484313484331%_
                                                 _%$%g484314484335%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g484313484331%_
                                         _%$%g484314484335%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484313484331%_ _%$%g484314484335%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484313484331%_ _%$%g484314484335%_))))))
          (declare (not safe))
          (_%$%g484312484386%_ _%stx484310%_))))
    (define |gxc[:0:]#declare-primitive-lambda|
      (lambda (_%stx484390%_)
        (letrec ((_%predicate484393%_
                  (lambda (_%spec485469%_)
                    (let* ((_%__stx487542487544%_ _%spec485469%_)
                           (_%$%g485473485487%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx487542487544%_)))))
                      (let ((_%__kont487545487546%_
                             (lambda (_%$%g485475485525%_)
                               _%$%g485475485525%_))
                            (_%__kont487547487548%_ (lambda () '#f)))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx487542487544%_))
                            (let ((_%$%e485476485505%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx487542487544%_))))
                              (let ((_%$%tl485478485512%_
                                     (##cdr _%$%e485476485505%_))
                                    (_%$%hd485477485509%_
                                     (##car _%$%e485476485505%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd485477485509%_))
                                    (if (let ((__tmp487849 |gxc[1]#_g487850_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp487849
                                           _%$%hd485477485509%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl485478485512%_))
                                            (let ((_%$%e485479485515%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl485478485512%_))))
                                              (let ((_%$%tl485481485522%_
                                                     (##cdr _%$%e485479485515%_))
                                                    (_%$%hd485480485519%_
                                                     (##car _%$%e485479485515%_)))
                                                (_%__kont487545487546%_
                                                 _%$%hd485480485519%_)))
                                            (_%__kont487547487548%_))
                                        (_%__kont487547487548%_))
                                    (_%__kont487547487548%_))))
                            (_%__kont487547487548%_))))))
                 (_%nominal484395%_
                  (lambda (_%spec485313%_)
                    (let* ((_%__stx487568487570%_ _%spec485313%_)
                           (_%$%g485318485346%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx487568487570%_)))))
                      (let ((_%__kont487571487572%_
                             (lambda (_%$%g485320485452%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 't::t))))
                            (_%__kont487573487574%_
                             (lambda (_%$%g485327485404%_ _%$%g485328485406%_)
                               _%$%g485327485404%_))
                            (_%__kont487575487576%_
                             (lambda () _%spec485313%_)))
                        (let ((_%__match487611487612%_
                               (lambda (_%$%e485329485364%_
                                        _%$%hd485330485368%_
                                        _%$%tl485331485371%_
                                        _%$%e485332485374%_
                                        _%$%hd485333485378%_
                                        _%$%tl485334485381%_)
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-pair? _%$%tl485334485381%_))
                                     (let ((_%$%e485335485384%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#syntax-e
                                               _%$%tl485334485381%_))))
                                       (let ((_%$%tl485337485391%_
                                              (##cdr _%$%e485335485384%_))
                                             (_%$%hd485336485388%_
                                              (##car _%$%e485335485384%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#identifier?
                                                _%$%hd485336485388%_))
                                             (if (let ((__tmp487851
                                                        |gxc[1]#_g487852_|))
                                                   (declare (not safe))
                                                   (gx#free-identifier=?
                                                    __tmp487851
                                                    _%$%hd485336485388%_))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%tl485337485391%_))
                                                     (let ((_%$%e485338485394%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%tl485337485391%_))))
                                                       (let ((_%$%tl485340485401%_
                                                              (##cdr _%$%e485338485394%_))
                                                             (_%$%hd485339485398%_
                                                              (##car _%$%e485338485394%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl485340485401%_))
                     (_%__kont487573487574%_
                      _%$%hd485339485398%_
                      _%$%hd485333485378%_)
                     (_%__kont487575487576%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont487575487576%_))
                                                 (_%__kont487575487576%_))
                                             (_%__kont487575487576%_))))
                                     (_%__kont487575487576%_)))))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%__stx487568487570%_))
                              (let ((_%$%e485321485432%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%__stx487568487570%_))))
                                (let ((_%$%tl485323485439%_
                                       (##cdr _%$%e485321485432%_))
                                      (_%$%hd485322485436%_
                                       (##car _%$%e485321485432%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#identifier? _%$%hd485322485436%_))
                                      (if (let ((__tmp487853
                                                 |gxc[1]#_g487854_|))
                                            (declare (not safe))
                                            (gx#free-identifier=?
                                             __tmp487853
                                             _%$%hd485322485436%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl485323485439%_))
                                              (let ((_%$%e485324485442%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl485323485439%_))))
                                                (let ((_%$%tl485326485449%_
                                                       (##cdr _%$%e485324485442%_))
                                                      (_%$%hd485325485446%_
                                                       (##car _%$%e485324485442%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl485326485449%_))
                                                      (_%__kont487571487572%_
                                                       _%$%hd485325485446%_)
                                                      (_%__match487611487612%_
                                                       _%$%e485321485432%_
                                                       _%$%hd485322485436%_
                                                       _%$%tl485323485439%_
                                                       _%$%e485324485442%_
                                                       _%$%hd485325485446%_
                                                       _%$%tl485326485449%_))))
                                              (_%__kont487575487576%_))
                                          (_%__kont487575487576%_))
                                      (_%__kont487575487576%_))))
                              (_%__kont487575487576%_)))))))
                 (_%project484396%_
                  (lambda (_%spec485238%_)
                    (let* ((_%__stx487632487634%_ _%spec485238%_)
                           (_%$%g485242485256%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx487632487634%_)))))
                      (let ((_%__kont487635487636%_
                             (lambda (_%$%g485244485294%_)
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'builtin-predicate-type))
                                     (cons (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'quote))
                                                 (cons _%$%g485244485294%_
                                                       '()))
                                           '()))))
                            (_%__kont487637487638%_
                             (lambda ()
                               (cons 'quote
                                     (cons (|gxc[1]#primitive-type-term|
                                            _%stx484390%_
                                            (let ()
                                              (declare (not safe))
                                              (_%nominal484395%_
                                               _%spec485238%_)))
                                           '())))))
                        (if (let ()
                              (declare (not safe))
                              (gx#stx-pair? _%__stx487632487634%_))
                            (let ((_%$%e485245485274%_
                                   (let ()
                                     (declare (not safe))
                                     (gx#syntax-e _%__stx487632487634%_))))
                              (let ((_%$%tl485247485281%_
                                     (##cdr _%$%e485245485274%_))
                                    (_%$%hd485246485278%_
                                     (##car _%$%e485245485274%_)))
                                (if (let ()
                                      (declare (not safe))
                                      (gx#identifier? _%$%hd485246485278%_))
                                    (if (let ((__tmp487855 |gxc[1]#_g487856_|))
                                          (declare (not safe))
                                          (gx#free-identifier=?
                                           __tmp487855
                                           _%$%hd485246485278%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl485247485281%_))
                                            (let ((_%$%e485248485284%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl485247485281%_))))
                                              (let ((_%$%tl485250485291%_
                                                     (##cdr _%$%e485248485284%_))
                                                    (_%$%hd485249485288%_
                                                     (##car _%$%e485248485284%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-null?
                                                       _%$%tl485250485291%_))
                                                    (_%__kont487635487636%_
                                                     _%$%hd485249485288%_)
                                                    (_%__kont487637487638%_))))
                                            (_%__kont487637487638%_))
                                        (_%__kont487637487638%_))
                                    (_%__kont487637487638%_))))
                            (_%__kont487637487638%_)))))))
          (let* ((_%$%g484398484430%_
                  (lambda (_%$%g484399484426%_)
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%$%g484399484426%_))))
                 (_%$%g484397485234%_
                  (lambda (_%$%g484399484434%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%g484399484434%_))
                        (let ((_%$%e484404484437%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%g484399484434%_))))
                          (let ((_%$%hd484405484441%_
                                 (##car _%$%e484404484437%_))
                                (_%$%tl484406484444%_
                                 (##cdr _%$%e484404484437%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl484406484444%_))
                                (let ((_%$%e484407484447%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl484406484444%_))))
                                  (let ((_%$%hd484408484451%_
                                         (##car _%$%e484407484447%_))
                                        (_%$%tl484409484454%_
                                         (##cdr _%$%e484407484447%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl484409484454%_))
                                        (let ((_%$%e484410484457%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl484409484454%_))))
                                          (let ((_%$%hd484411484461%_
                                                 (##car _%$%e484410484457%_))
                                                (_%$%tl484412484464%_
                                                 (##cdr _%$%e484410484457%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-pair?
                                                   _%$%tl484412484464%_))
                                                (let ((_%$%e484413484467%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-e
                                                          _%$%tl484412484464%_))))
                                                  (let ((_%$%hd484414484471%_
                                                         (##car _%$%e484413484467%_))
                                                        (_%$%tl484415484474%_
                                                         (##cdr _%$%e484413484467%_)))
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair/null?
                                                           _%$%tl484415484474%_))
                                                        (let ((_g487857_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-split-splice _%$%tl484415484474%_ '0))))
                  (begin
                    #!void
                    (let ((_%$%target484416484477%_ (##values-ref _g487857_ 0))
                          (_%$%tl484418484480%_ (##values-ref _g487857_ 1)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-null? _%$%tl484418484480%_))
                          (letrec ((_%$%loop484419484483%_
                                    (lambda (_%$%hd484417484487%_
                                             _%$%option484423484490%_)
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%hd484417484487%_))
                                          (let ((_%$%e484420484492%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%hd484417484487%_))))
                                            (let ((_%$%lp-hd484421484496%_
                                                   (##car _%$%e484420484492%_))
                                                  (_%$%lp-tl484422484499%_
                                                   (##cdr _%$%e484420484492%_)))
                                              (let ((__tmp487858
                                                     (cons _%$%lp-hd484421484496%_
                                                           _%$%option484423484490%_)))
                                                (declare (not safe))
                                                (_%$%loop484419484483%_
                                                 _%$%lp-tl484422484499%_
                                                 __tmp487858))))
                                          (let* ((_%$%option484424484502%_
                                                  (reverse _%$%option484423484490%_))
                                                 (_%fixed?484534%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#stx-list?
                                                     _%$%hd484411484461%_)))
                                                 (_%args484537%_
                                                  (if _%fixed?484534%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#stx-map1
                                                         identity
                                                         _%$%hd484411484461%_))
                                                      '#f))
                                                 (_%domains484540%_
                                                  (if _%fixed?484534%_
                                                      (map _%nominal484395%_
                                                           _%args484537%_)
                                                      _%$%hd484411484461%_))
                                                 (_%checks484554%_
                                                  (if _%fixed?484534%_
                                                      (let ((__tmp487860
                                                             (lambda (_%arg484543%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%pos484545%_)
                       (let ((_%$%pred484546484548%_
                              (let ()
                                (declare (not safe))
                                (_%predicate484393%_ _%arg484543%_))))
                         (if _%$%pred484546484548%_
                             (let ((_%pred484551%_ _%$%pred484546484548%_))
                               (cons _%pos484545%_ (cons _%pred484551%_ '())))
                             '#f))))
                    (__tmp487859 (##iota (length _%args484537%_))))
                (declare (not safe))
                (filter-map__1 __tmp487860 _%args484537%_ __tmp487859))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%$%g484559484574%_
                                                  (lambda (_%$%g484560484570%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g484560484570%_))))
                                                 (_%$%g484558485222%_
                                                  (lambda (_%$%g484560484578%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%g484560484578%_))
                                                        (let ((_%$%e484563484581%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%g484560484578%_))))
                  (let ((_%$%hd484564484585%_ (##car _%$%e484563484581%_))
                        (_%$%tl484565484588%_ (##cdr _%$%e484563484581%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%tl484565484588%_))
                        (let ((_%$%e484566484591%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%tl484565484588%_))))
                          (let ((_%$%hd484567484595%_
                                 (##car _%$%e484566484591%_))
                                (_%$%tl484568484598%_
                                 (##cdr _%$%e484566484591%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-null? _%$%tl484568484598%_))
                                (let* ((_%$%g484624484675%_
                                        (lambda (_%$%g484625484671%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g484625484671%_))))
                                       (_%$%g484623485218%_
                                        (lambda (_%$%g484625484679%_)
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%g484625484679%_))
                                              (let ((_%$%e484632484682%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%g484625484679%_))))
                                                (let ((_%$%hd484633484686%_
                                                       (##car _%$%e484632484682%_))
                                                      (_%$%tl484634484689%_
                                                       (##cdr _%$%e484632484682%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-pair?
                                                         _%$%tl484634484689%_))
                                                      (let ((_%$%e484635484692%_
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#syntax-e _%$%tl484634484689%_))))
                (let ((_%$%hd484636484696%_ (##car _%$%e484635484692%_))
                      (_%$%tl484637484699%_ (##cdr _%$%e484635484692%_)))
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-datum? _%$%hd484636484696%_))
                      (let ((_%$%e484638484702%_
                             (let ()
                               (declare (not safe))
                               (gx#stx-e _%$%hd484636484696%_))))
                        (if (equal? _%$%e484638484702%_ 'arguments:)
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%tl484637484699%_))
                                (let ((_%$%e484639484706%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e _%$%tl484637484699%_))))
                                  (let ((_%$%hd484640484710%_
                                         (##car _%$%e484639484706%_))
                                        (_%$%tl484641484713%_
                                         (##cdr _%$%e484639484706%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl484641484713%_))
                                        (let ((_%$%e484642484716%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl484641484713%_))))
                                          (let ((_%$%hd484643484720%_
                                                 (##car _%$%e484642484716%_))
                                                (_%$%tl484644484723%_
                                                 (##cdr _%$%e484642484716%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-datum?
                                                   _%$%hd484643484720%_))
                                                (let ((_%$%e484645484726%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#stx-e
                                                          _%$%hd484643484720%_))))
                                                  (if (equal? _%$%e484645484726%_
                                                              'return:)
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-pair?
                                                             _%$%tl484644484723%_))
                                                          (let ((_%$%e484646484730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%$%tl484644484723%_))))
                    (let ((_%$%hd484647484734%_ (##car _%$%e484646484730%_))
                          (_%$%tl484648484737%_ (##cdr _%$%e484646484730%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl484648484737%_))
                          (let ((_%$%e484649484740%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl484648484737%_))))
                            (let ((_%$%hd484650484744%_
                                   (##car _%$%e484649484740%_))
                                  (_%$%tl484651484747%_
                                   (##cdr _%$%e484649484740%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd484650484744%_))
                                  (let ((_%$%e484652484750%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd484650484744%_))))
                                    (if (equal? _%$%e484652484750%_ 'effect:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl484651484747%_))
                                            (let ((_%$%e484653484754%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl484651484747%_))))
                                              (let ((_%$%hd484654484758%_
                                                     (##car _%$%e484653484754%_))
                                                    (_%$%tl484655484761%_
                                                     (##cdr _%$%e484653484754%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl484655484761%_))
                                                    (let ((_%$%e484656484764%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl484655484761%_))))
                                                      (let ((_%$%hd484657484768%_
                                                             (##car _%$%e484656484764%_))
                                                            (_%$%tl484658484771%_
                                                             (##cdr _%$%e484656484764%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-datum?
                                                               _%$%hd484657484768%_))
                                                            (let ((_%$%e484659484774%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (gx#stx-e _%$%hd484657484768%_))))
                      (if (equal? _%$%e484659484774%_ 'unchecked:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl484658484771%_))
                              (let ((_%$%e484660484778%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl484658484771%_))))
                                (let ((_%$%hd484661484782%_
                                       (##car _%$%e484660484778%_))
                                      (_%$%tl484662484785%_
                                       (##cdr _%$%e484660484778%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl484662484785%_))
                                      (let ((_%$%e484663484788%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl484662484785%_))))
                                        (let ((_%$%hd484664484792%_
                                               (##car _%$%e484663484788%_))
                                              (_%$%tl484665484795%_
                                               (##cdr _%$%e484663484788%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-datum?
                                                 _%$%hd484664484792%_))
                                              (let ((_%$%e484666484798%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#stx-e
                                                        _%$%hd484664484792%_))))
                                                (if (equal? _%$%e484666484798%_
                                                            'origin:)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%tl484665484795%_))
                                                        (let ((_%$%e484667484802%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%tl484665484795%_))))
                  (let ((_%$%hd484668484806%_ (##car _%$%e484667484802%_))
                        (_%$%tl484669484809%_ (##cdr _%$%e484667484802%_)))
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-null? _%$%tl484669484809%_))
                        (let* ((_%$%g484862484870%_
                                (lambda (_%$%g484863484866%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g484863484866%_))))
                               (_%$%g484861485214%_
                                (lambda (_%$%g484863484874%_)
                                  (let* ((_%$%g484890484898%_
                                          (lambda (_%$%g484891484894%_)
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g484891484894%_))))
                                         (_%$%g484889485210%_
                                          (lambda (_%$%g484891484902%_)
                                            (let* ((_%$%g484918484926%_
                                                    (lambda (_%$%g484919484922%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g484919484922%_))))
                                                   (_%$%g484917485206%_
                                                    (lambda (_%$%g484919484930%_)
                                                      (let* ((_%raw484946%_
                                                              (|gxc[1]#signature->unchecked-signature|
                                                               _%$%hd484567484595%_))
                                                             (_%$%g484949484957%_
                                                              (lambda (_%$%g484950484953%_)
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g484950484953%_))))
                     (_%$%g484948485171%_
                      (lambda (_%$%g484950484961%_)
                        (let* ((_%$%g484978485004%_
                                (lambda (_%$%g484979485000%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g484979485000%_))))
                               (_%$%g484977485167%_
                                (lambda (_%$%g484979485008%_)
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%g484979485008%_))
                                      (let ((_g487861_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%g484979485008%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target484982485011%_
                                                 (##values-ref _g487861_ 0))
                                                (_%$%tl484984485014%_
                                                 (##values-ref _g487861_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl484984485014%_))
                                                (letrec ((_%$%loop484985485017%_
                                                          (lambda (_%$%hd484983485021%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%pred484989485024%_
                           _%$%pos484990485025%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd484983485021%_))
                        (let ((_%$%e484986485027%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd484983485021%_))))
                          (let ((_%$%lp-hd484987485031%_
                                 (##car _%$%e484986485027%_))
                                (_%$%lp-tl484988485034%_
                                 (##cdr _%$%e484986485027%_)))
                            (if (let ()
                                  (declare (not safe))
                                  (gx#stx-pair? _%$%lp-hd484987485031%_))
                                (let ((_%$%e484993485037%_
                                       (let ()
                                         (declare (not safe))
                                         (gx#syntax-e
                                          _%$%lp-hd484987485031%_))))
                                  (let ((_%$%hd484994485041%_
                                         (##car _%$%e484993485037%_))
                                        (_%$%tl484995485044%_
                                         (##cdr _%$%e484993485037%_)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-pair? _%$%tl484995485044%_))
                                        (let ((_%$%e484996485047%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#syntax-e
                                                  _%$%tl484995485044%_))))
                                          (let ((_%$%hd484997485051%_
                                                 (##car _%$%e484996485047%_))
                                                (_%$%tl484998485054%_
                                                 (##cdr _%$%e484996485047%_)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl484998485054%_))
                                                (let ((__tmp487863
                                                       (cons _%$%hd484997485051%_
                                                             _%$%pred484989485024%_))
                                                      (__tmp487862
                                                       (cons _%$%hd484994485041%_
                                                             _%$%pos484990485025%_)))
                                                  (declare (not safe))
                                                  (_%$%loop484985485017%_
                                                   _%$%lp-tl484988485034%_
                                                   __tmp487863
                                                   __tmp487862))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g484978485004%_
                                                   _%$%g484979485008%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g484978485004%_
                                           _%$%g484979485008%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g484978485004%_ _%$%g484979485008%_)))))
                        (let ((_%$%pred484991485057%_
                               (reverse _%$%pred484989485024%_))
                              (_%$%pos484992485059%_
                               (reverse _%$%pos484990485025%_)))
                          (let* ((_%$%g485080485088%_
                                  (lambda (_%$%g485081485084%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g485081485084%_))))
                                 (_%$%g485079485121%_
                                  (lambda (_%$%g485081485092%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'begin))
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'declare-type))
                                                      (cons _%$%hd484408484451%_
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0
                                   '#f
                                   'make-!primitive-lambda))
                                (cons (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0 '#f 'quote))
                                            (cons _%$%hd484564484585%_ '()))
                                      (cons '#f
                                            (cons 'signature:
                                                  (cons (cons _%$%hd484633484686%_
                                                              (cons 'arguments:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g484863484874%_
                                  (cons 'return:
                                        (cons _%$%g484891484902%_
                                              (cons 'effect:
                                                    (cons _%$%hd484654484758%_
                                                          (cons 'unchecked:
                                                                (cons _%$%g484919484930%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons 'origin:
                                    (cons _%$%hd484668484806%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons _%$%g484950484961%_
                                                      (begin
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#syntax-check-splice-targets
                                                           _%$%pred484991485057%_
                                                           _%$%pos484992485059%_))
                                                        (let ((__tmp487865
                                                               (lambda (_%$%g485109485113%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g485110485116%_
                                _%$%g485111485118%_)
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'declare-inference-rules))
                                     (cons (cons _%$%hd484408484451%_
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'argument-predicate))
                     (cons _%$%hd484408484451%_
                           (cons _%$%hd484564484585%_
                                 (cons _%$%g485110485116%_
                                       (cons _%$%g485109485113%_ '())))))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))
                               _%$%g485111485118%_)))
                      (__tmp487864 (cons _%$%g485081485092%_ '())))
                  (declare (not safe))
                  (foldr__1
                   __tmp487865
                   __tmp487864
                   _%$%pred484991485057%_
                   _%$%pos484992485059%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp487866
                                  (let ((_%$e485125%_
                                         (let ()
                                           (declare (not safe))
                                           (_%predicate484393%_
                                            _%$%hd484414484471%_))))
                                    (if _%$e485125%_
                                        (let* ((_%p485129%_ _%$e485125%_)
                                               (_%$%g485132485140%_
                                                (lambda (_%$%g485133485136%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g485133485136%_))))
                                               (_%$%g485131485161%_
                                                (lambda (_%$%g485133485144%_)
                                                  (cons (let ()
                                                          (declare (not safe))
                                                          (gx#datum->syntax__0
                                                           '#f
                                                           'declare-inference-rules))
                                                        (cons (cons _%$%hd484408484451%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons (let ()
                                          (declare (not safe))
                                          (gx#datum->syntax__0
                                           '#f
                                           'result-predicate))
                                        (cons _%$%hd484408484451%_
                                              (cons _%$%hd484564484585%_
                                                    (cons _%$%g485133485144%_
                                                          '()))))
                                  '()))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (declare (not safe))
                                          (_%$%g485131485161%_ _%p485129%_))
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'begin))
                                              '())))))
                            (declare (not safe))
                            (_%$%g485079485121%_ __tmp487866)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop484985485017%_
                                                     _%$%target484982485011%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g484978485004%_
                                                   _%$%g484979485008%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g484978485004%_
                                         _%$%g484979485008%_))))))
                          (declare (not safe))
                          (_%$%g484977485167%_ _%checks484554%_))))
                     (__tmp487867
                      (if _%raw484946%_
                          (let* ((_%$%g485175485183%_
                                  (lambda (_%$%g485176485179%_)
                                    (let ()
                                      (declare (not safe))
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g485176485179%_))))
                                 (_%$%g485174485202%_
                                  (lambda (_%$%g485176485187%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0
                                             '#f
                                             'declare-type))
                                          (cons _%$%g485176485187%_
                                                (cons (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#datum->syntax__0
                                                               '#f
                                                               'make-!primitive-lambda))
                                                            (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'quote))
                                (cons _%$%hd484564484585%_ '()))
                          (cons '#f
                                (cons 'signature:
                                      (cons (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     'make-!signature))
                                                  (cons 'return:
                                                        (cons _%$%g484891484902%_
                                                              (cons 'effect:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd484654484758%_
                                  (cons 'origin:
                                        (cons _%$%hd484668484806%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (__tmp487868
                                  (let ()
                                    (declare (not safe))
                                    (gx#stx-car _%raw484946%_))))
                            (declare (not safe))
                            (_%$%g485174485202%_ __tmp487868))
                          (cons (let ()
                                  (declare (not safe))
                                  (gx#datum->syntax__0 '#f 'begin))
                                '()))))
                (declare (not safe))
                (_%$%g484948485171%_ __tmp487867))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp487869
                                                    (if (pair? _%checks484554%_)
                                                        (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'quote))
                      (cons '#f '()))
                _%$%hd484661484782%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g484917485206%_
                                               __tmp487869))))
                                         (__tmp487870
                                          (let ()
                                            (declare (not safe))
                                            (_%project484396%_
                                             _%$%hd484414484471%_))))
                                    (declare (not safe))
                                    (_%$%g484889485210%_ __tmp487870))))
                               (__tmp487871
                                (if (pair? _%checks484554%_)
                                    (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'list))
                                          (map _%project484396%_
                                               _%args484537%_))
                                    _%$%hd484640484710%_)))
                          (declare (not safe))
                          (_%$%g484861485214%_ __tmp487871))
                        (let ()
                          (declare (not safe))
                          (_%$%g484624484675%_ _%$%g484625484679%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g484624484675%_ _%$%g484625484679%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g484624484675%_
                                                       _%$%g484625484679%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g484624484675%_
                                                 _%$%g484625484679%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g484624484675%_
                                         _%$%g484625484679%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g484624484675%_ _%$%g484625484679%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g484624484675%_ _%$%g484625484679%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g484624484675%_ _%$%g484625484679%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g484624484675%_
                                                       _%$%g484625484679%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g484624484675%_
                                               _%$%g484625484679%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g484624484675%_
                                           _%$%g484625484679%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g484624484675%_
                                     _%$%g484625484679%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g484624484675%_ _%$%g484625484679%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g484624484675%_ _%$%g484625484679%_)))
              (let ()
                (declare (not safe))
                (_%$%g484624484675%_ _%$%g484625484679%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g484624484675%_
                                                   _%$%g484625484679%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g484624484675%_
                                           _%$%g484625484679%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g484624484675%_ _%$%g484625484679%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g484624484675%_ _%$%g484625484679%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g484624484675%_ _%$%g484625484679%_)))))
              (let ()
                (declare (not safe))
                (_%$%g484624484675%_ _%$%g484625484679%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g484624484675%_
                                                 _%$%g484625484679%_))))))
                                  (declare (not safe))
                                  (_%$%g484623485218%_ _%$%hd484567484595%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g484559484574%_ _%$%g484560484578%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g484559484574%_ _%$%g484560484578%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g484559484574%_ _%$%g484560484578%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp487872
                                                  (|gxc[1]#parse-signature|
                                                   _%stx484390%_
                                                   _%$%hd484408484451%_
                                                   (cons _%domains484540%_
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%nominal484395%_ _%$%hd484414484471%_))
                       (let ((__tmp487873
                              (lambda (_%$%g485225485228%_ _%$%g485226485231%_)
                                (cons _%$%g485225485228%_
                                      _%$%g485226485231%_))))
                         (declare (not safe))
                         (foldr__0
                          __tmp487873
                          '()
                          _%$%option484424484502%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g484558485222%_
                                             __tmp487872))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop484419484483%_
                               _%$%target484416484477%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g484398484430%_ _%$%g484399484434%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g484398484430%_ _%$%g484399484434%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g484398484430%_
                                                   _%$%g484399484434%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g484398484430%_
                                           _%$%g484399484434%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g484398484430%_ _%$%g484399484434%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g484398484430%_ _%$%g484399484434%_))))))
            (declare (not safe))
            (_%$%g484397485234%_ _%stx484390%_)))))
    (define |gxc[:0:]#declare-primitive-case-lambda|
      (lambda (_%stx485546%_)
        (let* ((_%$%g485549485573%_
                (lambda (_%$%g485550485569%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g485550485569%_))))
               (_%$%g485548486448%_
                (lambda (_%$%g485550485577%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g485550485577%_))
                      (let ((_%$%e485553485580%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g485550485577%_))))
                        (let ((_%$%hd485554485584%_
                               (##car _%$%e485553485580%_))
                              (_%$%tl485555485587%_
                               (##cdr _%$%e485553485580%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl485555485587%_))
                              (let ((_%$%e485556485590%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl485555485587%_))))
                                (let ((_%$%hd485557485594%_
                                       (##car _%$%e485556485590%_))
                                      (_%$%tl485558485597%_
                                       (##cdr _%$%e485556485590%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair/null?
                                         _%$%tl485558485597%_))
                                      (let ((_g487874_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-split-splice
                                                _%$%tl485558485597%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target485559485600%_
                                                 (##values-ref _g487874_ 0))
                                                (_%$%tl485561485603%_
                                                 (##values-ref _g487874_ 1)))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (gx#stx-null?
                                                   _%$%tl485561485603%_))
                                                (letrec ((_%$%loop485562485606%_
                                                          (lambda (_%$%hd485560485610%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%case-signature485566485613%_)
                    (if (let ()
                          (declare (not safe))
                          (gx#stx-pair? _%$%hd485560485610%_))
                        (let ((_%$%e485563485615%_
                               (let ()
                                 (declare (not safe))
                                 (gx#syntax-e _%$%hd485560485610%_))))
                          (let ((_%$%lp-hd485564485619%_
                                 (##car _%$%e485563485615%_))
                                (_%$%lp-tl485565485622%_
                                 (##cdr _%$%e485563485615%_)))
                            (let ((__tmp487875
                                   (cons _%$%lp-hd485564485619%_
                                         _%$%case-signature485566485613%_)))
                              (declare (not safe))
                              (_%$%loop485562485606%_
                               _%$%lp-tl485565485622%_
                               __tmp487875))))
                        (let ((_%$%case-signature485567485625%_
                               (reverse _%$%case-signature485566485613%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#identifier? _%$%hd485557485594%_))
                              (let* ((_%signatures485661%_
                                      (map (lambda (_%$%g485647485649%_)
                                             (|gxc[1]#parse-signature|
                                              _%stx485546%_
                                              _%$%hd485557485594%_
                                              _%$%g485647485649%_))
                                           (let ((__tmp487876
                                                  (lambda (_%$%g485652485655%_
                                                           _%$%g485653485658%_)
                                                    (cons _%$%g485652485655%_
                                                          _%$%g485653485658%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp487876
                                              '()
                                              _%$%case-signature485567485625%_))))
                                     (_%$%g485664485690%_
                                      (lambda (_%$%g485665485686%_)
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g485665485686%_))))
                                     (_%$%g485663486444%_
                                      (lambda (_%$%g485665485694%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair/null?
                                               _%$%g485665485694%_))
                                            (let ((_g487877_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-split-splice
                                                      _%$%g485665485694%_
                                                      '0))))
                                              (begin
                                                #!void
                                                (let ((_%$%target485668485697%_
                                                       (##values-ref
                                                        _g487877_
                                                        0))
                                                      (_%$%tl485670485700%_
                                                       (##values-ref
                                                        _g487877_
                                                        1)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl485670485700%_))
                                                      (letrec ((_%$%loop485671485703%_
                                                                (lambda (_%$%hd485669485707%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%sig485675485710%_
                                 _%$%arity485676485711%_)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%hd485669485707%_))
                              (let ((_%$%e485672485713%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%hd485669485707%_))))
                                (let ((_%$%lp-hd485673485717%_
                                       (##car _%$%e485672485713%_))
                                      (_%$%lp-tl485674485720%_
                                       (##cdr _%$%e485672485713%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%lp-hd485673485717%_))
                                      (let ((_%$%e485679485723%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%lp-hd485673485717%_))))
                                        (let ((_%$%hd485680485727%_
                                               (##car _%$%e485679485723%_))
                                              (_%$%tl485681485730%_
                                               (##cdr _%$%e485679485723%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl485681485730%_))
                                              (let ((_%$%e485682485733%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl485681485730%_))))
                                                (let ((_%$%hd485683485737%_
                                                       (##car _%$%e485682485733%_))
                                                      (_%$%tl485684485740%_
                                                       (##cdr _%$%e485682485733%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl485684485740%_))
                                                      (let ((__tmp487879
                                                             (cons _%$%hd485683485737%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%sig485675485710%_))
                    (__tmp487878
                     (cons _%$%hd485680485727%_ _%$%arity485676485711%_)))
                (declare (not safe))
                (_%$%loop485671485703%_
                 _%$%lp-tl485674485720%_
                 __tmp487879
                 __tmp487878))
              (let ()
                (declare (not safe))
                (_%$%g485664485690%_ _%$%g485665485694%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g485664485690%_
                                                 _%$%g485665485694%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g485664485690%_
                                         _%$%g485665485694%_)))))
                              (let ((_%$%sig485677485743%_
                                     (reverse _%$%sig485675485710%_))
                                    (_%$%arity485678485745%_
                                     (reverse _%$%arity485676485711%_)))
                                (let* ((_%$%g485766485774%_
                                        (lambda (_%$%g485767485770%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g485767485770%_))))
                                       (_%$%g485765486429%_
                                        (lambda (_%$%g485767485778%_)
                                          (let* ((_%$%g485794485802%_
                                                  (lambda (_%$%g485795485798%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g485795485798%_))))
                                                 (_%$%g485793485824%_
                                                  (lambda (_%$%g485795485806%_)
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#datum->syntax__0
                                                             '#f
                                                             'begin))
                                                          (cons _%$%g485767485778%_
                                                                (cons _%$%g485795485806%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp487880
                                                  (let ((_g487881_
                                                         (let _%loop485828%_ ((_%rest485831%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%signatures485661%_)
                                      (_%unchecked-proc485833%_ '#f)
                                      (_%unchecked-clauses485834%_ '()))
                   (let* ((_%$%rest485835485843%_ _%rest485831%_)
                          (_%$%else485837485855%_
                           (lambda ()
                             (values _%unchecked-proc485833%_
                                     (reverse! _%unchecked-clauses485834%_))))
                          (_%$%K485839486296%_
                           (lambda (_%rest485859%_ _%hd485861%_)
                             (let* ((_%$%g485863485950%_
                                     (lambda (_%$%g485864485946%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g485864485946%_))))
                                    (_%$%g485862486292%_
                                     (lambda (_%$%g485864485954%_)
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%g485864485954%_))
                                           (let ((_%$%e485871485957%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%g485864485954%_))))
                                             (let ((_%$%hd485872485961%_
                                                    (##car _%$%e485871485957%_))
                                                   (_%$%tl485873485964%_
                                                    (##cdr _%$%e485871485957%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-pair?
                                                      _%$%tl485873485964%_))
                                                   (let ((_%$%e485874485967%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-e
                                                             _%$%tl485873485964%_))))
                                                     (let ((_%$%hd485875485971%_
                                                            (##car _%$%e485874485967%_))
                                                           (_%$%tl485876485974%_
                                                            (##cdr _%$%e485874485967%_)))
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%hd485875485971%_))
                                                           (let ((_%$%e485877485977%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%hd485875485971%_))))
                     (let ((_%$%hd485878485981%_ (##car _%$%e485877485977%_))
                           (_%$%tl485879485984%_ (##cdr _%$%e485877485977%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%tl485879485984%_))
                           (let ((_%$%e485880485987%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%tl485879485984%_))))
                             (let ((_%$%hd485881485991%_
                                    (##car _%$%e485880485987%_))
                                   (_%$%tl485882485994%_
                                    (##cdr _%$%e485880485987%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#stx-datum? _%$%hd485881485991%_))
                                   (let ((_%$%e485883485997%_
                                          (let ()
                                            (declare (not safe))
                                            (gx#stx-e _%$%hd485881485991%_))))
                                     (if (equal? _%$%e485883485997%_
                                                 'arguments:)
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl485882485994%_))
                                             (let ((_%$%e485884486001%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl485882485994%_))))
                                               (let ((_%$%hd485885486005%_
                                                      (##car _%$%e485884486001%_))
                                                     (_%$%tl485886486008%_
                                                      (##cdr _%$%e485884486001%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-pair?
                                                        _%$%hd485885486005%_))
                                                     (let ((_%$%e485887486011%_
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-e
                                                               _%$%hd485885486005%_))))
                                                       (let ((_%$%hd485888486015%_
                                                              (##car _%$%e485887486011%_))
                                                             (_%$%tl485889486018%_
                                                              (##cdr _%$%e485887486011%_)))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#identifier? _%$%hd485888486015%_))
                     (if (let ((__tmp487882 |gxc[1]#_g487883_|))
                           (declare (not safe))
                           (gx#free-identifier=?
                            __tmp487882
                            _%$%hd485888486015%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl485889486018%_))
                             (let ((_%$%e485890486021%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl485889486018%_))))
                               (let ((_%$%hd485891486025%_
                                      (##car _%$%e485890486021%_))
                                     (_%$%tl485892486028%_
                                      (##cdr _%$%e485890486021%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-null? _%$%tl485892486028%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%tl485886486008%_))
                                         (let ((_%$%e485893486031%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%tl485886486008%_))))
                                           (let ((_%$%hd485894486035%_
                                                  (##car _%$%e485893486031%_))
                                                 (_%$%tl485895486038%_
                                                  (##cdr _%$%e485893486031%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#stx-datum?
                                                    _%$%hd485894486035%_))
                                                 (let ((_%$%e485896486041%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (gx#stx-e
                                                           _%$%hd485894486035%_))))
                                                   (if (equal? _%$%e485896486041%_
                                                               'return:)
                                                       (if (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#stx-pair?
                                                              _%$%tl485895486038%_))
                                                           (let ((_%$%e485897486045%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#syntax-e _%$%tl485895486038%_))))
                     (let ((_%$%hd485898486049%_ (##car _%$%e485897486045%_))
                           (_%$%tl485899486052%_ (##cdr _%$%e485897486045%_)))
                       (if (let ()
                             (declare (not safe))
                             (gx#stx-pair? _%$%hd485898486049%_))
                           (let ((_%$%e485900486055%_
                                  (let ()
                                    (declare (not safe))
                                    (gx#syntax-e _%$%hd485898486049%_))))
                             (let ((_%$%hd485901486059%_
                                    (##car _%$%e485900486055%_))
                                   (_%$%tl485902486062%_
                                    (##cdr _%$%e485900486055%_)))
                               (if (let ()
                                     (declare (not safe))
                                     (gx#identifier? _%$%hd485901486059%_))
                                   (if (let ((__tmp487884 |gxc[1]#_g487885_|))
                                         (declare (not safe))
                                         (gx#free-identifier=?
                                          __tmp487884
                                          _%$%hd485901486059%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl485902486062%_))
                                           (let ((_%$%e485903486065%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl485902486062%_))))
                                             (let ((_%$%hd485904486069%_
                                                    (##car _%$%e485903486065%_))
                                                   (_%$%tl485905486072%_
                                                    (##cdr _%$%e485903486065%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-null?
                                                      _%$%tl485905486072%_))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%tl485899486052%_))
                                                       (let ((_%$%e485906486075%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%tl485899486052%_))))
                 (let ((_%$%hd485907486079%_ (##car _%$%e485906486075%_))
                       (_%$%tl485908486082%_ (##cdr _%$%e485906486075%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#stx-datum? _%$%hd485907486079%_))
                       (let ((_%$%e485909486085%_
                              (let ()
                                (declare (not safe))
                                (gx#stx-e _%$%hd485907486079%_))))
                         (if (equal? _%$%e485909486085%_ 'effect:)
                             (if (let ()
                                   (declare (not safe))
                                   (gx#stx-pair? _%$%tl485908486082%_))
                                 (let ((_%$%e485910486089%_
                                        (let ()
                                          (declare (not safe))
                                          (gx#syntax-e _%$%tl485908486082%_))))
                                   (let ((_%$%hd485911486093%_
                                          (##car _%$%e485910486089%_))
                                         (_%$%tl485912486096%_
                                          (##cdr _%$%e485910486089%_)))
                                     (if (let ()
                                           (declare (not safe))
                                           (gx#stx-pair? _%$%hd485911486093%_))
                                         (let ((_%$%e485913486099%_
                                                (let ()
                                                  (declare (not safe))
                                                  (gx#syntax-e
                                                   _%$%hd485911486093%_))))
                                           (let ((_%$%hd485914486103%_
                                                  (##car _%$%e485913486099%_))
                                                 (_%$%tl485915486106%_
                                                  (##cdr _%$%e485913486099%_)))
                                             (if (let ()
                                                   (declare (not safe))
                                                   (gx#identifier?
                                                    _%$%hd485914486103%_))
                                                 (if (let ((__tmp487886
                                                            |gxc[1]#_g487887_|))
                                                       (declare (not safe))
                                                       (gx#free-identifier=?
                                                        __tmp487886
                                                        _%$%hd485914486103%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-pair?
                                                            _%$%tl485915486106%_))
                                                         (let ((_%$%e485916486109%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#syntax-e _%$%tl485915486106%_))))
                   (let ((_%$%hd485917486113%_ (##car _%$%e485916486109%_))
                         (_%$%tl485918486116%_ (##cdr _%$%e485916486109%_)))
                     (if (let ()
                           (declare (not safe))
                           (gx#stx-null? _%$%tl485918486116%_))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%tl485912486096%_))
                             (let ((_%$%e485919486119%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%tl485912486096%_))))
                               (let ((_%$%hd485920486123%_
                                      (##car _%$%e485919486119%_))
                                     (_%$%tl485921486126%_
                                      (##cdr _%$%e485919486119%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#stx-datum? _%$%hd485920486123%_))
                                     (let ((_%$%e485922486129%_
                                            (let ()
                                              (declare (not safe))
                                              (gx#stx-e
                                               _%$%hd485920486123%_))))
                                       (if (equal? _%$%e485922486129%_
                                                   'unchecked:)
                                           (if (let ()
                                                 (declare (not safe))
                                                 (gx#stx-pair?
                                                  _%$%tl485921486126%_))
                                               (let ((_%$%e485923486133%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#syntax-e
                                                         _%$%tl485921486126%_))))
                                                 (let ((_%$%hd485924486137%_
                                                        (##car _%$%e485923486133%_))
                                                       (_%$%tl485925486140%_
                                                        (##cdr _%$%e485923486133%_)))
                                                   (if (let ()
                                                         (declare (not safe))
                                                         (gx#stx-pair?
                                                          _%$%hd485924486137%_))
                                                       (let ((_%$%e485926486143%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#syntax-e _%$%hd485924486137%_))))
                 (let ((_%$%hd485927486147%_ (##car _%$%e485926486143%_))
                       (_%$%tl485928486150%_ (##cdr _%$%e485926486143%_)))
                   (if (let ()
                         (declare (not safe))
                         (gx#identifier? _%$%hd485927486147%_))
                       (if (let ((__tmp487888 |gxc[1]#_g487889_|))
                             (declare (not safe))
                             (gx#free-identifier=?
                              __tmp487888
                              _%$%hd485927486147%_))
                           (if (let ()
                                 (declare (not safe))
                                 (gx#stx-pair? _%$%tl485928486150%_))
                               (let ((_%$%e485929486153%_
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-e _%$%tl485928486150%_))))
                                 (let ((_%$%hd485930486157%_
                                        (##car _%$%e485929486153%_))
                                       (_%$%tl485931486160%_
                                        (##cdr _%$%e485929486153%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gx#stx-null? _%$%tl485931486160%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (gx#stx-pair?
                                              _%$%tl485925486140%_))
                                           (let ((_%$%e485932486163%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#syntax-e
                                                     _%$%tl485925486140%_))))
                                             (let ((_%$%hd485933486167%_
                                                    (##car _%$%e485932486163%_))
                                                   (_%$%tl485934486170%_
                                                    (##cdr _%$%e485932486163%_)))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (gx#stx-datum?
                                                      _%$%hd485933486167%_))
                                                   (let ((_%$%e485935486173%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#stx-e
                                                             _%$%hd485933486167%_))))
                                                     (if (equal? _%$%e485935486173%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         'origin:)
                 (if (let ()
                       (declare (not safe))
                       (gx#stx-pair? _%$%tl485934486170%_))
                     (let ((_%$%e485936486177%_
                            (let ()
                              (declare (not safe))
                              (gx#syntax-e _%$%tl485934486170%_))))
                       (let ((_%$%hd485937486181%_ (##car _%$%e485936486177%_))
                             (_%$%tl485938486184%_
                              (##cdr _%$%e485936486177%_)))
                         (if (let ()
                               (declare (not safe))
                               (gx#stx-pair? _%$%hd485937486181%_))
                             (let ((_%$%e485939486187%_
                                    (let ()
                                      (declare (not safe))
                                      (gx#syntax-e _%$%hd485937486181%_))))
                               (let ((_%$%hd485940486191%_
                                      (##car _%$%e485939486187%_))
                                     (_%$%tl485941486194%_
                                      (##cdr _%$%e485939486187%_)))
                                 (if (let ()
                                       (declare (not safe))
                                       (gx#identifier? _%$%hd485940486191%_))
                                     (if (let ((__tmp487890
                                                |gxc[1]#_g487891_|))
                                           (declare (not safe))
                                           (gx#free-identifier=?
                                            __tmp487890
                                            _%$%hd485940486191%_))
                                         (if (let ()
                                               (declare (not safe))
                                               (gx#stx-pair?
                                                _%$%tl485941486194%_))
                                             (let ((_%$%e485942486197%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#syntax-e
                                                       _%$%tl485941486194%_))))
                                               (let ((_%$%hd485943486201%_
                                                      (##car _%$%e485942486197%_))
                                                     (_%$%tl485944486204%_
                                                      (##cdr _%$%e485942486197%_)))
                                                 (if (let ()
                                                       (declare (not safe))
                                                       (gx#stx-null?
                                                        _%$%tl485944486204%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (gx#stx-null?
                                                            _%$%tl485938486184%_))
                                                         (if (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#stx-null? _%$%tl485876485974%_))
                     (let ((_%clause486284%_
                            (cons (let ()
                                    (declare (not safe))
                                    (gx#datum->syntax__0
                                     '#f
                                     'make-!primitive-lambda))
                                  (cons (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'quote))
                                              (cons _%$%hd485872485961%_ '()))
                                        (cons '#f
                                              (cons 'signature:
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'make-!signature))
                        (cons 'return:
                              (cons (cons (let ()
                                            (declare (not safe))
                                            (gx#datum->syntax__0 '#f 'quote))
                                          (cons _%$%hd485904486069%_ '()))
                                    (cons 'effect:
                                          (cons (cons (let ()
                                                        (declare (not safe))
                                                        (gx#datum->syntax__0
                                                         '#f
                                                         'quote))
                                                      (cons _%$%hd485917486113%_
                                                            '()))
                                                (cons 'origin:
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0 '#f 'quote))
                          (cons _%$%hd485943486201%_ '()))
                    '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%unchecked486286%_
                            (let ()
                              (declare (not safe))
                              (gx#stx-e _%$%hd485930486157%_))))
                       (let ((__tmp487893
                              (let ((_%$e486288%_ _%unchecked486286%_))
                                (if _%$e486288%_
                                    _%$e486288%_
                                    _%unchecked-proc485833%_)))
                             (__tmp487892
                              (cons _%clause486284%_
                                    _%unchecked-clauses485834%_)))
                         (declare (not safe))
                         (_%loop485828%_
                          _%rest485859%_
                          __tmp487893
                          __tmp487892)))
                     (let ()
                       (declare (not safe))
                       (_%$%g485863485950%_ _%$%g485864485954%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g485863485950%_ _%$%g485864485954%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g485863485950%_
                                                        _%$%g485864485954%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g485863485950%_
                                                _%$%g485864485954%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g485863485950%_
                                            _%$%g485864485954%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g485863485950%_
                                        _%$%g485864485954%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g485863485950%_ _%$%g485864485954%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g485863485950%_ _%$%g485864485954%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g485863485950%_ _%$%g485864485954%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g485863485950%_
                                                      _%$%g485864485954%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g485863485950%_
                                              _%$%g485864485954%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g485863485950%_
                                          _%$%g485864485954%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g485863485950%_ _%$%g485864485954%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g485863485950%_ _%$%g485864485954%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g485863485950%_ _%$%g485864485954%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g485863485950%_ _%$%g485864485954%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g485863485950%_
                                                  _%$%g485864485954%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g485863485950%_
                                              _%$%g485864485954%_))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g485863485950%_
                                        _%$%g485864485954%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g485863485950%_ _%$%g485864485954%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g485863485950%_ _%$%g485864485954%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g485863485950%_ _%$%g485864485954%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g485863485950%_
                                                        _%$%g485864485954%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g485863485950%_
                                                    _%$%g485864485954%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g485863485950%_
                                            _%$%g485864485954%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g485863485950%_ _%$%g485864485954%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g485863485950%_ _%$%g485864485954%_))))
                       (let ()
                         (declare (not safe))
                         (_%$%g485863485950%_ _%$%g485864485954%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g485863485950%_ _%$%g485864485954%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g485863485950%_
                                                      _%$%g485864485954%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g485863485950%_
                                              _%$%g485864485954%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g485863485950%_
                                          _%$%g485864485954%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g485863485950%_
                                      _%$%g485864485954%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g485863485950%_ _%$%g485864485954%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g485863485950%_ _%$%g485864485954%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g485863485950%_ _%$%g485864485954%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g485863485950%_
                                                    _%$%g485864485954%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g485863485950%_
                                            _%$%g485864485954%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g485863485950%_
                                        _%$%g485864485954%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g485863485950%_ _%$%g485864485954%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g485863485950%_ _%$%g485864485954%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g485863485950%_ _%$%g485864485954%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g485863485950%_
                                                        _%$%g485864485954%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g485863485950%_
                                                _%$%g485864485954%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g485863485950%_
                                            _%$%g485864485954%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g485863485950%_
                                      _%$%g485864485954%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g485863485950%_ _%$%g485864485954%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g485863485950%_ _%$%g485864485954%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g485863485950%_
                                                      _%$%g485864485954%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g485863485950%_
                                              _%$%g485864485954%_))))))
                               (declare (not safe))
                               (_%$%g485862486292%_ _%hd485861%_)))))
                     (if (pair? _%$%rest485835485843%_)
                         (let ((_%$%hd485840486300%_
                                (##car _%$%rest485835485843%_))
                               (_%$%tl485841486303%_
                                (##cdr _%$%rest485835485843%_)))
                           (let* ((_%hd486306%_ _%$%hd485840486300%_)
                                  (_%rest486309%_ _%$%tl485841486303%_))
                             (declare (not safe))
                             (_%$%K485839486296%_
                              _%rest486309%_
                              _%hd486306%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else485837485855%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      #!void
                                                      (let ((_%unchecked-proc486312%_
                                                             (##values-ref
                                                              _g487881_
                                                              0))
                                                            (_%unchecked-clauses486314%_
                                                             (##values-ref
                                                              _g487881_
                                                              1)))
                                                        (if _%unchecked-proc486312%_
                                                            (let* ((_%$%g486316486340%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g486317486336%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g486317486336%_))))
                           (_%$%g486315486425%_
                            (lambda (_%$%g486317486344%_)
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-pair? _%$%g486317486344%_))
                                  (let ((_%$%e486320486347%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#syntax-e _%$%g486317486344%_))))
                                    (let ((_%$%hd486321486351%_
                                           (##car _%$%e486320486347%_))
                                          (_%$%tl486322486354%_
                                           (##cdr _%$%e486320486347%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-pair?
                                             _%$%tl486322486354%_))
                                          (let ((_%$%e486323486357%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#syntax-e
                                                    _%$%tl486322486354%_))))
                                            (let ((_%$%hd486324486361%_
                                                   (##car _%$%e486323486357%_))
                                                  (_%$%tl486325486364%_
                                                   (##cdr _%$%e486323486357%_)))
                                              (if (let ()
                                                    (declare (not safe))
                                                    (gx#stx-pair/null?
                                                     _%$%hd486324486361%_))
                                                  (let ((_g487894_
                                                         (let ()
                                                           (declare (not safe))
                                                           (gx#syntax-split-splice
                                                            _%$%hd486324486361%_
                                                            '0))))
                                                    (begin
                                                      #!void
                                                      (let ((_%$%target486326486367%_
                                                             (##values-ref
                                                              _g487894_
                                                              0))
                                                            (_%$%tl486328486370%_
                                                             (##values-ref
                                                              _g487894_
                                                              1)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl486328486370%_))
                                                            (letrec ((_%$%loop486329486373%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd486327486377%_
                                       _%$%clause486333486380%_)
                                (if (let ()
                                      (declare (not safe))
                                      (gx#stx-pair? _%$%hd486327486377%_))
                                    (let ((_%$%e486330486382%_
                                           (let ()
                                             (declare (not safe))
                                             (gx#syntax-e
                                              _%$%hd486327486377%_))))
                                      (let ((_%$%lp-hd486331486386%_
                                             (##car _%$%e486330486382%_))
                                            (_%$%lp-tl486332486389%_
                                             (##cdr _%$%e486330486382%_)))
                                        (let ((__tmp487895
                                               (cons _%$%lp-hd486331486386%_
                                                     _%$%clause486333486380%_)))
                                          (declare (not safe))
                                          (_%$%loop486329486373%_
                                           _%$%lp-tl486332486389%_
                                           __tmp487895))))
                                    (let ((_%$%clause486334486392%_
                                           (reverse _%$%clause486333486380%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (gx#stx-null?
                                             _%$%tl486325486364%_))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (gx#datum->syntax__0
                                                   '#f
                                                   'declare-type))
                                                (cons _%$%hd486321486351%_
                                                      (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (gx#datum->syntax__0
                             '#f
                             'make-!primitive-case-lambda))
                          (cons (cons (let ()
                                        (declare (not safe))
                                        (gx#datum->syntax__0 '#f '@list))
                                      (let ((__tmp487896
                                             (lambda (_%$%g486416486419%_
                                                      _%$%g486417486422%_)
                                               (cons _%$%g486416486419%_
                                                     _%$%g486417486422%_))))
                                        (declare (not safe))
                                        (foldr__0
                                         __tmp487896
                                         '()
                                         _%$%clause486334486392%_)))
                                '()))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g486316486340%_
                                             _%$%g486317486344%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop486329486373%_ _%$%target486326486367%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g486316486340%_ _%$%g486317486344%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g486316486340%_
                                                     _%$%g486317486344%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g486316486340%_
                                             _%$%g486317486344%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g486316486340%_
                                     _%$%g486317486344%_)))))
                           (__tmp487897
                            (list _%unchecked-proc486312%_
                                  _%unchecked-clauses486314%_)))
                      (declare (not safe))
                      (_%$%g486315486425%_ __tmp487897))
                    '(begin)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g485793485824%_
                                             __tmp487880))))
                                       (__tmp487898
                                        (cons (let ()
                                                (declare (not safe))
                                                (gx#datum->syntax__0
                                                 '#f
                                                 'declare-type))
                                              (cons _%$%hd485557485594%_
                                                    (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (declare (not safe))
                          (gx#datum->syntax__0
                           '#f
                           'make-!primitive-case-lambda))
                        (cons (cons (let ()
                                      (declare (not safe))
                                      (gx#datum->syntax__0 '#f '@list))
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-check-splice-targets
                                         _%$%sig485677485743%_
                                         _%$%arity485678485745%_))
                                      (let ((__tmp487899
                                             (lambda (_%$%g486432486436%_
                                                      _%$%g486433486439%_
                                                      _%$%g486434486441%_)
                                               (cons (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#datum->syntax__0
                                                              '#f
                                                              'make-!primitive-lambda))
                                                           (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'quote))
                               (cons _%$%g486433486439%_ '()))
                         (cons '#f
                               (cons 'signature:
                                     (cons _%$%g486432486436%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g486434486441%_))))
                                        (declare (not safe))
                                        (foldr__1
                                         __tmp487899
                                         '()
                                         _%$%sig485677485743%_
                                         _%$%arity485678485745%_))))
                              '()))
                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%$%g485765486429%_ __tmp487898)))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop485671485703%_ _%$%target485668485697%_ '() '())))
              (let ()
                (declare (not safe))
                (_%$%g485664485690%_ _%$%g485665485694%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g485664485690%_
                                               _%$%g485665485694%_))))))
                                (declare (not safe))
                                (_%$%g485663486444%_ _%signatures485661%_))
                              (let ()
                                (declare (not safe))
                                (_%$%g485549485573%_
                                 _%$%g485550485577%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop485562485606%_
                                                     _%$%target485559485600%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g485549485573%_
                                                   _%$%g485550485577%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g485549485573%_
                                         _%$%g485550485577%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g485549485573%_ _%$%g485550485577%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g485549485573%_ _%$%g485550485577%_))))))
          (declare (not safe))
          (_%$%g485548486448%_ _%stx485546%_))))
    (define |gxc[:0:]#declare-builtin-class|
      (lambda (_%$stx486456%_)
        (let* ((_%__stx487660487662%_ _%$stx486456%_)
               (_%$%g486462486522%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx487660487662%_)))))
          (let ((_%__kont487663487664%_
                 (lambda (_%$%g486464486744%_ _%$%g486465486746%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g486465486746%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g486465486746%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g486464486744%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f '@list))
                           '())
                     (cons '#f
                           (cons '#f (cons '#f (cons '#t (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont487665487666%_
                 (lambda (_%$%g486479486669%_
                          _%$%g486480486671%_
                          _%$%g486481486672%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g486481486672%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g486481486672%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g486480486671%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g486479486669%_ '()))
                     (cons '#f
                           (cons '#f (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont487667487668%_
                 (lambda (_%$%g486498486583%_
                          _%$%g486499486585%_
                          _%$%g486500486586%_)
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0
                            '#f
                            'optimizer-declare-builtin-class!))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'quote))
                                     (cons _%$%g486500486586%_ '()))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'make-!class))
                                           (cons (cons (let ()
                                                         (declare (not safe))
                                                         (gx#datum->syntax__0
                                                          '#f
                                                          'class-type-id))
                                                       (cons _%$%g486500486586%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'quote))
                     (cons _%$%g486499486585%_ '()))
               (cons (cons (let ()
                             (declare (not safe))
                             (gx#datum->syntax__0 '#f 'quote))
                           (cons _%$%g486498486583%_ '()))
                     (cons '#f
                           (cons '#t (cons '#f (cons '#f (cons '#f '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match487755487756%_
                    (lambda (_%$%e486501486529%_
                             _%$%hd486502486533%_
                             _%$%tl486503486536%_
                             _%$%e486504486539%_
                             _%$%hd486505486543%_
                             _%$%tl486506486546%_
                             _%$%e486507486549%_)
                      (if (equal? _%$%e486507486549%_ 'struct:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl486506486546%_))
                              (let ((_%$%e486508486553%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl486506486546%_))))
                                (let ((_%$%tl486510486560%_
                                       (##cdr _%$%e486508486553%_))
                                      (_%$%hd486509486557%_
                                       (##car _%$%e486508486553%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl486510486560%_))
                                      (let ((_%$%e486511486563%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl486510486560%_))))
                                        (let ((_%$%tl486513486570%_
                                               (##cdr _%$%e486511486563%_))
                                              (_%$%hd486512486567%_
                                               (##car _%$%e486511486563%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl486513486570%_))
                                              (let ((_%$%e486514486573%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl486513486570%_))))
                                                (let ((_%$%tl486516486580%_
                                                       (##cdr _%$%e486514486573%_))
                                                      (_%$%hd486515486577%_
                                                       (##car _%$%e486514486573%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl486516486580%_))
                                                      (_%__kont487667487668%_
                                                       _%$%hd486515486577%_
                                                       _%$%hd486512486567%_
                                                       _%$%hd486509486557%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g486462486522%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g486462486522%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g486462486522%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g486462486522%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g486462486522%_)))))
                   (_%__match487717487718%_
                    (lambda (_%$%e486482486615%_
                             _%$%hd486483486619%_
                             _%$%tl486484486622%_
                             _%$%e486485486625%_
                             _%$%hd486486486629%_
                             _%$%tl486487486632%_
                             _%$%e486488486635%_)
                      (if (equal? _%$%e486488486635%_ 'class:)
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl486487486632%_))
                              (let ((_%$%e486489486639%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl486487486632%_))))
                                (let ((_%$%tl486491486646%_
                                       (##cdr _%$%e486489486639%_))
                                      (_%$%hd486490486643%_
                                       (##car _%$%e486489486639%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-pair? _%$%tl486491486646%_))
                                      (let ((_%$%e486492486649%_
                                             (let ()
                                               (declare (not safe))
                                               (gx#syntax-e
                                                _%$%tl486491486646%_))))
                                        (let ((_%$%tl486494486656%_
                                               (##cdr _%$%e486492486649%_))
                                              (_%$%hd486493486653%_
                                               (##car _%$%e486492486649%_)))
                                          (if (let ()
                                                (declare (not safe))
                                                (gx#stx-pair?
                                                 _%$%tl486494486656%_))
                                              (let ((_%$%e486495486659%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (gx#syntax-e
                                                        _%$%tl486494486656%_))))
                                                (let ((_%$%tl486497486666%_
                                                       (##cdr _%$%e486495486659%_))
                                                      (_%$%hd486496486663%_
                                                       (##car _%$%e486495486659%_)))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (gx#stx-null?
                                                         _%$%tl486497486666%_))
                                                      (_%__kont487665487666%_
                                                       _%$%hd486496486663%_
                                                       _%$%hd486493486653%_
                                                       _%$%hd486490486643%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g486462486522%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g486462486522%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g486462486522%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g486462486522%_)))
                          (_%__match487755487756%_
                           _%$%e486482486615%_
                           _%$%hd486483486619%_
                           _%$%tl486484486622%_
                           _%$%e486485486625%_
                           _%$%hd486486486629%_
                           _%$%tl486487486632%_
                           _%$%e486488486635%_)))))
              (if (let ()
                    (declare (not safe))
                    (gx#stx-pair? _%__stx487660487662%_))
                  (let ((_%$%e486466486700%_
                         (let ()
                           (declare (not safe))
                           (gx#syntax-e _%__stx487660487662%_))))
                    (let ((_%$%tl486468486707%_ (##cdr _%$%e486466486700%_))
                          (_%$%hd486467486704%_ (##car _%$%e486466486700%_)))
                      (if (let ()
                            (declare (not safe))
                            (gx#stx-pair? _%$%tl486468486707%_))
                          (let ((_%$%e486469486710%_
                                 (let ()
                                   (declare (not safe))
                                   (gx#syntax-e _%$%tl486468486707%_))))
                            (let ((_%$%tl486471486717%_
                                   (##cdr _%$%e486469486710%_))
                                  (_%$%hd486470486714%_
                                   (##car _%$%e486469486710%_)))
                              (if (let ()
                                    (declare (not safe))
                                    (gx#stx-datum? _%$%hd486470486714%_))
                                  (let ((_%$%e486472486720%_
                                         (let ()
                                           (declare (not safe))
                                           (gx#stx-e _%$%hd486470486714%_))))
                                    (if (equal? _%$%e486472486720%_ 'system:)
                                        (if (let ()
                                              (declare (not safe))
                                              (gx#stx-pair?
                                               _%$%tl486471486717%_))
                                            (let ((_%$%e486473486724%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#syntax-e
                                                      _%$%tl486471486717%_))))
                                              (let ((_%$%tl486475486731%_
                                                     (##cdr _%$%e486473486724%_))
                                                    (_%$%hd486474486728%_
                                                     (##car _%$%e486473486724%_)))
                                                (if (let ()
                                                      (declare (not safe))
                                                      (gx#stx-pair?
                                                       _%$%tl486475486731%_))
                                                    (let ((_%$%e486476486734%_
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#syntax-e
                                                              _%$%tl486475486731%_))))
                                                      (let ((_%$%tl486478486741%_
                                                             (##cdr _%$%e486476486734%_))
                                                            (_%$%hd486477486738%_
                                                             (##car _%$%e486476486734%_)))
                                                        (if (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#stx-null?
                                                               _%$%tl486478486741%_))
                                                            (_%__kont487663487664%_
                                                             _%$%hd486477486738%_
                                                             _%$%hd486474486728%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g486462486522%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g486462486522%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g486462486522%_)))
                                        (_%__match487717487718%_
                                         _%$%e486466486700%_
                                         _%$%hd486467486704%_
                                         _%$%tl486468486707%_
                                         _%$%e486469486710%_
                                         _%$%hd486470486714%_
                                         _%$%tl486471486717%_
                                         _%$%e486472486720%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g486462486522%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g486462486522%_)))))
                  (let () (declare (not safe)) (_%$%g486462486522%_))))))))
    (define |gxc[:0:]#declare-builtin-classes|
      (lambda (_%$stx486768%_)
        (let* ((_%$%g486772486792%_
                (lambda (_%$%g486773486788%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g486773486788%_))))
               (_%$%g486771486861%_
                (lambda (_%$%g486773486796%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g486773486796%_))
                      (let ((_%$%e486775486799%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g486773486796%_))))
                        (let ((_%$%hd486776486803%_
                               (##car _%$%e486775486799%_))
                              (_%$%tl486777486806%_
                               (##cdr _%$%e486775486799%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair/null? _%$%tl486777486806%_))
                              (let ((_g487900_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-split-splice
                                        _%$%tl486777486806%_
                                        '0))))
                                (begin
                                  #!void
                                  (let ((_%$%target486778486809%_
                                         (##values-ref _g487900_ 0))
                                        (_%$%tl486780486812%_
                                         (##values-ref _g487900_ 1)))
                                    (if (let ()
                                          (declare (not safe))
                                          (gx#stx-null? _%$%tl486780486812%_))
                                        (letrec ((_%$%loop486781486815%_
                                                  (lambda (_%$%hd486779486819%_
                                                           _%$%decl486785486822%_)
                                                    (if (let ()
                                                          (declare (not safe))
                                                          (gx#stx-pair?
                                                           _%$%hd486779486819%_))
                                                        (let ((_%$%e486782486824%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#syntax-e _%$%hd486779486819%_))))
                  (let ((_%$%lp-hd486783486828%_ (##car _%$%e486782486824%_))
                        (_%$%lp-tl486784486831%_ (##cdr _%$%e486782486824%_)))
                    (let ((__tmp487901
                           (cons _%$%lp-hd486783486828%_
                                 _%$%decl486785486822%_)))
                      (declare (not safe))
                      (_%$%loop486781486815%_
                       _%$%lp-tl486784486831%_
                       __tmp487901))))
                (let ((_%$%decl486786486834%_
                       (reverse _%$%decl486785486822%_)))
                  (cons (let ()
                          (declare (not safe))
                          (gx#datum->syntax__0 '#f 'begin))
                        (let ((__tmp487902
                               (lambda (_%$%g486852486855%_
                                        _%$%g486853486858%_)
                                 (cons (cons (let ()
                                               (declare (not safe))
                                               (gx#datum->syntax__0
                                                '#f
                                                'declare-builtin-class))
                                             _%$%g486852486855%_)
                                       _%$%g486853486858%_))))
                          (declare (not safe))
                          (foldr__0
                           __tmp487902
                           '()
                           _%$%decl486786486834%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop486781486815%_
                                             _%$%target486778486809%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g486772486792%_
                                           _%$%g486773486796%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g486772486792%_ _%$%g486773486796%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g486772486792%_ _%$%g486773486796%_))))))
          (declare (not safe))
          (_%$%g486771486861%_ _%$stx486768%_))))))
