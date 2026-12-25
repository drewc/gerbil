(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163004_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163018_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163069_|
    (##structure
     gx#syntax-quote::t
     '@method
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163082_|
    (##structure
     gx#syntax-quote::t
     'declare
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163086_|
    (##structure
     gx#syntax-quote::t
     ':-
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163088_|
    (##structure
     gx#syntax-quote::t
     ':=
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163089_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163090_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163092_|
    (##structure
     gx#syntax-quote::t
     ':=
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163093_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163107_|
    (##structure
     gx#syntax-quote::t
     ':~
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#with-method-result|
      (lambda (_%stx129506%_)
        (let* ((_%$%g129509129527%_
                (lambda (_%$%g129510129523%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g129510129523%_)))
               (_%$%g129508129629%_
                (lambda (_%$%g129510129531%_)
                  (if (gx#stx-pair? _%$%g129510129531%_)
                      (let ((_%$%e129513129534%_
                             (gx#syntax-e _%$%g129510129531%_)))
                        (let ((_%$%hd129514129538%_
                               (##car _%$%e129513129534%_))
                              (_%$%tl129515129541%_
                               (##cdr _%$%e129513129534%_)))
                          (if (gx#stx-pair? _%$%tl129515129541%_)
                              (let ((_%$%e129516129544%_
                                     (gx#syntax-e _%$%tl129515129541%_)))
                                (let ((_%$%hd129517129548%_
                                       (##car _%$%e129516129544%_))
                                      (_%$%tl129518129551%_
                                       (##cdr _%$%e129516129544%_)))
                                  (if (gx#stx-pair? _%$%tl129518129551%_)
                                      (let ((_%$%e129519129554%_
                                             (gx#syntax-e
                                              _%$%tl129518129551%_)))
                                        (let ((_%$%hd129520129558%_
                                               (##car _%$%e129519129554%_))
                                              (_%$%tl129521129561%_
                                               (##cdr _%$%e129519129554%_)))
                                          (if (gx#stx-null?
                                               _%$%tl129521129561%_)
                                              (let* ((_%type129583%_
                                                      (gx#runtime-binding-type
                                                       (gx#resolve-identifier
                                                        _%$%hd129517129548%_)))
                                                     (_%signature129586%_
                                                      (if (let ()
                                                            (declare
                                                              (not safe))
                                                            (class-instance?
                                                             gerbil/core/contract~TypeInfo#quantified-type-info::t
                                                             _%type129583%_))
                                                          (let ((__obj160695
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%type129583%_))
                    (if (##structure-direct-instance-of?
                         __obj160695
                         'gerbil/core/contract~TypeInfo#quantified-type-info::t)
                        (##unchecked-structure-ref __obj160695 '2 '#f '#f)
                        (unchecked-slot-ref __obj160695 'signature)))
                  _%type129583%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%result129589%_
                                                      (##structure-ref
                                                       (car (let ((__obj160696
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature129586%_))
                      (if (##structure-direct-instance-of?
                           __obj160696
                           'gerbil/core/contract~TypeInfo#lambda-type-info::t)
                          (##unchecked-structure-ref __obj160696 '1 '#f '#f)
                          (class-slot-ref
                           gerbil/core/contract~TypeInfo#lambda-type-info::t
                           __obj160696
                           'arms))))
               '2
               gerbil/core/contract~TypeInfo#procedure-arm-info::t
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%g129594129602%_
                                                      (lambda (_%$%g129595129598%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g129595129598%_)))
                                                     (_%$%g129593129625%_
                                                      (lambda (_%$%g129595129606%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'return-contract)
                                                              (cons _%$%hd129520129558%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%g129595129606%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g129593129625%_
                                                 _%result129589%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g129509129527%_
                                                 _%$%g129510129531%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g129509129527%_
                                         _%$%g129510129531%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g129509129527%_ _%$%g129510129531%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g129509129527%_ _%$%g129510129531%_))))))
          (declare (not safe))
          (_%$%g129508129629%_ _%stx129506%_))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defmethod/c|
      (lambda (_%stx129633%_)
        (letrec ((_%interface-declaration?129636%_
                  (lambda (_%body133857%_)
                    (let* ((_%__stx158663158665%_ _%body133857%_)
                           (_%$%g133863133886%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158663158665%_))))
                      (let ((_%__kont158666158667%_
                             (lambda (_%$%g133865133984%_) '#t))
                            (_%__kont158668158669%_
                             (lambda (_%$%g133873133935%_ _%$%g133874133937%_)
                               (let ()
                                 (declare (not safe))
                                 (_%interface-declaration?129636%_
                                  _%$%g133873133935%_))))
                            (_%__kont158670158671%_ (lambda () '#f))
                            (_%__kont158672158673%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"illegal method definition attributes"
                                _%stx129633%_
                                _%body133857%_))))
                        (let* ((_%$%g133861133908%_
                                (lambda ()
                                  (if (gx#stx-null? _%__stx158663158665%_)
                                      (_%__kont158670158671%_)
                                      (_%__kont158672158673%_))))
                               (_%__match158704158705%_
                                (lambda (_%$%e133875133915%_
                                         _%$%hd133876133919%_
                                         _%$%tl133877133922%_
                                         _%$%e133878133925%_
                                         _%$%hd133879133929%_
                                         _%$%tl133880133932%_)
                                  (let ((_%$%g133873133935%_
                                         _%$%tl133880133932%_)
                                        (_%$%g133874133937%_
                                         _%$%hd133876133919%_))
                                    (if (gx#stx-keyword? _%$%g133874133937%_)
                                        (_%__kont158668158669%_
                                         _%$%g133873133935%_
                                         _%$%g133874133937%_)
                                        (_%__kont158672158673%_)))))
                               (_%__match158698158699%_
                                (lambda (_%$%e133875133915%_
                                         _%$%hd133876133919%_
                                         _%$%tl133877133922%_)
                                  (if (gx#stx-pair? _%$%tl133877133922%_)
                                      (let ((_%$%e133878133925%_
                                             (gx#syntax-e
                                              _%$%tl133877133922%_)))
                                        (let ((_%$%tl133880133932%_
                                               (##cdr _%$%e133878133925%_))
                                              (_%$%hd133879133929%_
                                               (##car _%$%e133878133925%_)))
                                          (_%__match158704158705%_
                                           _%$%e133875133915%_
                                           _%$%hd133876133919%_
                                           _%$%tl133877133922%_
                                           _%$%e133878133925%_
                                           _%$%hd133879133929%_
                                           _%$%tl133880133932%_)))
                                      (_%__kont158672158673%_)))))
                          (if (gx#stx-pair? _%__stx158663158665%_)
                              (let ((_%$%e133866133960%_
                                     (gx#syntax-e _%__stx158663158665%_)))
                                (let ((_%$%tl133868133967%_
                                       (##cdr _%$%e133866133960%_))
                                      (_%$%hd133867133964%_
                                       (##car _%$%e133866133960%_)))
                                  (if (gx#stx-datum? _%$%hd133867133964%_)
                                      (let ((_%$%e133869133970%_
                                             (gx#stx-e _%$%hd133867133964%_)))
                                        (if (equal? _%$%e133869133970%_
                                                    'interface:)
                                            (if (gx#stx-pair?
                                                 _%$%tl133868133967%_)
                                                (let ((_%$%e133870133974%_
                                                       (gx#syntax-e
                                                        _%$%tl133868133967%_)))
                                                  (let ((_%$%tl133872133981%_
                                                         (##cdr _%$%e133870133974%_))
                                                        (_%$%hd133871133978%_
                                                         (##car _%$%e133870133974%_)))
                                                    (_%__kont158666158667%_
                                                     _%$%tl133872133981%_)))
                                                (_%__kont158672158673%_))
                                            (_%__match158698158699%_
                                             _%$%e133866133960%_
                                             _%$%hd133867133964%_
                                             _%$%tl133868133967%_)))
                                      (_%__match158698158699%_
                                       _%$%e133866133960%_
                                       _%$%hd133867133964%_
                                       _%$%tl133868133967%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%g133861133908%_))))))))
                 (_%interface-declaration129638%_
                  (lambda (_%body133715%_)
                    (let _%loop133718%_ ((_%rest133721%_ _%body133715%_)
                                         (_%pre133723%_ '()))
                      (let* ((_%__stx158709158711%_ _%rest133721%_)
                             (_%$%g133726133751%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx158709158711%_))))
                        (let ((_%__kont158712158713%_
                               (lambda (_%$%g133728133829%_
                                        _%$%g133729133831%_)
                                 (if (gx#identifier? _%$%g133729133831%_)
                                     '#!void
                                     (gx#raise-syntax-error
                                      '#f
                                      '"bad interface specification"
                                      _%stx129633%_
                                      _%$%g133729133831%_))
                                 (if (let ()
                                       (declare (not safe))
                                       (_%interface-declaration?129636%_
                                        _%$%g133728133829%_))
                                     (gx#raise-syntax-error
                                      '#f
                                      '"duplicate interface declaration"
                                      _%stx129633%_)
                                     '#!void)
                                 (let* ((_%meta133845%_
                                         (gx#syntax-local-value
                                          _%$%g133729133831%_
                                          false))
                                        (_%id133848%_
                                         (if (##structure-instance-of?
                                              _%meta133845%_
                                              'gerbil/core/contract~TypeInfo#template-info::t)
                                             (##unchecked-structure-ref
                                              _%meta133845%_
                                              '8
                                              '#f
                                              '#f)
                                             _%$%g133729133831%_)))
                                   (if (let ()
                                         (declare (not safe))
                                         (gerbil/core/contract~TypeInfo#syntax-local-interface-info?__0
                                          _%id133848%_))
                                       '#!void
                                       (gx#raise-syntax-error
                                        '#f
                                        '"not defined as an interface"
                                        _%stx129633%_
                                        _%$%g133729133831%_))
                                   (cons _%id133848%_
                                         (append (reverse! _%pre133723%_)
                                                 (gx#syntax->list
                                                  _%$%g133728133829%_))))))
                              (_%__kont158714158715%_
                               (lambda (_%$%g133737133778%_
                                        _%$%g133738133780%_
                                        _%$%g133739133781%_)
                                 (let ((__tmp162974
                                        (cons _%$%g133738133780%_
                                              (cons _%$%g133739133781%_
                                                    _%pre133723%_))))
                                   (declare (not safe))
                                   (_%loop133718%_
                                    _%$%g133737133778%_
                                    __tmp162974)))))
                          (let* ((_%__match158746158747%_
                                  (lambda (_%$%e133740133758%_
                                           _%$%hd133741133762%_
                                           _%$%tl133742133765%_
                                           _%$%e133743133768%_
                                           _%$%hd133744133772%_
                                           _%$%tl133745133775%_)
                                    (let ((_%$%g133737133778%_
                                           _%$%tl133745133775%_)
                                          (_%$%g133738133780%_
                                           _%$%hd133744133772%_)
                                          (_%$%g133739133781%_
                                           _%$%hd133741133762%_))
                                      (if (gx#stx-keyword? _%$%g133739133781%_)
                                          (_%__kont158714158715%_
                                           _%$%g133737133778%_
                                           _%$%g133738133780%_
                                           _%$%g133739133781%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g133726133751%_))))))
                                 (_%__match158740158741%_
                                  (lambda (_%$%e133740133758%_
                                           _%$%hd133741133762%_
                                           _%$%tl133742133765%_)
                                    (if (gx#stx-pair? _%$%tl133742133765%_)
                                        (let ((_%$%e133743133768%_
                                               (gx#syntax-e
                                                _%$%tl133742133765%_)))
                                          (let ((_%$%tl133745133775%_
                                                 (##cdr _%$%e133743133768%_))
                                                (_%$%hd133744133772%_
                                                 (##car _%$%e133743133768%_)))
                                            (_%__match158746158747%_
                                             _%$%e133740133758%_
                                             _%$%hd133741133762%_
                                             _%$%tl133742133765%_
                                             _%$%e133743133768%_
                                             _%$%hd133744133772%_
                                             _%$%tl133745133775%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g133726133751%_))))))
                            (if (gx#stx-pair? _%__stx158709158711%_)
                                (let ((_%$%e133730133805%_
                                       (gx#syntax-e _%__stx158709158711%_)))
                                  (let ((_%$%tl133732133812%_
                                         (##cdr _%$%e133730133805%_))
                                        (_%$%hd133731133809%_
                                         (##car _%$%e133730133805%_)))
                                    (if (gx#stx-datum? _%$%hd133731133809%_)
                                        (let ((_%$%e133733133815%_
                                               (gx#stx-e
                                                _%$%hd133731133809%_)))
                                          (if (equal? _%$%e133733133815%_
                                                      'interface:)
                                              (if (gx#stx-pair?
                                                   _%$%tl133732133812%_)
                                                  (let ((_%$%e133734133819%_
                                                         (gx#syntax-e
                                                          _%$%tl133732133812%_)))
                                                    (let ((_%$%tl133736133826%_
                                                           (##cdr _%$%e133734133819%_))
                                                          (_%$%hd133735133823%_
                                                           (##car _%$%e133734133819%_)))
                                                      (_%__kont158712158713%_
                                                       _%$%tl133736133826%_
                                                       _%$%hd133735133823%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g133726133751%_)))
                                              (_%__match158740158741%_
                                               _%$%e133730133805%_
                                               _%$%hd133731133809%_
                                               _%$%tl133732133812%_)))
                                        (_%__match158740158741%_
                                         _%$%e133730133805%_
                                         _%$%hd133731133809%_
                                         _%$%tl133732133812%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g133726133751%_)))))))))
                 (_%generate-interface-method129639%_
                  (lambda (_%method-id133494%_
                           _%type-id133496%_
                           _%impl133497%_
                           _%rest133498%_)
                    (let* ((_%$%g133500133528%_
                            (lambda (_%$%g133501133524%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g133501133524%_)))
                           (_%$%g133499133711%_
                            (lambda (_%$%g133501133532%_)
                              (if (gx#stx-pair? _%$%g133501133532%_)
                                  (let ((_%$%e133505133535%_
                                         (gx#syntax-e _%$%g133501133532%_)))
                                    (let ((_%$%hd133506133539%_
                                           (##car _%$%e133505133535%_))
                                          (_%$%tl133507133542%_
                                           (##cdr _%$%e133505133535%_)))
                                      (if (gx#stx-pair? _%$%hd133506133539%_)
                                          (let ((_%$%e133508133545%_
                                                 (gx#syntax-e
                                                  _%$%hd133506133539%_)))
                                            (let ((_%$%hd133509133549%_
                                                   (##car _%$%e133508133545%_))
                                                  (_%$%tl133510133552%_
                                                   (##cdr _%$%e133508133545%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl133510133552%_)
                                                  (let ((_g162975_
                                                         (gx#syntax-split-splice
                                                          _%$%tl133510133552%_
                                                          '0)))
                                                    (begin
                                                      (let ((_g162976_
                                                             (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _g162975_)
                         (##values-length _g162975_)
                         1)))
                (if (not (##fx= _g162976_ 2))
                    (error "Context expects 2 values" _g162976_)))
              (let ((_%$%target133511133555%_ (##values-ref _g162975_ 0))
                    (_%$%tl133513133558%_ (##values-ref _g162975_ 1)))
                (if (gx#stx-null? _%$%tl133513133558%_)
                    (letrec ((_%$%loop133514133561%_
                              (lambda (_%$%hd133512133565%_
                                       _%$%rest133518133568%_)
                                (if (gx#stx-pair? _%$%hd133512133565%_)
                                    (let ((_%$%e133515133570%_
                                           (gx#syntax-e _%$%hd133512133565%_)))
                                      (let ((_%$%lp-hd133516133574%_
                                             (##car _%$%e133515133570%_))
                                            (_%$%lp-tl133517133577%_
                                             (##cdr _%$%e133515133570%_)))
                                        (let ((__tmp162977
                                               (cons _%$%lp-hd133516133574%_
                                                     _%$%rest133518133568%_)))
                                          (declare (not safe))
                                          (_%$%loop133514133561%_
                                           _%$%lp-tl133517133577%_
                                           __tmp162977))))
                                    (let ((_%$%rest133519133580%_
                                           (reverse _%$%rest133518133568%_)))
                                      (if (gx#stx-pair? _%$%tl133507133542%_)
                                          (let ((_%$%e133520133583%_
                                                 (gx#syntax-e
                                                  _%$%tl133507133542%_)))
                                            (let ((_%$%hd133521133587%_
                                                   (##car _%$%e133520133583%_))
                                                  (_%$%tl133522133590%_
                                                   (##cdr _%$%e133520133583%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl133522133590%_)
                                                  (let* ((_%info133619%_
                                                          (gx#syntax-local-value
                                                           _%$%hd133509133549%_))
                                                         (_%method-name133622%_
                                                          (gx#stx-e
                                                           _%method-id133494%_))
                                                         (_%template?133625%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (class-instance?
                                                             gerbil/core/contract~TypeInfo#template-interface-info::t
                                                             _%info133619%_)))
                                                         (_%method-sig133628%_
                                                          (if _%template?133625%_
                                                              (agetq _%method-name133622%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (let ((__obj160697 _%info133619%_))
                               (if (##structure-direct-instance-of?
                                    __obj160697
                                    'gerbil/core/contract~TypeInfo#template-interface-info::t)
                                   (##unchecked-structure-ref
                                    __obj160697
                                    '20
                                    '#f
                                    '#f)
                                   (class-slot-ref
                                    gerbil/core/contract~TypeInfo#template-interface-info::t
                                    __obj160697
                                    'method-signatures))))
                      (let ()
                        (declare (not safe))
                        (gerbil/core/contract~TypeInfo#interface-info-method-signature
                         _%info133619%_
                         _%method-name133622%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%method-sig133628%_
                                                        '#!void
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"unknown interface method"
                                                         _%stx129633%_
                                                         _%$%hd133509133549%_
                                                         _%method-id133494%_))
                                                    (let* ((_%$%g133633133648%_
                                                            (lambda (_%$%g133634133644%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g133634133644%_)))
                                                           (_%$%g133632133707%_
                                                            (lambda (_%$%g133634133652%_)
                                                              (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g133634133652%_)
                          (let ((_%$%e133637133655%_
                                 (gx#syntax-e _%$%g133634133652%_)))
                            (let ((_%$%hd133638133659%_
                                   (##car _%$%e133637133655%_))
                                  (_%$%tl133639133662%_
                                   (##cdr _%$%e133637133655%_)))
                              (if (gx#stx-pair? _%$%tl133639133662%_)
                                  (let ((_%$%e133640133665%_
                                         (gx#syntax-e _%$%tl133639133662%_)))
                                    (let ((_%$%hd133641133669%_
                                           (##car _%$%e133640133665%_))
                                          (_%$%tl133642133672%_
                                           (##cdr _%$%e133640133665%_)))
                                      (if (gx#stx-null? _%$%tl133642133672%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defmethod)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '@method~)
                                                            (cons _%$%hd133638133659%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd133521133587%_ '())))
              (cons _%$%hd133641133669%_
                    (foldr (lambda (_%$%g133698133701%_ _%$%g133699133704%_)
                             (cons _%$%g133698133701%_ _%$%g133699133704%_))
                           '()
                           _%$%rest133519133580%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g133633133648%_
                                             _%$%g133634133652%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g133633133648%_
                                     _%$%g133634133652%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g133633133648%_ _%$%g133634133652%_)))))
                   (__tmp162978
                    (list (let ()
                            (declare (not safe))
                            (_%generate-interface-method-name129640%_
                             _%info133619%_
                             _%method-id133494%_))
                          (let ()
                            (declare (not safe))
                            (_%generate-interface-method-implementation129641%_
                             _%type-id133496%_
                             _%method-id133494%_
                             _%impl133497%_
                             _%method-sig133628%_
                             _%info133619%_
                             _%template?133625%_)))))
              (declare (not safe))
              (_%$%g133632133707%_ __tmp162978)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g133500133528%_
                                                     _%$%g133501133532%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g133500133528%_
                                             _%$%g133501133532%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop133514133561%_ _%$%target133511133555%_ '())))
                    (let ()
                      (declare (not safe))
                      (_%$%g133500133528%_ _%$%g133501133532%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g133500133528%_
                                                     _%$%g133501133532%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g133500133528%_
                                             _%$%g133501133532%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g133500133528%_
                                     _%$%g133501133532%_)))))
                           (__tmp162979
                            (list (let ()
                                    (declare (not safe))
                                    (_%interface-declaration129638%_
                                     _%rest133498%_))
                                  _%type-id133496%_)))
                      (declare (not safe))
                      (_%$%g133499133711%_ __tmp162979))))
                 (_%generate-interface-method-name129640%_
                  (lambda (_%info133490%_ _%method-id133492%_)
                    (gx#stx-identifier
                     _%method-id133492%_
                     (let ((__obj160698 _%info133490%_))
                       (if (##structure-direct-instance-of?
                            __obj160698
                            'gerbil/core/contract~TypeInfo#interface-info::t)
                           (##unchecked-structure-ref __obj160698 '5 '#f '#f)
                           (class-slot-ref
                            gerbil/core/contract~TypeInfo#interface-info::t
                            __obj160698
                            'namespace)))
                     '"::"
                     _%method-id133492%_)))
                 (_%generate-interface-method-implementation129641%_
                  (lambda (_%type-id132906%_
                           _%method-id132908%_
                           _%impl132909%_
                           _%method-sig132910%_
                           _%info132911%_
                           _%template?132912%_)
                    (let* ((_%__stx158749158751%_ _%impl132909%_)
                           (_%$%g132915132944%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158749158751%_))))
                      (let ((_%__kont158752158753%_
                             (lambda (_%$%g132917133181%_
                                      _%$%g132918133183%_
                                      _%$%g132919133184%_
                                      _%$%g132920133185%_)
                               (let* ((_%$%g133210133222%_
                                       (lambda (_%$%g133211133218%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g133211133218%_)))
                                      (_%$%g133209133482%_
                                       (lambda (_%$%g133211133226%_)
                                         (if (gx#stx-pair? _%$%g133211133226%_)
                                             (let ((_%$%e133214133229%_
                                                    (gx#syntax-e
                                                     _%$%g133211133226%_)))
                                               (let ((_%$%hd133215133233%_
                                                      (##car _%$%e133214133229%_))
                                                     (_%$%tl133216133236%_
                                                      (##cdr _%$%e133214133229%_)))
                                                 (let* ((_%$%g133255133263%_
                                                         (lambda (_%$%g133256133259%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g133256133259%_)))
                                                        (_%$%g133254133478%_
                                                         (lambda (_%$%g133256133267%_)
                                                           (let* ((_%$%g133283133291%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g133284133287%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g133284133287%_)))
                          (_%$%g133282133474%_
                           (lambda (_%$%g133284133295%_)
                             (let* ((_%$%g133311133319%_
                                     (lambda (_%$%g133312133315%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g133312133315%_)))
                                    (_%$%g133310133470%_
                                     (lambda (_%$%g133312133323%_)
                                       (let* ((_%$%g133339133356%_
                                               (lambda (_%$%g133340133352%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133340133352%_)))
                                              (_%$%g133338133458%_
                                               (lambda (_%$%g133340133360%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g133340133360%_)
                                                     (let ((_g162980_
                                                            (gx#syntax-split-splice
                                                             _%$%g133340133360%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g162981_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g162980_)
                            (##values-length _g162980_)
                            1)))
                   (if (not (##fx= _g162981_ 2))
                       (error "Context expects 2 values" _g162981_)))
                 (let ((_%$%target133342133363%_ (##values-ref _g162980_ 0))
                       (_%$%tl133344133366%_ (##values-ref _g162980_ 1)))
                   (if (gx#stx-null? _%$%tl133344133366%_)
                       (letrec ((_%$%loop133345133369%_
                                 (lambda (_%$%hd133343133373%_
                                          _%$%body133349133376%_)
                                   (if (gx#stx-pair? _%$%hd133343133373%_)
                                       (let ((_%$%e133346133378%_
                                              (gx#syntax-e
                                               _%$%hd133343133373%_)))
                                         (let ((_%$%lp-hd133347133382%_
                                                (##car _%$%e133346133378%_))
                                               (_%$%lp-tl133348133385%_
                                                (##cdr _%$%e133346133378%_)))
                                           (let ((__tmp162982
                                                  (cons _%$%lp-hd133347133382%_
                                                        _%$%body133349133376%_)))
                                             (declare (not safe))
                                             (_%$%loop133345133369%_
                                              _%$%lp-tl133348133385%_
                                              __tmp162982))))
                                       (let* ((_%$%body133350133388%_
                                               (reverse _%$%body133349133376%_))
                                              (_%$%g133408133416%_
                                               (lambda (_%$%g133409133412%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g133409133412%_)))
                                              (_%$%g133407133438%_
                                               (lambda (_%$%g133409133420%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'lambda/c)
                                                       (cons _%$%tl133216133236%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'begin-annotation)
                                 (cons (cons (gx#datum->syntax '#f '@return)
                                             (cons _%$%g133312133323%_ '()))
                                       (cons _%$%g133409133420%_ '())))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp162983
                                               (if (let ()
                                                     (declare (not safe))
                                                     (|gerbil/core/contract~TypeCast[1]#result-predicate|
                                                      _%$%g133284133295%_))
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'with-method-result)
                                                         (cons _%$%g133256133267%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'with-entry-preconditions)
                                   (cons _%$%g133256133267%_
                                         (cons _%$%tl133216133236%_
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'let)
                                                           (cons '()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (foldr (lambda (_%$%g133441133444%_
                                         _%$%g133442133447%_)
                                  (cons _%$%g133441133444%_
                                        _%$%g133442133447%_))
                                '()
                                _%$%body133350133388%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'with-entry-preconditions)
                                                         (cons _%$%g133256133267%_
                                                               (cons _%$%tl133216133236%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax '#f 'let)
                                         (cons '()
                                               (foldr (lambda (_%$%g133449133452%_
                                                               _%$%g133450133455%_)
                                                        (cons _%$%g133449133452%_
                                                              _%$%g133450133455%_))
                                                      '()
                                                      _%$%body133350133388%_)))
                                   '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g133407133438%_ __tmp162983))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop133345133369%_
                            _%$%target133342133363%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g133339133356%_ _%$%g133340133360%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g133339133356%_
                                                        _%$%g133340133360%_)))))
                                              (__tmp162984
                                               (let ((__tmp162985
                                                      (foldr (lambda (_%$%g133461133464%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g133462133467%_)
                       (cons _%$%g133461133464%_ _%$%g133462133467%_))
                     '()
                     _%$%g132917133181%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%method-body129645%_
                                                  _%$%hd133215133233%_
                                                  __tmp162985
                                                  '#t))))
                                         (declare (not safe))
                                         (_%$%g133338133458%_ __tmp162984))))
                                    (__tmp162986
                                     (let ()
                                       (declare (not safe))
                                       (|gerbil/core/contract~TypeCast[1]#resolve-return-type->type-descriptor|
                                        _%stx129633%_
                                        _%$%g133284133295%_))))
                               (declare (not safe))
                               (_%$%g133310133470%_ __tmp162986))))
                          (__tmp162987
                           (gx#syntax-local-introduce
                            (cadr _%method-sig132910%_))))
                     (declare (not safe))
                     (_%$%g133282133474%_ __tmp162987))))
                (__tmp162988
                 (list-ref
                  (let ((__obj160699 _%info132911%_))
                    (if (##structure-direct-instance-of?
                         __obj160699
                         'gerbil/core/contract~TypeInfo#interface-info::t)
                        (##unchecked-structure-ref __obj160699 '14 '#f '#f)
                        (class-slot-ref
                         gerbil/core/contract~TypeInfo#interface-info::t
                         __obj160699
                         'implementation-methods)))
                  (fx- (let ((__tmp162989 (gx#stx-e _%method-id132908%_)))
                         (declare (not safe))
                         (gerbil/core/contract~TypeInfo#interface-info-method-offset
                          _%info132911%_
                          __tmp162989))
                       '2))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g133254133478%_
                                                    __tmp162988))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g133210133222%_
                                                _%$%g133211133226%_)))))
                                      (__tmp162990
                                       (let ((__tmp162991
                                              (car _%method-sig132910%_)))
                                         (declare (not safe))
                                         (_%generate-interface-lambda-head129642%_
                                          _%$%g132919133184%_
                                          _%$%g132918133183%_
                                          _%type-id132906%_
                                          _%method-id132908%_
                                          __tmp162991))))
                                 (declare (not safe))
                                 (_%$%g133209133482%_ __tmp162990))))
                            (_%__kont158756158757%_
                             (lambda ()
                               (let* ((_%index132955%_
                                       (fx- (let ((__tmp162992
                                                   (gx#stx-e
                                                    _%method-id132908%_)))
                                              (declare (not safe))
                                              (gerbil/core/contract~TypeInfo#interface-info-method-offset
                                               _%info132911%_
                                               __tmp162992))
                                            '2))
                                      (_%$%g132958132990%_
                                       (lambda (_%$%g132959132986%_)
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g132959132986%_)))
                                      (_%$%g132957133108%_
                                       (lambda (_%$%g132959132994%_)
                                         (if (gx#stx-pair? _%$%g132959132994%_)
                                             (let ((_%$%e132964132997%_
                                                    (gx#syntax-e
                                                     _%$%g132959132994%_)))
                                               (let ((_%$%hd132965133001%_
                                                      (##car _%$%e132964132997%_))
                                                     (_%$%tl132966133004%_
                                                      (##cdr _%$%e132964132997%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl132966133004%_)
                                                     (let ((_%$%e132967133007%_
                                                            (gx#syntax-e
                                                             _%$%tl132966133004%_)))
                                                       (let ((_%$%hd132968133011%_
                                                              (##car _%$%e132967133007%_))
                                                             (_%$%tl132969133014%_
                                                              (##cdr _%$%e132967133007%_)))
                                                         (if (gx#stx-pair/null?
                                                              _%$%hd132968133011%_)
                                                             (let ((_g162993_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%hd132968133011%_ '0)))
                       (begin
                         (let ((_g162994_
                                (if (##values? _g162993_)
                                    (##values-length _g162993_)
                                    1)))
                           (if (not (##fx= _g162994_ 2))
                               (error "Context expects 2 values" _g162994_)))
                         (let ((_%$%target132970133017%_
                                (##values-ref _g162993_ 0))
                               (_%$%tl132972133020%_
                                (##values-ref _g162993_ 1)))
                           (if (gx#stx-null? _%$%tl132972133020%_)
                               (letrec ((_%$%loop132973133023%_
                                         (lambda (_%$%hd132971133027%_
                                                  _%$%signature132977133030%_)
                                           (if (gx#stx-pair?
                                                _%$%hd132971133027%_)
                                               (let ((_%$%e132974133032%_
                                                      (gx#syntax-e
                                                       _%$%hd132971133027%_)))
                                                 (let ((_%$%lp-hd132975133036%_
                                                        (##car _%$%e132974133032%_))
                                                       (_%$%lp-tl132976133039%_
                                                        (##cdr _%$%e132974133032%_)))
                                                   (let ((__tmp162995
                                                          (cons _%$%lp-hd132975133036%_
                                                                _%$%signature132977133030%_)))
                                                     (declare (not safe))
                                                     (_%$%loop132973133023%_
                                                      _%$%lp-tl132976133039%_
                                                      __tmp162995))))
                                               (let ((_%$%signature132978133042%_
                                                      (reverse _%$%signature132977133030%_)))
                                                 (if (gx#stx-pair?
                                                      _%$%tl132969133014%_)
                                                     (let ((_%$%e132979133045%_
                                                            (gx#syntax-e
                                                             _%$%tl132969133014%_)))
                                                       (let ((_%$%hd132980133049%_
                                                              (##car _%$%e132979133045%_))
                                                             (_%$%tl132981133052%_
                                                              (##cdr _%$%e132979133045%_)))
                                                         (if (gx#stx-pair?
                                                              _%$%tl132981133052%_)
                                                             (let ((_%$%e132982133055%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%tl132981133052%_)))
                       (let ((_%$%hd132983133059%_ (##car _%$%e132982133055%_))
                             (_%$%tl132984133062%_
                              (##cdr _%$%e132982133055%_)))
                         (if (gx#stx-null? _%$%tl132984133062%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '@interface-implementation)
                                               (cons _%$%hd132965133001%_
                                                     (cons _%$%hd132980133049%_
                                                           (foldr (lambda (_%$%g133099133102%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g133100133105%_)
                            (cons _%$%g133099133102%_ _%$%g133100133105%_))
                          '()
                          _%$%signature132978133042%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (cons _%$%hd132983133059%_ '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g132958132990%_ _%$%g132959132994%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g132958132990%_ _%$%g132959132994%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132958132990%_
                                                        _%$%g132959132994%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop132973133023%_
                                    _%$%target132970133017%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g132958132990%_ _%$%g132959132994%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g132958132990%_ _%$%g132959132994%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g132958132990%_
                                                        _%$%g132959132994%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g132958132990%_
                                                _%$%g132959132994%_)))))
                                      (__tmp162996
                                       (list (gx#core-quote-syntax
                                              (list-ref
                                               (let ((__obj160700
                                                      _%info132911%_))
                                                 (if (##structure-direct-instance-of?
                                                      __obj160700
                                                      'gerbil/core/contract~TypeInfo#interface-info::t)
                                                     (##unchecked-structure-ref
                                                      __obj160700
                                                      '14
                                                      '#f
                                                      '#f)
                                                     (class-slot-ref
                                                      gerbil/core/contract~TypeInfo#interface-info::t
                                                      __obj160700
                                                      'implementation-methods)))
                                               _%index132955%_))
                                             (if (or _%template?132912%_
                                                     (pair? (cddr _%method-sig132910%_)))
                                                 (cons (let ((__obj160701
                                                              (##structure
                                                               gerbil/core/contract~TypeInfo#lambda-type-info::t
                                                               '#f)))
                                                         (##unchecked-structure-set!
                                                          __obj160701
                                                          (cons (let ((__tmp162998
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons (gx#genident 'self)
                                     (car _%method-sig132910%_)))
                              (__tmp162997 (cadr _%method-sig132910%_)))
                          (declare (not safe))
                          (|gerbil/core/contract~Interface[1]#procedure-arm__0|
                           __tmp162998
                           __tmp162997))
                        '())
                  '1
                  '#f
                  '#f)
                 __obj160701)
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                             (let ()
                                               (declare (not safe))
                                               (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                                _%stx129633%_
                                                _%type-id132906%_))
                                             _%impl132909%_)))
                                 (declare (not safe))
                                 (_%$%g132957133108%_ __tmp162996)))))
                        (let ((_%__match158784158785%_
                               (lambda (_%$%e132921133123%_
                                        _%$%hd132922133127%_
                                        _%$%tl132923133130%_
                                        _%$%e132924133133%_
                                        _%$%hd132925133137%_
                                        _%$%tl132926133140%_
                                        _%$%e132927133143%_
                                        _%$%hd132928133147%_
                                        _%$%tl132929133150%_
                                        _%__splice158754158755%_
                                        _%$%target132930133153%_
                                        _%$%tl132932133156%_)
                                 (letrec ((_%$%loop132933133159%_
                                           (lambda (_%$%hd132931133163%_
                                                    _%$%body132937133166%_)
                                             (if (gx#stx-pair?
                                                  _%$%hd132931133163%_)
                                                 (let ((_%$%e132934133168%_
                                                        (gx#syntax-e
                                                         _%$%hd132931133163%_)))
                                                   (let ((_%$%lp-tl132936133175%_
                                                          (##cdr _%$%e132934133168%_))
                                                         (_%$%lp-hd132935133172%_
                                                          (##car _%$%e132934133168%_)))
                                                     (let ((__tmp162999
                                                            (cons _%$%lp-hd132935133172%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%body132937133166%_)))
               (declare (not safe))
               (_%$%loop132933133159%_ _%$%lp-tl132936133175%_ __tmp162999))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%body132938133178%_
                                                        (reverse _%$%body132937133166%_)))
                                                   (let ((_%$%g132917133181%_
                                                          _%$%body132938133178%_)
                                                         (_%$%g132918133183%_
                                                          _%$%tl132929133150%_)
                                                         (_%$%g132919133184%_
                                                          _%$%hd132928133147%_)
                                                         (_%$%g132920133185%_
                                                          _%$%hd132922133127%_))
                                                     (if (and (gx#identifier?
                                                               _%$%g132920133185%_)
                                                              (or (gx#free-identifier=?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g132920133185%_
                           (gx#datum->syntax '#f 'lambda/c))
                          (gx#free-identifier=?
                           _%$%g132920133185%_
                           (gx#datum->syntax '#f 'lambda)))
                      (let ()
                        (declare (not safe))
                        (_%method-receiver?129643%_ _%$%g132919133184%_)))
                 (_%__kont158752158753%_
                  _%$%g132917133181%_
                  _%$%g132918133183%_
                  _%$%g132919133184%_
                  _%$%g132920133185%_)
                 (_%__kont158756158757%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop132933133159%_
                                      _%$%target132930133153%_
                                      '()))))))
                          (if (gx#stx-pair? _%__stx158749158751%_)
                              (let ((_%$%e132921133123%_
                                     (gx#syntax-e _%__stx158749158751%_)))
                                (let ((_%$%tl132923133130%_
                                       (##cdr _%$%e132921133123%_))
                                      (_%$%hd132922133127%_
                                       (##car _%$%e132921133123%_)))
                                  (if (gx#stx-pair? _%$%tl132923133130%_)
                                      (let ((_%$%e132924133133%_
                                             (gx#syntax-e
                                              _%$%tl132923133130%_)))
                                        (let ((_%$%tl132926133140%_
                                               (##cdr _%$%e132924133133%_))
                                              (_%$%hd132925133137%_
                                               (##car _%$%e132924133133%_)))
                                          (if (gx#stx-pair?
                                               _%$%hd132925133137%_)
                                              (let ((_%$%e132927133143%_
                                                     (gx#syntax-e
                                                      _%$%hd132925133137%_)))
                                                (let ((_%$%tl132929133150%_
                                                       (##cdr _%$%e132927133143%_))
                                                      (_%$%hd132928133147%_
                                                       (##car _%$%e132927133143%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%tl132926133140%_)
                                                      (let ((_%__splice158754158755%_
                                                             (gx#syntax-split-splice->vector
                                                              _%$%tl132926133140%_
                                                              '0)))
                                                        (let ((_%$%tl132932133156%_
                                                               (##vector-ref
                                                                _%__splice158754158755%_
                                                                '1))
                                                              (_%$%target132930133153%_
                                                               (##vector-ref
                                                                _%__splice158754158755%_
                                                                '0)))
                                                          (if (gx#stx-null?
                                                               _%$%tl132932133156%_)
                                                              (_%__match158784158785%_
                                                               _%$%e132921133123%_
                                                               _%$%hd132922133127%_
                                                               _%$%tl132923133130%_
                                                               _%$%e132924133133%_
                                                               _%$%hd132925133137%_
                                                               _%$%tl132926133140%_
                                                               _%$%e132927133143%_
                                                               _%$%hd132928133147%_
                                                               _%$%tl132929133150%_
                                                               _%__splice158754158755%_
                                                               _%$%target132930133153%_
                                                               _%$%tl132932133156%_)
                                                              (_%__kont158756158757%_))))
                                                      (_%__kont158756158757%_))))
                                              (_%__kont158756158757%_))))
                                      (_%__kont158756158757%_))))
                              (_%__kont158756158757%_)))))))
                 (_%generate-interface-lambda-head129642%_
                  (lambda (_%self132886%_
                           _%args132888%_
                           _%type-id132889%_
                           _%method-id132890%_
                           _%sig132891%_)
                    (let* ((_%receiver132893%_
                            (let ()
                              (declare (not safe))
                              (_%lambda-receiver129646%_ _%self132886%_)))
                           (_g163000_
                            (let ()
                              (declare (not safe))
                              (_%lambda-signature-explode129647%_
                               _%sig132891%_))))
                      (begin
                        (let ((_g163001_
                               (if (##values? _g163000_)
                                   (##values-length _g163000_)
                                   1)))
                          (if (not (##fx= _g163001_ 3))
                              (error "Context expects 3 values" _g163001_)))
                        (let ((_%positionals132896%_
                               (##values-ref _g163000_ 0))
                              (_%keywords132898%_ (##values-ref _g163000_ 1))
                              (_%tail132899%_ (##values-ref _g163000_ 2)))
                          (let ((_%head132901%_
                                 (let ()
                                   (declare (not safe))
                                   (_%lambda-head129652%_
                                    _%self132886%_
                                    _%args132888%_
                                    _%positionals132896%_
                                    _%keywords132898%_
                                    _%tail132899%_
                                    _%type-id132889%_))))
                            (cons _%receiver132893%_ _%head132901%_)))))))
                 (_%method-receiver?129643%_
                  (lambda (_%self132782%_)
                    (let* ((_%__stx158787158789%_ _%self132782%_)
                           (_%$%g132786132805%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx158787158789%_))))
                      (let ((_%__kont158790158791%_
                             (lambda (_%$%g132788132853%_
                                      _%$%g132789132855%_
                                      _%$%g132790132856%_)
                               (if (gx#identifier? _%$%g132790132856%_)
                                   (if (gx#identifier? _%$%g132789132855%_)
                                       (let ((_%$e132874%_
                                              (gx#free-identifier=?
                                               _%$%g132789132855%_
                                               (gx#datum->syntax '#f ':))))
                                         (if _%$e132874%_
                                             _%$e132874%_
                                             (let ((_%$e132878%_
                                                    (gx#free-identifier=?
                                                     _%$%g132789132855%_
                                                     (gx#datum->syntax
                                                      '#f
                                                      ':-))))
                                               (if _%$e132878%_
                                                   _%$e132878%_
                                                   (gx#free-identifier=?
                                                    _%$%g132789132855%_
                                                    (gx#datum->syntax
                                                     '#f
                                                     '::-))))))
                                       '#f)
                                   '#f)))
                            (_%__kont158792158793%_
                             (lambda () (gx#identifier? _%self132782%_))))
                        (if (gx#stx-pair? _%__stx158787158789%_)
                            (let ((_%$%e132791132823%_
                                   (gx#syntax-e _%__stx158787158789%_)))
                              (let ((_%$%tl132793132830%_
                                     (##cdr _%$%e132791132823%_))
                                    (_%$%hd132792132827%_
                                     (##car _%$%e132791132823%_)))
                                (if (gx#stx-pair? _%$%tl132793132830%_)
                                    (let ((_%$%e132794132833%_
                                           (gx#syntax-e _%$%tl132793132830%_)))
                                      (let ((_%$%tl132796132840%_
                                             (##cdr _%$%e132794132833%_))
                                            (_%$%hd132795132837%_
                                             (##car _%$%e132794132833%_)))
                                        (if (gx#stx-pair? _%$%tl132796132840%_)
                                            (let ((_%$%e132797132843%_
                                                   (gx#syntax-e
                                                    _%$%tl132796132840%_)))
                                              (let ((_%$%tl132799132850%_
                                                     (##cdr _%$%e132797132843%_))
                                                    (_%$%hd132798132847%_
                                                     (##car _%$%e132797132843%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl132799132850%_)
                                                    (_%__kont158790158791%_
                                                     _%$%hd132798132847%_
                                                     _%$%hd132795132837%_
                                                     _%$%hd132792132827%_)
                                                    (_%__kont158792158793%_))))
                                            (_%__kont158792158793%_))))
                                    (_%__kont158792158793%_))))
                            (_%__kont158792158793%_))))))
                 (_%method-receiver129644%_
                  (lambda (_%self132694%_ _%type-id132696%_)
                    (if (gx#identifier? _%self132694%_)
                        (cons _%self132694%_
                              (cons '::- (cons _%type-id132696%_ '())))
                        (let* ((_%$%g132698132717%_
                                (lambda (_%$%g132699132713%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g132699132713%_)))
                               (_%$%g132697132778%_
                                (lambda (_%$%g132699132721%_)
                                  (if (gx#stx-pair? _%$%g132699132721%_)
                                      (let ((_%$%e132703132724%_
                                             (gx#syntax-e
                                              _%$%g132699132721%_)))
                                        (let ((_%$%hd132704132728%_
                                               (##car _%$%e132703132724%_))
                                              (_%$%tl132705132731%_
                                               (##cdr _%$%e132703132724%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl132705132731%_)
                                              (let ((_%$%e132706132734%_
                                                     (gx#syntax-e
                                                      _%$%tl132705132731%_)))
                                                (let ((_%$%hd132707132738%_
                                                       (##car _%$%e132706132734%_))
                                                      (_%$%tl132708132741%_
                                                       (##cdr _%$%e132706132734%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl132708132741%_)
                                                      (let ((_%$%e132709132744%_
                                                             (gx#syntax-e
                                                              _%$%tl132708132741%_)))
                                                        (let ((_%$%hd132710132748%_
                                                               (##car _%$%e132709132744%_))
                                                              (_%$%tl132711132751%_
                                                               (##cdr _%$%e132709132744%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl132711132751%_)
                                                              (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 (declare (not safe))
                                 (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                  _%stx129633%_
                                  _%$%hd132710132748%_))
                               (let ()
                                 (declare (not safe))
                                 (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                  _%stx129633%_
                                  _%type-id132696%_)))
                          (if (or (gx#free-identifier=?
                                   _%$%hd132707132738%_
                                   (gx#datum->syntax '#f ':))
                                  (gx#free-identifier=?
                                   _%$%hd132707132738%_
                                   (gx#datum->syntax '#f '::-)))
                              (cons _%$%hd132704132728%_
                                    (cons '::- (cons _%type-id132696%_ '())))
                              (cons _%$%hd132704132728%_
                                    (cons ':- (cons _%type-id132696%_ '()))))
                          (gx#raise-syntax-error
                           '#f
                           '"unexpected self type"
                           _%stx129633%_
                           _%self132694%_
                           _%type-id132696%_))
                      (let ()
                        (declare (not safe))
                        (_%$%g132698132717%_ _%$%g132699132721%_)))))
              (let ()
                (declare (not safe))
                (_%$%g132698132717%_ _%$%g132699132721%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g132698132717%_
                                                 _%$%g132699132721%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g132698132717%_
                                         _%$%g132699132721%_))))))
                          (declare (not safe))
                          (_%$%g132697132778%_ _%self132694%_)))))
                 (_%method-body129645%_
                  (lambda (_%receiver132479%_
                           _%body132481%_
                           _%interface?132482%_)
                    (let* ((_%$%g132484132492%_
                            (lambda (_%$%g132485132488%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g132485132488%_)))
                           (_%$%g132483132690%_
                            (lambda (_%$%g132485132496%_)
                              (let* ((_%__stx158817158819%_ _%body132481%_)
                                     (_%$%g132512132546%_
                                      (lambda ()
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx158817158819%_))))
                                (let ((_%__kont158820158821%_
                                       (lambda (_%$%g132514132659%_
                                                _%$%g132515132661%_)
                                         (if _%interface?132482%_
                                             (gx#raise-syntax-error
                                              '#f
                                              '"unexpected return type"
                                              _%stx129633%_
                                              _%$%g132515132661%_)
                                             (cons (gx#datum->syntax '#f '=>)
                                                   (cons _%$%g132515132661%_
                                                         (cons (gx#stx-wrap-source
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'with-receiver)
                              (cons _%$%g132485132496%_
                                    (foldr (lambda (_%$%g132677132680%_
                                                    _%$%g132678132683%_)
                                             (cons _%$%g132677132680%_
                                                   _%$%g132678132683%_))
                                           '()
                                           _%$%g132514132659%_)))
                        (gx#stx-source _%stx129633%_))
                       '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (_%__kont158824158825%_
                                       (lambda (_%$%g132531132581%_)
                                         (cons (gx#stx-wrap-source
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'with-receiver)
                                                      (cons _%$%g132485132496%_
                                                            (foldr (lambda (_%$%g132595132598%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%g132596132601%_)
                             (cons _%$%g132595132598%_ _%$%g132596132601%_))
                           '()
                           _%$%g132531132581%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#stx-source _%stx129633%_))
                                               '()))))
                                  (let* ((_%__match158860158861%_
                                          (lambda (_%__splice158826158827%_
                                                   _%$%target132532132553%_
                                                   _%$%tl132534132556%_)
                                            (letrec ((_%$%loop132535132559%_
                                                      (lambda (_%$%hd132533132563%_
                                                               _%$%body132539132566%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd132533132563%_)
                                                            (let ((_%$%e132536132568%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd132533132563%_)))
                      (let ((_%$%lp-tl132538132575%_
                             (##cdr _%$%e132536132568%_))
                            (_%$%lp-hd132537132572%_
                             (##car _%$%e132536132568%_)))
                        (let ((__tmp163002
                               (cons _%$%lp-hd132537132572%_
                                     _%$%body132539132566%_)))
                          (declare (not safe))
                          (_%$%loop132535132559%_
                           _%$%lp-tl132538132575%_
                           __tmp163002))))
                    (let ((_%$%body132540132578%_
                           (reverse _%$%body132539132566%_)))
                      (declare (not safe))
                      (_%__kont158824158825%_ _%$%body132540132578%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop132535132559%_
                                                 _%$%target132532132553%_
                                                 '())))))
                                         (_%$%g132511132604%_
                                          (lambda ()
                                            (if (gx#stx-pair/null?
                                                 _%__stx158817158819%_)
                                                (let ((_%__splice158826158827%_
                                                       (gx#syntax-split-splice->vector
                                                        _%__stx158817158819%_
                                                        '0)))
                                                  (let ((_%$%tl132534132556%_
                                                         (##vector-ref
                                                          _%__splice158826158827%_
                                                          '1))
                                                        (_%$%target132532132553%_
                                                         (##vector-ref
                                                          _%__splice158826158827%_
                                                          '0)))
                                                    (if (gx#stx-null?
                                                         _%$%tl132534132556%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%__match158860158861%_
                                                           _%__splice158826158827%_
                                                           _%$%target132532132553%_
                                                           _%$%tl132534132556%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g132512132546%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g132512132546%_)))))
                                         (_%__match158852158853%_
                                          (lambda (_%$%e132516132611%_
                                                   _%$%hd132517132615%_
                                                   _%$%tl132518132618%_
                                                   _%$%e132519132621%_
                                                   _%$%hd132520132625%_
                                                   _%$%tl132521132628%_
                                                   _%__splice158822158823%_
                                                   _%$%target132522132631%_
                                                   _%$%tl132524132634%_)
                                            (letrec ((_%$%loop132525132637%_
                                                      (lambda (_%$%hd132523132641%_
                                                               _%$%body132529132644%_)
                                                        (if (gx#stx-pair?
                                                             _%$%hd132523132641%_)
                                                            (let ((_%$%e132526132646%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%hd132523132641%_)))
                      (let ((_%$%lp-tl132528132653%_
                             (##cdr _%$%e132526132646%_))
                            (_%$%lp-hd132527132650%_
                             (##car _%$%e132526132646%_)))
                        (let ((__tmp163003
                               (cons _%$%lp-hd132527132650%_
                                     _%$%body132529132644%_)))
                          (declare (not safe))
                          (_%$%loop132525132637%_
                           _%$%lp-tl132528132653%_
                           __tmp163003))))
                    (let ((_%$%body132530132656%_
                           (reverse _%$%body132529132644%_)))
                      (declare (not safe))
                      (_%__kont158820158821%_
                       _%$%body132530132656%_
                       _%$%hd132520132625%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%loop132525132637%_
                                                 _%$%target132522132631%_
                                                 '()))))))
                                    (if (gx#stx-pair? _%__stx158817158819%_)
                                        (let ((_%$%e132516132611%_
                                               (gx#syntax-e
                                                _%__stx158817158819%_)))
                                          (let ((_%$%tl132518132618%_
                                                 (##cdr _%$%e132516132611%_))
                                                (_%$%hd132517132615%_
                                                 (##car _%$%e132516132611%_)))
                                            (if (gx#identifier?
                                                 _%$%hd132517132615%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163004_|
                                                     _%$%hd132517132615%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl132518132618%_)
                                                        (let ((_%$%e132519132621%_
                                                               (gx#syntax-e
                                                                _%$%tl132518132618%_)))
                                                          (let ((_%$%tl132521132628%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e132519132621%_))
                        (_%$%hd132520132625%_ (##car _%$%e132519132621%_)))
                    (if (gx#stx-pair/null? _%$%tl132521132628%_)
                        (let ((_%__splice158822158823%_
                               (gx#syntax-split-splice->vector
                                _%$%tl132521132628%_
                                '0)))
                          (let ((_%$%tl132524132634%_
                                 (##vector-ref _%__splice158822158823%_ '1))
                                (_%$%target132522132631%_
                                 (##vector-ref _%__splice158822158823%_ '0)))
                            (if (gx#stx-null? _%$%tl132524132634%_)
                                (let ()
                                  (declare (not safe))
                                  (_%__match158852158853%_
                                   _%$%e132516132611%_
                                   _%$%hd132517132615%_
                                   _%$%tl132518132618%_
                                   _%$%e132519132621%_
                                   _%$%hd132520132625%_
                                   _%$%tl132521132628%_
                                   _%__splice158822158823%_
                                   _%$%target132522132631%_
                                   _%$%tl132524132634%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g132511132604%_)))))
                        (let () (declare (not safe)) (_%$%g132511132604%_)))))
                (let () (declare (not safe)) (_%$%g132511132604%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g132511132604%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g132511132604%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g132511132604%_)))))))))
                      (declare (not safe))
                      (_%$%g132483132690%_ _%receiver132479%_))))
                 (_%lambda-receiver129646%_
                  (lambda (_%self132476%_)
                    (if (gx#identifier? _%self132476%_)
                        _%self132476%_
                        (gx#stx-car _%self132476%_))))
                 (_%lambda-signature-explode129647%_
                  (lambda (_%sig132369%_)
                    (let _%loop132372%_ ((_%rest132375%_ _%sig132369%_)
                                         (_%args132377%_ '())
                                         (_%kws132378%_ '()))
                      (let* ((_%$%rest132379132394%_ _%rest132375%_)
                             (_%$%E132383132400%_
                              (lambda ()
                                (error '"No clause matching"
                                       _%$%rest132379132394%_
                                       '([(? keyword? key) hd . rest])
                                       '([hd . rest])
                                       '(tail))
                                (void))))
                        (let ((_%$%K132388132451%_
                               (lambda (_%rest132446%_
                                        _%hd132448%_
                                        _%key132449%_)
                                 (let ((__tmp163005
                                        (cons (let ()
                                                (declare (not safe))
                                                (_%argument-type129648%_
                                                 _%hd132448%_))
                                              (cons _%key132449%_
                                                    _%kws132378%_))))
                                   (declare (not safe))
                                   (_%loop132372%_
                                    _%rest132446%_
                                    _%args132377%_
                                    __tmp163005))))
                              (_%$%K132385132426%_
                               (lambda (_%rest132422%_ _%hd132424%_)
                                 (let ((__tmp163006
                                        (cons (let ()
                                                (declare (not safe))
                                                (_%argument-type129648%_
                                                 _%hd132424%_))
                                              _%args132377%_)))
                                   (declare (not safe))
                                   (_%loop132372%_
                                    _%rest132422%_
                                    __tmp163006
                                    _%kws132378%_))))
                              (_%$%K132384132409%_
                               (lambda (_%tail132406%_)
                                 (values (reverse! _%args132377%_)
                                         (reverse! _%kws132378%_)
                                         (gx#stx-e _%tail132406%_)))))
                          (if (pair? _%$%rest132379132394%_)
                              (let ((_%$%tl132390132458%_
                                     (##cdr _%$%rest132379132394%_))
                                    (_%$%hd132389132455%_
                                     (##car _%$%rest132379132394%_)))
                                (if (keyword? _%$%hd132389132455%_)
                                    (if (pair? _%$%tl132390132458%_)
                                        (let ((_%$%tl132392132467%_
                                               (##cdr _%$%tl132390132458%_))
                                              (_%$%hd132391132464%_
                                               (##car _%$%tl132390132458%_)))
                                          (let ((_%key132461%_
                                                 _%$%hd132389132455%_)
                                                (_%hd132470%_
                                                 _%$%hd132391132464%_)
                                                (_%rest132473%_
                                                 _%$%tl132392132467%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K132388132451%_
                                               _%rest132473%_
                                               _%hd132470%_
                                               _%key132461%_))))
                                        (let ((_%hd132436%_
                                               _%$%hd132389132455%_)
                                              (_%rest132439%_
                                               _%$%tl132390132458%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K132385132426%_
                                             _%rest132439%_
                                             _%hd132436%_))))
                                    (let ((_%hd132436%_ _%$%hd132389132455%_)
                                          (_%rest132439%_
                                           _%$%tl132390132458%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K132385132426%_
                                         _%rest132439%_
                                         _%hd132436%_)))))
                              (let ((_%tail132413%_ _%$%rest132379132394%_))
                                (declare (not safe))
                                (_%$%K132384132409%_ _%tail132413%_))))))))
                 (_%argument-type129648%_
                  (lambda (_%arg132265%_)
                    (let* ((_%$%arg132267132283%_ _%arg132265%_)
                           (_%$%else132271132295%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"BUG: unexpected argument in signature"
                               _%stx129633%_
                               _%arg132265%_))))
                      (let ((_%$%K132281132365%_ (lambda () '(:- :t)))
                            (_%$%K132276132337%_
                             (lambda (_%default132333%_ _%id132335%_)
                               '(:- :t)))
                            (_%$%K132273132311%_
                             (lambda (_%contract132301%_ _%id132303%_)
                               (if (let ()
                                     (declare (not safe))
                                     (|gerbil/core/contract~Interface[1]#signature-contract?|
                                      _%contract132301%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%extract-type129649%_
                                      _%contract132301%_))
                                   (if (and (pair? _%contract132301%_)
                                            (let ((__tmp163007
                                                   (##cdr _%contract132301%_)))
                                              (declare (not safe))
                                              (|gerbil/core/contract~Interface[1]#signature-contract?|
                                               __tmp163007)))
                                       (let ((__tmp163008
                                              (##cdr _%contract132301%_)))
                                         (declare (not safe))
                                         (_%extract-type129649%_ __tmp163008))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"BUG: unexpected argument contract in signature"
                                        _%stx129633%_
                                        _%arg132265%_))))))
                        (let ((_%$%try-match132269132359%_
                               (lambda ()
                                 (if (pair? _%$%arg132267132283%_)
                                     (let ((_%$%tl132278132344%_
                                            (##cdr _%$%arg132267132283%_))
                                           (_%$%hd132277132341%_
                                            (##car _%$%arg132267132283%_)))
                                       (if (pair? _%$%tl132278132344%_)
                                           (let ((_%$%tl132280132353%_
                                                  (##cdr _%$%tl132278132344%_))
                                                 (_%$%hd132279132350%_
                                                  (##car _%$%tl132278132344%_)))
                                             (if (null? _%$%tl132280132353%_)
                                                 (let ((_%id132347%_
                                                        _%$%hd132277132341%_)
                                                       (_%default132356%_
                                                        _%$%hd132279132350%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K132276132337%_
                                                      _%default132356%_
                                                      _%id132347%_)))
                                                 (let ((_%id132321%_
                                                        _%$%hd132277132341%_)
                                                       (_%contract132324%_
                                                        _%$%tl132278132344%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K132273132311%_
                                                      _%contract132324%_
                                                      _%id132321%_)))))
                                           (let ((_%id132321%_
                                                  _%$%hd132277132341%_)
                                                 (_%contract132324%_
                                                  _%$%tl132278132344%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%K132273132311%_
                                                _%contract132324%_
                                                _%id132321%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else132271132295%_))))))
                          (if (gx#identifier? _%$%arg132267132283%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K132281132365%_))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match132269132359%_))))))))
                 (_%extract-type129649%_
                  (lambda (_%contract132144%_)
                    (let* ((_%$%contract132146132157%_ _%contract132144%_)
                           (_%$%E132149132163%_
                            (lambda ()
                              (error '"No clause matching"
                                     _%$%contract132146132157%_
                                     '([sigil detail . rest])
                                     '([]))
                              (void))))
                      (let ((_%$%K132151132240%_
                             (lambda (_%rest132179%_
                                      _%detail132181%_
                                      _%sigil132182%_)
                               (if (or (gx#free-identifier=?
                                        _%sigil132182%_
                                        (gx#datum->syntax '#f ':))
                                       (gx#free-identifier=?
                                        _%sigil132182%_
                                        (gx#datum->syntax '#f '::-)))
                                   (cons '::-
                                         (cons (gx#syntax-local-introduce
                                                _%detail132181%_)
                                               '()))
                                   (if (gx#free-identifier=?
                                        _%sigil132182%_
                                        (gx#datum->syntax '#f ':-))
                                       (cons ':-
                                             (cons (gx#syntax-local-introduce
                                                    _%detail132181%_)
                                                   '()))
                                       (if (gx#free-identifier=?
                                            _%sigil132182%_
                                            (gx#datum->syntax '#f ':^))
                                           (cons ':^
                                                 (cons (gx#syntax-local-introduce
                                                        _%detail132181%_)
                                                       '()))
                                           (if (gx#free-identifier=?
                                                _%sigil132182%_
                                                (gx#datum->syntax '#f ':?))
                                               (let* ((_%$%g132196132204%_
                                                       (lambda (_%$%g132197132200%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g132197132200%_)))
                                                      (_%$%g132195132228%_
                                                       (lambda (_%$%g132197132208%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                '::-)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'Maybe)
                                   (cons _%$%g132197132208%_ '()))
                             '()))))
              (__tmp163009 (gx#syntax-local-introduce _%detail132181%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g132195132228%_
                                                  __tmp163009))
                                               (if (or (gx#free-identifier=?
                                                        _%sigil132182%_
                                                        (gx#datum->syntax
                                                         '#f
                                                         ':~))
                                                       (gx#free-identifier=?
                                                        _%sigil132182%_
                                                        (gx#datum->syntax
                                                         '#f
                                                         ':=)))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%extract-type129649%_
                                                      _%rest132179%_))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"BUG: unexpected contract sigil in signature"
                                                    _%stx129633%_
                                                    _%sigil132182%_))))))))
                            (_%$%K132150132171%_ (lambda () '(:- :t))))
                        (let ((_%$%try-match132148132175%_
                               (lambda ()
                                 (if (null? _%$%contract132146132157%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K132150132171%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E132149132163%_))))))
                          (if (pair? _%$%contract132146132157%_)
                              (let ((_%$%tl132153132247%_
                                     (##cdr _%$%contract132146132157%_))
                                    (_%$%hd132152132244%_
                                     (##car _%$%contract132146132157%_)))
                                (if (pair? _%$%tl132153132247%_)
                                    (let ((_%$%tl132155132256%_
                                           (##cdr _%$%tl132153132247%_))
                                          (_%$%hd132154132253%_
                                           (##car _%$%tl132153132247%_)))
                                      (let ((_%sigil132250%_
                                             _%$%hd132152132244%_)
                                            (_%detail132259%_
                                             _%$%hd132154132253%_)
                                            (_%rest132262%_
                                             _%$%tl132155132256%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%K132151132240%_
                                           _%rest132262%_
                                           _%detail132259%_
                                           _%sigil132250%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E132149132163%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%try-match132148132175%_))))))))
                 (_%lambda-argument?129650%_
                  (lambda (_%arg132035%_)
                    (let ((_%$e132038%_ (gx#identifier? _%arg132035%_)))
                      (if _%$e132038%_
                          _%$e132038%_
                          (let* ((_%__stx158911158913%_ _%arg132035%_)
                                 (_%$%g132043132064%_
                                  (lambda ()
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx158911158913%_))))
                            (let ((_%__kont158914158915%_
                                   (lambda (_%$%g132045132120%_
                                            _%$%g132046132122%_)
                                     (gx#identifier? _%$%g132046132122%_)))
                                  (_%__kont158918158919%_ (lambda () '#f)))
                              (let ((_%__match158934158935%_
                                     (lambda (_%$%e132047132082%_
                                              _%$%hd132048132086%_
                                              _%$%tl132049132089%_
                                              _%__splice158916158917%_
                                              _%$%target132050132092%_
                                              _%$%tl132052132095%_)
                                       (letrec ((_%$%loop132053132098%_
                                                 (lambda (_%$%hd132051132102%_
                                                          _%$%contract132057132105%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd132051132102%_)
                                                       (let ((_%$%e132054132107%_
                                                              (gx#syntax-e
                                                               _%$%hd132051132102%_)))
                                                         (let ((_%$%lp-tl132056132114%_
                                                                (##cdr _%$%e132054132107%_))
                                                               (_%$%lp-hd132055132111%_
                                                                (##car _%$%e132054132107%_)))
                                                           (let ((__tmp163010
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd132055132111%_
                                _%$%contract132057132105%_)))
                     (declare (not safe))
                     (_%$%loop132053132098%_
                      _%$%lp-tl132056132114%_
                      __tmp163010))))
               (let ((_%$%contract132058132117%_
                      (reverse _%$%contract132057132105%_)))
                 (_%__kont158914158915%_
                  _%$%contract132058132117%_
                  _%$%hd132048132086%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop132053132098%_
                                            _%$%target132050132092%_
                                            '()))))))
                                (if (gx#stx-pair? _%__stx158911158913%_)
                                    (let ((_%$%e132047132082%_
                                           (gx#syntax-e
                                            _%__stx158911158913%_)))
                                      (let ((_%$%tl132049132089%_
                                             (##cdr _%$%e132047132082%_))
                                            (_%$%hd132048132086%_
                                             (##car _%$%e132047132082%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl132049132089%_)
                                            (let ((_%__splice158916158917%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl132049132089%_
                                                    '0)))
                                              (let ((_%$%tl132052132095%_
                                                     (##vector-ref
                                                      _%__splice158916158917%_
                                                      '1))
                                                    (_%$%target132050132092%_
                                                     (##vector-ref
                                                      _%__splice158916158917%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl132052132095%_)
                                                    (_%__match158934158935%_
                                                     _%$%e132047132082%_
                                                     _%$%hd132048132086%_
                                                     _%$%tl132049132089%_
                                                     _%__splice158916158917%_
                                                     _%$%target132050132092%_
                                                     _%$%tl132052132095%_)
                                                    (_%__kont158918158919%_))))
                                            (_%__kont158918158919%_))))
                                    (_%__kont158918158919%_)))))))))
                 (_%lambda-argument-contract129651%_
                  (lambda (_%arg131734%_ _%sig-contract131736%_)
                    (letrec ((_%verify-type131738%_
                              (lambda (_%type132031%_ _%sig-type132033%_)
                                (if (let ((__tmp163012
                                           (let ()
                                             (declare (not safe))
                                             (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                              _%stx129633%_
                                              _%type132031%_)))
                                          (__tmp163011
                                           (let ()
                                             (declare (not safe))
                                             (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                              _%stx129633%_
                                              _%sig-type132033%_))))
                                      (declare (not safe))
                                      (gerbil/core/contract~TypeInfo#same-type?
                                       __tmp163012
                                       __tmp163011))
                                    '#!void
                                    (gx#raise-syntax-error
                                     '#f
                                     '"invalid interface method implementation; unexpected argument type"
                                     _%stx129633%_
                                     _%arg131734%_
                                     _%type132031%_
                                     _%sig-type132033%_)))))
                      (if (gx#identifier? _%arg131734%_)
                          (cons _%arg131734%_ _%sig-contract131736%_)
                          (let* ((_%$%g131741131762%_
                                  (lambda (_%$%g131742131758%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g131742131758%_)))
                                 (_%$%g131740132027%_
                                  (lambda (_%$%g131742131766%_)
                                    (if (gx#stx-pair? _%$%g131742131766%_)
                                        (let ((_%$%e131745131769%_
                                               (gx#syntax-e
                                                _%$%g131742131766%_)))
                                          (let ((_%$%hd131746131773%_
                                                 (##car _%$%e131745131769%_))
                                                (_%$%tl131747131776%_
                                                 (##cdr _%$%e131745131769%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl131747131776%_)
                                                (let ((_g163013_
                                                       (gx#syntax-split-splice
                                                        _%$%tl131747131776%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g163014_
                                                           (if (##values?
                                                                _g163013_)
                                                               (##values-length
                                                                _g163013_)
                                                               1)))
                                                      (if (not (##fx= _g163014_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g163014_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target131748131779%_
                                                           (##values-ref
                                                            _g163013_
                                                            0))
                                                          (_%$%tl131750131782%_
                                                           (##values-ref
                                                            _g163013_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl131750131782%_)
                                                          (letrec ((_%$%loop131751131785%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd131749131789%_
                                     _%$%contract131755131792%_)
                              (if (gx#stx-pair? _%$%hd131749131789%_)
                                  (let ((_%$%e131752131794%_
                                         (gx#syntax-e _%$%hd131749131789%_)))
                                    (let ((_%$%lp-hd131753131798%_
                                           (##car _%$%e131752131794%_))
                                          (_%$%lp-tl131754131801%_
                                           (##cdr _%$%e131752131794%_)))
                                      (let ((__tmp163015
                                             (cons _%$%lp-hd131753131798%_
                                                   _%$%contract131755131792%_)))
                                        (declare (not safe))
                                        (_%$%loop131751131785%_
                                         _%$%lp-tl131754131801%_
                                         __tmp163015))))
                                  (let ((_%$%contract131756131804%_
                                         (reverse _%$%contract131755131792%_)))
                                    (let _%loop131826%_ ((_%rest131829%_
                                                          (foldr (lambda (_%$%g132018132021%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g132019132024%_)
                           (cons _%$%g132018132021%_ _%$%g132019132024%_))
                         '()
                         _%$%contract131756131804%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let* ((_%__stx158937158939%_
                                              _%rest131829%_)
                                             (_%$%g131835131866%_
                                              (lambda ()
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx158937158939%_))))
                                        (let ((_%__kont158940158941%_
                                               (lambda (_%$%g131837132002%_)
                                                 (let ((__tmp163016
                                                        (cadr _%sig-contract131736%_)))
                                                   (declare (not safe))
                                                   (_%verify-type131738%_
                                                    _%$%g131837132002%_
                                                    __tmp163016))
                                                 (cons _%$%hd131746131773%_
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':-)
                                                             (cons _%$%g131837132002%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont158942158943%_
                                               (lambda (_%$%g131844131952%_
                                                        _%$%g131845131954%_)
                                                 (let ((__tmp163017
                                                        (cadr _%sig-contract131736%_)))
                                                   (declare (not safe))
                                                   (_%verify-type131738%_
                                                    _%$%g131844131952%_
                                                    __tmp163017))
                                                 (cons _%$%hd131746131773%_
                                                       _%sig-contract131736%_)))
                                              (_%__kont158944158945%_
                                               (lambda (_%$%g131852131904%_
                                                        _%$%g131853131906%_
                                                        _%$%g131854131907%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%loop131826%_
                                                    _%$%g131852131904%_))))
                                              (_%__kont158946158947%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  _%stx129633%_
                                                  '"invalid interface method implementation; unexpected argument contract"
                                                  _%stx129633%_
                                                  _%arg131734%_))))
                                          (let* ((_%__match158976158977%_
                                                  (lambda (_%$%e131846131932%_
                                                           _%$%hd131847131936%_
                                                           _%$%tl131848131939%_
                                                           _%$%e131849131942%_
                                                           _%$%hd131850131946%_
                                                           _%$%tl131851131949%_)
                                                    (let ((_%$%g131844131952%_
                                                           _%$%hd131850131946%_)
                                                          (_%$%g131845131954%_
                                                           _%$%hd131847131936%_))
                                                      (if (or (gx#free-identifier=?
                                                               _%$%g131845131954%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                ':))
                                                              (gx#free-identifier=?
                                                               _%$%g131845131954%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                '::-))
                                                              (gx#free-identifier=?
                                                               _%$%g131845131954%_
                                                               (gx#datum->syntax
                                                                '#f
                                                                ':?)))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont158942158943%_
                                                             _%$%g131844131952%_
                                                             _%$%g131845131954%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont158944158945%_
                                                             _%$%tl131851131949%_
                                                             _%$%hd131850131946%_
                                                             _%$%hd131847131936%_))))))
                                                 (_%__match158970158971%_
                                                  (lambda (_%$%e131846131932%_
                                                           _%$%hd131847131936%_
                                                           _%$%tl131848131939%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl131848131939%_)
                                                        (let ((_%$%e131849131942%_
                                                               (gx#syntax-e
                                                                _%$%tl131848131939%_)))
                                                          (let ((_%$%tl131851131949%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%e131849131942%_))
                        (_%$%hd131850131946%_ (##car _%$%e131849131942%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match158976158977%_
                       _%$%e131846131932%_
                       _%$%hd131847131936%_
                       _%$%tl131848131939%_
                       _%$%e131849131942%_
                       _%$%hd131850131946%_
                       _%$%tl131851131949%_))))
                (let () (declare (not safe)) (_%__kont158946158947%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (gx#stx-pair?
                                                 _%__stx158937158939%_)
                                                (let ((_%$%e131838131982%_
                                                       (gx#syntax-e
                                                        _%__stx158937158939%_)))
                                                  (let ((_%$%tl131840131989%_
                                                         (##cdr _%$%e131838131982%_))
                                                        (_%$%hd131839131986%_
                                                         (##car _%$%e131838131982%_)))
                                                    (if (gx#identifier?
                                                         _%$%hd131839131986%_)
                                                        (if (gx#free-identifier=?
                                                             |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163018_|
                                                             _%$%hd131839131986%_)
                                                            (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl131840131989%_)
                        (let ((_%$%e131841131992%_
                               (gx#syntax-e _%$%tl131840131989%_)))
                          (let ((_%$%tl131843131999%_
                                 (##cdr _%$%e131841131992%_))
                                (_%$%hd131842131996%_
                                 (##car _%$%e131841131992%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont158940158941%_ _%$%hd131842131996%_))))
                        (let () (declare (not safe)) (_%__kont158946158947%_)))
                    (let ()
                      (declare (not safe))
                      (_%__match158970158971%_
                       _%$%e131838131982%_
                       _%$%hd131839131986%_
                       _%$%tl131840131989%_)))
                (let ()
                  (declare (not safe))
                  (_%__match158970158971%_
                   _%$%e131838131982%_
                   _%$%hd131839131986%_
                   _%$%tl131840131989%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont158946158947%_))))))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop131751131785%_ _%$%target131748131779%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g131741131762%_ _%$%g131742131766%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g131741131762%_
                                                   _%$%g131742131766%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g131741131762%_
                                           _%$%g131742131766%_))))))
                            (declare (not safe))
                            (_%$%g131740132027%_ _%arg131734%_))))))
                 (_%lambda-head129652%_
                  (lambda (_%self131413%_
                           _%args131415%_
                           _%positionals131416%_
                           _%keywords131417%_
                           _%tail131418%_
                           _%type-id131419%_)
                    (letrec ((_%syntax-error!131421%_
                              (lambda (_%what131730%_ _%detail131732%_)
                                (gx#raise-syntax-error
                                 '#f
                                 (string-append
                                  '"invalid interface method implementation; "
                                  _%what131730%_)
                                 _%stx129633%_
                                 _%args131415%_
                                 _%detail131732%_)))
                             (_%finish131423%_
                              (lambda (_%pos131670%_
                                       _%kws131672%_
                                       _%tail131673%_)
                                (let _%loop131675%_ ((_%rest131678%_
                                                      _%keywords131417%_))
                                  (let* ((_%$%rest131680131690%_
                                          _%rest131678%_)
                                         (_%$%else131682131702%_
                                          (lambda ()
                                            (cons (let ()
                                                    (declare (not safe))
                                                    (_%method-receiver129644%_
                                                     _%self131413%_
                                                     _%type-id131419%_))
                                                  (append (reverse!
                                                           _%pos131670%_)
                                                          (##append
                                                           (reverse!
                                                            _%kws131672%_)
                                                           _%tail131673%_)))))
                                         (_%$%K131684131710%_
                                          (lambda (_%rest131706%_
                                                   _%key131708%_)
                                            (if (memq _%key131708%_
                                                      _%kws131672%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%loop131675%_
                                                   _%rest131706%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%syntax-error!131421%_
                                                   '"missing keyword argument"
                                                   _%key131708%_))))))
                                    (if (pair? _%$%rest131680131690%_)
                                        (let ((_%$%hd131685131714%_
                                               (##car _%$%rest131680131690%_))
                                              (_%$%tl131686131717%_
                                               (##cdr _%$%rest131680131690%_)))
                                          (let ((_%key131720%_
                                                 _%$%hd131685131714%_))
                                            (if (pair? _%$%tl131686131717%_)
                                                (let* ((_%$%tl131688131723%_
                                                        (##cdr _%$%tl131686131717%_))
                                                       (_%rest131727%_
                                                        _%$%tl131688131723%_))
                                                  (declare (not safe))
                                                  (_%$%K131684131710%_
                                                   _%rest131727%_
                                                   _%key131720%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else131682131702%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else131682131702%_))))))))
                      (let _%loop131425%_ ((_%rest-args131428%_ _%args131415%_)
                                           (_%rest-pos131430%_
                                            _%positionals131416%_)
                                           (_%pos131431%_ '())
                                           (_%kws131432%_ '()))
                        (let* ((_%__stx158991158993%_ _%rest-args131428%_)
                               (_%$%g131440131463%_
                                (lambda ()
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx158991158993%_))))
                          (let ((_%__kont158994158995%_
                                 (lambda (_%$%g131442131610%_
                                          _%$%g131443131612%_)
                                   (let* ((_%$%rest-pos131622131630%_
                                           _%rest-pos131430%_)
                                          (_%$%else131624131642%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (_%syntax-error!131421%_
                                                '"unexpected positional argument"
                                                _%$%g131443131612%_))))
                                          (_%$%K131626131650%_
                                           (lambda (_%rest-pos131646%_
                                                    _%contract131648%_)
                                             (let ((__tmp163019
                                                    (cons (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%lambda-argument-contract129651%_
                                                             _%$%g131443131612%_
                                                             _%contract131648%_))
                                                          _%pos131431%_)))
                                               (declare (not safe))
                                               (_%loop131425%_
                                                _%$%g131442131610%_
                                                _%rest-pos131646%_
                                                __tmp163019
                                                _%kws131432%_)))))
                                     (if (pair? _%$%rest-pos131622131630%_)
                                         (let ((_%$%hd131627131654%_
                                                (##car _%$%rest-pos131622131630%_))
                                               (_%$%tl131628131657%_
                                                (##cdr _%$%rest-pos131622131630%_)))
                                           (let* ((_%contract131660%_
                                                   _%$%hd131627131654%_)
                                                  (_%rest-pos131663%_
                                                   _%$%tl131628131657%_))
                                             (declare (not safe))
                                             (_%$%K131626131650%_
                                              _%rest-pos131663%_
                                              _%contract131660%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else131624131642%_))))))
                                (_%__kont158996158997%_
                                 (lambda (_%$%g131447131562%_
                                          _%$%g131448131564%_
                                          _%$%g131449131565%_)
                                   (let ((_%key131579%_
                                          (gx#stx-e _%$%g131449131565%_)))
                                     (if (memq _%key131579%_ _%kws131432%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%syntax-error!131421%_
                                            '"duplicate keyword argument"
                                            _%key131579%_))
                                         (let ((_%$e131584%_
                                                (pgetq _%key131579%_
                                                       _%keywords131417%_)))
                                           (if _%$e131584%_
                                               (let ((__tmp163020
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%lambda-argument-contract129651%_
                                                               _%$%g131448131564%_
                                                               _%$e131584%_))
                                                            (cons _%key131579%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%kws131432%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%loop131425%_
                                                  _%$%g131447131562%_
                                                  _%rest-pos131430%_
                                                  _%pos131431%_
                                                  __tmp163020))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%syntax-error!131421%_
                                                  '"unexpected keyword argument"
                                                  _%key131579%_))))))))
                                (_%__kont158998158999%_
                                 (lambda (_%$%g131456131526%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!131421%_
                                      '"missing positional arguments"
                                      _%$%g131456131526%_))))
                                (_%__kont159000159001%_
                                 (lambda (_%$%g131457131503%_)
                                   (if (symbol? _%tail131418%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%finish131423%_
                                          _%pos131431%_
                                          _%kws131432%_
                                          _%$%g131457131503%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%syntax-error!131421%_
                                          '"unexpected tail argument"
                                          _%$%g131457131503%_)))))
                                (_%__kont159002159003%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!131421%_
                                      '"missing positional arguments"
                                      _%rest-pos131430%_))))
                                (_%__kont159004159005%_
                                 (lambda ()
                                   (if (null? _%tail131418%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%finish131423%_
                                          _%pos131431%_
                                          _%kws131432%_
                                          '()))
                                       (let ()
                                         (declare (not safe))
                                         (_%syntax-error!131421%_
                                          '"missing tail argument"
                                          _%tail131418%_)))))
                                (_%__kont159006159007%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%syntax-error!131421%_
                                      '"unexpected formal in lambda"
                                      _%rest-args131428%_)))))
                            (let* ((_%$%g131437131496%_
                                    (lambda ()
                                      (if (gx#stx-null? _%__stx158991158993%_)
                                          (if (pair? _%rest-pos131430%_)
                                              (_%__kont159002159003%_)
                                              (_%__kont159004159005%_))
                                          (_%__kont159006159007%_))))
                                   (_%$%g131436131519%_
                                    (lambda ()
                                      (let ((_%$%g131457131503%_
                                             _%__stx158991158993%_))
                                        (if (gx#identifier?
                                             _%$%g131457131503%_)
                                            (_%__kont159000159001%_
                                             _%$%g131457131503%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g131437131496%_))))))
                                   (_%$%g131435131535%_
                                    (lambda ()
                                      (let ((_%$%g131456131526%_
                                             _%__stx158991158993%_))
                                        (if (and (gx#identifier?
                                                  _%$%g131456131526%_)
                                                 (pair? _%rest-pos131430%_))
                                            (_%__kont158998158999%_
                                             _%$%g131456131526%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g131436131519%_))))))
                                   (_%__match159026159027%_
                                    (lambda (_%$%e131450131542%_
                                             _%$%hd131451131546%_
                                             _%$%tl131452131549%_
                                             _%$%e131453131552%_
                                             _%$%hd131454131556%_
                                             _%$%tl131455131559%_)
                                      (let ((_%$%g131447131562%_
                                             _%$%tl131455131559%_)
                                            (_%$%g131448131564%_
                                             _%$%hd131454131556%_)
                                            (_%$%g131449131565%_
                                             _%$%hd131451131546%_))
                                        (if (and (gx#stx-keyword?
                                                  _%$%g131449131565%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%lambda-argument?129650%_
                                                    _%$%g131448131564%_)))
                                            (_%__kont158996158997%_
                                             _%$%g131447131562%_
                                             _%$%g131448131564%_
                                             _%$%g131449131565%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g131435131535%_))))))
                                   (_%__match159020159021%_
                                    (lambda (_%$%e131450131542%_
                                             _%$%hd131451131546%_
                                             _%$%tl131452131549%_)
                                      (if (gx#stx-pair? _%$%tl131452131549%_)
                                          (let ((_%$%e131453131552%_
                                                 (gx#syntax-e
                                                  _%$%tl131452131549%_)))
                                            (let ((_%$%tl131455131559%_
                                                   (##cdr _%$%e131453131552%_))
                                                  (_%$%hd131454131556%_
                                                   (##car _%$%e131453131552%_)))
                                              (_%__match159026159027%_
                                               _%$%e131450131542%_
                                               _%$%hd131451131546%_
                                               _%$%tl131452131549%_
                                               _%$%e131453131552%_
                                               _%$%hd131454131556%_
                                               _%$%tl131455131559%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g131435131535%_)))))
                                   (_%__match159014159015%_
                                    (lambda (_%$%e131444131600%_
                                             _%$%hd131445131604%_
                                             _%$%tl131446131607%_)
                                      (let ((_%$%g131442131610%_
                                             _%$%tl131446131607%_)
                                            (_%$%g131443131612%_
                                             _%$%hd131445131604%_))
                                        (if (let ()
                                              (declare (not safe))
                                              (_%lambda-argument?129650%_
                                               _%$%g131443131612%_))
                                            (_%__kont158994158995%_
                                             _%$%g131442131610%_
                                             _%$%g131443131612%_)
                                            (_%__match159020159021%_
                                             _%$%e131444131600%_
                                             _%$%hd131445131604%_
                                             _%$%tl131446131607%_))))))
                              (if (gx#stx-pair? _%__stx158991158993%_)
                                  (let ((_%$%e131444131600%_
                                         (gx#syntax-e _%__stx158991158993%_)))
                                    (let ((_%$%tl131446131607%_
                                           (##cdr _%$%e131444131600%_))
                                          (_%$%hd131445131604%_
                                           (##car _%$%e131444131600%_)))
                                      (_%__match159014159015%_
                                       _%$%e131444131600%_
                                       _%$%hd131445131604%_
                                       _%$%tl131446131607%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g131435131535%_))))))))))
                 (_%constructor-declaration129653%_
                  (lambda (_%method-id131340%_
                           _%type-id131342%_
                           _%args131343%_)
                    (let ((_%klass131345%_
                           (gx#syntax-local-value _%type-id131342%_ false)))
                      (if (and (let ()
                                 (declare (not safe))
                                 (class-instance?
                                  gerbil/core/mop~MOP-2#class-type-info::t
                                  _%klass131345%_))
                               (eq? (gx#stx-e _%method-id131340%_)
                                    (let ((__obj160702 _%klass131345%_))
                                      (if (##structure-direct-instance-of?
                                           __obj160702
                                           'gerbil/core#class-type-info::t)
                                          (##unchecked-structure-ref
                                           __obj160702
                                           '14
                                           '#f
                                           '#f)
                                          (unchecked-slot-ref
                                           __obj160702
                                           'constructor-method))))
                               (let ((__obj160703 _%klass131345%_))
                                 (if (##structure-direct-instance-of?
                                      __obj160703
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj160703
                                      '15
                                      '#f
                                      '#f)
                                     (unchecked-slot-ref
                                      __obj160703
                                      'constructor)))
                               (not (gx#import-binding?
                                     (gx#core-resolve-identifier
                                      _%type-id131342%_))))
                          (let* ((_%$%g131348131363%_
                                  (lambda (_%$%g131349131359%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g131349131359%_)))
                                 (_%$%g131347131409%_
                                  (lambda (_%$%g131349131367%_)
                                    (if (gx#stx-pair? _%$%g131349131367%_)
                                        (let ((_%$%e131352131370%_
                                               (gx#syntax-e
                                                _%$%g131349131367%_)))
                                          (let ((_%$%hd131353131374%_
                                                 (##car _%$%e131352131370%_))
                                                (_%$%tl131354131377%_
                                                 (##cdr _%$%e131352131370%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl131354131377%_)
                                                (let ((_%$%e131355131380%_
                                                       (gx#syntax-e
                                                        _%$%tl131354131377%_)))
                                                  (let ((_%$%hd131356131384%_
                                                         (##car _%$%e131355131380%_))
                                                        (_%$%tl131357131387%_
                                                         (##cdr _%$%e131355131380%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl131357131387%_)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '%#bind-runtime-properties!)
                            (cons (cons _%$%hd131353131374%_ '())
                                  (cons (cons 'type:
                                              (cons _%$%hd131356131384%_ '()))
                                        '())))
                      '())
                (let ()
                  (declare (not safe))
                  (_%$%g131348131363%_ _%$%g131349131367%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g131348131363%_
                                                   _%$%g131349131367%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g131348131363%_
                                           _%$%g131349131367%_)))))
                                 (__tmp163021
                                  (list (let ((__obj160704 _%klass131345%_))
                                          (if (##structure-direct-instance-of?
                                               __obj160704
                                               'gerbil/core#class-type-info::t)
                                              (##unchecked-structure-ref
                                               __obj160704
                                               '15
                                               '#f
                                               '#f)
                                              (unchecked-slot-ref
                                               __obj160704
                                               'constructor)))
                                        (let ()
                                          (declare (not safe))
                                          (|gerbil/core/contract~Interface[1]#procedure-type-repr|
                                           _%args131343%_
                                           _%type-id131342%_
                                           '#f)))))
                            (declare (not safe))
                            (_%$%g131347131409%_ __tmp163021))
                          '()))))
                 (_%generate-class-method129654%_
                  (lambda (_%method-id129853%_
                           _%type-id129855%_
                           _%impl129856%_
                           _%rest129857%_)
                    (letrec* ((_%info129859%_
                               (let ((_%$%_131302131304%_
                                      (gx#current-expander-compiling?)))
                                 (if _%$%_131302131304%_
                                     (let* ((_%_131307%_ _%$%_131302131304%_)
                                            (_%$%klass131309131311%_
                                             (gx#syntax-local-value
                                              _%type-id129855%_
                                              false)))
                                       (if _%$%klass131309131311%_
                                           (let* ((_%klass131314%_
                                                   _%$%klass131309131311%_)
                                                  (_%$%_131316131318%_
                                                   (let ()
                                                     (declare (not safe))
                                                     (class-instance?
                                                      gerbil/core/mop~MOP-2#class-type-info::t
                                                      _%klass131314%_))))
                                             (if _%$%_131316131318%_
                                                 (let* ((_%_131321%_
                                                         _%$%_131316131318%_)
                                                        (_%$%_131323131325%_
                                                         (eq? (gx#stx-e
                                                               _%method-id129853%_)
                                                              (let ((__obj160705
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%klass131314%_))
                        (if (##structure-direct-instance-of?
                             __obj160705
                             'gerbil/core#class-type-info::t)
                            (##unchecked-structure-ref __obj160705 '14 '#f '#f)
                            (class-slot-ref
                             gerbil/core/mop~MOP-2#class-type-info::t
                             __obj160705
                             'constructor-method))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if _%$%_131323131325%_
                                                       (let* ((_%_131328%_
                                                               _%$%_131323131325%_)
                                                              (_%$%_131330131332%_
                                                               (pair? (let ((__obj160706
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%klass131314%_))
                                (if (##structure-direct-instance-of?
                                     __obj160706
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj160706
                                     '23
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj160706
                                     'slot-contracts))))))
                 (if _%$%_131330131332%_
                     (let ((_%_131335%_ _%$%_131330131332%_)) _%klass131314%_)
                     '#f))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))
                                     '#f)))
                              (_%class-body129861%_
                               (lambda (_%receiver131299%_ _%body131301%_)
                                 (let ((__tmp163022
                                        (if _%info129859%_
                                            (cons _%receiver131299%_
                                                  (cons _%info129859%_ '()))
                                            _%receiver131299%_)))
                                   (declare (not safe))
                                   (_%method-body129645%_
                                    __tmp163022
                                    _%body131301%_
                                    '#f)))))
                      (let* ((_%__stx159035159037%_ _%impl129856%_)
                             (_%$%g129865129929%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx159035159037%_))))
                        (let ((_%__kont159038159039%_
                               (lambda (_%$%g129867130854%_
                                        _%$%g129868130856%_
                                        _%$%g129869130857%_
                                        _%$%g129870130858%_)
                                 (let* ((_%$%g130883130891%_
                                         (lambda (_%$%g130884130887%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130884130887%_)))
                                        (_%$%g130882131291%_
                                         (lambda (_%$%g130884130895%_)
                                           (let* ((_%$%g130910130918%_
                                                   (lambda (_%$%g130911130914%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g130911130914%_)))
                                                  (_%$%g130909131287%_
                                                   (lambda (_%$%g130911130922%_)
                                                     (let* ((_%$%g130938130955%_
                                                             (lambda (_%$%g130939130951%_)
                                                               (gx#raise-syntax-error
                                                                '#f
                                                                '"Bad syntax; invalid match target"
                                                                _%$%g130939130951%_)))
                                                            (_%$%g130937131275%_
                                                             (lambda (_%$%g130939130959%_)
                                                               (if (gx#stx-pair/null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g130939130959%_)
                           (let ((_g163023_
                                  (gx#syntax-split-splice
                                   _%$%g130939130959%_
                                   '0)))
                             (begin
                               (let ((_g163024_
                                      (if (##values? _g163023_)
                                          (##values-length _g163023_)
                                          1)))
                                 (if (not (##fx= _g163024_ 2))
                                     (error "Context expects 2 values"
                                            _g163024_)))
                               (let ((_%$%target130941130962%_
                                      (##values-ref _g163023_ 0))
                                     (_%$%tl130943130965%_
                                      (##values-ref _g163023_ 1)))
                                 (if (gx#stx-null? _%$%tl130943130965%_)
                                     (letrec ((_%$%loop130944130968%_
                                               (lambda (_%$%hd130942130972%_
                                                        _%$%body130948130975%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd130942130972%_)
                                                     (let ((_%$%e130945130977%_
                                                            (gx#syntax-e
                                                             _%$%hd130942130972%_)))
                                                       (let ((_%$%lp-hd130946130981%_
                                                              (##car _%$%e130945130977%_))
                                                             (_%$%lp-tl130947130984%_
                                                              (##cdr _%$%e130945130977%_)))
                                                         (let ((__tmp163025
                                                                (cons _%$%lp-hd130946130981%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body130948130975%_)))
                   (declare (not safe))
                   (_%$%loop130944130968%_
                    _%$%lp-tl130947130984%_
                    __tmp163025))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let* ((_%$%body130949130987%_
                                                             (reverse _%$%body130948130975%_))
                                                            (_%$%g131007131015%_
                                                             (lambda (_%$%g131008131011%_)
                                                               (gx#raise-syntax-error
                                                                '#f
                                                                '"Bad syntax; invalid match target"
                                                                _%$%g131008131011%_)))
                                                            (_%$%g131006131263%_
                                                             (lambda (_%$%g131008131019%_)
                                                               (let* ((_%$%g131035131052%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (lambda (_%$%g131036131048%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g131036131048%_)))
                              (_%$%g131034131259%_
                               (lambda (_%$%g131036131056%_)
                                 (if (gx#stx-pair/null? _%$%g131036131056%_)
                                     (let ((_g163026_
                                            (gx#syntax-split-splice
                                             _%$%g131036131056%_
                                             '0)))
                                       (begin
                                         (let ((_g163027_
                                                (if (##values? _g163026_)
                                                    (##values-length _g163026_)
                                                    1)))
                                           (if (not (##fx= _g163027_ 2))
                                               (error "Context expects 2 values"
                                                      _g163027_)))
                                         (let ((_%$%target131038131059%_
                                                (##values-ref _g163026_ 0))
                                               (_%$%tl131040131062%_
                                                (##values-ref _g163026_ 1)))
                                           (if (gx#stx-null?
                                                _%$%tl131040131062%_)
                                               (letrec ((_%$%loop131041131065%_
                                                         (lambda (_%$%hd131039131069%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%rest131045131072%_)
                   (if (gx#stx-pair? _%$%hd131039131069%_)
                       (let ((_%$%e131042131074%_
                              (gx#syntax-e _%$%hd131039131069%_)))
                         (let ((_%$%lp-hd131043131078%_
                                (##car _%$%e131042131074%_))
                               (_%$%lp-tl131044131081%_
                                (##cdr _%$%e131042131074%_)))
                           (let ((__tmp163028
                                  (cons _%$%lp-hd131043131078%_
                                        _%$%rest131045131072%_)))
                             (declare (not safe))
                             (_%$%loop131041131065%_
                              _%$%lp-tl131044131081%_
                              __tmp163028))))
                       (let* ((_%$%rest131046131084%_
                               (reverse _%$%rest131045131072%_))
                              (_%$%g131104131112%_
                               (lambda (_%$%g131105131108%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g131105131108%_)))
                              (_%$%g131103131255%_
                               (lambda (_%$%g131105131116%_)
                                 (let* ((_%$%g131132131140%_
                                         (lambda (_%$%g131133131136%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g131133131136%_)))
                                        (_%$%g131131131251%_
                                         (lambda (_%$%g131133131144%_)
                                           (let* ((_%$%g131160131177%_
                                                   (lambda (_%$%g131161131173%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g131161131173%_)))
                                                  (_%$%g131159131247%_
                                                   (lambda (_%$%g131161131181%_)
                                                     (if (gx#stx-pair/null?
                                                          _%$%g131161131181%_)
                                                         (let ((_g163029_
                                                                (gx#syntax-split-splice
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g131161131181%_
                         '0)))
                   (begin
                     (let ((_g163030_
                            (if (##values? _g163029_)
                                (##values-length _g163029_)
                                1)))
                       (if (not (##fx= _g163030_ 2))
                           (error "Context expects 2 values" _g163030_)))
                     (let ((_%$%target131163131184%_
                            (##values-ref _g163029_ 0))
                           (_%$%tl131165131187%_ (##values-ref _g163029_ 1)))
                       (if (gx#stx-null? _%$%tl131165131187%_)
                           (letrec ((_%$%loop131166131190%_
                                     (lambda (_%$%hd131164131194%_
                                              _%$%constructor-decl131170131197%_)
                                       (if (gx#stx-pair? _%$%hd131164131194%_)
                                           (let ((_%$%e131167131199%_
                                                  (gx#syntax-e
                                                   _%$%hd131164131194%_)))
                                             (let ((_%$%lp-hd131168131203%_
                                                    (##car _%$%e131167131199%_))
                                                   (_%$%lp-tl131169131206%_
                                                    (##cdr _%$%e131167131199%_)))
                                               (let ((__tmp163031
                                                      (cons _%$%lp-hd131168131203%_
                                                            _%$%constructor-decl131170131197%_)))
                                                 (declare (not safe))
                                                 (_%$%loop131166131190%_
                                                  _%$%lp-tl131169131206%_
                                                  __tmp163031))))
                                           (let ((_%$%constructor-decl131171131209%_
                                                  (reverse _%$%constructor-decl131170131197%_)))
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'begin)
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'defmethod)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '@method~)
                                   (cons _%$%g131105131116%_
                                         (cons _%$%g131133131144%_ '())))
                             (cons _%$%g131008131019%_
                                   (foldr (lambda (_%$%g131230131235%_
                                                   _%$%g131231131238%_)
                                            (cons _%$%g131230131235%_
                                                  _%$%g131231131238%_))
                                          '()
                                          _%$%rest131046131084%_))))
                 (foldr (lambda (_%$%g131232131241%_ _%$%g131233131244%_)
                          (cons _%$%g131232131241%_ _%$%g131233131244%_))
                        '()
                        _%$%constructor-decl131171131209%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (let ()
                               (declare (not safe))
                               (_%$%loop131166131190%_
                                _%$%target131163131184%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g131160131177%_ _%$%g131161131181%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g131160131177%_ _%$%g131161131181%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp163032
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%constructor-declaration129653%_
                                                      _%method-id129853%_
                                                      _%type-id129855%_
                                                      _%$%g129868130856%_))))
                                             (declare (not safe))
                                             (_%$%g131159131247%_
                                              __tmp163032)))))
                                   (declare (not safe))
                                   (_%$%g131131131251%_ _%type-id129855%_)))))
                         (declare (not safe))
                         (_%$%g131103131255%_ _%method-id129853%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop131041131065%_
                                                    _%$%target131038131059%_
                                                    '())))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g131035131052%_
                                                  _%$%g131036131056%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g131035131052%_
                                        _%$%g131036131056%_))))))
                         (declare (not safe))
                         (_%$%g131034131259%_ _%rest129857%_))))
                    (__tmp163033
                     (gx#stx-wrap-source
                      (cons (gx#datum->syntax '#f 'lambda/c)
                            (cons (cons _%$%g130911130922%_
                                        _%$%g129868130856%_)
                                  (foldr (lambda (_%$%g131266131269%_
                                                  _%$%g131267131272%_)
                                           (cons _%$%g131266131269%_
                                                 _%$%g131267131272%_))
                                         '()
                                         _%$%body130949130987%_)))
                      (gx#stx-source _%stx129633%_))))
               (declare (not safe))
               (_%$%g131006131263%_ __tmp163033))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop130944130968%_
                                          _%$%target130941130962%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g130938130955%_
                                        _%$%g130939130959%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g130938130955%_ _%$%g130939130959%_)))))
                    (__tmp163034
                     (let ((__tmp163035
                            (foldr (lambda (_%$%g131278131281%_
                                            _%$%g131279131284%_)
                                     (cons _%$%g131278131281%_
                                           _%$%g131279131284%_))
                                   '()
                                   _%$%g129867130854%_)))
                       (declare (not safe))
                       (_%class-body129861%_
                        _%$%g130884130895%_
                        __tmp163035))))
               (declare (not safe))
               (_%$%g130937131275%_ __tmp163034))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp163036
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%method-receiver129644%_
                                                      _%$%g129869130857%_
                                                      _%type-id129855%_))))
                                             (declare (not safe))
                                             (_%$%g130909131287%_
                                              __tmp163036))))
                                        (__tmp163037
                                         (let ()
                                           (declare (not safe))
                                           (_%lambda-receiver129646%_
                                            _%$%g129869130857%_))))
                                   (declare (not safe))
                                   (_%$%g130882131291%_ __tmp163037))))
                              (_%__kont159042159043%_
                               (lambda (_%$%g129889130255%_
                                        _%$%g129890130257%_
                                        _%$%g129891130258%_
                                        _%$%g129892130259%_)
                                 (let* ((_%$%g130288130305%_
                                         (lambda (_%$%g130289130301%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130289130301%_)))
                                        (_%$%g130287130777%_
                                         (lambda (_%$%g130289130309%_)
                                           (if (gx#stx-pair/null?
                                                _%$%g130289130309%_)
                                               (let ((_g163038_
                                                      (gx#syntax-split-splice
                                                       _%$%g130289130309%_
                                                       '0)))
                                                 (begin
                                                   (let ((_g163039_
                                                          (if (##values?
                                                               _g163038_)
                                                              (##values-length
                                                               _g163038_)
                                                              1)))
                                                     (if (not (##fx= _g163039_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             2))
                 (error "Context expects 2 values" _g163039_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%target130291130312%_
                                                          (##values-ref
                                                           _g163038_
                                                           0))
                                                         (_%$%tl130293130315%_
                                                          (##values-ref
                                                           _g163038_
                                                           1)))
                                                     (if (gx#stx-null?
                                                          _%$%tl130293130315%_)
                                                         (letrec ((_%$%loop130294130318%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd130292130322%_
                                    _%$%receiver130298130325%_)
                             (if (gx#stx-pair? _%$%hd130292130322%_)
                                 (let ((_%$%e130295130327%_
                                        (gx#syntax-e _%$%hd130292130322%_)))
                                   (let ((_%$%lp-hd130296130331%_
                                          (##car _%$%e130295130327%_))
                                         (_%$%lp-tl130297130334%_
                                          (##cdr _%$%e130295130327%_)))
                                     (let ((__tmp163040
                                            (cons _%$%lp-hd130296130331%_
                                                  _%$%receiver130298130325%_)))
                                       (declare (not safe))
                                       (_%$%loop130294130318%_
                                        _%$%lp-tl130297130334%_
                                        __tmp163040))))
                                 (let* ((_%$%receiver130299130337%_
                                         (reverse _%$%receiver130298130325%_))
                                        (_%$%g130356130382%_
                                         (lambda (_%$%g130357130378%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130357130378%_)))
                                        (_%$%g130355130749%_
                                         (lambda (_%$%g130357130386%_)
                                           (if (gx#stx-pair/null?
                                                _%$%g130357130386%_)
                                               (let ((_g163041_
                                                      (gx#syntax-split-splice
                                                       _%$%g130357130386%_
                                                       '0)))
                                                 (begin
                                                   (let ((_g163042_
                                                          (if (##values?
                                                               _g163041_)
                                                              (##values-length
                                                               _g163041_)
                                                              1)))
                                                     (if (not (##fx= _g163042_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             2))
                 (error "Context expects 2 values" _g163042_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%target130359130389%_
                                                          (##values-ref
                                                           _g163041_
                                                           0))
                                                         (_%$%tl130361130392%_
                                                          (##values-ref
                                                           _g163041_
                                                           1)))
                                                     (if (gx#stx-null?
                                                          _%$%tl130361130392%_)
                                                         (letrec ((_%$%loop130362130395%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd130360130399%_
                                    _%$%body130366130402%_)
                             (if (gx#stx-pair? _%$%hd130360130399%_)
                                 (let ((_%$%e130363130404%_
                                        (gx#syntax-e _%$%hd130360130399%_)))
                                   (let ((_%$%lp-hd130364130408%_
                                          (##car _%$%e130363130404%_))
                                         (_%$%lp-tl130365130411%_
                                          (##cdr _%$%e130363130404%_)))
                                     (if (gx#stx-pair/null?
                                          _%$%lp-hd130364130408%_)
                                         (let ((_g163043_
                                                (gx#syntax-split-splice
                                                 _%$%lp-hd130364130408%_
                                                 '0)))
                                           (begin
                                             (let ((_g163044_
                                                    (if (##values? _g163043_)
                                                        (##values-length
                                                         _g163043_)
                                                        1)))
                                               (if (not (##fx= _g163044_ 2))
                                                   (error "Context expects 2 values"
                                                          _g163044_)))
                                             (let ((_%$%target130368130414%_
                                                    (##values-ref _g163043_ 0))
                                                   (_%$%tl130370130417%_
                                                    (##values-ref
                                                     _g163043_
                                                     1)))
                                               (if (gx#stx-null?
                                                    _%$%tl130370130417%_)
                                                   (letrec ((_%$%loop130371130420%_
                                                             (lambda (_%$%hd130369130424%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body130375130427%_)
                       (if (gx#stx-pair? _%$%hd130369130424%_)
                           (let ((_%$%e130372130429%_
                                  (gx#syntax-e _%$%hd130369130424%_)))
                             (let ((_%$%lp-hd130373130433%_
                                    (##car _%$%e130372130429%_))
                                   (_%$%lp-tl130374130436%_
                                    (##cdr _%$%e130372130429%_)))
                               (let ((__tmp163045
                                      (cons _%$%lp-hd130373130433%_
                                            _%$%body130375130427%_)))
                                 (declare (not safe))
                                 (_%$%loop130371130420%_
                                  _%$%lp-tl130374130436%_
                                  __tmp163045))))
                           (let* ((_%$%body130376130439%_
                                   (reverse _%$%body130375130427%_))
                                  (__tmp163046
                                   (cons _%$%body130376130439%_
                                         _%$%body130366130402%_)))
                             (declare (not safe))
                             (_%$%loop130362130395%_
                              _%$%lp-tl130365130411%_
                              __tmp163046))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%loop130371130420%_
                                                        _%$%target130368130414%_
                                                        '())))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g130356130382%_
                                                      _%$%g130357130386%_))))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g130356130382%_
                                            _%$%g130357130386%_)))))
                                 (let* ((_%$%body130367130442%_
                                         (reverse _%$%body130366130402%_))
                                        (_%$%g130462130479%_
                                         (lambda (_%$%g130463130475%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130463130475%_)))
                                        (_%$%g130461130732%_
                                         (lambda (_%$%g130463130483%_)
                                           (if (gx#stx-pair/null?
                                                _%$%g130463130483%_)
                                               (let ((_g163047_
                                                      (gx#syntax-split-splice
                                                       _%$%g130463130483%_
                                                       '0)))
                                                 (begin
                                                   (let ((_g163048_
                                                          (if (##values?
                                                               _g163047_)
                                                              (##values-length
                                                               _g163047_)
                                                              1)))
                                                     (if (not (##fx= _g163048_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             2))
                 (error "Context expects 2 values" _g163048_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%target130465130486%_
                                                          (##values-ref
                                                           _g163047_
                                                           0))
                                                         (_%$%tl130467130489%_
                                                          (##values-ref
                                                           _g163047_
                                                           1)))
                                                     (if (gx#stx-null?
                                                          _%$%tl130467130489%_)
                                                         (letrec ((_%$%loop130468130492%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd130466130496%_
                                    _%$%self130472130499%_)
                             (if (gx#stx-pair? _%$%hd130466130496%_)
                                 (let ((_%$%e130469130501%_
                                        (gx#syntax-e _%$%hd130466130496%_)))
                                   (let ((_%$%lp-hd130470130505%_
                                          (##car _%$%e130469130501%_))
                                         (_%$%lp-tl130471130508%_
                                          (##cdr _%$%e130469130501%_)))
                                     (let ((__tmp163049
                                            (cons _%$%lp-hd130470130505%_
                                                  _%$%self130472130499%_)))
                                       (declare (not safe))
                                       (_%$%loop130468130492%_
                                        _%$%lp-tl130471130508%_
                                        __tmp163049))))
                                 (let* ((_%$%self130473130511%_
                                         (reverse _%$%self130472130499%_))
                                        (_%$%g130531130539%_
                                         (lambda (_%$%g130532130535%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g130532130535%_)))
                                        (_%$%g130530130706%_
                                         (lambda (_%$%g130532130543%_)
                                           (let* ((_%$%g130559130576%_
                                                   (lambda (_%$%g130560130572%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g130560130572%_)))
                                                  (_%$%g130558130702%_
                                                   (lambda (_%$%g130560130580%_)
                                                     (if (gx#stx-pair/null?
                                                          _%$%g130560130580%_)
                                                         (let ((_g163050_
                                                                (gx#syntax-split-splice
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g130560130580%_
                         '0)))
                   (begin
                     (let ((_g163051_
                            (if (##values? _g163050_)
                                (##values-length _g163050_)
                                1)))
                       (if (not (##fx= _g163051_ 2))
                           (error "Context expects 2 values" _g163051_)))
                     (let ((_%$%target130562130583%_
                            (##values-ref _g163050_ 0))
                           (_%$%tl130564130586%_ (##values-ref _g163050_ 1)))
                       (if (gx#stx-null? _%$%tl130564130586%_)
                           (letrec ((_%$%loop130565130589%_
                                     (lambda (_%$%hd130563130593%_
                                              _%$%rest130569130596%_)
                                       (if (gx#stx-pair? _%$%hd130563130593%_)
                                           (let ((_%$%e130566130598%_
                                                  (gx#syntax-e
                                                   _%$%hd130563130593%_)))
                                             (let ((_%$%lp-hd130567130602%_
                                                    (##car _%$%e130566130598%_))
                                                   (_%$%lp-tl130568130605%_
                                                    (##cdr _%$%e130566130598%_)))
                                               (let ((__tmp163052
                                                      (cons _%$%lp-hd130567130602%_
                                                            _%$%rest130569130596%_)))
                                                 (declare (not safe))
                                                 (_%$%loop130565130589%_
                                                  _%$%lp-tl130568130605%_
                                                  __tmp163052))))
                                           (let* ((_%$%rest130570130608%_
                                                   (reverse _%$%rest130569130596%_))
                                                  (_%$%g130628130636%_
                                                   (lambda (_%$%g130629130632%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g130629130632%_)))
                                                  (_%$%g130627130698%_
                                                   (lambda (_%$%g130629130640%_)
                                                     (let* ((_%$%g130656130664%_
                                                             (lambda (_%$%g130657130660%_)
                                                               (gx#raise-syntax-error
                                                                '#f
                                                                '"Bad syntax; invalid match target"
                                                                _%$%g130657130660%_)))
                                                            (_%$%g130655130694%_
                                                             (lambda (_%$%g130657130668%_)
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'defmethod)
                             (cons (cons (gx#datum->syntax '#f '@method~)
                                         (cons _%$%g130629130640%_
                                               (cons _%$%g130657130668%_ '())))
                                   (cons _%$%g130532130543%_
                                         (foldr (lambda (_%$%g130685130688%_
                                                         _%$%g130686130691%_)
                                                  (cons _%$%g130685130688%_
                                                        _%$%g130686130691%_))
                                                '()
                                                _%$%rest130570130608%_)))))))
               (declare (not safe))
               (_%$%g130655130694%_ _%type-id129855%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%$%g130627130698%_
                                              _%method-id129853%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop130565130589%_
                                _%$%target130562130583%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g130559130576%_ _%$%g130560130580%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g130559130576%_ _%$%g130560130580%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%$%g130558130702%_
                                              _%rest129857%_))))
                                        (__tmp163053
                                         (gx#stx-wrap-source
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'case-lambda/c)
                                                (begin
                                                  (gx#syntax-check-splice-targets
                                                   _%$%body130367130442%_
                                                   _%$%g129890130257%_
                                                   _%$%self130473130511%_)
                                                  (foldr (lambda (_%$%g130709130716%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g130710130719%_
                          _%$%g130711130721%_
                          _%$%g130712130723%_)
                   (cons (cons (cons _%$%g130711130721%_ _%$%g130710130719%_)
                               (foldr (lambda (_%$%g130713130726%_
                                               _%$%g130714130729%_)
                                        (cons _%$%g130713130726%_
                                              _%$%g130714130729%_))
                                      '()
                                      _%$%g130709130716%_))
                         _%$%g130712130723%_))
                 '()
                 _%$%body130367130442%_
                 _%$%g129890130257%_
                 _%$%self130473130511%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (gx#stx-source _%stx129633%_))))
                                   (declare (not safe))
                                   (_%$%g130530130706%_ __tmp163053))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop130468130492%_ _%$%target130465130486%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g130462130479%_ _%$%g130463130483%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g130462130479%_
                                                  _%$%g130463130483%_)))))
                                        (__tmp163054
                                         (gx#stx-map
                                          (lambda (_%$%g130735130737%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%method-receiver129644%_
                                               _%$%g130735130737%_
                                               _%type-id129855%_)))
                                          (foldr (lambda (_%$%g130740130743%_
                                                          _%$%g130741130746%_)
                                                   (cons _%$%g130740130743%_
                                                         _%$%g130741130746%_))
                                                 '()
                                                 _%$%g129891130258%_))))
                                   (declare (not safe))
                                   (_%$%g130461130732%_ __tmp163054))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop130362130395%_ _%$%target130359130389%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g130356130382%_ _%$%g130357130386%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g130356130382%_
                                                  _%$%g130357130386%_)))))
                                        (__tmp163055
                                         (gx#stx-map
                                          _%class-body129861%_
                                          (foldr (lambda (_%$%g130752130755%_
                                                          _%$%g130753130758%_)
                                                   (cons _%$%g130752130755%_
                                                         _%$%g130753130758%_))
                                                 '()
                                                 _%$%receiver130299130337%_)
                                          (foldr (lambda (_%$%g130760130765%_
                                                          _%$%g130761130768%_)
                                                   (cons (foldr (lambda (_%$%g130762130771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g130763130774%_)
                          (cons _%$%g130762130771%_ _%$%g130763130774%_))
                        '()
                        _%$%g130760130765%_)
                 _%$%g130761130768%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()
                                                 _%$%g129889130255%_))))
                                   (declare (not safe))
                                   (_%$%g130355130749%_ __tmp163055))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop130294130318%_ _%$%target130291130312%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g130288130305%_ _%$%g130289130309%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g130288130305%_
                                                  _%$%g130289130309%_)))))
                                        (__tmp163056
                                         (gx#stx-map
                                          _%lambda-receiver129646%_
                                          (foldr (lambda (_%$%g130780130783%_
                                                          _%$%g130781130786%_)
                                                   (cons _%$%g130780130783%_
                                                         _%$%g130781130786%_))
                                                 '()
                                                 _%$%g129891130258%_))))
                                   (declare (not safe))
                                   (_%$%g130287130777%_ __tmp163056))))
                              (_%__kont159046159047%_
                               (lambda ()
                                 (let* ((_%$%g129940129972%_
                                         (lambda (_%$%g129941129968%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g129941129968%_)))
                                        (_%$%g129939130090%_
                                         (lambda (_%$%g129941129976%_)
                                           (if (gx#stx-pair?
                                                _%$%g129941129976%_)
                                               (let ((_%$%e129946129979%_
                                                      (gx#syntax-e
                                                       _%$%g129941129976%_)))
                                                 (let ((_%$%hd129947129983%_
                                                        (##car _%$%e129946129979%_))
                                                       (_%$%tl129948129986%_
                                                        (##cdr _%$%e129946129979%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl129948129986%_)
                                                       (let ((_%$%e129949129989%_
                                                              (gx#syntax-e
                                                               _%$%tl129948129986%_)))
                                                         (let ((_%$%hd129950129993%_
                                                                (##car _%$%e129949129989%_))
                                                               (_%$%tl129951129996%_
                                                                (##cdr _%$%e129949129989%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl129951129996%_)
                                                               (let ((_%$%e129952129999%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl129951129996%_)))
                         (let ((_%$%hd129953130003%_
                                (##car _%$%e129952129999%_))
                               (_%$%tl129954130006%_
                                (##cdr _%$%e129952129999%_)))
                           (if (gx#stx-pair? _%$%tl129954130006%_)
                               (let ((_%$%e129955130009%_
                                      (gx#syntax-e _%$%tl129954130006%_)))
                                 (let ((_%$%hd129956130013%_
                                        (##car _%$%e129955130009%_))
                                       (_%$%tl129957130016%_
                                        (##cdr _%$%e129955130009%_)))
                                   (if (gx#stx-pair/null? _%$%hd129956130013%_)
                                       (let ((_g163057_
                                              (gx#syntax-split-splice
                                               _%$%hd129956130013%_
                                               '0)))
                                         (begin
                                           (let ((_g163058_
                                                  (if (##values? _g163057_)
                                                      (##values-length
                                                       _g163057_)
                                                      1)))
                                             (if (not (##fx= _g163058_ 2))
                                                 (error "Context expects 2 values"
                                                        _g163058_)))
                                           (let ((_%$%target129958130019%_
                                                  (##values-ref _g163057_ 0))
                                                 (_%$%tl129960130022%_
                                                  (##values-ref _g163057_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl129960130022%_)
                                                 (letrec ((_%$%loop129961130025%_
                                                           (lambda (_%$%hd129959130029%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%rest129965130032%_)
                     (if (gx#stx-pair? _%$%hd129959130029%_)
                         (let ((_%$%e129962130034%_
                                (gx#syntax-e _%$%hd129959130029%_)))
                           (let ((_%$%lp-hd129963130038%_
                                  (##car _%$%e129962130034%_))
                                 (_%$%lp-tl129964130041%_
                                  (##cdr _%$%e129962130034%_)))
                             (let ((__tmp163059
                                    (cons _%$%lp-hd129963130038%_
                                          _%$%rest129965130032%_)))
                               (declare (not safe))
                               (_%$%loop129961130025%_
                                _%$%lp-tl129964130041%_
                                __tmp163059))))
                         (let ((_%$%rest129966130044%_
                                (reverse _%$%rest129965130032%_)))
                           (if (gx#stx-null? _%$%tl129957130016%_)
                               (cons (gx#datum->syntax '#f 'defmethod)
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  '@method~)
                                                 (cons _%$%hd129947129983%_
                                                       (cons _%$%hd129950129993%_
                                                             '())))
                                           (cons _%$%hd129953130003%_
                                                 (foldr (lambda (_%$%g130081130084%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g130082130087%_)
                  (cons _%$%g130081130084%_ _%$%g130082130087%_))
                '()
                _%$%rest129966130044%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (let ()
                                 (declare (not safe))
                                 (_%$%g129940129972%_
                                  _%$%g129941129976%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop129961130025%_
                                                      _%$%target129958130019%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g129940129972%_
                                                    _%$%g129941129976%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g129940129972%_
                                          _%$%g129941129976%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g129940129972%_ _%$%g129941129976%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g129940129972%_ _%$%g129941129976%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g129940129972%_ _%$%g129941129976%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g129940129972%_
                                                  _%$%g129941129976%_)))))
                                        (__tmp163060
                                         (list _%method-id129853%_
                                               _%type-id129855%_
                                               (if _%info129859%_
                                                   (let* ((_%$%g130094130109%_
                                                           (lambda (_%$%g130095130105%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g130095130105%_)))
                                                          (_%$%g130093130154%_
                                                           (lambda (_%$%g130095130113%_)
                                                             (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g130095130113%_)
                         (let ((_%$%e130098130116%_
                                (gx#syntax-e _%$%g130095130113%_)))
                           (let ((_%$%hd130099130120%_
                                  (##car _%$%e130098130116%_))
                                 (_%$%tl130100130123%_
                                  (##cdr _%$%e130098130116%_)))
                             (if (gx#stx-pair? _%$%tl130100130123%_)
                                 (let ((_%$%e130101130126%_
                                        (gx#syntax-e _%$%tl130100130123%_)))
                                   (let ((_%$%hd130102130130%_
                                          (##car _%$%e130101130126%_))
                                         (_%$%tl130103130133%_
                                          (##cdr _%$%e130101130126%_)))
                                     (if (gx#stx-null? _%$%tl130103130133%_)
                                         (gx#stx-wrap-source
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'begin-annotation)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '@initializer)
                                                            (cons '#f
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd130102130130%_ '())))
              (cons _%$%hd130099130120%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (gx#stx-source _%stx129633%_))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g130094130109%_
                                            _%$%g130095130113%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g130094130109%_
                                    _%$%g130095130113%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g130094130109%_ _%$%g130095130113%_)))))
                  (__tmp163061 (list _%impl129856%_ _%info129859%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g130093130154%_
                                                      __tmp163061))
                                                   _%impl129856%_)
                                               _%rest129857%_)))
                                   (declare (not safe))
                                   (_%$%g129939130090%_ __tmp163060)))))
                          (let* ((_%$%g129864130158%_
                                  (lambda () (_%__kont159046159047%_)))
                                 (_%__match159088159089%_
                                  (lambda (_%$%e129893130165%_
                                           _%$%hd129894130169%_
                                           _%$%tl129895130172%_
                                           _%__splice159044159045%_
                                           _%$%target129896130175%_
                                           _%$%tl129898130178%_)
                                    (letrec ((_%$%loop129899130181%_
                                              (lambda (_%$%hd129897130185%_
                                                       _%$%body129903130188%_
                                                       _%$%args129904130189%_
                                                       _%$%self129905130190%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd129897130185%_)
                                                    (let ((_%$%e129900130192%_
                                                           (gx#syntax-e
                                                            _%$%hd129897130185%_)))
                                                      (let ((_%$%lp-tl129902130199%_
                                                             (##cdr _%$%e129900130192%_))
                                                            (_%$%lp-hd129901130196%_
                                                             (##car _%$%e129900130192%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%lp-hd129901130196%_)
                                                            (let ((_%$%e129909130202%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%lp-hd129901130196%_)))
                      (let ((_%$%tl129911130209%_ (##cdr _%$%e129909130202%_))
                            (_%$%hd129910130206%_ (##car _%$%e129909130202%_)))
                        (if (gx#stx-pair? _%$%hd129910130206%_)
                            (let ((_%$%e129912130212%_
                                   (gx#syntax-e _%$%hd129910130206%_)))
                              (let ((_%$%tl129914130219%_
                                     (##cdr _%$%e129912130212%_))
                                    (_%$%hd129913130216%_
                                     (##car _%$%e129912130212%_)))
                                (if (gx#stx-pair/null? _%$%tl129911130209%_)
                                    (let ((_g163062_
                                           (gx#syntax-split-splice
                                            _%$%tl129911130209%_
                                            '0)))
                                      (begin
                                        (let ((_g163063_
                                               (if (##values? _g163062_)
                                                   (##values-length _g163062_)
                                                   1)))
                                          (if (not (##fx= _g163063_ 2))
                                              (error "Context expects 2 values"
                                                     _g163063_)))
                                        (let ((_%$%target129915130222%_
                                               (##values-ref _g163062_ 0))
                                              (_%$%tl129917130225%_
                                               (##values-ref _g163062_ 1)))
                                          (if (gx#stx-null?
                                               _%$%tl129917130225%_)
                                              (letrec ((_%$%loop129918130228%_
                                                        (lambda (_%$%hd129916130232%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%body129922130235%_)
                  (if (gx#stx-pair? _%$%hd129916130232%_)
                      (let ((_%$%e129919130237%_
                             (gx#syntax-e _%$%hd129916130232%_)))
                        (let ((_%$%lp-hd129920130241%_
                               (##car _%$%e129919130237%_))
                              (_%$%lp-tl129921130244%_
                               (##cdr _%$%e129919130237%_)))
                          (let ((__tmp163064
                                 (cons _%$%lp-hd129920130241%_
                                       _%$%body129922130235%_)))
                            (declare (not safe))
                            (_%$%loop129918130228%_
                             _%$%lp-tl129921130244%_
                             __tmp163064))))
                      (let ((_%$%body129923130247%_
                             (reverse _%$%body129922130235%_)))
                        (let ((__tmp163067
                               (cons _%$%body129923130247%_
                                     _%$%body129903130188%_))
                              (__tmp163066
                               (cons _%$%tl129914130219%_
                                     _%$%args129904130189%_))
                              (__tmp163065
                               (cons _%$%hd129913130216%_
                                     _%$%self129905130190%_)))
                          (declare (not safe))
                          (_%$%loop129899130181%_
                           _%$%lp-tl129902130199%_
                           __tmp163067
                           __tmp163066
                           __tmp163065)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop129918130228%_
                                                   _%$%target129915130222%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g129864130158%_))))))
                                    (_%__kont159046159047%_))))
                            (_%__kont159046159047%_))))
                    (_%__kont159046159047%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%self129908130253%_
                                                           (reverse _%$%self129905130190%_))
                                                          (_%$%args129907130252%_
                                                           (reverse _%$%args129904130189%_))
                                                          (_%$%body129906130250%_
                                                           (reverse _%$%body129903130188%_)))
                                                      (let ((_%$%g129889130255%_
                                                             _%$%body129906130250%_)
                                                            (_%$%g129890130257%_
                                                             _%$%args129907130252%_)
                                                            (_%$%g129891130258%_
                                                             _%$%self129908130253%_)
                                                            (_%$%g129892130259%_
                                                             _%$%hd129894130169%_))
                                                        (if (and (gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g129892130259%_)
                         (or (gx#free-identifier=?
                              _%$%g129892130259%_
                              (gx#datum->syntax '#f 'case-lambda/c))
                             (gx#free-identifier=?
                              _%$%g129892130259%_
                              (gx#datum->syntax '#f 'case-lambda)))
                         (gx#stx-map
                          _%method-receiver?129643%_
                          (foldr (lambda (_%$%g130279130282%_
                                          _%$%g130280130285%_)
                                   (cons _%$%g130279130282%_
                                         _%$%g130280130285%_))
                                 '()
                                 _%$%g129891130258%_)))
                    (_%__kont159042159043%_
                     _%$%g129889130255%_
                     _%$%g129890130257%_
                     _%$%g129891130258%_
                     _%$%g129892130259%_)
                    (_%__kont159046159047%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop129899130181%_
                                         _%$%target129896130175%_
                                         '()
                                         '()
                                         '())))))
                                 (_%__match159080159081%_
                                  (lambda (_%$%e129893130165%_
                                           _%$%hd129894130169%_
                                           _%$%tl129895130172%_)
                                    (if (gx#stx-pair/null?
                                         _%$%tl129895130172%_)
                                        (let ((_%__splice159044159045%_
                                               (gx#syntax-split-splice->vector
                                                _%$%tl129895130172%_
                                                '0)))
                                          (let ((_%$%tl129898130178%_
                                                 (##vector-ref
                                                  _%__splice159044159045%_
                                                  '1))
                                                (_%$%target129896130175%_
                                                 (##vector-ref
                                                  _%__splice159044159045%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl129898130178%_)
                                                (_%__match159088159089%_
                                                 _%$%e129893130165%_
                                                 _%$%hd129894130169%_
                                                 _%$%tl129895130172%_
                                                 _%__splice159044159045%_
                                                 _%$%target129896130175%_
                                                 _%$%tl129898130178%_)
                                                (_%__kont159046159047%_))))
                                        (_%__kont159046159047%_))))
                                 (_%__match159074159075%_
                                  (lambda (_%$%e129871130796%_
                                           _%$%hd129872130800%_
                                           _%$%tl129873130803%_
                                           _%$%e129874130806%_
                                           _%$%hd129875130810%_
                                           _%$%tl129876130813%_
                                           _%$%e129877130816%_
                                           _%$%hd129878130820%_
                                           _%$%tl129879130823%_
                                           _%__splice159040159041%_
                                           _%$%target129880130826%_
                                           _%$%tl129882130829%_)
                                    (letrec ((_%$%loop129883130832%_
                                              (lambda (_%$%hd129881130836%_
                                                       _%$%body129887130839%_)
                                                (if (gx#stx-pair?
                                                     _%$%hd129881130836%_)
                                                    (let ((_%$%e129884130841%_
                                                           (gx#syntax-e
                                                            _%$%hd129881130836%_)))
                                                      (let ((_%$%lp-tl129886130848%_
                                                             (##cdr _%$%e129884130841%_))
                                                            (_%$%lp-hd129885130845%_
                                                             (##car _%$%e129884130841%_)))
                                                        (let ((__tmp163068
                                                               (cons _%$%lp-hd129885130845%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%body129887130839%_)))
                  (declare (not safe))
                  (_%$%loop129883130832%_
                   _%$%lp-tl129886130848%_
                   __tmp163068))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%body129888130851%_
                                                           (reverse _%$%body129887130839%_)))
                                                      (let ((_%$%g129867130854%_
                                                             _%$%body129888130851%_)
                                                            (_%$%g129868130856%_
                                                             _%$%tl129879130823%_)
                                                            (_%$%g129869130857%_
                                                             _%$%hd129878130820%_)
                                                            (_%$%g129870130858%_
                                                             _%$%hd129872130800%_))
                                                        (if (and (gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g129870130858%_)
                         (or (gx#free-identifier=?
                              _%$%g129870130858%_
                              (gx#datum->syntax '#f 'lambda/c))
                             (gx#free-identifier=?
                              _%$%g129870130858%_
                              (gx#datum->syntax '#f 'lambda)))
                         (let ()
                           (declare (not safe))
                           (_%method-receiver?129643%_ _%$%g129869130857%_)))
                    (_%__kont159038159039%_
                     _%$%g129867130854%_
                     _%$%g129868130856%_
                     _%$%g129869130857%_
                     _%$%g129870130858%_)
                    (_%__match159080159081%_
                     _%$%e129871130796%_
                     _%$%hd129872130800%_
                     _%$%tl129873130803%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%loop129883130832%_
                                         _%$%target129880130826%_
                                         '()))))))
                            (if (gx#stx-pair? _%__stx159035159037%_)
                                (let ((_%$%e129871130796%_
                                       (gx#syntax-e _%__stx159035159037%_)))
                                  (let ((_%$%tl129873130803%_
                                         (##cdr _%$%e129871130796%_))
                                        (_%$%hd129872130800%_
                                         (##car _%$%e129871130796%_)))
                                    (if (gx#stx-pair? _%$%tl129873130803%_)
                                        (let ((_%$%e129874130806%_
                                               (gx#syntax-e
                                                _%$%tl129873130803%_)))
                                          (let ((_%$%tl129876130813%_
                                                 (##cdr _%$%e129874130806%_))
                                                (_%$%hd129875130810%_
                                                 (##car _%$%e129874130806%_)))
                                            (if (gx#stx-pair?
                                                 _%$%hd129875130810%_)
                                                (let ((_%$%e129877130816%_
                                                       (gx#syntax-e
                                                        _%$%hd129875130810%_)))
                                                  (let ((_%$%tl129879130823%_
                                                         (##cdr _%$%e129877130816%_))
                                                        (_%$%hd129878130820%_
                                                         (##car _%$%e129877130816%_)))
                                                    (if (gx#stx-pair/null?
                                                         _%$%tl129876130813%_)
                                                        (let ((_%__splice159040159041%_
                                                               (gx#syntax-split-splice->vector
                                                                _%$%tl129876130813%_
                                                                '0)))
                                                          (let ((_%$%tl129882130829%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##vector-ref _%__splice159040159041%_ '1))
                        (_%$%target129880130826%_
                         (##vector-ref _%__splice159040159041%_ '0)))
                    (if (gx#stx-null? _%$%tl129882130829%_)
                        (_%__match159074159075%_
                         _%$%e129871130796%_
                         _%$%hd129872130800%_
                         _%$%tl129873130803%_
                         _%$%e129874130806%_
                         _%$%hd129875130810%_
                         _%$%tl129876130813%_
                         _%$%e129877130816%_
                         _%$%hd129878130820%_
                         _%$%tl129879130823%_
                         _%__splice159040159041%_
                         _%$%target129880130826%_
                         _%$%tl129882130829%_)
                        (_%__match159080159081%_
                         _%$%e129871130796%_
                         _%$%hd129872130800%_
                         _%$%tl129873130803%_))))
                (_%__match159080159081%_
                 _%$%e129871130796%_
                 _%$%hd129872130800%_
                 _%$%tl129873130803%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match159080159081%_
                                                 _%$%e129871130796%_
                                                 _%$%hd129872130800%_
                                                 _%$%tl129873130803%_))))
                                        (_%__match159080159081%_
                                         _%$%e129871130796%_
                                         _%$%hd129872130800%_
                                         _%$%tl129873130803%_))))
                                (_%__kont159046159047%_)))))))))
          (let* ((_%$%g129656129694%_
                  (lambda (_%$%g129657129690%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g129657129690%_)))
                 (_%$%g129655129849%_
                  (lambda (_%$%g129657129698%_)
                    (if (gx#stx-pair? _%$%g129657129698%_)
                        (let ((_%$%e129662129701%_
                               (gx#syntax-e _%$%g129657129698%_)))
                          (let ((_%$%hd129663129705%_
                                 (##car _%$%e129662129701%_))
                                (_%$%tl129664129708%_
                                 (##cdr _%$%e129662129701%_)))
                            (if (gx#stx-pair? _%$%tl129664129708%_)
                                (let ((_%$%e129665129711%_
                                       (gx#syntax-e _%$%tl129664129708%_)))
                                  (let ((_%$%hd129666129715%_
                                         (##car _%$%e129665129711%_))
                                        (_%$%tl129667129718%_
                                         (##cdr _%$%e129665129711%_)))
                                    (if (gx#stx-pair? _%$%hd129666129715%_)
                                        (let ((_%$%e129668129721%_
                                               (gx#syntax-e
                                                _%$%hd129666129715%_)))
                                          (let ((_%$%hd129669129725%_
                                                 (##car _%$%e129668129721%_))
                                                (_%$%tl129670129728%_
                                                 (##cdr _%$%e129668129721%_)))
                                            (if (gx#identifier?
                                                 _%$%hd129669129725%_)
                                                (if (gx#free-identifier=?
                                                     |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163069_|
                                                     _%$%hd129669129725%_)
                                                    (if (gx#stx-pair?
                                                         _%$%tl129670129728%_)
                                                        (let ((_%$%e129671129731%_
                                                               (gx#syntax-e
                                                                _%$%tl129670129728%_)))
                                                          (let ((_%$%hd129672129735%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e129671129731%_))
                        (_%$%tl129673129738%_ (##cdr _%$%e129671129731%_)))
                    (if (gx#stx-pair? _%$%tl129673129738%_)
                        (let ((_%$%e129674129741%_
                               (gx#syntax-e _%$%tl129673129738%_)))
                          (let ((_%$%hd129675129745%_
                                 (##car _%$%e129674129741%_))
                                (_%$%tl129676129748%_
                                 (##cdr _%$%e129674129741%_)))
                            (if (gx#stx-null? _%$%tl129676129748%_)
                                (if (gx#stx-pair? _%$%tl129667129718%_)
                                    (let ((_%$%e129677129751%_
                                           (gx#syntax-e _%$%tl129667129718%_)))
                                      (let ((_%$%hd129678129755%_
                                             (##car _%$%e129677129751%_))
                                            (_%$%tl129679129758%_
                                             (##cdr _%$%e129677129751%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl129679129758%_)
                                            (let ((_g163070_
                                                   (gx#syntax-split-splice
                                                    _%$%tl129679129758%_
                                                    '0)))
                                              (begin
                                                (let ((_g163071_
                                                       (if (##values?
                                                            _g163070_)
                                                           (##values-length
                                                            _g163070_)
                                                           1)))
                                                  (if (not (##fx= _g163071_ 2))
                                                      (error "Context expects 2 values"
                                                             _g163071_)))
                                                (let ((_%$%target129680129761%_
                                                       (##values-ref
                                                        _g163070_
                                                        0))
                                                      (_%$%tl129682129764%_
                                                       (##values-ref
                                                        _g163070_
                                                        1)))
                                                  (if (gx#stx-null?
                                                       _%$%tl129682129764%_)
                                                      (letrec ((_%$%loop129683129767%_
                                                                (lambda (_%$%hd129681129771%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%rest129687129774%_)
                          (if (gx#stx-pair? _%$%hd129681129771%_)
                              (let ((_%$%e129684129776%_
                                     (gx#syntax-e _%$%hd129681129771%_)))
                                (let ((_%$%lp-hd129685129780%_
                                       (##car _%$%e129684129776%_))
                                      (_%$%lp-tl129686129783%_
                                       (##cdr _%$%e129684129776%_)))
                                  (let ((__tmp163072
                                         (cons _%$%lp-hd129685129780%_
                                               _%$%rest129687129774%_)))
                                    (declare (not safe))
                                    (_%$%loop129683129767%_
                                     _%$%lp-tl129686129783%_
                                     __tmp163072))))
                              (let ((_%$%rest129688129786%_
                                     (reverse _%$%rest129687129774%_)))
                                (if (and (gx#identifier? _%$%hd129672129735%_)
                                         (gx#identifier? _%$%hd129675129745%_))
                                    (let ((_%klass129822%_
                                           (gx#syntax-local-value
                                            _%$%hd129675129745%_)))
                                      (if (let ()
                                            (declare (not safe))
                                            (class-instance?
                                             gerbil/core/mop~MOP-2#runtime-type-info::t
                                             _%klass129822%_))
                                          (if (let ((__tmp163073
                                                     (foldr (lambda (_%$%g129824129827%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g129825129830%_)
                      (cons _%$%g129824129827%_ _%$%g129825129830%_))
                    '()
                    _%$%rest129688129786%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%interface-declaration?129636%_
                                                 __tmp163073))
                                              (let ((__tmp163074
                                                     (foldr (lambda (_%$%g129832129835%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g129833129838%_)
                      (cons _%$%g129832129835%_ _%$%g129833129838%_))
                    '()
                    _%$%rest129688129786%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%generate-interface-method129639%_
                                                 _%$%hd129672129735%_
                                                 _%$%hd129675129745%_
                                                 _%$%hd129678129755%_
                                                 __tmp163074))
                                              (let ((__tmp163075
                                                     (foldr (lambda (_%$%g129840129843%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g129841129846%_)
                      (cons _%$%g129840129843%_ _%$%g129841129846%_))
                    '()
                    _%$%rest129688129786%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%generate-class-method129654%_
                                                 _%$%hd129672129735%_
                                                 _%$%hd129675129745%_
                                                 _%$%hd129678129755%_
                                                 __tmp163075)))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"not a valid class type"
                                           _%stx129633%_
                                           _%$%hd129675129745%_
                                           _%klass129822%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g129656129694%_
                                       _%$%g129657129698%_))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop129683129767%_ _%$%target129680129761%_ '())))
              (let ()
                (declare (not safe))
                (_%$%g129656129694%_ _%$%g129657129698%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g129656129694%_
                                               _%$%g129657129698%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g129656129694%_
                                       _%$%g129657129698%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g129656129694%_ _%$%g129657129698%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g129656129694%_ _%$%g129657129698%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g129656129694%_ _%$%g129657129698%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g129656129694%_
                                                       _%$%g129657129698%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g129656129694%_
                                                   _%$%g129657129698%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g129656129694%_
                                           _%$%g129657129698%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g129656129694%_ _%$%g129657129698%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g129656129694%_ _%$%g129657129698%_))))))
            (declare (not safe))
            (_%$%g129655129849%_ _%stx129633%_)))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#with-receiver|
      (lambda (_%stx134024%_)
        (let* ((_%__stx159099159101%_ _%stx134024%_)
               (_%$%g134030134122%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx159099159101%_))))
          (let ((_%__kont159102159103%_
                 (lambda (_%$%g134032134554%_
                          _%$%g134033134556%_
                          _%$%g134034134557%_
                          _%$%g134035134558%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (cons (cons (gx#datum->syntax '#f 'declare)
                                           (foldr (lambda (_%$%g134584134589%_
                                                           _%$%g134585134592%_)
                                                    (cons _%$%g134584134589%_
                                                          _%$%g134585134592%_))
                                                  '()
                                                  _%$%g134033134556%_))
                                     (cons (cons _%$%g134035134558%_
                                                 (cons _%$%g134034134557%_
                                                       (foldr (lambda (_%$%g134586134595%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g134587134598%_)
                        (cons _%$%g134586134595%_ _%$%g134587134598%_))
                      '()
                      _%$%g134032134554%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))
                (_%__kont159108159109%_
                 (lambda (_%$%g134066134363%_
                          _%$%g134067134365%_
                          _%$%g134068134366%_)
                   (let* ((_%$%g134386134394%_
                           (lambda (_%$%g134387134390%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134387134390%_)))
                          (_%$%g134385134447%_
                           (lambda (_%$%g134387134398%_)
                             (let* ((_%$%g134413134421%_
                                     (lambda (_%$%g134414134417%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134414134417%_)))
                                    (_%$%g134412134443%_
                                     (lambda (_%$%g134414134425%_)
                                       (cons (gx#datum->syntax
                                              '#f
                                              'begin-annotation)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '@receiver)
                                                         (cons _%$%g134387134398%_
                                                               '()))
                                                   (cons _%$%g134414134425%_
                                                         '())))))
                                    (__tmp163076
                                     (gx#stx-wrap-source
                                      (cons (gx#datum->syntax
                                             '#f
                                             'begin-annotation)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@initializer)
                                                        (cons _%$%g134387134398%_
                                                              (cons _%$%g134067134365%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons _%$%g134066134363%_
                                                        '())))
                                      (gx#stx-source _%stx134024%_))))
                               (declare (not safe))
                               (_%$%g134412134443%_ __tmp163076))))
                          (__tmp163077
                           (gx#core-quote-syntax _%$%g134068134366%_)))
                     (declare (not safe))
                     (_%$%g134385134447%_ __tmp163077))))
                (_%__kont159110159111%_
                 (lambda (_%$%g134084134258%_ _%$%g134085134260%_)
                   (let* ((_%$%g134275134283%_
                           (lambda (_%$%g134276134279%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134276134279%_)))
                          (_%$%g134274134302%_
                           (lambda (_%$%g134276134287%_)
                             (cons (gx#datum->syntax '#f 'begin-annotation)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '@receiver)
                                               (cons _%$%g134276134287%_ '()))
                                         (cons _%$%g134084134258%_ '())))))
                          (__tmp163078
                           (gx#core-quote-syntax _%$%g134085134260%_)))
                     (declare (not safe))
                     (_%$%g134274134302%_ __tmp163078))))
                (_%__kont159112159113%_
                 (lambda (_%$%g134095134187%_
                          _%$%g134096134189%_
                          _%$%g134097134190%_
                          _%$%g134098134191%_)
                   (cons _%$%g134098134191%_
                         (cons _%$%g134097134190%_
                               (cons (cons (gx#datum->syntax '#f 'let)
                                           (cons '()
                                                 (cons _%$%g134096134189%_
                                                       (foldr (lambda (_%$%g134212134215%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g134213134218%_)
                        (cons _%$%g134212134215%_ _%$%g134213134218%_))
                      '()
                      _%$%g134095134187%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match159232159233%_
                    (lambda (_%$%e134099134129%_
                             _%$%hd134100134133%_
                             _%$%tl134101134136%_
                             _%$%e134102134139%_
                             _%$%hd134103134143%_
                             _%$%tl134104134146%_
                             _%$%e134105134149%_
                             _%$%hd134106134153%_
                             _%$%tl134107134156%_
                             _%__splice159114159115%_
                             _%$%target134108134159%_
                             _%$%tl134110134162%_)
                      (letrec ((_%$%loop134111134165%_
                                (lambda (_%$%hd134109134169%_
                                         _%$%rest134115134172%_)
                                  (if (gx#stx-pair? _%$%hd134109134169%_)
                                      (let ((_%$%e134112134174%_
                                             (gx#syntax-e
                                              _%$%hd134109134169%_)))
                                        (let ((_%$%lp-tl134114134181%_
                                               (##cdr _%$%e134112134174%_))
                                              (_%$%lp-hd134113134178%_
                                               (##car _%$%e134112134174%_)))
                                          (let ((__tmp163079
                                                 (cons _%$%lp-hd134113134178%_
                                                       _%$%rest134115134172%_)))
                                            (declare (not safe))
                                            (_%$%loop134111134165%_
                                             _%$%lp-tl134114134181%_
                                             __tmp163079))))
                                      (let ((_%$%rest134116134184%_
                                             (reverse _%$%rest134115134172%_)))
                                        (_%__kont159112159113%_
                                         _%$%rest134116134184%_
                                         _%$%hd134106134153%_
                                         _%$%hd134103134143%_
                                         _%$%hd134100134133%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop134111134165%_
                           _%$%target134108134159%_
                           '())))))
                   (_%__match159224159225%_
                    (lambda (_%$%e134099134129%_
                             _%$%hd134100134133%_
                             _%$%tl134101134136%_
                             _%$%e134102134139%_
                             _%$%hd134103134143%_
                             _%$%tl134104134146%_
                             _%$%e134105134149%_
                             _%$%hd134106134153%_
                             _%$%tl134107134156%_)
                      (if (gx#stx-pair/null? _%$%tl134107134156%_)
                          (let ((_%__splice159114159115%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl134107134156%_
                                  '0)))
                            (let ((_%$%tl134110134162%_
                                   (##vector-ref _%__splice159114159115%_ '1))
                                  (_%$%target134108134159%_
                                   (##vector-ref _%__splice159114159115%_ '0)))
                              (if (gx#stx-null? _%$%tl134110134162%_)
                                  (_%__match159232159233%_
                                   _%$%e134099134129%_
                                   _%$%hd134100134133%_
                                   _%$%tl134101134136%_
                                   _%$%e134102134139%_
                                   _%$%hd134103134143%_
                                   _%$%tl134104134146%_
                                   _%$%e134105134149%_
                                   _%$%hd134106134153%_
                                   _%$%tl134107134156%_
                                   _%__splice159114159115%_
                                   _%$%target134108134159%_
                                   _%$%tl134110134162%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g134030134122%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g134030134122%_)))))
                   (_%__match159198159199%_
                    (lambda (_%$%e134086134228%_
                             _%$%hd134087134232%_
                             _%$%tl134088134235%_
                             _%$%e134089134238%_
                             _%$%hd134090134242%_
                             _%$%tl134091134245%_)
                      (if (gx#stx-pair? _%$%tl134091134245%_)
                          (let ((_%$%e134092134248%_
                                 (gx#syntax-e _%$%tl134091134245%_)))
                            (let ((_%$%tl134094134255%_
                                   (##cdr _%$%e134092134248%_))
                                  (_%$%hd134093134252%_
                                   (##car _%$%e134092134248%_)))
                              (if (gx#stx-null? _%$%tl134094134255%_)
                                  (_%__kont159110159111%_
                                   _%$%hd134093134252%_
                                   _%$%hd134090134242%_)
                                  (_%__match159224159225%_
                                   _%$%e134086134228%_
                                   _%$%hd134087134232%_
                                   _%$%tl134088134235%_
                                   _%$%e134089134238%_
                                   _%$%hd134090134242%_
                                   _%$%tl134091134245%_
                                   _%$%e134092134248%_
                                   _%$%hd134093134252%_
                                   _%$%tl134094134255%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g134030134122%_)))))
                   (_%__match159164159165%_
                    (lambda (_%$%e134069134313%_
                             _%$%hd134070134317%_
                             _%$%tl134071134320%_
                             _%$%e134072134323%_
                             _%$%hd134073134327%_
                             _%$%tl134074134330%_)
                      (if (gx#stx-pair? _%$%hd134073134327%_)
                          (let ((_%$%e134075134333%_
                                 (gx#syntax-e _%$%hd134073134327%_)))
                            (let ((_%$%tl134077134340%_
                                   (##cdr _%$%e134075134333%_))
                                  (_%$%hd134076134337%_
                                   (##car _%$%e134075134333%_)))
                              (if (gx#stx-pair? _%$%tl134077134340%_)
                                  (let ((_%$%e134078134343%_
                                         (gx#syntax-e _%$%tl134077134340%_)))
                                    (let ((_%$%tl134080134350%_
                                           (##cdr _%$%e134078134343%_))
                                          (_%$%hd134079134347%_
                                           (##car _%$%e134078134343%_)))
                                      (if (gx#stx-null? _%$%tl134080134350%_)
                                          (if (gx#stx-pair?
                                               _%$%tl134074134330%_)
                                              (let ((_%$%e134081134353%_
                                                     (gx#syntax-e
                                                      _%$%tl134074134330%_)))
                                                (let ((_%$%tl134083134360%_
                                                       (##cdr _%$%e134081134353%_))
                                                      (_%$%hd134082134357%_
                                                       (##car _%$%e134081134353%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl134083134360%_)
                                                      (_%__kont159108159109%_
                                                       _%$%hd134082134357%_
                                                       _%$%hd134079134347%_
                                                       _%$%hd134076134337%_)
                                                      (_%__match159224159225%_
                                                       _%$%e134069134313%_
                                                       _%$%hd134070134317%_
                                                       _%$%tl134071134320%_
                                                       _%$%e134072134323%_
                                                       _%$%hd134073134327%_
                                                       _%$%tl134074134330%_
                                                       _%$%e134081134353%_
                                                       _%$%hd134082134357%_
                                                       _%$%tl134083134360%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g134030134122%_)))
                                          (_%__match159198159199%_
                                           _%$%e134069134313%_
                                           _%$%hd134070134317%_
                                           _%$%tl134071134320%_
                                           _%$%e134072134323%_
                                           _%$%hd134073134327%_
                                           _%$%tl134074134330%_))))
                                  (_%__match159198159199%_
                                   _%$%e134069134313%_
                                   _%$%hd134070134317%_
                                   _%$%tl134071134320%_
                                   _%$%e134072134323%_
                                   _%$%hd134073134327%_
                                   _%$%tl134074134330%_))))
                          (_%__match159198159199%_
                           _%$%e134069134313%_
                           _%$%hd134070134317%_
                           _%$%tl134071134320%_
                           _%$%e134072134323%_
                           _%$%hd134073134327%_
                           _%$%tl134074134330%_))))
                   (_%__match159152159153%_
                    (lambda (_%$%e134036134458%_
                             _%$%hd134037134462%_
                             _%$%tl134038134465%_
                             _%$%e134039134468%_
                             _%$%hd134040134472%_
                             _%$%tl134041134475%_
                             _%$%e134042134478%_
                             _%$%hd134043134482%_
                             _%$%tl134044134485%_
                             _%$%e134045134488%_
                             _%$%hd134046134492%_
                             _%$%tl134047134495%_
                             _%__splice159104159105%_
                             _%$%target134048134498%_
                             _%$%tl134050134501%_)
                      (letrec ((_%$%loop134051134504%_
                                (lambda (_%$%hd134049134508%_
                                         _%$%clause134055134511%_)
                                  (if (gx#stx-pair? _%$%hd134049134508%_)
                                      (let ((_%$%e134052134513%_
                                             (gx#syntax-e
                                              _%$%hd134049134508%_)))
                                        (let ((_%$%lp-tl134054134520%_
                                               (##cdr _%$%e134052134513%_))
                                              (_%$%lp-hd134053134517%_
                                               (##car _%$%e134052134513%_)))
                                          (let ((__tmp163080
                                                 (cons _%$%lp-hd134053134517%_
                                                       _%$%clause134055134511%_)))
                                            (declare (not safe))
                                            (_%$%loop134051134504%_
                                             _%$%lp-tl134054134520%_
                                             __tmp163080))))
                                      (let ((_%$%clause134056134523%_
                                             (reverse _%$%clause134055134511%_)))
                                        (if (gx#stx-pair/null?
                                             _%$%tl134044134485%_)
                                            (let ((_%__splice159106159107%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl134044134485%_
                                                    '0)))
                                              (let ((_%$%tl134059134529%_
                                                     (##vector-ref
                                                      _%__splice159106159107%_
                                                      '1))
                                                    (_%$%target134057134526%_
                                                     (##vector-ref
                                                      _%__splice159106159107%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl134059134529%_)
                                                    (letrec ((_%$%loop134060134532%_
                                                              (lambda (_%$%hd134058134536%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%body134064134539%_)
                        (if (gx#stx-pair? _%$%hd134058134536%_)
                            (let ((_%$%e134061134541%_
                                   (gx#syntax-e _%$%hd134058134536%_)))
                              (let ((_%$%lp-tl134063134548%_
                                     (##cdr _%$%e134061134541%_))
                                    (_%$%lp-hd134062134545%_
                                     (##car _%$%e134061134541%_)))
                                (let ((__tmp163081
                                       (cons _%$%lp-hd134062134545%_
                                             _%$%body134064134539%_)))
                                  (declare (not safe))
                                  (_%$%loop134060134532%_
                                   _%$%lp-tl134063134548%_
                                   __tmp163081))))
                            (let ((_%$%body134065134551%_
                                   (reverse _%$%body134064134539%_)))
                              (_%__kont159102159103%_
                               _%$%body134065134551%_
                               _%$%clause134056134523%_
                               _%$%hd134040134472%_
                               _%$%hd134037134462%_))))))
              (let ()
                (declare (not safe))
                (_%$%loop134060134532%_ _%$%target134057134526%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match159164159165%_
                                                     _%$%e134036134458%_
                                                     _%$%hd134037134462%_
                                                     _%$%tl134038134465%_
                                                     _%$%e134039134468%_
                                                     _%$%hd134040134472%_
                                                     _%$%tl134041134475%_))))
                                            (_%__match159164159165%_
                                             _%$%e134036134458%_
                                             _%$%hd134037134462%_
                                             _%$%tl134038134465%_
                                             _%$%e134039134468%_
                                             _%$%hd134040134472%_
                                             _%$%tl134041134475%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop134051134504%_
                           _%$%target134048134498%_
                           '()))))))
              (if (gx#stx-pair? _%__stx159099159101%_)
                  (let ((_%$%e134036134458%_
                         (gx#syntax-e _%__stx159099159101%_)))
                    (let ((_%$%tl134038134465%_ (##cdr _%$%e134036134458%_))
                          (_%$%hd134037134462%_ (##car _%$%e134036134458%_)))
                      (if (gx#stx-pair? _%$%tl134038134465%_)
                          (let ((_%$%e134039134468%_
                                 (gx#syntax-e _%$%tl134038134465%_)))
                            (let ((_%$%tl134041134475%_
                                   (##cdr _%$%e134039134468%_))
                                  (_%$%hd134040134472%_
                                   (##car _%$%e134039134468%_)))
                              (if (gx#stx-pair? _%$%tl134041134475%_)
                                  (let ((_%$%e134042134478%_
                                         (gx#syntax-e _%$%tl134041134475%_)))
                                    (let ((_%$%tl134044134485%_
                                           (##cdr _%$%e134042134478%_))
                                          (_%$%hd134043134482%_
                                           (##car _%$%e134042134478%_)))
                                      (if (gx#stx-pair? _%$%hd134043134482%_)
                                          (let ((_%$%e134045134488%_
                                                 (gx#syntax-e
                                                  _%$%hd134043134482%_)))
                                            (let ((_%$%tl134047134495%_
                                                   (##cdr _%$%e134045134488%_))
                                                  (_%$%hd134046134492%_
                                                   (##car _%$%e134045134488%_)))
                                              (if (gx#identifier?
                                                   _%$%hd134046134492%_)
                                                  (if (gx#free-identifier=?
                                                       |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163082_|
                                                       _%$%hd134046134492%_)
                                                      (if (gx#stx-pair/null?
                                                           _%$%tl134047134495%_)
                                                          (let ((_%__splice159104159105%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-split-splice->vector
                          _%$%tl134047134495%_
                          '0)))
                    (let ((_%$%tl134050134501%_
                           (##vector-ref _%__splice159104159105%_ '1))
                          (_%$%target134048134498%_
                           (##vector-ref _%__splice159104159105%_ '0)))
                      (if (gx#stx-null? _%$%tl134050134501%_)
                          (_%__match159152159153%_
                           _%$%e134036134458%_
                           _%$%hd134037134462%_
                           _%$%tl134038134465%_
                           _%$%e134039134468%_
                           _%$%hd134040134472%_
                           _%$%tl134041134475%_
                           _%$%e134042134478%_
                           _%$%hd134043134482%_
                           _%$%tl134044134485%_
                           _%$%e134045134488%_
                           _%$%hd134046134492%_
                           _%$%tl134047134495%_
                           _%__splice159104159105%_
                           _%$%target134048134498%_
                           _%$%tl134050134501%_)
                          (_%__match159164159165%_
                           _%$%e134036134458%_
                           _%$%hd134037134462%_
                           _%$%tl134038134465%_
                           _%$%e134039134468%_
                           _%$%hd134040134472%_
                           _%$%tl134041134475%_))))
                  (_%__match159164159165%_
                   _%$%e134036134458%_
                   _%$%hd134037134462%_
                   _%$%tl134038134465%_
                   _%$%e134039134468%_
                   _%$%hd134040134472%_
                   _%$%tl134041134475%_))
              (_%__match159164159165%_
               _%$%e134036134458%_
               _%$%hd134037134462%_
               _%$%tl134038134465%_
               _%$%e134039134468%_
               _%$%hd134040134472%_
               _%$%tl134041134475%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match159164159165%_
                                                   _%$%e134036134458%_
                                                   _%$%hd134037134462%_
                                                   _%$%tl134038134465%_
                                                   _%$%e134039134468%_
                                                   _%$%hd134040134472%_
                                                   _%$%tl134041134475%_))))
                                          (_%__match159164159165%_
                                           _%$%e134036134458%_
                                           _%$%hd134037134462%_
                                           _%$%tl134038134465%_
                                           _%$%e134039134468%_
                                           _%$%hd134040134472%_
                                           _%$%tl134041134475%_))))
                                  (_%__match159164159165%_
                                   _%$%e134036134458%_
                                   _%$%hd134037134462%_
                                   _%$%tl134038134465%_
                                   _%$%e134039134468%_
                                   _%$%hd134040134472%_
                                   _%$%tl134041134475%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g134030134122%_)))))
                  (let () (declare (not safe)) (_%$%g134030134122%_))))))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#declare-class/c|
      (lambda (_%stx134608%_)
        (letrec* ((_%mode134611%_ (gx#stx-car (gx#stx-cdr _%stx134608%_)))
                  (_%generate134613%_
                   (lambda (_%hd141017%_ _%slots141019%_ _%body141020%_)
                     (let* ((_%__stx159235159237%_ _%hd141017%_)
                            (_%$%g141024141046%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159235159237%_))))
                       (let ((_%__kont159238159239%_
                              (lambda (_%$%g141026141120%_ _%$%g141027141122%_)
                                (let ((__tmp163083
                                       (foldr (lambda (_%$%g141144141147%_
                                                       _%$%g141145141150%_)
                                                (cons _%$%g141144141147%_
                                                      _%$%g141145141150%_))
                                              '()
                                              _%$%g141026141120%_)))
                                  (declare (not safe))
                                  (_%generate-defclass134629%_
                                   _%$%g141027141122%_
                                   __tmp163083
                                   _%slots141019%_
                                   _%body141020%_))))
                             (_%__kont159242159243%_
                              (lambda (_%$%g141040141064%_)
                                (let ()
                                  (declare (not safe))
                                  (_%generate-defclass134629%_
                                   _%$%g141040141064%_
                                   '()
                                   _%slots141019%_
                                   _%body141020%_))))
                             (_%__kont159244159245%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"bad class head"
                                 _%stx134608%_
                                 _%hd141017%_))))
                         (let* ((_%$%g141022141075%_
                                 (lambda ()
                                   (let ((_%$%g141040141064%_
                                          _%__stx159235159237%_))
                                     (if (gx#identifier? _%$%g141040141064%_)
                                         (_%__kont159242159243%_
                                          _%$%g141040141064%_)
                                         (_%__kont159244159245%_)))))
                                (_%__match159260159261%_
                                 (lambda (_%$%e141028141082%_
                                          _%$%hd141029141086%_
                                          _%$%tl141030141089%_
                                          _%__splice159240159241%_
                                          _%$%target141031141092%_
                                          _%$%tl141033141095%_)
                                   (letrec ((_%$%loop141034141098%_
                                             (lambda (_%$%hd141032141102%_
                                                      _%$%super141038141105%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd141032141102%_)
                                                   (let ((_%$%e141035141107%_
                                                          (gx#syntax-e
                                                           _%$%hd141032141102%_)))
                                                     (let ((_%$%lp-tl141037141114%_
                                                            (##cdr _%$%e141035141107%_))
                                                           (_%$%lp-hd141036141111%_
                                                            (##car _%$%e141035141107%_)))
                                                       (let ((__tmp163084
                                                              (cons _%$%lp-hd141036141111%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%super141038141105%_)))
                 (declare (not safe))
                 (_%$%loop141034141098%_
                  _%$%lp-tl141037141114%_
                  __tmp163084))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%super141039141117%_
                                                          (reverse _%$%super141038141105%_)))
                                                     (let ((_%$%g141026141120%_
                                                            _%$%super141039141117%_)
                                                           (_%$%g141027141122%_
                                                            _%$%hd141029141086%_))
                                                       (if (and (gx#identifier?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g141027141122%_)
                        (andmap gerbil/core/mop~MOP-2#syntax-local-class-type-info?
                                (foldr (lambda (_%$%g141136141139%_
                                                _%$%g141137141142%_)
                                         (cons _%$%g141136141139%_
                                               _%$%g141137141142%_))
                                       '()
                                       _%$%g141026141120%_)))
                   (_%__kont159238159239%_
                    _%$%g141026141120%_
                    _%$%g141027141122%_)
                   (let () (declare (not safe)) (_%$%g141022141075%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop141034141098%_
                                        _%$%target141031141092%_
                                        '()))))))
                           (if (gx#stx-pair? _%__stx159235159237%_)
                               (let ((_%$%e141028141082%_
                                      (gx#syntax-e _%__stx159235159237%_)))
                                 (let ((_%$%tl141030141089%_
                                        (##cdr _%$%e141028141082%_))
                                       (_%$%hd141029141086%_
                                        (##car _%$%e141028141082%_)))
                                   (if (gx#stx-pair/null? _%$%tl141030141089%_)
                                       (let ((_%__splice159240159241%_
                                              (gx#syntax-split-splice->vector
                                               _%$%tl141030141089%_
                                               '0)))
                                         (let ((_%$%tl141033141095%_
                                                (##vector-ref
                                                 _%__splice159240159241%_
                                                 '1))
                                               (_%$%target141031141092%_
                                                (##vector-ref
                                                 _%__splice159240159241%_
                                                 '0)))
                                           (if (gx#stx-null?
                                                _%$%tl141033141095%_)
                                               (_%__match159260159261%_
                                                _%$%e141028141082%_
                                                _%$%hd141029141086%_
                                                _%$%tl141030141089%_
                                                _%__splice159240159241%_
                                                _%$%target141031141092%_
                                                _%$%tl141033141095%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g141022141075%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g141022141075%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g141022141075%_))))))))
                  (_%check-typedef-body!134614%_
                   (lambda (_%body141008%_)
                     (letrec ((_%body-opt?141011%_
                               (lambda (_%key141014%_)
                                 (memq (gx#stx-e _%key141014%_)
                                       '(id:
                                         struct:
                                         name:
                                         constructor:
                                         transparent:
                                         final:
                                         print:
                                         equal:
                                         metaclass:
                                         acyclic:
                                         abstract:)))))
                       (if (gx#stx-plist? _%body141008%_ _%body-opt?141011%_)
                           '#!void
                           (gx#raise-syntax-error
                            '#f
                            '"invalid defclass body"
                            _%stx134608%_
                            _%body141008%_)))))
                  (_%slot-name134615%_
                   (lambda (_%slot-spec141005%_)
                     (gx#stx-e
                      (if (gx#identifier? _%slot-spec141005%_)
                          _%slot-spec141005%_
                          (gx#stx-car _%slot-spec141005%_)))))
                  (_%slot-contract134616%_
                   (lambda (_%slot-spec140886%_)
                     (let* ((_%__stx159263159265%_ _%slot-spec140886%_)
                            (_%$%g140891140912%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159263159265%_))))
                       (let ((_%__kont159266159267%_
                              (lambda (_%$%g140893140992%_) '#f))
                             (_%__kont159268159269%_
                              (lambda (_%$%g140894140970%_ _%$%g140895140972%_)
                                '#f))
                             (_%__kont159270159271%_
                              (lambda (_%$%g140902140929%_ _%$%g140903140931%_)
                                _%$%g140902140929%_)))
                         (let* ((_%$%g140889140985%_
                                 (lambda ()
                                   (if (gx#stx-pair? _%__stx159263159265%_)
                                       (let ((_%$%e140896140950%_
                                              (gx#syntax-e
                                               _%__stx159263159265%_)))
                                         (let ((_%$%tl140898140957%_
                                                (##cdr _%$%e140896140950%_))
                                               (_%$%hd140897140954%_
                                                (##car _%$%e140896140950%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl140898140957%_)
                                               (let ((_%$%e140899140960%_
                                                      (gx#syntax-e
                                                       _%$%tl140898140957%_)))
                                                 (let ((_%$%tl140901140967%_
                                                        (##cdr _%$%e140899140960%_))
                                                       (_%$%hd140900140964%_
                                                        (##car _%$%e140899140960%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl140901140967%_)
                                                       (_%__kont159268159269%_
                                                        _%$%hd140900140964%_
                                                        _%$%hd140897140954%_)
                                                       (_%__kont159270159271%_
                                                        _%$%tl140898140957%_
                                                        _%$%hd140897140954%_))))
                                               (_%__kont159270159271%_
                                                _%$%tl140898140957%_
                                                _%$%hd140897140954%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g140891140912%_)))))
                                (_%$%g140893140992%_ _%__stx159263159265%_))
                           (if (gx#identifier? _%$%g140893140992%_)
                               (_%__kont159266159267%_ _%$%g140893140992%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g140889140985%_))))))))
                  (_%contract-normalize134617%_
                   (lambda (_%contract140714%_)
                     (let* ((_%__stx159295159297%_ _%contract140714%_)
                            (_%$%g140719140749%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159295159297%_))))
                       (let ((_%__kont159298159299%_
                              (lambda (_%$%g140721140857%_)
                                (let ((__tmp163085
                                       (foldr (lambda (_%$%g140873140876%_
                                                       _%$%g140874140879%_)
                                                (cons _%$%g140873140876%_
                                                      _%$%g140874140879%_))
                                              '()
                                              _%$%g140721140857%_)))
                                  (declare (not safe))
                                  (_%contract-normalize134617%_ __tmp163085))))
                             (_%__kont159302159303%_
                              (lambda (_%$%g140737140787%_) '#f))
                             (_%__kont159304159305%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                                   _%contract140714%_)))))
                         (let* ((_%$%g140717140802%_
                                 (lambda ()
                                   (if (gx#stx-pair? _%__stx159295159297%_)
                                       (let ((_%$%e140738140767%_
                                              (gx#syntax-e
                                               _%__stx159295159297%_)))
                                         (let ((_%$%tl140740140774%_
                                                (##cdr _%$%e140738140767%_))
                                               (_%$%hd140739140771%_
                                                (##car _%$%e140738140767%_)))
                                           (if (gx#identifier?
                                                _%$%hd140739140771%_)
                                               (if (gx#free-identifier=?
                                                    |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163086_|
                                                    _%$%hd140739140771%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl140740140774%_)
                                                       (let ((_%$%e140741140777%_
                                                              (gx#syntax-e
                                                               _%$%tl140740140774%_)))
                                                         (let ((_%$%tl140743140784%_
                                                                (##cdr _%$%e140741140777%_))
                                                               (_%$%hd140742140781%_
                                                                (##car _%$%e140741140777%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl140743140784%_)
                                                               (_%__kont159302159303%_
                                                                _%$%hd140742140781%_)
                                                               (_%__kont159304159305%_))))
                                                       (_%__kont159304159305%_))
                                                   (_%__kont159304159305%_))
                                               (_%__kont159304159305%_))))
                                       (_%__kont159304159305%_))))
                                (_%__match159332159333%_
                                 (lambda (_%__splice159300159301%_
                                          _%$%target140722140809%_
                                          _%$%tl140724140812%_
                                          _%$%e140731140815%_
                                          _%$%hd140732140819%_
                                          _%$%tl140733140822%_
                                          _%$%e140734140825%_
                                          _%$%hd140735140829%_
                                          _%$%tl140736140832%_)
                                   (letrec ((_%$%loop140725140835%_
                                             (lambda (_%$%hd140723140839%_
                                                      _%$%pre140729140842%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd140723140839%_)
                                                   (let ((_%$%e140726140844%_
                                                          (gx#syntax-e
                                                           _%$%hd140723140839%_)))
                                                     (let ((_%$%lp-tl140728140851%_
                                                            (##cdr _%$%e140726140844%_))
                                                           (_%$%lp-hd140727140848%_
                                                            (##car _%$%e140726140844%_)))
                                                       (let ((__tmp163087
                                                              (cons _%$%lp-hd140727140848%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%pre140729140842%_)))
                 (declare (not safe))
                 (_%$%loop140725140835%_
                  _%$%lp-tl140728140851%_
                  __tmp163087))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%pre140730140854%_
                                                          (reverse _%$%pre140729140842%_)))
                                                     (_%__kont159298159299%_
                                                      _%$%pre140730140854%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop140725140835%_
                                        _%$%target140722140809%_
                                        '()))))))
                           (if (gx#stx-pair/null? _%__stx159295159297%_)
                               (if (fx>= (gx#stx-length _%__stx159295159297%_)
                                         '2)
                                   (let ((_%__splice159300159301%_
                                          (gx#syntax-split-splice->vector
                                           _%__stx159295159297%_
                                           '2)))
                                     (let ((_%$%tl140724140812%_
                                            (##vector-ref
                                             _%__splice159300159301%_
                                             '1))
                                           (_%$%target140722140809%_
                                            (##vector-ref
                                             _%__splice159300159301%_
                                             '0)))
                                       (if (gx#stx-pair? _%$%tl140724140812%_)
                                           (let ((_%$%e140731140815%_
                                                  (gx#syntax-e
                                                   _%$%tl140724140812%_)))
                                             (let ((_%$%tl140733140822%_
                                                    (##cdr _%$%e140731140815%_))
                                                   (_%$%hd140732140819%_
                                                    (##car _%$%e140731140815%_)))
                                               (if (gx#identifier?
                                                    _%$%hd140732140819%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163088_|
                                                        _%$%hd140732140819%_)
                                                       (if (gx#stx-pair?
                                                            _%$%tl140733140822%_)
                                                           (let ((_%$%e140734140825%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl140733140822%_)))
                     (let ((_%$%tl140736140832%_ (##cdr _%$%e140734140825%_))
                           (_%$%hd140735140829%_ (##car _%$%e140734140825%_)))
                       (if (gx#stx-null? _%$%tl140736140832%_)
                           (_%__match159332159333%_
                            _%__splice159300159301%_
                            _%$%target140722140809%_
                            _%$%tl140724140812%_
                            _%$%e140731140815%_
                            _%$%hd140732140819%_
                            _%$%tl140733140822%_
                            _%$%e140734140825%_
                            _%$%hd140735140829%_
                            _%$%tl140736140832%_)
                           (let ()
                             (declare (not safe))
                             (_%$%g140717140802%_)))))
                   (let () (declare (not safe)) (_%$%g140717140802%_)))
               (let () (declare (not safe)) (_%$%g140717140802%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g140717140802%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g140717140802%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g140717140802%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g140717140802%_))))))))
                  (_%slot-contract-type134618%_
                   (lambda (_%slot-spec140704%_)
                     (let ((_%$%contract140706140708%_
                            (let ()
                              (declare (not safe))
                              (_%slot-contract134616%_ _%slot-spec140704%_))))
                       (if _%$%contract140706140708%_
                           (let ((_%contract140711%_
                                  _%$%contract140706140708%_))
                             (declare (not safe))
                             (_%contract-type134619%_ _%contract140711%_))
                           '#f))))
                  (_%contract-type134619%_
                   (lambda (_%contract140512%_)
                     (let* ((_%__stx159353159355%_
                             (let ()
                               (declare (not safe))
                               (|gerbil/core/contract~TypeCast[1]#normalized-formal-contract|
                                _%contract140512%_)))
                            (_%$%g140517140549%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159353159355%_))))
                       (let ((_%__kont159356159357%_
                              (lambda (_%$%g140519140671%_
                                       _%$%g140520140673%_
                                       _%$%g140521140674%_)
                                _%$%g140520140673%_))
                             (_%__kont159358159359%_
                              (lambda (_%$%g140528140607%_
                                       _%$%g140529140609%_
                                       _%$%g140530140610%_
                                       _%$%g140531140611%_)
                                _%$%g140529140609%_))
                             (_%__kont159360159361%_ (lambda () '#f)))
                         (let* ((_%__match159402159403%_
                                 (lambda (_%$%e140532140567%_
                                          _%$%hd140533140571%_
                                          _%$%tl140534140574%_
                                          _%$%e140535140577%_
                                          _%$%hd140536140581%_
                                          _%$%tl140537140584%_
                                          _%$%e140538140587%_
                                          _%$%hd140539140591%_
                                          _%$%tl140540140594%_
                                          _%$%e140541140597%_
                                          _%$%hd140542140601%_
                                          _%$%tl140543140604%_)
                                   (let ((_%$%g140528140607%_
                                          _%$%tl140543140604%_)
                                         (_%$%g140529140609%_
                                          _%$%hd140542140601%_)
                                         (_%$%g140530140610%_
                                          _%$%hd140539140591%_)
                                         (_%$%g140531140611%_
                                          _%$%hd140536140581%_))
                                     (if (and (gx#identifier?
                                               _%$%g140530140610%_)
                                              (or (gx#free-identifier=?
                                                   _%$%g140530140610%_
                                                   (gx#datum->syntax '#f ':))
                                                  (gx#free-identifier=?
                                                   _%$%g140530140610%_
                                                   (gx#datum->syntax '#f ':?))
                                                  (gx#free-identifier=?
                                                   _%$%g140530140610%_
                                                   (gx#datum->syntax '#f ':-))
                                                  (gx#free-identifier=?
                                                   _%$%g140530140610%_
                                                   (gx#datum->syntax
                                                    '#f
                                                    '::-))))
                                         (_%__kont159358159359%_
                                          _%$%g140528140607%_
                                          _%$%g140529140609%_
                                          _%$%g140530140610%_
                                          _%$%g140531140611%_)
                                         (_%__kont159360159361%_)))))
                                (_%__match159380159381%_
                                 (lambda (_%$%e140532140567%_
                                          _%$%hd140533140571%_
                                          _%$%tl140534140574%_)
                                   (if (gx#identifier? _%$%hd140533140571%_)
                                       (if (gx#free-identifier=?
                                            |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163089_|
                                            _%$%hd140533140571%_)
                                           (if (gx#stx-pair?
                                                _%$%tl140534140574%_)
                                               (let ((_%$%e140535140577%_
                                                      (gx#syntax-e
                                                       _%$%tl140534140574%_)))
                                                 (let ((_%$%tl140537140584%_
                                                        (##cdr _%$%e140535140577%_))
                                                       (_%$%hd140536140581%_
                                                        (##car _%$%e140535140577%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl140537140584%_)
                                                       (let ((_%$%e140538140587%_
                                                              (gx#syntax-e
                                                               _%$%tl140537140584%_)))
                                                         (let ((_%$%tl140540140594%_
                                                                (##cdr _%$%e140538140587%_))
                                                               (_%$%hd140539140591%_
                                                                (##car _%$%e140538140587%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl140540140594%_)
                                                               (let ((_%$%e140541140597%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl140540140594%_)))
                         (let ((_%$%tl140543140604%_
                                (##cdr _%$%e140541140597%_))
                               (_%$%hd140542140601%_
                                (##car _%$%e140541140597%_)))
                           (_%__match159402159403%_
                            _%$%e140532140567%_
                            _%$%hd140533140571%_
                            _%$%tl140534140574%_
                            _%$%e140535140577%_
                            _%$%hd140536140581%_
                            _%$%tl140537140584%_
                            _%$%e140538140587%_
                            _%$%hd140539140591%_
                            _%$%tl140540140594%_
                            _%$%e140541140597%_
                            _%$%hd140542140601%_
                            _%$%tl140543140604%_)))
                       (_%__kont159360159361%_))))
               (_%__kont159360159361%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont159360159361%_))
                                           (_%__kont159360159361%_))
                                       (_%__kont159360159361%_))))
                                (_%__match159374159375%_
                                 (lambda (_%$%e140522140651%_
                                          _%$%hd140523140655%_
                                          _%$%tl140524140658%_
                                          _%$%e140525140661%_
                                          _%$%hd140526140665%_
                                          _%$%tl140527140668%_)
                                   (let ((_%$%g140519140671%_
                                          _%$%tl140527140668%_)
                                         (_%$%g140520140673%_
                                          _%$%hd140526140665%_)
                                         (_%$%g140521140674%_
                                          _%$%hd140523140655%_))
                                     (if (and (gx#identifier?
                                               _%$%g140521140674%_)
                                              (or (gx#free-identifier=?
                                                   _%$%g140521140674%_
                                                   (gx#datum->syntax '#f ':))
                                                  (gx#free-identifier=?
                                                   _%$%g140521140674%_
                                                   (gx#datum->syntax '#f ':?))
                                                  (gx#free-identifier=?
                                                   _%$%g140521140674%_
                                                   (gx#datum->syntax '#f ':-))
                                                  (gx#free-identifier=?
                                                   _%$%g140521140674%_
                                                   (gx#datum->syntax
                                                    '#f
                                                    '::-))))
                                         (_%__kont159356159357%_
                                          _%$%g140519140671%_
                                          _%$%g140520140673%_
                                          _%$%g140521140674%_)
                                         (_%__match159380159381%_
                                          _%$%e140522140651%_
                                          _%$%hd140523140655%_
                                          _%$%tl140524140658%_))))))
                           (if (gx#stx-pair? _%__stx159353159355%_)
                               (let ((_%$%e140522140651%_
                                      (gx#syntax-e _%__stx159353159355%_)))
                                 (let ((_%$%tl140524140658%_
                                        (##cdr _%$%e140522140651%_))
                                       (_%$%hd140523140655%_
                                        (##car _%$%e140522140651%_)))
                                   (if (gx#stx-pair? _%$%tl140524140658%_)
                                       (let ((_%$%e140525140661%_
                                              (gx#syntax-e
                                               _%$%tl140524140658%_)))
                                         (let ((_%$%tl140527140668%_
                                                (##cdr _%$%e140525140661%_))
                                               (_%$%hd140526140665%_
                                                (##car _%$%e140525140661%_)))
                                           (_%__match159374159375%_
                                            _%$%e140522140651%_
                                            _%$%hd140523140655%_
                                            _%$%tl140524140658%_
                                            _%$%e140525140661%_
                                            _%$%hd140526140665%_
                                            _%$%tl140527140668%_)))
                                       (_%__match159380159381%_
                                        _%$%e140522140651%_
                                        _%$%hd140523140655%_
                                        _%$%tl140524140658%_))))
                               (_%__kont159360159361%_)))))))
                  (_%contract-predicate134620%_
                   (lambda (_%contract140434%_)
                     (let* ((_%__stx159405159407%_ _%contract140434%_)
                            (_%$%g140438140453%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159405159407%_))))
                       (let ((_%__kont159408159409%_
                              (lambda (_%$%g140440140491%_ _%$%g140441140493%_)
                                _%$%g140441140493%_))
                             (_%__kont159410159411%_ (lambda () '#f)))
                         (if (gx#stx-pair? _%__stx159405159407%_)
                             (let ((_%$%e140442140471%_
                                    (gx#syntax-e _%__stx159405159407%_)))
                               (let ((_%$%tl140444140478%_
                                      (##cdr _%$%e140442140471%_))
                                     (_%$%hd140443140475%_
                                      (##car _%$%e140442140471%_)))
                                 (if (gx#identifier? _%$%hd140443140475%_)
                                     (if (gx#free-identifier=?
                                          |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163090_|
                                          _%$%hd140443140475%_)
                                         (if (gx#stx-pair?
                                              _%$%tl140444140478%_)
                                             (let ((_%$%e140445140481%_
                                                    (gx#syntax-e
                                                     _%$%tl140444140478%_)))
                                               (let ((_%$%tl140447140488%_
                                                      (##cdr _%$%e140445140481%_))
                                                     (_%$%hd140446140485%_
                                                      (##car _%$%e140445140481%_)))
                                                 (_%__kont159408159409%_
                                                  _%$%tl140447140488%_
                                                  _%$%hd140446140485%_)))
                                             (_%__kont159410159411%_))
                                         (_%__kont159410159411%_))
                                     (_%__kont159410159411%_))))
                             (_%__kont159410159411%_))))))
                  (_%slot-default134621%_
                   (lambda (_%slot-spec140264%_)
                     (let* ((_%__stx159431159433%_ _%slot-spec140264%_)
                            (_%$%g140269140301%_
                             (lambda ()
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx159431159433%_))))
                       (let ((_%__kont159434159435%_
                              (lambda (_%$%g140271140415%_ _%$%g140272140417%_)
                                _%$%g140271140415%_))
                             (_%__kont159436159437%_
                              (lambda (_%$%g140279140367%_ _%$%g140280140369%_)
                                _%$%g140279140367%_))
                             (_%__kont159440159441%_ (lambda () '#f)))
                         (let* ((_%__match159482159483%_
                                 (lambda (_%__splice159438159439%_
                                          _%$%target140281140319%_
                                          _%$%tl140283140322%_
                                          _%$%e140290140325%_
                                          _%$%hd140291140329%_
                                          _%$%tl140292140332%_
                                          _%$%e140293140335%_
                                          _%$%hd140294140339%_
                                          _%$%tl140295140342%_)
                                   (letrec ((_%$%loop140284140345%_
                                             (lambda (_%$%hd140282140349%_
                                                      _%$%id140288140352%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd140282140349%_)
                                                   (let ((_%$%e140285140354%_
                                                          (gx#syntax-e
                                                           _%$%hd140282140349%_)))
                                                     (let ((_%$%lp-tl140287140361%_
                                                            (##cdr _%$%e140285140354%_))
                                                           (_%$%lp-hd140286140358%_
                                                            (##car _%$%e140285140354%_)))
                                                       (let ((__tmp163091
                                                              (cons _%$%lp-hd140286140358%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%id140288140352%_)))
                 (declare (not safe))
                 (_%$%loop140284140345%_
                  _%$%lp-tl140287140361%_
                  __tmp163091))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%id140289140364%_
                                                          (reverse _%$%id140288140352%_)))
                                                     (_%__kont159436159437%_
                                                      _%$%hd140294140339%_
                                                      _%$%id140289140364%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop140284140345%_
                                        _%$%target140281140319%_
                                        '())))))
                                (_%$%g140267140388%_
                                 (lambda ()
                                   (if (gx#stx-pair/null?
                                        _%__stx159431159433%_)
                                       (if (fx>= (gx#stx-length
                                                  _%__stx159431159433%_)
                                                 '2)
                                           (let ((_%__splice159438159439%_
                                                  (gx#syntax-split-splice->vector
                                                   _%__stx159431159433%_
                                                   '2)))
                                             (let ((_%$%tl140283140322%_
                                                    (##vector-ref
                                                     _%__splice159438159439%_
                                                     '1))
                                                   (_%$%target140281140319%_
                                                    (##vector-ref
                                                     _%__splice159438159439%_
                                                     '0)))
                                               (if (gx#stx-pair?
                                                    _%$%tl140283140322%_)
                                                   (let ((_%$%e140290140325%_
                                                          (gx#syntax-e
                                                           _%$%tl140283140322%_)))
                                                     (let ((_%$%tl140292140332%_
                                                            (##cdr _%$%e140290140325%_))
                                                           (_%$%hd140291140329%_
                                                            (##car _%$%e140290140325%_)))
                                                       (if (gx#identifier?
                                                            _%$%hd140291140329%_)
                                                           (if (gx#free-identifier=?
                                                                |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163092_|
                                                                _%$%hd140291140329%_)
                                                               (if (gx#stx-pair?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%tl140292140332%_)
                           (let ((_%$%e140293140335%_
                                  (gx#syntax-e _%$%tl140292140332%_)))
                             (let ((_%$%tl140295140342%_
                                    (##cdr _%$%e140293140335%_))
                                   (_%$%hd140294140339%_
                                    (##car _%$%e140293140335%_)))
                               (if (gx#stx-null? _%$%tl140295140342%_)
                                   (_%__match159482159483%_
                                    _%__splice159438159439%_
                                    _%$%target140281140319%_
                                    _%$%tl140283140322%_
                                    _%$%e140290140325%_
                                    _%$%hd140291140329%_
                                    _%$%tl140292140332%_
                                    _%$%e140293140335%_
                                    _%$%hd140294140339%_
                                    _%$%tl140295140342%_)
                                   (_%__kont159440159441%_))))
                           (_%__kont159440159441%_))
                       (_%__kont159440159441%_))
                   (_%__kont159440159441%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont159440159441%_))))
                                           (_%__kont159440159441%_))
                                       (_%__kont159440159441%_)))))
                           (if (gx#stx-pair? _%__stx159431159433%_)
                               (let ((_%$%e140273140395%_
                                      (gx#syntax-e _%__stx159431159433%_)))
                                 (let ((_%$%tl140275140402%_
                                        (##cdr _%$%e140273140395%_))
                                       (_%$%hd140274140399%_
                                        (##car _%$%e140273140395%_)))
                                   (if (gx#stx-pair? _%$%tl140275140402%_)
                                       (let ((_%$%e140276140405%_
                                              (gx#syntax-e
                                               _%$%tl140275140402%_)))
                                         (let ((_%$%tl140278140412%_
                                                (##cdr _%$%e140276140405%_))
                                               (_%$%hd140277140409%_
                                                (##car _%$%e140276140405%_)))
                                           (if (gx#stx-null?
                                                _%$%tl140278140412%_)
                                               (_%__kont159434159435%_
                                                _%$%hd140277140409%_
                                                _%$%hd140274140399%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g140267140388%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g140267140388%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g140267140388%_))))))))
                  (_%check-slot-declarations!134622%_
                   (lambda (_%slot140028%_
                            _%a140030%_
                            _%ac140031%_
                            _%b140032%_
                            _%bc140033%_)
                     (letrec ((_%sigil140035%_
                               (lambda (_%contract140071%_)
                                 (if _%contract140071%_
                                     (let* ((_%__stx159485159487%_
                                             _%contract140071%_)
                                            (_%$%g140076140111%_
                                             (lambda ()
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx159485159487%_))))
                                       (let ((_%__kont159488159489%_
                                              (lambda (_%$%g140078140241%_
                                                       _%$%g140079140243%_)
                                                _%$%g140078140241%_))
                                             (_%__kont159490159491%_
                                              (lambda (_%$%g140092140181%_)
                                                '#f))
                                             (_%__kont159492159493%_
                                              (lambda (_%$%g140099140138%_)
                                                _%$%g140099140138%_)))
                                         (let* ((_%__match159548159549%_
                                                 (lambda (_%$%e140100140118%_
                                                          _%$%hd140101140122%_
                                                          _%$%tl140102140125%_)
                                                   (if (gx#stx-pair?
                                                        _%$%tl140102140125%_)
                                                       (let ((_%$%e140103140128%_
                                                              (gx#syntax-e
                                                               _%$%tl140102140125%_)))
                                                         (let ((_%$%tl140105140135%_
                                                                (##cdr _%$%e140103140128%_))
                                                               (_%$%hd140104140132%_
                                                                (##car _%$%e140103140128%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl140105140135%_)
                                                               (_%__kont159492159493%_
                                                                _%$%hd140101140122%_)
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%$%g140076140111%_)))))
               (let () (declare (not safe)) (_%$%g140076140111%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match159540159541%_
                                                 (lambda (_%$%e140093140161%_
                                                          _%$%hd140094140165%_
                                                          _%$%tl140095140168%_
                                                          _%$%e140096140171%_
                                                          _%$%hd140097140175%_
                                                          _%$%tl140098140178%_)
                                                   (if (gx#stx-null?
                                                        _%$%tl140098140178%_)
                                                       (_%__kont159490159491%_
                                                        _%$%hd140097140175%_)
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%$%g140076140111%_))))))
                                           (if (gx#stx-pair?
                                                _%__stx159485159487%_)
                                               (let ((_%$%e140080140201%_
                                                      (gx#syntax-e
                                                       _%__stx159485159487%_)))
                                                 (let ((_%$%tl140082140208%_
                                                        (##cdr _%$%e140080140201%_))
                                                       (_%$%hd140081140205%_
                                                        (##car _%$%e140080140201%_)))
                                                   (if (gx#identifier?
                                                        _%$%hd140081140205%_)
                                                       (if (gx#free-identifier=?
                                                            |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163093_|
                                                            _%$%hd140081140205%_)
                                                           (if (gx#stx-pair?
                                                                _%$%tl140082140208%_)
                                                               (let ((_%$%e140083140211%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl140082140208%_)))
                         (let ((_%$%tl140085140218%_
                                (##cdr _%$%e140083140211%_))
                               (_%$%hd140084140215%_
                                (##car _%$%e140083140211%_)))
                           (if (gx#stx-pair? _%$%tl140085140218%_)
                               (let ((_%$%e140086140221%_
                                      (gx#syntax-e _%$%tl140085140218%_)))
                                 (let ((_%$%tl140088140228%_
                                        (##cdr _%$%e140086140221%_))
                                       (_%$%hd140087140225%_
                                        (##car _%$%e140086140221%_)))
                                   (if (gx#stx-pair? _%$%tl140088140228%_)
                                       (let ((_%$%e140089140231%_
                                              (gx#syntax-e
                                               _%$%tl140088140228%_)))
                                         (let ((_%$%tl140091140238%_
                                                (##cdr _%$%e140089140231%_))
                                               (_%$%hd140090140235%_
                                                (##car _%$%e140089140231%_)))
                                           (if (gx#stx-null?
                                                _%$%tl140091140238%_)
                                               (_%__kont159488159489%_
                                                _%$%hd140087140225%_
                                                _%$%hd140084140215%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g140076140111%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g140076140111%_)))))
                               (_%__match159540159541%_
                                _%$%e140080140201%_
                                _%$%hd140081140205%_
                                _%$%tl140082140208%_
                                _%$%e140083140211%_
                                _%$%hd140084140215%_
                                _%$%tl140085140218%_))))
                       (let () (declare (not safe)) (_%$%g140076140111%_)))
                   (_%__match159548159549%_
                    _%$%e140080140201%_
                    _%$%hd140081140205%_
                    _%$%tl140082140208%_))
               (_%__match159548159549%_
                _%$%e140080140201%_
                _%$%hd140081140205%_
                _%$%tl140082140208%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g140076140111%_))))))
                                     '#f)))
                              (_%same-id?140037%_
                               (lambda (_%a140067%_ _%b140069%_)
                                 (if _%a140067%_
                                     (if (gx#identifier? _%a140067%_)
                                         (if (gx#identifier? _%b140069%_)
                                             (gx#free-identifier=?
                                              _%a140067%_
                                              _%b140069%_)
                                             '#f)
                                         '#f)
                                     (not _%b140069%_)))))
                       (let ((_%a-mode140039%_
                              (let ()
                                (declare (not safe))
                                (_%sigil140035%_ _%ac140031%_)))
                             (_%b-mode140041%_
                              (let ()
                                (declare (not safe))
                                (_%sigil140035%_ _%bc140033%_))))
                         (if (and (let ()
                                    (declare (not safe))
                                    (_%same-id?140037%_
                                     _%a-mode140039%_
                                     _%b-mode140041%_))
                                  (let ((__tmp163095
                                         (and _%ac140031%_
                                              (let ()
                                                (declare (not safe))
                                                (_%contract-predicate134620%_
                                                 _%ac140031%_))))
                                        (__tmp163094
                                         (and _%bc140033%_
                                              (let ()
                                                (declare (not safe))
                                                (_%contract-predicate134620%_
                                                 _%bc140033%_)))))
                                    (declare (not safe))
                                    (_%same-id?140037%_
                                     __tmp163095
                                     __tmp163094))
                                  (let ((__tmp163097
                                         (or _%a140030%_
                                             (gx#datum->syntax '#f ':t)))
                                        (__tmp163096
                                         (or _%b140032%_
                                             (gx#datum->syntax '#f ':t))))
                                    (declare (not safe))
                                    (|gerbil/core/contract~Interface[1]#contract-type-subtype?|
                                     __tmp163097
                                     __tmp163096))
                                  (let ((__tmp163099
                                         (or _%b140032%_
                                             (gx#datum->syntax '#f ':t)))
                                        (__tmp163098
                                         (or _%a140030%_
                                             (gx#datum->syntax '#f ':t))))
                                    (declare (not safe))
                                    (|gerbil/core/contract~Interface[1]#contract-type-subtype?|
                                     __tmp163099
                                     __tmp163098)))
                             '#!void
                             (gx#raise-syntax-error
                              '#f
                              '"Writable slot must keep its inherited type and contract"
                              _%stx134608%_
                              _%slot140028%_
                              (let ((_%$e140059%_ _%ac140031%_))
                                (if _%$e140059%_ _%$e140059%_ _%a140030%_))
                              (let ((_%$e140063%_ _%bc140033%_))
                                (if _%$e140063%_
                                    _%$e140063%_
                                    _%b140032%_))))))))
                  (_%collect-slots134623%_
                   (lambda (_%id139858%_ _%slots139860%_ _%super139861%_)
                     (letrec* ((_%types139863%_ (make-hash-table-eq 'seed: '0))
                               (_%contracts139865%_
                                (make-hash-table-eq 'seed: '0))
                               (_%inherited139866%_ '())
                               (_%guards139867%_ '())
                               (_%record!139868%_
                                (lambda (_%slot140019%_
                                         _%type140021%_
                                         _%contract140022%_)
                                  (if (hash-key?
                                       _%types139863%_
                                       _%slot140019%_)
                                      (let ((__tmp163101
                                             (hash-get
                                              _%types139863%_
                                              _%slot140019%_))
                                            (__tmp163100
                                             (hash-get
                                              _%contracts139865%_
                                              _%slot140019%_)))
                                        (declare (not safe))
                                        (_%check-slot-declarations!134622%_
                                         _%slot140019%_
                                         __tmp163101
                                         __tmp163100
                                         _%type140021%_
                                         _%contract140022%_))
                                      (let ()
                                        (hash-put!
                                         _%types139863%_
                                         _%slot140019%_
                                         _%type140021%_)
                                        (if _%contract140022%_
                                            (hash-put!
                                             _%contracts139865%_
                                             _%slot140019%_
                                             _%contract140022%_)
                                            '#!void)))))
                               (_%visit139869%_
                                (lambda (_%super140006%_)
                                  (let ((_%klass140009%_
                                         (let ()
                                           (declare (not safe))
                                           (|gerbil/core/contract~TypeReference[1]#resolve-type__%|
                                            _%stx134608%_
                                            _%super140006%_))))
                                    (for-each
                                     (lambda (_%slot140012%_)
                                       (if (hash-key?
                                            _%types139863%_
                                            _%slot140012%_)
                                           '#!void
                                           (set! _%inherited139866%_
                                                 (cons _%slot140012%_
                                                       _%inherited139866%_)))
                                       (let ((__tmp163103
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#!class-slot-type|
                                                 _%klass140009%_
                                                 _%slot140012%_)))
                                             (__tmp163102
                                              (let ()
                                                (declare (not safe))
                                                (|gerbil/core/contract~Using[1]#!class-slot-contract|
                                                 _%klass140009%_
                                                 _%slot140012%_))))
                                         (declare (not safe))
                                         (_%record!139868%_
                                          _%slot140012%_
                                          __tmp163103
                                          __tmp163102)))
                                     (let ((_%$e140015%_
                                            (let ((__obj160707
                                                   _%klass140009%_))
                                              (if (##structure-direct-instance-of?
                                                   __obj160707
                                                   'gerbil/core#class-type-info::t)
                                                  (##unchecked-structure-ref
                                                   __obj160707
                                                   '9
                                                   '#f
                                                   '#f)
                                                  (class-slot-ref
                                                   gerbil/core/mop~MOP-2#class-type-info::t
                                                   __obj160707
                                                   'ordered-slots)))))
                                       (if _%$e140015%_
                                           _%$e140015%_
                                           (let ((__tmp163105
                                                  (let ((__obj160708
                                                         _%klass140009%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj160708
                                                         'gerbil/core#class-type-info::t)
                                                        (##unchecked-structure-ref
                                                         __obj160708
                                                         '7
                                                         '#f
                                                         '#f)
                                                        (class-slot-ref
                                                         gerbil/core/mop~MOP-2#class-type-info::t
                                                         __obj160708
                                                         'slots))))
                                                 (__tmp163104
                                                  (let ((__obj160709
                                                         _%klass140009%_))
                                                    (if (##structure-direct-instance-of?
                                                         __obj160709
                                                         'gerbil/core#class-type-info::t)
                                                        (##unchecked-structure-ref
                                                         __obj160709
                                                         '6
                                                         '#f
                                                         '#f)
                                                        (class-slot-ref
                                                         gerbil/core/mop~MOP-2#class-type-info::t
                                                         __obj160709
                                                         'super)))))
                                             (declare (not safe))
                                             (_%order-slots134627%_
                                              __tmp163105
                                              __tmp163104))))))))
                               (_%name-predicate139870%_
                                (lambda (_%slot139894%_ _%contract139896%_)
                                  (let* ((_%__stx159559159561%_
                                          _%contract139896%_)
                                         (_%$%g139899139914%_
                                          (lambda ()
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%__stx159559159561%_))))
                                    (let ((_%__kont159562159563%_
                                           (lambda (_%$%g139901139952%_
                                                    _%$%g139902139954%_)
                                             (let* ((_%$%g139971139979%_
                                                     (lambda (_%$%g139972139975%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g139972139975%_)))
                                                    (_%$%g139970139998%_
                                                     (lambda (_%$%g139972139983%_)
                                                       (let ()
                                                         (set! _%guards139867%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    'defrule)
                                   (cons (cons _%$%g139972139983%_
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'value)
                                                     '()))
                                         (cons (cons _%$%g139902139954%_
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'value)
                                                           '()))
                                               '())))
                             _%guards139867%_))
                 (cons (gx#datum->syntax '#f ':~)
                       (cons _%$%g139972139983%_ _%$%g139901139952%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (__tmp163106
                                                     (gx#stx-identifier
                                                      (gx#datum->syntax
                                                       '#f
                                                       'defclass/c)
                                                      '"@slot-"
                                                      _%id139858%_
                                                      '"-"
                                                      _%slot139894%_)))
                                               (declare (not safe))
                                               (_%$%g139970139998%_
                                                __tmp163106))))
                                          (_%__kont159564159565%_
                                           (lambda () _%contract139896%_)))
                                      (let ((_%__match159582159583%_
                                             (lambda (_%$%e139903139932%_
                                                      _%$%hd139904139936%_
                                                      _%$%tl139905139939%_
                                                      _%$%e139906139942%_
                                                      _%$%hd139907139946%_
                                                      _%$%tl139908139949%_)
                                               (let ((_%$%g139901139952%_
                                                      _%$%tl139908139949%_)
                                                     (_%$%g139902139954%_
                                                      _%$%hd139907139946%_))
                                                 (if (gx#identifier?
                                                      _%$%g139902139954%_)
                                                     (_%__kont159564159565%_)
                                                     (_%__kont159562159563%_
                                                      _%$%g139901139952%_
                                                      _%$%g139902139954%_))))))
                                        (if (gx#stx-pair?
                                             _%__stx159559159561%_)
                                            (let ((_%$%e139903139932%_
                                                   (gx#syntax-e
                                                    _%__stx159559159561%_)))
                                              (let ((_%$%tl139905139939%_
                                                     (##cdr _%$%e139903139932%_))
                                                    (_%$%hd139904139936%_
                                                     (##car _%$%e139903139932%_)))
                                                (if (gx#identifier?
                                                     _%$%hd139904139936%_)
                                                    (if (gx#free-identifier=?
                                                         |gerbil/core/contract~TypedDefinitions~TypedMOP[1]#_g163107_|
                                                         _%$%hd139904139936%_)
                                                        (if (gx#stx-pair?
                                                             _%$%tl139905139939%_)
                                                            (let ((_%$%e139906139942%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl139905139939%_)))
                      (let ((_%$%tl139908139949%_ (##cdr _%$%e139906139942%_))
                            (_%$%hd139907139946%_ (##car _%$%e139906139942%_)))
                        (_%__match159582159583%_
                         _%$%e139903139932%_
                         _%$%hd139904139936%_
                         _%$%tl139905139939%_
                         _%$%e139906139942%_
                         _%$%hd139907139946%_
                         _%$%tl139908139949%_)))
                    (_%__kont159564159565%_))
                (_%__kont159564159565%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont159564159565%_))))
                                            (_%__kont159564159565%_))))))))
                       (for-each _%visit139869%_ _%super139861%_)
                       (for-each
                        (lambda (_%spec139872%_)
                          (let* ((_%slot139875%_
                                  (let ()
                                    (declare (not safe))
                                    (_%slot-name134615%_ _%spec139872%_)))
                                 (_%type139878%_
                                  (let ()
                                    (declare (not safe))
                                    (_%slot-contract-type134618%_
                                     _%spec139872%_)))
                                 (_%contract139881%_
                                  (if (let ()
                                        (declare (not safe))
                                        (_%slot-contract134616%_
                                         _%spec139872%_))
                                      (let ((__tmp163108
                                             (let ()
                                               (declare (not safe))
                                               (_%slot-contract134616%_
                                                _%spec139872%_))))
                                        (declare (not safe))
                                        (_%contract-normalize134617%_
                                         __tmp163108))
                                      '#f)))
                            (if (or _%type139878%_
                                    _%contract139881%_
                                    (not (hash-key?
                                          _%types139863%_
                                          _%slot139875%_)))
                                (let ((__tmp163109
                                       (if _%contract139881%_
                                           (let ()
                                             (declare (not safe))
                                             (_%name-predicate139870%_
                                              _%slot139875%_
                                              _%contract139881%_))
                                           '#f)))
                                  (declare (not safe))
                                  (_%record!139868%_
                                   _%slot139875%_
                                   _%type139878%_
                                   __tmp163109))
                                '#!void)))
                        _%slots139860%_)
                       (values (reverse! _%inherited139866%_)
                               _%types139863%_
                               _%contracts139865%_
                               (reverse! _%guards139867%_)))))
                  (_%get-slot-table134624%_
                   (lambda (_%slots139801%_
                            _%mixin-slots139803%_
                            _%super139804%_
                            _%contract-e139805%_
                            _%getf139806%_
                            _%mixf139807%_)
                     (letrec* ((_%tab139809%_ (make-hash-table-eq 'seed: '0)))
                       (for-each
                        (lambda (_%slot139812%_)
                          (for-each
                           (lambda (_%super-type139815%_)
                             (let* ((_%klass139818%_
                                     (gx#syntax-local-value
                                      _%super-type139815%_))
                                    (_%$e139821%_
                                     (hash-get _%tab139809%_ _%slot139812%_)))
                               (if _%$e139821%_
                                   (let ((_%$e139828%_
                                          (_%getf139806%_
                                           _%klass139818%_
                                           _%slot139812%_)))
                                     (if _%$e139828%_
                                         (hash-put!
                                          _%tab139809%_
                                          _%slot139812%_
                                          (_%mixf139807%_
                                           _%slot139812%_
                                           _%$e139821%_
                                           _%$e139828%_))
                                         '#!void))
                                   (let ((_%$e139835%_
                                          (_%getf139806%_
                                           _%klass139818%_
                                           _%slot139812%_)))
                                     (if _%$e139835%_
                                         (hash-put!
                                          _%tab139809%_
                                          _%slot139812%_
                                          _%$e139835%_)
                                         '#!void)))))
                           _%super139804%_))
                        _%mixin-slots139803%_)
                       (for-each
                        (lambda (_%slot-spec139842%_)
                          (let ((_%slot139845%_
                                 (let ()
                                   (declare (not safe))
                                   (_%slot-name134615%_ _%slot-spec139842%_)))
                                (_%a139847%_
                                 (_%contract-e139805%_ _%slot-spec139842%_)))
                            (if _%a139847%_
                                (let ((_%$e139849%_
                                       (hash-get
                                        _%tab139809%_
                                        _%slot139845%_)))
                                  (if _%$e139849%_
                                      (hash-put!
                                       _%tab139809%_
                                       _%slot139845%_
                                       (_%mixf139807%_
                                        _%slot139845%_
                                        _%a139847%_
                                        _%$e139849%_))
                                      (hash-put!
                                       _%tab139809%_
                                       _%slot139845%_
                                       _%a139847%_)))
                                '#!void)))
                        _%slots139801%_)
                       _%tab139809%_)))
                  (_%get-slot-defaults134625%_
                   (lambda (_%slots139791%_
                            _%mixin-slots139793%_
                            _%super139794%_)
                     (let ((__tmp163110
                            (lambda (_%slot139796%_ _%a139798%_ _%b139799%_)
                              _%a139798%_)))
                       (declare (not safe))
                       (_%get-slot-table134624%_
                        _%slots139791%_
                        _%mixin-slots139793%_
                        _%super139794%_
                        _%slot-default134621%_
                        |gerbil/core/contract~Using[1]#!class-slot-default|
                        __tmp163110))))
                  (_%syntax-local-value/context134626%_
                   (lambda (_%id139785%_)
                     (gx#syntax-local-value
                      _%id139785%_
                      (lambda (_%id139788%_)
                        (gx#raise-syntax-error
                         '#f
                         '"not a class meta type binding"
                         _%stx134608%_
                         _%id139788%_)))))
                  (_%order-slots134627%_
                   (lambda (_%slots139764%_ _%super139766%_)
                     (let ((_g163111_
                            (c4-linearize
                             '()
                             _%super139766%_
                             'get-precedence-list:
                             (lambda (_%id139768%_)
                               (cons _%id139768%_
                                     (let ((__tmp163113
                                            (let ()
                                              (declare (not safe))
                                              (_%syntax-local-value/context134626%_
                                               _%id139768%_))))
                                       (declare (not safe))
                                       (gerbil/core/contract~ClassMeta#!class-precedence-list
                                        __tmp163113))))
                             'struct:
                             (lambda (_%id139771%_)
                               (let ((__obj160710
                                      (let ()
                                        (declare (not safe))
                                        (_%syntax-local-value/context134626%_
                                         _%id139771%_))))
                                 (if (##structure-direct-instance-of?
                                      __obj160710
                                      'gerbil/core#class-type-info::t)
                                     (##unchecked-structure-ref
                                      __obj160710
                                      '10
                                      '#f
                                      '#f)
                                     (class-slot-ref
                                      gerbil/core/mop~MOP-2#class-type-info::t
                                      __obj160710
                                      'struct?))))
                             'eq:
                             gx#free-identifier=?
                             'get-name:
                             gx#stx-e)))
                       (begin
                         (let ((_g163112_
                                (if (##values? _g163111_)
                                    (##values-length _g163111_)
                                    1)))
                           (if (not (##fx= _g163112_ 2))
                               (error "Context expects 2 values" _g163112_)))
                         (let ((_%precedence139774%_
                                (##values-ref _g163111_ 0))
                               (_%base-struct139776%_
                                (##values-ref _g163111_ 1)))
                           (c4-compute-class-slots
                            _%precedence139774%_
                            _%slots139764%_
                            (lambda (_%id139778%_)
                              (let ((__obj160711
                                     (let ()
                                       (declare (not safe))
                                       (_%syntax-local-value/context134626%_
                                        _%id139778%_))))
                                (if (##structure-direct-instance-of?
                                     __obj160711
                                     'gerbil/core#class-type-info::t)
                                    (##unchecked-structure-ref
                                     __obj160711
                                     '7
                                     '#f
                                     '#f)
                                    (class-slot-ref
                                     gerbil/core/mop~MOP-2#class-type-info::t
                                     __obj160711
                                     'slots))))
                            (lambda (_%layout139781%_ _%offsets139783%_)
                              (cdr _%layout139781%_))))))))
                  (_%wrap134628%_
                   (lambda (_%e-stx139761%_)
                     (gx#stx-wrap-source
                      _%e-stx139761%_
                      (gx#stx-source _%stx134608%_))))
                  (_%generate-defclass134629%_
                   (lambda (_%id134779%_
                            _%declared-supers134781%_
                            _%slots134782%_
                            _%body134783%_)
                     (letrec ((_%make-id134785%_
                               (lambda _%args139758%_
                                 (apply gx#stx-identifier
                                        _%id134779%_
                                        _%args139758%_))))
                       (gx#check-duplicate-identifiers
                        (map _%slot-name134615%_ _%slots134782%_)
                        _%stx134608%_)
                       (let ()
                         (declare (not safe))
                         (|gerbil/core/contract~Interface[1]#check-signature-spec!__%|
                          '#f
                          absent-value
                          '#f
                          _%stx134608%_
                          _%slots134782%_))
                       (let ()
                         (declare (not safe))
                         (_%check-typedef-body!134614%_ _%body134783%_))
                       (let* ((_%super-ref134867%_
                               (let* ((_%__stx159585159587%_ _%mode134611%_)
                                      (_%$%g134789134804%_
                                       (lambda ()
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx159585159587%_))))
                                 (let ((_%__kont159588159589%_
                                        (lambda (_%$%g134791134846%_)
                                          (cons _%$%g134791134846%_ '())))
                                       (_%__kont159590159591%_
                                        (lambda () _%declared-supers134781%_)))
                                   (if (gx#stx-pair? _%__stx159585159587%_)
                                       (let ((_%$%e134792134822%_
                                              (gx#syntax-e
                                               _%__stx159585159587%_)))
                                         (let ((_%$%tl134794134829%_
                                                (##cdr _%$%e134792134822%_))
                                               (_%$%hd134793134826%_
                                                (##car _%$%e134792134822%_)))
                                           (if (gx#stx-datum?
                                                _%$%hd134793134826%_)
                                               (let ((_%$%e134795134832%_
                                                      (gx#stx-e
                                                       _%$%hd134793134826%_)))
                                                 (if (equal? _%$%e134795134832%_
                                                             'instance:)
                                                     (if (gx#stx-pair?
                                                          _%$%tl134794134829%_)
                                                         (let ((_%$%e134796134836%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl134794134829%_)))
                   (let ((_%$%tl134798134843%_ (##cdr _%$%e134796134836%_))
                         (_%$%hd134797134840%_ (##car _%$%e134796134836%_)))
                     (if (gx#stx-null? _%$%tl134798134843%_)
                         (_%__kont159588159589%_ _%$%hd134797134840%_)
                         (_%__kont159590159591%_))))
                 (_%__kont159590159591%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont159590159591%_)))
                                               (_%__kont159590159591%_))))
                                       (_%__kont159590159591%_)))))
                              (_g163114_
                               (let ()
                                 (declare (not safe))
                                 (_%collect-slots134623%_
                                  _%id134779%_
                                  _%slots134782%_
                                  _%declared-supers134781%_))))
                         (begin
                           #!void
                           (let ((_%mixin-slots134870%_
                                  (##values-ref _g163114_ 0))
                                 (_%slot-type-table134872%_
                                  (##values-ref _g163114_ 1))
                                 (_%slot-contract-table134873%_
                                  (##values-ref _g163114_ 2))
                                 (_%guards134874%_ (##values-ref _g163114_ 3)))
                             (let* ((_%slot-default-table134876%_
                                     (let ()
                                       (declare (not safe))
                                       (_%get-slot-defaults134625%_
                                        _%slots134782%_
                                        _%mixin-slots134870%_
                                        _%declared-supers134781%_)))
                                    (_%ordered-slots134879%_
                                     (let ((__tmp163115
                                            (map _%slot-name134615%_
                                                 _%slots134782%_)))
                                       (declare (not safe))
                                       (_%order-slots134627%_
                                        __tmp163115
                                        _%super-ref134867%_)))
                                    (_%slots134884%_
                                     (map _%slot-name134615%_ _%slots134782%_))
                                    (_%mixin-slots134890%_
                                     (filter (lambda (_%slot134887%_)
                                               (not (memq _%slot134887%_
                                                          _%slots134884%_)))
                                             _%mixin-slots134870%_))
                                    (_%name134893%_
                                     (symbol->string (gx#stx-e _%id134779%_)))
                                    (_%super134896%_
                                     (map gx#syntax-local-value
                                          _%super-ref134867%_))
                                    (_%struct?134899%_
                                     (gx#stx-e
                                      (gx#stx-getq 'struct: _%body134783%_)))
                                    (_%$%g134902134910%_
                                     (lambda (_%$%g134903134906%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g134903134906%_)))
                                    (_%$%g134901139754%_
                                     (lambda (_%$%g134903134914%_)
                                       (let* ((_%$%g134938134946%_
                                               (lambda (_%$%g134939134942%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g134939134942%_)))
                                              (_%$%g134937139750%_
                                               (lambda (_%$%g134939134950%_)
                                                 (let* ((_%$%g134966134974%_
                                                         (lambda (_%$%g134967134970%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g134967134970%_)))
                                                        (_%$%g134965139746%_
                                                         (lambda (_%$%g134967134978%_)
                                                           (let* ((_%$%g134994135002%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g134995134998%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g134995134998%_)))
                          (_%$%g134993139742%_
                           (lambda (_%$%g134995135006%_)
                             (let* ((_%$%g135022135030%_
                                     (lambda (_%$%g135023135026%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g135023135026%_)))
                                    (_%$%g135021139738%_
                                     (lambda (_%$%g135023135034%_)
                                       (let* ((_%$%g135050135067%_
                                               (lambda (_%$%g135051135063%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135051135063%_)))
                                              (_%$%g135049139734%_
                                               (lambda (_%$%g135051135071%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135051135071%_)
                                                     (let ((_g163116_
                                                            (gx#syntax-split-splice
                                                             _%$%g135051135071%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163117_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163116_)
                            (##values-length _g163116_)
                            1)))
                   (if (not (##fx= _g163117_ 2))
                       (error "Context expects 2 values" _g163117_)))
                 (let ((_%$%target135053135074%_ (##values-ref _g163116_ 0))
                       (_%$%tl135055135077%_ (##values-ref _g163116_ 1)))
                   (if (gx#stx-null? _%$%tl135055135077%_)
                       (letrec ((_%$%loop135056135080%_
                                 (lambda (_%$%hd135054135084%_
                                          _%$%slot135060135087%_)
                                   (if (gx#stx-pair? _%$%hd135054135084%_)
                                       (let ((_%$%e135057135089%_
                                              (gx#syntax-e
                                               _%$%hd135054135084%_)))
                                         (let ((_%$%lp-hd135058135093%_
                                                (##car _%$%e135057135089%_))
                                               (_%$%lp-tl135059135096%_
                                                (##cdr _%$%e135057135089%_)))
                                           (let ((__tmp163118
                                                  (cons _%$%lp-hd135058135093%_
                                                        _%$%slot135060135087%_)))
                                             (declare (not safe))
                                             (_%$%loop135056135080%_
                                              _%$%lp-tl135059135096%_
                                              __tmp163118))))
                                       (let* ((_%$%slot135061135099%_
                                               (reverse _%$%slot135060135087%_))
                                              (_%$%g135119135136%_
                                               (lambda (_%$%g135120135132%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135120135132%_)))
                                              (_%$%g135118139730%_
                                               (lambda (_%$%g135120135140%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135120135140%_)
                                                     (let ((_g163119_
                                                            (gx#syntax-split-splice
                                                             _%$%g135120135140%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163120_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163119_)
                            (##values-length _g163119_)
                            1)))
                   (if (not (##fx= _g163120_ 2))
                       (error "Context expects 2 values" _g163120_)))
                 (let ((_%$%target135122135143%_ (##values-ref _g163119_ 0))
                       (_%$%tl135124135146%_ (##values-ref _g163119_ 1)))
                   (if (gx#stx-null? _%$%tl135124135146%_)
                       (letrec ((_%$%loop135125135149%_
                                 (lambda (_%$%hd135123135153%_
                                          _%$%ordered-slot135129135156%_)
                                   (if (gx#stx-pair? _%$%hd135123135153%_)
                                       (let ((_%$%e135126135158%_
                                              (gx#syntax-e
                                               _%$%hd135123135153%_)))
                                         (let ((_%$%lp-hd135127135162%_
                                                (##car _%$%e135126135158%_))
                                               (_%$%lp-tl135128135165%_
                                                (##cdr _%$%e135126135158%_)))
                                           (let ((__tmp163121
                                                  (cons _%$%lp-hd135127135162%_
                                                        _%$%ordered-slot135129135156%_)))
                                             (declare (not safe))
                                             (_%$%loop135125135149%_
                                              _%$%lp-tl135128135165%_
                                              __tmp163121))))
                                       (let* ((_%$%ordered-slot135130135168%_
                                               (reverse _%$%ordered-slot135129135156%_))
                                              (_%$%g135188135205%_
                                               (lambda (_%$%g135189135201%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135189135201%_)))
                                              (_%$%g135187139721%_
                                               (lambda (_%$%g135189135209%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135189135209%_)
                                                     (let ((_g163122_
                                                            (gx#syntax-split-splice
                                                             _%$%g135189135209%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163123_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163122_)
                            (##values-length _g163122_)
                            1)))
                   (if (not (##fx= _g163123_ 2))
                       (error "Context expects 2 values" _g163123_)))
                 (let ((_%$%target135191135212%_ (##values-ref _g163122_ 0))
                       (_%$%tl135193135215%_ (##values-ref _g163122_ 1)))
                   (if (gx#stx-null? _%$%tl135193135215%_)
                       (letrec ((_%$%loop135194135218%_
                                 (lambda (_%$%hd135192135222%_
                                          _%$%getf135198135225%_)
                                   (if (gx#stx-pair? _%$%hd135192135222%_)
                                       (let ((_%$%e135195135227%_
                                              (gx#syntax-e
                                               _%$%hd135192135222%_)))
                                         (let ((_%$%lp-hd135196135231%_
                                                (##car _%$%e135195135227%_))
                                               (_%$%lp-tl135197135234%_
                                                (##cdr _%$%e135195135227%_)))
                                           (let ((__tmp163124
                                                  (cons _%$%lp-hd135196135231%_
                                                        _%$%getf135198135225%_)))
                                             (declare (not safe))
                                             (_%$%loop135194135218%_
                                              _%$%lp-tl135197135234%_
                                              __tmp163124))))
                                       (let* ((_%$%getf135199135237%_
                                               (reverse _%$%getf135198135225%_))
                                              (_%$%g135257135274%_
                                               (lambda (_%$%g135258135270%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135258135270%_)))
                                              (_%$%g135256139712%_
                                               (lambda (_%$%g135258135278%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135258135278%_)
                                                     (let ((_g163125_
                                                            (gx#syntax-split-splice
                                                             _%$%g135258135278%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163126_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163125_)
                            (##values-length _g163125_)
                            1)))
                   (if (not (##fx= _g163126_ 2))
                       (error "Context expects 2 values" _g163126_)))
                 (let ((_%$%target135260135281%_ (##values-ref _g163125_ 0))
                       (_%$%tl135262135284%_ (##values-ref _g163125_ 1)))
                   (if (gx#stx-null? _%$%tl135262135284%_)
                       (letrec ((_%$%loop135263135287%_
                                 (lambda (_%$%hd135261135291%_
                                          _%$%setf135267135294%_)
                                   (if (gx#stx-pair? _%$%hd135261135291%_)
                                       (let ((_%$%e135264135296%_
                                              (gx#syntax-e
                                               _%$%hd135261135291%_)))
                                         (let ((_%$%lp-hd135265135300%_
                                                (##car _%$%e135264135296%_))
                                               (_%$%lp-tl135266135303%_
                                                (##cdr _%$%e135264135296%_)))
                                           (let ((__tmp163127
                                                  (cons _%$%lp-hd135265135300%_
                                                        _%$%setf135267135294%_)))
                                             (declare (not safe))
                                             (_%$%loop135263135287%_
                                              _%$%lp-tl135266135303%_
                                              __tmp163127))))
                                       (let* ((_%$%setf135268135306%_
                                               (reverse _%$%setf135267135294%_))
                                              (_%$%g135326135343%_
                                               (lambda (_%$%g135327135339%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135327135339%_)))
                                              (_%$%g135325139703%_
                                               (lambda (_%$%g135327135347%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135327135347%_)
                                                     (let ((_g163128_
                                                            (gx#syntax-split-splice
                                                             _%$%g135327135347%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163129_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163128_)
                            (##values-length _g163128_)
                            1)))
                   (if (not (##fx= _g163129_ 2))
                       (error "Context expects 2 values" _g163129_)))
                 (let ((_%$%target135329135350%_ (##values-ref _g163128_ 0))
                       (_%$%tl135331135353%_ (##values-ref _g163128_ 1)))
                   (if (gx#stx-null? _%$%tl135331135353%_)
                       (letrec ((_%$%loop135332135356%_
                                 (lambda (_%$%hd135330135360%_
                                          _%$%rawsetf135336135363%_)
                                   (if (gx#stx-pair? _%$%hd135330135360%_)
                                       (let ((_%$%e135333135365%_
                                              (gx#syntax-e
                                               _%$%hd135330135360%_)))
                                         (let ((_%$%lp-hd135334135369%_
                                                (##car _%$%e135333135365%_))
                                               (_%$%lp-tl135335135372%_
                                                (##cdr _%$%e135333135365%_)))
                                           (let ((__tmp163130
                                                  (cons _%$%lp-hd135334135369%_
                                                        _%$%rawsetf135336135363%_)))
                                             (declare (not safe))
                                             (_%$%loop135332135356%_
                                              _%$%lp-tl135335135372%_
                                              __tmp163130))))
                                       (let* ((_%$%rawsetf135337135375%_
                                               (reverse _%$%rawsetf135336135363%_))
                                              (_%$%g135395135412%_
                                               (lambda (_%$%g135396135408%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135396135408%_)))
                                              (_%$%g135394139699%_
                                               (lambda (_%$%g135396135416%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135396135416%_)
                                                     (let ((_g163131_
                                                            (gx#syntax-split-splice
                                                             _%$%g135396135416%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163132_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163131_)
                            (##values-length _g163131_)
                            1)))
                   (if (not (##fx= _g163132_ 2))
                       (error "Context expects 2 values" _g163132_)))
                 (let ((_%$%target135398135419%_ (##values-ref _g163131_ 0))
                       (_%$%tl135400135422%_ (##values-ref _g163131_ 1)))
                   (if (gx#stx-null? _%$%tl135400135422%_)
                       (letrec ((_%$%loop135401135425%_
                                 (lambda (_%$%hd135399135429%_
                                          _%$%mixin-slot135405135432%_)
                                   (if (gx#stx-pair? _%$%hd135399135429%_)
                                       (let ((_%$%e135402135434%_
                                              (gx#syntax-e
                                               _%$%hd135399135429%_)))
                                         (let ((_%$%lp-hd135403135438%_
                                                (##car _%$%e135402135434%_))
                                               (_%$%lp-tl135404135441%_
                                                (##cdr _%$%e135402135434%_)))
                                           (let ((__tmp163133
                                                  (cons _%$%lp-hd135403135438%_
                                                        _%$%mixin-slot135405135432%_)))
                                             (declare (not safe))
                                             (_%$%loop135401135425%_
                                              _%$%lp-tl135404135441%_
                                              __tmp163133))))
                                       (let* ((_%$%mixin-slot135406135444%_
                                               (reverse _%$%mixin-slot135405135432%_))
                                              (_%$%g135464135481%_
                                               (lambda (_%$%g135465135477%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135465135477%_)))
                                              (_%$%g135463139690%_
                                               (lambda (_%$%g135465135485%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135465135485%_)
                                                     (let ((_g163134_
                                                            (gx#syntax-split-splice
                                                             _%$%g135465135485%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163135_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163134_)
                            (##values-length _g163134_)
                            1)))
                   (if (not (##fx= _g163135_ 2))
                       (error "Context expects 2 values" _g163135_)))
                 (let ((_%$%target135467135488%_ (##values-ref _g163134_ 0))
                       (_%$%tl135469135491%_ (##values-ref _g163134_ 1)))
                   (if (gx#stx-null? _%$%tl135469135491%_)
                       (letrec ((_%$%loop135470135494%_
                                 (lambda (_%$%hd135468135498%_
                                          _%$%mixin-getf135474135501%_)
                                   (if (gx#stx-pair? _%$%hd135468135498%_)
                                       (let ((_%$%e135471135503%_
                                              (gx#syntax-e
                                               _%$%hd135468135498%_)))
                                         (let ((_%$%lp-hd135472135507%_
                                                (##car _%$%e135471135503%_))
                                               (_%$%lp-tl135473135510%_
                                                (##cdr _%$%e135471135503%_)))
                                           (let ((__tmp163136
                                                  (cons _%$%lp-hd135472135507%_
                                                        _%$%mixin-getf135474135501%_)))
                                             (declare (not safe))
                                             (_%$%loop135470135494%_
                                              _%$%lp-tl135473135510%_
                                              __tmp163136))))
                                       (let* ((_%$%mixin-getf135475135513%_
                                               (reverse _%$%mixin-getf135474135501%_))
                                              (_%$%g135533135550%_
                                               (lambda (_%$%g135534135546%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135534135546%_)))
                                              (_%$%g135532139681%_
                                               (lambda (_%$%g135534135554%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135534135554%_)
                                                     (let ((_g163137_
                                                            (gx#syntax-split-splice
                                                             _%$%g135534135554%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163138_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163137_)
                            (##values-length _g163137_)
                            1)))
                   (if (not (##fx= _g163138_ 2))
                       (error "Context expects 2 values" _g163138_)))
                 (let ((_%$%target135536135557%_ (##values-ref _g163137_ 0))
                       (_%$%tl135538135560%_ (##values-ref _g163137_ 1)))
                   (if (gx#stx-null? _%$%tl135538135560%_)
                       (letrec ((_%$%loop135539135563%_
                                 (lambda (_%$%hd135537135567%_
                                          _%$%mixin-setf135543135570%_)
                                   (if (gx#stx-pair? _%$%hd135537135567%_)
                                       (let ((_%$%e135540135572%_
                                              (gx#syntax-e
                                               _%$%hd135537135567%_)))
                                         (let ((_%$%lp-hd135541135576%_
                                                (##car _%$%e135540135572%_))
                                               (_%$%lp-tl135542135579%_
                                                (##cdr _%$%e135540135572%_)))
                                           (let ((__tmp163139
                                                  (cons _%$%lp-hd135541135576%_
                                                        _%$%mixin-setf135543135570%_)))
                                             (declare (not safe))
                                             (_%$%loop135539135563%_
                                              _%$%lp-tl135542135579%_
                                              __tmp163139))))
                                       (let* ((_%$%mixin-setf135544135582%_
                                               (reverse _%$%mixin-setf135543135570%_))
                                              (_%$%g135602135619%_
                                               (lambda (_%$%g135603135615%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135603135615%_)))
                                              (_%$%g135601139672%_
                                               (lambda (_%$%g135603135623%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135603135623%_)
                                                     (let ((_g163140_
                                                            (gx#syntax-split-splice
                                                             _%$%g135603135623%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163141_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163140_)
                            (##values-length _g163140_)
                            1)))
                   (if (not (##fx= _g163141_ 2))
                       (error "Context expects 2 values" _g163141_)))
                 (let ((_%$%target135605135626%_ (##values-ref _g163140_ 0))
                       (_%$%tl135607135629%_ (##values-ref _g163140_ 1)))
                   (if (gx#stx-null? _%$%tl135607135629%_)
                       (letrec ((_%$%loop135608135632%_
                                 (lambda (_%$%hd135606135636%_
                                          _%$%mixin-rawsetf135612135639%_)
                                   (if (gx#stx-pair? _%$%hd135606135636%_)
                                       (let ((_%$%e135609135641%_
                                              (gx#syntax-e
                                               _%$%hd135606135636%_)))
                                         (let ((_%$%lp-hd135610135645%_
                                                (##car _%$%e135609135641%_))
                                               (_%$%lp-tl135611135648%_
                                                (##cdr _%$%e135609135641%_)))
                                           (let ((__tmp163142
                                                  (cons _%$%lp-hd135610135645%_
                                                        _%$%mixin-rawsetf135612135639%_)))
                                             (declare (not safe))
                                             (_%$%loop135608135632%_
                                              _%$%lp-tl135611135648%_
                                              __tmp163142))))
                                       (let* ((_%$%mixin-rawsetf135613135651%_
                                               (reverse _%$%mixin-rawsetf135612135639%_))
                                              (_%$%g135671135688%_
                                               (lambda (_%$%g135672135684%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135672135684%_)))
                                              (_%$%g135670139655%_
                                               (lambda (_%$%g135672135692%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135672135692%_)
                                                     (let ((_g163143_
                                                            (gx#syntax-split-splice
                                                             _%$%g135672135692%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163144_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163143_)
                            (##values-length _g163143_)
                            1)))
                   (if (not (##fx= _g163144_ 2))
                       (error "Context expects 2 values" _g163144_)))
                 (let ((_%$%target135674135695%_ (##values-ref _g163143_ 0))
                       (_%$%tl135676135698%_ (##values-ref _g163143_ 1)))
                   (if (gx#stx-null? _%$%tl135676135698%_)
                       (letrec ((_%$%loop135677135701%_
                                 (lambda (_%$%hd135675135705%_
                                          _%$%ugetf135681135708%_)
                                   (if (gx#stx-pair? _%$%hd135675135705%_)
                                       (let ((_%$%e135678135710%_
                                              (gx#syntax-e
                                               _%$%hd135675135705%_)))
                                         (let ((_%$%lp-hd135679135714%_
                                                (##car _%$%e135678135710%_))
                                               (_%$%lp-tl135680135717%_
                                                (##cdr _%$%e135678135710%_)))
                                           (let ((__tmp163145
                                                  (cons _%$%lp-hd135679135714%_
                                                        _%$%ugetf135681135708%_)))
                                             (declare (not safe))
                                             (_%$%loop135677135701%_
                                              _%$%lp-tl135680135717%_
                                              __tmp163145))))
                                       (let* ((_%$%ugetf135682135720%_
                                               (reverse _%$%ugetf135681135708%_))
                                              (_%$%g135740135757%_
                                               (lambda (_%$%g135741135753%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135741135753%_)))
                                              (_%$%g135739139638%_
                                               (lambda (_%$%g135741135761%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135741135761%_)
                                                     (let ((_g163146_
                                                            (gx#syntax-split-splice
                                                             _%$%g135741135761%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163147_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163146_)
                            (##values-length _g163146_)
                            1)))
                   (if (not (##fx= _g163147_ 2))
                       (error "Context expects 2 values" _g163147_)))
                 (let ((_%$%target135743135764%_ (##values-ref _g163146_ 0))
                       (_%$%tl135745135767%_ (##values-ref _g163146_ 1)))
                   (if (gx#stx-null? _%$%tl135745135767%_)
                       (letrec ((_%$%loop135746135770%_
                                 (lambda (_%$%hd135744135774%_
                                          _%$%usetf135750135777%_)
                                   (if (gx#stx-pair? _%$%hd135744135774%_)
                                       (let ((_%$%e135747135779%_
                                              (gx#syntax-e
                                               _%$%hd135744135774%_)))
                                         (let ((_%$%lp-hd135748135783%_
                                                (##car _%$%e135747135779%_))
                                               (_%$%lp-tl135749135786%_
                                                (##cdr _%$%e135747135779%_)))
                                           (let ((__tmp163148
                                                  (cons _%$%lp-hd135748135783%_
                                                        _%$%usetf135750135777%_)))
                                             (declare (not safe))
                                             (_%$%loop135746135770%_
                                              _%$%lp-tl135749135786%_
                                              __tmp163148))))
                                       (let* ((_%$%usetf135751135789%_
                                               (reverse _%$%usetf135750135777%_))
                                              (_%$%g135809135826%_
                                               (lambda (_%$%g135810135822%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135810135822%_)))
                                              (_%$%g135808139621%_
                                               (lambda (_%$%g135810135830%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135810135830%_)
                                                     (let ((_g163149_
                                                            (gx#syntax-split-splice
                                                             _%$%g135810135830%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163150_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163149_)
                            (##values-length _g163149_)
                            1)))
                   (if (not (##fx= _g163150_ 2))
                       (error "Context expects 2 values" _g163150_)))
                 (let ((_%$%target135812135833%_ (##values-ref _g163149_ 0))
                       (_%$%tl135814135836%_ (##values-ref _g163149_ 1)))
                   (if (gx#stx-null? _%$%tl135814135836%_)
                       (letrec ((_%$%loop135815135839%_
                                 (lambda (_%$%hd135813135843%_
                                          _%$%mixin-ugetf135819135846%_)
                                   (if (gx#stx-pair? _%$%hd135813135843%_)
                                       (let ((_%$%e135816135848%_
                                              (gx#syntax-e
                                               _%$%hd135813135843%_)))
                                         (let ((_%$%lp-hd135817135852%_
                                                (##car _%$%e135816135848%_))
                                               (_%$%lp-tl135818135855%_
                                                (##cdr _%$%e135816135848%_)))
                                           (let ((__tmp163151
                                                  (cons _%$%lp-hd135817135852%_
                                                        _%$%mixin-ugetf135819135846%_)))
                                             (declare (not safe))
                                             (_%$%loop135815135839%_
                                              _%$%lp-tl135818135855%_
                                              __tmp163151))))
                                       (let* ((_%$%mixin-ugetf135820135858%_
                                               (reverse _%$%mixin-ugetf135819135846%_))
                                              (_%$%g135878135895%_
                                               (lambda (_%$%g135879135891%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g135879135891%_)))
                                              (_%$%g135877139604%_
                                               (lambda (_%$%g135879135899%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g135879135899%_)
                                                     (let ((_g163152_
                                                            (gx#syntax-split-splice
                                                             _%$%g135879135899%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163153_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163152_)
                            (##values-length _g163152_)
                            1)))
                   (if (not (##fx= _g163153_ 2))
                       (error "Context expects 2 values" _g163153_)))
                 (let ((_%$%target135881135902%_ (##values-ref _g163152_ 0))
                       (_%$%tl135883135905%_ (##values-ref _g163152_ 1)))
                   (if (gx#stx-null? _%$%tl135883135905%_)
                       (letrec ((_%$%loop135884135908%_
                                 (lambda (_%$%hd135882135912%_
                                          _%$%mixin-usetf135888135915%_)
                                   (if (gx#stx-pair? _%$%hd135882135912%_)
                                       (let ((_%$%e135885135917%_
                                              (gx#syntax-e
                                               _%$%hd135882135912%_)))
                                         (let ((_%$%lp-hd135886135921%_
                                                (##car _%$%e135885135917%_))
                                               (_%$%lp-tl135887135924%_
                                                (##cdr _%$%e135885135917%_)))
                                           (let ((__tmp163154
                                                  (cons _%$%lp-hd135886135921%_
                                                        _%$%mixin-usetf135888135915%_)))
                                             (declare (not safe))
                                             (_%$%loop135884135908%_
                                              _%$%lp-tl135887135924%_
                                              __tmp163154))))
                                       (let* ((_%$%mixin-usetf135889135927%_
                                               (reverse _%$%mixin-usetf135888135915%_))
                                              (_%type-slots136092%_
                                               (if (gx#stx-null?
                                                    _%slots134884%_)
                                                   '()
                                                   (cons 'slots:
                                                         (cons (map (lambda (_%slot135951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%getf135953%_
                                     _%setf135954%_
                                     _%rawsetf135955%_)
                              (let* ((_%$%g135957135980%_
                                      (lambda (_%$%g135958135976%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g135958135976%_)))
                                     (_%$%g135956136056%_
                                      (lambda (_%$%g135958135984%_)
                                        (if (gx#stx-pair? _%$%g135958135984%_)
                                            (let ((_%$%e135963135987%_
                                                   (gx#syntax-e
                                                    _%$%g135958135984%_)))
                                              (let ((_%$%hd135964135991%_
                                                     (##car _%$%e135963135987%_))
                                                    (_%$%tl135965135994%_
                                                     (##cdr _%$%e135963135987%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl135965135994%_)
                                                    (let ((_%$%e135966135997%_
                                                           (gx#syntax-e
                                                            _%$%tl135965135994%_)))
                                                      (let ((_%$%hd135967136001%_
                                                             (##car _%$%e135966135997%_))
                                                            (_%$%tl135968136004%_
                                                             (##cdr _%$%e135966135997%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl135968136004%_)
                                                            (let ((_%$%e135969136007%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl135968136004%_)))
                      (let ((_%$%hd135970136011%_ (##car _%$%e135969136007%_))
                            (_%$%tl135971136014%_ (##cdr _%$%e135969136007%_)))
                        (if (gx#stx-pair? _%$%tl135971136014%_)
                            (let ((_%$%e135972136017%_
                                   (gx#syntax-e _%$%tl135971136014%_)))
                              (let ((_%$%hd135973136021%_
                                     (##car _%$%e135972136017%_))
                                    (_%$%tl135974136024%_
                                     (##cdr _%$%e135972136017%_)))
                                (if (gx#stx-null? _%$%tl135974136024%_)
                                    (if (hash-get
                                         _%slot-contract-table134873%_
                                         (gx#stx-e _%$%hd135964135991%_))
                                        (cons _%$%hd135964135991%_
                                              (cons _%$%hd135967136001%_
                                                    (cons _%$%hd135973136021%_
                                                          '())))
                                        (cons _%$%hd135964135991%_
                                              (cons _%$%hd135967136001%_
                                                    (cons _%$%hd135970136011%_
                                                          '()))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g135957135980%_
                                       _%$%g135958135984%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g135957135980%_ _%$%g135958135984%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g135957135980%_ _%$%g135958135984%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g135957135980%_
                                                       _%$%g135958135984%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g135957135980%_
                                               _%$%g135958135984%_)))))
                                     (__tmp163155
                                      (list _%slot135951%_
                                            _%getf135953%_
                                            _%setf135954%_
                                            _%rawsetf135955%_)))
                                (declare (not safe))
                                (_%$%g135956136056%_ __tmp163155)))
                            (foldr (lambda (_%$%g136059136062%_
                                            _%$%g136060136065%_)
                                     (cons _%$%g136059136062%_
                                           _%$%g136060136065%_))
                                   '()
                                   _%$%slot135061135099%_)
                            (foldr (lambda (_%$%g136067136070%_
                                            _%$%g136068136073%_)
                                     (cons _%$%g136067136070%_
                                           _%$%g136068136073%_))
                                   '()
                                   _%$%getf135199135237%_)
                            (foldr (lambda (_%$%g136075136078%_
                                            _%$%g136076136081%_)
                                     (cons _%$%g136075136078%_
                                           _%$%g136076136081%_))
                                   '()
                                   _%$%setf135268135306%_)
                            (foldr (lambda (_%$%g136083136086%_
                                            _%$%g136084136089%_)
                                     (cons _%$%g136083136086%_
                                           _%$%g136084136089%_))
                                   '()
                                   _%$%rawsetf135337135375%_))
                       '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-mixin-slots136239%_
                                               (if (gx#stx-null?
                                                    _%mixin-slots134890%_)
                                                   '()
                                                   (cons 'mixin:
                                                         (cons (map (lambda (_%slot136099%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%getf136101%_
                                     _%setf136102%_
                                     _%rawsetf136103%_)
                              (let* ((_%$%g136105136128%_
                                      (lambda (_%$%g136106136124%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g136106136124%_)))
                                     (_%$%g136104136203%_
                                      (lambda (_%$%g136106136132%_)
                                        (if (gx#stx-pair? _%$%g136106136132%_)
                                            (let ((_%$%e136111136135%_
                                                   (gx#syntax-e
                                                    _%$%g136106136132%_)))
                                              (let ((_%$%hd136112136139%_
                                                     (##car _%$%e136111136135%_))
                                                    (_%$%tl136113136142%_
                                                     (##cdr _%$%e136111136135%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl136113136142%_)
                                                    (let ((_%$%e136114136145%_
                                                           (gx#syntax-e
                                                            _%$%tl136113136142%_)))
                                                      (let ((_%$%hd136115136149%_
                                                             (##car _%$%e136114136145%_))
                                                            (_%$%tl136116136152%_
                                                             (##cdr _%$%e136114136145%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl136116136152%_)
                                                            (let ((_%$%e136117136155%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl136116136152%_)))
                      (let ((_%$%hd136118136159%_ (##car _%$%e136117136155%_))
                            (_%$%tl136119136162%_ (##cdr _%$%e136117136155%_)))
                        (if (gx#stx-pair? _%$%tl136119136162%_)
                            (let ((_%$%e136120136165%_
                                   (gx#syntax-e _%$%tl136119136162%_)))
                              (let ((_%$%hd136121136169%_
                                     (##car _%$%e136120136165%_))
                                    (_%$%tl136122136172%_
                                     (##cdr _%$%e136120136165%_)))
                                (if (gx#stx-null? _%$%tl136122136172%_)
                                    (if (hash-get
                                         _%slot-contract-table134873%_
                                         (gx#stx-e _%$%hd136112136139%_))
                                        (cons _%$%hd136112136139%_
                                              (cons _%$%hd136115136149%_
                                                    (cons _%$%hd136121136169%_
                                                          '())))
                                        (cons _%$%hd136112136139%_
                                              (cons _%$%hd136115136149%_
                                                    (cons _%$%hd136118136159%_
                                                          '()))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g136105136128%_
                                       _%$%g136106136132%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g136105136128%_ _%$%g136106136132%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g136105136128%_ _%$%g136106136132%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g136105136128%_
                                                       _%$%g136106136132%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g136105136128%_
                                               _%$%g136106136132%_)))))
                                     (__tmp163156
                                      (list _%slot136099%_
                                            _%getf136101%_
                                            _%setf136102%_
                                            _%rawsetf136103%_)))
                                (declare (not safe))
                                (_%$%g136104136203%_ __tmp163156)))
                            (foldr (lambda (_%$%g136206136209%_
                                            _%$%g136207136212%_)
                                     (cons _%$%g136206136209%_
                                           _%$%g136207136212%_))
                                   '()
                                   _%$%mixin-slot135406135444%_)
                            (foldr (lambda (_%$%g136214136217%_
                                            _%$%g136215136220%_)
                                     (cons _%$%g136214136217%_
                                           _%$%g136215136220%_))
                                   '()
                                   _%$%mixin-getf135475135513%_)
                            (foldr (lambda (_%$%g136222136225%_
                                            _%$%g136223136228%_)
                                     (cons _%$%g136222136225%_
                                           _%$%g136223136228%_))
                                   '()
                                   _%$%mixin-setf135544135582%_)
                            (foldr (lambda (_%$%g136230136233%_
                                            _%$%g136231136236%_)
                                     (cons _%$%g136230136233%_
                                           _%$%g136231136236%_))
                                   '()
                                   _%$%mixin-rawsetf135613135651%_))
                       '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-name136246%_
                                               (cons 'name:
                                                     (cons (let ((_%$e136242%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#stx-getq 'name: _%body134783%_)))
                     (if _%$e136242%_ _%$e136242%_ _%id134779%_))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-id136253%_
                                               (cons 'id:
                                                     (cons (let ((_%$e136249%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#stx-getq 'id: _%body134783%_)))
                     (if _%$e136249%_
                         _%$e136249%_
                         (let ()
                           (declare (not safe))
                           (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                            _%$%g134903134914%_))))
                   '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%type-constructor136271%_
                                               (let ((_%$e136267%_
                                                      (let ((_%$%e136255136261%_
                                                             (let ((_%$e136257%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#stx-getq 'constructor: _%body134783%_)))
                       (if _%$e136257%_
                           _%$e136257%_
                           (ormap gerbil/core/mop~MOP-2#!class-type-constructor-method
                                  _%super134896%_)))))
                (if _%$%e136255136261%_
                    (let ((_%e136264%_ _%$%e136255136261%_))
                      (cons 'constructor: (cons _%e136264%_ '())))
                    '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%$e136267%_
                                                     _%$e136267%_
                                                     '())))
                                              (_%abstract?136274%_
                                               (gx#stx-e
                                                (gx#stx-getq
                                                 'abstract:
                                                 _%body134783%_)))
                                              (_%properties136327%_
                                               (let* ((_%properties136286%_
                                                       (let ((_%$e136277%_
                                                              (gx#stx-plist-assq
                                                               'transparent:
                                                               _%body134783%_)))
                                                         (if _%$e136277%_
                                                             (cons _%$e136277%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     '())))
              (_%properties136298%_
               (let ((_%$e136289%_ (gx#stx-plist-assq 'print: _%body134783%_)))
                 (if _%$e136289%_
                     (cons _%$e136289%_ _%properties136286%_)
                     _%properties136286%_)))
              (_%properties136310%_
               (let ((_%$e136301%_ (gx#stx-plist-assq 'equal: _%body134783%_)))
                 (if _%$e136301%_
                     (cons _%$e136301%_ _%properties136298%_)
                     _%properties136298%_)))
              (_%properties136322%_
               (let ((_%$e136313%_
                      (gx#stx-plist-assq 'acyclic: _%body134783%_)))
                 (if _%$e136313%_
                     (cons _%$e136313%_ _%properties136310%_)
                     _%properties136310%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if _%abstract?136274%_
                                                     (cons '(abstract: . #t)
                                                           _%properties136322%_)
                                                     _%properties136322%_)))
                                              (_%type-properties136366%_
                                               (if (null? _%properties136327%_)
                                                   '()
                                                   (let* ((_%$%g136330136338%_
                                                           (lambda (_%$%g136331136334%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g136331136334%_)))
                                                          (_%$%g136329136362%_
                                                           (lambda (_%$%g136331136342%_)
                                                             (cons 'properties:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g136331136342%_ '()))
                                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g136329136362%_
                                                      _%properties136327%_))))
                                              (_%metaclass136378%_
                                               (let ((_%$e136369%_
                                                      (gx#stx-getq
                                                       'metaclass:
                                                       _%body134783%_)))
                                                 (if _%$e136369%_
                                                     (if (gx#identifier?
                                                          _%$e136369%_)
                                                         _%$e136369%_
                                                         '#f)
                                                     '#f)))
                                              (_%final?136381%_
                                               (gx#stx-e
                                                (gx#stx-getq
                                                 'final:
                                                 _%body134783%_)))
                                              (_%type-struct136384%_
                                               (cons 'struct:
                                                     (cons _%struct?134899%_
                                                           '())))
                                              (_%type-final136387%_
                                               (cons 'final:
                                                     (cons _%final?136381%_
                                                           '())))
                                              (_%type-metaclass136390%_
                                               (if _%metaclass136378%_
                                                   (cons 'metaclass:
                                                         (cons _%metaclass136378%_
                                                               '()))
                                                   '()))
                                              (_%$%g136393136410%_
                                               (lambda (_%$%g136394136406%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136394136406%_)))
                                              (_%$%g136392139600%_
                                               (lambda (_%$%g136394136414%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g136394136414%_)
                                                     (let ((_g163157_
                                                            (gx#syntax-split-splice
                                                             _%$%g136394136414%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163158_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163157_)
                            (##values-length _g163157_)
                            1)))
                   (if (not (##fx= _g163158_ 2))
                       (error "Context expects 2 values" _g163158_)))
                 (let ((_%$%target136396136417%_ (##values-ref _g163157_ 0))
                       (_%$%tl136398136420%_ (##values-ref _g163157_ 1)))
                   (if (gx#stx-null? _%$%tl136398136420%_)
                       (letrec ((_%$%loop136399136423%_
                                 (lambda (_%$%hd136397136427%_
                                          _%$%type-body136403136430%_)
                                   (if (gx#stx-pair? _%$%hd136397136427%_)
                                       (let ((_%$%e136400136432%_
                                              (gx#syntax-e
                                               _%$%hd136397136427%_)))
                                         (let ((_%$%lp-hd136401136436%_
                                                (##car _%$%e136400136432%_))
                                               (_%$%lp-tl136402136439%_
                                                (##cdr _%$%e136400136432%_)))
                                           (let ((__tmp163159
                                                  (cons _%$%lp-hd136401136436%_
                                                        _%$%type-body136403136430%_)))
                                             (declare (not safe))
                                             (_%$%loop136399136423%_
                                              _%$%lp-tl136402136439%_
                                              __tmp163159))))
                                       (let* ((_%$%type-body136404136442%_
                                               (reverse _%$%type-body136403136430%_))
                                              (_%$%g136466136474%_
                                               (lambda (_%$%g136467136470%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136467136470%_)))
                                              (_%$%g136465139588%_
                                               (lambda (_%$%g136467136478%_)
                                                 (let* ((_%$%g136494136502%_
                                                         (lambda (_%$%g136495136498%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136495136498%_)))
                                                        (_%$%g136493139576%_
                                                         (lambda (_%$%g136495136506%_)
                                                           (let* ((_%$%g136522136530%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g136523136526%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g136523136526%_)))
                          (_%$%g136521139505%_
                           (lambda (_%$%g136523136534%_)
                             (let* ((_%$%g136550136558%_
                                     (lambda (_%$%g136551136554%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g136551136554%_)))
                                    (_%$%g136549139470%_
                                     (lambda (_%$%g136551136562%_)
                                       (let* ((_%$%g136578136586%_
                                               (lambda (_%$%g136579136582%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136579136582%_)))
                                              (_%$%g136577139386%_
                                               (lambda (_%$%g136579136590%_)
                                                 (let* ((_%$%g136606136614%_
                                                         (lambda (_%$%g136607136610%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136607136610%_)))
                                                        (_%$%g136605139374%_
                                                         (lambda (_%$%g136607136618%_)
                                                           (let* ((_%$%g136634136642%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g136635136638%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g136635136638%_)))
                          (_%$%g136633139362%_
                           (lambda (_%$%g136635136646%_)
                             (let* ((_%$%g136662136670%_
                                     (lambda (_%$%g136663136666%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g136663136666%_)))
                                    (_%$%g136661139166%_
                                     (lambda (_%$%g136663136674%_)
                                       (let* ((_%$%g136690136698%_
                                               (lambda (_%$%g136691136694%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136691136694%_)))
                                              (_%$%g136689138973%_
                                               (lambda (_%$%g136691136702%_)
                                                 (let* ((_%$%g136718136726%_
                                                         (lambda (_%$%g136719136722%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136719136722%_)))
                                                        (_%$%g136717138866%_
                                                         (lambda (_%$%g136719136730%_)
                                                           (let* ((_%$%g136746136754%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g136747136750%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g136747136750%_)))
                          (_%$%g136745138862%_
                           (lambda (_%$%g136747136758%_)
                             (let* ((_%$%g136774136782%_
                                     (lambda (_%$%g136775136778%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g136775136778%_)))
                                    (_%$%g136773138858%_
                                     (lambda (_%$%g136775136786%_)
                                       (let* ((_%$%g136802136810%_
                                               (lambda (_%$%g136803136806%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136803136806%_)))
                                              (_%$%g136801138823%_
                                               (lambda (_%$%g136803136814%_)
                                                 (let* ((_%$%g136830136838%_
                                                         (lambda (_%$%g136831136834%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136831136834%_)))
                                                        (_%$%g136829138752%_
                                                         (lambda (_%$%g136831136842%_)
                                                           (let* ((_%$%g136858136866%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g136859136862%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g136859136862%_)))
                          (_%$%g136857138748%_
                           (lambda (_%$%g136859136870%_)
                             (let* ((_%$%g136886136894%_
                                     (lambda (_%$%g136887136890%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g136887136890%_)))
                                    (_%$%g136885138744%_
                                     (lambda (_%$%g136887136898%_)
                                       (let* ((_%$%g136914136922%_
                                               (lambda (_%$%g136915136918%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g136915136918%_)))
                                              (_%$%g136913138740%_
                                               (lambda (_%$%g136915136926%_)
                                                 (let* ((_%$%g136942136950%_
                                                         (lambda (_%$%g136943136946%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g136943136946%_)))
                                                        (_%$%g136941138714%_
                                                         (lambda (_%$%g136943136954%_)
                                                           (let* ((_%$%g136970136978%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g136971136974%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g136971136974%_)))
                          (_%$%g136969138688%_
                           (lambda (_%$%g136971136982%_)
                             (let* ((_%$%g136998137006%_
                                     (lambda (_%$%g136999137002%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g136999137002%_)))
                                    (_%$%g136997138662%_
                                     (lambda (_%$%g136999137010%_)
                                       (let* ((_%map-slot-usetf137036%_
                                               (lambda (_%slot137026%_
                                                        _%setf137028%_
                                                        _%rawsetf137029%_)
                                                 (cons 'cons
                                                       (cons (list 'quote
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%slot137026%_)
                     (cons (if (hash-get
                                _%slot-contract-table134873%_
                                (gx#stx-e _%slot137026%_))
                               (list 'quote-syntax
                                     (gx#stx-identifier
                                      _%rawsetf137029%_
                                      '"&"
                                      _%rawsetf137029%_))
                               (list 'quote-syntax _%setf137028%_))
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%$%g137039137047%_
                                               (lambda (_%$%g137040137043%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g137040137043%_)))
                                              (_%$%g137038138448%_
                                               (lambda (_%$%g137040137051%_)
                                                 (let* ((_%$%g137068137076%_
                                                         (lambda (_%$%g137069137072%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g137069137072%_)))
                                                        (_%$%g137067138444%_
                                                         (lambda (_%$%g137069137080%_)
                                                           (let* ((_%$%g137096137104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g137097137100%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g137097137100%_)))
                          (_%$%g137095137940%_
                           (lambda (_%$%g137097137108%_)
                             (let* ((_%$%g137124137141%_
                                     (lambda (_%$%g137125137137%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%$%g137125137137%_)))
                                    (_%$%g137123137648%_
                                     (lambda (_%$%g137125137145%_)
                                       (if (gx#stx-pair/null?
                                            _%$%g137125137145%_)
                                           (let ((_g163160_
                                                  (gx#syntax-split-splice
                                                   _%$%g137125137145%_
                                                   '0)))
                                             (begin
                                               (let ((_g163161_
                                                      (if (##values? _g163160_)
                                                          (##values-length
                                                           _g163160_)
                                                          1)))
                                                 (if (not (##fx= _g163161_ 2))
                                                     (error "Context expects 2 values"
                                                            _g163161_)))
                                               (let ((_%$%target137127137148%_
                                                      (##values-ref
                                                       _g163160_
                                                       0))
                                                     (_%$%tl137129137151%_
                                                      (##values-ref
                                                       _g163160_
                                                       1)))
                                                 (if (gx#stx-null?
                                                      _%$%tl137129137151%_)
                                                     (letrec ((_%$%loop137130137154%_
                                                               (lambda (_%$%hd137128137158%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%defsetf137134137161%_)
                         (if (gx#stx-pair? _%$%hd137128137158%_)
                             (let ((_%$%e137131137163%_
                                    (gx#syntax-e _%$%hd137128137158%_)))
                               (let ((_%$%lp-hd137132137167%_
                                      (##car _%$%e137131137163%_))
                                     (_%$%lp-tl137133137170%_
                                      (##cdr _%$%e137131137163%_)))
                                 (let ((__tmp163162
                                        (cons _%$%lp-hd137132137167%_
                                              _%$%defsetf137134137161%_)))
                                   (declare (not safe))
                                   (_%$%loop137130137154%_
                                    _%$%lp-tl137133137170%_
                                    __tmp163162))))
                             (let ((_%$%defsetf137135137173%_
                                    (reverse _%$%defsetf137134137161%_)))
                               (letrec ((_%operation137195%_
                                         (lambda (_%id137523%_
                                                  _%kind137525%_
                                                  _%slot137526%_
                                                  _%checked?137527%_
                                                  _%contract?137528%_)
                                           (let* ((_%$%g137530137557%_
                                                   (lambda (_%$%g137531137553%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g137531137553%_)))
                                                  (_%$%g137529137644%_
                                                   (lambda (_%$%g137531137561%_)
                                                     (if (gx#stx-pair?
                                                          _%$%g137531137561%_)
                                                         (let ((_%$%e137537137564%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g137531137561%_)))
                   (let ((_%$%hd137538137568%_ (##car _%$%e137537137564%_))
                         (_%$%tl137539137571%_ (##cdr _%$%e137537137564%_)))
                     (if (gx#stx-pair? _%$%tl137539137571%_)
                         (let ((_%$%e137540137574%_
                                (gx#syntax-e _%$%tl137539137571%_)))
                           (let ((_%$%hd137541137578%_
                                  (##car _%$%e137540137574%_))
                                 (_%$%tl137542137581%_
                                  (##cdr _%$%e137540137574%_)))
                             (if (gx#stx-pair? _%$%tl137542137581%_)
                                 (let ((_%$%e137543137584%_
                                        (gx#syntax-e _%$%tl137542137581%_)))
                                   (let ((_%$%hd137544137588%_
                                          (##car _%$%e137543137584%_))
                                         (_%$%tl137545137591%_
                                          (##cdr _%$%e137543137584%_)))
                                     (if (gx#stx-pair? _%$%tl137545137591%_)
                                         (let ((_%$%e137546137594%_
                                                (gx#syntax-e
                                                 _%$%tl137545137591%_)))
                                           (let ((_%$%hd137547137598%_
                                                  (##car _%$%e137546137594%_))
                                                 (_%$%tl137548137601%_
                                                  (##cdr _%$%e137546137594%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl137548137601%_)
                                                 (let ((_%$%e137549137604%_
                                                        (gx#syntax-e
                                                         _%$%tl137548137601%_)))
                                                   (let ((_%$%hd137550137608%_
                                                          (##car _%$%e137549137604%_))
                                                         (_%$%tl137551137611%_
                                                          (##cdr _%$%e137549137604%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl137551137611%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                '%#bind-runtime-properties!)
                                                               (cons (cons _%$%hd137538137568%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '())
                             (cons (cons 'type:
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      'make-slot-operation)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'quote)
                         (cons _%$%hd137541137578%_ '()))
                   (cons (cons (gx#datum->syntax '#f 'declaration-type-value)
                               (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                           (cons _%$%g134903134914%_ '()))
                                     '()))
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%hd137544137588%_ '()))
                               (cons _%$%hd137547137598%_
                                     (cons _%$%hd137550137608%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               '()))
                                   '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g137530137557%_ _%$%g137531137561%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g137530137557%_
                                                    _%$%g137531137561%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g137530137557%_
                                            _%$%g137531137561%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g137530137557%_
                                    _%$%g137531137561%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g137530137557%_ _%$%g137531137561%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g137530137557%_ _%$%g137531137561%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp163163
                                                   (list _%id137523%_
                                                         _%kind137525%_
                                                         _%slot137526%_
                                                         _%checked?137527%_
                                                         _%contract?137528%_)))
                                             (declare (not safe))
                                             (_%$%g137529137644%_
                                              __tmp163163))))
                                        (_%slot-operations137197%_
                                         (lambda (_%slot137504%_
                                                  _%get137506%_
                                                  _%set137507%_
                                                  _%raw137508%_
                                                  _%uget137509%_
                                                  _%uset137510%_)
                                           (let* ((_%contract?137512%_
                                                   (if (hash-get
                                                        _%slot-contract-table134873%_
                                                        (gx#stx-e
                                                         _%slot137504%_))
                                                       '#t
                                                       '#f))
                                                  (_%actual137515%_
                                                   (if _%contract?137512%_
                                                       _%raw137508%_
                                                       _%set137507%_))
                                                  (_%uactual137518%_
                                                   (if _%contract?137512%_
                                                       (gx#stx-identifier
                                                        _%raw137508%_
                                                        '"&"
                                                        _%raw137508%_)
                                                       _%uset137510%_)))
                                             (cons (let ()
                                                     (declare (not safe))
                                                     (_%operation137195%_
                                                      _%get137506%_
                                                      'accessor
                                                      _%slot137504%_
                                                      '#t
                                                      '#f))
                                                   (cons (let ()
                                                           (declare (not safe))
                                                           (_%operation137195%_
                                                            _%uget137509%_
                                                            'accessor
                                                            _%slot137504%_
                                                            '#f
                                                            '#f))
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (_%operation137195%_
                          _%actual137515%_
                          'mutator
                          _%slot137504%_
                          '#t
                          '#f))
                       (cons (let ()
                               (declare (not safe))
                               (_%operation137195%_
                                _%uactual137518%_
                                'mutator
                                _%slot137504%_
                                '#f
                                '#f))
                             (if _%contract?137512%_
                                 (cons (let ()
                                         (declare (not safe))
                                         (_%operation137195%_
                                          _%set137507%_
                                          'mutator
                                          _%slot137504%_
                                          '#t
                                          '#t))
                                       '())
                                 '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let* ((_%$%g137199137240%_
                                         (lambda (_%$%g137200137236%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g137200137236%_)))
                                        (_%$%g137198137404%_
                                         (lambda (_%$%g137200137244%_)
                                           (if (gx#stx-pair?
                                                _%$%g137200137244%_)
                                               (let ((_%$%e137205137247%_
                                                      (gx#syntax-e
                                                       _%$%g137200137244%_)))
                                                 (let ((_%$%hd137206137251%_
                                                        (##car _%$%e137205137247%_))
                                                       (_%$%tl137207137254%_
                                                        (##cdr _%$%e137205137247%_)))
                                                   (if (gx#stx-pair/null?
                                                        _%$%hd137206137251%_)
                                                       (let ((_g163164_
                                                              (gx#syntax-split-splice
                                                               _%$%hd137206137251%_
                                                               '0)))
                                                         (begin
                                                           (let ((_g163165_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (if (##values? _g163164_)
                              (##values-length _g163164_)
                              1)))
                     (if (not (##fx= _g163165_ 2))
                         (error "Context expects 2 values" _g163165_)))
                   (let ((_%$%target137208137257%_ (##values-ref _g163164_ 0))
                         (_%$%tl137210137260%_ (##values-ref _g163164_ 1)))
                     (if (gx#stx-null? _%$%tl137210137260%_)
                         (letrec ((_%$%loop137211137263%_
                                   (lambda (_%$%hd137209137267%_
                                            _%$%guard137215137270%_)
                                     (if (gx#stx-pair? _%$%hd137209137267%_)
                                         (let ((_%$%e137212137272%_
                                                (gx#syntax-e
                                                 _%$%hd137209137267%_)))
                                           (let ((_%$%lp-hd137213137276%_
                                                  (##car _%$%e137212137272%_))
                                                 (_%$%lp-tl137214137279%_
                                                  (##cdr _%$%e137212137272%_)))
                                             (let ((__tmp163166
                                                    (cons _%$%lp-hd137213137276%_
                                                          _%$%guard137215137270%_)))
                                               (declare (not safe))
                                               (_%$%loop137211137263%_
                                                _%$%lp-tl137214137279%_
                                                __tmp163166))))
                                         (let ((_%$%guard137216137282%_
                                                (reverse _%$%guard137215137270%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl137207137254%_)
                                               (let ((_%$%e137217137285%_
                                                      (gx#syntax-e
                                                       _%$%tl137207137254%_)))
                                                 (let ((_%$%hd137218137289%_
                                                        (##car _%$%e137217137285%_))
                                                       (_%$%tl137219137292%_
                                                        (##cdr _%$%e137217137285%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl137219137292%_)
                                                       (let ((_%$%e137220137295%_
                                                              (gx#syntax-e
                                                               _%$%tl137219137292%_)))
                                                         (let ((_%$%hd137221137299%_
                                                                (##car _%$%e137220137295%_))
                                                               (_%$%tl137222137302%_
                                                                (##cdr _%$%e137220137295%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl137222137302%_)
                                                               (let ((_%$%e137223137305%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl137222137302%_)))
                         (let ((_%$%hd137224137309%_
                                (##car _%$%e137223137305%_))
                               (_%$%tl137225137312%_
                                (##cdr _%$%e137223137305%_)))
                           (if (gx#stx-pair/null? _%$%hd137224137309%_)
                               (let ((_g163167_
                                      (gx#syntax-split-splice
                                       _%$%hd137224137309%_
                                       '0)))
                                 (begin
                                   (let ((_g163168_
                                          (if (##values? _g163167_)
                                              (##values-length _g163167_)
                                              1)))
                                     (if (not (##fx= _g163168_ 2))
                                         (error "Context expects 2 values"
                                                _g163168_)))
                                   (let ((_%$%target137226137315%_
                                          (##values-ref _g163167_ 0))
                                         (_%$%tl137228137318%_
                                          (##values-ref _g163167_ 1)))
                                     (if (gx#stx-null? _%$%tl137228137318%_)
                                         (letrec ((_%$%loop137229137321%_
                                                   (lambda (_%$%hd137227137325%_
                                                            _%$%slot-decl137233137328%_)
                                                     (if (gx#stx-pair?
                                                          _%$%hd137227137325%_)
                                                         (let ((_%$%e137230137330%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd137227137325%_)))
                   (let ((_%$%lp-hd137231137334%_ (##car _%$%e137230137330%_))
                         (_%$%lp-tl137232137337%_ (##cdr _%$%e137230137330%_)))
                     (let ((__tmp163169
                            (cons _%$%lp-hd137231137334%_
                                  _%$%slot-decl137233137328%_)))
                       (declare (not safe))
                       (_%$%loop137229137321%_
                        _%$%lp-tl137232137337%_
                        __tmp163169))))
                 (let ((_%$%slot-decl137234137340%_
                        (reverse _%$%slot-decl137233137328%_)))
                   (if (gx#stx-null? _%$%tl137225137312%_)
                       (cons (gx#datum->syntax '#f 'begin)
                             (foldr (lambda (_%$%g137379137386%_
                                             _%$%g137380137389%_)
                                      (cons _%$%g137379137386%_
                                            _%$%g137380137389%_))
                                    (cons _%$%g136495136506%_
                                          (cons _%$%g137069137080%_
                                                (cons _%$%g137097137108%_
                                                      (foldr (lambda (_%$%g137381137392%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g137382137395%_)
                       (cons _%$%g137381137392%_ _%$%g137382137395%_))
                     (cons _%$%hd137218137289%_
                           (cons _%$%hd137221137299%_
                                 (foldr (lambda (_%$%g137383137398%_
                                                 _%$%g137384137401%_)
                                          (cons _%$%g137383137398%_
                                                _%$%g137384137401%_))
                                        '()
                                        _%$%slot-decl137234137340%_)))
                     _%$%defsetf137135137173%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    _%$%guard137216137282%_))
                       (let ()
                         (declare (not safe))
                         (_%$%g137199137240%_ _%$%g137200137244%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop137229137321%_
                                              _%$%target137226137315%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g137199137240%_
                                            _%$%g137200137244%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g137199137240%_ _%$%g137200137244%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g137199137240%_ _%$%g137200137244%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g137199137240%_ _%$%g137200137244%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137199137240%_
                                                  _%$%g137200137244%_))))))))
                           (let ()
                             (declare (not safe))
                             (_%$%loop137211137263%_
                              _%$%target137208137257%_
                              '())))
                         (let ()
                           (declare (not safe))
                           (_%$%g137199137240%_ _%$%g137200137244%_))))))
               (let ()
                 (declare (not safe))
                 (_%$%g137199137240%_ _%$%g137200137244%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g137199137240%_
                                                  _%$%g137200137244%_)))))
                                        (__tmp163170
                                         (list _%guards134874%_
                                               (if (gx#stx-e
                                                    _%$%g136467136478%_)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          '%#bind-runtime-properties!)
                                                         (cons (cons _%$%g134967134978%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (cons 'constructor-result:
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'declaration-type-value)
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote-syntax)
                                                           (cons _%$%g134903134914%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))
                                         '()))
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'begin)
                                                         '()))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%operation137195%_
                                                  _%$%g134995135006%_
                                                  'predicate
                                                  '#f
                                                  '#f
                                                  '#f))
                                               (let ((_g160712_ append)
                                                     (_g160713_
                                                      (map _%slot-operations137197%_
                                                           (foldr (lambda (_%$%g137407137412%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g137408137415%_)
                            (cons _%$%g137407137412%_ _%$%g137408137415%_))
                          (foldr (lambda (_%$%g137409137418%_
                                          _%$%g137410137421%_)
                                   (cons _%$%g137409137418%_
                                         _%$%g137410137421%_))
                                 '()
                                 _%$%mixin-slot135406135444%_)
                          _%$%slot135061135099%_)
                   (foldr (lambda (_%$%g137423137428%_ _%$%g137424137431%_)
                            (cons _%$%g137423137428%_ _%$%g137424137431%_))
                          (foldr (lambda (_%$%g137425137434%_
                                          _%$%g137426137437%_)
                                   (cons _%$%g137425137434%_
                                         _%$%g137426137437%_))
                                 '()
                                 _%$%mixin-getf135475135513%_)
                          _%$%getf135199135237%_)
                   (foldr (lambda (_%$%g137439137444%_ _%$%g137440137447%_)
                            (cons _%$%g137439137444%_ _%$%g137440137447%_))
                          (foldr (lambda (_%$%g137441137450%_
                                          _%$%g137442137453%_)
                                   (cons _%$%g137441137450%_
                                         _%$%g137442137453%_))
                                 '()
                                 _%$%mixin-setf135544135582%_)
                          _%$%setf135268135306%_)
                   (foldr (lambda (_%$%g137455137460%_ _%$%g137456137463%_)
                            (cons _%$%g137455137460%_ _%$%g137456137463%_))
                          (foldr (lambda (_%$%g137457137466%_
                                          _%$%g137458137469%_)
                                   (cons _%$%g137457137466%_
                                         _%$%g137458137469%_))
                                 '()
                                 _%$%mixin-rawsetf135613135651%_)
                          _%$%rawsetf135337135375%_)
                   (foldr (lambda (_%$%g137471137476%_ _%$%g137472137479%_)
                            (cons _%$%g137471137476%_ _%$%g137472137479%_))
                          (foldr (lambda (_%$%g137473137482%_
                                          _%$%g137474137485%_)
                                   (cons _%$%g137473137482%_
                                         _%$%g137474137485%_))
                                 '()
                                 _%$%mixin-ugetf135820135858%_)
                          _%$%ugetf135682135720%_)
                   (foldr (lambda (_%$%g137487137492%_ _%$%g137488137495%_)
                            (cons _%$%g137487137492%_ _%$%g137488137495%_))
                          (foldr (lambda (_%$%g137489137498%_
                                          _%$%g137490137501%_)
                                   (cons _%$%g137489137498%_
                                         _%$%g137490137501%_))
                                 '()
                                 _%$%mixin-usetf135889135927%_)
                          _%$%usetf135751135789%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (if (list? _g160713_)
                                                     (##apply _g160712_
                                                              _g160713_)
                                                     (apply _g160712_
                                                            _g160713_))))))
                                   (declare (not safe))
                                   (_%$%g137198137404%_ __tmp163170))))))))
               (let ()
                 (declare (not safe))
                 (_%$%loop137130137154%_ _%$%target137127137148%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g137124137141%_
                                                        _%$%g137125137145%_))))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g137124137141%_
                                              _%$%g137125137145%_)))))
                                    (__tmp163171
                                     (filter identity
                                             (map (lambda (_%slot137652%_
                                                           _%setf137654%_
                                                           _%rawsetf137655%_)
                                                    (let ((_%$%contract137656137658%_
                                                           (hash-get
                                                            _%slot-contract-table134873%_
                                                            (gx#stx-e
                                                             _%slot137652%_))))
                                                      (if _%$%contract137656137658%_
                                                          (let* ((_%contract137661%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%contract137656137658%_)
                         (_%$%g137664137691%_
                          (lambda (_%$%g137665137687%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g137665137687%_)))
                         (_%$%g137663137888%_
                          (lambda (_%$%g137665137695%_)
                            (if (gx#stx-pair? _%$%g137665137695%_)
                                (let ((_%$%e137671137698%_
                                       (gx#syntax-e _%$%g137665137695%_)))
                                  (let ((_%$%hd137672137702%_
                                         (##car _%$%e137671137698%_))
                                        (_%$%tl137673137705%_
                                         (##cdr _%$%e137671137698%_)))
                                    (if (gx#stx-pair? _%$%tl137673137705%_)
                                        (let ((_%$%e137674137708%_
                                               (gx#syntax-e
                                                _%$%tl137673137705%_)))
                                          (let ((_%$%hd137675137712%_
                                                 (##car _%$%e137674137708%_))
                                                (_%$%tl137676137715%_
                                                 (##cdr _%$%e137674137708%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl137676137715%_)
                                                (let ((_%$%e137677137718%_
                                                       (gx#syntax-e
                                                        _%$%tl137676137715%_)))
                                                  (let ((_%$%hd137678137722%_
                                                         (##car _%$%e137677137718%_))
                                                        (_%$%tl137679137725%_
                                                         (##cdr _%$%e137677137718%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl137679137725%_)
                                                        (let ((_%$%e137680137728%_
                                                               (gx#syntax-e
                                                                _%$%tl137679137725%_)))
                                                          (let ((_%$%hd137681137732%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e137680137728%_))
                        (_%$%tl137682137735%_ (##cdr _%$%e137680137728%_)))
                    (if (gx#stx-pair? _%$%tl137682137735%_)
                        (let ((_%$%e137683137738%_
                               (gx#syntax-e _%$%tl137682137735%_)))
                          (let ((_%$%hd137684137742%_
                                 (##car _%$%e137683137738%_))
                                (_%$%tl137685137745%_
                                 (##cdr _%$%e137683137738%_)))
                            (if (gx#stx-null? _%$%tl137685137745%_)
                                (let ((__tmp163172
                                       (let* ((_%__stx159615159617%_
                                               _%mode134611%_)
                                              (_%$%g137782137796%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx159615159617%_))))
                                         (let ((_%__kont159618159619%_
                                                (lambda ()
                                                  (let* ((_%$%g137842137850%_
                                                          (lambda (_%$%g137843137846%_)
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%$%g137843137846%_)))
                                                         (_%$%g137841137880%_
                                                          (lambda (_%$%g137843137854%_)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'def/c)
                          (cons (cons _%$%hd137678137722%_
                                      (cons (cons (gx#datum->syntax '#f '$obj)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         ':)
                                                        (cons _%$%g134903134914%_
                                                              '())))
                                            (cons _%$%hd137675137712%_ '())))
                                (cons (gx#datum->syntax '#f '=>)
                                      (cons (gx#datum->syntax '#f ':void)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'call-method)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '$obj)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%g137843137854%_ '()))
                            (cons _%$%hd137675137712%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'void)
                                                              '())
                                                        '()))))))))
                 (__tmp163173
                  (let ((__tmp163174 (gx#stx-e _%$%hd137675137712%_)))
                    (declare (not safe))
                    (gerbil/core/contract~TypeInfo#slot-set-selector
                     __tmp163174))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g137841137880%_
                                                     __tmp163173))))
                                               (_%__kont159620159621%_
                                                (lambda ()
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'begin)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'defsyntax)
                            (cons _%$%hd137681137732%_
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               'make-typed-call-expander)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'syntax)
                                                          (cons _%$%hd137678137722%_
                                                                '()))
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'syntax)
                        (cons _%$%hd137684137742%_ '()))
                  (cons (cons (gx#datum->syntax '#f 'syntax)
                              (cons (cons (cons (gx#datum->syntax '#f '$obj)
                                                (cons (gx#datum->syntax '#f ':)
                                                      (cons _%$%g134903134914%_
                                                            '())))
                                          (cons _%$%hd137672137702%_ '()))
                                    '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (cons (cons (gx#datum->syntax '#f 'def/c)
                                  (cons (cons _%$%hd137678137722%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '$obj)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         ':)
                        (cons _%$%g134903134914%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd137672137702%_
                                                          '())))
                                        (cons (gx#datum->syntax '#f '=>)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     ':void)
                                                    (cons 'macro:
                                                          (cons _%$%hd137681137732%_
                                                                (cons (cons _%$%hd137684137742%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (gx#datum->syntax '#f '$obj)
                                          (cons _%$%hd137675137712%_ '())))
                              '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (if (gx#stx-pair?
                                                _%__stx159615159617%_)
                                               (let ((_%$%e137784137814%_
                                                      (gx#syntax-e
                                                       _%__stx159615159617%_)))
                                                 (let ((_%$%tl137786137821%_
                                                        (##cdr _%$%e137784137814%_))
                                                       (_%$%hd137785137818%_
                                                        (##car _%$%e137784137814%_)))
                                                   (if (gx#stx-datum?
                                                        _%$%hd137785137818%_)
                                                       (let ((_%$%e137787137824%_
                                                              (gx#stx-e
                                                               _%$%hd137785137818%_)))
                                                         (if (equal? _%$%e137787137824%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             'template:)
                     (if (gx#stx-pair? _%$%tl137786137821%_)
                         (let ((_%$%e137788137828%_
                                (gx#syntax-e _%$%tl137786137821%_)))
                           (let ((_%$%tl137790137835%_
                                  (##cdr _%$%e137788137828%_))
                                 (_%$%hd137789137832%_
                                  (##car _%$%e137788137828%_)))
                             (if (gx#stx-null? _%$%tl137790137835%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont159618159619%_))
                                 (let ()
                                   (declare (not safe))
                                   (_%__kont159620159621%_)))))
                         (let ()
                           (declare (not safe))
                           (_%__kont159620159621%_)))
                     (let () (declare (not safe)) (_%__kont159620159621%_))))
               (let () (declare (not safe)) (_%__kont159620159621%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont159620159621%_)))))))
                                  (declare (not safe))
                                  (_%wrap134628%_ __tmp163172))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g137664137691%_ _%$%g137665137695%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g137664137691%_ _%$%g137665137695%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g137664137691%_ _%$%g137665137695%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g137664137691%_
                                                   _%$%g137665137695%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g137664137691%_
                                           _%$%g137665137695%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g137664137691%_ _%$%g137665137695%_)))))
                         (__tmp163175
                          (list (cons _%slot137652%_ _%contract137661%_)
                                _%slot137652%_
                                _%setf137654%_
                                (gx#stx-identifier
                                 _%setf137654%_
                                 '"@"
                                 _%setf137654%_)
                                (gx#stx-identifier
                                 _%rawsetf137655%_
                                 '"&"
                                 _%rawsetf137655%_))))
                    (declare (not safe))
                    (_%$%g137663137888%_ __tmp163175))
                  '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g137891137896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g137892137899%_)
                   (cons _%$%g137891137896%_ _%$%g137892137899%_))
                 (foldr (lambda (_%$%g137893137902%_ _%$%g137894137905%_)
                          (cons _%$%g137893137902%_ _%$%g137894137905%_))
                        '()
                        _%$%mixin-slot135406135444%_)
                 _%$%slot135061135099%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g137907137912%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g137908137915%_)
                   (cons _%$%g137907137912%_ _%$%g137908137915%_))
                 (foldr (lambda (_%$%g137909137918%_ _%$%g137910137921%_)
                          (cons _%$%g137909137918%_ _%$%g137910137921%_))
                        '()
                        _%$%mixin-setf135544135582%_)
                 _%$%setf135268135306%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (foldr (lambda (_%$%g137923137928%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g137924137931%_)
                   (cons _%$%g137923137928%_ _%$%g137924137931%_))
                 (foldr (lambda (_%$%g137925137934%_ _%$%g137926137937%_)
                          (cons _%$%g137925137934%_ _%$%g137926137937%_))
                        '()
                        _%$%mixin-rawsetf135613135651%_)
                 _%$%rawsetf135337135375%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (declare (not safe))
                               (_%$%g137123137648%_ __tmp163171))))
                          (__tmp163176
                           (if (or _%abstract?136274%_
                                   (gx#stx-e _%$%g136467136478%_))
                               (cons (gx#datum->syntax '#f 'begin) '())
                               (if (and _%struct?134899%_
                                        (zero? (hash-length
                                                _%slot-default-table134876%_)))
                                   (let* ((_%$%g137952137967%_
                                           (lambda (_%$%g137953137963%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g137953137963%_)))
                                          (_%$%g137951138021%_
                                           (lambda (_%$%g137953137971%_)
                                             (if (gx#stx-pair?
                                                  _%$%g137953137971%_)
                                                 (let ((_%$%e137956137974%_
                                                        (gx#syntax-e
                                                         _%$%g137953137971%_)))
                                                   (let ((_%$%hd137957137978%_
                                                          (##car _%$%e137956137974%_))
                                                         (_%$%tl137958137981%_
                                                          (##cdr _%$%e137956137974%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl137958137981%_)
                                                         (let ((_%$%e137959137984%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl137958137981%_)))
                   (let ((_%$%hd137960137988%_ (##car _%$%e137959137984%_))
                         (_%$%tl137961137991%_ (##cdr _%$%e137959137984%_)))
                     (if (gx#stx-null? _%$%tl137961137991%_)
                         (let ((__tmp163177
                                (cons (gx#datum->syntax '#f 'def/c)
                                      (cons (cons _%$%g134967134978%_
                                                  _%$%hd137957137978%_)
                                            (cons (gx#datum->syntax '#f '=>)
                                                  (cons _%$%g134903134914%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin-annotation)
                            (cons (cons (gx#datum->syntax '#f '@type)
                                        (cons _%$%hd137960137988%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##structure)
                                              (cons _%$%hd137960137988%_
                                                    (foldr (lambda (_%$%g138012138015%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g138013138018%_)
                     (cons _%$%g138012138015%_ _%$%g138013138018%_))
                   '()
                   _%$%ordered-slot135130135168%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (declare (not safe))
                           (_%wrap134628%_ __tmp163177))
                         (let ()
                           (declare (not safe))
                           (_%$%g137952137967%_ _%$%g137953137971%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g137952137967%_ _%$%g137953137971%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g137952137967%_
                                                    _%$%g137953137971%_)))))
                                          (__tmp163178
                                           (list (foldr (lambda (_%slot138025%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r138027%_)
                  (let ((_%$e138029%_
                         (hash-get
                          _%slot-contract-table134873%_
                          (gx#stx-e _%slot138025%_))))
                    (if _%$e138029%_
                        (let* ((_%$%g138036138060%_
                                (lambda (_%$%g138037138056%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g138037138056%_)))
                               (_%$%g138035138148%_
                                (lambda (_%$%g138037138064%_)
                                  (if (gx#stx-pair? _%$%g138037138064%_)
                                      (let ((_%$%e138040138067%_
                                             (gx#syntax-e
                                              _%$%g138037138064%_)))
                                        (let ((_%$%hd138041138071%_
                                               (##car _%$%e138040138067%_))
                                              (_%$%tl138042138074%_
                                               (##cdr _%$%e138040138067%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl138042138074%_)
                                              (let ((_%$%e138043138077%_
                                                     (gx#syntax-e
                                                      _%$%tl138042138074%_)))
                                                (let ((_%$%hd138044138081%_
                                                       (##car _%$%e138043138077%_))
                                                      (_%$%tl138045138084%_
                                                       (##cdr _%$%e138043138077%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd138044138081%_)
                                                      (let ((_g163179_
                                                             (gx#syntax-split-splice
                                                              _%$%hd138044138081%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g163180_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g163179_)
                             (##values-length _g163179_)
                             1)))
                    (if (not (##fx= _g163180_ 2))
                        (error "Context expects 2 values" _g163180_)))
                  (let ((_%$%target138046138087%_ (##values-ref _g163179_ 0))
                        (_%$%tl138048138090%_ (##values-ref _g163179_ 1)))
                    (if (gx#stx-null? _%$%tl138048138090%_)
                        (letrec ((_%$%loop138049138093%_
                                  (lambda (_%$%hd138047138097%_
                                           _%$%contract138053138100%_)
                                    (if (gx#stx-pair? _%$%hd138047138097%_)
                                        (let ((_%$%e138050138102%_
                                               (gx#syntax-e
                                                _%$%hd138047138097%_)))
                                          (let ((_%$%lp-hd138051138106%_
                                                 (##car _%$%e138050138102%_))
                                                (_%$%lp-tl138052138109%_
                                                 (##cdr _%$%e138050138102%_)))
                                            (let ((__tmp163181
                                                   (cons _%$%lp-hd138051138106%_
                                                         _%$%contract138053138100%_)))
                                              (declare (not safe))
                                              (_%$%loop138049138093%_
                                               _%$%lp-tl138052138109%_
                                               __tmp163181))))
                                        (let ((_%$%contract138054138112%_
                                               (reverse _%$%contract138053138100%_)))
                                          (if (gx#stx-null?
                                               _%$%tl138045138084%_)
                                              (cons (cons _%$%hd138041138071%_
                                                          (foldr (lambda (_%$%g138139138142%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g138140138145%_)
                           (cons _%$%g138139138142%_ _%$%g138140138145%_))
                         '()
                         _%$%contract138054138112%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%r138027%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138036138060%_
                                                 _%$%g138037138064%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop138049138093%_
                             _%$%target138046138087%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g138036138060%_ _%$%g138037138064%_))))))
              (let ()
                (declare (not safe))
                (_%$%g138036138060%_ _%$%g138037138064%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138036138060%_
                                                 _%$%g138037138064%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g138036138060%_
                                         _%$%g138037138064%_)))))
                               (__tmp163182
                                (list _%slot138025%_ _%$e138029%_)))
                          (declare (not safe))
                          (_%$%g138035138148%_ __tmp163182))
                        (cons _%slot138025%_ _%r138027%_))))
                '()
                (foldr (lambda (_%$%g138153138156%_ _%$%g138154138159%_)
                         (cons _%$%g138153138156%_ _%$%g138154138159%_))
                       '()
                       _%$%ordered-slot135130135168%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#core-quote-syntax
                                                  _%$%g134939134950%_))))
                                     (declare (not safe))
                                     (_%$%g137951138021%_ __tmp163178))
                                   (let* ((_%$%g138164138179%_
                                           (lambda (_%$%g138165138175%_)
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g138165138175%_)))
                                          (_%$%g138163138232%_
                                           (lambda (_%$%g138165138183%_)
                                             (if (gx#stx-pair?
                                                  _%$%g138165138183%_)
                                                 (let ((_%$%e138168138186%_
                                                        (gx#syntax-e
                                                         _%$%g138165138183%_)))
                                                   (let ((_%$%hd138169138190%_
                                                          (##car _%$%e138168138186%_))
                                                         (_%$%tl138170138193%_
                                                          (##cdr _%$%e138168138186%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl138170138193%_)
                                                         (let ((_%$%e138171138196%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl138170138193%_)))
                   (let ((_%$%hd138172138200%_ (##car _%$%e138171138196%_))
                         (_%$%tl138173138203%_ (##cdr _%$%e138171138196%_)))
                     (if (gx#stx-null? _%$%tl138173138203%_)
                         (let ((__tmp163183
                                (cons (gx#datum->syntax '#f 'def/c)
                                      (cons (cons _%$%g134967134978%_
                                                  _%$%hd138169138190%_)
                                            (cons (gx#datum->syntax '#f '=>)
                                                  (cons _%$%g134903134914%_
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'begin-annotation)
                            (cons (cons (gx#datum->syntax '#f '@type)
                                        (cons _%$%hd138172138200%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##structure)
                                              (cons _%$%hd138172138200%_
                                                    (foldr (lambda (_%$%g138223138226%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g138224138229%_)
                     (cons _%$%g138223138226%_ _%$%g138224138229%_))
                   '()
                   _%$%ordered-slot135130135168%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (declare (not safe))
                           (_%wrap134628%_ __tmp163183))
                         (let ()
                           (declare (not safe))
                           (_%$%g138164138179%_ _%$%g138165138183%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g138164138179%_ _%$%g138165138183%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g138164138179%_
                                                    _%$%g138165138183%_)))))
                                          (__tmp163184
                                           (list (foldr (lambda (_%slot138236%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%r138238%_)
                  (let* ((_%default138240%_
                          (hash-get
                           _%slot-default-table134876%_
                           (gx#stx-e _%slot138236%_)))
                         (_%$e138243%_
                          (hash-get
                           _%slot-contract-table134873%_
                           (gx#stx-e _%slot138236%_))))
                    (if _%$e138243%_
                        (let* ((_%$%g138250138287%_
                                (lambda (_%$%g138251138283%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g138251138283%_)))
                               (_%$%g138249138430%_
                                (lambda (_%$%g138251138291%_)
                                  (if (gx#stx-pair? _%$%g138251138291%_)
                                      (let ((_%$%e138255138294%_
                                             (gx#syntax-e
                                              _%$%g138251138291%_)))
                                        (let ((_%$%hd138256138298%_
                                               (##car _%$%e138255138294%_))
                                              (_%$%tl138257138301%_
                                               (##cdr _%$%e138255138294%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl138257138301%_)
                                              (let ((_%$%e138258138304%_
                                                     (gx#syntax-e
                                                      _%$%tl138257138301%_)))
                                                (let ((_%$%hd138259138308%_
                                                       (##car _%$%e138258138304%_))
                                                      (_%$%tl138260138311%_
                                                       (##cdr _%$%e138258138304%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd138259138308%_)
                                                      (let ((_g163185_
                                                             (gx#syntax-split-splice
                                                              _%$%hd138259138308%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g163186_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g163185_)
                             (##values-length _g163185_)
                             1)))
                    (if (not (##fx= _g163186_ 2))
                        (error "Context expects 2 values" _g163186_)))
                  (let ((_%$%target138261138314%_ (##values-ref _g163185_ 0))
                        (_%$%tl138263138317%_ (##values-ref _g163185_ 1)))
                    (if (gx#stx-null? _%$%tl138263138317%_)
                        (letrec ((_%$%loop138264138320%_
                                  (lambda (_%$%hd138262138324%_
                                           _%$%contract138268138327%_)
                                    (if (gx#stx-pair? _%$%hd138262138324%_)
                                        (let ((_%$%e138265138329%_
                                               (gx#syntax-e
                                                _%$%hd138262138324%_)))
                                          (let ((_%$%lp-hd138266138333%_
                                                 (##car _%$%e138265138329%_))
                                                (_%$%lp-tl138267138336%_
                                                 (##cdr _%$%e138265138329%_)))
                                            (let ((__tmp163187
                                                   (cons _%$%lp-hd138266138333%_
                                                         _%$%contract138268138327%_)))
                                              (declare (not safe))
                                              (_%$%loop138264138320%_
                                               _%$%lp-tl138267138336%_
                                               __tmp163187))))
                                        (let ((_%$%contract138269138339%_
                                               (reverse _%$%contract138268138327%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl138260138311%_)
                                              (let ((_%$%e138270138342%_
                                                     (gx#syntax-e
                                                      _%$%tl138260138311%_)))
                                                (let ((_%$%hd138271138346%_
                                                       (##car _%$%e138270138342%_))
                                                      (_%$%tl138272138349%_
                                                       (##cdr _%$%e138270138342%_)))
                                                  (if (gx#stx-pair/null?
                                                       _%$%hd138271138346%_)
                                                      (let ((_g163188_
                                                             (gx#syntax-split-splice
                                                              _%$%hd138271138346%_
                                                              '0)))
                                                        (begin
                                                          (let ((_g163189_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (if (##values? _g163188_)
                             (##values-length _g163188_)
                             1)))
                    (if (not (##fx= _g163189_ 2))
                        (error "Context expects 2 values" _g163189_)))
                  (let ((_%$%target138273138352%_ (##values-ref _g163188_ 0))
                        (_%$%tl138275138355%_ (##values-ref _g163188_ 1)))
                    (if (gx#stx-null? _%$%tl138275138355%_)
                        (letrec ((_%$%loop138276138358%_
                                  (lambda (_%$%hd138274138362%_
                                           _%$%default138280138365%_)
                                    (if (gx#stx-pair? _%$%hd138274138362%_)
                                        (let ((_%$%e138277138367%_
                                               (gx#syntax-e
                                                _%$%hd138274138362%_)))
                                          (let ((_%$%lp-hd138278138371%_
                                                 (##car _%$%e138277138367%_))
                                                (_%$%lp-tl138279138374%_
                                                 (##cdr _%$%e138277138367%_)))
                                            (let ((__tmp163190
                                                   (cons _%$%lp-hd138278138371%_
                                                         _%$%default138280138365%_)))
                                              (declare (not safe))
                                              (_%$%loop138276138358%_
                                               _%$%lp-tl138279138374%_
                                               __tmp163190))))
                                        (let ((_%$%default138281138377%_
                                               (reverse _%$%default138280138365%_)))
                                          (if (gx#stx-null?
                                               _%$%tl138272138349%_)
                                              (cons (symbol->keyword
                                                     (gx#stx-e
                                                      _%$%hd138256138298%_))
                                                    (cons (cons _%$%hd138256138298%_
                                                                (foldr (lambda (_%$%g138413138418%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        _%$%g138414138421%_)
                                 (cons _%$%g138413138418%_
                                       _%$%g138414138421%_))
                               (foldr (lambda (_%$%g138415138424%_
                                               _%$%g138416138427%_)
                                        (cons _%$%g138415138424%_
                                              _%$%g138416138427%_))
                                      '()
                                      _%$%default138281138377%_)
                               _%$%contract138269138339%_))
                  _%r138238%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138250138287%_
                                                 _%$%g138251138291%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop138276138358%_
                             _%$%target138273138352%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g138250138287%_ _%$%g138251138291%_))))))
              (let ()
                (declare (not safe))
                (_%$%g138250138287%_ _%$%g138251138291%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138250138287%_
                                                 _%$%g138251138291%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop138264138320%_
                             _%$%target138261138314%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g138250138287%_ _%$%g138251138291%_))))))
              (let ()
                (declare (not safe))
                (_%$%g138250138287%_ _%$%g138251138291%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g138250138287%_
                                                 _%$%g138251138291%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g138250138287%_
                                         _%$%g138251138291%_)))))
                               (__tmp163191
                                (list _%slot138236%_
                                      _%$e138243%_
                                      (if _%default138240%_
                                          (cons ':=
                                                (cons _%default138240%_ '()))
                                          '()))))
                          (declare (not safe))
                          (_%$%g138249138430%_ __tmp163191))
                        (cons (symbol->keyword (gx#stx-e _%slot138236%_))
                              (cons (cons _%slot138236%_
                                          (cons _%default138240%_ '()))
                                    _%r138238%_)))))
                '()
                (foldr (lambda (_%$%g138435138438%_ _%$%g138436138441%_)
                         (cons _%$%g138435138438%_ _%$%g138436138441%_))
                       '()
                       _%$%ordered-slot135130135168%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#core-quote-syntax
                                                  _%$%g134939134950%_))))
                                     (declare (not safe))
                                     (_%$%g138163138232%_ __tmp163184))))))
                     (declare (not safe))
                     (_%$%g137095137940%_ __tmp163176))))
                (__tmp163192
                 (let ((__tmp163193
                        (cons (gx#datum->syntax '#f 'defsyntax)
                              (cons _%$%g134903134914%_
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'make-class-type-info)
                                                (cons 'id:
                                                      (cons _%$%g136523136534%_
                                                            (cons 'name:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g136551136562%_
                                (cons 'type-identifier:
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g134903134914%_
                                                        '()))
                                            (cons 'slots:
                                                  (cons _%$%g136607136618%_
                                                        (cons 'ordered-slots:
                                                              (cons _%$%g136635136646%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons 'super:
                                  (cons _%$%g136579136590%_
                                        (cons 'struct?:
                                              (cons _%$%g136747136758%_
                                                    (cons 'final?:
                                                          (cons _%$%g136775136786%_
                                                                (cons 'metaclass:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g136803136814%_
                                    (cons 'constructor-method:
                                          (cons _%$%g136831136842%_
                                                (cons 'type-descriptor:
                                                      (cons _%$%g136859136870%_
                                                            (cons 'constructor:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g136887136898%_
                                (cons 'predicate:
                                      (cons _%$%g136915136926%_
                                            (cons 'accessors:
                                                  (cons _%$%g136943136954%_
                                                        (cons 'mutators:
                                                              (cons _%$%g136999137010%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons 'unchecked-accessors:
                                  (cons _%$%g136971136982%_
                                        (cons 'unchecked-mutators:
                                              (cons _%$%g137040137051%_
                                                    (cons 'slot-types:
                                                          (cons _%$%g136663136674%_
                                                                (cons 'slot-contracts:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%g136691136702%_
                                    (cons 'slot-defaults:
                                          (cons _%$%g136719136730%_
                                                '())))))))))))))))))))))))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))))
                   (declare (not safe))
                   (_%wrap134628%_ __tmp163193))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g137067138444%_
                                                    __tmp163192))))
                                              (__tmp163194
                                               (let* ((_%$%g138452138485%_
                                                       (lambda (_%$%g138453138481%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g138453138481%_)))
                                                      (_%$%g138451138610%_
                                                       (lambda (_%$%g138453138489%_)
                                                         (if (gx#stx-pair?
                                                              _%$%g138453138489%_)
                                                             (let ((_%$%e138456138492%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%g138453138489%_)))
                       (let ((_%$%hd138457138496%_ (##car _%$%e138456138492%_))
                             (_%$%tl138458138499%_
                              (##cdr _%$%e138456138492%_)))
                         (if (gx#stx-pair/null? _%$%hd138457138496%_)
                             (let ((_g163195_
                                    (gx#syntax-split-splice
                                     _%$%hd138457138496%_
                                     '0)))
                               (begin
                                 (let ((_g163196_
                                        (if (##values? _g163195_)
                                            (##values-length _g163195_)
                                            1)))
                                   (if (not (##fx= _g163196_ 2))
                                       (error "Context expects 2 values"
                                              _g163196_)))
                                 (let ((_%$%target138459138502%_
                                        (##values-ref _g163195_ 0))
                                       (_%$%tl138461138505%_
                                        (##values-ref _g163195_ 1)))
                                   (if (gx#stx-null? _%$%tl138461138505%_)
                                       (letrec ((_%$%loop138462138508%_
                                                 (lambda (_%$%hd138460138512%_
                                                          _%$%slot-usetf138466138515%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd138460138512%_)
                                                       (let ((_%$%e138463138517%_
                                                              (gx#syntax-e
                                                               _%$%hd138460138512%_)))
                                                         (let ((_%$%lp-hd138464138521%_
                                                                (##car _%$%e138463138517%_))
                                                               (_%$%lp-tl138465138524%_
                                                                (##cdr _%$%e138463138517%_)))
                                                           (let ((__tmp163197
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd138464138521%_
                                _%$%slot-usetf138466138515%_)))
                     (declare (not safe))
                     (_%$%loop138462138508%_
                      _%$%lp-tl138465138524%_
                      __tmp163197))))
               (let ((_%$%slot-usetf138467138527%_
                      (reverse _%$%slot-usetf138466138515%_)))
                 (if (gx#stx-pair? _%$%tl138458138499%_)
                     (let ((_%$%e138468138530%_
                            (gx#syntax-e _%$%tl138458138499%_)))
                       (let ((_%$%hd138469138534%_ (##car _%$%e138468138530%_))
                             (_%$%tl138470138537%_
                              (##cdr _%$%e138468138530%_)))
                         (if (gx#stx-pair/null? _%$%hd138469138534%_)
                             (let ((_g163198_
                                    (gx#syntax-split-splice
                                     _%$%hd138469138534%_
                                     '0)))
                               (begin
                                 (let ((_g163199_
                                        (if (##values? _g163198_)
                                            (##values-length _g163198_)
                                            1)))
                                   (if (not (##fx= _g163199_ 2))
                                       (error "Context expects 2 values"
                                              _g163199_)))
                                 (let ((_%$%target138471138540%_
                                        (##values-ref _g163198_ 0))
                                       (_%$%tl138473138543%_
                                        (##values-ref _g163198_ 1)))
                                   (if (gx#stx-null? _%$%tl138473138543%_)
                                       (letrec ((_%$%loop138474138546%_
                                                 (lambda (_%$%hd138472138550%_
                                                          _%$%mixin-slot-usetf138478138553%_)
                                                   (if (gx#stx-pair?
                                                        _%$%hd138472138550%_)
                                                       (let ((_%$%e138475138555%_
                                                              (gx#syntax-e
                                                               _%$%hd138472138550%_)))
                                                         (let ((_%$%lp-hd138476138559%_
                                                                (##car _%$%e138475138555%_))
                                                               (_%$%lp-tl138477138562%_
                                                                (##cdr _%$%e138475138555%_)))
                                                           (let ((__tmp163200
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%lp-hd138476138559%_
                                _%$%mixin-slot-usetf138478138553%_)))
                     (declare (not safe))
                     (_%$%loop138474138546%_
                      _%$%lp-tl138477138562%_
                      __tmp163200))))
               (let ((_%$%mixin-slot-usetf138479138565%_
                      (reverse _%$%mixin-slot-usetf138478138553%_)))
                 (if (gx#stx-null? _%$%tl138470138537%_)
                     (cons (gx#datum->syntax '#f '@list)
                           (foldr (lambda (_%$%g138593138598%_
                                           _%$%g138594138601%_)
                                    (cons _%$%g138593138598%_
                                          _%$%g138594138601%_))
                                  (foldr (lambda (_%$%g138595138604%_
                                                  _%$%g138596138607%_)
                                           (cons _%$%g138595138604%_
                                                 _%$%g138596138607%_))
                                         '()
                                         _%$%mixin-slot-usetf138479138565%_)
                                  _%$%slot-usetf138467138527%_))
                     (let ()
                       (declare (not safe))
                       (_%$%g138452138485%_ _%$%g138453138489%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop138474138546%_
                                            _%$%target138471138540%_
                                            '())))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g138452138485%_
                                          _%$%g138453138489%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%g138452138485%_ _%$%g138453138489%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g138452138485%_ _%$%g138453138489%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop138462138508%_
                                            _%$%target138459138502%_
                                            '())))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g138452138485%_
                                          _%$%g138453138489%_))))))
                             (let ()
                               (declare (not safe))
                               (_%$%g138452138485%_ _%$%g138453138489%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g138452138485%_ _%$%g138453138489%_)))))
              (__tmp163201
               (list (map _%map-slot-usetf137036%_
                          (foldr (lambda (_%$%g138613138616%_
                                          _%$%g138614138619%_)
                                   (cons _%$%g138613138616%_
                                         _%$%g138614138619%_))
                                 '()
                                 _%$%slot135061135099%_)
                          (foldr (lambda (_%$%g138621138624%_
                                          _%$%g138622138627%_)
                                   (cons _%$%g138621138624%_
                                         _%$%g138622138627%_))
                                 '()
                                 _%$%usetf135751135789%_)
                          (foldr (lambda (_%$%g138629138632%_
                                          _%$%g138630138635%_)
                                   (cons _%$%g138629138632%_
                                         _%$%g138630138635%_))
                                 '()
                                 _%$%rawsetf135337135375%_))
                     (map _%map-slot-usetf137036%_
                          (foldr (lambda (_%$%g138637138640%_
                                          _%$%g138638138643%_)
                                   (cons _%$%g138637138640%_
                                         _%$%g138638138643%_))
                                 '()
                                 _%$%mixin-slot135406135444%_)
                          (foldr (lambda (_%$%g138645138648%_
                                          _%$%g138646138651%_)
                                   (cons _%$%g138645138648%_
                                         _%$%g138646138651%_))
                                 '()
                                 _%$%mixin-usetf135889135927%_)
                          (foldr (lambda (_%$%g138653138656%_
                                          _%$%g138654138659%_)
                                   (cons _%$%g138653138656%_
                                         _%$%g138654138659%_))
                                 '()
                                 _%$%mixin-rawsetf135613135651%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g138451138610%_
                                                  __tmp163201))))
                                         (declare (not safe))
                                         (_%$%g137038138448%_ __tmp163194))))
                                    (__tmp163202
                                     (cons (gx#datum->syntax '#f '@list)
                                           (begin
                                             (gx#syntax-check-splice-targets
                                              _%$%setf135268135306%_
                                              _%$%slot135061135099%_)
                                             (foldr (lambda (_%$%g138665138672%_
                                                             _%$%g138666138675%_
                                                             _%$%g138667138677%_)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '@list)
                          (cons (cons (gx#datum->syntax '#f 'quote)
                                      (cons _%$%g138666138675%_ '()))
                                (cons '::
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'quote-syntax)
                                                  (cons _%$%g138665138672%_
                                                        '()))
                                            '()))))
                    _%$%g138667138677%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (begin
                                                      (gx#syntax-check-splice-targets
                                                       _%$%mixin-setf135544135582%_
                                                       _%$%mixin-slot135406135444%_)
                                                      (foldr (lambda (_%$%g138668138680%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g138669138683%_
                              _%$%g138670138685%_)
                       (cons (cons (gx#datum->syntax '#f '@list)
                                   (cons (cons (gx#datum->syntax '#f 'quote)
                                               (cons _%$%g138669138683%_ '()))
                                         (cons '::
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'quote-syntax)
                                                           (cons _%$%g138668138680%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))
                             _%$%g138670138685%_))
                     '()
                     _%$%mixin-setf135544135582%_
                     _%$%mixin-slot135406135444%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%$%setf135268135306%_
                                                    _%$%slot135061135099%_)))))
                               (declare (not safe))
                               (_%$%g136997138662%_ __tmp163202))))
                          (__tmp163203
                           (cons (gx#datum->syntax '#f '@list)
                                 (begin
                                   (gx#syntax-check-splice-targets
                                    _%$%ugetf135682135720%_
                                    _%$%slot135061135099%_)
                                   (foldr (lambda (_%$%g138691138698%_
                                                   _%$%g138692138701%_
                                                   _%$%g138693138703%_)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '@list)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%g138692138701%_ '()))
                      (cons '::
                            (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                        (cons _%$%g138691138698%_ '()))
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%$%g138693138703%_))
                                          (begin
                                            (gx#syntax-check-splice-targets
                                             _%$%mixin-ugetf135820135858%_
                                             _%$%mixin-slot135406135444%_)
                                            (foldr (lambda (_%$%g138694138706%_
                                                            _%$%g138695138709%_
                                                            _%$%g138696138711%_)
                                                     (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '@list)
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%g138695138709%_ '()))
                               (cons '::
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'quote-syntax)
                                                 (cons _%$%g138694138706%_
                                                       '()))
                                           '()))))
                   _%$%g138696138711%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()
                                                   _%$%mixin-ugetf135820135858%_
                                                   _%$%mixin-slot135406135444%_))
                                          _%$%ugetf135682135720%_
                                          _%$%slot135061135099%_)))))
                     (declare (not safe))
                     (_%$%g136969138688%_ __tmp163203))))
                (__tmp163204
                 (cons (gx#datum->syntax '#f '@list)
                       (begin
                         (gx#syntax-check-splice-targets
                          _%$%getf135199135237%_
                          _%$%slot135061135099%_)
                         (foldr (lambda (_%$%g138717138724%_
                                         _%$%g138718138727%_
                                         _%$%g138719138729%_)
                                  (cons (cons (gx#datum->syntax '#f '@list)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%g138718138727%_
                                                                '()))
                                                    (cons '::
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote-syntax)
                              (cons _%$%g138717138724%_ '()))
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        _%$%g138719138729%_))
                                (begin
                                  (gx#syntax-check-splice-targets
                                   _%$%mixin-getf135475135513%_
                                   _%$%mixin-slot135406135444%_)
                                  (foldr (lambda (_%$%g138720138732%_
                                                  _%$%g138721138735%_
                                                  _%$%g138722138737%_)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote)
                           (cons _%$%g138721138735%_ '()))
                     (cons '::
                           (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                       (cons _%$%g138720138732%_ '()))
                                 '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 _%$%g138722138737%_))
                                         '()
                                         _%$%mixin-getf135475135513%_
                                         _%$%mixin-slot135406135444%_))
                                _%$%getf135199135237%_
                                _%$%slot135061135099%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136941138714%_
                                                    __tmp163204))))
                                              (__tmp163205
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'quote-syntax)
                                                     (cons _%$%g134995135006%_
                                                           '()))))
                                         (declare (not safe))
                                         (_%$%g136913138740%_ __tmp163205))))
                                    (__tmp163206
                                     (if _%abstract?136274%_
                                         '#f
                                         (cons (gx#datum->syntax
                                                '#f
                                                'quote-syntax)
                                               (cons _%$%g134967134978%_
                                                     '())))))
                               (declare (not safe))
                               (_%$%g136885138744%_ __tmp163206))))
                          (__tmp163207
                           (cons (gx#datum->syntax '#f 'quote-syntax)
                                 (cons _%$%g134939134950%_ '()))))
                     (declare (not safe))
                     (_%$%g136857138748%_ __tmp163207))))
                (__tmp163208
                 (if (null? _%type-constructor136271%_)
                     '#f
                     (let* ((_%$%g138756138771%_
                             (lambda (_%$%g138757138767%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g138757138767%_)))
                            (_%$%g138755138819%_
                             (lambda (_%$%g138757138775%_)
                               (if (gx#stx-pair? _%$%g138757138775%_)
                                   (let ((_%$%e138759138778%_
                                          (gx#syntax-e _%$%g138757138775%_)))
                                     (let ((_%$%hd138760138782%_
                                            (##car _%$%e138759138778%_))
                                           (_%$%tl138761138785%_
                                            (##cdr _%$%e138759138778%_)))
                                       (if (gx#stx-datum? _%$%hd138760138782%_)
                                           (let ((_%$%e138762138788%_
                                                  (gx#stx-e
                                                   _%$%hd138760138782%_)))
                                             (if (equal? _%$%e138762138788%_
                                                         'constructor:)
                                                 (if (gx#stx-pair?
                                                      _%$%tl138761138785%_)
                                                     (let ((_%$%e138763138792%_
                                                            (gx#syntax-e
                                                             _%$%tl138761138785%_)))
                                                       (let ((_%$%hd138764138796%_
                                                              (##car _%$%e138763138792%_))
                                                             (_%$%tl138765138799%_
                                                              (##cdr _%$%e138763138792%_)))
                                                         (if (gx#stx-null?
                                                              _%$%tl138765138799%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote)
                           (cons _%$%hd138764138796%_ '()))
                     (let ()
                       (declare (not safe))
                       (_%$%g138756138771%_ _%$%g138757138775%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g138756138771%_
                                                        _%$%g138757138775%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g138756138771%_
                                                    _%$%g138757138775%_))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g138756138771%_
                                              _%$%g138757138775%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g138756138771%_
                                      _%$%g138757138775%_))))))
                       (declare (not safe))
                       (_%$%g138755138819%_ _%type-constructor136271%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136829138752%_
                                                    __tmp163208))))
                                              (__tmp163209
                                               (if _%metaclass136378%_
                                                   (let* ((_%$%g138827138835%_
                                                           (lambda (_%$%g138828138831%_)
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g138828138831%_)))
                                                          (_%$%g138826138854%_
                                                           (lambda (_%$%g138828138839%_)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'quote-syntax)
                           (cons _%$%g138828138839%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g138826138854%_
                                                      _%metaclass136378%_))
                                                   '#f)))
                                         (declare (not safe))
                                         (_%$%g136801138823%_ __tmp163209)))))
                               (declare (not safe))
                               (_%$%g136773138858%_ _%final?136381%_)))))
                     (declare (not safe))
                     (_%$%g136745138862%_ _%struct?134899%_))))
                (__tmp163210
                 (let* ((_%$%g138870138893%_
                         (lambda (_%$%g138871138889%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g138871138889%_)))
                        (_%$%g138869138969%_
                         (lambda (_%$%g138871138897%_)
                           (if (gx#stx-pair/null? _%$%g138871138897%_)
                               (let ((_g163211_
                                      (gx#syntax-split-splice
                                       _%$%g138871138897%_
                                       '0)))
                                 (begin
                                   (let ((_g163212_
                                          (if (##values? _g163211_)
                                              (##values-length _g163211_)
                                              1)))
                                     (if (not (##fx= _g163212_ 2))
                                         (error "Context expects 2 values"
                                                _g163212_)))
                                   (let ((_%$%target138874138900%_
                                          (##values-ref _g163211_ 0))
                                         (_%$%tl138876138903%_
                                          (##values-ref _g163211_ 1)))
                                     (if (gx#stx-null? _%$%tl138876138903%_)
                                         (letrec ((_%$%loop138877138906%_
                                                   (lambda (_%$%hd138875138910%_
                                                            _%$%default138881138913%_
                                                            _%$%slot138882138914%_)
                                                     (if (gx#stx-pair?
                                                          _%$%hd138875138910%_)
                                                         (let ((_%$%e138878138916%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd138875138910%_)))
                   (let ((_%$%lp-hd138879138920%_ (##car _%$%e138878138916%_))
                         (_%$%lp-tl138880138923%_ (##cdr _%$%e138878138916%_)))
                     (if (gx#stx-pair? _%$%lp-hd138879138920%_)
                         (let ((_%$%e138885138926%_
                                (gx#syntax-e _%$%lp-hd138879138920%_)))
                           (let ((_%$%hd138886138930%_
                                  (##car _%$%e138885138926%_))
                                 (_%$%tl138887138933%_
                                  (##cdr _%$%e138885138926%_)))
                             (let ((__tmp163214
                                    (cons _%$%tl138887138933%_
                                          _%$%default138881138913%_))
                                   (__tmp163213
                                    (cons _%$%hd138886138930%_
                                          _%$%slot138882138914%_)))
                               (declare (not safe))
                               (_%$%loop138877138906%_
                                _%$%lp-tl138880138923%_
                                __tmp163214
                                __tmp163213))))
                         (let ()
                           (declare (not safe))
                           (_%$%g138870138893%_ _%$%g138871138897%_)))))
                 (let ((_%$%default138883138936%_
                        (reverse _%$%default138881138913%_))
                       (_%$%slot138884138938%_
                        (reverse _%$%slot138882138914%_)))
                   (cons (gx#datum->syntax '#f '@list)
                         (begin
                           (gx#syntax-check-splice-targets
                            _%$%default138883138936%_
                            _%$%slot138884138938%_)
                           (foldr (lambda (_%$%g138957138961%_
                                           _%$%g138958138964%_
                                           _%$%g138959138966%_)
                                    (cons (cons (gx#datum->syntax '#f '@list)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%g138958138964%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons '::
                    (cons (cons (gx#datum->syntax '#f 'quote)
                                (cons _%$%g138957138961%_ '()))
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          _%$%g138959138966%_))
                                  '()
                                  _%$%default138883138936%_
                                  _%$%slot138884138938%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop138877138906%_
                                              _%$%target138874138900%_
                                              '()
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g138870138893%_
                                            _%$%g138871138897%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g138870138893%_ _%$%g138871138897%_)))))
                        (__tmp163215
                         (hash->list _%slot-default-table134876%_)))
                   (declare (not safe))
                   (_%$%g138869138969%_ __tmp163215))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136717138866%_
                                                    __tmp163210))))
                                              (__tmp163216
                                               (let* ((_%$%g138977139000%_
                                                       (lambda (_%$%g138978138996%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g138978138996%_)))
                                                      (_%$%g138976139162%_
                                                       (lambda (_%$%g138978139004%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g138978139004%_)
                                                             (let ((_g163217_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g138978139004%_ '0)))
                       (begin
                         (let ((_g163218_
                                (if (##values? _g163217_)
                                    (##values-length _g163217_)
                                    1)))
                           (if (not (##fx= _g163218_ 2))
                               (error "Context expects 2 values" _g163218_)))
                         (let ((_%$%target138981139007%_
                                (##values-ref _g163217_ 0))
                               (_%$%tl138983139010%_
                                (##values-ref _g163217_ 1)))
                           (if (gx#stx-null? _%$%tl138983139010%_)
                               (letrec ((_%$%loop138984139013%_
                                         (lambda (_%$%hd138982139017%_
                                                  _%$%contract138988139020%_
                                                  _%$%slot138989139021%_)
                                           (if (gx#stx-pair?
                                                _%$%hd138982139017%_)
                                               (let ((_%$%e138985139023%_
                                                      (gx#syntax-e
                                                       _%$%hd138982139017%_)))
                                                 (let ((_%$%lp-hd138986139027%_
                                                        (##car _%$%e138985139023%_))
                                                       (_%$%lp-tl138987139030%_
                                                        (##cdr _%$%e138985139023%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%lp-hd138986139027%_)
                                                       (let ((_%$%e138992139033%_
                                                              (gx#syntax-e
                                                               _%$%lp-hd138986139027%_)))
                                                         (let ((_%$%hd138993139037%_
                                                                (##car _%$%e138992139033%_))
                                                               (_%$%tl138994139040%_
                                                                (##cdr _%$%e138992139033%_)))
                                                           (let ((__tmp163220
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%tl138994139040%_
                                _%$%contract138988139020%_))
                         (__tmp163219
                          (cons _%$%hd138993139037%_ _%$%slot138989139021%_)))
                     (declare (not safe))
                     (_%$%loop138984139013%_
                      _%$%lp-tl138987139030%_
                      __tmp163220
                      __tmp163219))))
               (let ()
                 (declare (not safe))
                 (_%$%g138977139000%_ _%$%g138978139004%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ((_%$%contract138990139043%_
                                                      (reverse _%$%contract138988139020%_))
                                                     (_%$%slot138991139045%_
                                                      (reverse _%$%slot138989139021%_)))
                                                 (let* ((_%$%g139065139082%_
                                                         (lambda (_%$%g139066139078%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g139066139078%_)))
                                                        (_%$%g139064139147%_
                                                         (lambda (_%$%g139066139086%_)
                                                           (if (gx#stx-pair/null?
                                                                _%$%g139066139086%_)
                                                               (let ((_g163221_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-split-splice _%$%g139066139086%_ '0)))
                         (begin
                           (let ((_g163222_
                                  (if (##values? _g163221_)
                                      (##values-length _g163221_)
                                      1)))
                             (if (not (##fx= _g163222_ 2))
                                 (error "Context expects 2 values" _g163222_)))
                           (let ((_%$%target139068139089%_
                                  (##values-ref _g163221_ 0))
                                 (_%$%tl139070139092%_
                                  (##values-ref _g163221_ 1)))
                             (if (gx#stx-null? _%$%tl139070139092%_)
                                 (letrec ((_%$%loop139071139095%_
                                           (lambda (_%$%hd139069139099%_
                                                    _%$%repr139075139102%_)
                                             (if (gx#stx-pair?
                                                  _%$%hd139069139099%_)
                                                 (let ((_%$%e139072139104%_
                                                        (gx#syntax-e
                                                         _%$%hd139069139099%_)))
                                                   (let ((_%$%lp-hd139073139108%_
                                                          (##car _%$%e139072139104%_))
                                                         (_%$%lp-tl139074139111%_
                                                          (##cdr _%$%e139072139104%_)))
                                                     (let ((__tmp163223
                                                            (cons _%$%lp-hd139073139108%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%repr139075139102%_)))
               (declare (not safe))
               (_%$%loop139071139095%_ _%$%lp-tl139074139111%_ __tmp163223))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%repr139076139114%_
                                                        (reverse _%$%repr139075139102%_)))
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          '@list)
                                                         (begin
                                                           (gx#syntax-check-splice-targets
                                                            _%$%repr139076139114%_
                                                            _%$%slot138991139045%_)
                                                           (foldr (lambda (_%$%g139135139139%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   _%$%g139136139142%_
                                   _%$%g139137139144%_)
                            (cons (cons (gx#datum->syntax '#f '@list)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'quote)
                                                    (cons _%$%g139136139142%_
                                                          '()))
                                              (cons '::
                                                    (cons _%$%g139135139139%_
                                                          '()))))
                                  _%$%g139137139144%_))
                          '()
                          _%$%repr139076139114%_
                          _%$%slot138991139045%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop139071139095%_
                                      _%$%target139068139089%_
                                      '())))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g139065139082%_
                                    _%$%g139066139086%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g139065139082%_ _%$%g139066139086%_)))))
                (__tmp163224
                 (gx#stx-map
                  (lambda (_%contract139151%_)
                    (let ()
                      (declare (not safe))
                      (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                       _%contract139151%_
                       '#f)))
                  (foldr (lambda (_%$%g139153139156%_ _%$%g139154139159%_)
                           (cons _%$%g139153139156%_ _%$%g139154139159%_))
                         '()
                         _%$%contract138990139043%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g139064139147%_
                                                    __tmp163224)))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop138984139013%_
                                    _%$%target138981139007%_
                                    '()
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g138977139000%_ _%$%g138978139004%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g138977139000%_ _%$%g138978139004%_)))))
              (__tmp163225 (hash->list _%slot-contract-table134873%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g138976139162%_
                                                  __tmp163225))))
                                         (declare (not safe))
                                         (_%$%g136689138973%_ __tmp163216))))
                                    (__tmp163226
                                     (let* ((_%$%g139170139193%_
                                             (lambda (_%$%g139171139189%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g139171139189%_)))
                                            (_%$%g139169139355%_
                                             (lambda (_%$%g139171139197%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%g139171139197%_)
                                                   (let ((_g163227_
                                                          (gx#syntax-split-splice
                                                           _%$%g139171139197%_
                                                           '0)))
                                                     (begin
                                                       (let ((_g163228_
                                                              (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _g163227_)
                          (##values-length _g163227_)
                          1)))
                 (if (not (##fx= _g163228_ 2))
                     (error "Context expects 2 values" _g163228_)))
               (let ((_%$%target139174139200%_ (##values-ref _g163227_ 0))
                     (_%$%tl139176139203%_ (##values-ref _g163227_ 1)))
                 (if (gx#stx-null? _%$%tl139176139203%_)
                     (letrec ((_%$%loop139177139206%_
                               (lambda (_%$%hd139175139210%_
                                        _%$%type139181139213%_
                                        _%$%slot139182139214%_)
                                 (if (gx#stx-pair? _%$%hd139175139210%_)
                                     (let ((_%$%e139178139216%_
                                            (gx#syntax-e
                                             _%$%hd139175139210%_)))
                                       (let ((_%$%lp-hd139179139220%_
                                              (##car _%$%e139178139216%_))
                                             (_%$%lp-tl139180139223%_
                                              (##cdr _%$%e139178139216%_)))
                                         (if (gx#stx-pair?
                                              _%$%lp-hd139179139220%_)
                                             (let ((_%$%e139185139226%_
                                                    (gx#syntax-e
                                                     _%$%lp-hd139179139220%_)))
                                               (let ((_%$%hd139186139230%_
                                                      (##car _%$%e139185139226%_))
                                                     (_%$%tl139187139233%_
                                                      (##cdr _%$%e139185139226%_)))
                                                 (let ((__tmp163230
                                                        (cons _%$%tl139187139233%_
                                                              _%$%type139181139213%_))
                                                       (__tmp163229
                                                        (cons _%$%hd139186139230%_
                                                              _%$%slot139182139214%_)))
                                                   (declare (not safe))
                                                   (_%$%loop139177139206%_
                                                    _%$%lp-tl139180139223%_
                                                    __tmp163230
                                                    __tmp163229))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g139170139193%_
                                                _%$%g139171139197%_)))))
                                     (let ((_%$%type139183139236%_
                                            (reverse _%$%type139181139213%_))
                                           (_%$%slot139184139238%_
                                            (reverse _%$%slot139182139214%_)))
                                       (let* ((_%$%g139258139275%_
                                               (lambda (_%$%g139259139271%_)
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g139259139271%_)))
                                              (_%$%g139257139340%_
                                               (lambda (_%$%g139259139279%_)
                                                 (if (gx#stx-pair/null?
                                                      _%$%g139259139279%_)
                                                     (let ((_g163231_
                                                            (gx#syntax-split-splice
                                                             _%$%g139259139279%_
                                                             '0)))
                                                       (begin
                                                         (let ((_g163232_
                                                                (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _g163231_)
                            (##values-length _g163231_)
                            1)))
                   (if (not (##fx= _g163232_ 2))
                       (error "Context expects 2 values" _g163232_)))
                 (let ((_%$%target139261139282%_ (##values-ref _g163231_ 0))
                       (_%$%tl139263139285%_ (##values-ref _g163231_ 1)))
                   (if (gx#stx-null? _%$%tl139263139285%_)
                       (letrec ((_%$%loop139264139288%_
                                 (lambda (_%$%hd139262139292%_
                                          _%$%repr139268139295%_)
                                   (if (gx#stx-pair? _%$%hd139262139292%_)
                                       (let ((_%$%e139265139297%_
                                              (gx#syntax-e
                                               _%$%hd139262139292%_)))
                                         (let ((_%$%lp-hd139266139301%_
                                                (##car _%$%e139265139297%_))
                                               (_%$%lp-tl139267139304%_
                                                (##cdr _%$%e139265139297%_)))
                                           (let ((__tmp163233
                                                  (cons _%$%lp-hd139266139301%_
                                                        _%$%repr139268139295%_)))
                                             (declare (not safe))
                                             (_%$%loop139264139288%_
                                              _%$%lp-tl139267139304%_
                                              __tmp163233))))
                                       (let ((_%$%repr139269139307%_
                                              (reverse _%$%repr139268139295%_)))
                                         (cons (gx#datum->syntax '#f '@list)
                                               (begin
                                                 (gx#syntax-check-splice-targets
                                                  _%$%repr139269139307%_
                                                  _%$%slot139184139238%_)
                                                 (foldr (lambda (_%$%g139328139332%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g139329139335%_
                         _%$%g139330139337%_)
                  (cons (cons (gx#datum->syntax '#f '@list)
                              (cons (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%g139329139335%_ '()))
                                    (cons ':: (cons _%$%g139328139332%_ '()))))
                        _%$%g139330139337%_))
                '()
                _%$%repr139269139307%_
                _%$%slot139184139238%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (let ()
                           (declare (not safe))
                           (_%$%loop139264139288%_
                            _%$%target139261139282%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g139258139275%_ _%$%g139259139279%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g139258139275%_
                                                        _%$%g139259139279%_)))))
                                              (__tmp163234
                                               (gx#stx-map
                                                (lambda (_%type139344%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (gerbil/core/contract~TypeInfo#signature-syntax-repr__%
                                                     _%type139344%_
                                                     '#f)))
                                                (foldr (lambda (_%$%g139346139349%_
                                                                _%$%g139347139352%_)
                                                         (cons _%$%g139346139349%_
                                                               _%$%g139347139352%_))
                                                       '()
                                                       _%$%type139183139236%_))))
                                         (declare (not safe))
                                         (_%$%g139257139340%_
                                          __tmp163234)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop139177139206%_
                          _%$%target139174139200%_
                          '()
                          '())))
                     (let ()
                       (declare (not safe))
                       (_%$%g139170139193%_ _%$%g139171139197%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g139170139193%_
                                                      _%$%g139171139197%_)))))
                                            (__tmp163235
                                             (filter (lambda (_%st139359%_)
                                                       (cdr _%st139359%_))
                                                     (hash->list
                                                      _%slot-type-table134872%_))))
                                       (declare (not safe))
                                       (_%$%g139169139355%_ __tmp163235))))
                               (declare (not safe))
                               (_%$%g136661139166%_ __tmp163226))))
                          (__tmp163236
                           (cons (gx#datum->syntax '#f 'quote)
                                 (cons (foldr (lambda (_%$%g139365139368%_
                                                       _%$%g139366139371%_)
                                                (cons _%$%g139365139368%_
                                                      _%$%g139366139371%_))
                                              '()
                                              _%$%ordered-slot135130135168%_)
                                       '()))))
                     (declare (not safe))
                     (_%$%g136633139362%_ __tmp163236))))
                (__tmp163237
                 (cons (gx#datum->syntax '#f 'quote)
                       (cons (foldr (lambda (_%$%g139377139380%_
                                             _%$%g139378139383%_)
                                      (cons _%$%g139377139380%_
                                            _%$%g139378139383%_))
                                    '()
                                    _%$%slot135061135099%_)
                             '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136605139374%_
                                                    __tmp163237))))
                                              (__tmp163238
                                               (let* ((_%$%g139390139407%_
                                                       (lambda (_%$%g139391139403%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g139391139403%_)))
                                                      (_%$%g139389139466%_
                                                       (lambda (_%$%g139391139411%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g139391139411%_)
                                                             (let ((_g163239_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g139391139411%_ '0)))
                       (begin
                         (let ((_g163240_
                                (if (##values? _g163239_)
                                    (##values-length _g163239_)
                                    1)))
                           (if (not (##fx= _g163240_ 2))
                               (error "Context expects 2 values" _g163240_)))
                         (let ((_%$%target139393139414%_
                                (##values-ref _g163239_ 0))
                               (_%$%tl139395139417%_
                                (##values-ref _g163239_ 1)))
                           (if (gx#stx-null? _%$%tl139395139417%_)
                               (letrec ((_%$%loop139396139420%_
                                         (lambda (_%$%hd139394139424%_
                                                  _%$%super-id139400139427%_)
                                           (if (gx#stx-pair?
                                                _%$%hd139394139424%_)
                                               (let ((_%$%e139397139429%_
                                                      (gx#syntax-e
                                                       _%$%hd139394139424%_)))
                                                 (let ((_%$%lp-hd139398139433%_
                                                        (##car _%$%e139397139429%_))
                                                       (_%$%lp-tl139399139436%_
                                                        (##cdr _%$%e139397139429%_)))
                                                   (let ((__tmp163241
                                                          (cons _%$%lp-hd139398139433%_
                                                                _%$%super-id139400139427%_)))
                                                     (declare (not safe))
                                                     (_%$%loop139396139420%_
                                                      _%$%lp-tl139399139436%_
                                                      __tmp163241))))
                                               (let ((_%$%super-id139401139439%_
                                                      (reverse _%$%super-id139400139427%_)))
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '@list)
                                                       (foldr (lambda (_%$%g139457139460%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g139458139463%_)
                        (cons (cons (gx#datum->syntax '#f 'quote-syntax)
                                    (cons _%$%g139457139460%_ '()))
                              _%$%g139458139463%_))
                      '()
                      _%$%super-id139401139439%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop139396139420%_
                                    _%$%target139393139414%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g139390139407%_ _%$%g139391139411%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g139390139407%_ _%$%g139391139411%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g139389139466%_
                                                  _%super-ref134867%_))))
                                         (declare (not safe))
                                         (_%$%g136577139386%_ __tmp163238))))
                                    (__tmp163242
                                     (let* ((_%$%g139474139482%_
                                             (lambda (_%$%g139475139478%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g139475139478%_)))
                                            (_%$%g139473139501%_
                                             (lambda (_%$%g139475139486%_)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      'quote)
                                                     (cons _%$%g139475139486%_
                                                           '()))))
                                            (__tmp163243
                                             (gx#stx-car
                                              (gx#stx-cdr
                                               _%type-name136246%_))))
                                       (declare (not safe))
                                       (_%$%g139473139501%_ __tmp163243))))
                               (declare (not safe))
                               (_%$%g136549139470%_ __tmp163242))))
                          (__tmp163244
                           (let* ((_%$%g139509139524%_
                                   (lambda (_%$%g139510139520%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g139510139520%_)))
                                  (_%$%g139508139572%_
                                   (lambda (_%$%g139510139528%_)
                                     (if (gx#stx-pair? _%$%g139510139528%_)
                                         (let ((_%$%e139512139531%_
                                                (gx#syntax-e
                                                 _%$%g139510139528%_)))
                                           (let ((_%$%hd139513139535%_
                                                  (##car _%$%e139512139531%_))
                                                 (_%$%tl139514139538%_
                                                  (##cdr _%$%e139512139531%_)))
                                             (if (gx#stx-datum?
                                                  _%$%hd139513139535%_)
                                                 (let ((_%$%e139515139541%_
                                                        (gx#stx-e
                                                         _%$%hd139513139535%_)))
                                                   (if (equal? _%$%e139515139541%_
                                                               'id:)
                                                       (if (gx#stx-pair?
                                                            _%$%tl139514139538%_)
                                                           (let ((_%$%e139516139545%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl139514139538%_)))
                     (let ((_%$%hd139517139549%_ (##car _%$%e139516139545%_))
                           (_%$%tl139518139552%_ (##cdr _%$%e139516139545%_)))
                       (if (gx#stx-null? _%$%tl139518139552%_)
                           (cons (gx#datum->syntax '#f 'quote)
                                 (cons _%$%hd139517139549%_ '()))
                           (let ()
                             (declare (not safe))
                             (_%$%g139509139524%_ _%$%g139510139528%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g139509139524%_ _%$%g139510139528%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g139509139524%_ _%$%g139510139528%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g139509139524%_
                                                    _%$%g139510139528%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g139509139524%_
                                            _%$%g139510139528%_))))))
                             (declare (not safe))
                             (_%$%g139508139572%_ _%type-id136253%_))))
                     (declare (not safe))
                     (_%$%g136521139505%_ __tmp163244))))
                (__tmp163245
                 (let ((__tmp163246
                        (cons (gx#datum->syntax '#f 'defclass-type)
                              (cons _%$%g134939134950%_
                                    (cons _%$%g135023135034%_
                                          (cons _%$%g136467136478%_
                                                (cons _%$%g134995135006%_
                                                      (foldr (lambda (_%$%g139579139582%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g139580139585%_)
                       (cons _%$%g139579139582%_ _%$%g139580139585%_))
                     '()
                     _%$%type-body136404136442%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                   (declare (not safe))
                   (_%wrap134628%_ __tmp163246))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g136493139576%_
                                                    __tmp163245))))
                                              (__tmp163247
                                               (if (if _%abstract?136274%_
                                                       '#f
                                                       (or (not (null? _%type-constructor136271%_))
                                                           (and (zero? (hash-length
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%slot-contract-table134873%_))
                        (zero? (hash-length _%slot-default-table134876%_)))
                   _%metaclass136378%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%$%g134967134978%_
                                                   '#f)))
                                         (declare (not safe))
                                         (_%$%g136465139588%_ __tmp163247))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop136399136423%_
                            _%$%target136396136417%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g136393136410%_ _%$%g136394136414%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g136393136410%_
                                                        _%$%g136394136414%_)))))
                                              (__tmp163248
                                               (append _%type-id136253%_
                                                       (append _%type-name136246%_
                                                               (append _%type-constructor136271%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (append _%type-struct136384%_
                                       (append _%type-final136387%_
                                               (append _%type-metaclass136390%_
                                                       (append _%type-properties136366%_
                                                               (append _%type-slots136092%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%type-mixin-slots136239%_))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%$%g136392139600%_ __tmp163248))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135884135908%_
                            _%$%target135881135902%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135878135895%_ _%$%g135879135899%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135878135895%_
                                                        _%$%g135879135899%_)))))
                                              (__tmp163249
                                               (gx#stx-map
                                                (lambda (_%$%g139607139609%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     '"&"
                                                     _%$%g139607139609%_)))
                                                (foldr (lambda (_%$%g139612139615%_
                                                                _%$%g139613139618%_)
                                                         (cons _%$%g139612139615%_
                                                               _%$%g139613139618%_))
                                                       '()
                                                       _%$%mixin-setf135544135582%_))))
                                         (declare (not safe))
                                         (_%$%g135877139604%_ __tmp163249))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135815135839%_
                            _%$%target135812135833%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135809135826%_ _%$%g135810135830%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135809135826%_
                                                        _%$%g135810135830%_)))))
                                              (__tmp163250
                                               (gx#stx-map
                                                (lambda (_%$%g139624139626%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     '"&"
                                                     _%$%g139624139626%_)))
                                                (foldr (lambda (_%$%g139629139632%_
                                                                _%$%g139630139635%_)
                                                         (cons _%$%g139629139632%_
                                                               _%$%g139630139635%_))
                                                       '()
                                                       _%$%mixin-getf135475135513%_))))
                                         (declare (not safe))
                                         (_%$%g135808139621%_ __tmp163250))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135746135770%_
                            _%$%target135743135764%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135740135757%_ _%$%g135741135761%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135740135757%_
                                                        _%$%g135741135761%_)))))
                                              (__tmp163251
                                               (gx#stx-map
                                                (lambda (_%$%g139641139643%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     '"&"
                                                     _%$%g139641139643%_)))
                                                (foldr (lambda (_%$%g139646139649%_
                                                                _%$%g139647139652%_)
                                                         (cons _%$%g139646139649%_
                                                               _%$%g139647139652%_))
                                                       '()
                                                       _%$%setf135268135306%_))))
                                         (declare (not safe))
                                         (_%$%g135739139638%_ __tmp163251))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135677135701%_
                            _%$%target135674135695%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135671135688%_ _%$%g135672135692%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135671135688%_
                                                        _%$%g135672135692%_)))))
                                              (__tmp163252
                                               (gx#stx-map
                                                (lambda (_%$%g139658139660%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     '"&"
                                                     _%$%g139658139660%_)))
                                                (foldr (lambda (_%$%g139663139666%_
                                                                _%$%g139664139669%_)
                                                         (cons _%$%g139663139666%_
                                                               _%$%g139664139669%_))
                                                       '()
                                                       _%$%getf135199135237%_))))
                                         (declare (not safe))
                                         (_%$%g135670139655%_ __tmp163252))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135608135632%_
                            _%$%target135605135626%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135602135619%_ _%$%g135603135623%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135602135619%_
                                                        _%$%g135603135623%_)))))
                                              (__tmp163253
                                               (gx#stx-map
                                                (lambda (_%$%g139675139677%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     _%name134893%_
                                                     '"-unchecked-"
                                                     _%$%g139675139677%_
                                                     '"-set!")))
                                                _%mixin-slots134890%_)))
                                         (declare (not safe))
                                         (_%$%g135601139672%_ __tmp163253))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135539135563%_
                            _%$%target135536135557%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135533135550%_ _%$%g135534135554%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135533135550%_
                                                        _%$%g135534135554%_)))))
                                              (__tmp163254
                                               (gx#stx-map
                                                (lambda (_%$%g139684139686%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     _%name134893%_
                                                     '"-"
                                                     _%$%g139684139686%_
                                                     '"-set!")))
                                                _%mixin-slots134890%_)))
                                         (declare (not safe))
                                         (_%$%g135532139681%_ __tmp163254))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135470135494%_
                            _%$%target135467135488%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135464135481%_ _%$%g135465135485%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135464135481%_
                                                        _%$%g135465135485%_)))))
                                              (__tmp163255
                                               (gx#stx-map
                                                (lambda (_%$%g139693139695%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     _%name134893%_
                                                     '"-"
                                                     _%$%g139693139695%_)))
                                                _%mixin-slots134890%_)))
                                         (declare (not safe))
                                         (_%$%g135463139690%_ __tmp163255))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135401135425%_
                            _%$%target135398135419%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135395135412%_ _%$%g135396135416%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135395135412%_
                                                        _%$%g135396135416%_))))))
                                         (declare (not safe))
                                         (_%$%g135394139699%_
                                          _%mixin-slots134890%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135332135356%_
                            _%$%target135329135350%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135326135343%_ _%$%g135327135347%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135326135343%_
                                                        _%$%g135327135347%_)))))
                                              (__tmp163256
                                               (gx#stx-map
                                                (lambda (_%$%g139706139708%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     _%name134893%_
                                                     '"-unchecked-"
                                                     _%$%g139706139708%_
                                                     '"-set!")))
                                                _%slots134884%_)))
                                         (declare (not safe))
                                         (_%$%g135325139703%_ __tmp163256))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135263135287%_
                            _%$%target135260135281%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135257135274%_ _%$%g135258135278%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135257135274%_
                                                        _%$%g135258135278%_)))))
                                              (__tmp163257
                                               (gx#stx-map
                                                (lambda (_%$%g139715139717%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     _%name134893%_
                                                     '"-"
                                                     _%$%g139715139717%_
                                                     '"-set!")))
                                                _%slots134884%_)))
                                         (declare (not safe))
                                         (_%$%g135256139712%_ __tmp163257))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135194135218%_
                            _%$%target135191135212%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135188135205%_ _%$%g135189135209%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135188135205%_
                                                        _%$%g135189135209%_)))))
                                              (__tmp163258
                                               (gx#stx-map
                                                (lambda (_%$%g139724139726%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-id134785%_
                                                     _%name134893%_
                                                     '"-"
                                                     _%$%g139724139726%_)))
                                                _%slots134884%_)))
                                         (declare (not safe))
                                         (_%$%g135187139721%_ __tmp163258))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135125135149%_
                            _%$%target135122135143%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135119135136%_ _%$%g135120135140%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135119135136%_
                                                        _%$%g135120135140%_))))))
                                         (declare (not safe))
                                         (_%$%g135118139730%_
                                          _%ordered-slots134879%_))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop135056135080%_
                            _%$%target135053135074%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g135050135067%_ _%$%g135051135071%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g135050135067%_
                                                        _%$%g135051135071%_))))))
                                         (declare (not safe))
                                         (_%$%g135049139734%_
                                          _%slots134884%_))))
                                    (__tmp163259
                                     (map gerbil/core/mop~MOP-2#!class-type-descriptor
                                          _%super134896%_)))
                               (declare (not safe))
                               (_%$%g135021139738%_ __tmp163259))))
                          (__tmp163260
                           (let ()
                             (declare (not safe))
                             (_%make-id134785%_ _%name134893%_ '"?"))))
                     (declare (not safe))
                     (_%$%g134993139742%_ __tmp163260))))
                (__tmp163261
                 (let ()
                   (declare (not safe))
                   (_%make-id134785%_ '"make-" _%name134893%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g134965139746%_
                                                    __tmp163261))))
                                              (__tmp163262
                                               (let ()
                                                 (declare (not safe))
                                                 (_%make-id134785%_
                                                  _%name134893%_
                                                  '"::t"))))
                                         (declare (not safe))
                                         (_%$%g134937139750%_ __tmp163262)))))
                               (declare (not safe))
                               (_%$%g134901139754%_ _%id134779%_)))))))))
          (let* ((_%$%g134631134663%_
                  (lambda (_%$%g134632134659%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g134632134659%_)))
                 (_%$%g134630134775%_
                  (lambda (_%$%g134632134667%_)
                    (if (gx#stx-pair? _%$%g134632134667%_)
                        (let ((_%$%e134637134670%_
                               (gx#syntax-e _%$%g134632134667%_)))
                          (let ((_%$%hd134638134674%_
                                 (##car _%$%e134637134670%_))
                                (_%$%tl134639134677%_
                                 (##cdr _%$%e134637134670%_)))
                            (if (gx#stx-pair? _%$%tl134639134677%_)
                                (let ((_%$%e134640134680%_
                                       (gx#syntax-e _%$%tl134639134677%_)))
                                  (let ((_%$%hd134641134684%_
                                         (##car _%$%e134640134680%_))
                                        (_%$%tl134642134687%_
                                         (##cdr _%$%e134640134680%_)))
                                    (if (gx#stx-pair? _%$%tl134642134687%_)
                                        (let ((_%$%e134643134690%_
                                               (gx#syntax-e
                                                _%$%tl134642134687%_)))
                                          (let ((_%$%hd134644134694%_
                                                 (##car _%$%e134643134690%_))
                                                (_%$%tl134645134697%_
                                                 (##cdr _%$%e134643134690%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl134645134697%_)
                                                (let ((_%$%e134646134700%_
                                                       (gx#syntax-e
                                                        _%$%tl134645134697%_)))
                                                  (let ((_%$%hd134647134704%_
                                                         (##car _%$%e134646134700%_))
                                                        (_%$%tl134648134707%_
                                                         (##cdr _%$%e134646134700%_)))
                                                    (if (gx#stx-pair/null?
                                                         _%$%hd134647134704%_)
                                                        (let ((_g163263_
                                                               (gx#syntax-split-splice
                                                                _%$%hd134647134704%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g163264_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g163263_)
                               (##values-length _g163263_)
                               1)))
                      (if (not (##fx= _g163264_ 2))
                          (error "Context expects 2 values" _g163264_)))
                    (let ((_%$%target134649134710%_ (##values-ref _g163263_ 0))
                          (_%$%tl134651134713%_ (##values-ref _g163263_ 1)))
                      (if (gx#stx-null? _%$%tl134651134713%_)
                          (letrec ((_%$%loop134652134716%_
                                    (lambda (_%$%hd134650134720%_
                                             _%$%slot134656134723%_)
                                      (if (gx#stx-pair? _%$%hd134650134720%_)
                                          (let ((_%$%e134653134725%_
                                                 (gx#syntax-e
                                                  _%$%hd134650134720%_)))
                                            (let ((_%$%lp-hd134654134729%_
                                                   (##car _%$%e134653134725%_))
                                                  (_%$%lp-tl134655134732%_
                                                   (##cdr _%$%e134653134725%_)))
                                              (let ((__tmp163265
                                                     (cons _%$%lp-hd134654134729%_
                                                           _%$%slot134656134723%_)))
                                                (declare (not safe))
                                                (_%$%loop134652134716%_
                                                 _%$%lp-tl134655134732%_
                                                 __tmp163265))))
                                          (let* ((_%$%slot134657134735%_
                                                  (reverse _%$%slot134656134723%_))
                                                 (__tmp163266
                                                  (foldr (lambda (_%$%g134766134769%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g134767134772%_)
                   (cons _%$%g134766134769%_ _%$%g134767134772%_))
                 '()
                 _%$%slot134657134735%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%generate134613%_
                                             _%$%hd134644134694%_
                                             __tmp163266
                                             _%$%tl134648134707%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop134652134716%_
                               _%$%target134649134710%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g134631134663%_ _%$%g134632134667%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g134631134663%_ _%$%g134632134667%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g134631134663%_
                                                   _%$%g134632134667%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g134631134663%_
                                           _%$%g134632134667%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g134631134663%_ _%$%g134632134667%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g134631134663%_ _%$%g134632134667%_))))))
            (declare (not safe))
            (_%$%g134630134775%_ _%stx134608%_)))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defclass/c|
      (lambda (_%$stx141191%_)
        (let* ((_%$%g141195141214%_
                (lambda (_%$%g141196141210%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g141196141210%_)))
               (_%$%g141194141271%_
                (lambda (_%$%g141196141218%_)
                  (if (gx#stx-pair? _%$%g141196141218%_)
                      (let ((_%$%e141200141221%_
                             (gx#syntax-e _%$%g141196141218%_)))
                        (let ((_%$%hd141201141225%_
                               (##car _%$%e141200141221%_))
                              (_%$%tl141202141228%_
                               (##cdr _%$%e141200141221%_)))
                          (if (gx#stx-pair? _%$%tl141202141228%_)
                              (let ((_%$%e141203141231%_
                                     (gx#syntax-e _%$%tl141202141228%_)))
                                (let ((_%$%hd141204141235%_
                                       (##car _%$%e141203141231%_))
                                      (_%$%tl141205141238%_
                                       (##cdr _%$%e141203141231%_)))
                                  (if (gx#stx-pair? _%$%tl141205141238%_)
                                      (let ((_%$%e141206141241%_
                                             (gx#syntax-e
                                              _%$%tl141205141238%_)))
                                        (let ((_%$%hd141207141245%_
                                               (##car _%$%e141206141241%_))
                                              (_%$%tl141208141248%_
                                               (##cdr _%$%e141206141241%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'declare-class/c)
                                                (cons '#f
                                                      (cons _%$%hd141204141235%_
                                                            (cons _%$%hd141207141245%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%tl141208141248%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g141195141214%_
                                         _%$%g141196141218%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g141195141214%_ _%$%g141196141218%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g141195141214%_ _%$%g141196141218%_))))))
          (declare (not safe))
          (_%$%g141194141271%_ _%$stx141191%_))))
    (define |gerbil/core/contract~TypedDefinitions~TypedMOP[:0:]#defstruct/c|
      (lambda (_%$stx141275%_)
        (let* ((_%$%g141279141298%_
                (lambda (_%$%g141280141294%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g141280141294%_)))
               (_%$%g141278141355%_
                (lambda (_%$%g141280141302%_)
                  (if (gx#stx-pair? _%$%g141280141302%_)
                      (let ((_%$%e141284141305%_
                             (gx#syntax-e _%$%g141280141302%_)))
                        (let ((_%$%hd141285141309%_
                               (##car _%$%e141284141305%_))
                              (_%$%tl141286141312%_
                               (##cdr _%$%e141284141305%_)))
                          (if (gx#stx-pair? _%$%tl141286141312%_)
                              (let ((_%$%e141287141315%_
                                     (gx#syntax-e _%$%tl141286141312%_)))
                                (let ((_%$%hd141288141319%_
                                       (##car _%$%e141287141315%_))
                                      (_%$%tl141289141322%_
                                       (##cdr _%$%e141287141315%_)))
                                  (if (gx#stx-pair? _%$%tl141289141322%_)
                                      (let ((_%$%e141290141325%_
                                             (gx#syntax-e
                                              _%$%tl141289141322%_)))
                                        (let ((_%$%hd141291141329%_
                                               (##car _%$%e141290141325%_))
                                              (_%$%tl141292141332%_
                                               (##cdr _%$%e141290141325%_)))
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'defclass/c)
                                                (cons _%$%hd141288141319%_
                                                      (cons _%$%hd141291141329%_
                                                            (cons 'struct:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#t _%$%tl141292141332%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g141279141298%_
                                         _%$%g141280141302%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g141279141298%_ _%$%g141280141302%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g141279141298%_ _%$%g141280141302%_))))))
          (declare (not safe))
          (_%$%g141278141355%_ _%$stx141275%_))))))
