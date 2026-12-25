(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/core/sugar~QuasiquoteExpander#_g23798_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23812_
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23813_
    (##structure
     gx#syntax-quote::t
     'unquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23814_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23815_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23816_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23817_
    (##structure
     gx#syntax-quote::t
     'qq-append
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23818_
    (##structure
     gx#syntax-quote::t
     'qq-list*
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23819_
    (##structure
     gx#syntax-quote::t
     'qq-list
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23820_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23822_
    (##structure
     gx#syntax-quote::t
     'qq-quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define gerbil/core/sugar~QuasiquoteExpander#_g23824_
    (##structure
     gx#syntax-quote::t
     'unquote-splicing
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
      (lambda (_%e19963%_)
        (let* ((_%__stx2346723468%_ _%e19963%_)
               (_%$%g1997420025%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2346723468%_))))
          (let ((_%__kont2346923470%_ (lambda () (values 'qq-null '())))
                (_%__kont2347123472%_
                 (lambda () (values 'qq-quote _%e19963%_)))
                (_%__kont2347323474%_
                 (lambda () (values 'qq-quote _%e19963%_)))
                (_%__kont2347523476%_
                 (lambda (_%$%g1998220626%_)
                   (values 'unquote-splicing _%$%g1998220626%_)))
                (_%__kont2347723478%_
                 (lambda (_%$%g1998920594%_)
                   (values 'unquote _%$%g1998920594%_)))
                (_%__kont2347923480%_
                 (lambda (_%$%g1999620562%_)
                   (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                    (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
                     _%$%g1999620562%_))))
                (_%__kont2348123482%_
                 (lambda (_%$%g2000320282%_ _%$%g2000420283%_)
                   (let ((_g23794_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g2000420283%_))
                         (_g23796_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g2000320282%_)))
                     (begin
                       (let ((_g23795_
                              (if (##values? _g23794_)
                                  (##values-length _g23794_)
                                  1)))
                         (if (not (##fx= _g23795_ 2))
                             (error "Context expects 2 values" _g23795_)))
                       (let ((_g23797_
                              (if (##values? _g23796_)
                                  (##values-length _g23796_)
                                  1)))
                         (if (not (##fx= _g23797_ 2))
                             (error "Context expects 2 values" _g23797_)))
                       (let ((_%atop20293%_ (##values-ref _g23794_ 0))
                             (_%a20294%_ (##values-ref _g23794_ 1)))
                         (let ((_%dtop20295%_ (##values-ref _g23796_ 0))
                               (_%d20296%_ (##values-ref _g23796_ 1)))
                           (begin
                             (if (eq? _%dtop20295%_ 'unquote-splicing)
                                 (gx#raise-syntax-error
                                  '#f
                                  '",@ after dot"
                                  _%e19963%_)
                                 '#!void)
                             (let* ((_%$%g2029820305%_
                                     (lambda (_%$%g2029920302%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g2029920302%_)))
                                    (_%$%g2029720538%_
                                     (lambda (_%$%g2029920308%_)
                                       (let* ((_%$%g2032020327%_
                                               (lambda (_%$%g2032120324%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g2032120324%_)))
                                              (_%$%g2031920535%_
                                               (lambda (_%$%g2032120330%_)
                                                 (if (eq? _%atop20293%_
                                                          'unquote-splicing)
                                                     (if (eq? _%dtop20295%_
                                                              'qq-null)
                                                         (let* ((_%__stx2344123442%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%a20294%_)
                        (_%$%g2034420356%_
                         (lambda ()
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%__stx2344123442%_))))
                   (let ((_%__kont2344323444%_
                          (lambda ()
                            (values 'qq-append (cons _%$%g2029920308%_ '()))))
                         (_%__kont2344523446%_
                          (lambda ()
                            (gerbil/core/sugar~QuasiquoteExpander#unquote-expand
                             _%a20294%_))))
                     (if (gx#stx-pair? _%__stx2344123442%_)
                         (let ((_%$%e2034620368%_
                                (gx#syntax-e _%__stx2344123442%_)))
                           (let ((_%$%tl2034820373%_ (##cdr _%$%e2034620368%_))
                                 (_%$%hd2034720371%_
                                  (##car _%$%e2034620368%_)))
                             (if (gx#identifier? _%$%hd2034720371%_)
                                 (if (gx#free-identifier=?
                                      gerbil/core/sugar~QuasiquoteExpander#_g23798_
                                      _%$%hd2034720371%_)
                                     (if (gx#stx-pair? _%$%tl2034820373%_)
                                         (let ((_%$%e2034920376%_
                                                (gx#syntax-e
                                                 _%$%tl2034820373%_)))
                                           (let ((_%$%tl2035120381%_
                                                  (##cdr _%$%e2034920376%_))
                                                 (_%$%hd2035020379%_
                                                  (##car _%$%e2034920376%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl2035120381%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__kont2344323444%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%__kont2344523446%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%__kont2344523446%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%__kont2344523446%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont2344523446%_)))))
                         (let ()
                           (declare (not safe))
                           (_%__kont2344523446%_)))))
                 (values 'qq-append
                         (if (eq? _%dtop20295%_ 'qq-append)
                             (cons _%$%g2029920308%_ _%$%g2032120330%_)
                             (let* ((_%$%g2038920396%_
                                     (lambda (_%$%g2039020393%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g2039020393%_)))
                                    (_%$%g2038820412%_
                                     (lambda (_%$%g2039020399%_)
                                       (cons _%$%g2029920308%_
                                             (cons _%$%g2039020399%_ '()))))
                                    (__tmp23799
                                     (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%dtop20295%_
                                      _%d20296%_)))
                               (declare (not safe))
                               (_%$%g2038820412%_ __tmp23799)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let* ((_%default20469%_
                                                             (lambda ()
                                                               (let* ((_%$%g2041620430%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (lambda (_%$%g2041720427%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g2041720427%_)))
                              (_%$%g2041520466%_
                               (lambda (_%$%g2041720433%_)
                                 (if (gx#stx-pair? _%$%g2041720433%_)
                                     (let ((_%$%e2042020435%_
                                            (gx#syntax-e _%$%g2041720433%_)))
                                       (let ((_%$%hd2042120438%_
                                              (##car _%$%e2042020435%_))
                                             (_%$%tl2042220440%_
                                              (##cdr _%$%e2042020435%_)))
                                         (if (gx#stx-pair? _%$%tl2042220440%_)
                                             (let ((_%$%e2042320443%_
                                                    (gx#syntax-e
                                                     _%$%tl2042220440%_)))
                                               (let ((_%$%hd2042420446%_
                                                      (##car _%$%e2042320443%_))
                                                     (_%$%tl2042520448%_
                                                      (##cdr _%$%e2042320443%_)))
                                                 (if (gx#stx-null?
                                                      _%$%tl2042520448%_)
                                                     (values 'qq-list*
                                                             (cons _%$%hd2042120438%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%$%hd2042420446%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g2041620430%_
                                                        _%$%g2041720433%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g2041620430%_
                                                _%$%g2041720433%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g2041620430%_
                                        _%$%g2041720433%_)))))
                              (__tmp23800
                               (list (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%atop20293%_
                                      _%a20294%_)
                                     (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                      _%dtop20295%_
                                      _%d20296%_))))
                         (declare (not safe))
                         (_%$%g2041520466%_ __tmp23800))))
                    (_%$e20471%_ _%dtop20295%_))
               (if (or (eq? 'qq-quote _%$e20471%_)
                       (eq? 'qq-literal _%$e20471%_)
                       (eq? 'qq-null _%$e20471%_))
                   (if (member _%atop20293%_ '(qq-quote qq-literal qq-null))
                       (values 'qq-quote
                               (cons _%$%g2029920308%_ _%$%g2032120330%_))
                       (if (eq? _%dtop20295%_ 'qq-null)
                           (let* ((_%$%g2048220489%_
                                   (lambda (_%$%g2048320486%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g2048320486%_)))
                                  (_%$%g2048120505%_
                                   (lambda (_%$%g2048320492%_)
                                     (values 'qq-list
                                             (cons _%$%g2048320492%_ '()))))
                                  (__tmp23801
                                   (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                    _%atop20293%_
                                    _%a20294%_)))
                             (declare (not safe))
                             (_%$%g2048120505%_ __tmp23801))
                           (let () (declare (not safe)) (_%default20469%_))))
                   (if (or (eq? 'qq-list _%$e20471%_)
                           (eq? 'qq-list* _%$e20471%_))
                       (let* ((_%$%g2051220519%_
                               (lambda (_%$%g2051320516%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g2051320516%_)))
                              (_%$%g2051120532%_
                               (lambda (_%$%g2051320522%_)
                                 (values _%dtop20295%_
                                         (cons _%$%g2051320522%_
                                               _%$%g2032120330%_))))
                              (__tmp23802
                               (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                _%atop20293%_
                                _%a20294%_)))
                         (declare (not safe))
                         (_%$%g2051120532%_ __tmp23802))
                       (let () (declare (not safe)) (_%default20469%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g2031920535%_ _%d20296%_)))))
                               (declare (not safe))
                               (_%$%g2029720538%_ _%a20294%_)))))))))
                (_%__kont2348323484%_
                 (lambda (_%$%g2000820150%_)
                   (let ((_g23803_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           (foldr (lambda (_%$%g2016120164%_ _%$%g2016220166%_)
                                    (cons _%$%g2016120164%_ _%$%g2016220166%_))
                                  '()
                                  _%$%g2000820150%_))))
                     (begin
                       (let ((_g23804_
                              (if (##values? _g23803_)
                                  (##values-length _g23803_)
                                  1)))
                         (if (not (##fx= _g23804_ 2))
                             (error "Context expects 2 values" _g23804_)))
                       (let ((_%top20169%_ (##values-ref _g23803_ 0))
                             (_%r120170%_ (##values-ref _g23803_ 1)))
                         (let* ((_%$%g2017220188%_
                                 (lambda (_%$%g2017320185%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2017320185%_)))
                                (_%$%g2017120266%_
                                 (lambda (_%$%g2017320191%_)
                                   (if (gx#stx-pair/null? _%$%g2017320191%_)
                                       (let ((_g23805_
                                              (gx#syntax-split-splice
                                               _%$%g2017320191%_
                                               '0)))
                                         (begin
                                           (let ((_g23806_
                                                  (if (##values? _g23805_)
                                                      (##values-length
                                                       _g23805_)
                                                      1)))
                                             (if (not (##fx= _g23806_ 2))
                                                 (error "Context expects 2 values"
                                                        _g23806_)))
                                           (let ((_%$%target2017520193%_
                                                  (##values-ref _g23805_ 0))
                                                 (_%$%tl2017720195%_
                                                  (##values-ref _g23805_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl2017720195%_)
                                                 (letrec ((_%$%loop2017820198%_
                                                           (lambda (_%$%hd2017620201%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%r12018220203%_)
                     (if (gx#stx-pair? _%$%hd2017620201%_)
                         (let ((_%$%e2017920205%_
                                (gx#syntax-e _%$%hd2017620201%_)))
                           (let ((_%$%lp-hd2018020208%_
                                  (##car _%$%e2017920205%_))
                                 (_%$%lp-tl2018120210%_
                                  (##cdr _%$%e2017920205%_)))
                             (let ((__tmp23807
                                    (cons _%$%lp-hd2018020208%_
                                          _%$%r12018220203%_)))
                               (declare (not safe))
                               (_%$%loop2017820198%_
                                _%$%lp-tl2018120210%_
                                __tmp23807))))
                         (let* ((_%$%r12018320213%_
                                 (reverse _%$%r12018220203%_))
                                (_%$e20229%_ _%top20169%_))
                           (if (or (eq? 'qq-quote _%$e20229%_)
                                   (eq? 'qq-literal _%$e20229%_)
                                   (eq? 'qq-null _%$e20229%_))
                               (values 'qq-quote
                                       (list->vector
                                        (foldr (lambda (_%$%g2023720240%_
                                                        _%$%g2023820242%_)
                                                 (cons _%$%g2023720240%_
                                                       _%$%g2023820242%_))
                                               '()
                                               _%$%r12018320213%_)))
                               (if (eq? 'qq-list _%$e20229%_)
                                   (values 'unquote
                                           (cons (gx#datum->syntax '#f 'vector)
                                                 (foldr (lambda (_%$%g2024420247%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g2024520249%_)
                  (cons _%$%g2024420247%_ _%$%g2024520249%_))
                '()
                _%$%r12018320213%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (if (eq? 'qq-list* _%$e20229%_)
                                       (values 'unquote
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'list->vector)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'qq-list*)
                         (foldr (lambda (_%$%g2025120254%_ _%$%g2025220256%_)
                                  (cons _%$%g2025120254%_ _%$%g2025220256%_))
                                '()
                                _%$%r12018320213%_))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (eq? 'qq-append _%$e20229%_)
                                           (values 'unquote
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'list->vector)
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'qq-append)
                             (foldr (lambda (_%$%g2025820261%_
                                             _%$%g2025920263%_)
                                      (cons _%$%g2025820261%_
                                            _%$%g2025920263%_))
                                    '()
                                    _%$%r12018320213%_))
                       '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '#!void)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop2017820198%_
                                                      _%$%target2017520193%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g2017220188%_
                                                    _%$%g2017320191%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2017220188%_
                                          _%$%g2017320191%_))))))
                           (declare (not safe))
                           (_%$%g2017120266%_ _%r120170%_)))))))
                (_%__kont2348723488%_
                 (lambda (_%$%g2001920040%_)
                   (let ((_g23808_
                          (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                           _%$%g2001920040%_)))
                     (begin
                       (let ((_g23809_
                              (if (##values? _g23808_)
                                  (##values-length _g23808_)
                                  1)))
                         (if (not (##fx= _g23809_ 2))
                             (error "Context expects 2 values" _g23809_)))
                       (let ((_%top20050%_ (##values-ref _g23808_ 0))
                             (_%x120051%_ (##values-ref _g23808_ 1)))
                         (let ((_%$e20053%_ _%top20050%_))
                           (if (or (eq? 'qq-quote _%$e20053%_)
                                   (eq? 'qq-literal _%$e20053%_)
                                   (eq? 'qq-null _%$e20053%_))
                               (values 'qq-quote
                                       (let* ((_%$%g2006220069%_
                                               (lambda (_%$%g2006320066%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g2006320066%_)))
                                              (_%$%g2006120085%_
                                               (lambda (_%$%g2006320072%_)
                                                 (box _%$%g2006320072%_))))
                                         (declare (not safe))
                                         (_%$%g2006120085%_ _%x120051%_)))
                               (if (or (eq? 'qq-list _%$e20053%_)
                                       (eq? 'qq-list* _%$e20053%_)
                                       (eq? 'qq-append _%$e20053%_)
                                       (eq? 'unquote _%$e20053%_))
                                   (let* ((_%$%g2009720104%_
                                           (lambda (_%$%g2009820101%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g2009820101%_)))
                                          (_%$%g2009620117%_
                                           (lambda (_%$%g2009820107%_)
                                             (values 'unquote
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'box)
                                                           (cons _%$%g2009820107%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (__tmp23810
                                           (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                                            _%top20050%_
                                            _%x120051%_)))
                                     (declare (not safe))
                                     (_%$%g2009620117%_ __tmp23810))
                                   (if (eq? 'unquote-splicing _%$e20053%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '",@ after #&"
                                        _%$%g2001920040%_)
                                       '#!void)))))))))
                (_%__kont2348923490%_
                 (lambda () (values 'qq-literal _%e19963%_))))
            (let* ((_%$%g1997220120%_
                    (lambda ()
                      (if (gx#stx-box? _%__stx2346723468%_)
                          (let ((_%$%e2002020037%_
                                 (unbox (gx#syntax-e _%__stx2346723468%_))))
                            (_%__kont2348723488%_ _%$%e2002020037%_))
                          (_%__kont2348923490%_))))
                   (_%__match2358423585%_
                    (lambda (_%$%e2000920125%_
                             _%__splice2348523486%_
                             _%$%target2001020128%_
                             _%$%tl2001220130%_)
                      (letrec ((_%$%loop2001320133%_
                                (lambda (_%$%hd2001120136%_ _%$%r2001720138%_)
                                  (if (gx#stx-pair? _%$%hd2001120136%_)
                                      (let ((_%$%e2001420140%_
                                             (gx#syntax-e _%$%hd2001120136%_)))
                                        (let ((_%$%lp-tl2001620145%_
                                               (##cdr _%$%e2001420140%_))
                                              (_%$%lp-hd2001520143%_
                                               (##car _%$%e2001420140%_)))
                                          (let ((__tmp23811
                                                 (cons _%$%lp-hd2001520143%_
                                                       _%$%r2001720138%_)))
                                            (declare (not safe))
                                            (_%$%loop2001320133%_
                                             _%$%lp-tl2001620145%_
                                             __tmp23811))))
                                      (let ((_%$%r2001820148%_
                                             (reverse _%$%r2001720138%_)))
                                        (_%__kont2348323484%_
                                         _%$%r2001820148%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop2001320133%_ _%$%target2001020128%_ '())))))
                   (_%$%g1997120269%_
                    (lambda ()
                      (if (gx#stx-vector? _%__stx2346723468%_)
                          (let ((_%$%e2000920125%_
                                 (vector->list
                                  (gx#syntax-e _%__stx2346723468%_))))
                            (if (gx#stx-pair/null? _%$%e2000920125%_)
                                (let ((_%__splice2348523486%_
                                       (gx#syntax-split-splice->vector
                                        _%$%e2000920125%_
                                        '0)))
                                  (let ((_%$%tl2001220130%_
                                         (##vector-ref
                                          _%__splice2348523486%_
                                          '1))
                                        (_%$%target2001020128%_
                                         (##vector-ref
                                          _%__splice2348523486%_
                                          '0)))
                                    (if (gx#stx-null? _%$%tl2001220130%_)
                                        (_%__match2358423585%_
                                         _%$%e2000920125%_
                                         _%__splice2348523486%_
                                         _%$%target2001020128%_
                                         _%$%tl2001220130%_)
                                        (_%__kont2348923490%_))))
                                (_%__kont2348923490%_)))
                          (let () (declare (not safe)) (_%$%g1997220120%_)))))
                   (_%__match2355623557%_
                    (lambda (_%$%e1999720546%_
                             _%$%hd1999820549%_
                             _%$%tl1999920551%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23812_
                           _%$%hd1999820549%_)
                          (if (gx#stx-pair? _%$%tl1999920551%_)
                              (let ((_%$%e2000020554%_
                                     (gx#syntax-e _%$%tl1999920551%_)))
                                (let ((_%$%tl2000220559%_
                                       (##cdr _%$%e2000020554%_))
                                      (_%$%hd2000120557%_
                                       (##car _%$%e2000020554%_)))
                                  (if (gx#stx-null? _%$%tl2000220559%_)
                                      (_%__kont2347923480%_ _%$%hd2000120557%_)
                                      (_%__kont2348123482%_
                                       _%$%tl1999920551%_
                                       _%$%hd1999820549%_))))
                              (_%__kont2348123482%_
                               _%$%tl1999920551%_
                               _%$%hd1999820549%_))
                          (_%__kont2348123482%_
                           _%$%tl1999920551%_
                           _%$%hd1999820549%_))))
                   (_%__match2353823539%_
                    (lambda (_%$%e1999020578%_
                             _%$%hd1999120581%_
                             _%$%tl1999220583%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23813_
                           _%$%hd1999120581%_)
                          (if (gx#stx-pair? _%$%tl1999220583%_)
                              (let ((_%$%e1999320586%_
                                     (gx#syntax-e _%$%tl1999220583%_)))
                                (let ((_%$%tl1999520591%_
                                       (##cdr _%$%e1999320586%_))
                                      (_%$%hd1999420589%_
                                       (##car _%$%e1999320586%_)))
                                  (if (gx#stx-null? _%$%tl1999520591%_)
                                      (_%__kont2347723478%_ _%$%hd1999420589%_)
                                      (_%__kont2348123482%_
                                       _%$%tl1999220583%_
                                       _%$%hd1999120581%_))))
                              (_%__kont2348123482%_
                               _%$%tl1999220583%_
                               _%$%hd1999120581%_))
                          (_%__match2355623557%_
                           _%$%e1999020578%_
                           _%$%hd1999120581%_
                           _%$%tl1999220583%_))))
                   (_%$%g1996720637%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2346723468%_)
                          (let ((_%$%e1998320610%_
                                 (gx#syntax-e _%__stx2346723468%_)))
                            (let ((_%$%tl1998520615%_
                                   (##cdr _%$%e1998320610%_))
                                  (_%$%hd1998420613%_
                                   (##car _%$%e1998320610%_)))
                              (if (gx#identifier? _%$%hd1998420613%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23814_
                                       _%$%hd1998420613%_)
                                      (if (gx#stx-pair? _%$%tl1998520615%_)
                                          (let ((_%$%e1998620618%_
                                                 (gx#syntax-e
                                                  _%$%tl1998520615%_)))
                                            (let ((_%$%tl1998820623%_
                                                   (##cdr _%$%e1998620618%_))
                                                  (_%$%hd1998720621%_
                                                   (##car _%$%e1998620618%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1998820623%_)
                                                  (_%__kont2347523476%_
                                                   _%$%hd1998720621%_)
                                                  (_%__kont2348123482%_
                                                   _%$%tl1998520615%_
                                                   _%$%hd1998420613%_))))
                                          (_%__kont2348123482%_
                                           _%$%tl1998520615%_
                                           _%$%hd1998420613%_))
                                      (_%__match2353823539%_
                                       _%$%e1998320610%_
                                       _%$%hd1998420613%_
                                       _%$%tl1998520615%_))
                                  (_%__kont2348123482%_
                                   _%$%tl1998520615%_
                                   _%$%hd1998420613%_))))
                          (let () (declare (not safe)) (_%$%g1997120269%_)))))
                   (_%$%g1996620644%_
                    (lambda ()
                      (if (gx#identifier? _%e19963%_)
                          (_%__kont2347323474%_)
                          (let () (declare (not safe)) (_%$%g1996720637%_)))))
                   (_%$%g1996520667%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2346723468%_)
                          (let ((_%$%e1997620649%_
                                 (gx#syntax-e _%__stx2346723468%_)))
                            (let ((_%$%tl1997820654%_
                                   (##cdr _%$%e1997620649%_))
                                  (_%$%hd1997720652%_
                                   (##car _%$%e1997620649%_)))
                              (if (gx#identifier? _%$%hd1997720652%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23815_
                                       _%$%hd1997720652%_)
                                      (if (gx#stx-pair? _%$%tl1997820654%_)
                                          (let ((_%$%e1997920657%_
                                                 (gx#syntax-e
                                                  _%$%tl1997820654%_)))
                                            (let ((_%$%tl1998120662%_
                                                   (##cdr _%$%e1997920657%_))
                                                  (_%$%hd1998020660%_
                                                   (##car _%$%e1997920657%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1998120662%_)
                                                  (_%__kont2347123472%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1996620644%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1996620644%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1996620644%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1996620644%_)))))
                          (let () (declare (not safe)) (_%$%g1996620644%_))))))
              (if (gx#stx-null? _%__stx2346723468%_)
                  (_%__kont2346923470%_)
                  (let () (declare (not safe)) (_%$%g1996520667%_))))))))
    (define gerbil/core/sugar~QuasiquoteExpander#unquote-expand
      (lambda (_%e19715%_)
        (let* ((_%__stx2359123592%_ _%e19715%_)
               (_%$%g1972619767%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2359123592%_))))
          (let ((_%__kont2359323594%_ (lambda () (values 'qq-null '())))
                (_%__kont2359523596%_ (lambda () (values 'unquote _%e19715%_)))
                (_%__kont2359723598%_
                 (lambda (_%$%g1972819935%_)
                   (values 'unquote
                           (cons (gx#datum->syntax '#f 'apply)
                                 (cons (gx#datum->syntax '#f 'qq-append)
                                       (cons _%$%g1972819935%_ '()))))))
                (_%__kont2359923600%_
                 (lambda (_%$%g1973519905%_)
                   (values 'qq-list _%$%g1973519905%_)))
                (_%__kont2360123602%_
                 (lambda (_%$%g1973919883%_)
                   (values 'qq-list* _%$%g1973919883%_)))
                (_%__kont2360323604%_
                 (lambda (_%$%g1974319860%_)
                   (values 'qq-append _%$%g1974319860%_)))
                (_%__kont2360523606%_ (lambda () (values 'qq-null '())))
                (_%__kont2360723608%_
                 (lambda (_%$%g1975319810%_)
                   (values 'qq-quote _%$%g1975319810%_)))
                (_%__kont2360923610%_ (lambda () (values 'unquote _%e19715%_)))
                (_%__kont2361123612%_
                 (lambda () (values 'qq-literal _%e19715%_))))
            (let* ((_%__match2370023701%_
                    (lambda (_%$%e1975419794%_
                             _%$%hd1975519797%_
                             _%$%tl1975619799%_
                             _%$%e1975719802%_
                             _%$%hd1975819805%_
                             _%$%tl1975919807%_)
                      (if (gx#stx-null? _%$%tl1975919807%_)
                          (_%__kont2360723608%_ _%$%hd1975819805%_)
                          (_%__kont2360923610%_))))
                   (_%__match2367223673%_
                    (lambda (_%$%e1974719829%_
                             _%$%hd1974819832%_
                             _%$%tl1974919834%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23816_
                           _%$%hd1974819832%_)
                          (if (gx#stx-pair? _%$%tl1974919834%_)
                              (let ((_%$%e1975019837%_
                                     (gx#syntax-e _%$%tl1974919834%_)))
                                (let ((_%$%tl1975219842%_
                                       (##cdr _%$%e1975019837%_))
                                      (_%$%hd1975119840%_
                                       (##car _%$%e1975019837%_)))
                                  (if (gx#stx-null? _%$%hd1975119840%_)
                                      (if (gx#stx-null? _%$%tl1975219842%_)
                                          (_%__kont2360523606%_)
                                          (_%__kont2360923610%_))
                                      (_%__match2370023701%_
                                       _%$%e1974719829%_
                                       _%$%hd1974819832%_
                                       _%$%tl1974919834%_
                                       _%$%e1975019837%_
                                       _%$%hd1975119840%_
                                       _%$%tl1975219842%_))))
                              (_%__kont2360923610%_))
                          (_%__kont2360923610%_))))
                   (_%__match2366223663%_
                    (lambda (_%$%e1974419852%_
                             _%$%hd1974519855%_
                             _%$%tl1974619857%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23817_
                           _%$%hd1974519855%_)
                          (_%__kont2360323604%_ _%$%tl1974619857%_)
                          (_%__match2367223673%_
                           _%$%e1974419852%_
                           _%$%hd1974519855%_
                           _%$%tl1974619857%_))))
                   (_%__match2365223653%_
                    (lambda (_%$%e1974019875%_
                             _%$%hd1974119878%_
                             _%$%tl1974219880%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23818_
                           _%$%hd1974119878%_)
                          (_%__kont2360123602%_ _%$%tl1974219880%_)
                          (_%__match2366223663%_
                           _%$%e1974019875%_
                           _%$%hd1974119878%_
                           _%$%tl1974219880%_))))
                   (_%__match2364223643%_
                    (lambda (_%$%e1973619897%_
                             _%$%hd1973719900%_
                             _%$%tl1973819902%_)
                      (if (gx#free-identifier=?
                           gerbil/core/sugar~QuasiquoteExpander#_g23819_
                           _%$%hd1973719900%_)
                          (_%__kont2359923600%_ _%$%tl1973819902%_)
                          (_%__match2365223653%_
                           _%$%e1973619897%_
                           _%$%hd1973719900%_
                           _%$%tl1973819902%_))))
                   (_%$%g1971819946%_
                    (lambda ()
                      (if (gx#stx-pair? _%__stx2359123592%_)
                          (let ((_%$%e1972919919%_
                                 (gx#syntax-e _%__stx2359123592%_)))
                            (let ((_%$%tl1973119924%_
                                   (##cdr _%$%e1972919919%_))
                                  (_%$%hd1973019922%_
                                   (##car _%$%e1972919919%_)))
                              (if (gx#identifier? _%$%hd1973019922%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23820_
                                       _%$%hd1973019922%_)
                                      (if (gx#stx-pair? _%$%tl1973119924%_)
                                          (let ((_%$%e1973219927%_
                                                 (gx#syntax-e
                                                  _%$%tl1973119924%_)))
                                            (let ((_%$%tl1973419932%_
                                                   (##cdr _%$%e1973219927%_))
                                                  (_%$%hd1973319930%_
                                                   (##car _%$%e1973219927%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1973419932%_)
                                                  (_%__kont2359723598%_
                                                   _%$%hd1973319930%_)
                                                  (_%__kont2360923610%_))))
                                          (_%__kont2360923610%_))
                                      (_%__match2364223643%_
                                       _%$%e1972919919%_
                                       _%$%hd1973019922%_
                                       _%$%tl1973119924%_))
                                  (_%__kont2360923610%_))))
                          (_%__kont2361123612%_))))
                   (_%$%g1971719953%_
                    (lambda ()
                      (if (gx#identifier? _%e19715%_)
                          (_%__kont2359523596%_)
                          (let () (declare (not safe)) (_%$%g1971819946%_))))))
              (if (gx#stx-null? _%__stx2359123592%_)
                  (_%__kont2359323594%_)
                  (let () (declare (not safe)) (_%$%g1971719953%_))))))))
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
      (lambda (_%top19468%_ _%x19469%_)
        (let* ((_%$%g1947119478%_
                (lambda (_%$%g1947219475%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1947219475%_)))
               (_%$%g1947019712%_
                (lambda (_%$%g1947219481%_)
                  (let ((_%$e19493%_ _%top19468%_))
                    (if (or (eq? 'unquote _%$e19493%_)
                            (eq? 'qq-literal _%$e19493%_))
                        _%x19469%_
                        (if (eq? 'qq-null _%$e19493%_)
                            (cons (gx#datum->syntax '#f 'qq-quote)
                                  (cons '() '()))
                            (if (eq? 'qq-quote _%$e19493%_)
                                (cons (gx#datum->syntax '#f 'qq-quote)
                                      (cons _%$%g1947219481%_ '()))
                                (if (eq? 'qq-list* _%$e19493%_)
                                    (let* ((_%__stx2371123712%_ _%x19469%_)
                                           (_%$%g1950119546%_
                                            (lambda ()
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx2371123712%_))))
                                      (let ((_%__kont2371323714%_
                                             (lambda (_%$%g1950319683%_
                                                      _%$%g1950419684%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-append)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'qq-list)
                         (foldr (lambda (_%$%g1970119704%_ _%$%g1970219706%_)
                                  (cons _%$%g1970119704%_ _%$%g1970219706%_))
                                '()
                                _%$%g1950419684%_))
                   (cons (cons (gx#datum->syntax '#f 'unquote-splicing)
                               (cons _%$%g1950319683%_ '()))
                         '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%__kont2371723718%_
                                             (lambda (_%$%g1952319604%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-list)
                                                     (foldr (lambda (_%$%g1962419627%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g1962519629%_)
                      (cons _%$%g1962419627%_ _%$%g1962519629%_))
                    '()
                    _%$%g1952319604%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (_%__kont2372123722%_
                                             (lambda ()
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'qq-list*)
                                                     _%$%g1947219481%_))))
                                        (let* ((_%__match2379223793%_
                                                (lambda (_%__splice2371923720%_
                                                         _%$%target1952419558%_
                                                         _%$%tl1952619560%_
                                                         _%$%e1953319563%_
                                                         _%$%hd1953419566%_
                                                         _%$%tl1953519568%_
                                                         _%$%e1953619571%_
                                                         _%$%hd1953719574%_
                                                         _%$%tl1953819576%_
                                                         _%$%e1953919579%_
                                                         _%$%hd1954019582%_
                                                         _%$%tl1954119584%_)
                                                  (letrec ((_%$%loop1952719587%_
                                                            (lambda (_%$%hd1952519590%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%elems1953119592%_)
                      (if (gx#stx-pair? _%$%hd1952519590%_)
                          (let ((_%$%e1952819594%_
                                 (gx#syntax-e _%$%hd1952519590%_)))
                            (let ((_%$%lp-tl1953019599%_
                                   (##cdr _%$%e1952819594%_))
                                  (_%$%lp-hd1952919597%_
                                   (##car _%$%e1952819594%_)))
                              (let ((__tmp23821
                                     (cons _%$%lp-hd1952919597%_
                                           _%$%elems1953119592%_)))
                                (declare (not safe))
                                (_%$%loop1952719587%_
                                 _%$%lp-tl1953019599%_
                                 __tmp23821))))
                          (let ((_%$%elems1953219602%_
                                 (reverse _%$%elems1953119592%_)))
                            (declare (not safe))
                            (_%__kont2371723718%_ _%$%elems1953219602%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1952719587%_
                                                       _%$%target1952419558%_
                                                       '())))))
                                               (_%__match2377823779%_
                                                (lambda (_%__splice2371923720%_
                                                         _%$%target1952419558%_
                                                         _%$%tl1952619560%_
                                                         _%$%e1953319563%_
                                                         _%$%hd1953419566%_
                                                         _%$%tl1953519568%_
                                                         _%$%e1953619571%_
                                                         _%$%hd1953719574%_
                                                         _%$%tl1953819576%_)
                                                  (if (gx#free-identifier=?
                                                       gerbil/core/sugar~QuasiquoteExpander#_g23822_
                                                       _%$%hd1953719574%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl1953819576%_)
                                                          (let ((_%$%e1953919579%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1953819576%_)))
                    (let ((_%$%tl1954119584%_ (##cdr _%$%e1953919579%_))
                          (_%$%hd1954019582%_ (##car _%$%e1953919579%_)))
                      (if (gx#stx-null? _%$%hd1954019582%_)
                          (if (gx#stx-null? _%$%tl1954119584%_)
                              (if (gx#stx-null? _%$%tl1953519568%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%__match2379223793%_
                                     _%__splice2371923720%_
                                     _%$%target1952419558%_
                                     _%$%tl1952619560%_
                                     _%$%e1953319563%_
                                     _%$%hd1953419566%_
                                     _%$%tl1953519568%_
                                     _%$%e1953619571%_
                                     _%$%hd1953719574%_
                                     _%$%tl1953819576%_
                                     _%$%e1953919579%_
                                     _%$%hd1954019582%_
                                     _%$%tl1954119584%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont2372123722%_)))
                              (let ()
                                (declare (not safe))
                                (_%__kont2372123722%_)))
                          (let ()
                            (declare (not safe))
                            (_%__kont2372123722%_)))))
                  (let () (declare (not safe)) (_%__kont2372123722%_)))
              (let () (declare (not safe)) (_%__kont2372123722%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__match2375623757%_
                                                (lambda (_%__splice2371523716%_
                                                         _%$%target1950519637%_
                                                         _%$%tl1950719639%_
                                                         _%$%e1951419642%_
                                                         _%$%hd1951519645%_
                                                         _%$%tl1951619647%_
                                                         _%$%e1951719650%_
                                                         _%$%hd1951819653%_
                                                         _%$%tl1951919655%_
                                                         _%$%e1952019658%_
                                                         _%$%hd1952119661%_
                                                         _%$%tl1952219663%_)
                                                  (letrec ((_%$%loop1950819666%_
                                                            (lambda (_%$%hd1950619669%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%elems1951219671%_)
                      (if (gx#stx-pair? _%$%hd1950619669%_)
                          (let ((_%$%e1950919673%_
                                 (gx#syntax-e _%$%hd1950619669%_)))
                            (let ((_%$%lp-tl1951119678%_
                                   (##cdr _%$%e1950919673%_))
                                  (_%$%lp-hd1951019676%_
                                   (##car _%$%e1950919673%_)))
                              (let ((__tmp23823
                                     (cons _%$%lp-hd1951019676%_
                                           _%$%elems1951219671%_)))
                                (declare (not safe))
                                (_%$%loop1950819666%_
                                 _%$%lp-tl1951119678%_
                                 __tmp23823))))
                          (let ((_%$%elems1951319681%_
                                 (reverse _%$%elems1951219671%_)))
                            (declare (not safe))
                            (_%__kont2371323714%_
                             _%$%hd1952119661%_
                             _%$%elems1951319681%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1950819666%_
                                                       _%$%target1950519637%_
                                                       '()))))))
                                          (if (gx#stx-pair/null?
                                               _%__stx2371123712%_)
                                              (if (fx>= (gx#stx-length
                                                         _%__stx2371123712%_)
                                                        '1)
                                                  (let ((_%__splice2371523716%_
                                                         (gx#syntax-split-splice->vector
                                                          _%__stx2371123712%_
                                                          '1)))
                                                    (let ((_%$%tl1950719639%_
                                                           (##vector-ref
                                                            _%__splice2371523716%_
                                                            '1))
                                                          (_%$%target1950519637%_
                                                           (##vector-ref
                                                            _%__splice2371523716%_
                                                            '0)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1950719639%_)
                                                          (let ((_%$%e1951419642%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1950719639%_)))
                    (let ((_%$%tl1951619647%_ (##cdr _%$%e1951419642%_))
                          (_%$%hd1951519645%_ (##car _%$%e1951419642%_)))
                      (if (gx#stx-pair? _%$%hd1951519645%_)
                          (let ((_%$%e1951719650%_
                                 (gx#syntax-e _%$%hd1951519645%_)))
                            (let ((_%$%tl1951919655%_
                                   (##cdr _%$%e1951719650%_))
                                  (_%$%hd1951819653%_
                                   (##car _%$%e1951719650%_)))
                              (if (gx#identifier? _%$%hd1951819653%_)
                                  (if (gx#free-identifier=?
                                       gerbil/core/sugar~QuasiquoteExpander#_g23824_
                                       _%$%hd1951819653%_)
                                      (if (gx#stx-pair? _%$%tl1951919655%_)
                                          (let ((_%$%e1952019658%_
                                                 (gx#syntax-e
                                                  _%$%tl1951919655%_)))
                                            (let ((_%$%tl1952219663%_
                                                   (##cdr _%$%e1952019658%_))
                                                  (_%$%hd1952119661%_
                                                   (##car _%$%e1952019658%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1952219663%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1951619647%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__match2375623757%_
                                                         _%__splice2371523716%_
                                                         _%$%target1950519637%_
                                                         _%$%tl1950719639%_
                                                         _%$%e1951419642%_
                                                         _%$%hd1951519645%_
                                                         _%$%tl1951619647%_
                                                         _%$%e1951719650%_
                                                         _%$%hd1951819653%_
                                                         _%$%tl1951919655%_
                                                         _%$%e1952019658%_
                                                         _%$%hd1952119661%_
                                                         _%$%tl1952219663%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont2372123722%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2372123722%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont2372123722%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__match2377823779%_
                                         _%__splice2371523716%_
                                         _%$%target1950519637%_
                                         _%$%tl1950719639%_
                                         _%$%e1951419642%_
                                         _%$%hd1951519645%_
                                         _%$%tl1951619647%_
                                         _%$%e1951719650%_
                                         _%$%hd1951819653%_
                                         _%$%tl1951919655%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont2372123722%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont2372123722%_)))))
                  (let () (declare (not safe)) (_%__kont2372123722%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2372123722%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont2372123722%_))))))
                                    (if (eq? 'qq-list _%$e19493%_)
                                        (cons (gx#datum->syntax '#f 'qq-list)
                                              _%$%g1947219481%_)
                                        (if (eq? 'qq-append _%$e19493%_)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'qq-append)
                                                  _%$%g1947219481%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"quasiquote-expand-1 error"
                                             _%top19468%_
                                             _%x19469%_)))))))))))
          (declare (not safe))
          (_%$%g1947019712%_ _%x19469%_))))
    (define gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand
      (lambda (_%e19463%_)
        (let ((_g23825_
               (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-0
                _%e19463%_)))
          (begin
            (let ((_g23826_
                   (if (##values? _g23825_) (##values-length _g23825_) 1)))
              (if (not (##fx= _g23826_ 2))
                  (error "Context expects 2 values" _g23826_)))
            (let ((_%top19465%_ (##values-ref _g23825_ 0))
                  (_%arg19466%_ (##values-ref _g23825_ 1)))
              (begin
                (if (eq? _%top19465%_ 'unquote-splicing)
                    (gx#raise-syntax-error '#f '",@ after `" _%e19463%_)
                    '#!void)
                (gerbil/core/sugar~QuasiquoteExpander#quasiquote-expand-1
                 _%top19465%_
                 _%arg19466%_)))))))))
