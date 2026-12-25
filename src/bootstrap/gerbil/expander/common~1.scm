(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gx[1]#_g233886_|
    (##structure
     gx#syntax-quote::t
     'else
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gx[:0:]#check-procedure|
      (lambda (_%$stx232471%_)
        (let* ((_%$%g232475232489%_
                (lambda (_%$%g232476232485%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g232476232485%_)))
               (_%$%g232474232531%_
                (lambda (_%$%g232476232493%_)
                  (if (gx#stx-pair? _%$%g232476232493%_)
                      (let ((_%$%e232478232496%_
                             (gx#syntax-e _%$%g232476232493%_)))
                        (let ((_%$%hd232479232500%_
                               (##car _%$%e232478232496%_))
                              (_%$%tl232480232503%_
                               (##cdr _%$%e232478232496%_)))
                          (if (gx#stx-pair? _%$%tl232480232503%_)
                              (let ((_%$%e232481232506%_
                                     (gx#syntax-e _%$%tl232480232503%_)))
                                (let ((_%$%hd232482232510%_
                                       (##car _%$%e232481232506%_))
                                      (_%$%tl232483232513%_
                                       (##cdr _%$%e232481232506%_)))
                                  (if (gx#stx-null? _%$%tl232483232513%_)
                                      (cons (gx#datum->syntax '#f 'unless)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'procedure?)
                                                        (cons _%$%hd232482232510%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'error)
                                                              (cons '"expected procedure"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd232482232510%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g232475232489%_
                                         _%$%g232476232493%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g232475232489%_ _%$%g232476232493%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g232475232489%_ _%$%g232476232493%_))))))
          (declare (not safe))
          (_%$%g232474232531%_ _%$stx232471%_))))
    (define |gx[:0:]#core-syntax-case|
      (lambda (_%stx232535%_)
        (letrec ((_%generate232538%_
                  (lambda (_%tgt232687%_ _%kws232689%_ _%clauses232690%_)
                    (letrec ((_%generate-clause232692%_
                              (lambda (_%hd233625%_ _%E233627%_)
                                (let* ((_%__stx233774233776%_ _%hd233625%_)
                                       (_%$%g233631233658%_
                                        (lambda ()
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx233774233776%_))))
                                  (let ((_%__kont233777233778%_
                                         (lambda (_%$%g233633233754%_
                                                  _%$%g233634233756%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%generate1232694%_
                                              _%hd233625%_
                                              _%$%g233634233756%_
                                              '#t
                                              _%$%g233633233754%_
                                              _%E233627%_))))
                                        (_%__kont233779233780%_
                                         (lambda (_%$%g233641233706%_
                                                  _%$%g233642233708%_
                                                  _%$%g233643233709%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%generate1232694%_
                                              _%hd233625%_
                                              _%$%g233643233709%_
                                              _%$%g233642233708%_
                                              _%$%g233641233706%_
                                              _%E233627%_))))
                                        (_%__kont233781233782%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid syntax-case pattern"
                                            _%stx232535%_
                                            _%hd233625%_))))
                                    (let ((_%__match233809233810%_
                                           (lambda (_%$%e233644233676%_
                                                    _%$%hd233645233680%_
                                                    _%$%tl233646233683%_
                                                    _%$%e233647233686%_
                                                    _%$%hd233648233690%_
                                                    _%$%tl233649233693%_)
                                             (if (gx#stx-pair?
                                                  _%$%tl233649233693%_)
                                                 (let ((_%$%e233650233696%_
                                                        (gx#syntax-e
                                                         _%$%tl233649233693%_)))
                                                   (let ((_%$%tl233652233703%_
                                                          (##cdr _%$%e233650233696%_))
                                                         (_%$%hd233651233700%_
                                                          (##car _%$%e233650233696%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl233652233703%_)
                                                         (_%__kont233779233780%_
                                                          _%$%hd233651233700%_
                                                          _%$%hd233648233690%_
                                                          _%$%hd233645233680%_)
                                                         (_%__kont233781233782%_))))
                                                 (_%__kont233781233782%_)))))
                                      (if (gx#stx-pair? _%__stx233774233776%_)
                                          (let ((_%$%e233635233734%_
                                                 (gx#syntax-e
                                                  _%__stx233774233776%_)))
                                            (let ((_%$%tl233637233741%_
                                                   (##cdr _%$%e233635233734%_))
                                                  (_%$%hd233636233738%_
                                                   (##car _%$%e233635233734%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl233637233741%_)
                                                  (let ((_%$%e233638233744%_
                                                         (gx#syntax-e
                                                          _%$%tl233637233741%_)))
                                                    (let ((_%$%tl233640233751%_
                                                           (##cdr _%$%e233638233744%_))
                                                          (_%$%hd233639233748%_
                                                           (##car _%$%e233638233744%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl233640233751%_)
                                                          (_%__kont233777233778%_
                                                           _%$%hd233639233748%_
                                                           _%$%hd233636233738%_)
                                                          (_%__match233809233810%_
                                                           _%$%e233635233734%_
                                                           _%$%hd233636233738%_
                                                           _%$%tl233637233741%_
                                                           _%$%e233638233744%_
                                                           _%$%hd233639233748%_
                                                           _%$%tl233640233751%_))))
                                                  (_%__kont233781233782%_))))
                                          (_%__kont233781233782%_)))))))
                             (_%generate1232694%_
                              (lambda (_%where233078%_
                                       _%hd233080%_
                                       _%fender233081%_
                                       _%body233082%_
                                       _%E233083%_)
                                (letrec ((_%recur233085%_
                                          (lambda (_%hd233088%_
                                                   _%tgt233090%_
                                                   _%K233091%_)
                                            (let* ((_%__stx233820233822%_
                                                    _%hd233088%_)
                                                   (_%$%g233094233106%_
                                                    (lambda ()
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx233820233822%_))))
                                              (let ((_%__kont233823233824%_
                                                     (lambda (_%$%g233096233415%_
                                                              _%$%g233097233417%_)
                                                       (let* ((_%$%g233428233436%_
                                                               (lambda (_%$%g233429233432%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%$%g233429233432%_)))
                      (_%$%g233427233617%_
                       (lambda (_%$%g233429233440%_)
                         (let* ((_%$%g233455233463%_
                                 (lambda (_%$%g233456233459%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g233456233459%_)))
                                (_%$%g233454233613%_
                                 (lambda (_%$%g233456233467%_)
                                   (let* ((_%$%g233483233491%_
                                           (lambda (_%$%g233484233487%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g233484233487%_)))
                                          (_%$%g233482233609%_
                                           (lambda (_%$%g233484233495%_)
                                             (let* ((_%$%g233511233519%_
                                                     (lambda (_%$%g233512233515%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g233512233515%_)))
                                                    (_%$%g233510233605%_
                                                     (lambda (_%$%g233512233523%_)
                                                       (let* ((_%$%g233539233547%_
                                                               (lambda (_%$%g233540233543%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%$%g233540233543%_)))
                      (_%$%g233538233601%_
                       (lambda (_%$%g233540233551%_)
                         (let* ((_%$%g233567233575%_
                                 (lambda (_%$%g233568233571%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g233568233571%_)))
                                (_%$%g233566233597%_
                                 (lambda (_%$%g233568233579%_)
                                   (cons (gx#datum->syntax '#f 'if)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'stx-pair?)
                                                     (cons _%$%g233429233440%_
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'let)
                                                           (cons (cons (cons _%$%g233456233467%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'syntax-e)
                                                 (cons _%$%g233429233440%_
                                                       '()))
                                           '()))
                               '())
                         (cons (cons (gx#datum->syntax '#f 'let)
                                     (cons (cons (cons _%$%g233484233495%_
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##car)
                           (cons _%$%g233456233467%_ '()))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons _%$%g233512233523%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  '##cdr)
                                 (cons _%$%g233456233467%_ '()))
                           '()))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%g233540233551%_ '())))
                               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g233568233579%_
                                                           '())))))))
                           (declare (not safe))
                           (_%$%g233566233597%_ _%E233083%_))))
                      (__tmp233871
                       (let ((__tmp233872
                              (let ()
                                (declare (not safe))
                                (_%recur233085%_
                                 _%$%g233096233415%_
                                 _%$%g233512233523%_
                                 _%K233091%_))))
                         (declare (not safe))
                         (_%recur233085%_
                          _%$%g233097233417%_
                          _%$%g233484233495%_
                          __tmp233872))))
                 (declare (not safe))
                 (_%$%g233538233601%_ __tmp233871))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp233873
                                                     (gx#genident 'tl)))
                                               (declare (not safe))
                                               (_%$%g233510233605%_
                                                __tmp233873))))
                                          (__tmp233874 (gx#genident 'hd)))
                                     (declare (not safe))
                                     (_%$%g233482233609%_ __tmp233874))))
                                (__tmp233875 (gx#genident 'e)))
                           (declare (not safe))
                           (_%$%g233454233613%_ __tmp233875)))))
                 (declare (not safe))
                 (_%$%g233427233617%_ _%tgt233090%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont233825233826%_
                                                     (lambda ()
                                                       (if (gx#identifier?
                                                            _%hd233088%_)
                                                           (if (gx#underscore?
                                                                _%hd233088%_)
                                                               _%K233091%_
                                                               (if (let ((__tmp233876
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g233120233122%_)
                                    (gx#bound-identifier=?
                                     _%$%g233120233122%_
                                     _%hd233088%_))))
                             (declare (not safe))
                             (find __tmp233876 _%kws232689%_))
                           (let* ((_%$%g233128233143%_
                                   (lambda (_%$%g233129233139%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g233129233139%_)))
                                  (_%$%g233127233196%_
                                   (lambda (_%$%g233129233147%_)
                                     (if (gx#stx-pair? _%$%g233129233147%_)
                                         (let ((_%$%e233132233150%_
                                                (gx#syntax-e
                                                 _%$%g233129233147%_)))
                                           (let ((_%$%hd233133233154%_
                                                  (##car _%$%e233132233150%_))
                                                 (_%$%tl233134233157%_
                                                  (##cdr _%$%e233132233150%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl233134233157%_)
                                                 (let ((_%$%e233135233160%_
                                                        (gx#syntax-e
                                                         _%$%tl233134233157%_)))
                                                   (let ((_%$%hd233136233164%_
                                                          (##car _%$%e233135233160%_))
                                                         (_%$%tl233137233167%_
                                                          (##cdr _%$%e233135233160%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl233137233167%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'if)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'and)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'identifier?)
                                               (cons _%$%hd233133233154%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'core-identifier=?)
                                                     (cons _%$%hd233133233154%_
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote)
                               (cons _%$%hd233136233164%_ '()))
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))
                             (cons _%K233091%_ (cons _%E233083%_ '()))))
                 (let ()
                   (declare (not safe))
                   (_%$%g233128233143%_ _%$%g233129233147%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g233128233143%_
                                                    _%$%g233129233147%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g233128233143%_
                                            _%$%g233129233147%_)))))
                                  (__tmp233877
                                   (list _%tgt233090%_ _%hd233088%_)))
                             (declare (not safe))
                             (_%$%g233127233196%_ __tmp233877))
                           (let* ((_%$%g233202233217%_
                                   (lambda (_%$%g233203233213%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g233203233213%_)))
                                  (_%$%g233201233262%_
                                   (lambda (_%$%g233203233221%_)
                                     (if (gx#stx-pair? _%$%g233203233221%_)
                                         (let ((_%$%e233206233224%_
                                                (gx#syntax-e
                                                 _%$%g233203233221%_)))
                                           (let ((_%$%hd233207233228%_
                                                  (##car _%$%e233206233224%_))
                                                 (_%$%tl233208233231%_
                                                  (##cdr _%$%e233206233224%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl233208233231%_)
                                                 (let ((_%$%e233209233234%_
                                                        (gx#syntax-e
                                                         _%$%tl233208233231%_)))
                                                   (let ((_%$%hd233210233238%_
                                                          (##car _%$%e233209233234%_))
                                                         (_%$%tl233211233241%_
                                                          (##cdr _%$%e233209233234%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl233211233241%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'let)
                                                               (cons (cons (cons _%$%hd233210233238%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         (cons _%$%hd233207233228%_ '()))
                                   '())
                             (cons _%K233091%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g233202233217%_ _%$%g233203233221%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g233202233217%_
                                                    _%$%g233203233221%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g233202233217%_
                                            _%$%g233203233221%_)))))
                                  (__tmp233878
                                   (list _%tgt233090%_ _%hd233088%_)))
                             (declare (not safe))
                             (_%$%g233201233262%_ __tmp233878))))
                   (if (gx#stx-null? _%hd233088%_)
                       (let* ((_%$%g233268233276%_
                               (lambda (_%$%g233269233272%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g233269233272%_)))
                              (_%$%g233267233295%_
                               (lambda (_%$%g233269233280%_)
                                 (cons (gx#datum->syntax '#f 'if)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'stx-null?)
                                                   (cons _%$%g233269233280%_
                                                         '()))
                                             (cons _%K233091%_
                                                   (cons _%E233083%_ '())))))))
                         (declare (not safe))
                         (_%$%g233267233295%_ _%tgt233090%_))
                       (if (gx#stx-datum? _%hd233088%_)
                           (let* ((_%$%g233301233320%_
                                   (lambda (_%$%g233302233316%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g233302233316%_)))
                                  (_%$%g233300233379%_
                                   (lambda (_%$%g233302233324%_)
                                     (if (gx#stx-pair? _%$%g233302233324%_)
                                         (let ((_%$%e233306233327%_
                                                (gx#syntax-e
                                                 _%$%g233302233324%_)))
                                           (let ((_%$%hd233307233331%_
                                                  (##car _%$%e233306233327%_))
                                                 (_%$%tl233308233334%_
                                                  (##cdr _%$%e233306233327%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl233308233334%_)
                                                 (let ((_%$%e233309233337%_
                                                        (gx#syntax-e
                                                         _%$%tl233308233334%_)))
                                                   (let ((_%$%hd233310233341%_
                                                          (##car _%$%e233309233337%_))
                                                         (_%$%tl233311233344%_
                                                          (##cdr _%$%e233309233337%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl233311233344%_)
                                                         (let ((_%$%e233312233347%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl233311233344%_)))
                   (let ((_%$%hd233313233351%_ (##car _%$%e233312233347%_))
                         (_%$%tl233314233354%_ (##cdr _%$%e233312233347%_)))
                     (if (gx#stx-null? _%$%tl233314233354%_)
                         (cons (gx#datum->syntax '#f 'if)
                               (cons (cons _%$%hd233313233351%_
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'stx-e)
                                                       (cons _%$%hd233307233331%_
                                                             '()))
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'quote)
                                                             (cons _%$%hd233310233341%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons _%K233091%_
                                           (cons _%E233083%_ '()))))
                         (let ()
                           (declare (not safe))
                           (_%$%g233301233320%_ _%$%g233302233324%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g233301233320%_ _%$%g233302233324%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g233301233320%_
                                                    _%$%g233302233324%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g233301233320%_
                                            _%$%g233302233324%_)))))
                                  (__tmp233879
                                   (list _%tgt233090%_
                                         _%hd233088%_
                                         (let ((_%e233383%_
                                                (gx#stx-e _%hd233088%_)))
                                           (if (or (keyword? _%e233383%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (immediate? _%e233383%_)))
                                               (gx#datum->syntax '#f 'eq?)
                                               (if (number? _%e233383%_)
                                                   (gx#datum->syntax '#f 'eqv?)
                                                   (gx#datum->syntax
                                                    '#f
                                                    'equal?)))))))
                             (declare (not safe))
                             (_%$%g233300233379%_ __tmp233879))
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid syntax-case head"
                            _%stx232535%_
                            _%where233078%_
                            _%hd233088%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (gx#stx-pair?
                                                     _%__stx233820233822%_)
                                                    (let ((_%$%e233098233405%_
                                                           (gx#syntax-e
                                                            _%__stx233820233822%_)))
                                                      (let ((_%$%tl233100233412%_
                                                             (##cdr _%$%e233098233405%_))
                                                            (_%$%hd233099233409%_
                                                             (##car _%$%e233098233405%_)))
                                                        (_%__kont233823233824%_
                                                         _%$%tl233100233412%_
                                                         _%$%hd233099233409%_)))
                                                    (_%__kont233825233826%_)))))))
                                  (let ((__tmp233880
                                         (cons (gx#datum->syntax '#f 'if)
                                               (cons _%fender233081%_
                                                     (cons _%body233082%_
                                                           (cons _%E233083%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (declare (not safe))
                                    (_%recur233085%_
                                     _%hd233080%_
                                     _%tgt232687%_
                                     __tmp233880)))))
                             (_%generate-clauses232695%_
                              (lambda (_%clauses232816%_)
                                (let _%lp232819%_ ((_%rest232822%_
                                                    _%clauses232816%_)
                                                   (_%E232824%_
                                                    (gx#genident 'E))
                                                   (_%r232825%_ '()))
                                  (let* ((_%__stx233856233858%_ _%rest232822%_)
                                         (_%$%g232828232840%_
                                          (lambda ()
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%__stx233856233858%_))))
                                    (let ((_%__kont233859233860%_
                                           (lambda (_%$%g232830232905%_
                                                    _%$%g232831232907%_)
                                             (let* ((_%__stx233836233838%_
                                                     _%$%g232831232907%_)
                                                    (_%$%g232919232930%_
                                                     (lambda ()
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%__stx233836233838%_))))
                                               (let ((_%__kont233839233840%_
                                                      (lambda (_%$%g232921233059%_)
                                                        (if (gx#stx-null?
                                                             _%$%g232830232905%_)
                                                            (if (and (gx#stx-list?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g232921233059%_)
                             (not (gx#stx-null? _%$%g232921233059%_)))
                        (cons (cons _%E232824%_
                                    (cons (gx#stx-wrap-source
                                           (cons (gx#datum->syntax '#f 'lambda)
                                                 (cons '()
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'begin)
                           _%$%g232921233059%_)
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gx#stx-source _%$%g232831232907%_))
                                          '()))
                              _%r232825%_)
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid else body"
                         _%stx232535%_
                         _%$%g232831232907%_))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; misplaced else"
                     _%stx232535%_
                     _%$%g232831232907%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont233841233842%_
                                                      (lambda ()
                                                        (let* ((_%$%g232941232949%_
                                                                (lambda (_%$%g232942232945%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g232942232945%_)))
                       (_%$%g232940233038%_
                        (lambda (_%$%g232942232953%_)
                          (let* ((_%$%g232972232980%_
                                  (lambda (_%$%g232973232976%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g232973232976%_)))
                                 (_%$%g232971233034%_
                                  (lambda (_%$%g232973232984%_)
                                    (let* ((_%$%g233000233008%_
                                            (lambda (_%$%g233001233004%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g233001233004%_)))
                                           (_%$%g232999233030%_
                                            (lambda (_%$%g233001233012%_)
                                              (let ((__tmp233881
                                                     (cons (cons _%E232824%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g233001233012%_ '()))
                   _%r232825%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%lp232819%_
                                                 _%$%g232830232905%_
                                                 _%$%g232942232953%_
                                                 __tmp233881))))
                                           (__tmp233882
                                            (gx#stx-wrap-source
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'lambda)
                                                   (cons '()
                                                         (cons _%$%g232973232984%_
                                                               '())))
                                             (gx#stx-source
                                              _%$%g232831232907%_))))
                                      (declare (not safe))
                                      (_%$%g232999233030%_ __tmp233882))))
                                 (__tmp233883
                                  (let ((__tmp233884
                                         (cons _%$%g232942232953%_ '())))
                                    (declare (not safe))
                                    (_%generate-clause232692%_
                                     _%$%g232831232907%_
                                     __tmp233884))))
                            (declare (not safe))
                            (_%$%g232971233034%_ __tmp233883))))
                       (__tmp233885 (gx#genident 'E)))
                  (declare (not safe))
                  (_%$%g232940233038%_ __tmp233885)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (gx#stx-pair?
                                                      _%__stx233836233838%_)
                                                     (let ((_%$%e232922233049%_
                                                            (gx#syntax-e
                                                             _%__stx233836233838%_)))
                                                       (let ((_%$%tl232924233056%_
                                                              (##cdr _%$%e232922233049%_))
                                                             (_%$%hd232923233053%_
                                                              (##car _%$%e232922233049%_)))
                                                         (if (gx#identifier?
                                                              _%$%hd232923233053%_)
                                                             (if (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          |gx[1]#_g233886_|
                          _%$%hd232923233053%_)
                         (_%__kont233839233840%_ _%$%tl232924233056%_)
                         (_%__kont233841233842%_))
                     (_%__kont233841233842%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont233841233842%_))))))
                                          (_%__kont233861233862%_
                                           (lambda ()
                                             (let* ((_%$%g232851232859%_
                                                     (lambda (_%$%g232852232855%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g232852232855%_)))
                                                    (_%$%g232850232884%_
                                                     (lambda (_%$%g232852232863%_)
                                                       (cons (cons _%E232824%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (gx#stx-wrap-source
                                  (cons (gx#datum->syntax '#f 'lambda)
                                        (cons '()
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'raise-syntax-error)
                                                          (cons '#f
                                                                (cons '"Bad syntax; invalid syntax-case clause"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g232852232863%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (gx#stx-source _%stx232535%_))
                                 '()))
                     _%r232825%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%$%g232850232884%_
                                                _%tgt232687%_)))))
                                      (if (gx#stx-pair? _%__stx233856233858%_)
                                          (let ((_%$%e232832232895%_
                                                 (gx#syntax-e
                                                  _%__stx233856233858%_)))
                                            (let ((_%$%tl232834232902%_
                                                   (##cdr _%$%e232832232895%_))
                                                  (_%$%hd232833232899%_
                                                   (##car _%$%e232832232895%_)))
                                              (_%__kont233859233860%_
                                               _%$%tl232834232902%_
                                               _%$%hd232833232899%_)))
                                          (_%__kont233861233862%_))))))))
                      (let* ((_%bind232697%_
                              (let ()
                                (declare (not safe))
                                (_%generate-clauses232695%_
                                 _%clauses232690%_)))
                             (_%$%g232700232717%_
                              (lambda (_%$%g232701232713%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g232701232713%_)))
                             (_%$%g232699232812%_
                              (lambda (_%$%g232701232721%_)
                                (if (gx#stx-pair/null? _%$%g232701232721%_)
                                    (let ((_g233887_
                                           (gx#syntax-split-splice
                                            _%$%g232701232721%_
                                            '0)))
                                      (begin
                                        (let ((_g233888_
                                               (if (##values? _g233887_)
                                                   (##values-length _g233887_)
                                                   1)))
                                          (if (not (##fx= _g233888_ 2))
                                              (error "Context expects 2 values"
                                                     _g233888_)))
                                        (let ((_%$%target232703232724%_
                                               (##values-ref _g233887_ 0))
                                              (_%$%tl232705232727%_
                                               (##values-ref _g233887_ 1)))
                                          (if (gx#stx-null?
                                               _%$%tl232705232727%_)
                                              (letrec ((_%$%loop232706232730%_
                                                        (lambda (_%$%hd232704232734%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%bind-try232710232737%_)
                  (if (gx#stx-pair? _%$%hd232704232734%_)
                      (let ((_%$%e232707232739%_
                             (gx#syntax-e _%$%hd232704232734%_)))
                        (let ((_%$%lp-hd232708232743%_
                               (##car _%$%e232707232739%_))
                              (_%$%lp-tl232709232746%_
                               (##cdr _%$%e232707232739%_)))
                          (let ((__tmp233889
                                 (cons _%$%lp-hd232708232743%_
                                       _%$%bind-try232710232737%_)))
                            (declare (not safe))
                            (_%$%loop232706232730%_
                             _%$%lp-tl232709232746%_
                             __tmp233889))))
                      (let* ((_%$%bind-try232711232749%_
                              (reverse _%$%bind-try232710232737%_))
                             (_%$%g232770232778%_
                              (lambda (_%$%g232771232774%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g232771232774%_)))
                             (_%$%g232769232808%_
                              (lambda (_%$%g232771232782%_)
                                (cons (gx#datum->syntax '#f 'let*)
                                      (cons (let ((__tmp233890
                                                   (lambda (_%$%g232799232802%_
                                                            _%$%g232800232805%_)
                                                     (cons _%$%g232799232802%_
                                                           _%$%g232800232805%_))))
                                              (declare (not safe))
                                              (foldr__0
                                               __tmp233890
                                               '()
                                               _%$%bind-try232711232749%_))
                                            (cons (cons _%$%g232771232782%_
                                                        '())
                                                  '())))))
                             (__tmp233891 (car (last _%bind232697%_))))
                        (declare (not safe))
                        (_%$%g232769232808%_ __tmp233891))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop232706232730%_
                                                   _%$%target232703232724%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g232700232717%_
                                                 _%$%g232701232721%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g232700232717%_
                                       _%$%g232701232721%_))))))
                        (declare (not safe))
                        (_%$%g232699232812%_ _%bind232697%_))))))
          (let* ((_%$%g232541232560%_
                  (lambda (_%$%g232542232556%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g232542232556%_)))
                 (_%$%g232540232683%_
                  (lambda (_%$%g232542232564%_)
                    (if (gx#stx-pair? _%$%g232542232564%_)
                        (let ((_%$%e232546232567%_
                               (gx#syntax-e _%$%g232542232564%_)))
                          (let ((_%$%hd232547232571%_
                                 (##car _%$%e232546232567%_))
                                (_%$%tl232548232574%_
                                 (##cdr _%$%e232546232567%_)))
                            (if (gx#stx-pair? _%$%tl232548232574%_)
                                (let ((_%$%e232549232577%_
                                       (gx#syntax-e _%$%tl232548232574%_)))
                                  (let ((_%$%hd232550232581%_
                                         (##car _%$%e232549232577%_))
                                        (_%$%tl232551232584%_
                                         (##cdr _%$%e232549232577%_)))
                                    (if (gx#stx-pair? _%$%tl232551232584%_)
                                        (let ((_%$%e232552232587%_
                                               (gx#syntax-e
                                                _%$%tl232551232584%_)))
                                          (let ((_%$%hd232553232591%_
                                                 (##car _%$%e232552232587%_))
                                                (_%$%tl232554232594%_
                                                 (##cdr _%$%e232552232587%_)))
                                            (if (and (gx#identifier-list?
                                                      _%$%hd232553232591%_)
                                                     (gx#stx-list?
                                                      _%$%tl232554232594%_))
                                                (let* ((_%$%g232618232626%_
                                                        (lambda (_%$%g232619232622%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g232619232622%_)))
                                                       (_%$%g232617232679%_
                                                        (lambda (_%$%g232619232630%_)
                                                          (let* ((_%$%g232645232653%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g232646232649%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g232646232649%_)))
                         (_%$%g232644232675%_
                          (lambda (_%$%g232646232657%_)
                            (cons (gx#datum->syntax '#f 'let)
                                  (cons (cons (cons _%$%g232619232630%_
                                                    (cons _%$%hd232550232581%_
                                                          '()))
                                              '())
                                        (cons _%$%g232646232657%_ '())))))
                         (__tmp233892
                          (let ((__tmp233893
                                 (gx#syntax->list _%$%hd232553232591%_)))
                            (declare (not safe))
                            (_%generate232538%_
                             _%$%g232619232630%_
                             __tmp233893
                             _%$%tl232554232594%_))))
                    (declare (not safe))
                    (_%$%g232644232675%_ __tmp233892))))
               (__tmp233894 (gx#genident 'e)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g232617232679%_
                                                   __tmp233894))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g232541232560%_
                                                   _%$%g232542232564%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g232541232560%_
                                           _%$%g232542232564%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g232541232560%_ _%$%g232542232564%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g232541232560%_ _%$%g232542232564%_))))))
            (declare (not safe))
            (_%$%g232540232683%_ _%stx232535%_)))))))
