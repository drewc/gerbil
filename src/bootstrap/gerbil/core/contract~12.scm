(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162888_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162891_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162892_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162895_|
    (##structure
     gx#syntax-quote::t
     'unchecked-quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162896_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162900_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162903_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162911_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162926_|
    (##structure
     gx#syntax-quote::t
     'quantified-entry
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162930_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162936_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162937_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162967_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162972_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions[1]#_g162973_|
    (##structure
     gx#syntax-quote::t
     'lambda/c
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-signature|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-signature|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-quantified-call-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-quantified-call-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#with-procedure-unchecked-contract|
      |gerbil/core/contract~TypedDefinitions~ProcedureContracts[1]#expand-with-procedure-unchecked-contract|)
    (define |gerbil/core/contract~TypedDefinitions[:0:]#lambda/c|
      (lambda (_%stx124088%_)
        (letrec* ((_%make-lambda__147871147873%_
                   (lambda (_%signature124882%_
                            _%return124884%_
                            _%body124885%_
                            _%options124886%_)
                     (let ()
                       (declare (not safe))
                       (|gerbil/core/contract~Interface[1]#check-signature!__%|
                        '#f
                        absent-value
                        absent-value
                        _%stx124088%_
                        _%signature124882%_
                        _%return124884%_))
                     (let* ((_%$%g124888124933%_
                             (lambda (_%$%g124889124929%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g124889124929%_)))
                            (_%$%g124887125100%_
                             (lambda (_%$%g124889124937%_)
                               (if (gx#stx-pair? _%$%g124889124937%_)
                                   (let ((_%$%e124895124940%_
                                          (gx#syntax-e _%$%g124889124937%_)))
                                     (let ((_%$%hd124896124944%_
                                            (##car _%$%e124895124940%_))
                                           (_%$%tl124897124947%_
                                            (##cdr _%$%e124895124940%_)))
                                       (if (gx#stx-pair? _%$%tl124897124947%_)
                                           (let ((_%$%e124898124950%_
                                                  (gx#syntax-e
                                                   _%$%tl124897124947%_)))
                                             (let ((_%$%hd124899124954%_
                                                    (##car _%$%e124898124950%_))
                                                   (_%$%tl124900124957%_
                                                    (##cdr _%$%e124898124950%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl124900124957%_)
                                                   (let ((_%$%e124901124960%_
                                                          (gx#syntax-e
                                                           _%$%tl124900124957%_)))
                                                     (let ((_%$%hd124902124964%_
                                                            (##car _%$%e124901124960%_))
                                                           (_%$%tl124903124967%_
                                                            (##cdr _%$%e124901124960%_)))
                                                       (if (gx#stx-pair?
                                                            _%$%tl124903124967%_)
                                                           (let ((_%$%e124904124970%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl124903124967%_)))
                     (let ((_%$%hd124905124974%_ (##car _%$%e124904124970%_))
                           (_%$%tl124906124977%_ (##cdr _%$%e124904124970%_)))
                       (if (gx#stx-pair/null? _%$%hd124905124974%_)
                           (let ((_g162865_
                                  (gx#syntax-split-splice
                                   _%$%hd124905124974%_
                                   '0)))
                             (begin
                               (let ((_g162866_
                                      (if (##values? _g162865_)
                                          (##values-length _g162865_)
                                          1)))
                                 (if (not (##fx= _g162866_ 2))
                                     (error "Context expects 2 values"
                                            _g162866_)))
                               (let ((_%$%target124907124980%_
                                      (##values-ref _g162865_ 0))
                                     (_%$%tl124909124983%_
                                      (##values-ref _g162865_ 1)))
                                 (if (gx#stx-null? _%$%tl124909124983%_)
                                     (letrec ((_%$%loop124910124986%_
                                               (lambda (_%$%hd124908124990%_
                                                        _%$%option124914124993%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd124908124990%_)
                                                     (let ((_%$%e124911124995%_
                                                            (gx#syntax-e
                                                             _%$%hd124908124990%_)))
                                                       (let ((_%$%lp-hd124912124999%_
                                                              (##car _%$%e124911124995%_))
                                                             (_%$%lp-tl124913125002%_
                                                              (##cdr _%$%e124911124995%_)))
                                                         (let ((__tmp162867
                                                                (cons _%$%lp-hd124912124999%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%option124914124993%_)))
                   (declare (not safe))
                   (_%$%loop124910124986%_
                    _%$%lp-tl124913125002%_
                    __tmp162867))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%option124915125005%_
                                                            (reverse _%$%option124914124993%_)))
                                                       (if (gx#stx-pair?
                                                            _%$%tl124906124977%_)
                                                           (let ((_%$%e124916125008%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl124906124977%_)))
                     (let ((_%$%hd124917125012%_ (##car _%$%e124916125008%_))
                           (_%$%tl124918125015%_ (##cdr _%$%e124916125008%_)))
                       (if (gx#stx-pair/null? _%$%hd124917125012%_)
                           (let ((_g162868_
                                  (gx#syntax-split-splice
                                   _%$%hd124917125012%_
                                   '0)))
                             (begin
                               (let ((_g162869_
                                      (if (##values? _g162868_)
                                          (##values-length _g162868_)
                                          1)))
                                 (if (not (##fx= _g162869_ 2))
                                     (error "Context expects 2 values"
                                            _g162869_)))
                               (let ((_%$%target124919125018%_
                                      (##values-ref _g162868_ 0))
                                     (_%$%tl124921125021%_
                                      (##values-ref _g162868_ 1)))
                                 (if (gx#stx-null? _%$%tl124921125021%_)
                                     (letrec ((_%$%loop124922125024%_
                                               (lambda (_%$%hd124920125028%_
                                                        _%$%body124926125031%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd124920125028%_)
                                                     (let ((_%$%e124923125033%_
                                                            (gx#syntax-e
                                                             _%$%hd124920125028%_)))
                                                       (let ((_%$%lp-hd124924125037%_
                                                              (##car _%$%e124923125033%_))
                                                             (_%$%lp-tl124925125040%_
                                                              (##cdr _%$%e124923125033%_)))
                                                         (let ((__tmp162870
                                                                (cons _%$%lp-hd124924125037%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body124926125031%_)))
                   (declare (not safe))
                   (_%$%loop124922125024%_
                    _%$%lp-tl124925125040%_
                    __tmp162870))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%body124927125043%_
                                                            (reverse _%$%body124926125031%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl124918125015%_)
                                                           (gx#stx-wrap-source
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'lambda)
                          (cons _%$%hd124896124944%_
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'with-procedure-signature)
                                            (cons (cons _%$%hd124899124954%_
                                                        (cons _%$%hd124902124964%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'with-procedure-contract)
                                                              (foldr (lambda (_%$%g125083125088%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g125084125091%_)
                               (cons _%$%g125083125088%_ _%$%g125084125091%_))
                             (cons _%$%hd124899124954%_
                                   (foldr (lambda (_%$%g125085125094%_
                                                   _%$%g125086125097%_)
                                            (cons _%$%g125085125094%_
                                                  _%$%g125086125097%_))
                                          '()
                                          _%$%body124927125043%_))
                             _%$%option124915125005%_))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    (gx#stx-source _%stx124088%_))
                   (let ()
                     (declare (not safe))
                     (_%$%g124888124933%_ _%$%g124889124937%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop124922125024%_
                                          _%$%target124919125018%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g124888124933%_
                                        _%$%g124889124937%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g124888124933%_ _%$%g124889124937%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g124888124933%_ _%$%g124889124937%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop124910124986%_
                                          _%$%target124907124980%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g124888124933%_
                                        _%$%g124889124937%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g124888124933%_ _%$%g124889124937%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g124888124933%_ _%$%g124889124937%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g124888124933%_
                                                      _%$%g124889124937%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g124888124933%_
                                              _%$%g124889124937%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g124888124933%_
                                      _%$%g124889124937%_)))))
                            (__tmp162871
                             (list (let ((__tmp162872
                                          (gx#stx-pair? _%options124886%_)))
                                     (declare (not safe))
                                     (|gerbil/core/contract~Interface[1]#signature-arguments-in__%|
                                      _%signature124882%_
                                      __tmp162872))
                                   _%signature124882%_
                                   _%return124884%_
                                   _%options124886%_
                                   _%body124885%_)))
                       (declare (not safe))
                       (_%$%g124887125100%_ __tmp162871))))
                  (_%make-lambda__0__147874147875%_
                   (lambda (_%signature125108%_
                            _%return125110%_
                            _%body125111%_)
                     (let ((_%options125113%_ '()))
                       (declare (not safe))
                       (_%make-lambda__147871147873%_
                        _%signature125108%_
                        _%return125110%_
                        _%body125111%_
                        _%options125113%_))))
                  (_%make-lambda124091%_
                   (lambda (_g162873_
                            _g162874_
                            _g162875_
                            #!optional
                            (_g162876_ '#!missing-argument))
                     (cond ((##eq? _g162876_ '#!missing-argument)
                            ((lambda (_%signature125108%_
                                      _%return125110%_
                                      _%body125111%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-lambda__0__147874147875%_
                                  _%signature125108%_
                                  _%return125110%_
                                  _%body125111%_)))
                             _g162873_
                             _g162874_
                             _g162875_))
                           (else
                            ((lambda (_%signature125116%_
                                      _%return125118%_
                                      _%body125119%_
                                      _%options125120%_)
                               (let ()
                                 (declare (not safe))
                                 (_%make-lambda__147871147873%_
                                  _%signature125116%_
                                  _%return125118%_
                                  _%body125119%_
                                  _%options125120%_)))
                             _g162873_
                             _g162874_
                             _g162875_
                             _g162876_))))))
          (let* ((_%__stx157597157599%_ _%stx124088%_)
                 (_%$%g124099124241%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx157597157599%_))))
            (let ((_%__kont157600157601%_
                   (lambda (_%$%g124101124842%_
                            _%$%g124102124844%_
                            _%$%g124103124845%_)
                     (let ((__tmp162878
                            (foldr (lambda (_%$%g124868124871%_
                                            _%$%g124869124874%_)
                                     (cons _%$%g124868124871%_
                                           _%$%g124869124874%_))
                                   '()
                                   _%$%g124101124842%_))
                           (__tmp162877
                            (cons (gx#datum->syntax
                                   '#f
                                   'unchecked-quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__147871147873%_
                        _%$%g124103124845%_
                        _%$%g124102124844%_
                        __tmp162878
                        __tmp162877))))
                  (_%__kont157604157605%_
                   (lambda (_%$%g124128124728%_ _%$%g124129124730%_)
                     (let ((__tmp162880
                            (foldr (lambda (_%$%g124748124751%_
                                            _%$%g124749124754%_)
                                     (cons _%$%g124748124751%_
                                           _%$%g124749124754%_))
                                   '()
                                   _%$%g124128124728%_))
                           (__tmp162879
                            (cons (gx#datum->syntax
                                   '#f
                                   'unchecked-quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__147871147873%_
                        _%$%g124129124730%_
                        '#f
                        __tmp162880
                        __tmp162879))))
                  (_%__kont157608157609%_
                   (lambda (_%$%g124148124628%_
                            _%$%g124149124630%_
                            _%$%g124150124631%_)
                     (let ((__tmp162882
                            (foldr (lambda (_%$%g124654124657%_
                                            _%$%g124655124660%_)
                                     (cons _%$%g124654124657%_
                                           _%$%g124655124660%_))
                                   '()
                                   _%$%g124148124628%_))
                           (__tmp162881
                            (cons (gx#datum->syntax '#f 'quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__147871147873%_
                        _%$%g124150124631%_
                        _%$%g124149124630%_
                        __tmp162882
                        __tmp162881))))
                  (_%__kont157612157613%_
                   (lambda (_%$%g124175124514%_ _%$%g124176124516%_)
                     (let ((__tmp162884
                            (foldr (lambda (_%$%g124534124537%_
                                            _%$%g124535124540%_)
                                     (cons _%$%g124534124537%_
                                           _%$%g124535124540%_))
                                   '()
                                   _%$%g124175124514%_))
                           (__tmp162883
                            (cons (gx#datum->syntax '#f 'quantified-entry)
                                  '())))
                       (declare (not safe))
                       (_%make-lambda__147871147873%_
                        _%$%g124176124516%_
                        '#f
                        __tmp162884
                        __tmp162883))))
                  (_%__kont157616157617%_
                   (lambda (_%$%g124195124408%_
                            _%$%g124196124410%_
                            _%$%g124197124411%_)
                     (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                          _%$%g124197124411%_)
                         (let ((__tmp162885
                                (foldr (lambda (_%$%g124432124435%_
                                                _%$%g124433124438%_)
                                         (cons _%$%g124432124435%_
                                               _%$%g124433124438%_))
                                       '()
                                       _%$%g124195124408%_)))
                           (declare (not safe))
                           (_%make-lambda__0__147874147875%_
                            _%$%g124197124411%_
                            _%$%g124196124410%_
                            __tmp162885))
                         (cons (gx#datum->syntax '#f 'lambda)
                               (cons _%$%g124197124411%_
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'with-procedure-signature)
                                                 (cons (cons '#f
                                                             (cons _%$%g124196124410%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (foldr (lambda (_%$%g124440124443%_ _%$%g124441124446%_)
                        (cons _%$%g124440124443%_ _%$%g124441124446%_))
                      '()
                      _%$%g124195124408%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                  (_%__kont157620157621%_
                   (lambda (_%$%g124219124296%_ _%$%g124220124298%_)
                     (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                          _%$%g124220124298%_)
                         (cons (gx#datum->syntax '#f 'lambda/c)
                               (cons _%$%g124220124298%_
                                     (cons (gx#datum->syntax '#f '=>)
                                           (cons '#f
                                                 (foldr (lambda (_%$%g124316124319%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g124317124322%_)
                  (cons _%$%g124316124319%_ _%$%g124317124322%_))
                '()
                _%$%g124219124296%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (cons (gx#datum->syntax '#f 'lambda)
                               (cons _%$%g124220124298%_
                                     (foldr (lambda (_%$%g124324124327%_
                                                     _%$%g124325124330%_)
                                              (cons _%$%g124324124327%_
                                                    _%$%g124325124330%_))
                                            '()
                                            _%$%g124219124296%_)))))))
              (let* ((_%__match157832157833%_
                      (lambda (_%$%e124221124248%_
                               _%$%hd124222124252%_
                               _%$%tl124223124255%_
                               _%$%e124224124258%_
                               _%$%hd124225124262%_
                               _%$%tl124226124265%_
                               _%__splice157622157623%_
                               _%$%target124227124268%_
                               _%$%tl124229124271%_)
                        (letrec ((_%$%loop124230124274%_
                                  (lambda (_%$%hd124228124278%_
                                           _%$%body124234124281%_)
                                    (if (gx#stx-pair? _%$%hd124228124278%_)
                                        (let ((_%$%e124231124283%_
                                               (gx#syntax-e
                                                _%$%hd124228124278%_)))
                                          (let ((_%$%lp-tl124233124290%_
                                                 (##cdr _%$%e124231124283%_))
                                                (_%$%lp-hd124232124287%_
                                                 (##car _%$%e124231124283%_)))
                                            (let ((__tmp162886
                                                   (cons _%$%lp-hd124232124287%_
                                                         _%$%body124234124281%_)))
                                              (declare (not safe))
                                              (_%$%loop124230124274%_
                                               _%$%lp-tl124233124290%_
                                               __tmp162886))))
                                        (let ((_%$%body124235124293%_
                                               (reverse _%$%body124234124281%_)))
                                          (_%__kont157620157621%_
                                           _%$%body124235124293%_
                                           _%$%hd124225124262%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124230124274%_
                             _%$%target124227124268%_
                             '())))))
                     (_%__match157824157825%_
                      (lambda (_%$%e124221124248%_
                               _%$%hd124222124252%_
                               _%$%tl124223124255%_
                               _%$%e124224124258%_
                               _%$%hd124225124262%_
                               _%$%tl124226124265%_)
                        (if (gx#stx-pair/null? _%$%tl124226124265%_)
                            (let ((_%__splice157622157623%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl124226124265%_
                                    '0)))
                              (let ((_%$%tl124229124271%_
                                     (##vector-ref
                                      _%__splice157622157623%_
                                      '1))
                                    (_%$%target124227124268%_
                                     (##vector-ref
                                      _%__splice157622157623%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl124229124271%_)
                                    (_%__match157832157833%_
                                     _%$%e124221124248%_
                                     _%$%hd124222124252%_
                                     _%$%tl124223124255%_
                                     _%$%e124224124258%_
                                     _%$%hd124225124262%_
                                     _%$%tl124226124265%_
                                     _%__splice157622157623%_
                                     _%$%target124227124268%_
                                     _%$%tl124229124271%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g124099124241%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g124099124241%_)))))
                     (_%__match157812157813%_
                      (lambda (_%$%e124198124340%_
                               _%$%hd124199124344%_
                               _%$%tl124200124347%_
                               _%$%e124201124350%_
                               _%$%hd124202124354%_
                               _%$%tl124203124357%_
                               _%$%e124204124360%_
                               _%$%hd124205124364%_
                               _%$%tl124206124367%_
                               _%$%e124207124370%_
                               _%$%hd124208124374%_
                               _%$%tl124209124377%_
                               _%__splice157618157619%_
                               _%$%target124210124380%_
                               _%$%tl124212124383%_)
                        (letrec ((_%$%loop124213124386%_
                                  (lambda (_%$%hd124211124390%_
                                           _%$%body124217124393%_)
                                    (if (gx#stx-pair? _%$%hd124211124390%_)
                                        (let ((_%$%e124214124395%_
                                               (gx#syntax-e
                                                _%$%hd124211124390%_)))
                                          (let ((_%$%lp-tl124216124402%_
                                                 (##cdr _%$%e124214124395%_))
                                                (_%$%lp-hd124215124399%_
                                                 (##car _%$%e124214124395%_)))
                                            (let ((__tmp162887
                                                   (cons _%$%lp-hd124215124399%_
                                                         _%$%body124217124393%_)))
                                              (declare (not safe))
                                              (_%$%loop124213124386%_
                                               _%$%lp-tl124216124402%_
                                               __tmp162887))))
                                        (let ((_%$%body124218124405%_
                                               (reverse _%$%body124217124393%_)))
                                          (_%__kont157616157617%_
                                           _%$%body124218124405%_
                                           _%$%hd124208124374%_
                                           _%$%hd124202124354%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124213124386%_
                             _%$%target124210124380%_
                             '())))))
                     (_%__match157794157795%_
                      (lambda (_%$%e124198124340%_
                               _%$%hd124199124344%_
                               _%$%tl124200124347%_
                               _%$%e124201124350%_
                               _%$%hd124202124354%_
                               _%$%tl124203124357%_
                               _%$%e124204124360%_
                               _%$%hd124205124364%_
                               _%$%tl124206124367%_)
                        (if (gx#identifier? _%$%hd124205124364%_)
                            (if (gx#free-identifier=?
                                 |gerbil/core/contract~TypedDefinitions[1]#_g162888_|
                                 _%$%hd124205124364%_)
                                (if (gx#stx-pair? _%$%tl124206124367%_)
                                    (let ((_%$%e124207124370%_
                                           (gx#syntax-e _%$%tl124206124367%_)))
                                      (let ((_%$%tl124209124377%_
                                             (##cdr _%$%e124207124370%_))
                                            (_%$%hd124208124374%_
                                             (##car _%$%e124207124370%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl124209124377%_)
                                            (let ((_%__splice157618157619%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl124209124377%_
                                                    '0)))
                                              (let ((_%$%tl124212124383%_
                                                     (##vector-ref
                                                      _%__splice157618157619%_
                                                      '1))
                                                    (_%$%target124210124380%_
                                                     (##vector-ref
                                                      _%__splice157618157619%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl124212124383%_)
                                                    (_%__match157812157813%_
                                                     _%$%e124198124340%_
                                                     _%$%hd124199124344%_
                                                     _%$%tl124200124347%_
                                                     _%$%e124201124350%_
                                                     _%$%hd124202124354%_
                                                     _%$%tl124203124357%_
                                                     _%$%e124204124360%_
                                                     _%$%hd124205124364%_
                                                     _%$%tl124206124367%_
                                                     _%$%e124207124370%_
                                                     _%$%hd124208124374%_
                                                     _%$%tl124209124377%_
                                                     _%__splice157618157619%_
                                                     _%$%target124210124380%_
                                                     _%$%tl124212124383%_)
                                                    (_%__match157824157825%_
                                                     _%$%e124198124340%_
                                                     _%$%hd124199124344%_
                                                     _%$%tl124200124347%_
                                                     _%$%e124201124350%_
                                                     _%$%hd124202124354%_
                                                     _%$%tl124203124357%_))))
                                            (_%__match157824157825%_
                                             _%$%e124198124340%_
                                             _%$%hd124199124344%_
                                             _%$%tl124200124347%_
                                             _%$%e124201124350%_
                                             _%$%hd124202124354%_
                                             _%$%tl124203124357%_))))
                                    (_%__match157824157825%_
                                     _%$%e124198124340%_
                                     _%$%hd124199124344%_
                                     _%$%tl124200124347%_
                                     _%$%e124201124350%_
                                     _%$%hd124202124354%_
                                     _%$%tl124203124357%_))
                                (_%__match157824157825%_
                                 _%$%e124198124340%_
                                 _%$%hd124199124344%_
                                 _%$%tl124200124347%_
                                 _%$%e124201124350%_
                                 _%$%hd124202124354%_
                                 _%$%tl124203124357%_))
                            (_%__match157824157825%_
                             _%$%e124198124340%_
                             _%$%hd124199124344%_
                             _%$%tl124200124347%_
                             _%$%e124201124350%_
                             _%$%hd124202124354%_
                             _%$%tl124203124357%_))))
                     (_%__match157788157789%_
                      (lambda (_%$%e124198124340%_
                               _%$%hd124199124344%_
                               _%$%tl124200124347%_
                               _%$%e124201124350%_
                               _%$%hd124202124354%_
                               _%$%tl124203124357%_)
                        (if (gx#stx-pair? _%$%tl124203124357%_)
                            (let ((_%$%e124204124360%_
                                   (gx#syntax-e _%$%tl124203124357%_)))
                              (let ((_%$%tl124206124367%_
                                     (##cdr _%$%e124204124360%_))
                                    (_%$%hd124205124364%_
                                     (##car _%$%e124204124360%_)))
                                (if (gx#identifier? _%$%hd124205124364%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g162888_|
                                         _%$%hd124205124364%_)
                                        (if (gx#stx-pair? _%$%tl124206124367%_)
                                            (let ((_%$%e124207124370%_
                                                   (gx#syntax-e
                                                    _%$%tl124206124367%_)))
                                              (let ((_%$%tl124209124377%_
                                                     (##cdr _%$%e124207124370%_))
                                                    (_%$%hd124208124374%_
                                                     (##car _%$%e124207124370%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl124209124377%_)
                                                    (let ((_%__splice157618157619%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl124209124377%_
                                                            '0)))
                                                      (let ((_%$%tl124212124383%_
                                                             (##vector-ref
                                                              _%__splice157618157619%_
                                                              '1))
                                                            (_%$%target124210124380%_
                                                             (##vector-ref
                                                              _%__splice157618157619%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl124212124383%_)
                                                            (_%__match157812157813%_
                                                             _%$%e124198124340%_
                                                             _%$%hd124199124344%_
                                                             _%$%tl124200124347%_
                                                             _%$%e124201124350%_
                                                             _%$%hd124202124354%_
                                                             _%$%tl124203124357%_
                                                             _%$%e124204124360%_
                                                             _%$%hd124205124364%_
                                                             _%$%tl124206124367%_
                                                             _%$%e124207124370%_
                                                             _%$%hd124208124374%_
                                                             _%$%tl124209124377%_
                                                             _%__splice157618157619%_
                                                             _%$%target124210124380%_
                                                             _%$%tl124212124383%_)
                                                            (_%__match157824157825%_
                                                             _%$%e124198124340%_
                                                             _%$%hd124199124344%_
                                                             _%$%tl124200124347%_
                                                             _%$%e124201124350%_
                                                             _%$%hd124202124354%_
                                                             _%$%tl124203124357%_))))
                                                    (_%__match157824157825%_
                                                     _%$%e124198124340%_
                                                     _%$%hd124199124344%_
                                                     _%$%tl124200124347%_
                                                     _%$%e124201124350%_
                                                     _%$%hd124202124354%_
                                                     _%$%tl124203124357%_))))
                                            (_%__match157824157825%_
                                             _%$%e124198124340%_
                                             _%$%hd124199124344%_
                                             _%$%tl124200124347%_
                                             _%$%e124201124350%_
                                             _%$%hd124202124354%_
                                             _%$%tl124203124357%_))
                                        (_%__match157824157825%_
                                         _%$%e124198124340%_
                                         _%$%hd124199124344%_
                                         _%$%tl124200124347%_
                                         _%$%e124201124350%_
                                         _%$%hd124202124354%_
                                         _%$%tl124203124357%_))
                                    (_%__match157824157825%_
                                     _%$%e124198124340%_
                                     _%$%hd124199124344%_
                                     _%$%tl124200124347%_
                                     _%$%e124201124350%_
                                     _%$%hd124202124354%_
                                     _%$%tl124203124357%_))))
                            (_%__match157824157825%_
                             _%$%e124198124340%_
                             _%$%hd124199124344%_
                             _%$%tl124200124347%_
                             _%$%e124201124350%_
                             _%$%hd124202124354%_
                             _%$%tl124203124357%_))))
                     (_%__match157776157777%_
                      (lambda (_%$%e124177124456%_
                               _%$%hd124178124460%_
                               _%$%tl124179124463%_
                               _%$%e124180124466%_
                               _%$%hd124181124470%_
                               _%$%tl124182124473%_
                               _%$%e124183124476%_
                               _%$%hd124184124480%_
                               _%$%tl124185124483%_
                               _%__splice157614157615%_
                               _%$%target124186124486%_
                               _%$%tl124188124489%_)
                        (letrec ((_%$%loop124189124492%_
                                  (lambda (_%$%hd124187124496%_
                                           _%$%body124193124499%_)
                                    (if (gx#stx-pair? _%$%hd124187124496%_)
                                        (let ((_%$%e124190124501%_
                                               (gx#syntax-e
                                                _%$%hd124187124496%_)))
                                          (let ((_%$%lp-tl124192124508%_
                                                 (##cdr _%$%e124190124501%_))
                                                (_%$%lp-hd124191124505%_
                                                 (##car _%$%e124190124501%_)))
                                            (let ((__tmp162889
                                                   (cons _%$%lp-hd124191124505%_
                                                         _%$%body124193124499%_)))
                                              (declare (not safe))
                                              (_%$%loop124189124492%_
                                               _%$%lp-tl124192124508%_
                                               __tmp162889))))
                                        (let ((_%$%body124194124511%_
                                               (reverse _%$%body124193124499%_)))
                                          (_%__kont157612157613%_
                                           _%$%body124194124511%_
                                           _%$%hd124184124480%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124189124492%_
                             _%$%target124186124486%_
                             '())))))
                     (_%__match157768157769%_
                      (lambda (_%$%e124177124456%_
                               _%$%hd124178124460%_
                               _%$%tl124179124463%_
                               _%$%e124180124466%_
                               _%$%hd124181124470%_
                               _%$%tl124182124473%_
                               _%$%e124183124476%_
                               _%$%hd124184124480%_
                               _%$%tl124185124483%_)
                        (if (gx#stx-pair/null? _%$%tl124185124483%_)
                            (let ((_%__splice157614157615%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl124185124483%_
                                    '0)))
                              (let ((_%$%tl124188124489%_
                                     (##vector-ref
                                      _%__splice157614157615%_
                                      '1))
                                    (_%$%target124186124486%_
                                     (##vector-ref
                                      _%__splice157614157615%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl124188124489%_)
                                    (_%__match157776157777%_
                                     _%$%e124177124456%_
                                     _%$%hd124178124460%_
                                     _%$%tl124179124463%_
                                     _%$%e124180124466%_
                                     _%$%hd124181124470%_
                                     _%$%tl124182124473%_
                                     _%$%e124183124476%_
                                     _%$%hd124184124480%_
                                     _%$%tl124185124483%_
                                     _%__splice157614157615%_
                                     _%$%target124186124486%_
                                     _%$%tl124188124489%_)
                                    (_%__match157794157795%_
                                     _%$%e124177124456%_
                                     _%$%hd124178124460%_
                                     _%$%tl124179124463%_
                                     _%$%e124180124466%_
                                     _%$%hd124181124470%_
                                     _%$%tl124182124473%_
                                     _%$%e124183124476%_
                                     _%$%hd124184124480%_
                                     _%$%tl124185124483%_))))
                            (_%__match157794157795%_
                             _%$%e124177124456%_
                             _%$%hd124178124460%_
                             _%$%tl124179124463%_
                             _%$%e124180124466%_
                             _%$%hd124181124470%_
                             _%$%tl124182124473%_
                             _%$%e124183124476%_
                             _%$%hd124184124480%_
                             _%$%tl124185124483%_))))
                     (_%__match157746157747%_
                      (lambda (_%$%e124151124550%_
                               _%$%hd124152124554%_
                               _%$%tl124153124557%_
                               _%$%e124154124560%_
                               _%$%hd124155124564%_
                               _%$%tl124156124567%_
                               _%$%e124157124570%_
                               _%$%hd124158124574%_
                               _%$%tl124159124577%_
                               _%$%e124160124580%_
                               _%$%hd124161124584%_
                               _%$%tl124162124587%_
                               _%$%e124163124590%_
                               _%$%hd124164124594%_
                               _%$%tl124165124597%_
                               _%__splice157610157611%_
                               _%$%target124166124600%_
                               _%$%tl124168124603%_)
                        (letrec ((_%$%loop124169124606%_
                                  (lambda (_%$%hd124167124610%_
                                           _%$%body124173124613%_)
                                    (if (gx#stx-pair? _%$%hd124167124610%_)
                                        (let ((_%$%e124170124615%_
                                               (gx#syntax-e
                                                _%$%hd124167124610%_)))
                                          (let ((_%$%lp-tl124172124622%_
                                                 (##cdr _%$%e124170124615%_))
                                                (_%$%lp-hd124171124619%_
                                                 (##car _%$%e124170124615%_)))
                                            (let ((__tmp162890
                                                   (cons _%$%lp-hd124171124619%_
                                                         _%$%body124173124613%_)))
                                              (declare (not safe))
                                              (_%$%loop124169124606%_
                                               _%$%lp-tl124172124622%_
                                               __tmp162890))))
                                        (let ((_%$%body124174124625%_
                                               (reverse _%$%body124173124613%_)))
                                          (_%__kont157608157609%_
                                           _%$%body124174124625%_
                                           _%$%hd124164124594%_
                                           _%$%hd124158124574%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124169124606%_
                             _%$%target124166124600%_
                             '())))))
                     (_%__match157714157715%_
                      (lambda (_%$%e124151124550%_
                               _%$%hd124152124554%_
                               _%$%tl124153124557%_
                               _%$%e124154124560%_
                               _%$%hd124155124564%_
                               _%$%tl124156124567%_)
                        (if (gx#free-identifier=?
                             |gerbil/core/contract~TypedDefinitions[1]#_g162891_|
                             _%$%hd124155124564%_)
                            (if (gx#stx-pair? _%$%tl124156124567%_)
                                (let ((_%$%e124157124570%_
                                       (gx#syntax-e _%$%tl124156124567%_)))
                                  (let ((_%$%tl124159124577%_
                                         (##cdr _%$%e124157124570%_))
                                        (_%$%hd124158124574%_
                                         (##car _%$%e124157124570%_)))
                                    (if (gx#stx-pair? _%$%tl124159124577%_)
                                        (let ((_%$%e124160124580%_
                                               (gx#syntax-e
                                                _%$%tl124159124577%_)))
                                          (let ((_%$%tl124162124587%_
                                                 (##cdr _%$%e124160124580%_))
                                                (_%$%hd124161124584%_
                                                 (##car _%$%e124160124580%_)))
                                            (if (gx#identifier?
                                                 _%$%hd124161124584%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions[1]#_g162892_|
                                                     _%$%hd124161124584%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl124162124587%_)
                                                        (let ((_%$%e124163124590%_
                                                               (gx#syntax-e
                                                                _%$%tl124162124587%_)))
                                                          (let ((_%$%tl124165124597%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e124163124590%_))
                        (_%$%hd124164124594%_ (##car _%$%e124163124590%_)))
                    (if (gx#stx-pair/null? _%$%tl124165124597%_)
                        (let ((_%__splice157610157611%_
                               (gx#syntax-split-splice->vector
                                _%$%tl124165124597%_
                                '0)))
                          (let ((_%$%tl124168124603%_
                                 (##vector-ref _%__splice157610157611%_ '1))
                                (_%$%target124166124600%_
                                 (##vector-ref _%__splice157610157611%_ '0)))
                            (if (gx#stx-null? _%$%tl124168124603%_)
                                (_%__match157746157747%_
                                 _%$%e124151124550%_
                                 _%$%hd124152124554%_
                                 _%$%tl124153124557%_
                                 _%$%e124154124560%_
                                 _%$%hd124155124564%_
                                 _%$%tl124156124567%_
                                 _%$%e124157124570%_
                                 _%$%hd124158124574%_
                                 _%$%tl124159124577%_
                                 _%$%e124160124580%_
                                 _%$%hd124161124584%_
                                 _%$%tl124162124587%_
                                 _%$%e124163124590%_
                                 _%$%hd124164124594%_
                                 _%$%tl124165124597%_
                                 _%__splice157610157611%_
                                 _%$%target124166124600%_
                                 _%$%tl124168124603%_)
                                (_%__match157768157769%_
                                 _%$%e124151124550%_
                                 _%$%hd124152124554%_
                                 _%$%tl124153124557%_
                                 _%$%e124154124560%_
                                 _%$%hd124155124564%_
                                 _%$%tl124156124567%_
                                 _%$%e124157124570%_
                                 _%$%hd124158124574%_
                                 _%$%tl124159124577%_))))
                        (_%__match157768157769%_
                         _%$%e124151124550%_
                         _%$%hd124152124554%_
                         _%$%tl124153124557%_
                         _%$%e124154124560%_
                         _%$%hd124155124564%_
                         _%$%tl124156124567%_
                         _%$%e124157124570%_
                         _%$%hd124158124574%_
                         _%$%tl124159124577%_))))
                (_%__match157768157769%_
                 _%$%e124151124550%_
                 _%$%hd124152124554%_
                 _%$%tl124153124557%_
                 _%$%e124154124560%_
                 _%$%hd124155124564%_
                 _%$%tl124156124567%_
                 _%$%e124157124570%_
                 _%$%hd124158124574%_
                 _%$%tl124159124577%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match157768157769%_
                                                     _%$%e124151124550%_
                                                     _%$%hd124152124554%_
                                                     _%$%tl124153124557%_
                                                     _%$%e124154124560%_
                                                     _%$%hd124155124564%_
                                                     _%$%tl124156124567%_
                                                     _%$%e124157124570%_
                                                     _%$%hd124158124574%_
                                                     _%$%tl124159124577%_))
                                                (_%__match157768157769%_
                                                 _%$%e124151124550%_
                                                 _%$%hd124152124554%_
                                                 _%$%tl124153124557%_
                                                 _%$%e124154124560%_
                                                 _%$%hd124155124564%_
                                                 _%$%tl124156124567%_
                                                 _%$%e124157124570%_
                                                 _%$%hd124158124574%_
                                                 _%$%tl124159124577%_))))
                                        (_%__match157768157769%_
                                         _%$%e124151124550%_
                                         _%$%hd124152124554%_
                                         _%$%tl124153124557%_
                                         _%$%e124154124560%_
                                         _%$%hd124155124564%_
                                         _%$%tl124156124567%_
                                         _%$%e124157124570%_
                                         _%$%hd124158124574%_
                                         _%$%tl124159124577%_))))
                                (_%__match157824157825%_
                                 _%$%e124151124550%_
                                 _%$%hd124152124554%_
                                 _%$%tl124153124557%_
                                 _%$%e124154124560%_
                                 _%$%hd124155124564%_
                                 _%$%tl124156124567%_))
                            (_%__match157788157789%_
                             _%$%e124151124550%_
                             _%$%hd124152124554%_
                             _%$%tl124153124557%_
                             _%$%e124154124560%_
                             _%$%hd124155124564%_
                             _%$%tl124156124567%_))))
                     (_%__match157700157701%_
                      (lambda (_%$%e124130124670%_
                               _%$%hd124131124674%_
                               _%$%tl124132124677%_
                               _%$%e124133124680%_
                               _%$%hd124134124684%_
                               _%$%tl124135124687%_
                               _%$%e124136124690%_
                               _%$%hd124137124694%_
                               _%$%tl124138124697%_
                               _%__splice157606157607%_
                               _%$%target124139124700%_
                               _%$%tl124141124703%_)
                        (letrec ((_%$%loop124142124706%_
                                  (lambda (_%$%hd124140124710%_
                                           _%$%body124146124713%_)
                                    (if (gx#stx-pair? _%$%hd124140124710%_)
                                        (let ((_%$%e124143124715%_
                                               (gx#syntax-e
                                                _%$%hd124140124710%_)))
                                          (let ((_%$%lp-tl124145124722%_
                                                 (##cdr _%$%e124143124715%_))
                                                (_%$%lp-hd124144124719%_
                                                 (##car _%$%e124143124715%_)))
                                            (let ((__tmp162893
                                                   (cons _%$%lp-hd124144124719%_
                                                         _%$%body124146124713%_)))
                                              (declare (not safe))
                                              (_%$%loop124142124706%_
                                               _%$%lp-tl124145124722%_
                                               __tmp162893))))
                                        (let ((_%$%body124147124725%_
                                               (reverse _%$%body124146124713%_)))
                                          (_%__kont157604157605%_
                                           _%$%body124147124725%_
                                           _%$%hd124137124694%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124142124706%_
                             _%$%target124139124700%_
                             '())))))
                     (_%__match157692157693%_
                      (lambda (_%$%e124130124670%_
                               _%$%hd124131124674%_
                               _%$%tl124132124677%_
                               _%$%e124133124680%_
                               _%$%hd124134124684%_
                               _%$%tl124135124687%_
                               _%$%e124136124690%_
                               _%$%hd124137124694%_
                               _%$%tl124138124697%_)
                        (if (gx#stx-pair/null? _%$%tl124138124697%_)
                            (let ((_%__splice157606157607%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl124138124697%_
                                    '0)))
                              (let ((_%$%tl124141124703%_
                                     (##vector-ref
                                      _%__splice157606157607%_
                                      '1))
                                    (_%$%target124139124700%_
                                     (##vector-ref
                                      _%__splice157606157607%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl124141124703%_)
                                    (_%__match157700157701%_
                                     _%$%e124130124670%_
                                     _%$%hd124131124674%_
                                     _%$%tl124132124677%_
                                     _%$%e124133124680%_
                                     _%$%hd124134124684%_
                                     _%$%tl124135124687%_
                                     _%$%e124136124690%_
                                     _%$%hd124137124694%_
                                     _%$%tl124138124697%_
                                     _%__splice157606157607%_
                                     _%$%target124139124700%_
                                     _%$%tl124141124703%_)
                                    (_%__match157794157795%_
                                     _%$%e124130124670%_
                                     _%$%hd124131124674%_
                                     _%$%tl124132124677%_
                                     _%$%e124133124680%_
                                     _%$%hd124134124684%_
                                     _%$%tl124135124687%_
                                     _%$%e124136124690%_
                                     _%$%hd124137124694%_
                                     _%$%tl124138124697%_))))
                            (_%__match157794157795%_
                             _%$%e124130124670%_
                             _%$%hd124131124674%_
                             _%$%tl124132124677%_
                             _%$%e124133124680%_
                             _%$%hd124134124684%_
                             _%$%tl124135124687%_
                             _%$%e124136124690%_
                             _%$%hd124137124694%_
                             _%$%tl124138124697%_))))
                     (_%__match157670157671%_
                      (lambda (_%$%e124104124764%_
                               _%$%hd124105124768%_
                               _%$%tl124106124771%_
                               _%$%e124107124774%_
                               _%$%hd124108124778%_
                               _%$%tl124109124781%_
                               _%$%e124110124784%_
                               _%$%hd124111124788%_
                               _%$%tl124112124791%_
                               _%$%e124113124794%_
                               _%$%hd124114124798%_
                               _%$%tl124115124801%_
                               _%$%e124116124804%_
                               _%$%hd124117124808%_
                               _%$%tl124118124811%_
                               _%__splice157602157603%_
                               _%$%target124119124814%_
                               _%$%tl124121124817%_)
                        (letrec ((_%$%loop124122124820%_
                                  (lambda (_%$%hd124120124824%_
                                           _%$%body124126124827%_)
                                    (if (gx#stx-pair? _%$%hd124120124824%_)
                                        (let ((_%$%e124123124829%_
                                               (gx#syntax-e
                                                _%$%hd124120124824%_)))
                                          (let ((_%$%lp-tl124125124836%_
                                                 (##cdr _%$%e124123124829%_))
                                                (_%$%lp-hd124124124833%_
                                                 (##car _%$%e124123124829%_)))
                                            (let ((__tmp162894
                                                   (cons _%$%lp-hd124124124833%_
                                                         _%$%body124126124827%_)))
                                              (declare (not safe))
                                              (_%$%loop124122124820%_
                                               _%$%lp-tl124125124836%_
                                               __tmp162894))))
                                        (let ((_%$%body124127124839%_
                                               (reverse _%$%body124126124827%_)))
                                          (_%__kont157600157601%_
                                           _%$%body124127124839%_
                                           _%$%hd124117124808%_
                                           _%$%hd124111124788%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop124122124820%_
                             _%$%target124119124814%_
                             '()))))))
                (if (gx#stx-pair? _%__stx157597157599%_)
                    (let ((_%$%e124104124764%_
                           (gx#syntax-e _%__stx157597157599%_)))
                      (let ((_%$%tl124106124771%_ (##cdr _%$%e124104124764%_))
                            (_%$%hd124105124768%_ (##car _%$%e124104124764%_)))
                        (if (gx#stx-pair? _%$%tl124106124771%_)
                            (let ((_%$%e124107124774%_
                                   (gx#syntax-e _%$%tl124106124771%_)))
                              (let ((_%$%tl124109124781%_
                                     (##cdr _%$%e124107124774%_))
                                    (_%$%hd124108124778%_
                                     (##car _%$%e124107124774%_)))
                                (if (gx#identifier? _%$%hd124108124778%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g162895_|
                                         _%$%hd124108124778%_)
                                        (if (gx#stx-pair? _%$%tl124109124781%_)
                                            (let ((_%$%e124110124784%_
                                                   (gx#syntax-e
                                                    _%$%tl124109124781%_)))
                                              (let ((_%$%tl124112124791%_
                                                     (##cdr _%$%e124110124784%_))
                                                    (_%$%hd124111124788%_
                                                     (##car _%$%e124110124784%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl124112124791%_)
                                                    (let ((_%$%e124113124794%_
                                                           (gx#syntax-e
                                                            _%$%tl124112124791%_)))
                                                      (let ((_%$%tl124115124801%_
                                                             (##cdr _%$%e124113124794%_))
                                                            (_%$%hd124114124798%_
                                                             (##car _%$%e124113124794%_)))
                                                        (if (gx#identifier?
                                                             _%$%hd124114124798%_)
                                                            (if (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         |gerbil/core/contract~TypedDefinitions[1]#_g162896_|
                         _%$%hd124114124798%_)
                        (if (gx#stx-pair? _%$%tl124115124801%_)
                            (let ((_%$%e124116124804%_
                                   (gx#syntax-e _%$%tl124115124801%_)))
                              (let ((_%$%tl124118124811%_
                                     (##cdr _%$%e124116124804%_))
                                    (_%$%hd124117124808%_
                                     (##car _%$%e124116124804%_)))
                                (if (gx#stx-pair/null? _%$%tl124118124811%_)
                                    (let ((_%__splice157602157603%_
                                           (gx#syntax-split-splice->vector
                                            _%$%tl124118124811%_
                                            '0)))
                                      (let ((_%$%tl124121124817%_
                                             (##vector-ref
                                              _%__splice157602157603%_
                                              '1))
                                            (_%$%target124119124814%_
                                             (##vector-ref
                                              _%__splice157602157603%_
                                              '0)))
                                        (if (gx#stx-null? _%$%tl124121124817%_)
                                            (_%__match157670157671%_
                                             _%$%e124104124764%_
                                             _%$%hd124105124768%_
                                             _%$%tl124106124771%_
                                             _%$%e124107124774%_
                                             _%$%hd124108124778%_
                                             _%$%tl124109124781%_
                                             _%$%e124110124784%_
                                             _%$%hd124111124788%_
                                             _%$%tl124112124791%_
                                             _%$%e124113124794%_
                                             _%$%hd124114124798%_
                                             _%$%tl124115124801%_
                                             _%$%e124116124804%_
                                             _%$%hd124117124808%_
                                             _%$%tl124118124811%_
                                             _%__splice157602157603%_
                                             _%$%target124119124814%_
                                             _%$%tl124121124817%_)
                                            (_%__match157692157693%_
                                             _%$%e124104124764%_
                                             _%$%hd124105124768%_
                                             _%$%tl124106124771%_
                                             _%$%e124107124774%_
                                             _%$%hd124108124778%_
                                             _%$%tl124109124781%_
                                             _%$%e124110124784%_
                                             _%$%hd124111124788%_
                                             _%$%tl124112124791%_))))
                                    (_%__match157692157693%_
                                     _%$%e124104124764%_
                                     _%$%hd124105124768%_
                                     _%$%tl124106124771%_
                                     _%$%e124107124774%_
                                     _%$%hd124108124778%_
                                     _%$%tl124109124781%_
                                     _%$%e124110124784%_
                                     _%$%hd124111124788%_
                                     _%$%tl124112124791%_))))
                            (_%__match157692157693%_
                             _%$%e124104124764%_
                             _%$%hd124105124768%_
                             _%$%tl124106124771%_
                             _%$%e124107124774%_
                             _%$%hd124108124778%_
                             _%$%tl124109124781%_
                             _%$%e124110124784%_
                             _%$%hd124111124788%_
                             _%$%tl124112124791%_))
                        (_%__match157692157693%_
                         _%$%e124104124764%_
                         _%$%hd124105124768%_
                         _%$%tl124106124771%_
                         _%$%e124107124774%_
                         _%$%hd124108124778%_
                         _%$%tl124109124781%_
                         _%$%e124110124784%_
                         _%$%hd124111124788%_
                         _%$%tl124112124791%_))
                    (_%__match157692157693%_
                     _%$%e124104124764%_
                     _%$%hd124105124768%_
                     _%$%tl124106124771%_
                     _%$%e124107124774%_
                     _%$%hd124108124778%_
                     _%$%tl124109124781%_
                     _%$%e124110124784%_
                     _%$%hd124111124788%_
                     _%$%tl124112124791%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match157692157693%_
                                                     _%$%e124104124764%_
                                                     _%$%hd124105124768%_
                                                     _%$%tl124106124771%_
                                                     _%$%e124107124774%_
                                                     _%$%hd124108124778%_
                                                     _%$%tl124109124781%_
                                                     _%$%e124110124784%_
                                                     _%$%hd124111124788%_
                                                     _%$%tl124112124791%_))))
                                            (_%__match157824157825%_
                                             _%$%e124104124764%_
                                             _%$%hd124105124768%_
                                             _%$%tl124106124771%_
                                             _%$%e124107124774%_
                                             _%$%hd124108124778%_
                                             _%$%tl124109124781%_))
                                        (_%__match157714157715%_
                                         _%$%e124104124764%_
                                         _%$%hd124105124768%_
                                         _%$%tl124106124771%_
                                         _%$%e124107124774%_
                                         _%$%hd124108124778%_
                                         _%$%tl124109124781%_))
                                    (_%__match157788157789%_
                                     _%$%e124104124764%_
                                     _%$%hd124105124768%_
                                     _%$%tl124106124771%_
                                     _%$%e124107124774%_
                                     _%$%hd124108124778%_
                                     _%$%tl124109124781%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g124099124241%_)))))
                    (let () (declare (not safe)) (_%$%g124099124241%_)))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#def*/c|
      (lambda (_%$stx125132%_)
        (let* ((_%__stx157835157837%_ _%$stx125132%_)
               (_%$%g125137125194%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx157835157837%_))))
          (let ((_%__kont157838157839%_
                 (lambda (_%$%g125139125380%_
                          _%$%g125140125382%_
                          _%$%g125141125383%_)
                   (cons (gx#datum->syntax '#f 'def/c)
                         (cons (cons (gx#datum->syntax '#f '@method)
                                     (foldr (lambda (_%$%g125408125413%_
                                                     _%$%g125409125416%_)
                                              (cons _%$%g125408125413%_
                                                    _%$%g125409125416%_))
                                            '()
                                            _%$%g125141125383%_))
                               (cons _%$%g125140125382%_
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'case-lambda/c)
                                                 (foldr (lambda (_%$%g125410125419%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g125411125422%_)
                  (cons _%$%g125410125419%_ _%$%g125411125422%_))
                '()
                _%$%g125139125380%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                (_%__kont157844157845%_
                 (lambda (_%$%g125172125249%_ _%$%g125173125251%_)
                   (cons (gx#datum->syntax '#f 'def/c)
                         (cons _%$%g125173125251%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'case-lambda/c)
                                           (foldr (lambda (_%$%g125268125271%_
                                                           _%$%g125269125274%_)
                                                    (cons _%$%g125268125271%_
                                                          _%$%g125269125274%_))
                                                  '()
                                                  _%$%g125172125249%_))
                                     '()))))))
            (let* ((_%__match157898157899%_
                    (lambda (_%$%e125174125201%_
                             _%$%hd125175125205%_
                             _%$%tl125176125208%_
                             _%$%e125177125211%_
                             _%$%hd125178125215%_
                             _%$%tl125179125218%_
                             _%__splice157846157847%_
                             _%$%target125180125221%_
                             _%$%tl125182125224%_)
                      (letrec ((_%$%loop125183125227%_
                                (lambda (_%$%hd125181125231%_
                                         _%$%clause125187125234%_)
                                  (if (gx#stx-pair? _%$%hd125181125231%_)
                                      (let ((_%$%e125184125236%_
                                             (gx#syntax-e
                                              _%$%hd125181125231%_)))
                                        (let ((_%$%lp-tl125186125243%_
                                               (##cdr _%$%e125184125236%_))
                                              (_%$%lp-hd125185125240%_
                                               (##car _%$%e125184125236%_)))
                                          (let ((__tmp162897
                                                 (cons _%$%lp-hd125185125240%_
                                                       _%$%clause125187125234%_)))
                                            (declare (not safe))
                                            (_%$%loop125183125227%_
                                             _%$%lp-tl125186125243%_
                                             __tmp162897))))
                                      (let ((_%$%clause125188125246%_
                                             (reverse _%$%clause125187125234%_)))
                                        (_%__kont157844157845%_
                                         _%$%clause125188125246%_
                                         _%$%hd125178125215%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop125183125227%_
                           _%$%target125180125221%_
                           '())))))
                   (_%__match157890157891%_
                    (lambda (_%$%e125174125201%_
                             _%$%hd125175125205%_
                             _%$%tl125176125208%_
                             _%$%e125177125211%_
                             _%$%hd125178125215%_
                             _%$%tl125179125218%_)
                      (if (gx#stx-pair/null? _%$%tl125179125218%_)
                          (let ((_%__splice157846157847%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl125179125218%_
                                  '0)))
                            (let ((_%$%tl125182125224%_
                                   (##vector-ref _%__splice157846157847%_ '1))
                                  (_%$%target125180125221%_
                                   (##vector-ref _%__splice157846157847%_ '0)))
                              (if (gx#stx-null? _%$%tl125182125224%_)
                                  (_%__match157898157899%_
                                   _%$%e125174125201%_
                                   _%$%hd125175125205%_
                                   _%$%tl125176125208%_
                                   _%$%e125177125211%_
                                   _%$%hd125178125215%_
                                   _%$%tl125179125218%_
                                   _%__splice157846157847%_
                                   _%$%target125180125221%_
                                   _%$%tl125182125224%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g125137125194%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g125137125194%_)))))
                   (_%__match157878157879%_
                    (lambda (_%$%e125142125284%_
                             _%$%hd125143125288%_
                             _%$%tl125144125291%_
                             _%$%e125145125294%_
                             _%$%hd125146125298%_
                             _%$%tl125147125301%_
                             _%$%e125148125304%_
                             _%$%hd125149125308%_
                             _%$%tl125150125311%_
                             _%__splice157840157841%_
                             _%$%target125151125314%_
                             _%$%tl125153125317%_)
                      (letrec ((_%$%loop125154125320%_
                                (lambda (_%$%hd125152125324%_
                                         _%$%param125158125327%_)
                                  (if (gx#stx-pair? _%$%hd125152125324%_)
                                      (let ((_%$%e125155125329%_
                                             (gx#syntax-e
                                              _%$%hd125152125324%_)))
                                        (let ((_%$%lp-tl125157125336%_
                                               (##cdr _%$%e125155125329%_))
                                              (_%$%lp-hd125156125333%_
                                               (##car _%$%e125155125329%_)))
                                          (let ((__tmp162898
                                                 (cons _%$%lp-hd125156125333%_
                                                       _%$%param125158125327%_)))
                                            (declare (not safe))
                                            (_%$%loop125154125320%_
                                             _%$%lp-tl125157125336%_
                                             __tmp162898))))
                                      (let ((_%$%param125159125339%_
                                             (reverse _%$%param125158125327%_)))
                                        (if (gx#stx-pair? _%$%tl125147125301%_)
                                            (let ((_%$%e125160125342%_
                                                   (gx#syntax-e
                                                    _%$%tl125147125301%_)))
                                              (let ((_%$%tl125162125349%_
                                                     (##cdr _%$%e125160125342%_))
                                                    (_%$%hd125161125346%_
                                                     (##car _%$%e125160125342%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl125162125349%_)
                                                    (let ((_%__splice157842157843%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl125162125349%_
                                                            '0)))
                                                      (let ((_%$%tl125165125355%_
                                                             (##vector-ref
                                                              _%__splice157842157843%_
                                                              '1))
                                                            (_%$%target125163125352%_
                                                             (##vector-ref
                                                              _%__splice157842157843%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl125165125355%_)
                                                            (letrec ((_%$%loop125166125358%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (lambda (_%$%hd125164125362%_
                                       _%$%clause125170125365%_)
                                (if (gx#stx-pair? _%$%hd125164125362%_)
                                    (let ((_%$%e125167125367%_
                                           (gx#syntax-e _%$%hd125164125362%_)))
                                      (let ((_%$%lp-tl125169125374%_
                                             (##cdr _%$%e125167125367%_))
                                            (_%$%lp-hd125168125371%_
                                             (##car _%$%e125167125367%_)))
                                        (let ((__tmp162899
                                               (cons _%$%lp-hd125168125371%_
                                                     _%$%clause125170125365%_)))
                                          (declare (not safe))
                                          (_%$%loop125166125358%_
                                           _%$%lp-tl125169125374%_
                                           __tmp162899))))
                                    (let ((_%$%clause125171125377%_
                                           (reverse _%$%clause125170125365%_)))
                                      (_%__kont157838157839%_
                                       _%$%clause125171125377%_
                                       _%$%hd125161125346%_
                                       _%$%param125159125339%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop125166125358%_ _%$%target125163125352%_ '())))
                    (_%__match157890157891%_
                     _%$%e125142125284%_
                     _%$%hd125143125288%_
                     _%$%tl125144125291%_
                     _%$%e125145125294%_
                     _%$%hd125146125298%_
                     _%$%tl125147125301%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match157890157891%_
                                                     _%$%e125142125284%_
                                                     _%$%hd125143125288%_
                                                     _%$%tl125144125291%_
                                                     _%$%e125145125294%_
                                                     _%$%hd125146125298%_
                                                     _%$%tl125147125301%_))))
                                            (_%__match157890157891%_
                                             _%$%e125142125284%_
                                             _%$%hd125143125288%_
                                             _%$%tl125144125291%_
                                             _%$%e125145125294%_
                                             _%$%hd125146125298%_
                                             _%$%tl125147125301%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop125154125320%_
                           _%$%target125151125314%_
                           '()))))))
              (if (gx#stx-pair? _%__stx157835157837%_)
                  (let ((_%$%e125142125284%_
                         (gx#syntax-e _%__stx157835157837%_)))
                    (let ((_%$%tl125144125291%_ (##cdr _%$%e125142125284%_))
                          (_%$%hd125143125288%_ (##car _%$%e125142125284%_)))
                      (if (gx#stx-pair? _%$%tl125144125291%_)
                          (let ((_%$%e125145125294%_
                                 (gx#syntax-e _%$%tl125144125291%_)))
                            (let ((_%$%tl125147125301%_
                                   (##cdr _%$%e125145125294%_))
                                  (_%$%hd125146125298%_
                                   (##car _%$%e125145125294%_)))
                              (if (gx#stx-pair? _%$%hd125146125298%_)
                                  (let ((_%$%e125148125304%_
                                         (gx#syntax-e _%$%hd125146125298%_)))
                                    (let ((_%$%tl125150125311%_
                                           (##cdr _%$%e125148125304%_))
                                          (_%$%hd125149125308%_
                                           (##car _%$%e125148125304%_)))
                                      (if (gx#identifier? _%$%hd125149125308%_)
                                          (if (gx#free-identifier=?
                                               |gerbil/core/contract~TypedDefinitions[1]#_g162900_|
                                               _%$%hd125149125308%_)
                                              (if (gx#stx-pair/null?
                                                   _%$%tl125150125311%_)
                                                  (let ((_%__splice157840157841%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl125150125311%_
                                                          '0)))
                                                    (let ((_%$%tl125153125317%_
                                                           (##vector-ref
                                                            _%__splice157840157841%_
                                                            '1))
                                                          (_%$%target125151125314%_
                                                           (##vector-ref
                                                            _%__splice157840157841%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl125153125317%_)
                                                          (_%__match157878157879%_
                                                           _%$%e125142125284%_
                                                           _%$%hd125143125288%_
                                                           _%$%tl125144125291%_
                                                           _%$%e125145125294%_
                                                           _%$%hd125146125298%_
                                                           _%$%tl125147125301%_
                                                           _%$%e125148125304%_
                                                           _%$%hd125149125308%_
                                                           _%$%tl125150125311%_
                                                           _%__splice157840157841%_
                                                           _%$%target125151125314%_
                                                           _%$%tl125153125317%_)
                                                          (_%__match157890157891%_
                                                           _%$%e125142125284%_
                                                           _%$%hd125143125288%_
                                                           _%$%tl125144125291%_
                                                           _%$%e125145125294%_
                                                           _%$%hd125146125298%_
                                                           _%$%tl125147125301%_))))
                                                  (_%__match157890157891%_
                                                   _%$%e125142125284%_
                                                   _%$%hd125143125288%_
                                                   _%$%tl125144125291%_
                                                   _%$%e125145125294%_
                                                   _%$%hd125146125298%_
                                                   _%$%tl125147125301%_))
                                              (_%__match157890157891%_
                                               _%$%e125142125284%_
                                               _%$%hd125143125288%_
                                               _%$%tl125144125291%_
                                               _%$%e125145125294%_
                                               _%$%hd125146125298%_
                                               _%$%tl125147125301%_))
                                          (_%__match157890157891%_
                                           _%$%e125142125284%_
                                           _%$%hd125143125288%_
                                           _%$%tl125144125291%_
                                           _%$%e125145125294%_
                                           _%$%hd125146125298%_
                                           _%$%tl125147125301%_))))
                                  (_%__match157890157891%_
                                   _%$%e125142125284%_
                                   _%$%hd125143125288%_
                                   _%$%tl125144125291%_
                                   _%$%e125145125294%_
                                   _%$%hd125146125298%_
                                   _%$%tl125147125301%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g125137125194%_)))))
                  (let () (declare (not safe)) (_%$%g125137125194%_))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#case-lambda/c|
      (lambda (_%stx125432%_)
        (letrec* ((_%is-clause-signature?125435%_
                   (lambda (_%clause126239%_)
                     (let* ((_%__stx157901157903%_ _%clause126239%_)
                            (_%$%g126243126285%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx157901157903%_))))
                       (let ((_%__kont157904157905%_
                              (lambda (_%$%g126245126413%_
                                       _%$%g126246126415%_
                                       _%$%g126247126416%_)
                                '#t))
                             (_%__kont157908157909%_
                              (lambda (_%$%g126266126330%_ _%$%g126267126332%_)
                                (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                 _%$%g126267126332%_))))
                         (let* ((_%__match157956157957%_
                                 (lambda (_%$%e126268126292%_
                                          _%$%hd126269126296%_
                                          _%$%tl126270126299%_
                                          _%__splice157910157911%_
                                          _%$%target126271126302%_
                                          _%$%tl126273126305%_)
                                   (letrec ((_%$%loop126274126308%_
                                             (lambda (_%$%hd126272126312%_
                                                      _%$%body126278126315%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd126272126312%_)
                                                   (let ((_%$%e126275126317%_
                                                          (gx#syntax-e
                                                           _%$%hd126272126312%_)))
                                                     (let ((_%$%lp-tl126277126324%_
                                                            (##cdr _%$%e126275126317%_))
                                                           (_%$%lp-hd126276126321%_
                                                            (##car _%$%e126275126317%_)))
                                                       (let ((__tmp162901
                                                              (cons _%$%lp-hd126276126321%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body126278126315%_)))
                 (declare (not safe))
                 (_%$%loop126274126308%_
                  _%$%lp-tl126277126324%_
                  __tmp162901))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body126279126327%_
                                                          (reverse _%$%body126278126315%_)))
                                                     (_%__kont157908157909%_
                                                      _%$%body126279126327%_
                                                      _%$%hd126269126296%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop126274126308%_
                                        _%$%target126271126302%_
                                        '())))))
                                (_%__match157948157949%_
                                 (lambda (_%$%e126268126292%_
                                          _%$%hd126269126296%_
                                          _%$%tl126270126299%_)
                                   (if (gx#stx-pair/null? _%$%tl126270126299%_)
                                       (let ((_%__splice157910157911%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl126270126299%_
                                               '0)))
                                         (let ((_%$%tl126273126305%_
                                                (##vector-ref
                                                 _%__splice157910157911%_
                                                 '1))
                                               (_%$%target126271126302%_
                                                (##vector-ref
                                                 _%__splice157910157911%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl126273126305%_)
                                               (_%__match157956157957%_
                                                _%$%e126268126292%_
                                                _%$%hd126269126296%_
                                                _%$%tl126270126299%_
                                                _%__splice157910157911%_
                                                _%$%target126271126302%_
                                                _%$%tl126273126305%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g126243126285%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g126243126285%_)))))
                                (_%__match157942157943%_
                                 (lambda (_%$%e126248126355%_
                                          _%$%hd126249126359%_
                                          _%$%tl126250126362%_
                                          _%$%e126251126365%_
                                          _%$%hd126252126369%_
                                          _%$%tl126253126372%_
                                          _%$%e126254126375%_
                                          _%$%hd126255126379%_
                                          _%$%tl126256126382%_
                                          _%__splice157906157907%_
                                          _%$%target126257126385%_
                                          _%$%tl126259126388%_)
                                   (letrec ((_%$%loop126260126391%_
                                             (lambda (_%$%hd126258126395%_
                                                      _%$%body126264126398%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd126258126395%_)
                                                   (let ((_%$%e126261126400%_
                                                          (gx#syntax-e
                                                           _%$%hd126258126395%_)))
                                                     (let ((_%$%lp-tl126263126407%_
                                                            (##cdr _%$%e126261126400%_))
                                                           (_%$%lp-hd126262126404%_
                                                            (##car _%$%e126261126400%_)))
                                                       (let ((__tmp162902
                                                              (cons _%$%lp-hd126262126404%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body126264126398%_)))
                 (declare (not safe))
                 (_%$%loop126260126391%_
                  _%$%lp-tl126263126407%_
                  __tmp162902))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body126265126410%_
                                                          (reverse _%$%body126264126398%_)))
                                                     (_%__kont157904157905%_
                                                      _%$%body126265126410%_
                                                      _%$%hd126255126379%_
                                                      _%$%hd126249126359%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop126260126391%_
                                        _%$%target126257126385%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx157901157903%_)
                               (let ((_%$%e126248126355%_
                                      (gx#syntax-e _%__stx157901157903%_)))
                                 (let ((_%$%tl126250126362%_
                                        (##cdr _%$%e126248126355%_))
                                       (_%$%hd126249126359%_
                                        (##car _%$%e126248126355%_)))
                                   (if (gx#stx-pair? _%$%tl126250126362%_)
                                       (let ((_%$%e126251126365%_
                                              (gx#syntax-e
                                               _%$%tl126250126362%_)))
                                         (let ((_%$%tl126253126372%_
                                                (##cdr _%$%e126251126365%_))
                                               (_%$%hd126252126369%_
                                                (##car _%$%e126251126365%_)))
                                           (if (gx#identifier?
                                                _%$%hd126252126369%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions[1]#_g162903_|
                                                    _%$%hd126252126369%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl126253126372%_)
                                                       (let ((_%$%e126254126375%_
                                                              (gx#syntax-e
                                                               _%$%tl126253126372%_)))
                                                         (let ((_%$%tl126256126382%_
                                                                (##cdr _%$%e126254126375%_))
                                                               (_%$%hd126255126379%_
                                                                (##car _%$%e126254126375%_)))
                                                           (if (gx#stx-pair/null?
                                                                _%$%tl126256126382%_)
                                                               (let ((_%__splice157906157907%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice->vector
                               _%$%tl126256126382%_
                               '0)))
                         (let ((_%$%tl126259126388%_
                                (##vector-ref _%__splice157906157907%_ '1))
                               (_%$%target126257126385%_
                                (##vector-ref _%__splice157906157907%_ '0)))
                           (if (gx#stx-null? _%$%tl126259126388%_)
                               (_%__match157942157943%_
                                _%$%e126248126355%_
                                _%$%hd126249126359%_
                                _%$%tl126250126362%_
                                _%$%e126251126365%_
                                _%$%hd126252126369%_
                                _%$%tl126253126372%_
                                _%$%e126254126375%_
                                _%$%hd126255126379%_
                                _%$%tl126256126382%_
                                _%__splice157906157907%_
                                _%$%target126257126385%_
                                _%$%tl126259126388%_)
                               (_%__match157948157949%_
                                _%$%e126248126355%_
                                _%$%hd126249126359%_
                                _%$%tl126250126362%_))))
                       (_%__match157948157949%_
                        _%$%e126248126355%_
                        _%$%hd126249126359%_
                        _%$%tl126250126362%_))))
               (_%__match157948157949%_
                _%$%e126248126355%_
                _%$%hd126249126359%_
                _%$%tl126250126362%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match157948157949%_
                                                    _%$%e126248126355%_
                                                    _%$%hd126249126359%_
                                                    _%$%tl126250126362%_))
                                               (_%__match157948157949%_
                                                _%$%e126248126355%_
                                                _%$%hd126249126359%_
                                                _%$%tl126250126362%_))))
                                       (_%__match157948157949%_
                                        _%$%e126248126355%_
                                        _%$%hd126249126359%_
                                        _%$%tl126250126362%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g126243126285%_))))))))
                  (_%clause-e__147877147879%_
                   (lambda (_%clause125886%_ _%options125888%_)
                     (let* ((_%__stx157959157961%_ _%clause125886%_)
                            (_%$%g125891125933%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx157959157961%_))))
                       (let ((_%__kont157962157963%_
                              (lambda (_%$%g125893126069%_
                                       _%$%g125894126071%_
                                       _%$%g125895126072%_)
                                (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                     _%$%g125895126072%_)
                                    (begin
                                      (let ()
                                        (declare (not safe))
                                        (|gerbil/core/contract~Interface[1]#check-signature!__%|
                                         '#f
                                         '#f
                                         '#f
                                         _%stx125432%_
                                         _%$%g125895126072%_
                                         _%$%g125894126071%_))
                                      (let* ((_%$%g126092126116%_
                                              (lambda (_%$%g126093126112%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g126093126112%_)))
                                             (_%$%g126091126209%_
                                              (lambda (_%$%g126093126120%_)
                                                (if (gx#stx-pair?
                                                     _%$%g126093126120%_)
                                                    (let ((_%$%e126096126123%_
                                                           (gx#syntax-e
                                                            _%$%g126093126120%_)))
                                                      (let ((_%$%hd126097126127%_
                                                             (##car _%$%e126096126123%_))
                                                            (_%$%tl126098126130%_
                                                             (##cdr _%$%e126096126123%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl126098126130%_)
                                                            (let ((_%$%e126099126133%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl126098126130%_)))
                      (let ((_%$%hd126100126137%_ (##car _%$%e126099126133%_))
                            (_%$%tl126101126140%_ (##cdr _%$%e126099126133%_)))
                        (if (gx#stx-pair/null? _%$%hd126100126137%_)
                            (let ((_g162904_
                                   (gx#syntax-split-splice
                                    _%$%hd126100126137%_
                                    '0)))
                              (begin
                                (let ((_g162905_
                                       (if (##values? _g162904_)
                                           (##values-length _g162904_)
                                           1)))
                                  (if (not (##fx= _g162905_ 2))
                                      (error "Context expects 2 values"
                                             _g162905_)))
                                (let ((_%$%target126102126143%_
                                       (##values-ref _g162904_ 0))
                                      (_%$%tl126104126146%_
                                       (##values-ref _g162904_ 1)))
                                  (if (gx#stx-null? _%$%tl126104126146%_)
                                      (letrec ((_%$%loop126105126149%_
                                                (lambda (_%$%hd126103126153%_
                                                         _%$%option126109126156%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd126103126153%_)
                                                      (let ((_%$%e126106126158%_
                                                             (gx#syntax-e
                                                              _%$%hd126103126153%_)))
                                                        (let ((_%$%lp-hd126107126162%_
                                                               (##car _%$%e126106126158%_))
                                                              (_%$%lp-tl126108126165%_
                                                               (##cdr _%$%e126106126158%_)))
                                                          (let ((__tmp162906
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd126107126162%_
                               _%$%option126109126156%_)))
                    (declare (not safe))
                    (_%$%loop126105126149%_
                     _%$%lp-tl126108126165%_
                     __tmp162906))))
              (let ((_%$%option126110126168%_
                     (reverse _%$%option126109126156%_)))
                (if (gx#stx-null? _%$%tl126101126140%_)
                    (cons _%$%hd126097126127%_
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       'with-procedure-signature)
                                      (cons (cons _%$%g125895126072%_
                                                  (cons _%$%g125894126071%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'with-procedure-contract)
                                                        (foldr (lambda (_%$%g126192126197%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g126193126200%_)
                         (cons _%$%g126192126197%_ _%$%g126193126200%_))
                       (cons _%$%g125895126072%_
                             (foldr (lambda (_%$%g126194126203%_
                                             _%$%g126195126206%_)
                                      (cons _%$%g126194126203%_
                                            _%$%g126195126206%_))
                                    '()
                                    _%$%g125893126069%_))
                       _%$%option126110126168%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '()))
                    (let ()
                      (declare (not safe))
                      (_%$%g126092126116%_ _%$%g126093126120%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop126105126149%_
                                           _%$%target126102126143%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g126092126116%_
                                         _%$%g126093126120%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g126092126116%_ _%$%g126093126120%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g126092126116%_ _%$%g126093126120%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g126092126116%_
                                                       _%$%g126093126120%_)))))
                                             (__tmp162907
                                              (list (let ()
                                                      (declare (not safe))
                                                      (|gerbil/core/contract~Interface[1]#signature-arguments-in__0|
                                                       _%$%g125895126072%_))
                                                    _%options125888%_)))
                                        (declare (not safe))
                                        (_%$%g126091126209%_ __tmp162907)))
                                    (cons _%$%g125895126072%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'with-procedure-signature)
                                                      (cons (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g125894126071%_ '()))
                    (foldr (lambda (_%$%g126212126215%_ _%$%g126213126218%_)
                             (cons _%$%g126212126215%_ _%$%g126213126218%_))
                           '()
                           _%$%g125893126069%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))))
                             (_%__kont157966157967%_
                              (lambda (_%$%g125914125978%_ _%$%g125915125980%_)
                                (if (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                     _%$%g125915125980%_)
                                    (let ((__tmp162908
                                           (cons _%$%g125915125980%_
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '=>)
                                                       (cons '#f
                                                             (foldr (lambda (_%$%g125995125998%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g125996126001%_)
                              (cons _%$%g125995125998%_ _%$%g125996126001%_))
                            '()
                            _%$%g125914125978%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%clause-e__147877147879%_
                                       __tmp162908
                                       _%options125888%_))
                                    _%clause125886%_))))
                         (let* ((_%__match158014158015%_
                                 (lambda (_%$%e125916125940%_
                                          _%$%hd125917125944%_
                                          _%$%tl125918125947%_
                                          _%__splice157968157969%_
                                          _%$%target125919125950%_
                                          _%$%tl125921125953%_)
                                   (letrec ((_%$%loop125922125956%_
                                             (lambda (_%$%hd125920125960%_
                                                      _%$%body125926125963%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd125920125960%_)
                                                   (let ((_%$%e125923125965%_
                                                          (gx#syntax-e
                                                           _%$%hd125920125960%_)))
                                                     (let ((_%$%lp-tl125925125972%_
                                                            (##cdr _%$%e125923125965%_))
                                                           (_%$%lp-hd125924125969%_
                                                            (##car _%$%e125923125965%_)))
                                                       (let ((__tmp162909
                                                              (cons _%$%lp-hd125924125969%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body125926125963%_)))
                 (declare (not safe))
                 (_%$%loop125922125956%_
                  _%$%lp-tl125925125972%_
                  __tmp162909))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body125927125975%_
                                                          (reverse _%$%body125926125963%_)))
                                                     (_%__kont157966157967%_
                                                      _%$%body125927125975%_
                                                      _%$%hd125917125944%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop125922125956%_
                                        _%$%target125919125950%_
                                        '())))))
                                (_%__match158006158007%_
                                 (lambda (_%$%e125916125940%_
                                          _%$%hd125917125944%_
                                          _%$%tl125918125947%_)
                                   (if (gx#stx-pair/null? _%$%tl125918125947%_)
                                       (let ((_%__splice157968157969%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl125918125947%_
                                               '0)))
                                         (let ((_%$%tl125921125953%_
                                                (##vector-ref
                                                 _%__splice157968157969%_
                                                 '1))
                                               (_%$%target125919125950%_
                                                (##vector-ref
                                                 _%__splice157968157969%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl125921125953%_)
                                               (_%__match158014158015%_
                                                _%$%e125916125940%_
                                                _%$%hd125917125944%_
                                                _%$%tl125918125947%_
                                                _%__splice157968157969%_
                                                _%$%target125919125950%_
                                                _%$%tl125921125953%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g125891125933%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g125891125933%_)))))
                                (_%__match158000158001%_
                                 (lambda (_%$%e125896126011%_
                                          _%$%hd125897126015%_
                                          _%$%tl125898126018%_
                                          _%$%e125899126021%_
                                          _%$%hd125900126025%_
                                          _%$%tl125901126028%_
                                          _%$%e125902126031%_
                                          _%$%hd125903126035%_
                                          _%$%tl125904126038%_
                                          _%__splice157964157965%_
                                          _%$%target125905126041%_
                                          _%$%tl125907126044%_)
                                   (letrec ((_%$%loop125908126047%_
                                             (lambda (_%$%hd125906126051%_
                                                      _%$%body125912126054%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd125906126051%_)
                                                   (let ((_%$%e125909126056%_
                                                          (gx#syntax-e
                                                           _%$%hd125906126051%_)))
                                                     (let ((_%$%lp-tl125911126063%_
                                                            (##cdr _%$%e125909126056%_))
                                                           (_%$%lp-hd125910126060%_
                                                            (##car _%$%e125909126056%_)))
                                                       (let ((__tmp162910
                                                              (cons _%$%lp-hd125910126060%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%body125912126054%_)))
                 (declare (not safe))
                 (_%$%loop125908126047%_
                  _%$%lp-tl125911126063%_
                  __tmp162910))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%body125913126066%_
                                                          (reverse _%$%body125912126054%_)))
                                                     (_%__kont157962157963%_
                                                      _%$%body125913126066%_
                                                      _%$%hd125903126035%_
                                                      _%$%hd125897126015%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop125908126047%_
                                        _%$%target125905126041%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx157959157961%_)
                               (let ((_%$%e125896126011%_
                                      (gx#syntax-e _%__stx157959157961%_)))
                                 (let ((_%$%tl125898126018%_
                                        (##cdr _%$%e125896126011%_))
                                       (_%$%hd125897126015%_
                                        (##car _%$%e125896126011%_)))
                                   (if (gx#stx-pair? _%$%tl125898126018%_)
                                       (let ((_%$%e125899126021%_
                                              (gx#syntax-e
                                               _%$%tl125898126018%_)))
                                         (let ((_%$%tl125901126028%_
                                                (##cdr _%$%e125899126021%_))
                                               (_%$%hd125900126025%_
                                                (##car _%$%e125899126021%_)))
                                           (if (gx#identifier?
                                                _%$%hd125900126025%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions[1]#_g162911_|
                                                    _%$%hd125900126025%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl125901126028%_)
                                                       (let ((_%$%e125902126031%_
                                                              (gx#syntax-e
                                                               _%$%tl125901126028%_)))
                                                         (let ((_%$%tl125904126038%_
                                                                (##cdr _%$%e125902126031%_))
                                                               (_%$%hd125903126035%_
                                                                (##car _%$%e125902126031%_)))
                                                           (if (gx#stx-pair/null?
                                                                _%$%tl125904126038%_)
                                                               (let ((_%__splice157964157965%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice->vector
                               _%$%tl125904126038%_
                               '0)))
                         (let ((_%$%tl125907126044%_
                                (##vector-ref _%__splice157964157965%_ '1))
                               (_%$%target125905126041%_
                                (##vector-ref _%__splice157964157965%_ '0)))
                           (if (gx#stx-null? _%$%tl125907126044%_)
                               (_%__match158000158001%_
                                _%$%e125896126011%_
                                _%$%hd125897126015%_
                                _%$%tl125898126018%_
                                _%$%e125899126021%_
                                _%$%hd125900126025%_
                                _%$%tl125901126028%_
                                _%$%e125902126031%_
                                _%$%hd125903126035%_
                                _%$%tl125904126038%_
                                _%__splice157964157965%_
                                _%$%target125905126041%_
                                _%$%tl125907126044%_)
                               (_%__match158006158007%_
                                _%$%e125896126011%_
                                _%$%hd125897126015%_
                                _%$%tl125898126018%_))))
                       (_%__match158006158007%_
                        _%$%e125896126011%_
                        _%$%hd125897126015%_
                        _%$%tl125898126018%_))))
               (_%__match158006158007%_
                _%$%e125896126011%_
                _%$%hd125897126015%_
                _%$%tl125898126018%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match158006158007%_
                                                    _%$%e125896126011%_
                                                    _%$%hd125897126015%_
                                                    _%$%tl125898126018%_))
                                               (_%__match158006158007%_
                                                _%$%e125896126011%_
                                                _%$%hd125897126015%_
                                                _%$%tl125898126018%_))))
                                       (_%__match158006158007%_
                                        _%$%e125896126011%_
                                        _%$%hd125897126015%_
                                        _%$%tl125898126018%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g125891125933%_))))))))
                  (_%clause-e__0__147880147881%_
                   (lambda (_%clause126229%_)
                     (let ((_%options126232%_ '()))
                       (declare (not safe))
                       (_%clause-e__147877147879%_
                        _%clause126229%_
                        _%options126232%_))))
                  (_%clause-e125437%_
                   (lambda (_g162912_
                            #!optional
                            (_g162913_ '#!missing-argument))
                     (cond ((##eq? _g162913_ '#!missing-argument)
                            ((lambda (_%clause126229%_)
                               (let ()
                                 (declare (not safe))
                                 (_%clause-e__0__147880147881%_
                                  _%clause126229%_)))
                             _g162912_))
                           (else
                            ((lambda (_%clause126235%_ _%options126237%_)
                               (let ()
                                 (declare (not safe))
                                 (_%clause-e__147877147879%_
                                  _%clause126235%_
                                  _%options126237%_)))
                             _g162912_
                             _g162913_))))))
          (let* ((_%__stx158017158019%_ _%stx125432%_)
                 (_%$%g125441125490%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx158017158019%_))))
            (let ((_%__kont158020158021%_
                   (lambda (_%$%g125443125771%_)
                     (let* ((_%$%g125788125805%_
                             (lambda (_%$%g125789125801%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g125789125801%_)))
                            (_%$%g125787125864%_
                             (lambda (_%$%g125789125809%_)
                               (if (gx#stx-pair/null? _%$%g125789125809%_)
                                   (let ((_g162914_
                                          (gx#syntax-split-splice
                                           _%$%g125789125809%_
                                           '0)))
                                     (begin
                                       (let ((_g162915_
                                              (if (##values? _g162914_)
                                                  (##values-length _g162914_)
                                                  1)))
                                         (if (not (##fx= _g162915_ 2))
                                             (error "Context expects 2 values"
                                                    _g162915_)))
                                       (let ((_%$%target125791125812%_
                                              (##values-ref _g162914_ 0))
                                             (_%$%tl125793125815%_
                                              (##values-ref _g162914_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl125793125815%_)
                                             (letrec ((_%$%loop125794125818%_
                                                       (lambda (_%$%hd125792125822%_
                                                                _%$%clause125798125825%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd125792125822%_)
                                                             (let ((_%$%e125795125827%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd125792125822%_)))
                       (let ((_%$%lp-hd125796125831%_
                              (##car _%$%e125795125827%_))
                             (_%$%lp-tl125797125834%_
                              (##cdr _%$%e125795125827%_)))
                         (let ((__tmp162916
                                (cons _%$%lp-hd125796125831%_
                                      _%$%clause125798125825%_)))
                           (declare (not safe))
                           (_%$%loop125794125818%_
                            _%$%lp-tl125797125834%_
                            __tmp162916))))
                     (let ((_%$%clause125799125837%_
                            (reverse _%$%clause125798125825%_)))
                       (cons (gx#datum->syntax '#f 'case-lambda)
                             (foldr (lambda (_%$%g125855125858%_
                                             _%$%g125856125861%_)
                                      (cons _%$%g125855125858%_
                                            _%$%g125856125861%_))
                                    '()
                                    _%$%clause125799125837%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop125794125818%_
                                                  _%$%target125791125812%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g125788125805%_
                                                _%$%g125789125809%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g125788125805%_
                                      _%$%g125789125809%_)))))
                            (__tmp162917
                             (gx#stx-map
                              (lambda (_%$%g125867125869%_)
                                (let ((__tmp162918
                                       (cons (gx#datum->syntax
                                              '#f
                                              'quantified-entry)
                                             '())))
                                  (declare (not safe))
                                  (_%clause-e__147877147879%_
                                   _%$%g125867125869%_
                                   __tmp162918)))
                              (foldr (lambda (_%$%g125872125875%_
                                              _%$%g125873125878%_)
                                       (cons _%$%g125872125875%_
                                             _%$%g125873125878%_))
                                     '()
                                     _%$%g125443125771%_))))
                       (declare (not safe))
                       (_%$%g125787125864%_ __tmp162917))))
                  (_%__kont158024158025%_
                   (lambda (_%$%g125459125605%_)
                     (let* ((_%$%g125628125645%_
                             (lambda (_%$%g125629125641%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g125629125641%_)))
                            (_%$%g125627125704%_
                             (lambda (_%$%g125629125649%_)
                               (if (gx#stx-pair/null? _%$%g125629125649%_)
                                   (let ((_g162919_
                                          (gx#syntax-split-splice
                                           _%$%g125629125649%_
                                           '0)))
                                     (begin
                                       (let ((_g162920_
                                              (if (##values? _g162919_)
                                                  (##values-length _g162919_)
                                                  1)))
                                         (if (not (##fx= _g162920_ 2))
                                             (error "Context expects 2 values"
                                                    _g162920_)))
                                       (let ((_%$%target125631125652%_
                                              (##values-ref _g162919_ 0))
                                             (_%$%tl125633125655%_
                                              (##values-ref _g162919_ 1)))
                                         (if (gx#stx-null?
                                              _%$%tl125633125655%_)
                                             (letrec ((_%$%loop125634125658%_
                                                       (lambda (_%$%hd125632125662%_
                                                                _%$%clause125638125665%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd125632125662%_)
                                                             (let ((_%$%e125635125667%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd125632125662%_)))
                       (let ((_%$%lp-hd125636125671%_
                              (##car _%$%e125635125667%_))
                             (_%$%lp-tl125637125674%_
                              (##cdr _%$%e125635125667%_)))
                         (let ((__tmp162921
                                (cons _%$%lp-hd125636125671%_
                                      _%$%clause125638125665%_)))
                           (declare (not safe))
                           (_%$%loop125634125658%_
                            _%$%lp-tl125637125674%_
                            __tmp162921))))
                     (let ((_%$%clause125639125677%_
                            (reverse _%$%clause125638125665%_)))
                       (cons (gx#datum->syntax '#f 'case-lambda)
                             (foldr (lambda (_%$%g125695125698%_
                                             _%$%g125696125701%_)
                                      (cons _%$%g125695125698%_
                                            _%$%g125696125701%_))
                                    '()
                                    _%$%clause125639125677%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop125634125658%_
                                                  _%$%target125631125652%_
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g125628125645%_
                                                _%$%g125629125649%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g125628125645%_
                                      _%$%g125629125649%_)))))
                            (__tmp162922
                             (map _%clause-e125437%_
                                  (foldr (lambda (_%$%g125707125710%_
                                                  _%$%g125708125713%_)
                                           (cons _%$%g125707125710%_
                                                 _%$%g125708125713%_))
                                         '()
                                         _%$%g125459125605%_))))
                       (declare (not safe))
                       (_%$%g125627125704%_ __tmp162922))))
                  (_%__kont158028158029%_
                   (lambda (_%$%g125472125535%_)
                     (cons (gx#datum->syntax '#f 'case-lambda)
                           (foldr (lambda (_%$%g125551125554%_
                                           _%$%g125552125557%_)
                                    (cons _%$%g125551125554%_
                                          _%$%g125552125557%_))
                                  '()
                                  _%$%g125472125535%_)))))
              (let* ((_%__match158084158085%_
                      (lambda (_%$%e125473125497%_
                               _%$%hd125474125501%_
                               _%$%tl125475125504%_
                               _%__splice158030158031%_
                               _%$%target125476125507%_
                               _%$%tl125478125510%_)
                        (letrec ((_%$%loop125479125513%_
                                  (lambda (_%$%hd125477125517%_
                                           _%$%clause125483125520%_)
                                    (if (gx#stx-pair? _%$%hd125477125517%_)
                                        (let ((_%$%e125480125522%_
                                               (gx#syntax-e
                                                _%$%hd125477125517%_)))
                                          (let ((_%$%lp-tl125482125529%_
                                                 (##cdr _%$%e125480125522%_))
                                                (_%$%lp-hd125481125526%_
                                                 (##car _%$%e125480125522%_)))
                                            (let ((__tmp162923
                                                   (cons _%$%lp-hd125481125526%_
                                                         _%$%clause125483125520%_)))
                                              (declare (not safe))
                                              (_%$%loop125479125513%_
                                               _%$%lp-tl125482125529%_
                                               __tmp162923))))
                                        (let ((_%$%clause125484125532%_
                                               (reverse _%$%clause125483125520%_)))
                                          (_%__kont158028158029%_
                                           _%$%clause125484125532%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop125479125513%_
                             _%$%target125476125507%_
                             '())))))
                     (_%__match158070158071%_
                      (lambda (_%$%e125460125567%_
                               _%$%hd125461125571%_
                               _%$%tl125462125574%_
                               _%__splice158026158027%_
                               _%$%target125463125577%_
                               _%$%tl125465125580%_)
                        (letrec ((_%$%loop125466125583%_
                                  (lambda (_%$%hd125464125587%_
                                           _%$%clause125470125590%_)
                                    (if (gx#stx-pair? _%$%hd125464125587%_)
                                        (let ((_%$%e125467125592%_
                                               (gx#syntax-e
                                                _%$%hd125464125587%_)))
                                          (let ((_%$%lp-tl125469125599%_
                                                 (##cdr _%$%e125467125592%_))
                                                (_%$%lp-hd125468125596%_
                                                 (##car _%$%e125467125592%_)))
                                            (let ((__tmp162924
                                                   (cons _%$%lp-hd125468125596%_
                                                         _%$%clause125470125590%_)))
                                              (declare (not safe))
                                              (_%$%loop125466125583%_
                                               _%$%lp-tl125469125599%_
                                               __tmp162924))))
                                        (let* ((_%$%clause125471125602%_
                                                (reverse _%$%clause125470125590%_))
                                               (_%$%g125459125605%_
                                                _%$%clause125471125602%_))
                                          (if (ormap _%is-clause-signature?125435%_
                                                     (foldr (lambda (_%$%g125619125622%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g125620125625%_)
                      (cons _%$%g125619125622%_ _%$%g125620125625%_))
                    '()
                    _%$%g125459125605%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont158024158025%_
                                               _%$%g125459125605%_)
                                              (_%__match158084158085%_
                                               _%$%e125460125567%_
                                               _%$%hd125461125571%_
                                               _%$%tl125462125574%_
                                               _%__splice158026158027%_
                                               _%$%target125463125577%_
                                               _%$%tl125465125580%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop125466125583%_
                             _%$%target125463125577%_
                             '())))))
                     (_%__match158062158063%_
                      (lambda (_%$%e125460125567%_
                               _%$%hd125461125571%_
                               _%$%tl125462125574%_)
                        (if (gx#stx-pair/null? _%$%tl125462125574%_)
                            (let ((_%__splice158026158027%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl125462125574%_
                                    '0)))
                              (let ((_%$%tl125465125580%_
                                     (##vector-ref
                                      _%__splice158026158027%_
                                      '1))
                                    (_%$%target125463125577%_
                                     (##vector-ref
                                      _%__splice158026158027%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl125465125580%_)
                                    (_%__match158070158071%_
                                     _%$%e125460125567%_
                                     _%$%hd125461125571%_
                                     _%$%tl125462125574%_
                                     _%__splice158026158027%_
                                     _%$%target125463125577%_
                                     _%$%tl125465125580%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g125441125490%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g125441125490%_)))))
                     (_%__match158056158057%_
                      (lambda (_%$%e125444125723%_
                               _%$%hd125445125727%_
                               _%$%tl125446125730%_
                               _%$%e125447125733%_
                               _%$%hd125448125737%_
                               _%$%tl125449125740%_
                               _%__splice158022158023%_
                               _%$%target125450125743%_
                               _%$%tl125452125746%_)
                        (letrec ((_%$%loop125453125749%_
                                  (lambda (_%$%hd125451125753%_
                                           _%$%clause125457125756%_)
                                    (if (gx#stx-pair? _%$%hd125451125753%_)
                                        (let ((_%$%e125454125758%_
                                               (gx#syntax-e
                                                _%$%hd125451125753%_)))
                                          (let ((_%$%lp-tl125456125765%_
                                                 (##cdr _%$%e125454125758%_))
                                                (_%$%lp-hd125455125762%_
                                                 (##car _%$%e125454125758%_)))
                                            (let ((__tmp162925
                                                   (cons _%$%lp-hd125455125762%_
                                                         _%$%clause125457125756%_)))
                                              (declare (not safe))
                                              (_%$%loop125453125749%_
                                               _%$%lp-tl125456125765%_
                                               __tmp162925))))
                                        (let ((_%$%clause125458125768%_
                                               (reverse _%$%clause125457125756%_)))
                                          (_%__kont158020158021%_
                                           _%$%clause125458125768%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop125453125749%_
                             _%$%target125450125743%_
                             '()))))))
                (if (gx#stx-pair? _%__stx158017158019%_)
                    (let ((_%$%e125444125723%_
                           (gx#syntax-e _%__stx158017158019%_)))
                      (let ((_%$%tl125446125730%_ (##cdr _%$%e125444125723%_))
                            (_%$%hd125445125727%_ (##car _%$%e125444125723%_)))
                        (if (gx#stx-pair? _%$%tl125446125730%_)
                            (let ((_%$%e125447125733%_
                                   (gx#syntax-e _%$%tl125446125730%_)))
                              (let ((_%$%tl125449125740%_
                                     (##cdr _%$%e125447125733%_))
                                    (_%$%hd125448125737%_
                                     (##car _%$%e125447125733%_)))
                                (if (gx#identifier? _%$%hd125448125737%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g162926_|
                                         _%$%hd125448125737%_)
                                        (if (gx#stx-pair/null?
                                             _%$%tl125449125740%_)
                                            (let ((_%__splice158022158023%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl125449125740%_
                                                    '0)))
                                              (let ((_%$%tl125452125746%_
                                                     (##vector-ref
                                                      _%__splice158022158023%_
                                                      '1))
                                                    (_%$%target125450125743%_
                                                     (##vector-ref
                                                      _%__splice158022158023%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl125452125746%_)
                                                    (_%__match158056158057%_
                                                     _%$%e125444125723%_
                                                     _%$%hd125445125727%_
                                                     _%$%tl125446125730%_
                                                     _%$%e125447125733%_
                                                     _%$%hd125448125737%_
                                                     _%$%tl125449125740%_
                                                     _%__splice158022158023%_
                                                     _%$%target125450125743%_
                                                     _%$%tl125452125746%_)
                                                    (_%__match158062158063%_
                                                     _%$%e125444125723%_
                                                     _%$%hd125445125727%_
                                                     _%$%tl125446125730%_))))
                                            (_%__match158062158063%_
                                             _%$%e125444125723%_
                                             _%$%hd125445125727%_
                                             _%$%tl125446125730%_))
                                        (_%__match158062158063%_
                                         _%$%e125444125723%_
                                         _%$%hd125445125727%_
                                         _%$%tl125446125730%_))
                                    (_%__match158062158063%_
                                     _%$%e125444125723%_
                                     _%$%hd125445125727%_
                                     _%$%tl125446125730%_))))
                            (_%__match158062158063%_
                             _%$%e125444125723%_
                             _%$%hd125445125727%_
                             _%$%tl125446125730%_))))
                    (let () (declare (not safe)) (_%$%g125441125490%_)))))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#@method|
      (lambda (_%stx126452%_)
        (let* ((_%__stx158087158089%_ _%stx126452%_)
               (_%$%g126456126501%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158087158089%_))))
          (let ((_%__kont158090158091%_
                 (lambda (_%$%g126458126653%_ _%$%g126459126655%_)
                   (let* ((_%str126672%_
                           (symbol->string (gx#stx-e _%$%g126459126655%_)))
                          (_%ix126675%_ (string-rindex _%str126672%_ '#\.))
                          (_%$%g126680126695%_
                           (lambda (_%$%g126681126691%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g126681126691%_)))
                          (_%$%g126679126751%_
                           (lambda (_%$%g126681126699%_)
                             (if (gx#stx-pair? _%$%g126681126699%_)
                                 (let ((_%$%e126684126702%_
                                        (gx#syntax-e _%$%g126681126699%_)))
                                   (let ((_%$%hd126685126706%_
                                          (##car _%$%e126684126702%_))
                                         (_%$%tl126686126709%_
                                          (##cdr _%$%e126684126702%_)))
                                     (if (gx#stx-pair? _%$%tl126686126709%_)
                                         (let ((_%$%e126687126712%_
                                                (gx#syntax-e
                                                 _%$%tl126686126709%_)))
                                           (let ((_%$%hd126688126716%_
                                                  (##car _%$%e126687126712%_))
                                                 (_%$%tl126689126719%_
                                                  (##cdr _%$%e126687126712%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl126689126719%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'call-method)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '%%ref-dotted)
                           (cons _%$%hd126685126706%_ '()))
                     (cons (cons (gx#datum->syntax '#f 'quote)
                                 (cons _%$%hd126688126716%_ '()))
                           (foldr (lambda (_%$%g126742126745%_
                                           _%$%g126743126748%_)
                                    (cons _%$%g126742126745%_
                                          _%$%g126743126748%_))
                                  '()
                                  _%$%g126458126653%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g126680126695%_
                                                    _%$%g126681126699%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g126680126695%_
                                            _%$%g126681126699%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g126680126695%_
                                    _%$%g126681126699%_)))))
                          (__tmp162927
                           (list (gx#stx-identifier
                                  _%$%g126459126655%_
                                  (substring _%str126672%_ '0 _%ix126675%_))
                                 (##string->symbol
                                  (substring
                                   _%str126672%_
                                   (fx1+ _%ix126675%_)
                                   (##string-length _%str126672%_))))))
                     (declare (not safe))
                     (_%$%g126679126751%_ __tmp162927))))
                (_%__kont158094158095%_
                 (lambda (_%$%g126475126566%_
                          _%$%g126476126568%_
                          _%$%g126477126569%_)
                   (cons (gx#datum->syntax '#f 'call-method)
                         (cons _%$%g126476126568%_
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g126477126569%_ '()))
                                     (foldr (lambda (_%$%g126589126592%_
                                                     _%$%g126590126595%_)
                                              (cons _%$%g126589126592%_
                                                    _%$%g126590126595%_))
                                            '()
                                            _%$%g126475126566%_)))))))
            (let* ((_%__match158144158145%_
                    (lambda (_%$%e126478126508%_
                             _%$%hd126479126512%_
                             _%$%tl126480126515%_
                             _%$%e126481126518%_
                             _%$%hd126482126522%_
                             _%$%tl126483126525%_
                             _%$%e126484126528%_
                             _%$%hd126485126532%_
                             _%$%tl126486126535%_
                             _%__splice158096158097%_
                             _%$%target126487126538%_
                             _%$%tl126489126541%_)
                      (letrec ((_%$%loop126490126544%_
                                (lambda (_%$%hd126488126548%_
                                         _%$%arg126494126551%_)
                                  (if (gx#stx-pair? _%$%hd126488126548%_)
                                      (let ((_%$%e126491126553%_
                                             (gx#syntax-e
                                              _%$%hd126488126548%_)))
                                        (let ((_%$%lp-tl126493126560%_
                                               (##cdr _%$%e126491126553%_))
                                              (_%$%lp-hd126492126557%_
                                               (##car _%$%e126491126553%_)))
                                          (let ((__tmp162928
                                                 (cons _%$%lp-hd126492126557%_
                                                       _%$%arg126494126551%_)))
                                            (declare (not safe))
                                            (_%$%loop126490126544%_
                                             _%$%lp-tl126493126560%_
                                             __tmp162928))))
                                      (let ((_%$%arg126495126563%_
                                             (reverse _%$%arg126494126551%_)))
                                        (let ((_%$%g126475126566%_
                                               _%$%arg126495126563%_)
                                              (_%$%g126476126568%_
                                               _%$%hd126485126532%_)
                                              (_%$%g126477126569%_
                                               _%$%hd126482126522%_))
                                          (if (gx#identifier?
                                               _%$%g126477126569%_)
                                              (_%__kont158094158095%_
                                               _%$%g126475126566%_
                                               _%$%g126476126568%_
                                               _%$%g126477126569%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g126456126501%_)))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126490126544%_
                           _%$%target126487126538%_
                           '())))))
                   (_%__match158130158131%_
                    (lambda (_%$%e126478126508%_
                             _%$%hd126479126512%_
                             _%$%tl126480126515%_
                             _%$%e126481126518%_
                             _%$%hd126482126522%_
                             _%$%tl126483126525%_)
                      (if (gx#stx-pair? _%$%tl126483126525%_)
                          (let ((_%$%e126484126528%_
                                 (gx#syntax-e _%$%tl126483126525%_)))
                            (let ((_%$%tl126486126535%_
                                   (##cdr _%$%e126484126528%_))
                                  (_%$%hd126485126532%_
                                   (##car _%$%e126484126528%_)))
                              (if (gx#stx-pair/null? _%$%tl126486126535%_)
                                  (let ((_%__splice158096158097%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl126486126535%_
                                          '0)))
                                    (let ((_%$%tl126489126541%_
                                           (##vector-ref
                                            _%__splice158096158097%_
                                            '1))
                                          (_%$%target126487126538%_
                                           (##vector-ref
                                            _%__splice158096158097%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl126489126541%_)
                                          (_%__match158144158145%_
                                           _%$%e126478126508%_
                                           _%$%hd126479126512%_
                                           _%$%tl126480126515%_
                                           _%$%e126481126518%_
                                           _%$%hd126482126522%_
                                           _%$%tl126483126525%_
                                           _%$%e126484126528%_
                                           _%$%hd126485126532%_
                                           _%$%tl126486126535%_
                                           _%__splice158096158097%_
                                           _%$%target126487126538%_
                                           _%$%tl126489126541%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g126456126501%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g126456126501%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g126456126501%_)))))
                   (_%__match158118158119%_
                    (lambda (_%$%e126460126605%_
                             _%$%hd126461126609%_
                             _%$%tl126462126612%_
                             _%$%e126463126615%_
                             _%$%hd126464126619%_
                             _%$%tl126465126622%_
                             _%__splice158092158093%_
                             _%$%target126466126625%_
                             _%$%tl126468126628%_)
                      (letrec ((_%$%loop126469126631%_
                                (lambda (_%$%hd126467126635%_
                                         _%$%arg126473126638%_)
                                  (if (gx#stx-pair? _%$%hd126467126635%_)
                                      (let ((_%$%e126470126640%_
                                             (gx#syntax-e
                                              _%$%hd126467126635%_)))
                                        (let ((_%$%lp-tl126472126647%_
                                               (##cdr _%$%e126470126640%_))
                                              (_%$%lp-hd126471126644%_
                                               (##car _%$%e126470126640%_)))
                                          (let ((__tmp162929
                                                 (cons _%$%lp-hd126471126644%_
                                                       _%$%arg126473126638%_)))
                                            (declare (not safe))
                                            (_%$%loop126469126631%_
                                             _%$%lp-tl126472126647%_
                                             __tmp162929))))
                                      (let ((_%$%arg126474126650%_
                                             (reverse _%$%arg126473126638%_)))
                                        (let ((_%$%g126458126653%_
                                               _%$%arg126474126650%_)
                                              (_%$%g126459126655%_
                                               _%$%hd126464126619%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#dotted-identifier?|
                                                 _%$%g126459126655%_))
                                              (_%__kont158090158091%_
                                               _%$%g126458126653%_
                                               _%$%g126459126655%_)
                                              (_%__match158130158131%_
                                               _%$%e126460126605%_
                                               _%$%hd126461126609%_
                                               _%$%tl126462126612%_
                                               _%$%e126463126615%_
                                               _%$%hd126464126619%_
                                               _%$%tl126465126622%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop126469126631%_
                           _%$%target126466126625%_
                           '()))))))
              (if (gx#stx-pair? _%__stx158087158089%_)
                  (let ((_%$%e126460126605%_
                         (gx#syntax-e _%__stx158087158089%_)))
                    (let ((_%$%tl126462126612%_ (##cdr _%$%e126460126605%_))
                          (_%$%hd126461126609%_ (##car _%$%e126460126605%_)))
                      (if (gx#stx-pair? _%$%tl126462126612%_)
                          (let ((_%$%e126463126615%_
                                 (gx#syntax-e _%$%tl126462126612%_)))
                            (let ((_%$%tl126465126622%_
                                   (##cdr _%$%e126463126615%_))
                                  (_%$%hd126464126619%_
                                   (##car _%$%e126463126615%_)))
                              (if (gx#stx-pair/null? _%$%tl126465126622%_)
                                  (let ((_%__splice158092158093%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl126465126622%_
                                          '0)))
                                    (let ((_%$%tl126468126628%_
                                           (##vector-ref
                                            _%__splice158092158093%_
                                            '1))
                                          (_%$%target126466126625%_
                                           (##vector-ref
                                            _%__splice158092158093%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl126468126628%_)
                                          (_%__match158118158119%_
                                           _%$%e126460126605%_
                                           _%$%hd126461126609%_
                                           _%$%tl126462126612%_
                                           _%$%e126463126615%_
                                           _%$%hd126464126619%_
                                           _%$%tl126465126622%_
                                           _%__splice158092158093%_
                                           _%$%target126466126625%_
                                           _%$%tl126468126628%_)
                                          (_%__match158130158131%_
                                           _%$%e126460126605%_
                                           _%$%hd126461126609%_
                                           _%$%tl126462126612%_
                                           _%$%e126463126615%_
                                           _%$%hd126464126619%_
                                           _%$%tl126465126622%_))))
                                  (_%__match158130158131%_
                                   _%$%e126460126605%_
                                   _%$%hd126461126609%_
                                   _%$%tl126462126612%_
                                   _%$%e126463126615%_
                                   _%$%hd126464126619%_
                                   _%$%tl126465126622%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g126456126501%_)))))
                  (let () (declare (not safe)) (_%$%g126456126501%_))))))))
    (define |gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
      (lambda (_%stx126761%_ _%form126763%_)
        (letrec ((_%head?126765%_
                  (lambda (_%hd127656%_)
                    (let* ((_%__stx158147158149%_ _%hd127656%_)
                           (_%$%g127660127671%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158147158149%_))))
                      (let ((_%__kont158150158151%_
                             (lambda (_%$%g127662127699%_)
                               (gx#stx-andmap
                                gx#identifier?
                                _%$%g127662127699%_)))
                            (_%__kont158152158153%_
                             (lambda () (gx#identifier? _%hd127656%_))))
                        (if (gx#stx-pair? _%__stx158147158149%_)
                            (let ((_%$%e127663127689%_
                                   (gx#syntax-e _%__stx158147158149%_)))
                              (let ((_%$%tl127665127696%_
                                     (##cdr _%$%e127663127689%_))
                                    (_%$%hd127664127693%_
                                     (##car _%$%e127663127689%_)))
                                (if (gx#identifier? _%$%hd127664127693%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/contract~TypedDefinitions[1]#_g162930_|
                                         _%$%hd127664127693%_)
                                        (_%__kont158150158151%_
                                         _%$%tl127665127696%_)
                                        (_%__kont158152158153%_))
                                    (_%__kont158152158153%_))))
                            (_%__kont158152158153%_))))))
                 (_%declared-binding126767%_
                  (lambda (_%clause127448%_
                           _%id127450%_
                           _%expr127451%_
                           _%contract127452%_
                           _%properties127453%_)
                    (let* ((_%$%g127455127474%_
                            (lambda (_%$%g127456127470%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g127456127470%_)))
                           (_%$%g127454127652%_
                            (lambda (_%$%g127456127478%_)
                              (if (gx#stx-pair? _%$%g127456127478%_)
                                  (let ((_%$%e127460127481%_
                                         (gx#syntax-e _%$%g127456127478%_)))
                                    (let ((_%$%hd127461127485%_
                                           (##car _%$%e127460127481%_))
                                          (_%$%tl127462127488%_
                                           (##cdr _%$%e127460127481%_)))
                                      (if (gx#stx-pair? _%$%tl127462127488%_)
                                          (let ((_%$%e127463127491%_
                                                 (gx#syntax-e
                                                  _%$%tl127462127488%_)))
                                            (let ((_%$%hd127464127495%_
                                                   (##car _%$%e127463127491%_))
                                                  (_%$%tl127465127498%_
                                                   (##cdr _%$%e127463127491%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl127465127498%_)
                                                  (let ((_%$%e127466127501%_
                                                         (gx#syntax-e
                                                          _%$%tl127465127498%_)))
                                                    (let ((_%$%hd127467127505%_
                                                           (##car _%$%e127466127501%_))
                                                          (_%$%tl127468127508%_
                                                           (##cdr _%$%e127466127501%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl127468127508%_)
                                                          (let* ((_%__stx158167158169%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                             _%contract127452%_)))
                         (_%$%g127535127550%_
                          (lambda ()
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx158167158169%_))))
                    (let ((_%__kont158170158171%_
                           (lambda ()
                             (cons (cons _%$%hd127461127485%_ '())
                                   (cons _%$%hd127464127495%_
                                         _%$%hd127467127505%_))))
                          (_%__kont158172158173%_
                           (lambda (_%$%g127537127588%_ _%$%g127538127590%_)
                             (let* ((_%$%g127606127614%_
                                     (lambda (_%$%g127607127610%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g127607127610%_)))
                                    (_%$%g127605127633%_
                                     (lambda (_%$%g127607127618%_)
                                       (cons (cons _%$%hd127461127485%_ '())
                                             (cons (cons _%$%g127538127590%_
                                                         (cons _%$%hd127464127495%_
                                                               (cons _%$%g127607127618%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons 'type:
                                                         (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'quote)
                             (cons _%$%g127607127618%_ '()))
                       _%$%hd127467127505%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (__tmp162931
                                     (let ()
                                       (declare (not safe))
                                       (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                        _%stx126761%_
                                        _%$%g127537127588%_))))
                               (declare (not safe))
                               (_%$%g127605127633%_ __tmp162931))))
                          (_%__kont158174158175%_
                           (lambda ()
                             (gx#raise-syntax-error
                              '#f
                              '"Expected : Type or :- Type after the binding expression or predicate"
                              _%stx126761%_
                              _%clause127448%_))))
                      (let* ((_%__match158192158193%_
                              (lambda (_%$%e127539127568%_
                                       _%$%hd127540127572%_
                                       _%$%tl127541127575%_
                                       _%$%e127542127578%_
                                       _%$%hd127543127582%_
                                       _%$%tl127544127585%_)
                                (let ((_%$%g127537127588%_
                                       _%$%hd127543127582%_)
                                      (_%$%g127538127590%_
                                       _%$%hd127540127572%_))
                                  (if (and (gx#identifier? _%$%g127538127590%_)
                                           (member _%$%g127538127590%_
                                                   '(: :-)
                                                   gx#free-identifier=?))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont158172158173%_
                                         _%$%g127537127588%_
                                         _%$%g127538127590%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont158174158175%_))))))
                             (_%$%g127533127637%_
                              (lambda ()
                                (if (gx#stx-pair? _%__stx158167158169%_)
                                    (let ((_%$%e127539127568%_
                                           (gx#syntax-e
                                            _%__stx158167158169%_)))
                                      (let ((_%$%tl127541127575%_
                                             (##cdr _%$%e127539127568%_))
                                            (_%$%hd127540127572%_
                                             (##car _%$%e127539127568%_)))
                                        (if (gx#stx-pair? _%$%tl127541127575%_)
                                            (let ((_%$%e127542127578%_
                                                   (gx#syntax-e
                                                    _%$%tl127541127575%_)))
                                              (let ((_%$%tl127544127585%_
                                                     (##cdr _%$%e127542127578%_))
                                                    (_%$%hd127543127582%_
                                                     (##car _%$%e127542127578%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl127544127585%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__match158192158193%_
                                                       _%$%e127539127568%_
                                                       _%$%hd127540127572%_
                                                       _%$%tl127541127575%_
                                                       _%$%e127542127578%_
                                                       _%$%hd127543127582%_
                                                       _%$%tl127544127585%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont158174158175%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont158174158175%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont158174158175%_))))))
                        (if (gx#stx-null? _%__stx158167158169%_)
                            (let ()
                              (declare (not safe))
                              (_%__kont158170158171%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g127533127637%_))))))
                  (let ()
                    (declare (not safe))
                    (_%$%g127455127474%_ _%$%g127456127478%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g127455127474%_
                                                     _%$%g127456127478%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g127455127474%_
                                             _%$%g127456127478%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g127455127474%_
                                     _%$%g127456127478%_)))))
                           (__tmp162932
                            (list _%id127450%_
                                  _%expr127451%_
                                  _%properties127453%_)))
                      (declare (not safe))
                      (_%$%g127454127652%_ __tmp162932))))
                 (_%add-binding126768%_
                  (lambda (_%clause127096%_ _%rest127098%_)
                    (let* ((_%__stx158195158197%_ _%clause127096%_)
                           (_%$%g127104127155%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158195158197%_))))
                      (let ((_%__kont158198158199%_
                             (lambda (_%$%g127106127390%_
                                      _%$%g127107127392%_
                                      _%$%g127108127393%_
                                      _%$%g127109127394%_)
                               (let* ((_%$%g127413127421%_
                                       (lambda (_%$%g127414127417%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g127414127417%_)))
                                      (_%$%g127412127440%_
                                       (lambda (_%$%g127414127425%_)
                                         (cons (cons (cons _%$%g127414127425%_
                                                           '())
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'lambda)
                         (cons (cons (gx#datum->syntax '#f 'value) '())
                               (cons (cons (gx#datum->syntax '#f ':~)
                                           (cons (gx#datum->syntax '#f 'value)
                                                 (cons _%$%g127107127392%_
                                                       '())))
                                     '())))
                   '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons (let ((__tmp162934
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           ':~)
                          (cons _%$%g127108127393%_
                                (cons _%$%g127107127392%_ '()))))
                   (__tmp162933
                    (cons 'check-assignment:
                          (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                      (cons _%$%g127414127425%_ '()))
                                '()))))
               (declare (not safe))
               (_%declared-binding126767%_
                _%clause127096%_
                _%$%g127109127394%_
                __tmp162934
                _%$%g127106127390%_
                __tmp162933))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%rest127098%_))))
                                      (__tmp162935
                                       (gx#genident _%$%g127109127394%_)))
                                 (declare (not safe))
                                 (_%$%g127412127440%_ __tmp162935))))
                            (_%__kont158200158201%_
                             (lambda (_%$%g127122127326%_ _%$%g127123127328%_)
                               (cons (cons _%$%g127123127328%_
                                           (cons _%$%g127122127326%_ '()))
                                     _%rest127098%_)))
                            (_%__kont158202158203%_
                             (lambda (_%$%g127133127239%_ _%$%g127134127241%_)
                               (let ((_%type127254%_
                                      (if (memq (gx#stx-e _%form126763%_)
                                                '(letrec-values letrec*-values))
                                          '#f
                                          (let ()
                                            (declare (not safe))
                                            (|gerbil/core/contract~Using[1]#shallow-type|
                                             _%$%g127133127239%_)))))
                                 (if _%type127254%_
                                     (let* ((_%$%g127257127265%_
                                             (lambda (_%$%g127258127261%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g127258127261%_)))
                                            (_%$%g127256127285%_
                                             (lambda (_%$%g127258127269%_)
                                               (cons (cons (cons _%$%g127134127241%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons _%$%g127133127239%_
                         (cons 'inferred-type:
                               (cons (cons (gx#datum->syntax '#f 'quote)
                                           (cons _%$%g127258127269%_ '()))
                                     '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%rest127098%_))))
                                       (declare (not safe))
                                       (_%$%g127256127285%_ _%type127254%_))
                                     (cons (cons (cons _%$%g127134127241%_ '())
                                                 (cons _%$%g127133127239%_
                                                       '()))
                                           _%rest127098%_)))))
                            (_%__kont158204158205%_
                             (lambda (_%$%g127141127193%_
                                      _%$%g127142127195%_
                                      _%$%g127143127196%_)
                               (cons (let ()
                                       (declare (not safe))
                                       (_%declared-binding126767%_
                                        _%clause127096%_
                                        _%$%g127143127196%_
                                        _%$%g127142127195%_
                                        _%$%g127141127193%_
                                        '()))
                                     _%rest127098%_)))
                            (_%__kont158206158207%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Expected a name and initializer, optionally followed by a contract, or a values binding"
                                _%stx126761%_
                                _%clause127096%_))))
                        (let* ((_%__match158286158287%_
                                (lambda (_%$%e127144127173%_
                                         _%$%hd127145127177%_
                                         _%$%tl127146127180%_
                                         _%$%e127147127183%_
                                         _%$%hd127148127187%_
                                         _%$%tl127149127190%_)
                                  (let ((_%$%g127141127193%_
                                         _%$%tl127149127190%_)
                                        (_%$%g127142127195%_
                                         _%$%hd127148127187%_)
                                        (_%$%g127143127196%_
                                         _%$%hd127145127177%_))
                                    (if (gx#identifier? _%$%g127143127196%_)
                                        (_%__kont158204158205%_
                                         _%$%g127141127193%_
                                         _%$%g127142127195%_
                                         _%$%g127143127196%_)
                                        (_%__kont158206158207%_)))))
                               (_%__match158274158275%_
                                (lambda (_%$%e127135127219%_
                                         _%$%hd127136127223%_
                                         _%$%tl127137127226%_
                                         _%$%e127138127229%_
                                         _%$%hd127139127233%_
                                         _%$%tl127140127236%_)
                                  (let ((_%$%g127133127239%_
                                         _%$%hd127139127233%_)
                                        (_%$%g127134127241%_
                                         _%$%hd127136127223%_))
                                    (if (gx#identifier? _%$%g127134127241%_)
                                        (_%__kont158202158203%_
                                         _%$%g127133127239%_
                                         _%$%g127134127241%_)
                                        (_%__match158286158287%_
                                         _%$%e127135127219%_
                                         _%$%hd127136127223%_
                                         _%$%tl127137127226%_
                                         _%$%e127138127229%_
                                         _%$%hd127139127233%_
                                         _%$%tl127140127236%_)))))
                               (_%__match158266158267%_
                                (lambda (_%$%e127135127219%_
                                         _%$%hd127136127223%_
                                         _%$%tl127137127226%_)
                                  (if (gx#stx-pair? _%$%tl127137127226%_)
                                      (let ((_%$%e127138127229%_
                                             (gx#syntax-e
                                              _%$%tl127137127226%_)))
                                        (let ((_%$%tl127140127236%_
                                               (##cdr _%$%e127138127229%_))
                                              (_%$%hd127139127233%_
                                               (##car _%$%e127138127229%_)))
                                          (if (gx#stx-null?
                                               _%$%tl127140127236%_)
                                              (_%__match158274158275%_
                                               _%$%e127135127219%_
                                               _%$%hd127136127223%_
                                               _%$%tl127137127226%_
                                               _%$%e127138127229%_
                                               _%$%hd127139127233%_
                                               _%$%tl127140127236%_)
                                              (_%__match158286158287%_
                                               _%$%e127135127219%_
                                               _%$%hd127136127223%_
                                               _%$%tl127137127226%_
                                               _%$%e127138127229%_
                                               _%$%hd127139127233%_
                                               _%$%tl127140127236%_))))
                                      (_%__kont158206158207%_))))
                               (_%__match158260158261%_
                                (lambda (_%$%e127124127296%_
                                         _%$%hd127125127300%_
                                         _%$%tl127126127303%_
                                         _%$%e127127127306%_
                                         _%$%hd127128127310%_
                                         _%$%tl127129127313%_
                                         _%$%e127130127316%_
                                         _%$%hd127131127320%_
                                         _%$%tl127132127323%_)
                                  (let ((_%$%g127122127326%_
                                         _%$%hd127131127320%_)
                                        (_%$%g127123127328%_
                                         _%$%tl127129127313%_))
                                    (if (gx#stx-andmap
                                         gx#identifier?
                                         _%$%g127123127328%_)
                                        (_%__kont158200158201%_
                                         _%$%g127122127326%_
                                         _%$%g127123127328%_)
                                        (_%__match158274158275%_
                                         _%$%e127124127296%_
                                         _%$%hd127125127300%_
                                         _%$%tl127126127303%_
                                         _%$%e127130127316%_
                                         _%$%hd127131127320%_
                                         _%$%tl127132127323%_)))))
                               (_%__match158242158243%_
                                (lambda (_%$%e127124127296%_
                                         _%$%hd127125127300%_
                                         _%$%tl127126127303%_)
                                  (if (gx#stx-pair? _%$%hd127125127300%_)
                                      (let ((_%$%e127127127306%_
                                             (gx#syntax-e
                                              _%$%hd127125127300%_)))
                                        (let ((_%$%tl127129127313%_
                                               (##cdr _%$%e127127127306%_))
                                              (_%$%hd127128127310%_
                                               (##car _%$%e127127127306%_)))
                                          (if (gx#identifier?
                                               _%$%hd127128127310%_)
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/contract~TypedDefinitions[1]#_g162936_|
                                                   _%$%hd127128127310%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl127126127303%_)
                                                      (let ((_%$%e127130127316%_
                                                             (gx#syntax-e
                                                              _%$%tl127126127303%_)))
                                                        (let ((_%$%tl127132127323%_
                                                               (##cdr _%$%e127130127316%_))
                                                              (_%$%hd127131127320%_
                                                               (##car _%$%e127130127316%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl127132127323%_)
                                                              (_%__match158260158261%_
                                                               _%$%e127124127296%_
                                                               _%$%hd127125127300%_
                                                               _%$%tl127126127303%_
                                                               _%$%e127127127306%_
                                                               _%$%hd127128127310%_
                                                               _%$%tl127129127313%_
                                                               _%$%e127130127316%_
                                                               _%$%hd127131127320%_
                                                               _%$%tl127132127323%_)
                                                              (_%__match158286158287%_
                                                               _%$%e127124127296%_
                                                               _%$%hd127125127300%_
                                                               _%$%tl127126127303%_
                                                               _%$%e127130127316%_
                                                               _%$%hd127131127320%_
                                                               _%$%tl127132127323%_))))
                                                      (_%__kont158206158207%_))
                                                  (_%__match158266158267%_
                                                   _%$%e127124127296%_
                                                   _%$%hd127125127300%_
                                                   _%$%tl127126127303%_))
                                              (_%__match158266158267%_
                                               _%$%e127124127296%_
                                               _%$%hd127125127300%_
                                               _%$%tl127126127303%_))))
                                      (_%__match158266158267%_
                                       _%$%e127124127296%_
                                       _%$%hd127125127300%_
                                       _%$%tl127126127303%_))))
                               (_%__match158236158237%_
                                (lambda (_%$%e127110127350%_
                                         _%$%hd127111127354%_
                                         _%$%tl127112127357%_
                                         _%$%e127113127360%_
                                         _%$%hd127114127364%_
                                         _%$%tl127115127367%_
                                         _%$%e127116127370%_
                                         _%$%hd127117127374%_
                                         _%$%tl127118127377%_
                                         _%$%e127119127380%_
                                         _%$%hd127120127384%_
                                         _%$%tl127121127387%_)
                                  (let ((_%$%g127106127390%_
                                         _%$%tl127121127387%_)
                                        (_%$%g127107127392%_
                                         _%$%hd127120127384%_)
                                        (_%$%g127108127393%_
                                         _%$%hd127114127364%_)
                                        (_%$%g127109127394%_
                                         _%$%hd127111127354%_))
                                    (if (gx#identifier? _%$%g127109127394%_)
                                        (_%__kont158198158199%_
                                         _%$%g127106127390%_
                                         _%$%g127107127392%_
                                         _%$%g127108127393%_
                                         _%$%g127109127394%_)
                                        (_%__match158242158243%_
                                         _%$%e127110127350%_
                                         _%$%hd127111127354%_
                                         _%$%tl127112127357%_))))))
                          (if (gx#stx-pair? _%__stx158195158197%_)
                              (let ((_%$%e127110127350%_
                                     (gx#syntax-e _%__stx158195158197%_)))
                                (let ((_%$%tl127112127357%_
                                       (##cdr _%$%e127110127350%_))
                                      (_%$%hd127111127354%_
                                       (##car _%$%e127110127350%_)))
                                  (if (gx#stx-pair? _%$%tl127112127357%_)
                                      (let ((_%$%e127113127360%_
                                             (gx#syntax-e
                                              _%$%tl127112127357%_)))
                                        (let ((_%$%tl127115127367%_
                                               (##cdr _%$%e127113127360%_))
                                              (_%$%hd127114127364%_
                                               (##car _%$%e127113127360%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl127115127367%_)
                                              (let ((_%$%e127116127370%_
                                                     (gx#syntax-e
                                                      _%$%tl127115127367%_)))
                                                (let ((_%$%tl127118127377%_
                                                       (##cdr _%$%e127116127370%_))
                                                      (_%$%hd127117127374%_
                                                       (##car _%$%e127116127370%_)))
                                                  (if (gx#identifier?
                                                       _%$%hd127117127374%_)
                                                      (if (gx#free-identifier=?
                                                           |gerbil/core/contract~TypedDefinitions[1]#_g162937_|
                                                           _%$%hd127117127374%_)
                                                          (if (gx#stx-pair?
                                                               _%$%tl127118127377%_)
                                                              (let ((_%$%e127119127380%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl127118127377%_)))
                        (let ((_%$%tl127121127387%_
                               (##cdr _%$%e127119127380%_))
                              (_%$%hd127120127384%_
                               (##car _%$%e127119127380%_)))
                          (_%__match158236158237%_
                           _%$%e127110127350%_
                           _%$%hd127111127354%_
                           _%$%tl127112127357%_
                           _%$%e127113127360%_
                           _%$%hd127114127364%_
                           _%$%tl127115127367%_
                           _%$%e127116127370%_
                           _%$%hd127117127374%_
                           _%$%tl127118127377%_
                           _%$%e127119127380%_
                           _%$%hd127120127384%_
                           _%$%tl127121127387%_)))
                      (_%__match158242158243%_
                       _%$%e127110127350%_
                       _%$%hd127111127354%_
                       _%$%tl127112127357%_))
                  (_%__match158242158243%_
                   _%$%e127110127350%_
                   _%$%hd127111127354%_
                   _%$%tl127112127357%_))
              (_%__match158242158243%_
               _%$%e127110127350%_
               _%$%hd127111127354%_
               _%$%tl127112127357%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match158242158243%_
                                               _%$%e127110127350%_
                                               _%$%hd127111127354%_
                                               _%$%tl127112127357%_))))
                                      (_%__match158242158243%_
                                       _%$%e127110127350%_
                                       _%$%hd127111127354%_
                                       _%$%tl127112127357%_))))
                              (_%__kont158206158207%_))))))))
          (let* ((_%$%g126770126798%_
                  (lambda (_%$%g126771126794%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g126771126794%_)))
                 (_%$%g126769127092%_
                  (lambda (_%$%g126771126802%_)
                    (if (gx#stx-pair? _%$%g126771126802%_)
                        (let ((_%$%e126775126805%_
                               (gx#syntax-e _%$%g126771126802%_)))
                          (let ((_%$%hd126776126809%_
                                 (##car _%$%e126775126805%_))
                                (_%$%tl126777126812%_
                                 (##cdr _%$%e126775126805%_)))
                            (if (gx#stx-pair? _%$%tl126777126812%_)
                                (let ((_%$%e126778126815%_
                                       (gx#syntax-e _%$%tl126777126812%_)))
                                  (let ((_%$%hd126779126819%_
                                         (##car _%$%e126778126815%_))
                                        (_%$%tl126780126822%_
                                         (##cdr _%$%e126778126815%_)))
                                    (if (gx#stx-pair? _%$%tl126780126822%_)
                                        (let ((_%$%e126781126825%_
                                               (gx#syntax-e
                                                _%$%tl126780126822%_)))
                                          (let ((_%$%hd126782126829%_
                                                 (##car _%$%e126781126825%_))
                                                (_%$%tl126783126832%_
                                                 (##cdr _%$%e126781126825%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl126783126832%_)
                                                (let ((_g162938_
                                                       (gx#syntax-split-splice
                                                        _%$%tl126783126832%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g162939_
                                                           (if (##values?
                                                                _g162938_)
                                                               (##values-length
                                                                _g162938_)
                                                               1)))
                                                      (if (not (##fx= _g162939_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g162939_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target126784126835%_
                                                           (##values-ref
                                                            _g162938_
                                                            0))
                                                          (_%$%tl126786126838%_
                                                           (##values-ref
                                                            _g162938_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl126786126838%_)
                                                          (letrec ((_%$%loop126787126841%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd126785126845%_
                                     _%$%rest126791126848%_)
                              (if (gx#stx-pair? _%$%hd126785126845%_)
                                  (let ((_%$%e126788126850%_
                                         (gx#syntax-e _%$%hd126785126845%_)))
                                    (let ((_%$%lp-hd126789126854%_
                                           (##car _%$%e126788126850%_))
                                          (_%$%lp-tl126790126857%_
                                           (##cdr _%$%e126788126850%_)))
                                      (let ((__tmp162940
                                             (cons _%$%lp-hd126789126854%_
                                                   _%$%rest126791126848%_)))
                                        (declare (not safe))
                                        (_%$%loop126787126841%_
                                         _%$%lp-tl126790126857%_
                                         __tmp162940))))
                                  (let* ((_%$%rest126792126860%_
                                          (reverse _%$%rest126791126848%_))
                                         (_%$%g126888126912%_
                                          (lambda (_%$%g126889126908%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g126889126908%_)))
                                         (_%$%g126887127005%_
                                          (lambda (_%$%g126889126916%_)
                                            (if (gx#stx-pair?
                                                 _%$%g126889126916%_)
                                                (let ((_%$%e126892126919%_
                                                       (gx#syntax-e
                                                        _%$%g126889126916%_)))
                                                  (let ((_%$%hd126893126923%_
                                                         (##car _%$%e126892126919%_))
                                                        (_%$%tl126894126926%_
                                                         (##cdr _%$%e126892126919%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl126894126926%_)
                                                        (let ((_%$%e126895126929%_
                                                               (gx#syntax-e
                                                                _%$%tl126894126926%_)))
                                                          (let ((_%$%hd126896126933%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e126895126929%_))
                        (_%$%tl126897126936%_ (##cdr _%$%e126895126929%_)))
                    (if (gx#stx-pair/null? _%$%hd126896126933%_)
                        (let ((_g162941_
                               (gx#syntax-split-splice
                                _%$%hd126896126933%_
                                '0)))
                          (begin
                            (let ((_g162942_
                                   (if (##values? _g162941_)
                                       (##values-length _g162941_)
                                       1)))
                              (if (not (##fx= _g162942_ 2))
                                  (error "Context expects 2 values"
                                         _g162942_)))
                            (let ((_%$%target126898126939%_
                                   (##values-ref _g162941_ 0))
                                  (_%$%tl126900126942%_
                                   (##values-ref _g162941_ 1)))
                              (if (gx#stx-null? _%$%tl126900126942%_)
                                  (letrec ((_%$%loop126901126945%_
                                            (lambda (_%$%hd126899126949%_
                                                     _%$%clause126905126952%_)
                                              (if (gx#stx-pair?
                                                   _%$%hd126899126949%_)
                                                  (let ((_%$%e126902126954%_
                                                         (gx#syntax-e
                                                          _%$%hd126899126949%_)))
                                                    (let ((_%$%lp-hd126903126958%_
                                                           (##car _%$%e126902126954%_))
                                                          (_%$%lp-tl126904126961%_
                                                           (##cdr _%$%e126902126954%_)))
                                                      (let ((__tmp162943
                                                             (cons _%$%lp-hd126903126958%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause126905126952%_)))
                (declare (not safe))
                (_%$%loop126901126945%_ _%$%lp-tl126904126961%_ __tmp162943))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%clause126906126964%_
                                                         (reverse _%$%clause126905126952%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl126897126936%_)
                                                        (cons _%$%hd126893126923%_
                                                              (cons (foldr (lambda (_%$%g126988126993%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                            _%$%g126989126996%_)
                                     (cons _%$%g126988126993%_
                                           _%$%g126989126996%_))
                                   '()
                                   _%$%clause126906126964%_)
                            (cons _%$%hd126782126829%_
                                  (foldr (lambda (_%$%g126990126999%_
                                                  _%$%g126991127002%_)
                                           (cons _%$%g126990126999%_
                                                 _%$%g126991127002%_))
                                         '()
                                         _%$%rest126792126860%_))))
                (let ()
                  (declare (not safe))
                  (_%$%g126888126912%_ _%$%g126889126916%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop126901126945%_
                                       _%$%target126898126939%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g126888126912%_
                                     _%$%g126889126916%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%g126888126912%_ _%$%g126889126916%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g126888126912%_ _%$%g126889126916%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g126888126912%_
                                                   _%$%g126889126916%_)))))
                                         (__tmp162944
                                          (list _%form126763%_
                                                (let* ((_%__stx158289158291%_
                                                        _%$%hd126779126819%_)
                                                       (_%$%g127010127027%_
                                                        (lambda ()
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%__stx158289158291%_))))
                                                  (let ((_%__kont158292158293%_
                                                         (lambda (_%$%g127012127071%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g127013127073%_
                          _%$%g127014127074%_)
                   (let ()
                     (declare (not safe))
                     (_%add-binding126768%_ _%$%hd126779126819%_ '()))))
                (_%__kont158294158295%_
                 (lambda (_%$%g127021127034%_)
                   (gx#stx-foldr
                    _%add-binding126768%_
                    '()
                    _%$%g127021127034%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let* ((_%$%g127009127044%_
                                                            (lambda ()
                                                              (let ((_%$%g127021127034%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%__stx158289158291%_))
                        (if (gx#stx-list? _%$%g127021127034%_)
                            (let ()
                              (declare (not safe))
                              (_%__kont158294158295%_ _%$%g127021127034%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g127010127027%_))))))
                   (_%__match158308158309%_
                    (lambda (_%$%e127015127051%_
                             _%$%hd127016127055%_
                             _%$%tl127017127058%_
                             _%$%e127018127061%_
                             _%$%hd127019127065%_
                             _%$%tl127020127068%_)
                      (let ((_%$%g127012127071%_ _%$%tl127020127068%_)
                            (_%$%g127013127073%_ _%$%hd127019127065%_)
                            (_%$%g127014127074%_ _%$%hd127016127055%_))
                        (if (let ()
                              (declare (not safe))
                              (_%head?126765%_ _%$%g127014127074%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont158292158293%_
                               _%$%g127012127071%_
                               _%$%g127013127073%_
                               _%$%g127014127074%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g127009127044%_)))))))
              (if (gx#stx-pair? _%__stx158289158291%_)
                  (let ((_%$%e127015127051%_
                         (gx#syntax-e _%__stx158289158291%_)))
                    (let ((_%$%tl127017127058%_ (##cdr _%$%e127015127051%_))
                          (_%$%hd127016127055%_ (##car _%$%e127015127051%_)))
                      (if (gx#stx-pair? _%$%tl127017127058%_)
                          (let ((_%$%e127018127061%_
                                 (gx#syntax-e _%$%tl127017127058%_)))
                            (let ((_%$%tl127020127068%_
                                   (##cdr _%$%e127018127061%_))
                                  (_%$%hd127019127065%_
                                   (##car _%$%e127018127061%_)))
                              (let ()
                                (declare (not safe))
                                (_%__match158308158309%_
                                 _%$%e127015127051%_
                                 _%$%hd127016127055%_
                                 _%$%tl127017127058%_
                                 _%$%e127018127061%_
                                 _%$%hd127019127065%_
                                 _%$%tl127020127068%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g127009127044%_)))))
                  (let () (declare (not safe)) (_%$%g127009127044%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (declare (not safe))
                                    (_%$%g126887127005%_ __tmp162944))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop126787126841%_ _%$%target126784126835%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g126770126798%_ _%$%g126771126802%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g126770126798%_
                                                   _%$%g126771126802%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g126770126798%_
                                           _%$%g126771126802%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g126770126798%_ _%$%g126771126802%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g126770126798%_ _%$%g126771126802%_))))))
            (declare (not safe))
            (_%$%g126769127092%_ _%stx126761%_)))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#let/c|
      (lambda (_%stx127718%_)
        (let* ((_%__stx158359158361%_ _%stx127718%_)
               (_%$%g127724127861%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158359158361%_))))
          (let ((_%__kont158362158363%_
                 (lambda (_%$%g127726128363%_
                          _%$%g127727128365%_
                          _%$%g127728128366%_
                          _%$%g127729128367%_
                          _%$%g127730128368%_
                          _%$%g127731128369%_)
                   (let* ((_%$%g128400128408%_
                           (lambda (_%$%g128401128404%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g128401128404%_)))
                          (_%$%g128399128435%_
                           (lambda (_%$%g128401128412%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (gx#datum->syntax '#f '@loop)
                                         (cons (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'letrec)
                                                           (cons (cons (cons _%$%g127731128369%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     (cons _%$%g128401128412%_ '()))
                               '())
                         (cons _%$%g127731128369%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (foldr (lambda (_%$%g128426128429%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g128427128432%_)
                      (cons _%$%g128426128429%_ _%$%g128427128432%_))
                    '()
                    _%$%g127729128367%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '())))))
                          (__tmp162945
                           (let _%loop128439%_ ((_%rest128442%_
                                                 (begin
                                                   (gx#syntax-check-splice-targets
                                                    _%$%g127728128366%_
                                                    _%$%g127730128368%_)
                                                   (foldr (lambda (_%$%g128718128724%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g128719128727%_
                           _%$%g128720128729%_)
                    (cons (cons _%$%g128719128727%_
                                (foldr (lambda (_%$%g128721128732%_
                                                _%$%g128722128735%_)
                                         (cons _%$%g128721128732%_
                                               _%$%g128722128735%_))
                                       '()
                                       _%$%g128718128724%_))
                          _%$%g128720128729%_))
                  '()
                  _%$%g127728128366%_
                  _%$%g127730128368%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%formals128444%_ '()))
                             (let* ((_%__stx158311158313%_ _%rest128442%_)
                                    (_%$%g128448128482%_
                                     (lambda ()
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx158311158313%_))))
                               (let ((_%__kont158314158315%_
                                      (lambda (_%$%g128450128700%_
                                               _%$%g128451128702%_)
                                        (let ((__tmp162946
                                               (cons _%$%g128451128702%_
                                                     _%formals128444%_)))
                                          (declare (not safe))
                                          (_%loop128439%_
                                           _%$%g128450128700%_
                                           __tmp162946))))
                                     (_%__kont158316158317%_
                                      (lambda (_%$%g128458128644%_
                                               _%$%g128459128646%_
                                               _%$%g128460128647%_)
                                        (let ((__tmp162947
                                               (cons (cons _%$%g128460128647%_
                                                           (foldr (lambda (_%$%g128664128667%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g128665128670%_)
                            (cons _%$%g128664128667%_ _%$%g128665128670%_))
                          '()
                          _%$%g128459128646%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%formals128444%_)))
                                          (declare (not safe))
                                          (_%loop128439%_
                                           _%$%g128458128644%_
                                           __tmp162947))))
                                     (_%__kont158320158321%_
                                      (lambda (_%$%g128476128489%_)
                                        (let* ((_%$%g128501128518%_
                                                (lambda (_%$%g128502128514%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g128502128514%_)))
                                               (_%$%g128500128585%_
                                                (lambda (_%$%g128502128522%_)
                                                  (if (gx#stx-pair/null?
                                                       _%$%g128502128522%_)
                                                      (let ((_g162948_
                                                             (gx#syntax-split-splice
                                                              _%$%g128502128522%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g162949_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g162948_)
                             (##values-length _g162948_)
                             1)))
                    (if (not (##fx= _g162949_ 2))
                        (error "Context expects 2 values" _g162949_)))
                  (let ((_%$%target128504128525%_ (##values-ref _g162948_ 0))
                        (_%$%tl128506128528%_ (##values-ref _g162948_ 1)))
                    (if (gx#stx-null? _%$%tl128506128528%_)
                        (letrec ((_%$%loop128507128531%_
                                  (lambda (_%$%hd128505128535%_
                                           _%$%formal128511128538%_)
                                    (if (gx#stx-pair? _%$%hd128505128535%_)
                                        (let ((_%$%e128508128540%_
                                               (gx#syntax-e
                                                _%$%hd128505128535%_)))
                                          (let ((_%$%lp-hd128509128544%_
                                                 (##car _%$%e128508128540%_))
                                                (_%$%lp-tl128510128547%_
                                                 (##cdr _%$%e128508128540%_)))
                                            (let ((__tmp162950
                                                   (cons _%$%lp-hd128509128544%_
                                                         _%$%formal128511128538%_)))
                                              (declare (not safe))
                                              (_%$%loop128507128531%_
                                               _%$%lp-tl128510128547%_
                                               __tmp162950))))
                                        (let ((_%$%formal128512128550%_
                                               (reverse _%$%formal128511128538%_)))
                                          (gx#stx-wrap-source
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  'lambda/c)
                                                 (cons (foldr (lambda (_%$%g128568128573%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g128569128576%_)
                        (cons _%$%g128568128573%_ _%$%g128569128576%_))
                      _%$%g128476128489%_
                      _%$%formal128512128550%_)
               (cons (gx#datum->syntax '#f '=>)
                     (cons _%$%g127727128365%_
                           (foldr (lambda (_%$%g128570128579%_
                                           _%$%g128571128582%_)
                                    (cons _%$%g128570128579%_
                                          _%$%g128571128582%_))
                                  '()
                                  _%$%g127726128363%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gx#stx-source _%stx127718%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop128507128531%_
                             _%$%target128504128525%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g128501128518%_ _%$%g128502128522%_))))))
              (let ()
                (declare (not safe))
                (_%$%g128501128518%_ _%$%g128502128522%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp162951
                                                (reverse! _%formals128444%_)))
                                          (declare (not safe))
                                          (_%$%g128500128585%_ __tmp162951)))))
                                 (let* ((_%__match158356158357%_
                                         (lambda (_%$%e128461128596%_
                                                  _%$%hd128462128600%_
                                                  _%$%tl128463128603%_
                                                  _%$%e128464128606%_
                                                  _%$%hd128465128610%_
                                                  _%$%tl128466128613%_
                                                  _%__splice158318158319%_
                                                  _%$%target128467128616%_
                                                  _%$%tl128469128619%_)
                                           (letrec ((_%$%loop128470128622%_
                                                     (lambda (_%$%hd128468128626%_
                                                              _%$%contract128474128629%_)
                                                       (if (gx#stx-pair?
                                                            _%$%hd128468128626%_)
                                                           (let ((_%$%e128471128631%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%hd128468128626%_)))
                     (let ((_%$%lp-tl128473128638%_
                            (##cdr _%$%e128471128631%_))
                           (_%$%lp-hd128472128635%_
                            (##car _%$%e128471128631%_)))
                       (let ((__tmp162952
                              (cons _%$%lp-hd128472128635%_
                                    _%$%contract128474128629%_)))
                         (declare (not safe))
                         (_%$%loop128470128622%_
                          _%$%lp-tl128473128638%_
                          __tmp162952))))
                   (let ((_%$%contract128475128641%_
                          (reverse _%$%contract128474128629%_)))
                     (_%__kont158316158317%_
                      _%$%tl128463128603%_
                      _%$%contract128475128641%_
                      _%$%hd128465128610%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop128470128622%_
                                                _%$%target128467128616%_
                                                '())))))
                                        (_%__match158348158349%_
                                         (lambda (_%$%e128461128596%_
                                                  _%$%hd128462128600%_
                                                  _%$%tl128463128603%_
                                                  _%$%e128464128606%_
                                                  _%$%hd128465128610%_
                                                  _%$%tl128466128613%_)
                                           (if (gx#stx-pair/null?
                                                _%$%tl128466128613%_)
                                               (let ((_%__splice158318158319%_
                                                      (gx#syntax-split-splice->vector
                                                       _%$%tl128466128613%_
                                                       '0)))
                                                 (let ((_%$%tl128469128619%_
                                                        (##vector-ref
                                                         _%__splice158318158319%_
                                                         '1))
                                                       (_%$%target128467128616%_
                                                        (##vector-ref
                                                         _%__splice158318158319%_
                                                         '0)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128469128619%_)
                                                       (_%__match158356158357%_
                                                        _%$%e128461128596%_
                                                        _%$%hd128462128600%_
                                                        _%$%tl128463128603%_
                                                        _%$%e128464128606%_
                                                        _%$%hd128465128610%_
                                                        _%$%tl128466128613%_
                                                        _%__splice158318158319%_
                                                        _%$%target128467128616%_
                                                        _%$%tl128469128619%_)
                                                       (_%__kont158320158321%_
                                                        _%__stx158311158313%_))))
                                               (_%__kont158320158321%_
                                                _%__stx158311158313%_))))
                                        (_%__match158336158337%_
                                         (lambda (_%$%e128452128680%_
                                                  _%$%hd128453128684%_
                                                  _%$%tl128454128687%_
                                                  _%$%e128455128690%_
                                                  _%$%hd128456128694%_
                                                  _%$%tl128457128697%_)
                                           (let ((_%$%g128450128700%_
                                                  _%$%tl128454128687%_)
                                                 (_%$%g128451128702%_
                                                  _%$%hd128456128694%_))
                                             (if (gx#identifier?
                                                  _%$%g128451128702%_)
                                                 (_%__kont158314158315%_
                                                  _%$%g128450128700%_
                                                  _%$%g128451128702%_)
                                                 (_%__match158348158349%_
                                                  _%$%e128452128680%_
                                                  _%$%hd128453128684%_
                                                  _%$%tl128454128687%_
                                                  _%$%e128455128690%_
                                                  _%$%hd128456128694%_
                                                  _%$%tl128457128697%_))))))
                                   (if (gx#stx-pair? _%__stx158311158313%_)
                                       (let ((_%$%e128452128680%_
                                              (gx#syntax-e
                                               _%__stx158311158313%_)))
                                         (let ((_%$%tl128454128687%_
                                                (##cdr _%$%e128452128680%_))
                                               (_%$%hd128453128684%_
                                                (##car _%$%e128452128680%_)))
                                           (if (gx#stx-pair?
                                                _%$%hd128453128684%_)
                                               (let ((_%$%e128455128690%_
                                                      (gx#syntax-e
                                                       _%$%hd128453128684%_)))
                                                 (let ((_%$%tl128457128697%_
                                                        (##cdr _%$%e128455128690%_))
                                                       (_%$%hd128456128694%_
                                                        (##car _%$%e128455128690%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl128457128697%_)
                                                       (_%__match158336158337%_
                                                        _%$%e128452128680%_
                                                        _%$%hd128453128684%_
                                                        _%$%tl128454128687%_
                                                        _%$%e128455128690%_
                                                        _%$%hd128456128694%_
                                                        _%$%tl128457128697%_)
                                                       (_%__match158348158349%_
                                                        _%$%e128452128680%_
                                                        _%$%hd128453128684%_
                                                        _%$%tl128454128687%_
                                                        _%$%e128455128690%_
                                                        _%$%hd128456128694%_
                                                        _%$%tl128457128697%_))))
                                               (_%__kont158320158321%_
                                                _%__stx158311158313%_))))
                                       (_%__kont158320158321%_
                                        _%__stx158311158313%_))))))))
                     (declare (not safe))
                     (_%$%g128399128435%_ __tmp162945))))
                (_%__kont158368158369%_
                 (lambda (_%$%g127784128115%_
                          _%$%g127785128117%_
                          _%$%g127786128118%_
                          _%$%g127787128119%_
                          _%$%g127788128120%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons _%$%g127788128120%_
                               (cons (begin
                                       (gx#syntax-check-splice-targets
                                        _%$%g127785128117%_
                                        _%$%g127786128118%_
                                        _%$%g127787128119%_)
                                       (foldr (lambda (_%$%g128167128176%_
                                                       _%$%g128168128179%_
                                                       _%$%g128169128181%_
                                                       _%$%g128170128183%_)
                                                (cons (cons _%$%g128169128181%_
                                                            (cons _%$%g128168128179%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g128171128186%_
                                          _%$%g128172128189%_)
                                   (cons _%$%g128171128186%_
                                         _%$%g128172128189%_))
                                 '()
                                 _%$%g128167128176%_)))
              _%$%g128170128183%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%g127785128117%_
                                              _%$%g127786128118%_
                                              _%$%g127787128119%_))
                                     (cons (gx#datum->syntax '#f '=>)
                                           (cons '#f
                                                 (foldr (lambda (_%$%g128173128192%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g128174128195%_)
                  (cons _%$%g128173128192%_ _%$%g128174128195%_))
                '()
                _%$%g127784128115%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (_%__kont158374158375%_
                 (lambda (_%$%g127835127937%_
                          _%$%g127836127939%_
                          _%$%g127837127940%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons _%$%g127837127940%_
                               (cons _%$%g127836127939%_
                                     (foldr (lambda (_%$%g127961127964%_
                                                     _%$%g127962127967%_)
                                              (cons _%$%g127961127964%_
                                                    _%$%g127962127967%_))
                                            '()
                                            _%$%g127835127937%_))))))
                (_%__kont158378158379%_
                 (lambda ()
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx127718%_
                    (gx#datum->syntax '#f 'let-values)))))
            (let* ((_%__match158458158459%_
                    (lambda (_%$%e127838127879%_
                             _%$%hd127839127883%_
                             _%$%tl127840127886%_
                             _%$%e127841127889%_
                             _%$%hd127842127893%_
                             _%$%tl127843127896%_
                             _%$%e127844127899%_
                             _%$%hd127845127903%_
                             _%$%tl127846127906%_
                             _%__splice158376158377%_
                             _%$%target127847127909%_
                             _%$%tl127849127912%_)
                      (letrec ((_%$%loop127850127915%_
                                (lambda (_%$%hd127848127919%_
                                         _%$%body127854127922%_)
                                  (if (gx#stx-pair? _%$%hd127848127919%_)
                                      (let ((_%$%e127851127924%_
                                             (gx#syntax-e
                                              _%$%hd127848127919%_)))
                                        (let ((_%$%lp-tl127853127931%_
                                               (##cdr _%$%e127851127924%_))
                                              (_%$%lp-hd127852127928%_
                                               (##car _%$%e127851127924%_)))
                                          (let ((__tmp162953
                                                 (cons _%$%lp-hd127852127928%_
                                                       _%$%body127854127922%_)))
                                            (declare (not safe))
                                            (_%$%loop127850127915%_
                                             _%$%lp-tl127853127931%_
                                             __tmp162953))))
                                      (let ((_%$%body127855127934%_
                                             (reverse _%$%body127854127922%_)))
                                        (let ((_%$%g127835127937%_
                                               _%$%body127855127934%_)
                                              (_%$%g127836127939%_
                                               _%$%hd127845127903%_)
                                              (_%$%g127837127940%_
                                               _%$%hd127842127893%_))
                                          (if (gx#identifier?
                                               _%$%g127837127940%_)
                                              (_%__kont158374158375%_
                                               _%$%g127835127937%_
                                               _%$%g127836127939%_
                                               _%$%g127837127940%_)
                                              (_%__kont158378158379%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop127850127915%_
                           _%$%target127847127909%_
                           '())))))
                   (_%__match158450158451%_
                    (lambda (_%$%e127838127879%_
                             _%$%hd127839127883%_
                             _%$%tl127840127886%_
                             _%$%e127841127889%_
                             _%$%hd127842127893%_
                             _%$%tl127843127896%_
                             _%$%e127844127899%_
                             _%$%hd127845127903%_
                             _%$%tl127846127906%_)
                      (if (gx#stx-pair/null? _%$%tl127846127906%_)
                          (let ((_%__splice158376158377%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl127846127906%_
                                  '0)))
                            (let ((_%$%tl127849127912%_
                                   (##vector-ref _%__splice158376158377%_ '1))
                                  (_%$%target127847127909%_
                                   (##vector-ref _%__splice158376158377%_ '0)))
                              (if (gx#stx-null? _%$%tl127849127912%_)
                                  (_%__match158458158459%_
                                   _%$%e127838127879%_
                                   _%$%hd127839127883%_
                                   _%$%tl127840127886%_
                                   _%$%e127841127889%_
                                   _%$%hd127842127893%_
                                   _%$%tl127843127896%_
                                   _%$%e127844127899%_
                                   _%$%hd127845127903%_
                                   _%$%tl127846127906%_
                                   _%__splice158376158377%_
                                   _%$%target127847127909%_
                                   _%$%tl127849127912%_)
                                  (_%__kont158378158379%_))))
                          (_%__kont158378158379%_))))
                   (_%$%g127722127970%_
                    (lambda ()
                      (let ((_%$%e127838127879%_
                             (gx#syntax-e _%__stx158359158361%_)))
                        (let ((_%$%tl127840127886%_
                               (##cdr _%$%e127838127879%_))
                              (_%$%hd127839127883%_
                               (##car _%$%e127838127879%_)))
                          (if (gx#stx-pair? _%$%tl127840127886%_)
                              (let ((_%$%e127841127889%_
                                     (gx#syntax-e _%$%tl127840127886%_)))
                                (let ((_%$%tl127843127896%_
                                       (##cdr _%$%e127841127889%_))
                                      (_%$%hd127842127893%_
                                       (##car _%$%e127841127889%_)))
                                  (if (gx#stx-pair? _%$%tl127843127896%_)
                                      (let ((_%$%e127844127899%_
                                             (gx#syntax-e
                                              _%$%tl127843127896%_)))
                                        (let ((_%$%tl127846127906%_
                                               (##cdr _%$%e127844127899%_))
                                              (_%$%hd127845127903%_
                                               (##car _%$%e127844127899%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl127846127906%_)
                                              (let ((_%__splice158376158377%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%tl127846127906%_
                                                      '0)))
                                                (let ((_%$%tl127849127912%_
                                                       (##vector-ref
                                                        _%__splice158376158377%_
                                                        '1))
                                                      (_%$%target127847127909%_
                                                       (##vector-ref
                                                        _%__splice158376158377%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl127849127912%_)
                                                      (_%__match158458158459%_
                                                       _%$%e127838127879%_
                                                       _%$%hd127839127883%_
                                                       _%$%tl127840127886%_
                                                       _%$%e127841127889%_
                                                       _%$%hd127842127893%_
                                                       _%$%tl127843127896%_
                                                       _%$%e127844127899%_
                                                       _%$%hd127845127903%_
                                                       _%$%tl127846127906%_
                                                       _%__splice158376158377%_
                                                       _%$%target127847127909%_
                                                       _%$%tl127849127912%_)
                                                      (_%__kont158378158379%_))))
                                              (_%__kont158378158379%_))))
                                      (_%__kont158378158379%_))))
                              (_%__kont158378158379%_))))))
                   (_%__match158432158433%_
                    (lambda (_%$%e127789127977%_
                             _%$%hd127790127981%_
                             _%$%tl127791127984%_
                             _%$%e127792127987%_
                             _%$%hd127793127991%_
                             _%$%tl127794127994%_
                             _%$%e127795127997%_
                             _%$%hd127796128001%_
                             _%$%tl127797128004%_
                             _%__splice158370158371%_
                             _%$%target127798128007%_
                             _%$%tl127800128010%_)
                      (letrec ((_%$%loop127801128013%_
                                (lambda (_%$%hd127799128017%_
                                         _%$%contract127805128020%_
                                         _%$%init127806128021%_
                                         _%$%var127807128022%_)
                                  (if (gx#stx-pair? _%$%hd127799128017%_)
                                      (let ((_%$%e127802128024%_
                                             (gx#syntax-e
                                              _%$%hd127799128017%_)))
                                        (let ((_%$%lp-tl127804128031%_
                                               (##cdr _%$%e127802128024%_))
                                              (_%$%lp-hd127803128028%_
                                               (##car _%$%e127802128024%_)))
                                          (if (gx#stx-pair?
                                               _%$%lp-hd127803128028%_)
                                              (let ((_%$%e127811128034%_
                                                     (gx#syntax-e
                                                      _%$%lp-hd127803128028%_)))
                                                (let ((_%$%tl127813128041%_
                                                       (##cdr _%$%e127811128034%_))
                                                      (_%$%hd127812128038%_
                                                       (##car _%$%e127811128034%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl127813128041%_)
                                                      (let ((_%$%e127814128044%_
                                                             (gx#syntax-e
                                                              _%$%tl127813128041%_)))
                                                        (let ((_%$%tl127816128051%_
                                                               (##cdr _%$%e127814128044%_))
                                                              (_%$%hd127815128048%_
                                                               (##car _%$%e127814128044%_)))
                                                          (if (gx#stx-pair/null?
                                                               _%$%tl127816128051%_)
                                                              (let ((_g162954_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-split-splice _%$%tl127816128051%_ '0)))
                        (begin
                          (let ((_g162955_
                                 (if (##values? _g162954_)
                                     (##values-length _g162954_)
                                     1)))
                            (if (not (##fx= _g162955_ 2))
                                (error "Context expects 2 values" _g162955_)))
                          (let ((_%$%target127817128054%_
                                 (##values-ref _g162954_ 0))
                                (_%$%tl127819128057%_
                                 (##values-ref _g162954_ 1)))
                            (if (gx#stx-null? _%$%tl127819128057%_)
                                (letrec ((_%$%loop127820128060%_
                                          (lambda (_%$%hd127818128064%_
                                                   _%$%contract127824128067%_)
                                            (if (gx#stx-pair?
                                                 _%$%hd127818128064%_)
                                                (let ((_%$%e127821128069%_
                                                       (gx#syntax-e
                                                        _%$%hd127818128064%_)))
                                                  (let ((_%$%lp-hd127822128073%_
                                                         (##car _%$%e127821128069%_))
                                                        (_%$%lp-tl127823128076%_
                                                         (##cdr _%$%e127821128069%_)))
                                                    (let ((__tmp162956
                                                           (cons _%$%lp-hd127822128073%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%contract127824128067%_)))
              (declare (not safe))
              (_%$%loop127820128060%_ _%$%lp-tl127823128076%_ __tmp162956))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%contract127825128079%_
                                                       (reverse _%$%contract127824128067%_)))
                                                  (let ((__tmp162959
                                                         (cons _%$%contract127825128079%_
                                                               _%$%contract127805128020%_))
                                                        (__tmp162958
                                                         (cons _%$%hd127815128048%_
                                                               _%$%init127806128021%_))
                                                        (__tmp162957
                                                         (cons _%$%hd127812128038%_
                                                               _%$%var127807128022%_)))
                                                    (declare (not safe))
                                                    (_%$%loop127801128013%_
                                                     _%$%lp-tl127804128031%_
                                                     __tmp162959
                                                     __tmp162958
                                                     __tmp162957)))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop127820128060%_
                                     _%$%target127817128054%_
                                     '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g127722127970%_))))))
                      (_%__match158450158451%_
                       _%$%e127789127977%_
                       _%$%hd127790127981%_
                       _%$%tl127791127984%_
                       _%$%e127792127987%_
                       _%$%hd127793127991%_
                       _%$%tl127794127994%_
                       _%$%e127795127997%_
                       _%$%hd127796128001%_
                       _%$%tl127797128004%_))))
              (_%__match158450158451%_
               _%$%e127789127977%_
               _%$%hd127790127981%_
               _%$%tl127791127984%_
               _%$%e127792127987%_
               _%$%hd127793127991%_
               _%$%tl127794127994%_
               _%$%e127795127997%_
               _%$%hd127796128001%_
               _%$%tl127797128004%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match158450158451%_
                                               _%$%e127789127977%_
                                               _%$%hd127790127981%_
                                               _%$%tl127791127984%_
                                               _%$%e127792127987%_
                                               _%$%hd127793127991%_
                                               _%$%tl127794127994%_
                                               _%$%e127795127997%_
                                               _%$%hd127796128001%_
                                               _%$%tl127797128004%_))))
                                      (let ((_%$%var127810128085%_
                                             (reverse _%$%var127807128022%_))
                                            (_%$%init127809128084%_
                                             (reverse _%$%init127806128021%_))
                                            (_%$%contract127808128082%_
                                             (reverse _%$%contract127805128020%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl127797128004%_)
                                            (let ((_%__splice158372158373%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl127797128004%_
                                                    '0)))
                                              (let ((_%$%tl127828128090%_
                                                     (##vector-ref
                                                      _%__splice158372158373%_
                                                      '1))
                                                    (_%$%target127826128087%_
                                                     (##vector-ref
                                                      _%__splice158372158373%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl127828128090%_)
                                                    (letrec ((_%$%loop127829128093%_
                                                              (lambda (_%$%hd127827128097%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body127833128100%_)
                        (if (gx#stx-pair? _%$%hd127827128097%_)
                            (let ((_%$%e127830128102%_
                                   (gx#syntax-e _%$%hd127827128097%_)))
                              (let ((_%$%lp-tl127832128109%_
                                     (##cdr _%$%e127830128102%_))
                                    (_%$%lp-hd127831128106%_
                                     (##car _%$%e127830128102%_)))
                                (let ((__tmp162960
                                       (cons _%$%lp-hd127831128106%_
                                             _%$%body127833128100%_)))
                                  (declare (not safe))
                                  (_%$%loop127829128093%_
                                   _%$%lp-tl127832128109%_
                                   __tmp162960))))
                            (let ((_%$%body127834128112%_
                                   (reverse _%$%body127833128100%_)))
                              (let ((_%$%g127784128115%_
                                     _%$%body127834128112%_)
                                    (_%$%g127785128117%_
                                     _%$%contract127808128082%_)
                                    (_%$%g127786128118%_
                                     _%$%init127809128084%_)
                                    (_%$%g127787128119%_ _%$%var127810128085%_)
                                    (_%$%g127788128120%_ _%$%hd127793127991%_))
                                (if (and (gx#identifier? _%$%g127788128120%_)
                                         (|gerbil/core/contract~TypedDefinitions[1]#is-signature?|
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%g127785128117%_
                                             _%$%g127786128118%_
                                             _%$%g127787128119%_)
                                            (foldr (lambda (_%$%g128145128152%_
                                                            _%$%g128146128155%_
                                                            _%$%g128147128157%_
                                                            _%$%g128148128159%_)
                                                     (cons (cons _%$%g128147128157%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g128146128155%_
                               (foldr (lambda (_%$%g128149128162%_
                                               _%$%g128150128165%_)
                                        (cons _%$%g128149128162%_
                                              _%$%g128150128165%_))
                                      '()
                                      _%$%g128145128152%_)))
                   _%$%g128148128159%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%g127785128117%_
                                                   _%$%g127786128118%_
                                                   _%$%g127787128119%_))))
                                    (_%__kont158368158369%_
                                     _%$%g127784128115%_
                                     _%$%g127785128117%_
                                     _%$%g127786128118%_
                                     _%$%g127787128119%_
                                     _%$%g127788128120%_)
                                    (_%__match158458158459%_
                                     _%$%e127789127977%_
                                     _%$%hd127790127981%_
                                     _%$%tl127791127984%_
                                     _%$%e127792127987%_
                                     _%$%hd127793127991%_
                                     _%$%tl127794127994%_
                                     _%$%e127795127997%_
                                     _%$%hd127796128001%_
                                     _%$%tl127797128004%_
                                     _%__splice158372158373%_
                                     _%$%target127826128087%_
                                     _%$%tl127828128090%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop127829128093%_ _%$%target127826128087%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont158378158379%_))))
                                            (_%__kont158378158379%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop127801128013%_
                           _%$%target127798128007%_
                           '()
                           '()
                           '())))))
                   (_%$%g127721128198%_
                    (lambda ()
                      (let ((_%$%e127789127977%_
                             (gx#syntax-e _%__stx158359158361%_)))
                        (let ((_%$%tl127791127984%_
                               (##cdr _%$%e127789127977%_))
                              (_%$%hd127790127981%_
                               (##car _%$%e127789127977%_)))
                          (if (gx#stx-pair? _%$%tl127791127984%_)
                              (let ((_%$%e127792127987%_
                                     (gx#syntax-e _%$%tl127791127984%_)))
                                (let ((_%$%tl127794127994%_
                                       (##cdr _%$%e127792127987%_))
                                      (_%$%hd127793127991%_
                                       (##car _%$%e127792127987%_)))
                                  (if (gx#stx-pair? _%$%tl127794127994%_)
                                      (let ((_%$%e127795127997%_
                                             (gx#syntax-e
                                              _%$%tl127794127994%_)))
                                        (let ((_%$%tl127797128004%_
                                               (##cdr _%$%e127795127997%_))
                                              (_%$%hd127796128001%_
                                               (##car _%$%e127795127997%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%hd127796128001%_)
                                              (let ((_%__splice158370158371%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%hd127796128001%_
                                                      '0)))
                                                (let ((_%$%tl127800128010%_
                                                       (##vector-ref
                                                        _%__splice158370158371%_
                                                        '1))
                                                      (_%$%target127798128007%_
                                                       (##vector-ref
                                                        _%__splice158370158371%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl127800128010%_)
                                                      (_%__match158432158433%_
                                                       _%$%e127789127977%_
                                                       _%$%hd127790127981%_
                                                       _%$%tl127791127984%_
                                                       _%$%e127792127987%_
                                                       _%$%hd127793127991%_
                                                       _%$%tl127794127994%_
                                                       _%$%e127795127997%_
                                                       _%$%hd127796128001%_
                                                       _%$%tl127797128004%_
                                                       _%__splice158370158371%_
                                                       _%$%target127798128007%_
                                                       _%$%tl127800128010%_)
                                                      (_%__match158450158451%_
                                                       _%$%e127789127977%_
                                                       _%$%hd127790127981%_
                                                       _%$%tl127791127984%_
                                                       _%$%e127792127987%_
                                                       _%$%hd127793127991%_
                                                       _%$%tl127794127994%_
                                                       _%$%e127795127997%_
                                                       _%$%hd127796128001%_
                                                       _%$%tl127797128004%_))))
                                              (_%__match158450158451%_
                                               _%$%e127789127977%_
                                               _%$%hd127790127981%_
                                               _%$%tl127791127984%_
                                               _%$%e127792127987%_
                                               _%$%hd127793127991%_
                                               _%$%tl127794127994%_
                                               _%$%e127795127997%_
                                               _%$%hd127796128001%_
                                               _%$%tl127797128004%_))))
                                      (_%__kont158378158379%_))))
                              (_%__kont158378158379%_))))))
                   (_%__match158406158407%_
                    (lambda (_%$%e127732128205%_
                             _%$%hd127733128209%_
                             _%$%tl127734128212%_
                             _%$%e127735128215%_
                             _%$%hd127736128219%_
                             _%$%tl127737128222%_
                             _%$%e127738128225%_
                             _%$%hd127739128229%_
                             _%$%tl127740128232%_
                             _%__splice158364158365%_
                             _%$%target127741128235%_
                             _%$%tl127743128238%_)
                      (letrec ((_%$%loop127744128241%_
                                (lambda (_%$%hd127742128245%_
                                         _%$%contract127748128248%_
                                         _%$%init127749128249%_
                                         _%$%var127750128250%_)
                                  (if (gx#stx-pair? _%$%hd127742128245%_)
                                      (let ((_%$%e127745128252%_
                                             (gx#syntax-e
                                              _%$%hd127742128245%_)))
                                        (let ((_%$%lp-tl127747128259%_
                                               (##cdr _%$%e127745128252%_))
                                              (_%$%lp-hd127746128256%_
                                               (##car _%$%e127745128252%_)))
                                          (if (gx#stx-pair?
                                               _%$%lp-hd127746128256%_)
                                              (let ((_%$%e127754128262%_
                                                     (gx#syntax-e
                                                      _%$%lp-hd127746128256%_)))
                                                (let ((_%$%tl127756128269%_
                                                       (##cdr _%$%e127754128262%_))
                                                      (_%$%hd127755128266%_
                                                       (##car _%$%e127754128262%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl127756128269%_)
                                                      (let ((_%$%e127757128272%_
                                                             (gx#syntax-e
                                                              _%$%tl127756128269%_)))
                                                        (let ((_%$%tl127759128279%_
                                                               (##cdr _%$%e127757128272%_))
                                                              (_%$%hd127758128276%_
                                                               (##car _%$%e127757128272%_)))
                                                          (if (gx#stx-pair/null?
                                                               _%$%tl127759128279%_)
                                                              (let ((_g162961_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-split-splice _%$%tl127759128279%_ '0)))
                        (begin
                          (let ((_g162962_
                                 (if (##values? _g162961_)
                                     (##values-length _g162961_)
                                     1)))
                            (if (not (##fx= _g162962_ 2))
                                (error "Context expects 2 values" _g162962_)))
                          (let ((_%$%target127760128282%_
                                 (##values-ref _g162961_ 0))
                                (_%$%tl127762128285%_
                                 (##values-ref _g162961_ 1)))
                            (if (gx#stx-null? _%$%tl127762128285%_)
                                (letrec ((_%$%loop127763128288%_
                                          (lambda (_%$%hd127761128292%_
                                                   _%$%contract127767128295%_)
                                            (if (gx#stx-pair?
                                                 _%$%hd127761128292%_)
                                                (let ((_%$%e127764128297%_
                                                       (gx#syntax-e
                                                        _%$%hd127761128292%_)))
                                                  (let ((_%$%lp-hd127765128301%_
                                                         (##car _%$%e127764128297%_))
                                                        (_%$%lp-tl127766128304%_
                                                         (##cdr _%$%e127764128297%_)))
                                                    (let ((__tmp162963
                                                           (cons _%$%lp-hd127765128301%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%contract127767128295%_)))
              (declare (not safe))
              (_%$%loop127763128288%_ _%$%lp-tl127766128304%_ __tmp162963))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%contract127768128307%_
                                                       (reverse _%$%contract127767128295%_)))
                                                  (let ((__tmp162966
                                                         (cons _%$%contract127768128307%_
                                                               _%$%contract127748128248%_))
                                                        (__tmp162965
                                                         (cons _%$%hd127758128276%_
                                                               _%$%init127749128249%_))
                                                        (__tmp162964
                                                         (cons _%$%hd127755128266%_
                                                               _%$%var127750128250%_)))
                                                    (declare (not safe))
                                                    (_%$%loop127744128241%_
                                                     _%$%lp-tl127747128259%_
                                                     __tmp162966
                                                     __tmp162965
                                                     __tmp162964)))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop127763128288%_
                                     _%$%target127760128282%_
                                     '())))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g127721128198%_))))))
                      (_%__match158432158433%_
                       _%$%e127732128205%_
                       _%$%hd127733128209%_
                       _%$%tl127734128212%_
                       _%$%e127735128215%_
                       _%$%hd127736128219%_
                       _%$%tl127737128222%_
                       _%$%e127738128225%_
                       _%$%hd127739128229%_
                       _%$%tl127740128232%_
                       _%__splice158364158365%_
                       _%$%target127741128235%_
                       _%$%tl127743128238%_))))
              (_%__match158432158433%_
               _%$%e127732128205%_
               _%$%hd127733128209%_
               _%$%tl127734128212%_
               _%$%e127735128215%_
               _%$%hd127736128219%_
               _%$%tl127737128222%_
               _%$%e127738128225%_
               _%$%hd127739128229%_
               _%$%tl127740128232%_
               _%__splice158364158365%_
               _%$%target127741128235%_
               _%$%tl127743128238%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match158432158433%_
                                               _%$%e127732128205%_
                                               _%$%hd127733128209%_
                                               _%$%tl127734128212%_
                                               _%$%e127735128215%_
                                               _%$%hd127736128219%_
                                               _%$%tl127737128222%_
                                               _%$%e127738128225%_
                                               _%$%hd127739128229%_
                                               _%$%tl127740128232%_
                                               _%__splice158364158365%_
                                               _%$%target127741128235%_
                                               _%$%tl127743128238%_))))
                                      (let ((_%$%var127753128313%_
                                             (reverse _%$%var127750128250%_))
                                            (_%$%init127752128312%_
                                             (reverse _%$%init127749128249%_))
                                            (_%$%contract127751128310%_
                                             (reverse _%$%contract127748128248%_)))
                                        (if (gx#stx-pair? _%$%tl127740128232%_)
                                            (let ((_%$%e127769128315%_
                                                   (gx#syntax-e
                                                    _%$%tl127740128232%_)))
                                              (let ((_%$%tl127771128322%_
                                                     (##cdr _%$%e127769128315%_))
                                                    (_%$%hd127770128319%_
                                                     (##car _%$%e127769128315%_)))
                                                (if (gx#identifier?
                                                     _%$%hd127770128319%_)
                                                    (if (gx#free-identifier=?
                                                         |gerbil/core/contract~TypedDefinitions[1]#_g162967_|
                                                         _%$%hd127770128319%_)
                                                        (if (gx#stx-pair?
                                                             _%$%tl127771128322%_)
                                                            (let ((_%$%e127772128325%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl127771128322%_)))
                      (let ((_%$%tl127774128332%_ (##cdr _%$%e127772128325%_))
                            (_%$%hd127773128329%_ (##car _%$%e127772128325%_)))
                        (if (gx#stx-pair/null? _%$%tl127774128332%_)
                            (let ((_%__splice158366158367%_
                                   (gx#syntax-split-splice->vector
                                    _%$%tl127774128332%_
                                    '0)))
                              (let ((_%$%tl127777128338%_
                                     (##vector-ref
                                      _%__splice158366158367%_
                                      '1))
                                    (_%$%target127775128335%_
                                     (##vector-ref
                                      _%__splice158366158367%_
                                      '0)))
                                (if (gx#stx-null? _%$%tl127777128338%_)
                                    (letrec ((_%$%loop127778128341%_
                                              (lambda (_%$%hd127776128345%_
                                                       _%$%body127782128348%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd127776128345%_)
                                                    (let ((_%$%e127779128350%_
                                                           (gx#syntax-e
                                                            _%$%hd127776128345%_)))
                                                      (let ((_%$%lp-tl127781128357%_
                                                             (##cdr _%$%e127779128350%_))
                                                            (_%$%lp-hd127780128354%_
                                                             (##car _%$%e127779128350%_)))
                                                        (let ((__tmp162968
                                                               (cons _%$%lp-hd127780128354%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%body127782128348%_)))
                  (declare (not safe))
                  (_%$%loop127778128341%_
                   _%$%lp-tl127781128357%_
                   __tmp162968))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%body127783128360%_
                                                           (reverse _%$%body127782128348%_)))
                                                      (let ((_%$%g127726128363%_
                                                             _%$%body127783128360%_)
                                                            (_%$%g127727128365%_
                                                             _%$%hd127773128329%_)
                                                            (_%$%g127728128366%_
                                                             _%$%contract127751128310%_)
                                                            (_%$%g127729128367%_
                                                             _%$%init127752128312%_)
                                                            (_%$%g127730128368%_
                                                             _%$%var127753128313%_)
                                                            (_%$%g127731128369%_
                                                             _%$%hd127736128219%_))
                                                        (if (gx#identifier?
                                                             _%$%g127731128369%_)
                                                            (_%__kont158362158363%_
                                                             _%$%g127726128363%_
                                                             _%$%g127727128365%_
                                                             _%$%g127728128366%_
                                                             _%$%g127729128367%_
                                                             _%$%g127730128368%_
                                                             _%$%g127731128369%_)
                                                            (_%__match158432158433%_
                                                             _%$%e127732128205%_
                                                             _%$%hd127733128209%_
                                                             _%$%tl127734128212%_
                                                             _%$%e127735128215%_
                                                             _%$%hd127736128219%_
                                                             _%$%tl127737128222%_
                                                             _%$%e127738128225%_
                                                             _%$%hd127739128229%_
                                                             _%$%tl127740128232%_
                                                             _%__splice158364158365%_
                                                             _%$%target127741128235%_
                                                             _%$%tl127743128238%_))))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop127778128341%_
                                         _%$%target127775128335%_
                                         '())))
                                    (_%__match158432158433%_
                                     _%$%e127732128205%_
                                     _%$%hd127733128209%_
                                     _%$%tl127734128212%_
                                     _%$%e127735128215%_
                                     _%$%hd127736128219%_
                                     _%$%tl127737128222%_
                                     _%$%e127738128225%_
                                     _%$%hd127739128229%_
                                     _%$%tl127740128232%_
                                     _%__splice158364158365%_
                                     _%$%target127741128235%_
                                     _%$%tl127743128238%_))))
                            (_%__match158432158433%_
                             _%$%e127732128205%_
                             _%$%hd127733128209%_
                             _%$%tl127734128212%_
                             _%$%e127735128215%_
                             _%$%hd127736128219%_
                             _%$%tl127737128222%_
                             _%$%e127738128225%_
                             _%$%hd127739128229%_
                             _%$%tl127740128232%_
                             _%__splice158364158365%_
                             _%$%target127741128235%_
                             _%$%tl127743128238%_))))
                    (_%__match158432158433%_
                     _%$%e127732128205%_
                     _%$%hd127733128209%_
                     _%$%tl127734128212%_
                     _%$%e127735128215%_
                     _%$%hd127736128219%_
                     _%$%tl127737128222%_
                     _%$%e127738128225%_
                     _%$%hd127739128229%_
                     _%$%tl127740128232%_
                     _%__splice158364158365%_
                     _%$%target127741128235%_
                     _%$%tl127743128238%_))
                (_%__match158432158433%_
                 _%$%e127732128205%_
                 _%$%hd127733128209%_
                 _%$%tl127734128212%_
                 _%$%e127735128215%_
                 _%$%hd127736128219%_
                 _%$%tl127737128222%_
                 _%$%e127738128225%_
                 _%$%hd127739128229%_
                 _%$%tl127740128232%_
                 _%__splice158364158365%_
                 _%$%target127741128235%_
                 _%$%tl127743128238%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match158432158433%_
                                                     _%$%e127732128205%_
                                                     _%$%hd127733128209%_
                                                     _%$%tl127734128212%_
                                                     _%$%e127735128215%_
                                                     _%$%hd127736128219%_
                                                     _%$%tl127737128222%_
                                                     _%$%e127738128225%_
                                                     _%$%hd127739128229%_
                                                     _%$%tl127740128232%_
                                                     _%__splice158364158365%_
                                                     _%$%target127741128235%_
                                                     _%$%tl127743128238%_))))
                                            (_%__match158432158433%_
                                             _%$%e127732128205%_
                                             _%$%hd127733128209%_
                                             _%$%tl127734128212%_
                                             _%$%e127735128215%_
                                             _%$%hd127736128219%_
                                             _%$%tl127737128222%_
                                             _%$%e127738128225%_
                                             _%$%hd127739128229%_
                                             _%$%tl127740128232%_
                                             _%__splice158364158365%_
                                             _%$%target127741128235%_
                                             _%$%tl127743128238%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop127744128241%_
                           _%$%target127741128235%_
                           '()
                           '()
                           '()))))))
              (if (gx#stx-pair? _%__stx158359158361%_)
                  (let ((_%$%e127732128205%_
                         (gx#syntax-e _%__stx158359158361%_)))
                    (let ((_%$%tl127734128212%_ (##cdr _%$%e127732128205%_))
                          (_%$%hd127733128209%_ (##car _%$%e127732128205%_)))
                      (if (gx#stx-pair? _%$%tl127734128212%_)
                          (let ((_%$%e127735128215%_
                                 (gx#syntax-e _%$%tl127734128212%_)))
                            (let ((_%$%tl127737128222%_
                                   (##cdr _%$%e127735128215%_))
                                  (_%$%hd127736128219%_
                                   (##car _%$%e127735128215%_)))
                              (if (gx#stx-pair? _%$%tl127737128222%_)
                                  (let ((_%$%e127738128225%_
                                         (gx#syntax-e _%$%tl127737128222%_)))
                                    (let ((_%$%tl127740128232%_
                                           (##cdr _%$%e127738128225%_))
                                          (_%$%hd127739128229%_
                                           (##car _%$%e127738128225%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd127739128229%_)
                                          (let ((_%__splice158364158365%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%hd127739128229%_
                                                  '0)))
                                            (let ((_%$%tl127743128238%_
                                                   (##vector-ref
                                                    _%__splice158364158365%_
                                                    '1))
                                                  (_%$%target127741128235%_
                                                   (##vector-ref
                                                    _%__splice158364158365%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl127743128238%_)
                                                  (_%__match158406158407%_
                                                   _%$%e127732128205%_
                                                   _%$%hd127733128209%_
                                                   _%$%tl127734128212%_
                                                   _%$%e127735128215%_
                                                   _%$%hd127736128219%_
                                                   _%$%tl127737128222%_
                                                   _%$%e127738128225%_
                                                   _%$%hd127739128229%_
                                                   _%$%tl127740128232%_
                                                   _%__splice158364158365%_
                                                   _%$%target127741128235%_
                                                   _%$%tl127743128238%_)
                                                  (_%__match158450158451%_
                                                   _%$%e127732128205%_
                                                   _%$%hd127733128209%_
                                                   _%$%tl127734128212%_
                                                   _%$%e127735128215%_
                                                   _%$%hd127736128219%_
                                                   _%$%tl127737128222%_
                                                   _%$%e127738128225%_
                                                   _%$%hd127739128229%_
                                                   _%$%tl127740128232%_))))
                                          (_%__match158450158451%_
                                           _%$%e127732128205%_
                                           _%$%hd127733128209%_
                                           _%$%tl127734128212%_
                                           _%$%e127735128215%_
                                           _%$%hd127736128219%_
                                           _%$%tl127737128222%_
                                           _%$%e127738128225%_
                                           _%$%hd127739128229%_
                                           _%$%tl127740128232%_))))
                                  (_%__kont158378158379%_))))
                          (_%__kont158378158379%_))))
                  (_%__kont158378158379%_)))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#let*/c|
      (lambda (_%stx128751%_)
        (let* ((_%__stx158477158479%_ _%stx128751%_)
               (_%$%g128756128824%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158477158479%_))))
          (let ((_%__kont158480158481%_
                 (lambda (_%$%g128758129072%_
                          _%$%g128759129074%_
                          _%$%g128760129075%_)
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx128751%_
                    (gx#datum->syntax '#f 'let-values))))
                (_%__kont158484158485%_
                 (lambda (_%$%g128785128938%_
                          _%$%g128786128940%_
                          _%$%g128787128941%_
                          _%$%g128788128942%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons (cons (cons _%$%g128788128942%_
                                           _%$%g128787128941%_)
                                     '())
                               (cons (cons (gx#datum->syntax '#f 'let*/c)
                                           (cons (foldr (lambda (_%$%g128970128975%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g128971128978%_)
                  (cons _%$%g128970128975%_ _%$%g128971128978%_))
                '()
                _%$%g128786128940%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (foldr (lambda (_%$%g128972128981%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g128973128984%_)
                  (cons _%$%g128972128981%_ _%$%g128973128984%_))
                '()
                _%$%g128785128938%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont158490158491%_
                 (lambda ()
                   (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
                    _%stx128751%_
                    (gx#datum->syntax '#f 'let-values)))))
            (let* ((_%__match158568158569%_
                    (lambda (_%$%e128789128842%_
                             _%$%hd128790128846%_
                             _%$%tl128791128849%_
                             _%$%e128792128852%_
                             _%$%hd128793128856%_
                             _%$%tl128794128859%_
                             _%$%e128795128862%_
                             _%$%hd128796128866%_
                             _%$%tl128797128869%_
                             _%$%e128798128872%_
                             _%$%hd128799128876%_
                             _%$%tl128800128879%_
                             _%__splice158486158487%_
                             _%$%target128801128882%_
                             _%$%tl128803128885%_)
                      (letrec ((_%$%loop128804128888%_
                                (lambda (_%$%hd128802128892%_
                                         _%$%more128808128895%_)
                                  (if (gx#stx-pair? _%$%hd128802128892%_)
                                      (let ((_%$%e128805128897%_
                                             (gx#syntax-e
                                              _%$%hd128802128892%_)))
                                        (let ((_%$%lp-tl128807128904%_
                                               (##cdr _%$%e128805128897%_))
                                              (_%$%lp-hd128806128901%_
                                               (##car _%$%e128805128897%_)))
                                          (let ((__tmp162969
                                                 (cons _%$%lp-hd128806128901%_
                                                       _%$%more128808128895%_)))
                                            (declare (not safe))
                                            (_%$%loop128804128888%_
                                             _%$%lp-tl128807128904%_
                                             __tmp162969))))
                                      (let ((_%$%more128809128907%_
                                             (reverse _%$%more128808128895%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl128794128859%_)
                                            (let ((_%__splice158488158489%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl128794128859%_
                                                    '0)))
                                              (let ((_%$%tl128812128913%_
                                                     (##vector-ref
                                                      _%__splice158488158489%_
                                                      '1))
                                                    (_%$%target128810128910%_
                                                     (##vector-ref
                                                      _%__splice158488158489%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl128812128913%_)
                                                    (letrec ((_%$%loop128813128916%_
                                                              (lambda (_%$%hd128811128920%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body128817128923%_)
                        (if (gx#stx-pair? _%$%hd128811128920%_)
                            (let ((_%$%e128814128925%_
                                   (gx#syntax-e _%$%hd128811128920%_)))
                              (let ((_%$%lp-tl128816128932%_
                                     (##cdr _%$%e128814128925%_))
                                    (_%$%lp-hd128815128929%_
                                     (##car _%$%e128814128925%_)))
                                (let ((__tmp162970
                                       (cons _%$%lp-hd128815128929%_
                                             _%$%body128817128923%_)))
                                  (declare (not safe))
                                  (_%$%loop128813128916%_
                                   _%$%lp-tl128816128932%_
                                   __tmp162970))))
                            (let ((_%$%body128818128935%_
                                   (reverse _%$%body128817128923%_)))
                              (_%__kont158484158485%_
                               _%$%body128818128935%_
                               _%$%more128809128907%_
                               _%$%tl128800128879%_
                               _%$%hd128799128876%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop128813128916%_ _%$%target128810128910%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont158490158491%_))))
                                            (_%__kont158490158491%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop128804128888%_
                           _%$%target128801128882%_
                           '())))))
                   (_%__match158560158561%_
                    (lambda (_%$%e128789128842%_
                             _%$%hd128790128846%_
                             _%$%tl128791128849%_
                             _%$%e128792128852%_
                             _%$%hd128793128856%_
                             _%$%tl128794128859%_
                             _%$%e128795128862%_
                             _%$%hd128796128866%_
                             _%$%tl128797128869%_
                             _%$%e128798128872%_
                             _%$%hd128799128876%_
                             _%$%tl128800128879%_)
                      (if (gx#stx-pair/null? _%$%tl128797128869%_)
                          (let ((_%__splice158486158487%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl128797128869%_
                                  '0)))
                            (let ((_%$%tl128803128885%_
                                   (##vector-ref _%__splice158486158487%_ '1))
                                  (_%$%target128801128882%_
                                   (##vector-ref _%__splice158486158487%_ '0)))
                              (if (gx#stx-null? _%$%tl128803128885%_)
                                  (_%__match158568158569%_
                                   _%$%e128789128842%_
                                   _%$%hd128790128846%_
                                   _%$%tl128791128849%_
                                   _%$%e128792128852%_
                                   _%$%hd128793128856%_
                                   _%$%tl128794128859%_
                                   _%$%e128795128862%_
                                   _%$%hd128796128866%_
                                   _%$%tl128797128869%_
                                   _%$%e128798128872%_
                                   _%$%hd128799128876%_
                                   _%$%tl128800128879%_
                                   _%__splice158486158487%_
                                   _%$%target128801128882%_
                                   _%$%tl128803128885%_)
                                  (_%__kont158490158491%_))))
                          (_%__kont158490158491%_))))
                   (_%__match158536158537%_
                    (lambda (_%$%e128761128994%_
                             _%$%hd128762128998%_
                             _%$%tl128763129001%_
                             _%$%e128764129004%_
                             _%$%hd128765129008%_
                             _%$%tl128766129011%_
                             _%$%e128767129014%_
                             _%$%hd128768129018%_
                             _%$%tl128769129021%_
                             _%$%e128770129024%_
                             _%$%hd128771129028%_
                             _%$%tl128772129031%_
                             _%$%e128773129034%_
                             _%$%hd128774129038%_
                             _%$%tl128775129041%_
                             _%__splice158482158483%_
                             _%$%target128776129044%_
                             _%$%tl128778129047%_)
                      (letrec ((_%$%loop128779129050%_
                                (lambda (_%$%hd128777129054%_
                                         _%$%body128783129057%_)
                                  (if (gx#stx-pair? _%$%hd128777129054%_)
                                      (let ((_%$%e128780129059%_
                                             (gx#syntax-e
                                              _%$%hd128777129054%_)))
                                        (let ((_%$%lp-tl128782129066%_
                                               (##cdr _%$%e128780129059%_))
                                              (_%$%lp-hd128781129063%_
                                               (##car _%$%e128780129059%_)))
                                          (let ((__tmp162971
                                                 (cons _%$%lp-hd128781129063%_
                                                       _%$%body128783129057%_)))
                                            (declare (not safe))
                                            (_%$%loop128779129050%_
                                             _%$%lp-tl128782129066%_
                                             __tmp162971))))
                                      (let ((_%$%body128784129069%_
                                             (reverse _%$%body128783129057%_)))
                                        (let ((_%$%g128758129072%_
                                               _%$%body128784129069%_)
                                              (_%$%g128759129074%_
                                               _%$%hd128774129038%_)
                                              (_%$%g128760129075%_
                                               _%$%tl128772129031%_))
                                          (if (gx#stx-andmap
                                               gx#identifier?
                                               _%$%g128760129075%_)
                                              (_%__kont158480158481%_
                                               _%$%g128758129072%_
                                               _%$%g128759129074%_
                                               _%$%g128760129075%_)
                                              (_%__match158560158561%_
                                               _%$%e128761128994%_
                                               _%$%hd128762128998%_
                                               _%$%tl128763129001%_
                                               _%$%e128764129004%_
                                               _%$%hd128765129008%_
                                               _%$%tl128766129011%_
                                               _%$%e128767129014%_
                                               _%$%hd128768129018%_
                                               _%$%tl128769129021%_
                                               _%$%e128770129024%_
                                               _%$%hd128771129028%_
                                               _%$%tl128772129031%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop128779129050%_
                           _%$%target128776129044%_
                           '()))))))
              (if (gx#stx-pair? _%__stx158477158479%_)
                  (let ((_%$%e128761128994%_
                         (gx#syntax-e _%__stx158477158479%_)))
                    (let ((_%$%tl128763129001%_ (##cdr _%$%e128761128994%_))
                          (_%$%hd128762128998%_ (##car _%$%e128761128994%_)))
                      (if (gx#stx-pair? _%$%tl128763129001%_)
                          (let ((_%$%e128764129004%_
                                 (gx#syntax-e _%$%tl128763129001%_)))
                            (let ((_%$%tl128766129011%_
                                   (##cdr _%$%e128764129004%_))
                                  (_%$%hd128765129008%_
                                   (##car _%$%e128764129004%_)))
                              (if (gx#stx-pair? _%$%hd128765129008%_)
                                  (let ((_%$%e128767129014%_
                                         (gx#syntax-e _%$%hd128765129008%_)))
                                    (let ((_%$%tl128769129021%_
                                           (##cdr _%$%e128767129014%_))
                                          (_%$%hd128768129018%_
                                           (##car _%$%e128767129014%_)))
                                      (if (gx#stx-pair? _%$%hd128768129018%_)
                                          (let ((_%$%e128770129024%_
                                                 (gx#syntax-e
                                                  _%$%hd128768129018%_)))
                                            (let ((_%$%tl128772129031%_
                                                   (##cdr _%$%e128770129024%_))
                                                  (_%$%hd128771129028%_
                                                   (##car _%$%e128770129024%_)))
                                              (if (gx#identifier?
                                                   _%$%hd128771129028%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions[1]#_g162972_|
                                                       _%$%hd128771129028%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl128769129021%_)
                                                          (let ((_%$%e128773129034%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl128769129021%_)))
                    (let ((_%$%tl128775129041%_ (##cdr _%$%e128773129034%_))
                          (_%$%hd128774129038%_ (##car _%$%e128773129034%_)))
                      (if (gx#stx-null? _%$%tl128775129041%_)
                          (if (gx#stx-pair/null? _%$%tl128766129011%_)
                              (let ((_%__splice158482158483%_
                                     (gx#syntax-split-splice->vector
                                      _%$%tl128766129011%_
                                      '0)))
                                (let ((_%$%tl128778129047%_
                                       (##vector-ref
                                        _%__splice158482158483%_
                                        '1))
                                      (_%$%target128776129044%_
                                       (##vector-ref
                                        _%__splice158482158483%_
                                        '0)))
                                  (if (gx#stx-null? _%$%tl128778129047%_)
                                      (_%__match158536158537%_
                                       _%$%e128761128994%_
                                       _%$%hd128762128998%_
                                       _%$%tl128763129001%_
                                       _%$%e128764129004%_
                                       _%$%hd128765129008%_
                                       _%$%tl128766129011%_
                                       _%$%e128767129014%_
                                       _%$%hd128768129018%_
                                       _%$%tl128769129021%_
                                       _%$%e128770129024%_
                                       _%$%hd128771129028%_
                                       _%$%tl128772129031%_
                                       _%$%e128773129034%_
                                       _%$%hd128774129038%_
                                       _%$%tl128775129041%_
                                       _%__splice158482158483%_
                                       _%$%target128776129044%_
                                       _%$%tl128778129047%_)
                                      (_%__match158560158561%_
                                       _%$%e128761128994%_
                                       _%$%hd128762128998%_
                                       _%$%tl128763129001%_
                                       _%$%e128764129004%_
                                       _%$%hd128765129008%_
                                       _%$%tl128766129011%_
                                       _%$%e128767129014%_
                                       _%$%hd128768129018%_
                                       _%$%tl128769129021%_
                                       _%$%e128770129024%_
                                       _%$%hd128771129028%_
                                       _%$%tl128772129031%_))))
                              (_%__match158560158561%_
                               _%$%e128761128994%_
                               _%$%hd128762128998%_
                               _%$%tl128763129001%_
                               _%$%e128764129004%_
                               _%$%hd128765129008%_
                               _%$%tl128766129011%_
                               _%$%e128767129014%_
                               _%$%hd128768129018%_
                               _%$%tl128769129021%_
                               _%$%e128770129024%_
                               _%$%hd128771129028%_
                               _%$%tl128772129031%_))
                          (_%__match158560158561%_
                           _%$%e128761128994%_
                           _%$%hd128762128998%_
                           _%$%tl128763129001%_
                           _%$%e128764129004%_
                           _%$%hd128765129008%_
                           _%$%tl128766129011%_
                           _%$%e128767129014%_
                           _%$%hd128768129018%_
                           _%$%tl128769129021%_
                           _%$%e128770129024%_
                           _%$%hd128771129028%_
                           _%$%tl128772129031%_))))
                  (_%__match158560158561%_
                   _%$%e128761128994%_
                   _%$%hd128762128998%_
                   _%$%tl128763129001%_
                   _%$%e128764129004%_
                   _%$%hd128765129008%_
                   _%$%tl128766129011%_
                   _%$%e128767129014%_
                   _%$%hd128768129018%_
                   _%$%tl128769129021%_
                   _%$%e128770129024%_
                   _%$%hd128771129028%_
                   _%$%tl128772129031%_))
              (_%__match158560158561%_
               _%$%e128761128994%_
               _%$%hd128762128998%_
               _%$%tl128763129001%_
               _%$%e128764129004%_
               _%$%hd128765129008%_
               _%$%tl128766129011%_
               _%$%e128767129014%_
               _%$%hd128768129018%_
               _%$%tl128769129021%_
               _%$%e128770129024%_
               _%$%hd128771129028%_
               _%$%tl128772129031%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match158560158561%_
                                                   _%$%e128761128994%_
                                                   _%$%hd128762128998%_
                                                   _%$%tl128763129001%_
                                                   _%$%e128764129004%_
                                                   _%$%hd128765129008%_
                                                   _%$%tl128766129011%_
                                                   _%$%e128767129014%_
                                                   _%$%hd128768129018%_
                                                   _%$%tl128769129021%_
                                                   _%$%e128770129024%_
                                                   _%$%hd128771129028%_
                                                   _%$%tl128772129031%_))))
                                          (_%__kont158490158491%_))))
                                  (_%__kont158490158491%_))))
                          (_%__kont158490158491%_))))
                  (_%__kont158490158491%_)))))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#letrec/c|
      (lambda (_%stx129106%_)
        (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
         _%stx129106%_
         (gx#datum->syntax '#f 'letrec-values))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#letrec*/c|
      (lambda (_%stx129109%_)
        (|gerbil/core/contract~TypedDefinitions[1]#expand-let/c|
         _%stx129109%_
         (gx#datum->syntax '#f 'letrec*-values))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#cond/c|
      (lambda (_%$stx129112%_)
        (let* ((_%$%g129116129127%_
                (lambda (_%$%g129117129123%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g129117129123%_)))
               (_%$%g129115129156%_
                (lambda (_%$%g129117129131%_)
                  (if (gx#stx-pair? _%$%g129117129131%_)
                      (let ((_%$%e129119129134%_
                             (gx#syntax-e _%$%g129117129131%_)))
                        (let ((_%$%hd129120129138%_
                               (##car _%$%e129119129134%_))
                              (_%$%tl129121129141%_
                               (##cdr _%$%e129119129134%_)))
                          (cons (gx#datum->syntax '#f '~cond)
                                (cons (gx#datum->syntax '#f '~cond-receive/c)
                                      _%$%tl129121129141%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g129116129127%_ _%$%g129117129131%_))))))
          (declare (not safe))
          (_%$%g129115129156%_ _%$stx129112%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#alet/c|
      (lambda (_%$stx129160%_)
        (let* ((_%$%g129164129175%_
                (lambda (_%$%g129165129171%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g129165129171%_)))
               (_%$%g129163129204%_
                (lambda (_%$%g129165129179%_)
                  (if (gx#stx-pair? _%$%g129165129179%_)
                      (let ((_%$%e129167129182%_
                             (gx#syntax-e _%$%g129165129179%_)))
                        (let ((_%$%hd129168129186%_
                               (##car _%$%e129167129182%_))
                              (_%$%tl129169129189%_
                               (##cdr _%$%e129167129182%_)))
                          (cons (gx#datum->syntax '#f '~alet)
                                (cons (gx#datum->syntax '#f 'let/c)
                                      _%$%tl129169129189%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g129164129175%_ _%$%g129165129179%_))))))
          (declare (not safe))
          (_%$%g129163129204%_ _%$stx129160%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#alet*/c|
      (lambda (_%$stx129208%_)
        (let* ((_%$%g129212129223%_
                (lambda (_%$%g129213129219%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g129213129219%_)))
               (_%$%g129211129252%_
                (lambda (_%$%g129213129227%_)
                  (if (gx#stx-pair? _%$%g129213129227%_)
                      (let ((_%$%e129215129230%_
                             (gx#syntax-e _%$%g129213129227%_)))
                        (let ((_%$%hd129216129234%_
                               (##car _%$%e129215129230%_))
                              (_%$%tl129217129237%_
                               (##cdr _%$%e129215129230%_)))
                          (cons (gx#datum->syntax '#f '~alet*)
                                (cons (gx#datum->syntax '#f 'alet/c)
                                      _%$%tl129217129237%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g129212129223%_ _%$%g129213129227%_))))))
          (declare (not safe))
          (_%$%g129211129252%_ _%$stx129208%_))))
    (define |gerbil/core/contract~TypedDefinitions[:0:]#~cond-receive/c|
      (lambda (_%$stx129256%_)
        (let* ((_%__stx158571158573%_ _%$stx129256%_)
               (_%$%g129261129312%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx158571158573%_))))
          (let ((_%__kont158574158575%_
                 (lambda (_%$%g129263129468%_
                          _%$%g129264129470%_
                          _%$%g129265129471%_
                          _%$%g129266129472%_
                          _%$%g129267129473%_)
                   (cons (gx#datum->syntax '#f 'let/c)
                         (cons (cons (gx#datum->syntax '#f '$e)
                                     (cons _%$%g129267129473%_ '()))
                               (cons (cons (gx#datum->syntax '#f 'if)
                                           (cons (gx#datum->syntax '#f '$e)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'let/c)
                                                             (cons (cons _%$%g129266129472%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (cons (gx#datum->syntax '#f '$e) '()))
                           (cons _%$%g129265129471%_ _%$%g129264129470%_)))
               (cons _%$%g129263129468%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont158576158577%_
                 (lambda (_%$%g129292129359%_
                          _%$%g129293129361%_
                          _%$%g129294129362%_)
                   (cons (gx#datum->syntax '#f '~cond-receive)
                         (cons _%$%g129294129362%_
                               (cons _%$%g129293129361%_
                                     (cons _%$%g129292129359%_ '())))))))
            (let* ((_%__match158652158653%_
                    (lambda (_%$%e129295129319%_
                             _%$%hd129296129323%_
                             _%$%tl129297129326%_
                             _%$%e129298129329%_
                             _%$%hd129299129333%_
                             _%$%tl129300129336%_
                             _%$%e129301129339%_
                             _%$%hd129302129343%_
                             _%$%tl129303129346%_)
                      (if (gx#stx-pair? _%$%tl129303129346%_)
                          (let ((_%$%e129304129349%_
                                 (gx#syntax-e _%$%tl129303129346%_)))
                            (let ((_%$%tl129306129356%_
                                   (##cdr _%$%e129304129349%_))
                                  (_%$%hd129305129353%_
                                   (##car _%$%e129304129349%_)))
                              (if (gx#stx-null? _%$%tl129306129356%_)
                                  (_%__kont158576158577%_
                                   _%$%hd129305129353%_
                                   _%$%hd129302129343%_
                                   _%$%hd129299129333%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g129261129312%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g129261129312%_)))))
                   (_%__match158634158635%_
                    (lambda (_%$%e129268129388%_
                             _%$%hd129269129392%_
                             _%$%tl129270129395%_
                             _%$%e129271129398%_
                             _%$%hd129272129402%_
                             _%$%tl129273129405%_
                             _%$%e129274129408%_
                             _%$%hd129275129412%_
                             _%$%tl129276129415%_
                             _%$%e129277129418%_
                             _%$%hd129278129422%_
                             _%$%tl129279129425%_
                             _%$%e129280129428%_
                             _%$%hd129281129432%_
                             _%$%tl129282129435%_
                             _%$%e129283129438%_
                             _%$%hd129284129442%_
                             _%$%tl129285129445%_
                             _%$%e129286129448%_
                             _%$%hd129287129452%_
                             _%$%tl129288129455%_
                             _%$%e129289129458%_
                             _%$%hd129290129462%_
                             _%$%tl129291129465%_)
                      (let ((_%$%g129263129468%_ _%$%hd129290129462%_)
                            (_%$%g129264129470%_ _%$%tl129288129455%_)
                            (_%$%g129265129471%_ _%$%hd129287129452%_)
                            (_%$%g129266129472%_ _%$%hd129284129442%_)
                            (_%$%g129267129473%_ _%$%hd129272129402%_))
                        (if (and (gx#identifier? _%$%g129266129472%_)
                                 (not (and (gx#identifier? _%$%g129265129471%_)
                                           (gx#free-identifier=?
                                            _%$%g129265129471%_
                                            (gx#datum->syntax '#f '=>)))))
                            (_%__kont158574158575%_
                             _%$%g129263129468%_
                             _%$%g129264129470%_
                             _%$%g129265129471%_
                             _%$%g129266129472%_
                             _%$%g129267129473%_)
                            (_%__kont158576158577%_
                             _%$%hd129290129462%_
                             _%$%hd129275129412%_
                             _%$%hd129272129402%_))))))
              (if (gx#stx-pair? _%__stx158571158573%_)
                  (let ((_%$%e129268129388%_
                         (gx#syntax-e _%__stx158571158573%_)))
                    (let ((_%$%tl129270129395%_ (##cdr _%$%e129268129388%_))
                          (_%$%hd129269129392%_ (##car _%$%e129268129388%_)))
                      (if (gx#stx-pair? _%$%tl129270129395%_)
                          (let ((_%$%e129271129398%_
                                 (gx#syntax-e _%$%tl129270129395%_)))
                            (let ((_%$%tl129273129405%_
                                   (##cdr _%$%e129271129398%_))
                                  (_%$%hd129272129402%_
                                   (##car _%$%e129271129398%_)))
                              (if (gx#stx-pair? _%$%tl129273129405%_)
                                  (let ((_%$%e129274129408%_
                                         (gx#syntax-e _%$%tl129273129405%_)))
                                    (let ((_%$%tl129276129415%_
                                           (##cdr _%$%e129274129408%_))
                                          (_%$%hd129275129412%_
                                           (##car _%$%e129274129408%_)))
                                      (if (gx#stx-pair? _%$%hd129275129412%_)
                                          (let ((_%$%e129277129418%_
                                                 (gx#syntax-e
                                                  _%$%hd129275129412%_)))
                                            (let ((_%$%tl129279129425%_
                                                   (##cdr _%$%e129277129418%_))
                                                  (_%$%hd129278129422%_
                                                   (##car _%$%e129277129418%_)))
                                              (if (gx#identifier?
                                                   _%$%hd129278129422%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions[1]#_g162973_|
                                                       _%$%hd129278129422%_)
                                                      (if (gx#stx-pair?
                                                           _%$%tl129279129425%_)
                                                          (let ((_%$%e129280129428%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl129279129425%_)))
                    (let ((_%$%tl129282129435%_ (##cdr _%$%e129280129428%_))
                          (_%$%hd129281129432%_ (##car _%$%e129280129428%_)))
                      (if (gx#stx-pair? _%$%hd129281129432%_)
                          (let ((_%$%e129283129438%_
                                 (gx#syntax-e _%$%hd129281129432%_)))
                            (let ((_%$%tl129285129445%_
                                   (##cdr _%$%e129283129438%_))
                                  (_%$%hd129284129442%_
                                   (##car _%$%e129283129438%_)))
                              (if (gx#stx-null? _%$%tl129285129445%_)
                                  (if (gx#stx-pair? _%$%tl129282129435%_)
                                      (let ((_%$%e129286129448%_
                                             (gx#syntax-e
                                              _%$%tl129282129435%_)))
                                        (let ((_%$%tl129288129455%_
                                               (##cdr _%$%e129286129448%_))
                                              (_%$%hd129287129452%_
                                               (##car _%$%e129286129448%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl129276129415%_)
                                              (let ((_%$%e129289129458%_
                                                     (gx#syntax-e
                                                      _%$%tl129276129415%_)))
                                                (let ((_%$%tl129291129465%_
                                                       (##cdr _%$%e129289129458%_))
                                                      (_%$%hd129290129462%_
                                                       (##car _%$%e129289129458%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl129291129465%_)
                                                      (_%__match158634158635%_
                                                       _%$%e129268129388%_
                                                       _%$%hd129269129392%_
                                                       _%$%tl129270129395%_
                                                       _%$%e129271129398%_
                                                       _%$%hd129272129402%_
                                                       _%$%tl129273129405%_
                                                       _%$%e129274129408%_
                                                       _%$%hd129275129412%_
                                                       _%$%tl129276129415%_
                                                       _%$%e129277129418%_
                                                       _%$%hd129278129422%_
                                                       _%$%tl129279129425%_
                                                       _%$%e129280129428%_
                                                       _%$%hd129281129432%_
                                                       _%$%tl129282129435%_
                                                       _%$%e129283129438%_
                                                       _%$%hd129284129442%_
                                                       _%$%tl129285129445%_
                                                       _%$%e129286129448%_
                                                       _%$%hd129287129452%_
                                                       _%$%tl129288129455%_
                                                       _%$%e129289129458%_
                                                       _%$%hd129290129462%_
                                                       _%$%tl129291129465%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g129261129312%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g129261129312%_)))))
                                      (_%__match158652158653%_
                                       _%$%e129268129388%_
                                       _%$%hd129269129392%_
                                       _%$%tl129270129395%_
                                       _%$%e129271129398%_
                                       _%$%hd129272129402%_
                                       _%$%tl129273129405%_
                                       _%$%e129274129408%_
                                       _%$%hd129275129412%_
                                       _%$%tl129276129415%_))
                                  (_%__match158652158653%_
                                   _%$%e129268129388%_
                                   _%$%hd129269129392%_
                                   _%$%tl129270129395%_
                                   _%$%e129271129398%_
                                   _%$%hd129272129402%_
                                   _%$%tl129273129405%_
                                   _%$%e129274129408%_
                                   _%$%hd129275129412%_
                                   _%$%tl129276129415%_))))
                          (_%__match158652158653%_
                           _%$%e129268129388%_
                           _%$%hd129269129392%_
                           _%$%tl129270129395%_
                           _%$%e129271129398%_
                           _%$%hd129272129402%_
                           _%$%tl129273129405%_
                           _%$%e129274129408%_
                           _%$%hd129275129412%_
                           _%$%tl129276129415%_))))
                  (_%__match158652158653%_
                   _%$%e129268129388%_
                   _%$%hd129269129392%_
                   _%$%tl129270129395%_
                   _%$%e129271129398%_
                   _%$%hd129272129402%_
                   _%$%tl129273129405%_
                   _%$%e129274129408%_
                   _%$%hd129275129412%_
                   _%$%tl129276129415%_))
              (_%__match158652158653%_
               _%$%e129268129388%_
               _%$%hd129269129392%_
               _%$%tl129270129395%_
               _%$%e129271129398%_
               _%$%hd129272129402%_
               _%$%tl129273129405%_
               _%$%e129274129408%_
               _%$%hd129275129412%_
               _%$%tl129276129415%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match158652158653%_
                                                   _%$%e129268129388%_
                                                   _%$%hd129269129392%_
                                                   _%$%tl129270129395%_
                                                   _%$%e129271129398%_
                                                   _%$%hd129272129402%_
                                                   _%$%tl129273129405%_
                                                   _%$%e129274129408%_
                                                   _%$%hd129275129412%_
                                                   _%$%tl129276129415%_))))
                                          (_%__match158652158653%_
                                           _%$%e129268129388%_
                                           _%$%hd129269129392%_
                                           _%$%tl129270129395%_
                                           _%$%e129271129398%_
                                           _%$%hd129272129402%_
                                           _%$%tl129273129405%_
                                           _%$%e129274129408%_
                                           _%$%hd129275129412%_
                                           _%$%tl129276129415%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g129261129312%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g129261129312%_)))))
                  (let () (declare (not safe)) (_%$%g129261129312%_))))))))))
