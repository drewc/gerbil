(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g162840_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g162851_|
    (##structure
     gx#syntax-quote::t
     ':^
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g162858_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g162860_|
    (##structure
     gx#syntax-quote::t
     'unchecked-quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-signature|
      (lambda (_%stx123337%_)
        (let* ((_%__stx157355157357%_ _%stx123337%_)
               (_%$%g123342123427%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx157355157357%_))))
          (let ((_%__kont157358157359%_
                 (lambda (_%$%g123344123804%_
                          _%$%g123345123806%_
                          _%$%g123346123807%_)
                   (let* ((_%arm123833%_
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~Interface[1]#procedure-arm__0|
                              _%$%g123346123807%_
                              '#f)))
                          (_%premises123913%_
                           (filter-map
                            (lambda (_%formal123836%_)
                              (let* ((_%__stx157327157329%_
                                      (##structure-ref
                                       _%formal123836%_
                                       '4
                                       gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                       '#f))
                                     (_%$%g123840123854%_
                                      (lambda ()
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx157327157329%_))))
                                (let ((_%__kont157330157331%_
                                       (lambda (_%$%g123842123892%_)
                                         (cons (gx#core-quote-syntax
                                                (##structure-ref
                                                 _%formal123836%_
                                                 '1
                                                 gerbil/core/contract~TypeInfo#procedure-formal-info::t
                                                 '#f))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                                        _%stx123337%_
                                                        _%$%g123842123892%_))
                                                     '()))))
                                      (_%__kont157332157333%_ (lambda () '#f)))
                                  (if (gx#stx-pair? _%__stx157327157329%_)
                                      (let ((_%$%e123843123872%_
                                             (gx#syntax-e
                                              _%__stx157327157329%_)))
                                        (let ((_%$%tl123845123879%_
                                               (##cdr _%$%e123843123872%_))
                                              (_%$%hd123844123876%_
                                               (##car _%$%e123843123872%_)))
                                          (if (gx#identifier?
                                               _%$%hd123844123876%_)
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g162840_|
                                                   _%$%hd123844123876%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl123845123879%_)
                                                      (let ((_%$%e123846123882%_
                                                             (gx#syntax-e
                                                              _%$%tl123845123879%_)))
                                                        (let ((_%$%tl123848123889%_
                                                               (##cdr _%$%e123846123882%_))
                                                              (_%$%hd123847123886%_
                                                               (##car _%$%e123846123882%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl123848123889%_)
                                                              (_%__kont157330157331%_
                                                               _%$%hd123847123886%_)
                                                              (_%__kont157332157333%_))))
                                                      (_%__kont157332157333%_))
                                                  (_%__kont157332157333%_))
                                              (_%__kont157332157333%_))))
                                      (_%__kont157332157333%_)))))
                            (##structure-ref
                             _%arm123833%_
                             '1
                             gerbil/core/contract~TypeInfo#procedure-arm-info::t
                             '#f)))
                          (_%$%g123918123951%_
                           (lambda (_%$%g123919123947%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123919123947%_)))
                          (_%$%g123917124072%_
                           (lambda (_%$%g123919123955%_)
                             (if (gx#stx-pair? _%$%g123919123955%_)
                                 (let ((_%$%e123923123958%_
                                        (gx#syntax-e _%$%g123919123955%_)))
                                   (let ((_%$%hd123924123962%_
                                          (##car _%$%e123923123958%_))
                                         (_%$%tl123925123965%_
                                          (##cdr _%$%e123923123958%_)))
                                     (if (gx#stx-pair/null?
                                          _%$%hd123924123962%_)
                                         (let ((_g162841_
                                                (gx#syntax-split-splice
                                                 _%$%hd123924123962%_
                                                 '0)))
                                           (begin
                                             (let ((_g162842_
                                                    (if (##values? _g162841_)
                                                        (##values-length
                                                         _g162841_)
                                                        1)))
                                               (if (not (##fx= _g162842_ 2))
                                                   (error "Context expects 2 values"
                                                          _g162842_)))
                                             (let ((_%$%target123926123968%_
                                                    (##values-ref _g162841_ 0))
                                                   (_%$%tl123928123971%_
                                                    (##values-ref
                                                     _g162841_
                                                     1)))
                                               (if (gx#stx-null?
                                                    _%$%tl123928123971%_)
                                                   (letrec ((_%$%loop123929123974%_
                                                             (lambda (_%$%hd123927123978%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%type123933123981%_
                              _%$%arg123934123982%_)
                       (if (gx#stx-pair? _%$%hd123927123978%_)
                           (let ((_%$%e123930123984%_
                                  (gx#syntax-e _%$%hd123927123978%_)))
                             (let ((_%$%lp-hd123931123988%_
                                    (##car _%$%e123930123984%_))
                                   (_%$%lp-tl123932123991%_
                                    (##cdr _%$%e123930123984%_)))
                               (if (gx#stx-pair? _%$%lp-hd123931123988%_)
                                   (let ((_%$%e123937123994%_
                                          (gx#syntax-e
                                           _%$%lp-hd123931123988%_)))
                                     (let ((_%$%hd123938123998%_
                                            (##car _%$%e123937123994%_))
                                           (_%$%tl123939124001%_
                                            (##cdr _%$%e123937123994%_)))
                                       (if (gx#stx-pair? _%$%tl123939124001%_)
                                           (let ((_%$%e123940124004%_
                                                  (gx#syntax-e
                                                   _%$%tl123939124001%_)))
                                             (let ((_%$%hd123941124008%_
                                                    (##car _%$%e123940124004%_))
                                                   (_%$%tl123942124011%_
                                                    (##cdr _%$%e123940124004%_)))
                                               (if (gx#stx-null?
                                                    _%$%tl123942124011%_)
                                                   (let ((__tmp162844
                                                          (cons _%$%hd123941124008%_
                                                                _%$%type123933123981%_))
                                                         (__tmp162843
                                                          (cons _%$%hd123938123998%_
                                                                _%$%arg123934123982%_)))
                                                     (declare (not safe))
                                                     (_%$%loop123929123974%_
                                                      _%$%lp-tl123932123991%_
                                                      __tmp162844
                                                      __tmp162843))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g123918123951%_
                                                      _%$%g123919123955%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g123918123951%_
                                              _%$%g123919123955%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g123918123951%_
                                      _%$%g123919123955%_)))))
                           (let ((_%$%type123935124014%_
                                  (reverse _%$%type123933123981%_))
                                 (_%$%arg123936124016%_
                                  (reverse _%$%arg123934123982%_)))
                             (if (gx#stx-pair? _%$%tl123925123965%_)
                                 (let ((_%$%e123943124018%_
                                        (gx#syntax-e _%$%tl123925123965%_)))
                                   (let ((_%$%hd123944124022%_
                                          (##car _%$%e123943124018%_))
                                         (_%$%tl123945124025%_
                                          (##cdr _%$%e123943124018%_)))
                                     (if (gx#stx-null? _%$%tl123945124025%_)
                                         (cons (gx#datum->syntax
                                                '#f
                                                'with-formal-bindings)
                                               (cons _%$%g123346123807%_
                                                     (cons '#t
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'begin-annotation)
                               (cons (cons (gx#datum->syntax '#f '@soft-return)
                                           (cons _%$%hd123944124022%_
                                                 (begin
                                                   (gx#syntax-check-splice-targets
                                                    _%$%type123935124014%_
                                                    _%$%arg123936124016%_)
                                                   (foldr (lambda (_%$%g124052124058%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g124053124061%_
                           _%$%g124054124063%_)
                    (cons (cons _%$%g124053124061%_
                                (cons _%$%g124052124058%_ '()))
                          _%$%g124054124063%_))
                  '()
                  _%$%type123935124014%_
                  _%$%arg123936124016%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons (cons (gx#datum->syntax '#f 'let)
                                                 (cons '()
                                                       (foldr (lambda (_%$%g124055124066%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g124056124069%_)
                        (cons _%$%g124055124066%_ _%$%g124056124069%_))
                      '()
                      _%$%g123344123804%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '())))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g123918123951%_
                                            _%$%g123919123955%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g123918123951%_
                                    _%$%g123919123955%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%loop123929123974%_
                                                        _%$%target123926123968%_
                                                        '()
                                                        '())))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g123918123951%_
                                                      _%$%g123919123955%_))))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g123918123951%_
                                            _%$%g123919123955%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g123918123951%_
                                    _%$%g123919123955%_)))))
                          (__tmp162845
                           (list _%premises123913%_
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                    _%stx123337%_
                                    _%$%g123345123806%_)))))
                     (declare (not safe))
                     (_%$%g123917124072%_ __tmp162845))))
                (_%__kont157362157363%_
                 (lambda (_%$%g123374123646%_ _%$%g123375123648%_)
                   (let* ((_%$%g123670123678%_
                           (lambda (_%$%g123671123674%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123671123674%_)))
                          (_%$%g123669123705%_
                           (lambda (_%$%g123671123682%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax '#f '@return)
                                               (cons _%$%g123671123682%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'return-contract)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'let)
                         (cons '()
                               (foldr (lambda (_%$%g123696123699%_
                                               _%$%g123697123702%_)
                                        (cons _%$%g123696123699%_
                                              _%$%g123697123702%_))
                                      '()
                                      _%$%g123374123646%_)))
                   (cons _%$%g123375123648%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp162846
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                              _%stx123337%_
                              _%$%g123375123648%_))))
                     (declare (not safe))
                     (_%$%g123669123705%_ __tmp162846))))
                (_%__kont157366157367%_
                 (lambda (_%$%g123398123502%_
                          _%$%g123399123504%_
                          _%$%g123400123505%_)
                   (let* ((_%$%g123528123536%_
                           (lambda (_%$%g123529123532%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123529123532%_)))
                          (_%$%g123527123563%_
                           (lambda (_%$%g123529123540%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax '#f '@return)
                                               (cons _%$%g123529123540%_ '()))
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'with-formal-bindings)
                                                     (cons _%$%g123400123505%_
                                                           (cons '#t
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons (gx#datum->syntax '#f 'return-contract)
                                     (cons (cons (gx#datum->syntax '#f 'let)
                                                 (cons '()
                                                       (foldr (lambda (_%$%g123554123557%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g123555123560%_)
                        (cons _%$%g123554123557%_ _%$%g123555123560%_))
                      '()
                      _%$%g123398123502%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%g123399123504%_ '())))
                               '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp162847
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                              _%stx123337%_
                              _%$%g123399123504%_))))
                     (declare (not safe))
                     (_%$%g123527123563%_ __tmp162847)))))
            (let* ((_%__match157496157497%_
                    (lambda (_%$%e123401123434%_
                             _%$%hd123402123438%_
                             _%$%tl123403123441%_
                             _%$%e123404123444%_
                             _%$%hd123405123448%_
                             _%$%tl123406123451%_
                             _%$%e123407123454%_
                             _%$%hd123408123458%_
                             _%$%tl123409123461%_
                             _%$%e123410123464%_
                             _%$%hd123411123468%_
                             _%$%tl123412123471%_
                             _%__splice157368157369%_
                             _%$%target123413123474%_
                             _%$%tl123415123477%_)
                      (letrec ((_%$%loop123416123480%_
                                (lambda (_%$%hd123414123484%_
                                         _%$%body123420123487%_)
                                  (if (gx#stx-pair? _%$%hd123414123484%_)
                                      (let ((_%$%e123417123489%_
                                             (gx#syntax-e
                                              _%$%hd123414123484%_)))
                                        (let ((_%$%lp-tl123419123496%_
                                               (##cdr _%$%e123417123489%_))
                                              (_%$%lp-hd123418123493%_
                                               (##car _%$%e123417123489%_)))
                                          (let ((__tmp162848
                                                 (cons _%$%lp-hd123418123493%_
                                                       _%$%body123420123487%_)))
                                            (declare (not safe))
                                            (_%$%loop123416123480%_
                                             _%$%lp-tl123419123496%_
                                             __tmp162848))))
                                      (let ((_%$%body123421123499%_
                                             (reverse _%$%body123420123487%_)))
                                        (_%__kont157366157367%_
                                         _%$%body123421123499%_
                                         _%$%hd123411123468%_
                                         _%$%hd123408123458%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123416123480%_
                           _%$%target123413123474%_
                           '())))))
                   (_%__match157480157481%_
                    (lambda (_%$%e123401123434%_
                             _%$%hd123402123438%_
                             _%$%tl123403123441%_
                             _%$%e123404123444%_
                             _%$%hd123405123448%_
                             _%$%tl123406123451%_
                             _%$%e123407123454%_
                             _%$%hd123408123458%_
                             _%$%tl123409123461%_)
                      (if (gx#stx-pair? _%$%tl123409123461%_)
                          (let ((_%$%e123410123464%_
                                 (gx#syntax-e _%$%tl123409123461%_)))
                            (let ((_%$%tl123412123471%_
                                   (##cdr _%$%e123410123464%_))
                                  (_%$%hd123411123468%_
                                   (##car _%$%e123410123464%_)))
                              (if (gx#stx-null? _%$%tl123412123471%_)
                                  (if (gx#stx-pair/null? _%$%tl123406123451%_)
                                      (let ((_%__splice157368157369%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl123406123451%_
                                              '0)))
                                        (let ((_%$%tl123415123477%_
                                               (##vector-ref
                                                _%__splice157368157369%_
                                                '1))
                                              (_%$%target123413123474%_
                                               (##vector-ref
                                                _%__splice157368157369%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl123415123477%_)
                                              (_%__match157496157497%_
                                               _%$%e123401123434%_
                                               _%$%hd123402123438%_
                                               _%$%tl123403123441%_
                                               _%$%e123404123444%_
                                               _%$%hd123405123448%_
                                               _%$%tl123406123451%_
                                               _%$%e123407123454%_
                                               _%$%hd123408123458%_
                                               _%$%tl123409123461%_
                                               _%$%e123410123464%_
                                               _%$%hd123411123468%_
                                               _%$%tl123412123471%_
                                               _%__splice157368157369%_
                                               _%$%target123413123474%_
                                               _%$%tl123415123477%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g123342123427%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g123342123427%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g123342123427%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g123342123427%_)))))
                   (_%__match157462157463%_
                    (lambda (_%$%e123376123574%_
                             _%$%hd123377123578%_
                             _%$%tl123378123581%_
                             _%$%e123379123584%_
                             _%$%hd123380123588%_
                             _%$%tl123381123591%_
                             _%$%e123382123594%_
                             _%$%hd123383123598%_
                             _%$%tl123384123601%_
                             _%$%e123385123604%_
                             _%$%e123386123608%_
                             _%$%hd123387123612%_
                             _%$%tl123388123615%_
                             _%__splice157364157365%_
                             _%$%target123389123618%_
                             _%$%tl123391123621%_)
                      (letrec ((_%$%loop123392123624%_
                                (lambda (_%$%hd123390123628%_
                                         _%$%body123396123631%_)
                                  (if (gx#stx-pair? _%$%hd123390123628%_)
                                      (let ((_%$%e123393123633%_
                                             (gx#syntax-e
                                              _%$%hd123390123628%_)))
                                        (let ((_%$%lp-tl123395123640%_
                                               (##cdr _%$%e123393123633%_))
                                              (_%$%lp-hd123394123637%_
                                               (##car _%$%e123393123633%_)))
                                          (let ((__tmp162849
                                                 (cons _%$%lp-hd123394123637%_
                                                       _%$%body123396123631%_)))
                                            (declare (not safe))
                                            (_%$%loop123392123624%_
                                             _%$%lp-tl123395123640%_
                                             __tmp162849))))
                                      (let ((_%$%body123397123643%_
                                             (reverse _%$%body123396123631%_)))
                                        (_%__kont157362157363%_
                                         _%$%body123397123643%_
                                         _%$%hd123387123612%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123392123624%_
                           _%$%target123389123618%_
                           '())))))
                   (_%__match157440157441%_
                    (lambda (_%$%e123376123574%_
                             _%$%hd123377123578%_
                             _%$%tl123378123581%_
                             _%$%e123379123584%_
                             _%$%hd123380123588%_
                             _%$%tl123381123591%_
                             _%$%e123382123594%_
                             _%$%hd123383123598%_
                             _%$%tl123384123601%_)
                      (if (gx#stx-datum? _%$%hd123383123598%_)
                          (let ((_%$%e123385123604%_
                                 (gx#stx-e _%$%hd123383123598%_)))
                            (if (equal? _%$%e123385123604%_ '#f)
                                (if (gx#stx-pair? _%$%tl123384123601%_)
                                    (let ((_%$%e123386123608%_
                                           (gx#syntax-e _%$%tl123384123601%_)))
                                      (let ((_%$%tl123388123615%_
                                             (##cdr _%$%e123386123608%_))
                                            (_%$%hd123387123612%_
                                             (##car _%$%e123386123608%_)))
                                        (if (gx#stx-null? _%$%tl123388123615%_)
                                            (if (gx#stx-pair/null?
                                                 _%$%tl123381123591%_)
                                                (let ((_%__splice157364157365%_
                                                       (gx#syntax-split-splice->vector
                                                        _%$%tl123381123591%_
                                                        '0)))
                                                  (let ((_%$%tl123391123621%_
                                                         (##vector-ref
                                                          _%__splice157364157365%_
                                                          '1))
                                                        (_%$%target123389123618%_
                                                         (##vector-ref
                                                          _%__splice157364157365%_
                                                          '0)))
                                                    (if (gx#stx-null?
                                                         _%$%tl123391123621%_)
                                                        (_%__match157462157463%_
                                                         _%$%e123376123574%_
                                                         _%$%hd123377123578%_
                                                         _%$%tl123378123581%_
                                                         _%$%e123379123584%_
                                                         _%$%hd123380123588%_
                                                         _%$%tl123381123591%_
                                                         _%$%e123382123594%_
                                                         _%$%hd123383123598%_
                                                         _%$%tl123384123601%_
                                                         _%$%e123385123604%_
                                                         _%$%e123386123608%_
                                                         _%$%hd123387123612%_
                                                         _%$%tl123388123615%_
                                                         _%__splice157364157365%_
                                                         _%$%target123389123618%_
                                                         _%$%tl123391123621%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g123342123427%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g123342123427%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g123342123427%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g123342123427%_)))
                                (_%__match157480157481%_
                                 _%$%e123376123574%_
                                 _%$%hd123377123578%_
                                 _%$%tl123378123581%_
                                 _%$%e123379123584%_
                                 _%$%hd123380123588%_
                                 _%$%tl123381123591%_
                                 _%$%e123382123594%_
                                 _%$%hd123383123598%_
                                 _%$%tl123384123601%_)))
                          (_%__match157480157481%_
                           _%$%e123376123574%_
                           _%$%hd123377123578%_
                           _%$%tl123378123581%_
                           _%$%e123379123584%_
                           _%$%hd123380123588%_
                           _%$%tl123381123591%_
                           _%$%e123382123594%_
                           _%$%hd123383123598%_
                           _%$%tl123384123601%_))))
                   (_%__match157422157423%_
                    (lambda (_%$%e123347123716%_
                             _%$%hd123348123720%_
                             _%$%tl123349123723%_
                             _%$%e123350123726%_
                             _%$%hd123351123730%_
                             _%$%tl123352123733%_
                             _%$%e123353123736%_
                             _%$%hd123354123740%_
                             _%$%tl123355123743%_
                             _%$%e123356123746%_
                             _%$%hd123357123750%_
                             _%$%tl123358123753%_
                             _%$%e123359123756%_
                             _%$%hd123360123760%_
                             _%$%tl123361123763%_
                             _%$%e123362123766%_
                             _%$%hd123363123770%_
                             _%$%tl123364123773%_
                             _%__splice157360157361%_
                             _%$%target123365123776%_
                             _%$%tl123367123779%_)
                      (letrec ((_%$%loop123368123782%_
                                (lambda (_%$%hd123366123786%_
                                         _%$%body123372123789%_)
                                  (if (gx#stx-pair? _%$%hd123366123786%_)
                                      (let ((_%$%e123369123791%_
                                             (gx#syntax-e
                                              _%$%hd123366123786%_)))
                                        (let ((_%$%lp-tl123371123798%_
                                               (##cdr _%$%e123369123791%_))
                                              (_%$%lp-hd123370123795%_
                                               (##car _%$%e123369123791%_)))
                                          (let ((__tmp162850
                                                 (cons _%$%lp-hd123370123795%_
                                                       _%$%body123372123789%_)))
                                            (declare (not safe))
                                            (_%$%loop123368123782%_
                                             _%$%lp-tl123371123798%_
                                             __tmp162850))))
                                      (let ((_%$%body123373123801%_
                                             (reverse _%$%body123372123789%_)))
                                        (_%__kont157358157359%_
                                         _%$%body123373123801%_
                                         _%$%hd123363123770%_
                                         _%$%hd123354123740%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop123368123782%_
                           _%$%target123365123776%_
                           '()))))))
              (if (gx#stx-pair? _%__stx157355157357%_)
                  (let ((_%$%e123347123716%_
                         (gx#syntax-e _%__stx157355157357%_)))
                    (let ((_%$%tl123349123723%_ (##cdr _%$%e123347123716%_))
                          (_%$%hd123348123720%_ (##car _%$%e123347123716%_)))
                      (if (gx#stx-pair? _%$%tl123349123723%_)
                          (let ((_%$%e123350123726%_
                                 (gx#syntax-e _%$%tl123349123723%_)))
                            (let ((_%$%tl123352123733%_
                                   (##cdr _%$%e123350123726%_))
                                  (_%$%hd123351123730%_
                                   (##car _%$%e123350123726%_)))
                              (if (gx#stx-pair? _%$%hd123351123730%_)
                                  (let ((_%$%e123353123736%_
                                         (gx#syntax-e _%$%hd123351123730%_)))
                                    (let ((_%$%tl123355123743%_
                                           (##cdr _%$%e123353123736%_))
                                          (_%$%hd123354123740%_
                                           (##car _%$%e123353123736%_)))
                                      (if (gx#stx-pair? _%$%tl123355123743%_)
                                          (let ((_%$%e123356123746%_
                                                 (gx#syntax-e
                                                  _%$%tl123355123743%_)))
                                            (let ((_%$%tl123358123753%_
                                                   (##cdr _%$%e123356123746%_))
                                                  (_%$%hd123357123750%_
                                                   (##car _%$%e123356123746%_)))
                                              (if (gx#stx-pair?
                                                   _%$%hd123357123750%_)
                                                  (let ((_%$%e123359123756%_
                                                         (gx#syntax-e
                                                          _%$%hd123357123750%_)))
                                                    (let ((_%$%tl123361123763%_
                                                           (##cdr _%$%e123359123756%_))
                                                          (_%$%hd123360123760%_
                                                           (##car _%$%e123359123756%_)))
                                                      (if (gx#identifier?
                                                           _%$%hd123360123760%_)
                                                          (if (gx#free-identifier=?
                                                               |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g162851_|
                                                               _%$%hd123360123760%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%tl123361123763%_)
                          (let ((_%$%e123362123766%_
                                 (gx#syntax-e _%$%tl123361123763%_)))
                            (let ((_%$%tl123364123773%_
                                   (##cdr _%$%e123362123766%_))
                                  (_%$%hd123363123770%_
                                   (##car _%$%e123362123766%_)))
                              (if (gx#stx-null? _%$%tl123364123773%_)
                                  (if (gx#stx-null? _%$%tl123358123753%_)
                                      (if (gx#stx-pair/null?
                                           _%$%tl123352123733%_)
                                          (let ((_%__splice157360157361%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%tl123352123733%_
                                                  '0)))
                                            (let ((_%$%tl123367123779%_
                                                   (##vector-ref
                                                    _%__splice157360157361%_
                                                    '1))
                                                  (_%$%target123365123776%_
                                                   (##vector-ref
                                                    _%__splice157360157361%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl123367123779%_)
                                                  (_%__match157422157423%_
                                                   _%$%e123347123716%_
                                                   _%$%hd123348123720%_
                                                   _%$%tl123349123723%_
                                                   _%$%e123350123726%_
                                                   _%$%hd123351123730%_
                                                   _%$%tl123352123733%_
                                                   _%$%e123353123736%_
                                                   _%$%hd123354123740%_
                                                   _%$%tl123355123743%_
                                                   _%$%e123356123746%_
                                                   _%$%hd123357123750%_
                                                   _%$%tl123358123753%_
                                                   _%$%e123359123756%_
                                                   _%$%hd123360123760%_
                                                   _%$%tl123361123763%_
                                                   _%$%e123362123766%_
                                                   _%$%hd123363123770%_
                                                   _%$%tl123364123773%_
                                                   _%__splice157360157361%_
                                                   _%$%target123365123776%_
                                                   _%$%tl123367123779%_)
                                                  (_%__match157440157441%_
                                                   _%$%e123347123716%_
                                                   _%$%hd123348123720%_
                                                   _%$%tl123349123723%_
                                                   _%$%e123350123726%_
                                                   _%$%hd123351123730%_
                                                   _%$%tl123352123733%_
                                                   _%$%e123353123736%_
                                                   _%$%hd123354123740%_
                                                   _%$%tl123355123743%_))))
                                          (_%__match157440157441%_
                                           _%$%e123347123716%_
                                           _%$%hd123348123720%_
                                           _%$%tl123349123723%_
                                           _%$%e123350123726%_
                                           _%$%hd123351123730%_
                                           _%$%tl123352123733%_
                                           _%$%e123353123736%_
                                           _%$%hd123354123740%_
                                           _%$%tl123355123743%_))
                                      (_%__match157440157441%_
                                       _%$%e123347123716%_
                                       _%$%hd123348123720%_
                                       _%$%tl123349123723%_
                                       _%$%e123350123726%_
                                       _%$%hd123351123730%_
                                       _%$%tl123352123733%_
                                       _%$%e123353123736%_
                                       _%$%hd123354123740%_
                                       _%$%tl123355123743%_))
                                  (_%__match157440157441%_
                                   _%$%e123347123716%_
                                   _%$%hd123348123720%_
                                   _%$%tl123349123723%_
                                   _%$%e123350123726%_
                                   _%$%hd123351123730%_
                                   _%$%tl123352123733%_
                                   _%$%e123353123736%_
                                   _%$%hd123354123740%_
                                   _%$%tl123355123743%_))))
                          (_%__match157440157441%_
                           _%$%e123347123716%_
                           _%$%hd123348123720%_
                           _%$%tl123349123723%_
                           _%$%e123350123726%_
                           _%$%hd123351123730%_
                           _%$%tl123352123733%_
                           _%$%e123353123736%_
                           _%$%hd123354123740%_
                           _%$%tl123355123743%_))
                      (_%__match157440157441%_
                       _%$%e123347123716%_
                       _%$%hd123348123720%_
                       _%$%tl123349123723%_
                       _%$%e123350123726%_
                       _%$%hd123351123730%_
                       _%$%tl123352123733%_
                       _%$%e123353123736%_
                       _%$%hd123354123740%_
                       _%$%tl123355123743%_))
                  (_%__match157440157441%_
                   _%$%e123347123716%_
                   _%$%hd123348123720%_
                   _%$%tl123349123723%_
                   _%$%e123350123726%_
                   _%$%hd123351123730%_
                   _%$%tl123352123733%_
                   _%$%e123353123736%_
                   _%$%hd123354123740%_
                   _%$%tl123355123743%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match157440157441%_
                                                   _%$%e123347123716%_
                                                   _%$%hd123348123720%_
                                                   _%$%tl123349123723%_
                                                   _%$%e123350123726%_
                                                   _%$%hd123351123730%_
                                                   _%$%tl123352123733%_
                                                   _%$%e123353123736%_
                                                   _%$%hd123354123740%_
                                                   _%$%tl123355123743%_))))
                                          (_%__match157440157441%_
                                           _%$%e123347123716%_
                                           _%$%hd123348123720%_
                                           _%$%tl123349123723%_
                                           _%$%e123350123726%_
                                           _%$%hd123351123730%_
                                           _%$%tl123352123733%_
                                           _%$%e123353123736%_
                                           _%$%hd123354123740%_
                                           _%$%tl123355123743%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g123342123427%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g123342123427%_)))))
                  (let () (declare (not safe)) (_%$%g123342123427%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-quantified-call-contract|
      (lambda (_%stx123193%_)
        (let* ((_%$%g123196123214%_
                (lambda (_%$%g123197123210%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g123197123210%_)))
               (_%$%g123195123333%_
                (lambda (_%$%g123197123218%_)
                  (if (gx#stx-pair? _%$%g123197123218%_)
                      (let ((_%$%e123200123221%_
                             (gx#syntax-e _%$%g123197123218%_)))
                        (let ((_%$%hd123201123225%_
                               (##car _%$%e123200123221%_))
                              (_%$%tl123202123228%_
                               (##cdr _%$%e123200123221%_)))
                          (if (gx#stx-pair? _%$%tl123202123228%_)
                              (let ((_%$%e123203123231%_
                                     (gx#syntax-e _%$%tl123202123228%_)))
                                (let ((_%$%hd123204123235%_
                                       (##car _%$%e123203123231%_))
                                      (_%$%tl123205123238%_
                                       (##cdr _%$%e123203123231%_)))
                                  (if (gx#stx-pair? _%$%tl123205123238%_)
                                      (let ((_%$%e123206123241%_
                                             (gx#syntax-e
                                              _%$%tl123205123238%_)))
                                        (let ((_%$%hd123207123245%_
                                               (##car _%$%e123206123241%_))
                                              (_%$%tl123208123248%_
                                               (##cdr _%$%e123206123241%_)))
                                          (if (gx#stx-null?
                                               _%$%tl123208123248%_)
                                              (let* ((_%$%g123269123284%_
                                                      (lambda (_%$%g123270123280%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g123270123280%_)))
                                                     (_%$%g123268123329%_
                                                      (lambda (_%$%g123270123288%_)
                                                        (if (gx#stx-pair?
                                                             _%$%g123270123288%_)
                                                            (let ((_%$%e123273123291%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%g123270123288%_)))
                      (let ((_%$%hd123274123295%_ (##car _%$%e123273123291%_))
                            (_%$%tl123275123298%_ (##cdr _%$%e123273123291%_)))
                        (if (gx#stx-pair? _%$%tl123275123298%_)
                            (let ((_%$%e123276123301%_
                                   (gx#syntax-e _%$%tl123275123298%_)))
                              (let ((_%$%hd123277123305%_
                                     (##car _%$%e123276123301%_))
                                    (_%$%tl123278123308%_
                                     (##cdr _%$%e123276123301%_)))
                                (if (gx#stx-null? _%$%tl123278123308%_)
                                    (cons (gx#datum->syntax '#f 'using)
                                          (cons _%$%hd123274123295%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'with-template-inputs)
                                                            (cons _%$%hd123277123305%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd123207123245%_ '())))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g123269123284%_
                                       _%$%g123270123288%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g123269123284%_ _%$%g123270123288%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g123269123284%_ _%$%g123270123288%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp162852
                                                      (list (let ()
                                                              (declare
                                                                (not safe))
                                                              (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                                               _%stx123193%_
                                                               _%$%hd123204123235%_
                                                               '#t
                                                               'dispatch))
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (|gerbil/core/contract~Interface[1]#template-input-relations|
                                                               _%$%hd123204123235%_)))))
                                                (declare (not safe))
                                                (_%$%g123268123329%_
                                                 __tmp162852))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g123196123214%_
                                                 _%$%g123197123218%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g123196123214%_
                                         _%$%g123197123218%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g123196123214%_ _%$%g123197123218%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g123196123214%_ _%$%g123197123218%_))))))
          (declare (not safe))
          (_%$%g123195123333%_ _%stx123193%_))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-contract|
      (lambda (_%stx122690%_)
        (let* ((_%__stx157499157501%_ _%stx122690%_)
               (_%$%g122695122759%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx157499157501%_))))
          (let ((_%__kont157502157503%_
                 (lambda (_%$%g122697123096%_ _%$%g122698123098%_)
                   (let* ((_%$%g123117123132%_
                           (lambda (_%$%g123118123128%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g123118123128%_)))
                          (_%$%g123116123185%_
                           (lambda (_%$%g123118123136%_)
                             (if (gx#stx-pair? _%$%g123118123136%_)
                                 (let ((_%$%e123121123139%_
                                        (gx#syntax-e _%$%g123118123136%_)))
                                   (let ((_%$%hd123122123143%_
                                          (##car _%$%e123121123139%_))
                                         (_%$%tl123123123146%_
                                          (##cdr _%$%e123121123139%_)))
                                     (if (gx#stx-pair? _%$%tl123123123146%_)
                                         (let ((_%$%e123124123149%_
                                                (gx#syntax-e
                                                 _%$%tl123123123146%_)))
                                           (let ((_%$%hd123125123153%_
                                                  (##car _%$%e123124123149%_))
                                                 (_%$%tl123126123156%_
                                                  (##cdr _%$%e123124123149%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl123126123156%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'using)
                                                       (cons _%$%hd123122123143%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'with-formal-bindings)
                                 (cons _%$%g122698123098%_
                                       (cons 'quantified:
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          'assume-template-inputs)
                                                         (cons _%$%hd123125123153%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'let)
                                   (cons '()
                                         (foldr (lambda (_%$%g123176123179%_
                                                         _%$%g123177123182%_)
                                                  (cons _%$%g123176123179%_
                                                        _%$%g123177123182%_))
                                                '()
                                                _%$%g122697123096%_)))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()))))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g123117123132%_
                                                    _%$%g123118123136%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g123117123132%_
                                            _%$%g123118123136%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g123117123132%_
                                    _%$%g123118123136%_)))))
                          (__tmp162853
                           (list (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                    _%stx122690%_
                                    _%$%g122698123098%_
                                    '#f
                                    'unchecked))
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#template-input-relations|
                                    _%$%g122698123098%_)))))
                     (declare (not safe))
                     (_%$%g123116123185%_ __tmp162853))))
                (_%__kont157506157507%_
                 (lambda (_%$%g122717122938%_ _%$%g122718122940%_)
                   (let* ((_%$%g122959122974%_
                           (lambda (_%$%g122960122970%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g122960122970%_)))
                          (_%$%g122958123027%_
                           (lambda (_%$%g122960122978%_)
                             (if (gx#stx-pair? _%$%g122960122978%_)
                                 (let ((_%$%e122963122981%_
                                        (gx#syntax-e _%$%g122960122978%_)))
                                   (let ((_%$%hd122964122985%_
                                          (##car _%$%e122963122981%_))
                                         (_%$%tl122965122988%_
                                          (##cdr _%$%e122963122981%_)))
                                     (if (gx#stx-pair? _%$%tl122965122988%_)
                                         (let ((_%$%e122966122991%_
                                                (gx#syntax-e
                                                 _%$%tl122965122988%_)))
                                           (let ((_%$%hd122967122995%_
                                                  (##car _%$%e122966122991%_))
                                                 (_%$%tl122968122998%_
                                                  (##cdr _%$%e122966122991%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl122968122998%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'using)
                                                       (cons _%$%hd122964122985%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'with-template-inputs)
                                 (cons _%$%hd122967122995%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'with-formal-bindings)
                                                   (cons _%$%g122718122940%_
                                                         (cons 'quantified:
                                                               (foldr (lambda (_%$%g123018123021%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       _%$%g123019123024%_)
                                (cons _%$%g123018123021%_ _%$%g123019123024%_))
                              '()
                              _%$%g122717122938%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g122959122974%_
                                                    _%$%g122960122978%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g122959122974%_
                                            _%$%g122960122978%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g122959122974%_
                                    _%$%g122960122978%_)))))
                          (__tmp162854
                           (list (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#make-procedure-contract__1|
                                    _%stx122690%_
                                    _%$%g122718122940%_
                                    '#t
                                    '#t))
                                 (let ()
                                   (declare (not safe))
                                   (|gerbil/core/contract~Interface[1]#template-input-relations|
                                    _%$%g122718122940%_)))))
                     (declare (not safe))
                     (_%$%g122958123027%_ __tmp162854))))
                (_%__kont157510157511%_
                 (lambda (_%$%g122737122814%_ _%$%g122738122816%_)
                   (let* ((_%$%g122834122842%_
                           (lambda (_%$%g122835122838%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g122835122838%_)))
                          (_%$%g122833122869%_
                           (lambda (_%$%g122835122846%_)
                             (cons (gx#datum->syntax '#f 'using)
                                   (cons _%$%g122835122846%_
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'with-formal-bindings)
                                                     (cons _%$%g122738122816%_
                                                           (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g122860122863%_
                                         _%$%g122861122866%_)
                                  (cons _%$%g122860122863%_
                                        _%$%g122861122866%_))
                                '()
                                _%$%g122737122814%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp162855
                           (let ()
                             (declare (not safe))
                             (|gerbil/core/contract~Interface[1]#make-procedure-contract__0|
                              _%stx122690%_
                              _%$%g122738122816%_
                              '#t))))
                     (declare (not safe))
                     (_%$%g122833122869%_ __tmp162855)))))
            (let* ((_%__match157594157595%_
                    (lambda (_%$%e122739122766%_
                             _%$%hd122740122770%_
                             _%$%tl122741122773%_
                             _%$%e122742122776%_
                             _%$%hd122743122780%_
                             _%$%tl122744122783%_
                             _%__splice157512157513%_
                             _%$%target122745122786%_
                             _%$%tl122747122789%_)
                      (letrec ((_%$%loop122748122792%_
                                (lambda (_%$%hd122746122796%_
                                         _%$%body122752122799%_)
                                  (if (gx#stx-pair? _%$%hd122746122796%_)
                                      (let ((_%$%e122749122801%_
                                             (gx#syntax-e
                                              _%$%hd122746122796%_)))
                                        (let ((_%$%lp-tl122751122808%_
                                               (##cdr _%$%e122749122801%_))
                                              (_%$%lp-hd122750122805%_
                                               (##car _%$%e122749122801%_)))
                                          (let ((__tmp162856
                                                 (cons _%$%lp-hd122750122805%_
                                                       _%$%body122752122799%_)))
                                            (declare (not safe))
                                            (_%$%loop122748122792%_
                                             _%$%lp-tl122751122808%_
                                             __tmp162856))))
                                      (let ((_%$%body122753122811%_
                                             (reverse _%$%body122752122799%_)))
                                        (_%__kont157510157511%_
                                         _%$%body122753122811%_
                                         _%$%hd122743122780%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop122748122792%_
                           _%$%target122745122786%_
                           '())))))
                   (_%__match157586157587%_
                    (lambda (_%$%e122739122766%_
                             _%$%hd122740122770%_
                             _%$%tl122741122773%_
                             _%$%e122742122776%_
                             _%$%hd122743122780%_
                             _%$%tl122744122783%_)
                      (if (gx#stx-pair/null? _%$%tl122744122783%_)
                          (let ((_%__splice157512157513%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl122744122783%_
                                  '0)))
                            (let ((_%$%tl122747122789%_
                                   (##vector-ref _%__splice157512157513%_ '1))
                                  (_%$%target122745122786%_
                                   (##vector-ref _%__splice157512157513%_ '0)))
                              (if (gx#stx-null? _%$%tl122747122789%_)
                                  (_%__match157594157595%_
                                   _%$%e122739122766%_
                                   _%$%hd122740122770%_
                                   _%$%tl122741122773%_
                                   _%$%e122742122776%_
                                   _%$%hd122743122780%_
                                   _%$%tl122744122783%_
                                   _%__splice157512157513%_
                                   _%$%target122745122786%_
                                   _%$%tl122747122789%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g122695122759%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g122695122759%_)))))
                   (_%__match157574157575%_
                    (lambda (_%$%e122719122880%_
                             _%$%hd122720122884%_
                             _%$%tl122721122887%_
                             _%$%e122722122890%_
                             _%$%hd122723122894%_
                             _%$%tl122724122897%_
                             _%$%e122725122900%_
                             _%$%hd122726122904%_
                             _%$%tl122727122907%_
                             _%__splice157508157509%_
                             _%$%target122728122910%_
                             _%$%tl122730122913%_)
                      (letrec ((_%$%loop122731122916%_
                                (lambda (_%$%hd122729122920%_
                                         _%$%body122735122923%_)
                                  (if (gx#stx-pair? _%$%hd122729122920%_)
                                      (let ((_%$%e122732122925%_
                                             (gx#syntax-e
                                              _%$%hd122729122920%_)))
                                        (let ((_%$%lp-tl122734122932%_
                                               (##cdr _%$%e122732122925%_))
                                              (_%$%lp-hd122733122929%_
                                               (##car _%$%e122732122925%_)))
                                          (let ((__tmp162857
                                                 (cons _%$%lp-hd122733122929%_
                                                       _%$%body122735122923%_)))
                                            (declare (not safe))
                                            (_%$%loop122731122916%_
                                             _%$%lp-tl122734122932%_
                                             __tmp162857))))
                                      (let ((_%$%body122736122935%_
                                             (reverse _%$%body122735122923%_)))
                                        (_%__kont157506157507%_
                                         _%$%body122736122935%_
                                         _%$%hd122726122904%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop122731122916%_
                           _%$%target122728122910%_
                           '())))))
                   (_%__match157558157559%_
                    (lambda (_%$%e122719122880%_
                             _%$%hd122720122884%_
                             _%$%tl122721122887%_
                             _%$%e122722122890%_
                             _%$%hd122723122894%_
                             _%$%tl122724122897%_)
                      (if (gx#free-identifier=?
                           |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g162858_|
                           _%$%hd122723122894%_)
                          (if (gx#stx-pair? _%$%tl122724122897%_)
                              (let ((_%$%e122725122900%_
                                     (gx#syntax-e _%$%tl122724122897%_)))
                                (let ((_%$%tl122727122907%_
                                       (##cdr _%$%e122725122900%_))
                                      (_%$%hd122726122904%_
                                       (##car _%$%e122725122900%_)))
                                  (if (gx#stx-pair/null? _%$%tl122727122907%_)
                                      (let ((_%__splice157508157509%_
                                             (gx#syntax-split-splice->vector
                                              _%$%tl122727122907%_
                                              '0)))
                                        (let ((_%$%tl122730122913%_
                                               (##vector-ref
                                                _%__splice157508157509%_
                                                '1))
                                              (_%$%target122728122910%_
                                               (##vector-ref
                                                _%__splice157508157509%_
                                                '0)))
                                          (if (gx#stx-null?
                                               _%$%tl122730122913%_)
                                              (_%__match157574157575%_
                                               _%$%e122719122880%_
                                               _%$%hd122720122884%_
                                               _%$%tl122721122887%_
                                               _%$%e122722122890%_
                                               _%$%hd122723122894%_
                                               _%$%tl122724122897%_
                                               _%$%e122725122900%_
                                               _%$%hd122726122904%_
                                               _%$%tl122727122907%_
                                               _%__splice157508157509%_
                                               _%$%target122728122910%_
                                               _%$%tl122730122913%_)
                                              (_%__match157586157587%_
                                               _%$%e122719122880%_
                                               _%$%hd122720122884%_
                                               _%$%tl122721122887%_
                                               _%$%e122722122890%_
                                               _%$%hd122723122894%_
                                               _%$%tl122724122897%_))))
                                      (_%__match157586157587%_
                                       _%$%e122719122880%_
                                       _%$%hd122720122884%_
                                       _%$%tl122721122887%_
                                       _%$%e122722122890%_
                                       _%$%hd122723122894%_
                                       _%$%tl122724122897%_))))
                              (_%__match157586157587%_
                               _%$%e122719122880%_
                               _%$%hd122720122884%_
                               _%$%tl122721122887%_
                               _%$%e122722122890%_
                               _%$%hd122723122894%_
                               _%$%tl122724122897%_))
                          (_%__match157586157587%_
                           _%$%e122719122880%_
                           _%$%hd122720122884%_
                           _%$%tl122721122887%_
                           _%$%e122722122890%_
                           _%$%hd122723122894%_
                           _%$%tl122724122897%_))))
                   (_%__match157544157545%_
                    (lambda (_%$%e122699123038%_
                             _%$%hd122700123042%_
                             _%$%tl122701123045%_
                             _%$%e122702123048%_
                             _%$%hd122703123052%_
                             _%$%tl122704123055%_
                             _%$%e122705123058%_
                             _%$%hd122706123062%_
                             _%$%tl122707123065%_
                             _%__splice157504157505%_
                             _%$%target122708123068%_
                             _%$%tl122710123071%_)
                      (letrec ((_%$%loop122711123074%_
                                (lambda (_%$%hd122709123078%_
                                         _%$%body122715123081%_)
                                  (if (gx#stx-pair? _%$%hd122709123078%_)
                                      (let ((_%$%e122712123083%_
                                             (gx#syntax-e
                                              _%$%hd122709123078%_)))
                                        (let ((_%$%lp-tl122714123090%_
                                               (##cdr _%$%e122712123083%_))
                                              (_%$%lp-hd122713123087%_
                                               (##car _%$%e122712123083%_)))
                                          (let ((__tmp162859
                                                 (cons _%$%lp-hd122713123087%_
                                                       _%$%body122715123081%_)))
                                            (declare (not safe))
                                            (_%$%loop122711123074%_
                                             _%$%lp-tl122714123090%_
                                             __tmp162859))))
                                      (let ((_%$%body122716123093%_
                                             (reverse _%$%body122715123081%_)))
                                        (_%__kont157502157503%_
                                         _%$%body122716123093%_
                                         _%$%hd122706123062%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop122711123074%_
                           _%$%target122708123068%_
                           '()))))))
              (if (gx#stx-pair? _%__stx157499157501%_)
                  (let ((_%$%e122699123038%_
                         (gx#syntax-e _%__stx157499157501%_)))
                    (let ((_%$%tl122701123045%_ (##cdr _%$%e122699123038%_))
                          (_%$%hd122700123042%_ (##car _%$%e122699123038%_)))
                      (if (gx#stx-pair? _%$%tl122701123045%_)
                          (let ((_%$%e122702123048%_
                                 (gx#syntax-e _%$%tl122701123045%_)))
                            (let ((_%$%tl122704123055%_
                                   (##cdr _%$%e122702123048%_))
                                  (_%$%hd122703123052%_
                                   (##car _%$%e122702123048%_)))
                              (if (gx#identifier? _%$%hd122703123052%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#_g162860_|
                                       _%$%hd122703123052%_)
                                      (if (gx#stx-pair? _%$%tl122704123055%_)
                                          (let ((_%$%e122705123058%_
                                                 (gx#syntax-e
                                                  _%$%tl122704123055%_)))
                                            (let ((_%$%tl122707123065%_
                                                   (##cdr _%$%e122705123058%_))
                                                  (_%$%hd122706123062%_
                                                   (##car _%$%e122705123058%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl122707123065%_)
                                                  (let ((_%__splice157504157505%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl122707123065%_
                                                          '0)))
                                                    (let ((_%$%tl122710123071%_
                                                           (##vector-ref
                                                            _%__splice157504157505%_
                                                            '1))
                                                          (_%$%target122708123068%_
                                                           (##vector-ref
                                                            _%__splice157504157505%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl122710123071%_)
                                                          (_%__match157544157545%_
                                                           _%$%e122699123038%_
                                                           _%$%hd122700123042%_
                                                           _%$%tl122701123045%_
                                                           _%$%e122702123048%_
                                                           _%$%hd122703123052%_
                                                           _%$%tl122704123055%_
                                                           _%$%e122705123058%_
                                                           _%$%hd122706123062%_
                                                           _%$%tl122707123065%_
                                                           _%__splice157504157505%_
                                                           _%$%target122708123068%_
                                                           _%$%tl122710123071%_)
                                                          (_%__match157586157587%_
                                                           _%$%e122699123038%_
                                                           _%$%hd122700123042%_
                                                           _%$%tl122701123045%_
                                                           _%$%e122702123048%_
                                                           _%$%hd122703123052%_
                                                           _%$%tl122704123055%_))))
                                                  (_%__match157586157587%_
                                                   _%$%e122699123038%_
                                                   _%$%hd122700123042%_
                                                   _%$%tl122701123045%_
                                                   _%$%e122702123048%_
                                                   _%$%hd122703123052%_
                                                   _%$%tl122704123055%_))))
                                          (_%__match157586157587%_
                                           _%$%e122699123038%_
                                           _%$%hd122700123042%_
                                           _%$%tl122701123045%_
                                           _%$%e122702123048%_
                                           _%$%hd122703123052%_
                                           _%$%tl122704123055%_))
                                      (_%__match157558157559%_
                                       _%$%e122699123038%_
                                       _%$%hd122700123042%_
                                       _%$%tl122701123045%_
                                       _%$%e122702123048%_
                                       _%$%hd122703123052%_
                                       _%$%tl122704123055%_))
                                  (_%__match157586157587%_
                                   _%$%e122699123038%_
                                   _%$%hd122700123042%_
                                   _%$%tl122701123045%_
                                   _%$%e122702123048%_
                                   _%$%hd122703123052%_
                                   _%$%tl122704123055%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g122695122759%_)))))
                  (let () (declare (not safe)) (_%$%g122695122759%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-unchecked-contract|
      (lambda (_%stx122544%_)
        (let* ((_%$%g122547122571%_
                (lambda (_%$%g122548122567%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g122548122567%_)))
               (_%$%g122546122686%_
                (lambda (_%$%g122548122575%_)
                  (if (gx#stx-pair? _%$%g122548122575%_)
                      (let ((_%$%e122551122578%_
                             (gx#syntax-e _%$%g122548122575%_)))
                        (let ((_%$%hd122552122582%_
                               (##car _%$%e122551122578%_))
                              (_%$%tl122553122585%_
                               (##cdr _%$%e122551122578%_)))
                          (if (gx#stx-pair? _%$%tl122553122585%_)
                              (let ((_%$%e122554122588%_
                                     (gx#syntax-e _%$%tl122553122585%_)))
                                (let ((_%$%hd122555122592%_
                                       (##car _%$%e122554122588%_))
                                      (_%$%tl122556122595%_
                                       (##cdr _%$%e122554122588%_)))
                                  (if (gx#stx-pair/null? _%$%tl122556122595%_)
                                      (let ((_g162861_
                                             (gx#syntax-split-splice
                                              _%$%tl122556122595%_
                                              '0)))
                                        (begin
                                          (let ((_g162862_
                                                 (if (##values? _g162861_)
                                                     (##values-length
                                                      _g162861_)
                                                     1)))
                                            (if (not (##fx= _g162862_ 2))
                                                (error "Context expects 2 values"
                                                       _g162862_)))
                                          (let ((_%$%target122557122598%_
                                                 (##values-ref _g162861_ 0))
                                                (_%$%tl122559122601%_
                                                 (##values-ref _g162861_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl122559122601%_)
                                                (letrec ((_%$%loop122560122604%_
                                                          (lambda (_%$%hd122558122608%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%body122564122611%_)
                    (if (gx#stx-pair? _%$%hd122558122608%_)
                        (let ((_%$%e122561122613%_
                               (gx#syntax-e _%$%hd122558122608%_)))
                          (let ((_%$%lp-hd122562122617%_
                                 (##car _%$%e122561122613%_))
                                (_%$%lp-tl122563122620%_
                                 (##cdr _%$%e122561122613%_)))
                            (let ((__tmp162863
                                   (cons _%$%lp-hd122562122617%_
                                         _%$%body122564122611%_)))
                              (declare (not safe))
                              (_%$%loop122560122604%_
                               _%$%lp-tl122563122620%_
                               __tmp162863))))
                        (let* ((_%$%body122565122623%_
                                (reverse _%$%body122564122611%_))
                               (_%$%g122647122655%_
                                (lambda (_%$%g122648122651%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g122648122651%_)))
                               (_%$%g122646122682%_
                                (lambda (_%$%g122648122659%_)
                                  (cons (gx#datum->syntax '#f 'using)
                                        (cons _%$%g122648122659%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'with-formal-bindings)
                                                          (cons _%$%hd122555122592%_
                                                                (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (foldr (lambda (_%$%g122673122676%_
                                              _%$%g122674122679%_)
                                       (cons _%$%g122673122676%_
                                             _%$%g122674122679%_))
                                     '()
                                     _%$%body122565122623%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))))
                               (__tmp162864
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~Interface[1]#make-procedure-contract__0|
                                   _%stx122544%_
                                   _%$%hd122555122592%_
                                   '#f))))
                          (declare (not safe))
                          (_%$%g122646122682%_ __tmp162864))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop122560122604%_
                                                     _%$%target122557122598%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g122547122571%_
                                                   _%$%g122548122575%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g122547122571%_
                                         _%$%g122548122575%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g122547122571%_ _%$%g122548122575%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g122547122571%_ _%$%g122548122575%_))))))
          (declare (not safe))
          (_%$%g122546122686%_ _%stx122544%_))))))
