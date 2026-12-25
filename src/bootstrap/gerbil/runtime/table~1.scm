(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[:0:]#do-raw-table-lock|
    (lambda (_%$stx183967%_)
      (let* ((_%$%g183971183989%_
              (lambda (_%$%g183972183985%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g183972183985%_)))
             (_%$%g183970184045%_
              (lambda (_%$%g183972183993%_)
                (if (gx#stx-pair? _%$%g183972183993%_)
                    (let ((_%$%e183975183996%_
                           (gx#syntax-e _%$%g183972183993%_)))
                      (let ((_%$%hd183976184000%_ (##car _%$%e183975183996%_))
                            (_%$%tl183977184003%_ (##cdr _%$%e183975183996%_)))
                        (if (gx#stx-pair? _%$%tl183977184003%_)
                            (let ((_%$%e183978184006%_
                                   (gx#syntax-e _%$%tl183977184003%_)))
                              (let ((_%$%hd183979184010%_
                                     (##car _%$%e183978184006%_))
                                    (_%$%tl183980184013%_
                                     (##cdr _%$%e183978184006%_)))
                                (if (gx#stx-pair? _%$%tl183980184013%_)
                                    (let ((_%$%e183981184016%_
                                           (gx#syntax-e _%$%tl183980184013%_)))
                                      (let ((_%$%hd183982184020%_
                                             (##car _%$%e183981184016%_))
                                            (_%$%tl183983184023%_
                                             (##cdr _%$%e183981184016%_)))
                                        (if (gx#stx-null? _%$%tl183983184023%_)
                                            (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'lock)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '&raw-table-lock)
                                  (cons _%$%hd183979184010%_ '()))
                            '()))
                (cons (cons (gx#datum->syntax '#f '__do-inline-lock!)
                            (cons (gx#datum->syntax '#f 'lock)
                                  (cons _%$%hd183982184020%_ '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g183971183989%_
                                               _%$%g183972183993%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g183971183989%_
                                       _%$%g183972183993%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g183971183989%_ _%$%g183972183993%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g183971183989%_ _%$%g183972183993%_))))))
        (declare (not safe))
        (_%$%g183970184045%_ _%$stx183967%_))))
  (define |[:0:]#deftable|
    (lambda (_%stx184049%_)
      (let* ((_%$%g184052184074%_
              (lambda (_%$%g184053184070%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184053184070%_)))
             (_%$%g184051184387%_
              (lambda (_%$%g184053184078%_)
                (if (gx#stx-pair? _%$%g184053184078%_)
                    (let ((_%$%e184057184081%_
                           (gx#syntax-e _%$%g184053184078%_)))
                      (let ((_%$%hd184058184085%_ (##car _%$%e184057184081%_))
                            (_%$%tl184059184088%_ (##cdr _%$%e184057184081%_)))
                        (if (gx#stx-pair? _%$%tl184059184088%_)
                            (let ((_%$%e184060184091%_
                                   (gx#syntax-e _%$%tl184059184088%_)))
                              (let ((_%$%hd184061184095%_
                                     (##car _%$%e184060184091%_))
                                    (_%$%tl184062184098%_
                                     (##cdr _%$%e184060184091%_)))
                                (if (gx#stx-pair? _%$%tl184062184098%_)
                                    (let ((_%$%e184063184101%_
                                           (gx#syntax-e _%$%tl184062184098%_)))
                                      (let ((_%$%hd184064184105%_
                                             (##car _%$%e184063184101%_))
                                            (_%$%tl184065184108%_
                                             (##cdr _%$%e184063184101%_)))
                                        (if (gx#stx-pair? _%$%tl184065184108%_)
                                            (let ((_%$%e184066184111%_
                                                   (gx#syntax-e
                                                    _%$%tl184065184108%_)))
                                              (let ((_%$%hd184067184115%_
                                                     (##car _%$%e184066184111%_))
                                                    (_%$%tl184068184118%_
                                                     (##cdr _%$%e184066184111%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl184068184118%_)
                                                    (let* ((_%$%g184143184198%_
                                                            (lambda (_%$%g184144184194%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g184144184194%_)))
                                                           (_%$%g184142184383%_
                                                            (lambda (_%$%g184144184202%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g184144184202%_)
                          (let ((_%$%e184157184205%_
                                 (gx#syntax-e _%$%g184144184202%_)))
                            (let ((_%$%hd184158184209%_
                                   (##car _%$%e184157184205%_))
                                  (_%$%tl184159184212%_
                                   (##cdr _%$%e184157184205%_)))
                              (if (gx#stx-pair? _%$%tl184159184212%_)
                                  (let ((_%$%e184160184215%_
                                         (gx#syntax-e _%$%tl184159184212%_)))
                                    (let ((_%$%hd184161184219%_
                                           (##car _%$%e184160184215%_))
                                          (_%$%tl184162184222%_
                                           (##cdr _%$%e184160184215%_)))
                                      (if (gx#stx-pair? _%$%tl184162184222%_)
                                          (let ((_%$%e184163184225%_
                                                 (gx#syntax-e
                                                  _%$%tl184162184222%_)))
                                            (let ((_%$%hd184164184229%_
                                                   (##car _%$%e184163184225%_))
                                                  (_%$%tl184165184232%_
                                                   (##cdr _%$%e184163184225%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl184165184232%_)
                                                  (let ((_%$%e184166184235%_
                                                         (gx#syntax-e
                                                          _%$%tl184165184232%_)))
                                                    (let ((_%$%hd184167184239%_
                                                           (##car _%$%e184166184235%_))
                                                          (_%$%tl184168184242%_
                                                           (##cdr _%$%e184166184235%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl184168184242%_)
                                                          (let ((_%$%e184169184245%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl184168184242%_)))
                    (let ((_%$%hd184170184249%_ (##car _%$%e184169184245%_))
                          (_%$%tl184171184252%_ (##cdr _%$%e184169184245%_)))
                      (if (gx#stx-pair? _%$%tl184171184252%_)
                          (let ((_%$%e184172184255%_
                                 (gx#syntax-e _%$%tl184171184252%_)))
                            (let ((_%$%hd184173184259%_
                                   (##car _%$%e184172184255%_))
                                  (_%$%tl184174184262%_
                                   (##cdr _%$%e184172184255%_)))
                              (if (gx#stx-pair? _%$%tl184174184262%_)
                                  (let ((_%$%e184175184265%_
                                         (gx#syntax-e _%$%tl184174184262%_)))
                                    (let ((_%$%hd184176184269%_
                                           (##car _%$%e184175184265%_))
                                          (_%$%tl184177184272%_
                                           (##cdr _%$%e184175184265%_)))
                                      (if (gx#stx-pair? _%$%tl184177184272%_)
                                          (let ((_%$%e184178184275%_
                                                 (gx#syntax-e
                                                  _%$%tl184177184272%_)))
                                            (let ((_%$%hd184179184279%_
                                                   (##car _%$%e184178184275%_))
                                                  (_%$%tl184180184282%_
                                                   (##cdr _%$%e184178184275%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl184180184282%_)
                                                  (let ((_%$%e184181184285%_
                                                         (gx#syntax-e
                                                          _%$%tl184180184282%_)))
                                                    (let ((_%$%hd184182184289%_
                                                           (##car _%$%e184181184285%_))
                                                          (_%$%tl184183184292%_
                                                           (##cdr _%$%e184181184285%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl184183184292%_)
                                                          (let ((_%$%e184184184295%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl184183184292%_)))
                    (let ((_%$%hd184185184299%_ (##car _%$%e184184184295%_))
                          (_%$%tl184186184302%_ (##cdr _%$%e184184184295%_)))
                      (if (gx#stx-pair? _%$%tl184186184302%_)
                          (let ((_%$%e184187184305%_
                                 (gx#syntax-e _%$%tl184186184302%_)))
                            (let ((_%$%hd184188184309%_
                                   (##car _%$%e184187184305%_))
                                  (_%$%tl184189184312%_
                                   (##cdr _%$%e184187184305%_)))
                              (if (gx#stx-pair? _%$%tl184189184312%_)
                                  (let ((_%$%e184190184315%_
                                         (gx#syntax-e _%$%tl184189184312%_)))
                                    (let ((_%$%hd184191184319%_
                                           (##car _%$%e184190184315%_))
                                          (_%$%tl184192184322%_
                                           (##cdr _%$%e184190184315%_)))
                                      (if (gx#stx-null? _%$%tl184192184322%_)
                                          (cons (gx#datum->syntax '#f 'begin)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'def)
                                                            (cons (cons _%$%hd184158184209%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (cons (gx#datum->syntax '#f 'size-hint)
                                            (cons '#f '()))
                                      (cons (cons (gx#datum->syntax '#f 'seed)
                                                  (cons '0 '()))
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'make-raw-table)
                                      (cons (gx#datum->syntax '#f 'size-hint)
                                            (cons _%$%hd184064184105%_
                                                  (cons _%$%hd184067184115%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'seed)
                                                              '())))))
                                '())))
              (cons (cons (gx#datum->syntax '#f 'def)
                          (cons (cons _%$%hd184161184219%_
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'size-hint)
                                                  (cons '#f '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'seed)
                                                        (cons '0 '()))
                                                  '())))
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'make-raw-table/lock)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'size-hint)
                                                  (cons _%$%hd184064184105%_
                                                        (cons _%$%hd184067184115%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'seed)
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (cons (cons (gx#datum->syntax '#f 'def)
                                (cons (cons _%$%hd184164184229%_
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'key)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'default)
                                                              '()))))
                                      (cons (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'table)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         '&raw-table-table)
                                        (cons (gx#datum->syntax '#f 'tab) '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'seed)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-seed)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        '()))
                            '()))
                (cons (cons (gx#datum->syntax '#f '__table-ref)
                            (cons (gx#datum->syntax '#f 'table)
                                  (cons (gx#datum->syntax '#f 'seed)
                                        (cons _%$%hd184064184105%_
                                              (cons _%$%hd184067184115%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'key)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'default)
                        '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'def)
                                      (cons (cons _%$%hd184167184239%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'tab)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'key)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'default)
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'do-raw-table-lock)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              (cons (cons _%$%hd184164184229%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'default)
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'def)
                                            (cons (cons _%$%hd184170184249%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'key)
                            (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'table)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '&raw-table-table)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'seed)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '&raw-table-seed)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'tab)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f '__table-set!)
                                        (cons (gx#datum->syntax '#f 'table)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'seed)
                                                    (cons _%$%hd184064184105%_
                                                          (cons _%$%hd184067184115%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'key)
                              (cons (gx#datum->syntax '#f 'value)
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons '()
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'set!)
                          (cons (cons (gx#datum->syntax '#f '&raw-table-free)
                                      (cons (gx#datum->syntax '#f 'tab) '()))
                                (cons (cons (gx#datum->syntax '#f 'fx-)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '&raw-table-free)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'tab)
                                                              '()))
                                                  (cons '1 '())))
                                      '())))
                    (cons (cons (gx#datum->syntax '#f 'set!)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&raw-table-count)
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-count)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons '()
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'set!)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&raw-table-count)
                                            (cons (gx#datum->syntax '#f 'tab)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-count)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (cons (cons (gx#datum->syntax '#f 'def)
                                                  (cons (cons _%$%hd184173184259%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            (cons (gx#datum->syntax '#f 'key)
                                  (cons (gx#datum->syntax '#f 'value) '()))))
                (cons (cons (gx#datum->syntax '#f 'when)
                            (cons (cons (gx#datum->syntax '#f '<)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '&raw-table-free)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          '()))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fxquotient)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'vector-length)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           '&raw-table-table)
                                          (cons (gx#datum->syntax '#f 'tab)
                                                '()))
                                    '()))
                        (cons '4 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '__raw-table-rehash!)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        '())))
                      (cons (cons _%$%hd184170184249%_
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'value)
                                                    '()))))
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'def)
                                                        (cons (cons _%$%hd184176184269%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'tab)
                                  (cons (gx#datum->syntax '#f 'key)
                                        (cons (gx#datum->syntax '#f 'value)
                                              '()))))
                      (cons (cons (gx#datum->syntax '#f 'do-raw-table-lock)
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (cons _%$%hd184173184259%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'def)
                                                              (cons (cons _%$%hd184179184279%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (gx#datum->syntax '#f 'tab)
                                        (cons (gx#datum->syntax '#f 'key)
                                              (cons _%$%hd184182184289%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'default)
                                                          '())))))
                            (cons (cons (gx#datum->syntax '#f 'let)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'table)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '&raw-table-table)
                              (cons (gx#datum->syntax '#f 'tab) '()))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'seed)
                        (cons (cons (gx#datum->syntax '#f '&raw-table-seed)
                                    (cons (gx#datum->syntax '#f 'tab) '()))
                              '()))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '__table-update!)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'table)
                        (cons (gx#datum->syntax '#f 'seed)
                              (cons _%$%hd184064184105%_
                                    (cons _%$%hd184067184115%_
                                          (cons (gx#datum->syntax '#f 'key)
                                                (cons _%$%hd184182184289%_
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'default)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'lambda)
                                (cons '()
                                      (cons (cons (gx#datum->syntax '#f 'set!)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&raw-table-free)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'tab)
                            '()))
                (cons (cons (gx#datum->syntax '#f 'fx-)
                            (cons (cons (gx#datum->syntax '#f '&raw-table-free)
                                        (cons (gx#datum->syntax '#f 'tab) '()))
                                  (cons '1 '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))))
                          (cons (cons (gx#datum->syntax '#f 'lambda)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx+)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '()))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'def)
                            (cons (cons _%$%hd184182184289%_
                                        (cons (gx#datum->syntax '#f 'tab)
                                              (cons (gx#datum->syntax '#f 'key)
                                                    (cons _%$%hd184182184289%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'default)
                        '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (cons (cons (gx#datum->syntax '#f 'when)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '<)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '&raw-table-free)
                              (cons (gx#datum->syntax '#f 'tab) '()))
                        (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'vector-length)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '&raw-table-table)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'tab)
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons '4 '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '__raw-table-rehash!)
                        (cons (gx#datum->syntax '#f 'tab) '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons _%$%hd184179184279%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        (cons _%$%hd184182184289%_
                              (cons (gx#datum->syntax '#f 'default) '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      (cons (cons (gx#datum->syntax '#f 'def)
                                  (cons (cons _%$%hd184185184299%_
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'key)
                                                          (cons _%$%hd184182184289%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'default)
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'do-raw-table-lock)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (cons _%$%hd184182184289%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (gx#datum->syntax '#f 'tab)
                                    (cons (gx#datum->syntax '#f 'key)
                                          (cons _%$%hd184182184289%_
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'default)
                                                      '())))))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            (cons (cons (gx#datum->syntax '#f 'def)
                                        (cons (cons _%$%hd184188184309%_
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'tab)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'key)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'table)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '&raw-table-table)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'tab)
                                                      '()))
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'seed)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '&raw-table-seed)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'tab)
                                                            '()))
                                                '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f '__table-del!)
                                    (cons (gx#datum->syntax '#f 'table)
                                          (cons (gx#datum->syntax '#f 'seed)
                                                (cons _%$%hd184064184105%_
                                                      (cons _%$%hd184067184115%_
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'key)
                          (cons (cons (gx#datum->syntax '#f 'lambda)
                                      (cons '()
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'set!)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '&raw-table-count)
                            (cons (gx#datum->syntax '#f 'tab) '()))
                      (cons (cons (gx#datum->syntax '#f 'fx-)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '&raw-table-count)
                                              (cons (gx#datum->syntax '#f 'tab)
                                                    '()))
                                        (cons '1 '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons (gx#datum->syntax '#f 'def)
                                              (cons (cons _%$%hd184191184319%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'tab)
                        (cons (gx#datum->syntax '#f 'key) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'do-raw-table-lock)
                        (cons (gx#datum->syntax '#f 'tab)
                              (cons (cons _%$%hd184188184309%_
                                          (cons (gx#datum->syntax '#f 'tab)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'key)
                                                      '())))
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g184143184198%_
                                             _%$%g184144184202%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g184143184198%_
                                     _%$%g184144184202%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g184143184198%_ _%$%g184144184202%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g184143184198%_ _%$%g184144184202%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g184143184198%_
                                                     _%$%g184144184202%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g184143184198%_
                                             _%$%g184144184202%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g184143184198%_
                                     _%$%g184144184202%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g184143184198%_ _%$%g184144184202%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g184143184198%_ _%$%g184144184202%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g184143184198%_
                                                     _%$%g184144184202%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g184143184198%_
                                             _%$%g184144184202%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g184143184198%_
                                     _%$%g184144184202%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g184143184198%_ _%$%g184144184202%_)))))
                   (__tmp188904
                    (list (gx#stx-identifier
                           _%$%hd184061184095%_
                           '"make-"
                           _%$%hd184061184095%_)
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           '"make-"
                           _%$%hd184061184095%_
                           '"/lock")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           _%$%hd184061184095%_
                           '"-ref")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           _%$%hd184061184095%_
                           '"-ref/lock")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           '"__"
                           _%$%hd184061184095%_
                           '"-set!")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           _%$%hd184061184095%_
                           '"-set!")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           _%$%hd184061184095%_
                           '"-set!/lock")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           '"__"
                           _%$%hd184061184095%_
                           '"-update!")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           _%$%hd184061184095%_
                           '"-update!")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           _%$%hd184061184095%_
                           '"-update!/lock")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           _%$%hd184061184095%_
                           '"-delete!")
                          (gx#stx-identifier
                           _%$%hd184061184095%_
                           _%$%hd184061184095%_
                           '"-delete!/lock"))))
              (declare (not safe))
              (_%$%g184142184383%_ __tmp188904))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184052184074%_
                                                       _%$%g184053184078%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184052184074%_
                                               _%$%g184053184078%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184052184074%_
                                       _%$%g184053184078%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184052184074%_ _%$%g184053184078%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184052184074%_ _%$%g184053184078%_))))))
        (declare (not safe))
        (_%$%g184051184387%_ _%stx184049%_))))
  (define |[:0:]#probe-step|
    (lambda (_%$stx184391%_)
      (let* ((_%$%g184395184417%_
              (lambda (_%$%g184396184413%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184396184413%_)))
             (_%$%g184394184486%_
              (lambda (_%$%g184396184421%_)
                (if (gx#stx-pair? _%$%g184396184421%_)
                    (let ((_%$%e184400184424%_
                           (gx#syntax-e _%$%g184396184421%_)))
                      (let ((_%$%hd184401184428%_ (##car _%$%e184400184424%_))
                            (_%$%tl184402184431%_ (##cdr _%$%e184400184424%_)))
                        (if (gx#stx-pair? _%$%tl184402184431%_)
                            (let ((_%$%e184403184434%_
                                   (gx#syntax-e _%$%tl184402184431%_)))
                              (let ((_%$%hd184404184438%_
                                     (##car _%$%e184403184434%_))
                                    (_%$%tl184405184441%_
                                     (##cdr _%$%e184403184434%_)))
                                (if (gx#stx-pair? _%$%tl184405184441%_)
                                    (let ((_%$%e184406184444%_
                                           (gx#syntax-e _%$%tl184405184441%_)))
                                      (let ((_%$%hd184407184448%_
                                             (##car _%$%e184406184444%_))
                                            (_%$%tl184408184451%_
                                             (##cdr _%$%e184406184444%_)))
                                        (if (gx#stx-pair? _%$%tl184408184451%_)
                                            (let ((_%$%e184409184454%_
                                                   (gx#syntax-e
                                                    _%$%tl184408184451%_)))
                                              (let ((_%$%hd184410184458%_
                                                     (##car _%$%e184409184454%_))
                                                    (_%$%tl184411184461%_
                                                     (##cdr _%$%e184409184454%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl184411184461%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'next-probe)
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons _%$%hd184404184438%_
                                                (cons _%$%hd184407184448%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'fx*)
                          (cons _%$%hd184407184448%_
                                (cons _%$%hd184407184448%_ '())))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                    (cons (gx#datum->syntax '#f 'next-probe)
                                          (cons _%$%hd184410184458%_ '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184395184417%_
                                                       _%$%g184396184421%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184395184417%_
                                               _%$%g184396184421%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184395184417%_
                                       _%$%g184396184421%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184395184417%_ _%$%g184396184421%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184395184417%_ _%$%g184396184421%_))))))
        (declare (not safe))
        (_%$%g184394184486%_ _%$stx184391%_))))
  (define |[:0:]#__table-ref|
    (lambda (_%$stx184490%_)
      (let* ((_%$%g184494184528%_
              (lambda (_%$%g184495184524%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184495184524%_)))
             (_%$%g184493184639%_
              (lambda (_%$%g184495184532%_)
                (if (gx#stx-pair? _%$%g184495184532%_)
                    (let ((_%$%e184502184535%_
                           (gx#syntax-e _%$%g184495184532%_)))
                      (let ((_%$%hd184503184539%_ (##car _%$%e184502184535%_))
                            (_%$%tl184504184542%_ (##cdr _%$%e184502184535%_)))
                        (if (gx#stx-pair? _%$%tl184504184542%_)
                            (let ((_%$%e184505184545%_
                                   (gx#syntax-e _%$%tl184504184542%_)))
                              (let ((_%$%hd184506184549%_
                                     (##car _%$%e184505184545%_))
                                    (_%$%tl184507184552%_
                                     (##cdr _%$%e184505184545%_)))
                                (if (gx#stx-pair? _%$%tl184507184552%_)
                                    (let ((_%$%e184508184555%_
                                           (gx#syntax-e _%$%tl184507184552%_)))
                                      (let ((_%$%hd184509184559%_
                                             (##car _%$%e184508184555%_))
                                            (_%$%tl184510184562%_
                                             (##cdr _%$%e184508184555%_)))
                                        (if (gx#stx-pair? _%$%tl184510184562%_)
                                            (let ((_%$%e184511184565%_
                                                   (gx#syntax-e
                                                    _%$%tl184510184562%_)))
                                              (let ((_%$%hd184512184569%_
                                                     (##car _%$%e184511184565%_))
                                                    (_%$%tl184513184572%_
                                                     (##cdr _%$%e184511184565%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl184513184572%_)
                                                    (let ((_%$%e184514184575%_
                                                           (gx#syntax-e
                                                            _%$%tl184513184572%_)))
                                                      (let ((_%$%hd184515184579%_
                                                             (##car _%$%e184514184575%_))
                                                            (_%$%tl184516184582%_
                                                             (##cdr _%$%e184514184575%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl184516184582%_)
                                                            (let ((_%$%e184517184585%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl184516184582%_)))
                      (let ((_%$%hd184518184589%_ (##car _%$%e184517184585%_))
                            (_%$%tl184519184592%_ (##cdr _%$%e184517184585%_)))
                        (if (gx#stx-pair? _%$%tl184519184592%_)
                            (let ((_%$%e184520184595%_
                                   (gx#syntax-e _%$%tl184519184592%_)))
                              (let ((_%$%hd184521184599%_
                                     (##car _%$%e184520184595%_))
                                    (_%$%tl184522184602%_
                                     (##cdr _%$%e184520184595%_)))
                                (if (gx#stx-null? _%$%tl184522184602%_)
                                    (cons (gx#datum->syntax '#f 'let*)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'h)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fxxor)
                                (cons (cons _%$%hd184512184569%_
                                            (cons _%$%hd184518184589%_ '()))
                                      (cons _%$%hd184509184559%_ '())))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'size)
                          (cons (cons (gx#datum->syntax '#f 'vector-length)
                                      (cons _%$%hd184506184549%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'entries)
                                (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                            (cons (gx#datum->syntax '#f 'size)
                                                  (cons '2 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'start)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fxarithmetic-shift-left)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'fxmodulo)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'h)
                            (cons (gx#datum->syntax '#f 'entries) '())))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'loop)
                          (cons (cons (cons (gx#datum->syntax '#f 'probe)
                                            (cons (gx#datum->syntax '#f 'start)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'i)
                                                  (cons '1 '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'deleted)
                                                        (cons '#f '()))
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'k)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'vector-ref)
                            (cons _%$%hd184506184549%_
                                  (cons (gx#datum->syntax '#f 'probe) '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'eq?)
                                        (cons (gx#datum->syntax '#f 'k)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'macro-unused-obj)
                                                          '())
                                                    '())))
                                  (cons _%$%hd184521184599%_ '()))
                            (cons (cons (cons (gx#datum->syntax '#f 'eq?)
                                              (cons (gx#datum->syntax '#f 'k)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'macro-deleted-obj)
                        '())
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'loop)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe-step)
                        (cons (gx#datum->syntax '#f 'start)
                              (cons (gx#datum->syntax '#f 'i)
                                    (cons (gx#datum->syntax '#f 'size) '()))))
                  (cons (cons (gx#datum->syntax '#f 'fx+)
                              (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                        (cons (cons (gx#datum->syntax '#f 'or)
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                '())))
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons _%$%hd184515184579%_
                                                    (cons _%$%hd184518184589%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'k)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-ref)
                                                          (cons _%$%hd184506184549%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'fx+)
                                    (cons (gx#datum->syntax '#f 'probe)
                                          (cons '1 '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'else)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'loop)
                        (cons (cons (gx#datum->syntax '#f 'probe-step)
                                    (cons (gx#datum->syntax '#f 'start)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'size)
                                                      '()))))
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons '1 '())))
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          '()))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184494184528%_
                                       _%$%g184495184532%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184494184528%_ _%$%g184495184532%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184494184528%_ _%$%g184495184532%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184494184528%_
                                                       _%$%g184495184532%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184494184528%_
                                               _%$%g184495184532%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184494184528%_
                                       _%$%g184495184532%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184494184528%_ _%$%g184495184532%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184494184528%_ _%$%g184495184532%_))))))
        (declare (not safe))
        (_%$%g184493184639%_ _%$stx184490%_))))
  (define |[:0:]#__table-set!|
    (lambda (_%$stx184643%_)
      (let* ((_%$%g184647184689%_
              (lambda (_%$%g184648184685%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184648184685%_)))
             (_%$%g184646184828%_
              (lambda (_%$%g184648184693%_)
                (if (gx#stx-pair? _%$%g184648184693%_)
                    (let ((_%$%e184657184696%_
                           (gx#syntax-e _%$%g184648184693%_)))
                      (let ((_%$%hd184658184700%_ (##car _%$%e184657184696%_))
                            (_%$%tl184659184703%_ (##cdr _%$%e184657184696%_)))
                        (if (gx#stx-pair? _%$%tl184659184703%_)
                            (let ((_%$%e184660184706%_
                                   (gx#syntax-e _%$%tl184659184703%_)))
                              (let ((_%$%hd184661184710%_
                                     (##car _%$%e184660184706%_))
                                    (_%$%tl184662184713%_
                                     (##cdr _%$%e184660184706%_)))
                                (if (gx#stx-pair? _%$%tl184662184713%_)
                                    (let ((_%$%e184663184716%_
                                           (gx#syntax-e _%$%tl184662184713%_)))
                                      (let ((_%$%hd184664184720%_
                                             (##car _%$%e184663184716%_))
                                            (_%$%tl184665184723%_
                                             (##cdr _%$%e184663184716%_)))
                                        (if (gx#stx-pair? _%$%tl184665184723%_)
                                            (let ((_%$%e184666184726%_
                                                   (gx#syntax-e
                                                    _%$%tl184665184723%_)))
                                              (let ((_%$%hd184667184730%_
                                                     (##car _%$%e184666184726%_))
                                                    (_%$%tl184668184733%_
                                                     (##cdr _%$%e184666184726%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl184668184733%_)
                                                    (let ((_%$%e184669184736%_
                                                           (gx#syntax-e
                                                            _%$%tl184668184733%_)))
                                                      (let ((_%$%hd184670184740%_
                                                             (##car _%$%e184669184736%_))
                                                            (_%$%tl184671184743%_
                                                             (##cdr _%$%e184669184736%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl184671184743%_)
                                                            (let ((_%$%e184672184746%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl184671184743%_)))
                      (let ((_%$%hd184673184750%_ (##car _%$%e184672184746%_))
                            (_%$%tl184674184753%_ (##cdr _%$%e184672184746%_)))
                        (if (gx#stx-pair? _%$%tl184674184753%_)
                            (let ((_%$%e184675184756%_
                                   (gx#syntax-e _%$%tl184674184753%_)))
                              (let ((_%$%hd184676184760%_
                                     (##car _%$%e184675184756%_))
                                    (_%$%tl184677184763%_
                                     (##cdr _%$%e184675184756%_)))
                                (if (gx#stx-pair? _%$%tl184677184763%_)
                                    (let ((_%$%e184678184766%_
                                           (gx#syntax-e _%$%tl184677184763%_)))
                                      (let ((_%$%hd184679184770%_
                                             (##car _%$%e184678184766%_))
                                            (_%$%tl184680184773%_
                                             (##cdr _%$%e184678184766%_)))
                                        (if (gx#stx-pair? _%$%tl184680184773%_)
                                            (let ((_%$%e184681184776%_
                                                   (gx#syntax-e
                                                    _%$%tl184680184773%_)))
                                              (let ((_%$%hd184682184780%_
                                                     (##car _%$%e184681184776%_))
                                                    (_%$%tl184683184783%_
                                                     (##cdr _%$%e184681184776%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl184683184783%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let*)
                                                          (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'h)
                                    (cons (cons (gx#datum->syntax '#f 'fxxor)
                                                (cons (cons _%$%hd184667184730%_
                                                            (cons _%$%hd184673184750%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons _%$%hd184664184720%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'size)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'vector-length)
                                                      (cons _%$%hd184661184710%_
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax '#f 'entries)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'fxquotient)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'size)
                          (cons '2 '())))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'start)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'fxarithmetic-shift-left)
                          (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                      (cons (gx#datum->syntax '#f 'h)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'entries)
                                                  '())))
                                (cons '1 '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))))
                        (cons (cons (gx#datum->syntax '#f 'let)
                                    (cons (gx#datum->syntax '#f 'loop)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'probe)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'start)
                          '()))
              (cons (cons (gx#datum->syntax '#f 'i) (cons '1 '()))
                    (cons (cons (gx#datum->syntax '#f 'deleted) (cons '#f '()))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'k)
                                (cons (cons (gx#datum->syntax '#f 'vector-ref)
                                            (cons _%$%hd184661184710%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'probe)
                                                        '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'cond)
                                      (cons (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'eq?)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'k)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'macro-unused-obj)
                                  '())
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'if)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'deleted)
                            (cons (cons (gx#datum->syntax '#f 'begin)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'vector-set!)
                                                    (cons _%$%hd184661184710%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'deleted)
                        (cons _%$%hd184673184750%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd184661184710%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'fx+)
                                    (cons (gx#datum->syntax '#f 'deleted)
                                          (cons '1 '())))
                              (cons _%$%hd184676184760%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd184682184780%_
                                                                '())
                                                          '()))))
                                  (cons (cons (gx#datum->syntax '#f 'begin)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd184661184710%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'probe)
                              (cons _%$%hd184673184750%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'vector-set!)
                        (cons _%$%hd184661184710%_
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                (cons '1 '())))
                                    (cons _%$%hd184676184760%_ '()))))
                  (cons (cons _%$%hd184679184770%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '()))))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'eq?)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'k)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         'macro-deleted-obj)
                                        '())
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'loop)
                            (cons (cons (gx#datum->syntax '#f 'probe-step)
                                        (cons (gx#datum->syntax '#f 'start)
                                              (cons (gx#datum->syntax '#f 'i)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'size)
                                                          '()))))
                                  (cons (cons (gx#datum->syntax '#f 'fx+)
                                              (cons (gx#datum->syntax '#f 'i)
                                                    (cons '1 '())))
                                        (cons (cons (gx#datum->syntax '#f 'or)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'deleted)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (cons _%$%hd184670184740%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd184673184750%_
                                  (cons (gx#datum->syntax '#f 'k) '())))
                      (cons (cons (gx#datum->syntax '#f 'vector-set!)
                                  (cons _%$%hd184661184710%_
                                        (cons (gx#datum->syntax '#f 'probe)
                                              (cons _%$%hd184673184750%_
                                                    '()))))
                            (cons (cons (gx#datum->syntax '#f 'vector-set!)
                                        (cons _%$%hd184661184710%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fx+)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd184676184760%_
                                                          '()))))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'else)
                            (cons (cons (gx#datum->syntax '#f 'loop)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'probe-step)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'start)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'i)
                        (cons (gx#datum->syntax '#f 'size) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'fx+)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'i)
                        (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'deleted)
                                                          '()))))
                                  '()))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184647184689%_
                                                       _%$%g184648184693%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184647184689%_
                                               _%$%g184648184693%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184647184689%_
                                       _%$%g184648184693%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184647184689%_ _%$%g184648184693%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184647184689%_ _%$%g184648184693%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184647184689%_
                                                       _%$%g184648184693%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184647184689%_
                                               _%$%g184648184693%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184647184689%_
                                       _%$%g184648184693%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184647184689%_ _%$%g184648184693%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184647184689%_ _%$%g184648184693%_))))))
        (declare (not safe))
        (_%$%g184646184828%_ _%$stx184643%_))))
  (define |[:0:]#__table-update!|
    (lambda (_%$stx184832%_)
      (let* ((_%$%g184836184882%_
              (lambda (_%$%g184837184878%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g184837184878%_)))
             (_%$%g184835185035%_
              (lambda (_%$%g184837184886%_)
                (if (gx#stx-pair? _%$%g184837184886%_)
                    (let ((_%$%e184847184889%_
                           (gx#syntax-e _%$%g184837184886%_)))
                      (let ((_%$%hd184848184893%_ (##car _%$%e184847184889%_))
                            (_%$%tl184849184896%_ (##cdr _%$%e184847184889%_)))
                        (if (gx#stx-pair? _%$%tl184849184896%_)
                            (let ((_%$%e184850184899%_
                                   (gx#syntax-e _%$%tl184849184896%_)))
                              (let ((_%$%hd184851184903%_
                                     (##car _%$%e184850184899%_))
                                    (_%$%tl184852184906%_
                                     (##cdr _%$%e184850184899%_)))
                                (if (gx#stx-pair? _%$%tl184852184906%_)
                                    (let ((_%$%e184853184909%_
                                           (gx#syntax-e _%$%tl184852184906%_)))
                                      (let ((_%$%hd184854184913%_
                                             (##car _%$%e184853184909%_))
                                            (_%$%tl184855184916%_
                                             (##cdr _%$%e184853184909%_)))
                                        (if (gx#stx-pair? _%$%tl184855184916%_)
                                            (let ((_%$%e184856184919%_
                                                   (gx#syntax-e
                                                    _%$%tl184855184916%_)))
                                              (let ((_%$%hd184857184923%_
                                                     (##car _%$%e184856184919%_))
                                                    (_%$%tl184858184926%_
                                                     (##cdr _%$%e184856184919%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl184858184926%_)
                                                    (let ((_%$%e184859184929%_
                                                           (gx#syntax-e
                                                            _%$%tl184858184926%_)))
                                                      (let ((_%$%hd184860184933%_
                                                             (##car _%$%e184859184929%_))
                                                            (_%$%tl184861184936%_
                                                             (##cdr _%$%e184859184929%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl184861184936%_)
                                                            (let ((_%$%e184862184939%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl184861184936%_)))
                      (let ((_%$%hd184863184943%_ (##car _%$%e184862184939%_))
                            (_%$%tl184864184946%_ (##cdr _%$%e184862184939%_)))
                        (if (gx#stx-pair? _%$%tl184864184946%_)
                            (let ((_%$%e184865184949%_
                                   (gx#syntax-e _%$%tl184864184946%_)))
                              (let ((_%$%hd184866184953%_
                                     (##car _%$%e184865184949%_))
                                    (_%$%tl184867184956%_
                                     (##cdr _%$%e184865184949%_)))
                                (if (gx#stx-pair? _%$%tl184867184956%_)
                                    (let ((_%$%e184868184959%_
                                           (gx#syntax-e _%$%tl184867184956%_)))
                                      (let ((_%$%hd184869184963%_
                                             (##car _%$%e184868184959%_))
                                            (_%$%tl184870184966%_
                                             (##cdr _%$%e184868184959%_)))
                                        (if (gx#stx-pair? _%$%tl184870184966%_)
                                            (let ((_%$%e184871184969%_
                                                   (gx#syntax-e
                                                    _%$%tl184870184966%_)))
                                              (let ((_%$%hd184872184973%_
                                                     (##car _%$%e184871184969%_))
                                                    (_%$%tl184873184976%_
                                                     (##cdr _%$%e184871184969%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl184873184976%_)
                                                    (let ((_%$%e184874184979%_
                                                           (gx#syntax-e
                                                            _%$%tl184873184976%_)))
                                                      (let ((_%$%hd184875184983%_
                                                             (##car _%$%e184874184979%_))
                                                            (_%$%tl184876184986%_
                                                             (##cdr _%$%e184874184979%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl184876184986%_)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'let*)
                          (cons (cons (cons (gx#datum->syntax '#f 'h)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'fxxor)
                                                        (cons (cons _%$%hd184857184923%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd184863184943%_ '()))
                      (cons _%$%hd184854184913%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'size)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'vector-length)
                                                              (cons _%$%hd184851184903%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'entries)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'fxquotient)
                            (cons (gx#datum->syntax '#f 'size) (cons '2 '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'start)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'fxarithmetic-shift-left)
                                  (cons (cons (gx#datum->syntax '#f 'fxmodulo)
                                              (cons (gx#datum->syntax '#f 'h)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'entries)
                                                          '())))
                                        (cons '1 '())))
                            '()))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (gx#datum->syntax '#f 'loop)
                                                  (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'probe)
                            (cons (gx#datum->syntax '#f 'start) '()))
                      (cons (cons (gx#datum->syntax '#f 'i) (cons '1 '()))
                            (cons (cons (gx#datum->syntax '#f 'deleted)
                                        (cons '#f '()))
                                  '())))
                (cons (cons (gx#datum->syntax '#f 'let)
                            (cons (cons (gx#datum->syntax '#f 'k)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'vector-ref)
                                                    (cons _%$%hd184851184903%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'cond)
                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (gx#datum->syntax '#f 'k)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'macro-unused-obj)
                                          '())
                                    '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (cons (gx#datum->syntax '#f 'value)
                                                (cons (cons _%$%hd184866184953%_
                                                            (cons _%$%hd184869184963%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'slot)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'or)
                          (cons (gx#datum->syntax '#f 'deleted)
                                (cons (gx#datum->syntax '#f 'probe) '())))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'vector-set!)
                                                (cons _%$%hd184851184903%_
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'slot)
                                                            (cons _%$%hd184863184943%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'vector-set!)
                                                      (cons _%$%hd184851184903%_
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fx+)
                                (cons (gx#datum->syntax '#f 'slot)
                                      (cons '1 '())))
                          (cons (gx#datum->syntax '#f 'value) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'deleted)
                          (cons (cons _%$%hd184875184983%_ '())
                                (cons (cons _%$%hd184872184973%_ '()) '()))))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'eq?)
                              (cons (gx#datum->syntax '#f 'k)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'macro-deleted-obj)
                                                '())
                                          '())))
                        (cons (cons (gx#datum->syntax '#f 'loop)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'probe-step)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'start)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'i)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'size)
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'fx+)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'i)
                                                            (cons '1 '())))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'or)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'deleted)
                          (cons (gx#datum->syntax '#f 'probe) '())))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '()))
                  (cons (cons (cons _%$%hd184860184933%_
                                    (cons _%$%hd184863184943%_
                                          (cons (gx#datum->syntax '#f 'k)
                                                '())))
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'value)
                                                      (cons (cons _%$%hd184866184953%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (cons (gx#datum->syntax '#f 'vector-ref)
                                      (cons _%$%hd184851184903%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'fx+)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'probe)
                                                              (cons '1 '())))
                                                  '())))
                                '()))
                    '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'vector-set!)
                                                            (cons _%$%hd184851184903%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons (gx#datum->syntax '#f 'probe)
                                (cons _%$%hd184863184943%_ '()))))
              (cons (cons (gx#datum->syntax '#f 'vector-set!)
                          (cons _%$%hd184851184903%_
                                (cons (cons (gx#datum->syntax '#f 'fx+)
                                            (cons (gx#datum->syntax '#f 'probe)
                                                  (cons '1 '())))
                                      (cons (gx#datum->syntax '#f 'value)
                                            '()))))
                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'else)
                                    (cons (cons (gx#datum->syntax '#f 'loop)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'probe-step)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'start)
                          (cons (gx#datum->syntax '#f 'i)
                                (cons (gx#datum->syntax '#f 'size) '()))))
              (cons (cons (gx#datum->syntax '#f 'fx+)
                          (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                    (cons (gx#datum->syntax '#f 'deleted) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g184836184882%_ _%$%g184837184886%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184836184882%_
                                                       _%$%g184837184886%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184836184882%_
                                               _%$%g184837184886%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184836184882%_
                                       _%$%g184837184886%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184836184882%_ _%$%g184837184886%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184836184882%_ _%$%g184837184886%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g184836184882%_
                                                       _%$%g184837184886%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g184836184882%_
                                               _%$%g184837184886%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g184836184882%_
                                       _%$%g184837184886%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g184836184882%_ _%$%g184837184886%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g184836184882%_ _%$%g184837184886%_))))))
        (declare (not safe))
        (_%$%g184835185035%_ _%$stx184832%_))))
  (define |[:0:]#__table-del!|
    (lambda (_%$stx185039%_)
      (let* ((_%$%g185043185077%_
              (lambda (_%$%g185044185073%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g185044185073%_)))
             (_%$%g185042185188%_
              (lambda (_%$%g185044185081%_)
                (if (gx#stx-pair? _%$%g185044185081%_)
                    (let ((_%$%e185051185084%_
                           (gx#syntax-e _%$%g185044185081%_)))
                      (let ((_%$%hd185052185088%_ (##car _%$%e185051185084%_))
                            (_%$%tl185053185091%_ (##cdr _%$%e185051185084%_)))
                        (if (gx#stx-pair? _%$%tl185053185091%_)
                            (let ((_%$%e185054185094%_
                                   (gx#syntax-e _%$%tl185053185091%_)))
                              (let ((_%$%hd185055185098%_
                                     (##car _%$%e185054185094%_))
                                    (_%$%tl185056185101%_
                                     (##cdr _%$%e185054185094%_)))
                                (if (gx#stx-pair? _%$%tl185056185101%_)
                                    (let ((_%$%e185057185104%_
                                           (gx#syntax-e _%$%tl185056185101%_)))
                                      (let ((_%$%hd185058185108%_
                                             (##car _%$%e185057185104%_))
                                            (_%$%tl185059185111%_
                                             (##cdr _%$%e185057185104%_)))
                                        (if (gx#stx-pair? _%$%tl185059185111%_)
                                            (let ((_%$%e185060185114%_
                                                   (gx#syntax-e
                                                    _%$%tl185059185111%_)))
                                              (let ((_%$%hd185061185118%_
                                                     (##car _%$%e185060185114%_))
                                                    (_%$%tl185062185121%_
                                                     (##cdr _%$%e185060185114%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl185062185121%_)
                                                    (let ((_%$%e185063185124%_
                                                           (gx#syntax-e
                                                            _%$%tl185062185121%_)))
                                                      (let ((_%$%hd185064185128%_
                                                             (##car _%$%e185063185124%_))
                                                            (_%$%tl185065185131%_
                                                             (##cdr _%$%e185063185124%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl185065185131%_)
                                                            (let ((_%$%e185066185134%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl185065185131%_)))
                      (let ((_%$%hd185067185138%_ (##car _%$%e185066185134%_))
                            (_%$%tl185068185141%_ (##cdr _%$%e185066185134%_)))
                        (if (gx#stx-pair? _%$%tl185068185141%_)
                            (let ((_%$%e185069185144%_
                                   (gx#syntax-e _%$%tl185068185141%_)))
                              (let ((_%$%hd185070185148%_
                                     (##car _%$%e185069185144%_))
                                    (_%$%tl185071185151%_
                                     (##cdr _%$%e185069185144%_)))
                                (if (gx#stx-null? _%$%tl185071185151%_)
                                    (cons (gx#datum->syntax '#f 'let*)
                                          (cons (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'h)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fxxor)
                                (cons (cons _%$%hd185061185118%_
                                            (cons _%$%hd185067185138%_ '()))
                                      (cons _%$%hd185058185108%_ '())))
                          '()))
              (cons (cons (gx#datum->syntax '#f 'size)
                          (cons (cons (gx#datum->syntax '#f 'vector-length)
                                      (cons _%$%hd185055185098%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'entries)
                                (cons (cons (gx#datum->syntax '#f 'fxquotient)
                                            (cons (gx#datum->syntax '#f 'size)
                                                  (cons '2 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'start)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fxarithmetic-shift-left)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'fxmodulo)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'h)
                            (cons (gx#datum->syntax '#f 'entries) '())))
                (cons '1 '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))
                                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'loop)
                          (cons (cons (cons (gx#datum->syntax '#f 'probe)
                                            (cons (gx#datum->syntax '#f 'start)
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'i)
                                                  (cons '1 '()))
                                            '()))
                                (cons (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'k)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'vector-ref)
                            (cons _%$%hd185055185098%_
                                  (cons (gx#datum->syntax '#f 'probe) '())))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'eq?)
                                        (cons (gx#datum->syntax '#f 'k)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'macro-unused-obj)
                                                          '())
                                                    '())))
                                  (cons (cons (gx#datum->syntax '#f 'void) '())
                                        '()))
                            (cons (cons (cons (gx#datum->syntax '#f 'eq?)
                                              (cons (gx#datum->syntax '#f 'k)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'macro-deleted-obj)
                        '())
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'loop)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'probe-step)
                        (cons (gx#datum->syntax '#f 'start)
                              (cons (gx#datum->syntax '#f 'i)
                                    (cons (gx#datum->syntax '#f 'size) '()))))
                  (cons (cons (gx#datum->syntax '#f 'fx+)
                              (cons (gx#datum->syntax '#f 'i) (cons '1 '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons _%$%hd185064185128%_
                                                    (cons _%$%hd185067185138%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'k)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'vector-set!)
                                                          (cons _%$%hd185055185098%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'probe)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'macro-deleted-obj)
                                          '())
                                    '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'vector-set!)
                        (cons _%$%hd185055185098%_
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'probe)
                                                (cons '1 '())))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'macro-absent-obj)
                                                '())
                                          '()))))
                  (cons (cons _%$%hd185070185148%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'else)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'loop)
                        (cons (cons (gx#datum->syntax '#f 'probe-step)
                                    (cons (gx#datum->syntax '#f 'start)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'size)
                                                      '()))))
                              (cons (cons (gx#datum->syntax '#f 'fx+)
                                          (cons (gx#datum->syntax '#f 'i)
                                                (cons '1 '())))
                                    '())))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g185043185077%_
                                       _%$%g185044185081%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g185043185077%_ _%$%g185044185081%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g185043185077%_ _%$%g185044185081%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g185043185077%_
                                                       _%$%g185044185081%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g185043185077%_
                                               _%$%g185044185081%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g185043185077%_
                                       _%$%g185044185081%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g185043185077%_ _%$%g185044185081%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g185043185077%_ _%$%g185044185081%_))))))
        (declare (not safe))
        (_%$%g185042185188%_ _%$stx185039%_))))
  (define |[:0:]#do-gc-table-lock|
    (lambda (_%$stx185192%_)
      (let* ((_%$%g185196185214%_
              (lambda (_%$%g185197185210%_)
                (gx#raise-syntax-error
                 '#f
                 '"Bad syntax; invalid match target"
                 _%$%g185197185210%_)))
             (_%$%g185195185269%_
              (lambda (_%$%g185197185218%_)
                (if (gx#stx-pair? _%$%g185197185218%_)
                    (let ((_%$%e185200185221%_
                           (gx#syntax-e _%$%g185197185218%_)))
                      (let ((_%$%hd185201185225%_ (##car _%$%e185200185221%_))
                            (_%$%tl185202185228%_ (##cdr _%$%e185200185221%_)))
                        (if (gx#stx-pair? _%$%tl185202185228%_)
                            (let ((_%$%e185203185231%_
                                   (gx#syntax-e _%$%tl185202185228%_)))
                              (let ((_%$%hd185204185235%_
                                     (##car _%$%e185203185231%_))
                                    (_%$%tl185205185238%_
                                     (##cdr _%$%e185203185231%_)))
                                (if (gx#stx-pair? _%$%tl185205185238%_)
                                    (let ((_%$%e185206185241%_
                                           (gx#syntax-e _%$%tl185205185238%_)))
                                      (let ((_%$%hd185207185245%_
                                             (##car _%$%e185206185241%_))
                                            (_%$%tl185208185248%_
                                             (##cdr _%$%e185206185241%_)))
                                        (if (gx#stx-null? _%$%tl185208185248%_)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   '__do-inline-lock!)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '&gc-table-lock)
                                                              (cons _%$%hd185204185235%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons _%$%hd185207185245%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g185196185214%_
                                               _%$%g185197185218%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g185196185214%_
                                       _%$%g185197185218%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g185196185214%_ _%$%g185197185218%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g185196185214%_ _%$%g185197185218%_))))))
        (declare (not safe))
        (_%$%g185195185269%_ _%$stx185192%_)))))
