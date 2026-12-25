(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/sugar~Sugar-2[1]#_g23971_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g23973_|
    (##structure
     gx#syntax-quote::t
     'else
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g23974_|
    (##structure
     gx#syntax-quote::t
     '=>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24044_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24045_|
    (##structure
     gx#syntax-quote::t
     'values
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24060_|
    (##structure
     gx#syntax-quote::t
     'quasiquote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24061_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24067_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24068_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24072_|
    (##structure
     gx#syntax-quote::t
     '<...>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gerbil/core/sugar~Sugar-2[1]#_g24073_|
    (##structure
     gx#syntax-quote::t
     '<>
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/sugar~Sugar-2[:0:]#lambda|
      (lambda (_%stx6025%_)
        (letrec ((_%simple-lambda?6028%_
                  (lambda (_%hd9525%_)
                    (gx#stx-andmap gx#identifier? _%hd9525%_)))
                 (_%opt-lambda?6030%_
                  (lambda (_%hd9377%_)
                    (let _%lp9380%_ ((_%rest9383%_ _%hd9377%_)
                                     (_%opt?9385%_ '#f))
                      (let* ((_%__stx2149521497%_ _%rest9383%_)
                             (_%$%g93889400%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2149521497%_))))
                        (let ((_%__kont2149821499%_
                               (lambda (_%$%g93909432%_ _%$%g93919434%_)
                                 (let* ((_%__stx2147121473%_ _%$%g93919434%_)
                                        (_%$%g94509464%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2147121473%_))))
                                   (let ((_%__kont2147421475%_
                                          (lambda (_%$%g94529502%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%lp9380%_
                                               _%$%g93909432%_
                                               '#t))))
                                         (_%__kont2147621477%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g93919434%_)
                                                (if _%opt?9385%_
                                                    '#f
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%lp9380%_
                                                       _%$%g93909432%_
                                                       '#f)))
                                                '#f))))
                                     (let ((_%__match2149221493%_
                                            (lambda (_%$%e94539482%_
                                                     _%$%hd94549486%_
                                                     _%$%tl94559489%_
                                                     _%$%e94569492%_
                                                     _%$%hd94579496%_
                                                     _%$%tl94589499%_)
                                              (let ((_%$%g94529502%_
                                                     _%$%hd94549486%_))
                                                (if (gx#identifier?
                                                     _%$%g94529502%_)
                                                    (_%__kont2147421475%_
                                                     _%$%g94529502%_)
                                                    (_%__kont2147621477%_))))))
                                       (if (gx#stx-pair? _%__stx2147121473%_)
                                           (let ((_%$%e94539482%_
                                                  (gx#syntax-e
                                                   _%__stx2147121473%_)))
                                             (let ((_%$%tl94559489%_
                                                    (##cdr _%$%e94539482%_))
                                                   (_%$%hd94549486%_
                                                    (##car _%$%e94539482%_)))
                                               (if (gx#stx-pair?
                                                    _%$%tl94559489%_)
                                                   (let ((_%$%e94569492%_
                                                          (gx#syntax-e
                                                           _%$%tl94559489%_)))
                                                     (let ((_%$%tl94589499%_
                                                            (##cdr _%$%e94569492%_))
                                                           (_%$%hd94579496%_
                                                            (##car _%$%e94569492%_)))
                                                       (if (gx#stx-null?
                                                            _%$%tl94589499%_)
                                                           (_%__match2149221493%_
                                                            _%$%e94539482%_
                                                            _%$%hd94549486%_
                                                            _%$%tl94559489%_
                                                            _%$%e94569492%_
                                                            _%$%hd94579496%_
                                                            _%$%tl94589499%_)
                                                           (_%__kont2147621477%_))))
                                                   (_%__kont2147621477%_))))
                                           (_%__kont2147621477%_)))))))
                              (_%__kont2150021501%_
                               (lambda ()
                                 (if _%opt?9385%_
                                     (let ((_%$e9411%_
                                            (gx#stx-null? _%rest9383%_)))
                                       (if _%$e9411%_
                                           _%$e9411%_
                                           (gx#identifier? _%rest9383%_)))
                                     '#f))))
                          (if (gx#stx-pair? _%__stx2149521497%_)
                              (let ((_%$%e93929422%_
                                     (gx#syntax-e _%__stx2149521497%_)))
                                (let ((_%$%tl93949429%_
                                       (##cdr _%$%e93929422%_))
                                      (_%$%hd93939426%_
                                       (##car _%$%e93929422%_)))
                                  (_%__kont2149821499%_
                                   _%$%tl93949429%_
                                   _%$%hd93939426%_)))
                              (_%__kont2150021501%_)))))))
                 (_%opt-lambda-split6031%_
                  (lambda (_%hd9229%_)
                    (let _%lp9232%_ ((_%rest9235%_ _%hd9229%_)
                                     (_%pre9237%_ '())
                                     (_%opt9238%_ '()))
                      (let* ((_%__stx2153521537%_ _%rest9235%_)
                             (_%$%g92419253%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2153521537%_))))
                        (let ((_%__kont2153821539%_
                               (lambda (_%$%g92439281%_ _%$%g92449283%_)
                                 (let* ((_%__stx2151121513%_ _%$%g92449283%_)
                                        (_%$%g92999314%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2151121513%_))))
                                   (let ((_%__kont2151421515%_
                                          (lambda (_%$%g93019352%_
                                                   _%$%g93029354%_)
                                            (let ((__tmp23869
                                                   (cons (cons _%$%g93029354%_
                                                               _%$%g93019352%_)
                                                         _%opt9238%_)))
                                              (declare (not safe))
                                              (_%lp9232%_
                                               _%$%g92439281%_
                                               _%pre9237%_
                                               __tmp23869))))
                                         (_%__kont2151621517%_
                                          (lambda ()
                                            (let ((__tmp23870
                                                   (cons _%$%g92449283%_
                                                         _%pre9237%_)))
                                              (declare (not safe))
                                              (_%lp9232%_
                                               _%$%g92439281%_
                                               __tmp23870
                                               _%opt9238%_)))))
                                     (if (gx#stx-pair? _%__stx2151121513%_)
                                         (let ((_%$%e93039332%_
                                                (gx#syntax-e
                                                 _%__stx2151121513%_)))
                                           (let ((_%$%tl93059339%_
                                                  (##cdr _%$%e93039332%_))
                                                 (_%$%hd93049336%_
                                                  (##car _%$%e93039332%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl93059339%_)
                                                 (let ((_%$%e93069342%_
                                                        (gx#syntax-e
                                                         _%$%tl93059339%_)))
                                                   (let ((_%$%tl93089349%_
                                                          (##cdr _%$%e93069342%_))
                                                         (_%$%hd93079346%_
                                                          (##car _%$%e93069342%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl93089349%_)
                                                         (_%__kont2151421515%_
                                                          _%$%hd93079346%_
                                                          _%$%hd93049336%_)
                                                         (_%__kont2151621517%_))))
                                                 (_%__kont2151621517%_))))
                                         (_%__kont2151621517%_))))))
                              (_%__kont2154021541%_
                               (lambda ()
                                 (values (reverse _%pre9237%_)
                                         (reverse _%opt9238%_)
                                         _%rest9235%_))))
                          (if (gx#stx-pair? _%__stx2153521537%_)
                              (let ((_%$%e92459271%_
                                     (gx#syntax-e _%__stx2153521537%_)))
                                (let ((_%$%tl92479278%_
                                       (##cdr _%$%e92459271%_))
                                      (_%$%hd92469275%_
                                       (##car _%$%e92459271%_)))
                                  (_%__kont2153821539%_
                                   _%$%tl92479278%_
                                   _%$%hd92469275%_)))
                              (_%__kont2154021541%_)))))))
                 (_%kw-lambda?6032%_
                  (lambda (_%hd8897%_)
                    (let _%lp8900%_ ((_%rest8903%_ _%hd8897%_)
                                     (_%opt?8905%_ '#f)
                                     (_%key?8906%_ '#f))
                      (let* ((_%__stx2159921601%_ _%rest8903%_)
                             (_%$%g89118941%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2159921601%_))))
                        (let ((_%__kont2160221603%_
                               (lambda (_%$%g89139136%_
                                        _%$%g89149138%_
                                        _%$%g89159139%_)
                                 (let* ((_%__stx2157521577%_ _%$%g89149138%_)
                                        (_%$%g91549168%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2157521577%_))))
                                   (let ((_%__kont2157821579%_
                                          (lambda (_%$%g91569206%_)
                                            (if (gx#identifier?
                                                 _%$%g91569206%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8900%_
                                                   _%$%g89139136%_
                                                   _%opt?8905%_
                                                   '#t))
                                                '#f)))
                                         (_%__kont2158021581%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g89149138%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8900%_
                                                   _%$%g89139136%_
                                                   _%opt?8905%_
                                                   '#t))
                                                '#f))))
                                     (if (gx#stx-pair? _%__stx2157521577%_)
                                         (let ((_%$%e91579186%_
                                                (gx#syntax-e
                                                 _%__stx2157521577%_)))
                                           (let ((_%$%tl91599193%_
                                                  (##cdr _%$%e91579186%_))
                                                 (_%$%hd91589190%_
                                                  (##car _%$%e91579186%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl91599193%_)
                                                 (let ((_%$%e91609196%_
                                                        (gx#syntax-e
                                                         _%$%tl91599193%_)))
                                                   (let ((_%$%tl91629203%_
                                                          (##cdr _%$%e91609196%_))
                                                         (_%$%hd91619200%_
                                                          (##car _%$%e91609196%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl91629203%_)
                                                         (_%__kont2157821579%_
                                                          _%$%hd91589190%_)
                                                         (_%__kont2158021581%_))))
                                                 (_%__kont2158021581%_))))
                                         (_%__kont2158021581%_))))))
                              (_%__kont2160421605%_
                               (lambda (_%$%g89229093%_ _%$%g89239095%_)
                                 (if (gx#identifier? _%$%g89239095%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%lp8900%_
                                        _%$%g89229093%_
                                        _%opt?8905%_
                                        '#t))
                                     '#f)))
                              (_%__kont2160621607%_
                               (lambda (_%$%g89318973%_ _%$%g89328975%_)
                                 (let* ((_%__stx2155121553%_ _%$%g89328975%_)
                                        (_%$%g89919005%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2155121553%_))))
                                   (let ((_%__kont2155421555%_
                                          (lambda (_%$%g89939043%_)
                                            (if (gx#identifier?
                                                 _%$%g89939043%_)
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp8900%_
                                                   _%$%g89318973%_
                                                   '#t
                                                   _%key?8906%_))
                                                '#f)))
                                         (_%__kont2155621557%_
                                          (lambda ()
                                            (if (gx#identifier?
                                                 _%$%g89328975%_)
                                                (if _%opt?8905%_
                                                    '#f
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%lp8900%_
                                                       _%$%g89318973%_
                                                       '#f
                                                       _%key?8906%_)))
                                                '#f))))
                                     (if (gx#stx-pair? _%__stx2155121553%_)
                                         (let ((_%$%e89949023%_
                                                (gx#syntax-e
                                                 _%__stx2155121553%_)))
                                           (let ((_%$%tl89969030%_
                                                  (##cdr _%$%e89949023%_))
                                                 (_%$%hd89959027%_
                                                  (##car _%$%e89949023%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl89969030%_)
                                                 (let ((_%$%e89979033%_
                                                        (gx#syntax-e
                                                         _%$%tl89969030%_)))
                                                   (let ((_%$%tl89999040%_
                                                          (##cdr _%$%e89979033%_))
                                                         (_%$%hd89989037%_
                                                          (##car _%$%e89979033%_)))
                                                     (if (gx#stx-null?
                                                          _%$%tl89999040%_)
                                                         (_%__kont2155421555%_
                                                          _%$%hd89959027%_)
                                                         (_%__kont2155621557%_))))
                                                 (_%__kont2155621557%_))))
                                         (_%__kont2155621557%_))))))
                              (_%__kont2160821609%_
                               (lambda ()
                                 (if _%key?8906%_
                                     (let ((_%$e8952%_
                                            (gx#stx-null? _%rest8903%_)))
                                       (if _%$e8952%_
                                           _%$e8952%_
                                           (gx#identifier? _%rest8903%_)))
                                     '#f))))
                          (let* ((_%__match2162821629%_
                                  (lambda (_%$%e89249069%_
                                           _%$%hd89259073%_
                                           _%$%tl89269076%_)
                                    (if (gx#stx-datum? _%$%hd89259073%_)
                                        (let ((_%$%e89279079%_
                                               (gx#stx-e _%$%hd89259073%_)))
                                          (if (equal? _%$%e89279079%_ '#!key)
                                              (if (gx#stx-pair?
                                                   _%$%tl89269076%_)
                                                  (let ((_%$%e89289083%_
                                                         (gx#syntax-e
                                                          _%$%tl89269076%_)))
                                                    (let ((_%$%tl89309090%_
                                                           (##cdr _%$%e89289083%_))
                                                          (_%$%hd89299087%_
                                                           (##car _%$%e89289083%_)))
                                                      (_%__kont2160421605%_
                                                       _%$%tl89309090%_
                                                       _%$%hd89299087%_)))
                                                  (_%__kont2160621607%_
                                                   _%$%tl89269076%_
                                                   _%$%hd89259073%_))
                                              (_%__kont2160621607%_
                                               _%$%tl89269076%_
                                               _%$%hd89259073%_)))
                                        (_%__kont2160621607%_
                                         _%$%tl89269076%_
                                         _%$%hd89259073%_))))
                                 (_%__match2162221623%_
                                  (lambda (_%$%e89169116%_
                                           _%$%hd89179120%_
                                           _%$%tl89189123%_
                                           _%$%e89199126%_
                                           _%$%hd89209130%_
                                           _%$%tl89219133%_)
                                    (let ((_%$%g89139136%_ _%$%tl89219133%_)
                                          (_%$%g89149138%_ _%$%hd89209130%_)
                                          (_%$%g89159139%_ _%$%hd89179120%_))
                                      (if (gx#stx-keyword? _%$%g89159139%_)
                                          (_%__kont2160221603%_
                                           _%$%g89139136%_
                                           _%$%g89149138%_
                                           _%$%g89159139%_)
                                          (_%__match2162821629%_
                                           _%$%e89169116%_
                                           _%$%hd89179120%_
                                           _%$%tl89189123%_))))))
                            (if (gx#stx-pair? _%__stx2159921601%_)
                                (let ((_%$%e89169116%_
                                       (gx#syntax-e _%__stx2159921601%_)))
                                  (let ((_%$%tl89189123%_
                                         (##cdr _%$%e89169116%_))
                                        (_%$%hd89179120%_
                                         (##car _%$%e89169116%_)))
                                    (if (gx#stx-pair? _%$%tl89189123%_)
                                        (let ((_%$%e89199126%_
                                               (gx#syntax-e _%$%tl89189123%_)))
                                          (let ((_%$%tl89219133%_
                                                 (##cdr _%$%e89199126%_))
                                                (_%$%hd89209130%_
                                                 (##car _%$%e89199126%_)))
                                            (_%__match2162221623%_
                                             _%$%e89169116%_
                                             _%$%hd89179120%_
                                             _%$%tl89189123%_
                                             _%$%e89199126%_
                                             _%$%hd89209130%_
                                             _%$%tl89219133%_)))
                                        (_%__match2162821629%_
                                         _%$%e89169116%_
                                         _%$%hd89179120%_
                                         _%$%tl89189123%_))))
                                (_%__kont2160821609%_))))))))
                 (_%kw-lambda-split6033%_
                  (lambda (_%hd8630%_)
                    (let _%lp8633%_ ((_%rest8636%_ _%hd8630%_)
                                     (_%kwvar8638%_ '#f)
                                     (_%kwargs8639%_ '())
                                     (_%args8640%_ '()))
                      (let* ((_%__stx2167321675%_ _%rest8636%_)
                             (_%$%g86458675%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2167321675%_))))
                        (let ((_%__kont2167621677%_
                               (lambda (_%$%g86478794%_
                                        _%$%g86488796%_
                                        _%$%g86498797%_)
                                 (let ((_%key8811%_
                                        (gx#stx-e _%$%g86498797%_)))
                                   (if (find (lambda (_%kwarg8814%_)
                                               (eq? _%key8811%_
                                                    (car _%kwarg8814%_)))
                                             _%kwargs8639%_)
                                       (gx#raise-syntax-error
                                        '#f
                                        '"bad syntax; duplicate keyword argument"
                                        _%stx6025%_
                                        _%hd8630%_
                                        _%key8811%_)
                                       (let* ((_%__stx2164921651%_
                                               _%$%g86488796%_)
                                              (_%$%g88188833%_
                                               (lambda ()
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%__stx2164921651%_))))
                                         (let ((_%__kont2165221653%_
                                                (lambda (_%$%g88208871%_
                                                         _%$%g88218873%_)
                                                  (let ((__tmp23871
                                                         (cons (list _%key8811%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g88218873%_
                             _%$%g88208871%_)
                       _%kwargs8639%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp8633%_
                                                     _%$%g86478794%_
                                                     _%kwvar8638%_
                                                     __tmp23871
                                                     _%args8640%_))))
                                               (_%__kont2165421655%_
                                                (lambda ()
                                                  (let ((__tmp23872
                                                         (cons (list _%key8811%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g86488796%_
                             (cons (gx#datum->syntax '#f 'error)
                                   (cons '"Missing required keyword argument"
                                         (cons _%$%g86498797%_ '()))))
                       _%kwargs8639%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp8633%_
                                                     _%$%g86478794%_
                                                     _%kwvar8638%_
                                                     __tmp23872
                                                     _%args8640%_)))))
                                           (if (gx#stx-pair?
                                                _%__stx2164921651%_)
                                               (let ((_%$%e88228851%_
                                                      (gx#syntax-e
                                                       _%__stx2164921651%_)))
                                                 (let ((_%$%tl88248858%_
                                                        (##cdr _%$%e88228851%_))
                                                       (_%$%hd88238855%_
                                                        (##car _%$%e88228851%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl88248858%_)
                                                       (let ((_%$%e88258861%_
                                                              (gx#syntax-e
                                                               _%$%tl88248858%_)))
                                                         (let ((_%$%tl88278868%_
                                                                (##cdr _%$%e88258861%_))
                                                               (_%$%hd88268865%_
                                                                (##car _%$%e88258861%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl88278868%_)
                                                               (_%__kont2165221653%_
                                                                _%$%hd88268865%_
                                                                _%$%hd88238855%_)
                                                               (_%__kont2165421655%_))))
                                                       (_%__kont2165421655%_))))
                                               (_%__kont2165421655%_))))))))
                              (_%__kont2167821679%_
                               (lambda (_%$%g86568751%_ _%$%g86578753%_)
                                 (if _%kwvar8638%_
                                     (gx#raise-syntax-error
                                      '#f
                                      '"bad syntax; duplicate #!key argument"
                                      _%stx6025%_
                                      _%hd8630%_
                                      _%$%g86578753%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%lp8633%_
                                        _%$%g86568751%_
                                        _%$%g86578753%_
                                        _%kwargs8639%_
                                        _%args8640%_)))))
                              (_%__kont2168021681%_
                               (lambda (_%$%g86658703%_ _%$%g86668705%_)
                                 (let ((__tmp23873
                                        (cons _%$%g86668705%_ _%args8640%_)))
                                   (declare (not safe))
                                   (_%lp8633%_
                                    _%$%g86658703%_
                                    _%kwvar8638%_
                                    _%kwargs8639%_
                                    __tmp23873))))
                              (_%__kont2168221683%_
                               (lambda ()
                                 (values _%kwvar8638%_
                                         (reverse _%kwargs8639%_)
                                         (foldl cons
                                                _%rest8636%_
                                                _%args8640%_)))))
                          (let* ((_%__match2170221703%_
                                  (lambda (_%$%e86588727%_
                                           _%$%hd86598731%_
                                           _%$%tl86608734%_)
                                    (if (gx#stx-datum? _%$%hd86598731%_)
                                        (let ((_%$%e86618737%_
                                               (gx#stx-e _%$%hd86598731%_)))
                                          (if (equal? _%$%e86618737%_ '#!key)
                                              (if (gx#stx-pair?
                                                   _%$%tl86608734%_)
                                                  (let ((_%$%e86628741%_
                                                         (gx#syntax-e
                                                          _%$%tl86608734%_)))
                                                    (let ((_%$%tl86648748%_
                                                           (##cdr _%$%e86628741%_))
                                                          (_%$%hd86638745%_
                                                           (##car _%$%e86628741%_)))
                                                      (_%__kont2167821679%_
                                                       _%$%tl86648748%_
                                                       _%$%hd86638745%_)))
                                                  (_%__kont2168021681%_
                                                   _%$%tl86608734%_
                                                   _%$%hd86598731%_))
                                              (_%__kont2168021681%_
                                               _%$%tl86608734%_
                                               _%$%hd86598731%_)))
                                        (_%__kont2168021681%_
                                         _%$%tl86608734%_
                                         _%$%hd86598731%_))))
                                 (_%__match2169621697%_
                                  (lambda (_%$%e86508774%_
                                           _%$%hd86518778%_
                                           _%$%tl86528781%_
                                           _%$%e86538784%_
                                           _%$%hd86548788%_
                                           _%$%tl86558791%_)
                                    (let ((_%$%g86478794%_ _%$%tl86558791%_)
                                          (_%$%g86488796%_ _%$%hd86548788%_)
                                          (_%$%g86498797%_ _%$%hd86518778%_))
                                      (if (gx#stx-keyword? _%$%g86498797%_)
                                          (_%__kont2167621677%_
                                           _%$%g86478794%_
                                           _%$%g86488796%_
                                           _%$%g86498797%_)
                                          (_%__match2170221703%_
                                           _%$%e86508774%_
                                           _%$%hd86518778%_
                                           _%$%tl86528781%_))))))
                            (if (gx#stx-pair? _%__stx2167321675%_)
                                (let ((_%$%e86508774%_
                                       (gx#syntax-e _%__stx2167321675%_)))
                                  (let ((_%$%tl86528781%_
                                         (##cdr _%$%e86508774%_))
                                        (_%$%hd86518778%_
                                         (##car _%$%e86508774%_)))
                                    (if (gx#stx-pair? _%$%tl86528781%_)
                                        (let ((_%$%e86538784%_
                                               (gx#syntax-e _%$%tl86528781%_)))
                                          (let ((_%$%tl86558791%_
                                                 (##cdr _%$%e86538784%_))
                                                (_%$%hd86548788%_
                                                 (##car _%$%e86538784%_)))
                                            (_%__match2169621697%_
                                             _%$%e86508774%_
                                             _%$%hd86518778%_
                                             _%$%tl86528781%_
                                             _%$%e86538784%_
                                             _%$%hd86548788%_
                                             _%$%tl86558791%_)))
                                        (_%__match2170221703%_
                                         _%$%e86508774%_
                                         _%$%hd86518778%_
                                         _%$%tl86528781%_))))
                                (_%__kont2168221683%_))))))))
                 (_%check-duplicate-bindings6034%_
                  (lambda (_%hd8322%_)
                    (let _%lp8325%_ ((_%rest8328%_ _%hd8322%_)
                                     (_%ids8330%_ '()))
                      (let* ((_%__stx2174721749%_ _%rest8328%_)
                             (_%$%g83338345%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2174721749%_))))
                        (let ((_%__kont2175021751%_
                               (lambda (_%$%g83358373%_ _%$%g83368375%_)
                                 (if (gx#identifier? _%$%g83368375%_)
                                     (let ((__tmp23874
                                            (cons _%$%g83368375%_
                                                  _%ids8330%_)))
                                       (declare (not safe))
                                       (_%lp8325%_ _%$%g83358373%_ __tmp23874))
                                     (if (gx#stx-pair? _%$%g83368375%_)
                                         (let* ((_%$%g83948408%_
                                                 (lambda (_%$%g83958404%_)
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g83958404%_)))
                                                (_%$%g83938450%_
                                                 (lambda (_%$%g83958412%_)
                                                   (if (gx#stx-pair?
                                                        _%$%g83958412%_)
                                                       (let ((_%$%e83978415%_
                                                              (gx#syntax-e
                                                               _%$%g83958412%_)))
                                                         (let ((_%$%hd83988419%_
                                                                (##car _%$%e83978415%_))
                                                               (_%$%tl83998422%_
                                                                (##cdr _%$%e83978415%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl83998422%_)
                                                               (let ((_%$%e84008425%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl83998422%_)))
                         (let ((_%$%hd84018429%_ (##car _%$%e84008425%_))
                               (_%$%tl84028432%_ (##cdr _%$%e84008425%_)))
                           (if (gx#stx-null? _%$%tl84028432%_)
                               (let ((__tmp23875
                                      (cons _%$%hd83988419%_ _%ids8330%_)))
                                 (declare (not safe))
                                 (_%lp8325%_ _%$%g83358373%_ __tmp23875))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g83948408%_ _%$%g83958412%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g83948408%_ _%$%g83958412%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g83948408%_ _%$%g83958412%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (declare (not safe))
                                           (_%$%g83938450%_ _%$%g83368375%_))
                                         (if (gx#stx-keyword? _%$%g83368375%_)
                                             (let* ((_%$%g84568468%_
                                                     (lambda (_%$%g84578464%_)
                                                       (gx#raise-syntax-error
                                                        '#f
                                                        '"Bad syntax; invalid match target"
                                                        _%$%g84578464%_)))
                                                    (_%$%g84558571%_
                                                     (lambda (_%$%g84578472%_)
                                                       (if (gx#stx-pair?
                                                            _%$%g84578472%_)
                                                           (let ((_%$%e84608475%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%g84578472%_)))
                     (let ((_%$%hd84618479%_ (##car _%$%e84608475%_))
                           (_%$%tl84628482%_ (##cdr _%$%e84608475%_)))
                       (let* ((_%__stx2172321725%_ _%$%hd84618479%_)
                              (_%$%g85008514%_
                               (lambda ()
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx2172321725%_))))
                         (let ((_%__kont2172621727%_
                                (lambda (_%$%g85028552%_)
                                  (let ((__tmp23876
                                         (cons _%$%g85028552%_ _%ids8330%_)))
                                    (declare (not safe))
                                    (_%lp8325%_ _%$%tl84628482%_ __tmp23876))))
                               (_%__kont2172821729%_
                                (lambda ()
                                  (let ((__tmp23877
                                         (cons _%$%hd84618479%_ _%ids8330%_)))
                                    (declare (not safe))
                                    (_%lp8325%_
                                     _%$%tl84628482%_
                                     __tmp23877)))))
                           (if (gx#stx-pair? _%__stx2172321725%_)
                               (let ((_%$%e85038532%_
                                      (gx#syntax-e _%__stx2172321725%_)))
                                 (let ((_%$%tl85058539%_
                                        (##cdr _%$%e85038532%_))
                                       (_%$%hd85048536%_
                                        (##car _%$%e85038532%_)))
                                   (if (gx#stx-pair? _%$%tl85058539%_)
                                       (let ((_%$%e85068542%_
                                              (gx#syntax-e _%$%tl85058539%_)))
                                         (let ((_%$%tl85088549%_
                                                (##cdr _%$%e85068542%_))
                                               (_%$%hd85078546%_
                                                (##car _%$%e85068542%_)))
                                           (if (gx#stx-null? _%$%tl85088549%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont2172621727%_
                                                  _%$%hd85048536%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%__kont2172821729%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%__kont2172821729%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%__kont2172821729%_)))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g84568468%_ _%$%g84578472%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (declare (not safe))
                                               (_%$%g84558571%_
                                                _%$%g83358373%_))
                                             (if (eq? (gx#stx-e
                                                       _%$%g83368375%_)
                                                      '#!key)
                                                 (let* ((_%$%g85778589%_
                                                         (lambda (_%$%g85788585%_)
                                                           (gx#raise-syntax-error
                                                            '#f
                                                            '"Bad syntax; invalid match target"
                                                            _%$%g85788585%_)))
                                                        (_%$%g85768620%_
                                                         (lambda (_%$%g85788593%_)
                                                           (if (gx#stx-pair?
                                                                _%$%g85788593%_)
                                                               (let ((_%$%e85818596%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%g85788593%_)))
                         (let ((_%$%hd85828600%_ (##car _%$%e85818596%_))
                               (_%$%tl85838603%_ (##cdr _%$%e85818596%_)))
                           (let ((__tmp23878
                                  (cons _%$%hd85828600%_ _%ids8330%_)))
                             (declare (not safe))
                             (_%lp8325%_ _%$%tl85838603%_ __tmp23878))))
                       (let ()
                         (declare (not safe))
                         (_%$%g85778589%_ _%$%g85788593%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g85768620%_
                                                    _%$%g83358373%_))
                                                 (error '"BUG: check-duplicate-bindings"
                                                        _%stx6025%_
                                                        _%rest8328%_)))))))
                              (_%__kont2175221753%_
                               (lambda ()
                                 (gx#check-duplicate-identifiers
                                  (if (gx#stx-null? _%rest8328%_)
                                      _%ids8330%_
                                      (cons _%rest8328%_ _%ids8330%_))
                                  _%stx6025%_))))
                          (if (gx#stx-pair? _%__stx2174721749%_)
                              (let ((_%$%e83378363%_
                                     (gx#syntax-e _%__stx2174721749%_)))
                                (let ((_%$%tl83398370%_
                                       (##cdr _%$%e83378363%_))
                                      (_%$%hd83388367%_
                                       (##car _%$%e83378363%_)))
                                  (_%__kont2175021751%_
                                   _%$%tl83398370%_
                                   _%$%hd83388367%_)))
                              (_%__kont2175221753%_)))))))
                 (_%generate-opt-primary6035%_
                  (lambda (_%pre8118%_ _%opt8120%_ _%tail8121%_ _%body8122%_)
                    (let* ((_%$%g81248165%_
                            (lambda (_%$%g81258161%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g81258161%_)))
                           (_%$%g81238318%_
                            (lambda (_%$%g81258169%_)
                              (if (gx#stx-pair? _%$%g81258169%_)
                                  (let ((_%$%e81308172%_
                                         (gx#syntax-e _%$%g81258169%_)))
                                    (let ((_%$%hd81318176%_
                                           (##car _%$%e81308172%_))
                                          (_%$%tl81328179%_
                                           (##cdr _%$%e81308172%_)))
                                      (if (gx#stx-pair/null? _%$%hd81318176%_)
                                          (let ((_g23879_
                                                 (gx#syntax-split-splice
                                                  _%$%hd81318176%_
                                                  '0)))
                                            (begin
                                              (let ((_g23880_
                                                     (if (##values? _g23879_)
                                                         (##values-length
                                                          _g23879_)
                                                         1)))
                                                (if (not (##fx= _g23880_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23880_)))
                                              (let ((_%$%target81338182%_
                                                     (##values-ref _g23879_ 0))
                                                    (_%$%tl81358185%_
                                                     (##values-ref
                                                      _g23879_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl81358185%_)
                                                    (letrec ((_%$%loop81368188%_
                                                              (lambda (_%$%hd81348192%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%pre81408195%_)
                        (if (gx#stx-pair? _%$%hd81348192%_)
                            (let ((_%$%e81378197%_
                                   (gx#syntax-e _%$%hd81348192%_)))
                              (let ((_%$%lp-hd81388201%_
                                     (##car _%$%e81378197%_))
                                    (_%$%lp-tl81398204%_
                                     (##cdr _%$%e81378197%_)))
                                (let ((__tmp23881
                                       (cons _%$%lp-hd81388201%_
                                             _%$%pre81408195%_)))
                                  (declare (not safe))
                                  (_%$%loop81368188%_
                                   _%$%lp-tl81398204%_
                                   __tmp23881))))
                            (let ((_%$%pre81418207%_
                                   (reverse _%$%pre81408195%_)))
                              (if (gx#stx-pair? _%$%tl81328179%_)
                                  (let ((_%$%e81428210%_
                                         (gx#syntax-e _%$%tl81328179%_)))
                                    (let ((_%$%hd81438214%_
                                           (##car _%$%e81428210%_))
                                          (_%$%tl81448217%_
                                           (##cdr _%$%e81428210%_)))
                                      (if (gx#stx-pair/null? _%$%hd81438214%_)
                                          (let ((_g23882_
                                                 (gx#syntax-split-splice
                                                  _%$%hd81438214%_
                                                  '0)))
                                            (begin
                                              (let ((_g23883_
                                                     (if (##values? _g23882_)
                                                         (##values-length
                                                          _g23882_)
                                                         1)))
                                                (if (not (##fx= _g23883_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23883_)))
                                              (let ((_%$%target81458220%_
                                                     (##values-ref _g23882_ 0))
                                                    (_%$%tl81478223%_
                                                     (##values-ref
                                                      _g23882_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl81478223%_)
                                                    (letrec ((_%$%loop81488226%_
                                                              (lambda (_%$%hd81468230%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%opt81528233%_)
                        (if (gx#stx-pair? _%$%hd81468230%_)
                            (let ((_%$%e81498235%_
                                   (gx#syntax-e _%$%hd81468230%_)))
                              (let ((_%$%lp-hd81508239%_
                                     (##car _%$%e81498235%_))
                                    (_%$%lp-tl81518242%_
                                     (##cdr _%$%e81498235%_)))
                                (let ((__tmp23884
                                       (cons _%$%lp-hd81508239%_
                                             _%$%opt81528233%_)))
                                  (declare (not safe))
                                  (_%$%loop81488226%_
                                   _%$%lp-tl81518242%_
                                   __tmp23884))))
                            (let ((_%$%opt81538245%_
                                   (reverse _%$%opt81528233%_)))
                              (if (gx#stx-pair? _%$%tl81448217%_)
                                  (let ((_%$%e81548248%_
                                         (gx#syntax-e _%$%tl81448217%_)))
                                    (let ((_%$%hd81558252%_
                                           (##car _%$%e81548248%_))
                                          (_%$%tl81568255%_
                                           (##cdr _%$%e81548248%_)))
                                      (if (gx#stx-pair? _%$%tl81568255%_)
                                          (let ((_%$%e81578258%_
                                                 (gx#syntax-e
                                                  _%$%tl81568255%_)))
                                            (let ((_%$%hd81588262%_
                                                   (##car _%$%e81578258%_))
                                                  (_%$%tl81598265%_
                                                   (##cdr _%$%e81578258%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl81598265%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'lambda%)
                                                        (cons (foldr (lambda (_%$%g83018306%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      _%$%g83028309%_)
                               (cons _%$%g83018306%_ _%$%g83028309%_))
                             (foldr (lambda (_%$%g83038312%_ _%$%g83048315%_)
                                      (cons _%$%g83038312%_ _%$%g83048315%_))
                                    _%$%hd81558252%_
                                    _%$%opt81538245%_)
                             _%$%pre81418207%_)
                      _%$%hd81588262%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g81248165%_
                                                     _%$%g81258169%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81248165%_
                                             _%$%g81258169%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81248165%_ _%$%g81258169%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop81488226%_ _%$%target81458220%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g81248165%_
                                                       _%$%g81258169%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81248165%_
                                             _%$%g81258169%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81248165%_ _%$%g81258169%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop81368188%_ _%$%target81338182%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g81248165%_
                                                       _%$%g81258169%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g81248165%_
                                             _%$%g81258169%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g81248165%_ _%$%g81258169%_)))))
                           (__tmp23885
                            (list _%pre8118%_
                                  (map car _%opt8120%_)
                                  _%tail8121%_
                                  _%body8122%_)))
                      (declare (not safe))
                      (_%$%g81238318%_ __tmp23885))))
                 (_%generate-opt-dispatch6036%_
                  (lambda (_%primary8112%_
                           _%pre8114%_
                           _%opt8115%_
                           _%tail8116%_)
                    (cons (list _%pre8114%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-opt-clause6038%_
                                   _%primary8112%_
                                   _%pre8114%_
                                   _%opt8115%_)))
                          (let ()
                            (declare (not safe))
                            (_%generate-opt-dispatch*6037%_
                             _%primary8112%_
                             _%pre8114%_
                             _%opt8115%_
                             _%tail8116%_)))))
                 (_%generate-opt-dispatch*6037%_
                  (lambda (_%primary7669%_
                           _%pre7671%_
                           _%opt7672%_
                           _%tail7673%_)
                    (let _%recur7675%_ ((_%opt-rest7678%_ _%opt7672%_)
                                        (_%right7680%_ '()))
                      (if (pair? _%opt-rest7678%_)
                          (let* ((_%hd7684%_ (caar _%opt-rest7678%_))
                                 (_%rest7687%_ (##cdr _%opt-rest7678%_))
                                 (_%right*7690%_
                                  (cons _%hd7684%_ _%right7680%_))
                                 (_%$%g76937710%_
                                  (lambda (_%$%g76947706%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g76947706%_)))
                                 (_%$%g76927890%_
                                  (lambda (_%$%g76947714%_)
                                    (if (gx#stx-pair/null? _%$%g76947714%_)
                                        (let ((_g23886_
                                               (gx#syntax-split-splice
                                                _%$%g76947714%_
                                                '0)))
                                          (begin
                                            (let ((_g23887_
                                                   (if (##values? _g23886_)
                                                       (##values-length
                                                        _g23886_)
                                                       1)))
                                              (if (not (##fx= _g23887_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23887_)))
                                            (let ((_%$%target76967717%_
                                                   (##values-ref _g23886_ 0))
                                                  (_%$%tl76987720%_
                                                   (##values-ref _g23886_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl76987720%_)
                                                  (letrec ((_%$%loop76997723%_
                                                            (lambda (_%$%hd76977727%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%pre-bind77037730%_)
                      (if (gx#stx-pair? _%$%hd76977727%_)
                          (let ((_%$%e77007732%_
                                 (gx#syntax-e _%$%hd76977727%_)))
                            (let ((_%$%lp-hd77017736%_ (##car _%$%e77007732%_))
                                  (_%$%lp-tl77027739%_
                                   (##cdr _%$%e77007732%_)))
                              (let ((__tmp23888
                                     (cons _%$%lp-hd77017736%_
                                           _%$%pre-bind77037730%_)))
                                (declare (not safe))
                                (_%$%loop76997723%_
                                 _%$%lp-tl77027739%_
                                 __tmp23888))))
                          (let* ((_%$%pre-bind77047742%_
                                  (reverse _%$%pre-bind77037730%_))
                                 (_%$%g77677784%_
                                  (lambda (_%$%g77687780%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g77687780%_)))
                                 (_%$%g77667886%_
                                  (lambda (_%$%g77687788%_)
                                    (if (gx#stx-pair/null? _%$%g77687788%_)
                                        (let ((_g23889_
                                               (gx#syntax-split-splice
                                                _%$%g77687788%_
                                                '0)))
                                          (begin
                                            (let ((_g23890_
                                                   (if (##values? _g23889_)
                                                       (##values-length
                                                        _g23889_)
                                                       1)))
                                              (if (not (##fx= _g23890_ 2))
                                                  (error "Context expects 2 values"
                                                         _g23890_)))
                                            (let ((_%$%target77707791%_
                                                   (##values-ref _g23889_ 0))
                                                  (_%$%tl77727794%_
                                                   (##values-ref _g23889_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl77727794%_)
                                                  (letrec ((_%$%loop77737797%_
                                                            (lambda (_%$%hd77717801%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%opt-bind77777804%_)
                      (if (gx#stx-pair? _%$%hd77717801%_)
                          (let ((_%$%e77747806%_
                                 (gx#syntax-e _%$%hd77717801%_)))
                            (let ((_%$%lp-hd77757810%_ (##car _%$%e77747806%_))
                                  (_%$%lp-tl77767813%_
                                   (##cdr _%$%e77747806%_)))
                              (let ((__tmp23891
                                     (cons _%$%lp-hd77757810%_
                                           _%$%opt-bind77777804%_)))
                                (declare (not safe))
                                (_%$%loop77737797%_
                                 _%$%lp-tl77767813%_
                                 __tmp23891))))
                          (let* ((_%$%opt-bind77787816%_
                                  (reverse _%$%opt-bind77777804%_))
                                 (_%$%g78367844%_
                                  (lambda (_%$%g78377840%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g78377840%_)))
                                 (_%$%g78357882%_
                                  (lambda (_%$%g78377848%_)
                                    (cons (list (foldr (lambda (_%$%g78657870%_
                                                                _%$%g78667873%_)
                                                         (cons _%$%g78657870%_
                                                               _%$%g78667873%_))
                                                       (foldr (lambda (_%$%g78677876%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g78687879%_)
                        (cons _%$%g78677876%_ _%$%g78687879%_))
                      (cons _%$%g78377848%_ '())
                      _%$%opt-bind77787816%_)
               _%$%pre-bind77047742%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((__tmp23892
                                                       (append _%pre7671%_
                                                               (reverse _%right*7690%_))))
                                                  (declare (not safe))
                                                  (_%generate-opt-clause6038%_
                                                   _%primary7669%_
                                                   __tmp23892
                                                   _%rest7687%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%recur7675%_
                                             _%rest7687%_
                                             _%right*7690%_))))))
                            (declare (not safe))
                            (_%$%g78357882%_ _%hd7684%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop77737797%_
                                                       _%$%target77707791%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g77677784%_
                                                     _%$%g77687788%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g77677784%_ _%$%g77687788%_)))))
                                 (__tmp23893 (reverse _%right7680%_)))
                            (declare (not safe))
                            (_%$%g77667886%_ __tmp23893))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop76997723%_
                                                       _%$%target76967717%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g76937710%_
                                                     _%$%g76947714%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g76937710%_
                                           _%$%g76947714%_))))))
                            (declare (not safe))
                            (_%$%g76927890%_ _%pre7671%_))
                          (if (gx#stx-null? _%tail7673%_)
                              '()
                              (let* ((_%$%g78987939%_
                                      (lambda (_%$%g78997935%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g78997935%_)))
                                     (_%$%g78978108%_
                                      (lambda (_%$%g78997943%_)
                                        (if (gx#stx-pair? _%$%g78997943%_)
                                            (let ((_%$%e79047946%_
                                                   (gx#syntax-e
                                                    _%$%g78997943%_)))
                                              (let ((_%$%hd79057950%_
                                                     (##car _%$%e79047946%_))
                                                    (_%$%tl79067953%_
                                                     (##cdr _%$%e79047946%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd79057950%_)
                                                    (let ((_g23894_
                                                           (gx#syntax-split-splice
                                                            _%$%hd79057950%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g23895_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g23894_)
                           (##values-length _g23894_)
                           1)))
                  (if (not (##fx= _g23895_ 2))
                      (error "Context expects 2 values" _g23895_)))
                (let ((_%$%target79077956%_ (##values-ref _g23894_ 0))
                      (_%$%tl79097959%_ (##values-ref _g23894_ 1)))
                  (if (gx#stx-null? _%$%tl79097959%_)
                      (letrec ((_%$%loop79107962%_
                                (lambda (_%$%hd79087966%_ _%$%pre79147969%_)
                                  (if (gx#stx-pair? _%$%hd79087966%_)
                                      (let ((_%$%e79117971%_
                                             (gx#syntax-e _%$%hd79087966%_)))
                                        (let ((_%$%lp-hd79127975%_
                                               (##car _%$%e79117971%_))
                                              (_%$%lp-tl79137978%_
                                               (##cdr _%$%e79117971%_)))
                                          (let ((__tmp23896
                                                 (cons _%$%lp-hd79127975%_
                                                       _%$%pre79147969%_)))
                                            (declare (not safe))
                                            (_%$%loop79107962%_
                                             _%$%lp-tl79137978%_
                                             __tmp23896))))
                                      (let ((_%$%pre79157981%_
                                             (reverse _%$%pre79147969%_)))
                                        (if (gx#stx-pair? _%$%tl79067953%_)
                                            (let ((_%$%e79167984%_
                                                   (gx#syntax-e
                                                    _%$%tl79067953%_)))
                                              (let ((_%$%hd79177988%_
                                                     (##car _%$%e79167984%_))
                                                    (_%$%tl79187991%_
                                                     (##cdr _%$%e79167984%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%hd79177988%_)
                                                    (let ((_g23897_
                                                           (gx#syntax-split-splice
                                                            _%$%hd79177988%_
                                                            '0)))
                                                      (begin
                                                        (let ((_g23898_
                                                               (if (##values?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _g23897_)
                           (##values-length _g23897_)
                           1)))
                  (if (not (##fx= _g23898_ 2))
                      (error "Context expects 2 values" _g23898_)))
                (let ((_%$%target79197994%_ (##values-ref _g23897_ 0))
                      (_%$%tl79217997%_ (##values-ref _g23897_ 1)))
                  (if (gx#stx-null? _%$%tl79217997%_)
                      (letrec ((_%$%loop79228000%_
                                (lambda (_%$%hd79208004%_ _%$%opt79268007%_)
                                  (if (gx#stx-pair? _%$%hd79208004%_)
                                      (let ((_%$%e79238009%_
                                             (gx#syntax-e _%$%hd79208004%_)))
                                        (let ((_%$%lp-hd79248013%_
                                               (##car _%$%e79238009%_))
                                              (_%$%lp-tl79258016%_
                                               (##cdr _%$%e79238009%_)))
                                          (let ((__tmp23899
                                                 (cons _%$%lp-hd79248013%_
                                                       _%$%opt79268007%_)))
                                            (declare (not safe))
                                            (_%$%loop79228000%_
                                             _%$%lp-tl79258016%_
                                             __tmp23899))))
                                      (let ((_%$%opt79278019%_
                                             (reverse _%$%opt79268007%_)))
                                        (if (gx#stx-pair? _%$%tl79187991%_)
                                            (let ((_%$%e79288022%_
                                                   (gx#syntax-e
                                                    _%$%tl79187991%_)))
                                              (let ((_%$%hd79298026%_
                                                     (##car _%$%e79288022%_))
                                                    (_%$%tl79308029%_
                                                     (##cdr _%$%e79288022%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl79308029%_)
                                                    (let ((_%$%e79318032%_
                                                           (gx#syntax-e
                                                            _%$%tl79308029%_)))
                                                      (let ((_%$%hd79328036%_
                                                             (##car _%$%e79318032%_))
                                                            (_%$%tl79338039%_
                                                             (##cdr _%$%e79318032%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl79338039%_)
                                                            (list (list (foldr (lambda (_%$%g80758080%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                                _%$%g80768083%_)
                                         (cons _%$%g80758080%_
                                               _%$%g80768083%_))
                                       (foldr (lambda (_%$%g80778086%_
                                                       _%$%g80788089%_)
                                                (cons _%$%g80778086%_
                                                      _%$%g80788089%_))
                                              _%$%hd79298026%_
                                              _%$%opt79278019%_)
                                       _%$%pre79157981%_)
                                (gx#stx-wrap-source
                                 (cons (gx#datum->syntax '#f 'apply)
                                       (cons _%$%hd79328036%_
                                             (foldr (lambda (_%$%g80918096%_
                                                             _%$%g80928099%_)
                                                      (cons _%$%g80918096%_
                                                            _%$%g80928099%_))
                                                    (foldr (lambda (_%$%g80938102%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g80948105%_)
                     (cons _%$%g80938102%_ _%$%g80948105%_))
                   (cons _%$%hd79298026%_ '())
                   _%$%opt79278019%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%$%pre79157981%_)))
                                 (gx#stx-source _%stx6025%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g78987939%_ _%$%g78997943%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g78987939%_
                                                       _%$%g78997943%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g78987939%_
                                               _%$%g78997943%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop79228000%_ _%$%target79197994%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g78987939%_ _%$%g78997943%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g78987939%_
                                                       _%$%g78997943%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g78987939%_
                                               _%$%g78997943%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop79107962%_ _%$%target79077956%_ '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g78987939%_ _%$%g78997943%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g78987939%_
                                                       _%$%g78997943%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g78987939%_
                                               _%$%g78997943%_)))))
                                     (__tmp23900
                                      (list _%pre7671%_
                                            (reverse _%right7680%_)
                                            _%tail7673%_
                                            _%primary7669%_)))
                                (declare (not safe))
                                (_%$%g78978108%_ __tmp23900)))))))
                 (_%generate-opt-clause6038%_
                  (lambda (_%primary7371%_ _%pre7373%_ _%opt7374%_)
                    (let _%recur7376%_ ((_%opt-rest7379%_ _%opt7374%_)
                                        (_%right7381%_ '()))
                      (if (pair? _%opt-rest7379%_)
                          (let* ((_%hd7383%_ (##car _%opt-rest7379%_))
                                 (_%rest7386%_ (##cdr _%opt-rest7379%_))
                                 (_%$%g73897397%_
                                  (lambda (_%$%g73907393%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g73907393%_)))
                                 (_%$%g73887486%_
                                  (lambda (_%$%g73907401%_)
                                    (let* ((_%$%g74207428%_
                                            (lambda (_%$%g74217424%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g74217424%_)))
                                           (_%$%g74197482%_
                                            (lambda (_%$%g74217432%_)
                                              (let* ((_%$%g74487456%_
                                                      (lambda (_%$%g74497452%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g74497452%_)))
                                                     (_%$%g74477478%_
                                                      (lambda (_%$%g74497460%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'let-values)
                                                              (cons (cons (cons (cons _%$%g73907401%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons _%$%g74217432%_ '()))
                                  '())
                            (cons _%$%g74497460%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp23901
                                                      (let ((__tmp23902
                                                             (cons _%$%g73907401%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%right7381%_)))
                (declare (not safe))
                (_%recur7376%_ _%rest7386%_ __tmp23902))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g74477478%_ __tmp23901))))
                                           (__tmp23903 (cdr _%hd7383%_)))
                                      (declare (not safe))
                                      (_%$%g74197482%_ __tmp23903))))
                                 (__tmp23904 (car _%hd7383%_)))
                            (declare (not safe))
                            (_%$%g73887486%_ __tmp23904))
                          (let* ((_%$%g74907527%_
                                  (lambda (_%$%g74917523%_)
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g74917523%_)))
                                 (_%$%g74897665%_
                                  (lambda (_%$%g74917531%_)
                                    (if (gx#stx-pair? _%$%g74917531%_)
                                        (let ((_%$%e74957534%_
                                               (gx#syntax-e _%$%g74917531%_)))
                                          (let ((_%$%hd74967538%_
                                                 (##car _%$%e74957534%_))
                                                (_%$%tl74977541%_
                                                 (##cdr _%$%e74957534%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%hd74967538%_)
                                                (let ((_g23905_
                                                       (gx#syntax-split-splice
                                                        _%$%hd74967538%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g23906_
                                                           (if (##values?
                                                                _g23905_)
                                                               (##values-length
                                                                _g23905_)
                                                               1)))
                                                      (if (not (##fx= _g23906_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g23906_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target74987544%_
                                                           (##values-ref
                                                            _g23905_
                                                            0))
                                                          (_%$%tl75007547%_
                                                           (##values-ref
                                                            _g23905_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl75007547%_)
                                                          (letrec ((_%$%loop75017550%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd74997554%_ _%$%pre75057557%_)
                              (if (gx#stx-pair? _%$%hd74997554%_)
                                  (let ((_%$%e75027559%_
                                         (gx#syntax-e _%$%hd74997554%_)))
                                    (let ((_%$%lp-hd75037563%_
                                           (##car _%$%e75027559%_))
                                          (_%$%lp-tl75047566%_
                                           (##cdr _%$%e75027559%_)))
                                      (let ((__tmp23907
                                             (cons _%$%lp-hd75037563%_
                                                   _%$%pre75057557%_)))
                                        (declare (not safe))
                                        (_%$%loop75017550%_
                                         _%$%lp-tl75047566%_
                                         __tmp23907))))
                                  (let ((_%$%pre75067569%_
                                         (reverse _%$%pre75057557%_)))
                                    (if (gx#stx-pair? _%$%tl74977541%_)
                                        (let ((_%$%e75077572%_
                                               (gx#syntax-e _%$%tl74977541%_)))
                                          (let ((_%$%hd75087576%_
                                                 (##car _%$%e75077572%_))
                                                (_%$%tl75097579%_
                                                 (##cdr _%$%e75077572%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%hd75087576%_)
                                                (let ((_g23908_
                                                       (gx#syntax-split-splice
                                                        _%$%hd75087576%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g23909_
                                                           (if (##values?
                                                                _g23908_)
                                                               (##values-length
                                                                _g23908_)
                                                               1)))
                                                      (if (not (##fx= _g23909_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g23909_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target75107582%_
                                                           (##values-ref
                                                            _g23908_
                                                            0))
                                                          (_%$%tl75127585%_
                                                           (##values-ref
                                                            _g23908_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl75127585%_)
                                                          (letrec ((_%$%loop75137588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd75117592%_ _%$%opt75177595%_)
                              (if (gx#stx-pair? _%$%hd75117592%_)
                                  (let ((_%$%e75147597%_
                                         (gx#syntax-e _%$%hd75117592%_)))
                                    (let ((_%$%lp-hd75157601%_
                                           (##car _%$%e75147597%_))
                                          (_%$%lp-tl75167604%_
                                           (##cdr _%$%e75147597%_)))
                                      (let ((__tmp23910
                                             (cons _%$%lp-hd75157601%_
                                                   _%$%opt75177595%_)))
                                        (declare (not safe))
                                        (_%$%loop75137588%_
                                         _%$%lp-tl75167604%_
                                         __tmp23910))))
                                  (let ((_%$%opt75187607%_
                                         (reverse _%$%opt75177595%_)))
                                    (if (gx#stx-pair? _%$%tl75097579%_)
                                        (let ((_%$%e75197610%_
                                               (gx#syntax-e _%$%tl75097579%_)))
                                          (let ((_%$%hd75207614%_
                                                 (##car _%$%e75197610%_))
                                                (_%$%tl75217617%_
                                                 (##cdr _%$%e75197610%_)))
                                            (if (gx#stx-null? _%$%tl75217617%_)
                                                (gx#stx-wrap-source
                                                 (cons _%$%hd75207614%_
                                                       (foldr (lambda (_%$%g76487653%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g76497656%_)
                        (cons _%$%g76487653%_ _%$%g76497656%_))
                      (foldr (lambda (_%$%g76507659%_ _%$%g76517662%_)
                               (cons _%$%g76507659%_ _%$%g76517662%_))
                             '()
                             _%$%opt75187607%_)
                      _%$%pre75067569%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (gx#stx-source _%stx6025%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74907527%_
                                                   _%$%g74917531%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74907527%_
                                           _%$%g74917531%_))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop75137588%_ _%$%target75107582%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g74907527%_ _%$%g74917531%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74907527%_
                                                   _%$%g74917531%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74907527%_
                                           _%$%g74917531%_))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop75017550%_ _%$%target74987544%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g74907527%_ _%$%g74917531%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g74907527%_
                                                   _%$%g74917531%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g74907527%_ _%$%g74917531%_)))))
                                 (__tmp23911
                                  (list _%pre7373%_
                                        (reverse _%right7381%_)
                                        _%primary7371%_)))
                            (declare (not safe))
                            (_%$%g74897665%_ __tmp23911))))))
                 (_%generate-kw-primary6039%_
                  (lambda (_%key6638%_
                           _%kwargs6640%_
                           _%args6641%_
                           _%body6642%_)
                    (letrec ((_%make-body6644%_
                              (lambda (_%kwargs7240%_ _%kwvals7242%_)
                                (if (pair? _%kwargs7240%_)
                                    (let* ((_%kwarg7244%_
                                            (##car _%kwargs7240%_))
                                           (_%var7247%_ (cadr _%kwarg7244%_))
                                           (_%default7250%_
                                            (caddr _%kwarg7244%_))
                                           (_%kwval7253%_ (car _%kwvals7242%_))
                                           (_%rest-kwargs7256%_
                                            (##cdr _%kwargs7240%_))
                                           (_%rest-kwvals7259%_
                                            (cdr _%kwvals7242%_))
                                           (_%$%g72647287%_
                                            (lambda (_%$%g72657283%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g72657283%_)))
                                           (_%$%g72637367%_
                                            (lambda (_%$%g72657291%_)
                                              (if (gx#stx-pair?
                                                   _%$%g72657291%_)
                                                  (let ((_%$%e72707294%_
                                                         (gx#syntax-e
                                                          _%$%g72657291%_)))
                                                    (let ((_%$%hd72717298%_
                                                           (##car _%$%e72707294%_))
                                                          (_%$%tl72727301%_
                                                           (##cdr _%$%e72707294%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl72727301%_)
                                                          (let ((_%$%e72737304%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl72727301%_)))
                    (let ((_%$%hd72747308%_ (##car _%$%e72737304%_))
                          (_%$%tl72757311%_ (##cdr _%$%e72737304%_)))
                      (if (gx#stx-pair? _%$%tl72757311%_)
                          (let ((_%$%e72767314%_
                                 (gx#syntax-e _%$%tl72757311%_)))
                            (let ((_%$%hd72777318%_ (##car _%$%e72767314%_))
                                  (_%$%tl72787321%_ (##cdr _%$%e72767314%_)))
                              (if (gx#stx-pair? _%$%tl72787321%_)
                                  (let ((_%$%e72797324%_
                                         (gx#syntax-e _%$%tl72787321%_)))
                                    (let ((_%$%hd72807328%_
                                           (##car _%$%e72797324%_))
                                          (_%$%tl72817331%_
                                           (##cdr _%$%e72797324%_)))
                                      (if (gx#stx-null? _%$%tl72817331%_)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'let-values)
                                                (cons (cons (cons (cons _%$%hd72717298%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'eq?)
                                                  (cons _%$%hd72747308%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'absent-value)
                                                              '())))
                                            (cons _%$%hd72777318%_
                                                  (cons _%$%hd72747308%_
                                                        '()))))
                                '()))
                    '())
              (cons _%$%hd72807328%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g72647287%_
                                             _%$%g72657291%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g72647287%_ _%$%g72657291%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g72647287%_ _%$%g72657291%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g72647287%_ _%$%g72657291%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g72647287%_
                                                     _%$%g72657291%_)))))
                                           (__tmp23912
                                            (list _%var7247%_
                                                  _%kwval7253%_
                                                  _%default7250%_
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-body6644%_
                                                     _%rest-kwargs7256%_
                                                     _%rest-kwvals7259%_)))))
                                      (declare (not safe))
                                      (_%$%g72637367%_ __tmp23912))
                                    (cons 'begin _%body6642%_))))
                             (_%make-main6646%_
                              (lambda ()
                                (let* ((_%$%g70507058%_
                                        (lambda (_%$%g70517054%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g70517054%_)))
                                       (_%$%g70497232%_
                                        (lambda (_%$%g70517062%_)
                                          (let* ((_%$%g70777094%_
                                                  (lambda (_%$%g70787090%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g70787090%_)))
                                                 (_%$%g70767228%_
                                                  (lambda (_%$%g70787098%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g70787098%_)
                                                        (let ((_g23913_
                                                               (gx#syntax-split-splice
                                                                _%$%g70787098%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23914_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23913_)
                               (##values-length _g23913_)
                               1)))
                      (if (not (##fx= _g23914_ 2))
                          (error "Context expects 2 values" _g23914_)))
                    (let ((_%$%target70807101%_ (##values-ref _g23913_ 0))
                          (_%$%tl70827104%_ (##values-ref _g23913_ 1)))
                      (if (gx#stx-null? _%$%tl70827104%_)
                          (letrec ((_%$%loop70837107%_
                                    (lambda (_%$%hd70817111%_
                                             _%$%kwval70877114%_)
                                      (if (gx#stx-pair? _%$%hd70817111%_)
                                          (let ((_%$%e70847116%_
                                                 (gx#syntax-e
                                                  _%$%hd70817111%_)))
                                            (let ((_%$%lp-hd70857120%_
                                                   (##car _%$%e70847116%_))
                                                  (_%$%lp-tl70867123%_
                                                   (##cdr _%$%e70847116%_)))
                                              (let ((__tmp23915
                                                     (cons _%$%lp-hd70857120%_
                                                           _%$%kwval70877114%_)))
                                                (declare (not safe))
                                                (_%$%loop70837107%_
                                                 _%$%lp-tl70867123%_
                                                 __tmp23915))))
                                          (let* ((_%$%kwval70887126%_
                                                  (reverse _%$%kwval70877114%_))
                                                 (_%$%g71467154%_
                                                  (lambda (_%$%g71477150%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g71477150%_)))
                                                 (_%$%g71457224%_
                                                  (lambda (_%$%g71477158%_)
                                                    (let* ((_%$%g71747182%_
                                                            (lambda (_%$%g71757178%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g71757178%_)))
                                                           (_%$%g71737212%_
                                                            (lambda (_%$%g71757186%_)
                                                              (gx#stx-wrap-source
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'lambda)
                             (cons (cons _%$%g70517062%_
                                         (foldr (lambda (_%$%g72037206%_
                                                         _%$%g72047209%_)
                                                  (cons _%$%g72037206%_
                                                        _%$%g72047209%_))
                                                _%$%g71477158%_
                                                _%$%kwval70887126%_))
                                   (cons _%$%g71757186%_ '())))
                       (gx#stx-source _%stx6025%_))))
                   (__tmp23916
                    (let ((__tmp23917
                           (foldr (lambda (_%$%g72157218%_ _%$%g72167221%_)
                                    (cons _%$%g72157218%_ _%$%g72167221%_))
                                  '()
                                  _%$%kwval70887126%_)))
                      (declare (not safe))
                      (_%make-body6644%_ _%kwargs6640%_ __tmp23917))))
              (declare (not safe))
              (_%$%g71737212%_ __tmp23916)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g71457224%_ _%args6641%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop70837107%_ _%$%target70807101%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g70777094%_ _%$%g70787098%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g70777094%_ _%$%g70787098%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23918
                                                  (gx#gentemps
                                                   (map cadr _%kwargs6640%_))))
                                            (declare (not safe))
                                            (_%$%g70767228%_ __tmp23918))))
                                       (__tmp23919
                                        (let ((_%$e7236%_ _%key6638%_))
                                          (if _%$e7236%_
                                              _%$e7236%_
                                              (gx#syntax-local-introduce
                                               '@@keywords)))))
                                  (declare (not safe))
                                  (_%$%g70497232%_ __tmp23919))))
                             (_%make-dispatch6647%_
                              (lambda (_%main6747%_)
                                (let* ((_%$%g67506758%_
                                        (lambda (_%$%g67516754%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g67516754%_)))
                                       (_%$%g67497040%_
                                        (lambda (_%$%g67516762%_)
                                          (let* ((_%$%g67776794%_
                                                  (lambda (_%$%g67786790%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g67786790%_)))
                                                 (_%$%g67767036%_
                                                  (lambda (_%$%g67786798%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g67786798%_)
                                                        (let ((_g23920_
                                                               (gx#syntax-split-splice
                                                                _%$%g67786798%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23921_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23920_)
                               (##values-length _g23920_)
                               1)))
                      (if (not (##fx= _g23921_ 2))
                          (error "Context expects 2 values" _g23921_)))
                    (let ((_%$%target67806801%_ (##values-ref _g23920_ 0))
                          (_%$%tl67826804%_ (##values-ref _g23920_ 1)))
                      (if (gx#stx-null? _%$%tl67826804%_)
                          (letrec ((_%$%loop67836807%_
                                    (lambda (_%$%hd67816811%_ _%$%kw67876814%_)
                                      (if (gx#stx-pair? _%$%hd67816811%_)
                                          (let ((_%$%e67846816%_
                                                 (gx#syntax-e
                                                  _%$%hd67816811%_)))
                                            (let ((_%$%lp-hd67856820%_
                                                   (##car _%$%e67846816%_))
                                                  (_%$%lp-tl67866823%_
                                                   (##cdr _%$%e67846816%_)))
                                              (let ((__tmp23922
                                                     (cons _%$%lp-hd67856820%_
                                                           _%$%kw67876814%_)))
                                                (declare (not safe))
                                                (_%$%loop67836807%_
                                                 _%$%lp-tl67866823%_
                                                 __tmp23922))))
                                          (let* ((_%$%kw67886826%_
                                                  (reverse _%$%kw67876814%_))
                                                 (_%$%g68466863%_
                                                  (lambda (_%$%g68476859%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g68476859%_)))
                                                 (_%$%g68456997%_
                                                  (lambda (_%$%g68476867%_)
                                                    (if (gx#stx-pair/null?
                                                         _%$%g68476867%_)
                                                        (let ((_g23923_
                                                               (gx#syntax-split-splice
                                                                _%$%g68476867%_
                                                                '0)))
                                                          (begin
                                                            (let ((_g23924_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (if (##values? _g23923_)
                               (##values-length _g23923_)
                               1)))
                      (if (not (##fx= _g23924_ 2))
                          (error "Context expects 2 values" _g23924_)))
                    (let ((_%$%target68496870%_ (##values-ref _g23923_ 0))
                          (_%$%tl68516873%_ (##values-ref _g23923_ 1)))
                      (if (gx#stx-null? _%$%tl68516873%_)
                          (letrec ((_%$%loop68526876%_
                                    (lambda (_%$%hd68506880%_
                                             _%$%get-kw68566883%_)
                                      (if (gx#stx-pair? _%$%hd68506880%_)
                                          (let ((_%$%e68536885%_
                                                 (gx#syntax-e
                                                  _%$%hd68506880%_)))
                                            (let ((_%$%lp-hd68546889%_
                                                   (##car _%$%e68536885%_))
                                                  (_%$%lp-tl68556892%_
                                                   (##cdr _%$%e68536885%_)))
                                              (let ((__tmp23925
                                                     (cons _%$%lp-hd68546889%_
                                                           _%$%get-kw68566883%_)))
                                                (declare (not safe))
                                                (_%$%loop68526876%_
                                                 _%$%lp-tl68556892%_
                                                 __tmp23925))))
                                          (let* ((_%$%get-kw68576895%_
                                                  (reverse _%$%get-kw68566883%_))
                                                 (_%$%g69156923%_
                                                  (lambda (_%$%g69166919%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g69166919%_)))
                                                 (_%$%g69146993%_
                                                  (lambda (_%$%g69166927%_)
                                                    (let* ((_%$%g69436951%_
                                                            (lambda (_%$%g69446947%_)
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g69446947%_)))
                                                           (_%$%g69426981%_
                                                            (lambda (_%$%g69446955%_)
                                                              (if _%key6638%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g69446955%_
                          (cons (gx#datum->syntax '#f 'begin-annotation)
                                (cons (cons (gx#datum->syntax '#f '@kw-entry)
                                            (foldr (lambda (_%$%g69726975%_
                                                            _%$%g69736978%_)
                                                     (cons _%$%g69726975%_
                                                           _%$%g69736978%_))
                                                   '()
                                                   _%$%kw67886826%_))
                                      (cons _%$%g69446955%_ '()))))))
                   (__tmp23926
                    (gx#stx-wrap-source
                     (cons (gx#datum->syntax '#f 'lambda)
                           (cons (cons _%$%g67516762%_
                                       (gx#datum->syntax '#f 'args))
                                 (cons (cons (gx#datum->syntax '#f 'apply)
                                             (cons _%$%g69166927%_
                                                   (cons _%$%g67516762%_
                                                         (foldr (lambda (_%$%g69846987%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%g69856990%_)
                          (cons _%$%g69846987%_ _%$%g69856990%_))
                        (cons (gx#datum->syntax '#f 'args) '())
                        _%$%get-kw68576895%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '())))
                     (gx#stx-source _%stx6025%_))))
              (declare (not safe))
              (_%$%g69426981%_ __tmp23926)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g69146993%_ _%main6747%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop68526876%_ _%$%target68496870%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g68466863%_ _%$%g68476867%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g68466863%_ _%$%g68476867%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23927
                                                  (map (lambda (_%kwarg7001%_)
                                                         (let* ((_%$%g70047012%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g70057008%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g70057008%_)))
                        (_%$%g70037032%_
                         (lambda (_%$%g70057016%_)
                           (cons (gx#datum->syntax '#f 'symbolic-table-ref)
                                 (cons _%$%g67516762%_
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'quote)
                                                   (cons _%$%g70057016%_ '()))
                                             (cons (gx#datum->syntax
                                                    '#f
                                                    'absent-value)
                                                   '()))))))
                        (__tmp23928 (car _%kwarg7001%_)))
                   (declare (not safe))
                   (_%$%g70037032%_ __tmp23928)))
               _%kwargs6640%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%$%g68456997%_ __tmp23927))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop67836807%_ _%$%target67806801%_ '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g67776794%_ _%$%g67786798%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g67776794%_ _%$%g67786798%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23929
                                                  (map car _%kwargs6640%_)))
                                            (declare (not safe))
                                            (_%$%g67767036%_ __tmp23929))))
                                       (__tmp23930
                                        (let ((_%$e7044%_ _%key6638%_))
                                          (if _%$e7044%_
                                              _%$e7044%_
                                              (gx#syntax-local-introduce
                                               '@@keywords)))))
                                  (declare (not safe))
                                  (_%$%g67497040%_ __tmp23930)))))
                      (let* ((_%$%g66496657%_
                              (lambda (_%$%g66506653%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g66506653%_)))
                             (_%$%g66486743%_
                              (lambda (_%$%g66506661%_)
                                (let* ((_%$%g66776685%_
                                        (lambda (_%$%g66786681%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g66786681%_)))
                                       (_%$%g66766739%_
                                        (lambda (_%$%g66786689%_)
                                          (let* ((_%$%g67056713%_
                                                  (lambda (_%$%g67066709%_)
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%$%g67066709%_)))
                                                 (_%$%g67046735%_
                                                  (lambda (_%$%g67066717%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let-values)
                                                          (cons (cons (cons (cons _%$%g66506661%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                          '())
                                    (cons _%$%g67066717%_ '()))
                              '())
                        (cons _%$%g66786689%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp23931
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%make-main6646%_))))
                                            (declare (not safe))
                                            (_%$%g67046735%_ __tmp23931))))
                                       (__tmp23932
                                        (let ()
                                          (declare (not safe))
                                          (_%make-dispatch6647%_
                                           _%$%g66506661%_))))
                                  (declare (not safe))
                                  (_%$%g66766739%_ __tmp23932))))
                             (__tmp23933 (gx#genident 'kw-lambda-main)))
                        (declare (not safe))
                        (_%$%g66486743%_ __tmp23933)))))
                 (_%generate-kw-dispatch6040%_
                  (lambda (_%primary6551%_ _%kwargs6553%_ _%strict?6554%_)
                    (let* ((_%$%g65566575%_
                            (lambda (_%$%g65576571%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g65576571%_)))
                           (_%$%g65556634%_
                            (lambda (_%$%g65576579%_)
                              (if (gx#stx-pair? _%$%g65576579%_)
                                  (let ((_%$%e65616582%_
                                         (gx#syntax-e _%$%g65576579%_)))
                                    (let ((_%$%hd65626586%_
                                           (##car _%$%e65616582%_))
                                          (_%$%tl65636589%_
                                           (##cdr _%$%e65616582%_)))
                                      (if (gx#stx-pair? _%$%tl65636589%_)
                                          (let ((_%$%e65646592%_
                                                 (gx#syntax-e
                                                  _%$%tl65636589%_)))
                                            (let ((_%$%hd65656596%_
                                                   (##car _%$%e65646592%_))
                                                  (_%$%tl65666599%_
                                                   (##cdr _%$%e65646592%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl65666599%_)
                                                  (let ((_%$%e65676602%_
                                                         (gx#syntax-e
                                                          _%$%tl65666599%_)))
                                                    (let ((_%$%hd65686606%_
                                                           (##car _%$%e65676602%_))
                                                          (_%$%tl65696609%_
                                                           (##cdr _%$%e65676602%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl65696609%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'lambda%)
                        (cons _%$%hd65686606%_
                              (cons (cons (gx#datum->syntax '#f 'apply)
                                          (cons (gx#datum->syntax
                                                 '#f
                                                 'keyword-dispatch)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd65626586%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (cons _%$%hd65656596%_ (cons _%$%hd65686606%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g65566575%_ _%$%g65576579%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g65566575%_
                                                     _%$%g65576579%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g65566575%_
                                             _%$%g65576579%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g65566575%_ _%$%g65576579%_)))))
                           (__tmp23934
                            (list (if _%strict?6554%_
                                      (let ((__tmp23935
                                             (map car _%kwargs6553%_)))
                                        (declare (not safe))
                                        (_%generate-kw-table6041%_ __tmp23935))
                                      '#f)
                                  _%primary6551%_
                                  (gx#genident 'args))))
                      (declare (not safe))
                      (_%$%g65556634%_ __tmp23934))))
                 (_%generate-kw-table6041%_
                  (lambda (_%kws6525%_)
                    (let _%rehash6528%_ ((_%pht6531%_
                                          (##make-vector
                                           (length _%kws6525%_)
                                           '#f)))
                      (let _%lp6534%_ ((_%rest6537%_ _%kws6525%_))
                        (if (pair? _%rest6537%_)
                            (let* ((_%key6540%_ (##car _%rest6537%_))
                                   (_%rest6543%_ (##cdr _%rest6537%_))
                                   (_%pos6546%_
                                    (fxmodulo
                                     (keyword-hash _%key6540%_)
                                     (vector-length _%pht6531%_))))
                              (if (vector-ref _%pht6531%_ _%pos6546%_)
                                  (if (##fx< (vector-length _%pht6531%_) '8192)
                                      (let ((__tmp23936
                                             (make-vector
                                              (quotient
                                               (let ((_g20752_ '3)
                                                     (_g20753_
                                                      (vector-length
                                                       _%pht6531%_)))
                                                 (let ((_g20754_
                                                        (##fx*? _g20752_
                                                                _g20753_)))
                                                   (if _g20754_
                                                       _g20754_
                                                       (fx* _g20752_
                                                            _g20753_))))
                                               '2)
                                              '#f)))
                                        (declare (not safe))
                                        (_%rehash6528%_ __tmp23936))
                                      (error '"Unresolvable keyword collision"
                                             _%kws6525%_))
                                  (begin
                                    (vector-set!
                                     _%pht6531%_
                                     _%pos6546%_
                                     _%key6540%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%lp6534%_ _%rest6543%_)))))
                            _%pht6531%_))))))
          (let* ((_%__stx2176321765%_ _%stx6025%_)
                 (_%$%g60456076%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx2176321765%_))))
            (let ((_%__kont2176621767%_
                   (lambda (_%$%g60476506%_ _%$%g60486508%_)
                     (cons (gx#datum->syntax '#f 'lambda%)
                           (cons _%$%g60486508%_ _%$%g60476506%_))))
                  (_%__kont2176821769%_
                   (lambda (_%$%g60556280%_ _%$%g60566282%_)
                     (let ((_g23937_
                            (let ()
                              (declare (not safe))
                              (_%opt-lambda-split6031%_ _%$%g60566282%_))))
                       (begin
                         (let ((_g23938_
                                (if (##values? _g23937_)
                                    (##values-length _g23937_)
                                    1)))
                           (if (not (##fx= _g23938_ 3))
                               (error "Context expects 3 values" _g23938_)))
                         (let ((_%pre6295%_ (##values-ref _g23937_ 0))
                               (_%opt6297%_ (##values-ref _g23937_ 1))
                               (_%tail6298%_ (##values-ref _g23937_ 2)))
                           (let* ((_%$%g63006308%_
                                   (lambda (_%$%g63016304%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g63016304%_)))
                                  (_%$%g62996475%_
                                   (lambda (_%$%g63016312%_)
                                     (let* ((_%$%g63286336%_
                                             (lambda (_%$%g63296332%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g63296332%_)))
                                            (_%$%g63276471%_
                                             (lambda (_%$%g63296340%_)
                                               (let* ((_%$%g63566373%_
                                                       (lambda (_%$%g63576369%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g63576369%_)))
                                                      (_%$%g63556467%_
                                                       (lambda (_%$%g63576377%_)
                                                         (if (gx#stx-pair/null?
                                                              _%$%g63576377%_)
                                                             (let ((_g23939_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-split-splice _%$%g63576377%_ '0)))
                       (begin
                         (let ((_g23940_
                                (if (##values? _g23939_)
                                    (##values-length _g23939_)
                                    1)))
                           (if (not (##fx= _g23940_ 2))
                               (error "Context expects 2 values" _g23940_)))
                         (let ((_%$%target63596380%_ (##values-ref _g23939_ 0))
                               (_%$%tl63616383%_ (##values-ref _g23939_ 1)))
                           (if (gx#stx-null? _%$%tl63616383%_)
                               (letrec ((_%$%loop63626386%_
                                         (lambda (_%$%hd63606390%_
                                                  _%$%clause63666393%_)
                                           (if (gx#stx-pair? _%$%hd63606390%_)
                                               (let ((_%$%e63636395%_
                                                      (gx#syntax-e
                                                       _%$%hd63606390%_)))
                                                 (let ((_%$%lp-hd63646399%_
                                                        (##car _%$%e63636395%_))
                                                       (_%$%lp-tl63656402%_
                                                        (##cdr _%$%e63636395%_)))
                                                   (let ((__tmp23941
                                                          (cons _%$%lp-hd63646399%_
                                                                _%$%clause63666393%_)))
                                                     (declare (not safe))
                                                     (_%$%loop63626386%_
                                                      _%$%lp-tl63656402%_
                                                      __tmp23941))))
                                               (let* ((_%$%clause63676405%_
                                                       (reverse _%$%clause63666393%_))
                                                      (_%$%g64256433%_
                                                       (lambda (_%$%g64266429%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g64266429%_)))
                                                      (_%$%g64246455%_
                                                       (lambda (_%$%g64266437%_)
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'begin-annotation)
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              '@rich-lambda)
                             (cons (cons (gx#datum->syntax '#f 'let-values)
                                         (cons (cons (cons (cons _%$%g63016312%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())
                   (cons _%$%g63296340%_ '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())
                                               (cons _%$%g64266437%_ '())))
                                   '())))))
              (__tmp23942
               (gx#stx-wrap-source
                (cons (gx#datum->syntax '#f 'case-lambda)
                      (foldr (lambda (_%$%g64586461%_ _%$%g64596464%_)
                               (cons _%$%g64586461%_ _%$%g64596464%_))
                             '()
                             _%$%clause63676405%_))
                (gx#stx-source _%stx6025%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g64246455%_
                                                  __tmp23942))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop63626386%_
                                    _%$%target63596380%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g63566373%_ _%$%g63576377%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g63566373%_ _%$%g63576377%_)))))
              (__tmp23943
               (let ()
                 (declare (not safe))
                 (_%generate-opt-dispatch6036%_
                  _%$%g63016312%_
                  _%pre6295%_
                  _%opt6297%_
                  _%tail6298%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g63556467%_
                                                  __tmp23943))))
                                            (__tmp23944
                                             (gx#stx-wrap-source
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-opt-primary6035%_
                                                 _%pre6295%_
                                                 _%opt6297%_
                                                 _%tail6298%_
                                                 _%$%g60556280%_))
                                              (gx#stx-source _%stx6025%_))))
                                       (declare (not safe))
                                       (_%$%g63276471%_ __tmp23944))))
                                  (__tmp23945 (gx#genident 'opt-lambda)))
                             (declare (not safe))
                             (_%$%g62996475%_ __tmp23945)))))))
                  (_%__kont2177021771%_
                   (lambda (_%$%g60636103%_ _%$%g60646105%_)
                     (let* ((_%$%g61216128%_
                             (lambda (_%$%g61226124%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g61226124%_)))
                            (_%$%g61206249%_
                             (lambda (_%$%g61226132%_)
                               (let ((_g23946_
                                      (let ()
                                        (declare (not safe))
                                        (_%kw-lambda-split6033%_
                                         _%$%g60646105%_))))
                                 (begin
                                   (let ((_g23947_
                                          (if (##values? _g23946_)
                                              (##values-length _g23946_)
                                              1)))
                                     (if (not (##fx= _g23947_ 3))
                                         (error "Context expects 3 values"
                                                _g23947_)))
                                   (let ((_%key6141%_
                                          (##values-ref _g23946_ 0))
                                         (_%kwargs6143%_
                                          (##values-ref _g23946_ 1))
                                         (_%args6144%_
                                          (##values-ref _g23946_ 2)))
                                     (let* ((_%$%g61466154%_
                                             (lambda (_%$%g61476150%_)
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g61476150%_)))
                                            (_%$%g61456245%_
                                             (lambda (_%$%g61476158%_)
                                               (let* ((_%$%g61796187%_
                                                       (lambda (_%$%g61806183%_)
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%$%g61806183%_)))
                                                      (_%$%g61786241%_
                                                       (lambda (_%$%g61806191%_)
                                                         (let* ((_%$%g62076215%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g62086211%_)
                           (gx#raise-syntax-error
                            '#f
                            '"Bad syntax; invalid match target"
                            _%$%g62086211%_)))
                        (_%$%g62066237%_
                         (lambda (_%$%g62086219%_)
                           (cons (gx#datum->syntax '#f 'begin-annotation)
                                 (cons (gx#datum->syntax '#f '@rich-lambda)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    'let-values)
                                                   (cons (cons (cons (cons _%$%g61476158%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '())
                             (cons _%$%g61806191%_ '()))
                       '())
                 (cons _%$%g62086219%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())))))
                        (__tmp23948
                         (gx#stx-wrap-source
                          (let ((__tmp23949 (not _%key6141%_)))
                            (declare (not safe))
                            (_%generate-kw-dispatch6040%_
                             _%$%g61476158%_
                             _%kwargs6143%_
                             __tmp23949))
                          (gx#stx-source _%stx6025%_))))
                   (declare (not safe))
                   (_%$%g62066237%_ __tmp23948))))
              (__tmp23950
               (gx#stx-wrap-source
                (let ()
                  (declare (not safe))
                  (_%generate-kw-primary6039%_
                   _%key6141%_
                   _%kwargs6143%_
                   _%args6144%_
                   _%$%g60636103%_))
                (gx#stx-source _%stx6025%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%$%g61786241%_
                                                  __tmp23950))))
                                            (__tmp23951
                                             (gx#genident 'kw-lambda)))
                                       (declare (not safe))
                                       (_%$%g61456245%_ __tmp23951)))))))
                            (__tmp23952
                             (let ()
                               (declare (not safe))
                               (_%check-duplicate-bindings6034%_
                                _%$%g60646105%_))))
                       (declare (not safe))
                       (_%$%g61206249%_ __tmp23952)))))
              (let* ((_%__match2180821809%_
                      (lambda (_%$%e60656083%_
                               _%$%hd60666087%_
                               _%$%tl60676090%_
                               _%$%e60686093%_
                               _%$%hd60696097%_
                               _%$%tl60706100%_)
                        (let ((_%$%g60636103%_ _%$%tl60706100%_)
                              (_%$%g60646105%_ _%$%hd60696097%_))
                          (if (let ()
                                (declare (not safe))
                                (_%kw-lambda?6032%_ _%$%g60646105%_))
                              (_%__kont2177021771%_
                               _%$%g60636103%_
                               _%$%g60646105%_)
                              (let ()
                                (declare (not safe))
                                (_%$%g60456076%_))))))
                     (_%__match2179621797%_
                      (lambda (_%$%e60576260%_
                               _%$%hd60586264%_
                               _%$%tl60596267%_
                               _%$%e60606270%_
                               _%$%hd60616274%_
                               _%$%tl60626277%_)
                        (let ((_%$%g60556280%_ _%$%tl60626277%_)
                              (_%$%g60566282%_ _%$%hd60616274%_))
                          (if (let ()
                                (declare (not safe))
                                (_%opt-lambda?6030%_ _%$%g60566282%_))
                              (_%__kont2176821769%_
                               _%$%g60556280%_
                               _%$%g60566282%_)
                              (_%__match2180821809%_
                               _%$%e60576260%_
                               _%$%hd60586264%_
                               _%$%tl60596267%_
                               _%$%e60606270%_
                               _%$%hd60616274%_
                               _%$%tl60626277%_)))))
                     (_%__match2178421785%_
                      (lambda (_%$%e60496486%_
                               _%$%hd60506490%_
                               _%$%tl60516493%_
                               _%$%e60526496%_
                               _%$%hd60536500%_
                               _%$%tl60546503%_)
                        (let ((_%$%g60476506%_ _%$%tl60546503%_)
                              (_%$%g60486508%_ _%$%hd60536500%_))
                          (if (let ()
                                (declare (not safe))
                                (_%simple-lambda?6028%_ _%$%g60486508%_))
                              (_%__kont2176621767%_
                               _%$%g60476506%_
                               _%$%g60486508%_)
                              (_%__match2179621797%_
                               _%$%e60496486%_
                               _%$%hd60506490%_
                               _%$%tl60516493%_
                               _%$%e60526496%_
                               _%$%hd60536500%_
                               _%$%tl60546503%_))))))
                (if (gx#stx-pair? _%__stx2176321765%_)
                    (let ((_%$%e60496486%_ (gx#syntax-e _%__stx2176321765%_)))
                      (let ((_%$%tl60516493%_ (##cdr _%$%e60496486%_))
                            (_%$%hd60506490%_ (##car _%$%e60496486%_)))
                        (if (gx#stx-pair? _%$%tl60516493%_)
                            (let ((_%$%e60526496%_
                                   (gx#syntax-e _%$%tl60516493%_)))
                              (let ((_%$%tl60546503%_ (##cdr _%$%e60526496%_))
                                    (_%$%hd60536500%_ (##car _%$%e60526496%_)))
                                (_%__match2178421785%_
                                 _%$%e60496486%_
                                 _%$%hd60506490%_
                                 _%$%tl60516493%_
                                 _%$%e60526496%_
                                 _%$%hd60536500%_
                                 _%$%tl60546503%_)))
                            (let () (declare (not safe)) (_%$%g60456076%_)))))
                    (let () (declare (not safe)) (_%$%g60456076%_)))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#def|
      (lambda (_%$stx9542%_)
        (let* ((_%__stx2181121813%_ _%$stx9542%_)
               (_%$%g95509662%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2181121813%_))))
          (let ((_%__kont2181421815%_
                 (lambda (_%$%g955210100%_
                          _%$%g955310102%_
                          _%$%g955410103%_
                          _%$%g955510104%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons (cons _%$%g955510104%_ _%$%g955410103%_)
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g955310102%_
                                                 (foldr (lambda (_%$%g1012610129%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1012710132%_)
                  (cons _%$%g1012610129%_ _%$%g1012710132%_))
                '()
                _%$%g955210100%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont2181821819%_
                 (lambda (_%$%g95779987%_
                          _%$%g95789989%_
                          _%$%g95799990%_
                          _%$%g95809991%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g95809991%_ '())
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g95799990%_
                                                 (foldr (lambda (_%$%g1001610019%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1001710022%_)
                  (cons _%$%g1001610019%_ _%$%g1001710022%_))
                '()
                _%$%g95779987%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons 'macro:
                                           (cons _%$%g95789989%_ '())))))))
                (_%__kont2182221823%_
                 (lambda (_%$%g96069867%_ _%$%g96079869%_ _%$%g96089870%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96089870%_ '())
                               (cons (cons (gx#datum->syntax '#f 'lambda)
                                           (cons _%$%g96079869%_
                                                 (foldr (lambda (_%$%g98899892%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g98909895%_)
                  (cons _%$%g98899892%_ _%$%g98909895%_))
                '()
                _%$%g96069867%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont2182621827%_
                 (lambda (_%$%g96279785%_ _%$%g96289787%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96289787%_ '())
                               (cons _%$%g96279785%_ '())))))
                (_%__kont2182821829%_
                 (lambda (_%$%g96389723%_ _%$%g96399725%_ _%$%g96409726%_)
                   (cons (gx#datum->syntax '#f 'define-values)
                         (cons (cons _%$%g96409726%_ '())
                               (cons _%$%g96399725%_
                                     (cons 'macro:
                                           (cons _%$%g96389723%_ '()))))))))
            (let* ((_%__match2199021991%_
                    (lambda (_%$%e96419669%_
                             _%$%hd96429673%_
                             _%$%tl96439676%_
                             _%$%e96449679%_
                             _%$%hd96459683%_
                             _%$%tl96469686%_
                             _%$%e96479689%_
                             _%$%hd96489693%_
                             _%$%tl96499696%_
                             _%$%e96509699%_
                             _%$%hd96519703%_
                             _%$%tl96529706%_
                             _%$%e96539709%_
                             _%$%e96549713%_
                             _%$%hd96559717%_
                             _%$%tl96569720%_)
                      (let ((_%$%g96389723%_ _%$%hd96559717%_)
                            (_%$%g96399725%_ _%$%hd96489693%_)
                            (_%$%g96409726%_ _%$%hd96459683%_))
                        (if (and (gx#identifier? _%$%g96409726%_)
                                 (gx#identifier? _%$%g96389723%_))
                            (_%__kont2182821829%_
                             _%$%g96389723%_
                             _%$%g96399725%_
                             _%$%g96409726%_)
                            (let () (declare (not safe)) (_%$%g95509662%_))))))
                   (_%__match2197021971%_
                    (lambda (_%$%e96419669%_
                             _%$%hd96429673%_
                             _%$%tl96439676%_
                             _%$%e96449679%_
                             _%$%hd96459683%_
                             _%$%tl96469686%_
                             _%$%e96479689%_
                             _%$%hd96489693%_
                             _%$%tl96499696%_)
                      (if (gx#stx-pair? _%$%tl96499696%_)
                          (let ((_%$%e96509699%_
                                 (gx#syntax-e _%$%tl96499696%_)))
                            (let ((_%$%tl96529706%_ (##cdr _%$%e96509699%_))
                                  (_%$%hd96519703%_ (##car _%$%e96509699%_)))
                              (if (gx#stx-datum? _%$%hd96519703%_)
                                  (let ((_%$%e96539709%_
                                         (gx#stx-e _%$%hd96519703%_)))
                                    (if (equal? _%$%e96539709%_ 'macro:)
                                        (if (gx#stx-pair? _%$%tl96529706%_)
                                            (let ((_%$%e96549713%_
                                                   (gx#syntax-e
                                                    _%$%tl96529706%_)))
                                              (let ((_%$%tl96569720%_
                                                     (##cdr _%$%e96549713%_))
                                                    (_%$%hd96559717%_
                                                     (##car _%$%e96549713%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl96569720%_)
                                                    (_%__match2199021991%_
                                                     _%$%e96419669%_
                                                     _%$%hd96429673%_
                                                     _%$%tl96439676%_
                                                     _%$%e96449679%_
                                                     _%$%hd96459683%_
                                                     _%$%tl96469686%_
                                                     _%$%e96479689%_
                                                     _%$%hd96489693%_
                                                     _%$%tl96499696%_
                                                     _%$%e96509699%_
                                                     _%$%hd96519703%_
                                                     _%$%tl96529706%_
                                                     _%$%e96539709%_
                                                     _%$%e96549713%_
                                                     _%$%hd96559717%_
                                                     _%$%tl96569720%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g95509662%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g95509662%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g95509662%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g95509662%_)))))
                          (let () (declare (not safe)) (_%$%g95509662%_)))))
                   (_%__match2195221953%_
                    (lambda (_%$%e96299755%_
                             _%$%hd96309759%_
                             _%$%tl96319762%_
                             _%$%e96329765%_
                             _%$%hd96339769%_
                             _%$%tl96349772%_
                             _%$%e96359775%_
                             _%$%hd96369779%_
                             _%$%tl96379782%_)
                      (let ((_%$%g96279785%_ _%$%hd96369779%_)
                            (_%$%g96289787%_ _%$%hd96339769%_))
                        (if (gx#identifier? _%$%g96289787%_)
                            (_%__kont2182621827%_
                             _%$%g96279785%_
                             _%$%g96289787%_)
                            (let () (declare (not safe)) (_%$%g95509662%_))))))
                   (_%__match2194421945%_
                    (lambda (_%$%e96299755%_
                             _%$%hd96309759%_
                             _%$%tl96319762%_
                             _%$%e96329765%_
                             _%$%hd96339769%_
                             _%$%tl96349772%_)
                      (if (gx#stx-pair? _%$%tl96349772%_)
                          (let ((_%$%e96359775%_
                                 (gx#syntax-e _%$%tl96349772%_)))
                            (let ((_%$%tl96379782%_ (##cdr _%$%e96359775%_))
                                  (_%$%hd96369779%_ (##car _%$%e96359775%_)))
                              (if (gx#stx-null? _%$%tl96379782%_)
                                  (_%__match2195221953%_
                                   _%$%e96299755%_
                                   _%$%hd96309759%_
                                   _%$%tl96319762%_
                                   _%$%e96329765%_
                                   _%$%hd96339769%_
                                   _%$%tl96349772%_
                                   _%$%e96359775%_
                                   _%$%hd96369779%_
                                   _%$%tl96379782%_)
                                  (_%__match2197021971%_
                                   _%$%e96299755%_
                                   _%$%hd96309759%_
                                   _%$%tl96319762%_
                                   _%$%e96329765%_
                                   _%$%hd96339769%_
                                   _%$%tl96349772%_
                                   _%$%e96359775%_
                                   _%$%hd96369779%_
                                   _%$%tl96379782%_))))
                          (let () (declare (not safe)) (_%$%g95509662%_)))))
                   (_%__match2193221933%_
                    (lambda (_%$%e96099809%_
                             _%$%hd96109813%_
                             _%$%tl96119816%_
                             _%$%e96129819%_
                             _%$%hd96139823%_
                             _%$%tl96149826%_
                             _%$%e96159829%_
                             _%$%hd96169833%_
                             _%$%tl96179836%_
                             _%__splice2182421825%_
                             _%$%target96189839%_
                             _%$%tl96209842%_)
                      (letrec ((_%$%loop96219845%_
                                (lambda (_%$%hd96199849%_ _%$%body96259852%_)
                                  (if (gx#stx-pair? _%$%hd96199849%_)
                                      (let ((_%$%e96229854%_
                                             (gx#syntax-e _%$%hd96199849%_)))
                                        (let ((_%$%lp-tl96249861%_
                                               (##cdr _%$%e96229854%_))
                                              (_%$%lp-hd96239858%_
                                               (##car _%$%e96229854%_)))
                                          (let ((__tmp23953
                                                 (cons _%$%lp-hd96239858%_
                                                       _%$%body96259852%_)))
                                            (declare (not safe))
                                            (_%$%loop96219845%_
                                             _%$%lp-tl96249861%_
                                             __tmp23953))))
                                      (let ((_%$%body96269864%_
                                             (reverse _%$%body96259852%_)))
                                        (let ((_%$%g96069867%_
                                               _%$%body96269864%_)
                                              (_%$%g96079869%_
                                               _%$%tl96179836%_)
                                              (_%$%g96089870%_
                                               _%$%hd96169833%_))
                                          (if (gx#identifier? _%$%g96089870%_)
                                              (_%__kont2182221823%_
                                               _%$%g96069867%_
                                               _%$%g96079869%_
                                               _%$%g96089870%_)
                                              (_%__match2194421945%_
                                               _%$%e96099809%_
                                               _%$%hd96109813%_
                                               _%$%tl96119816%_
                                               _%$%e96129819%_
                                               _%$%hd96139823%_
                                               _%$%tl96149826%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop96219845%_ _%$%target96189839%_ '())))))
                   (_%__match2192421925%_
                    (lambda (_%$%e96099809%_
                             _%$%hd96109813%_
                             _%$%tl96119816%_
                             _%$%e96129819%_
                             _%$%hd96139823%_
                             _%$%tl96149826%_
                             _%$%e96159829%_
                             _%$%hd96169833%_
                             _%$%tl96179836%_)
                      (if (gx#stx-pair/null? _%$%tl96149826%_)
                          (let ((_%__splice2182421825%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl96149826%_
                                  '0)))
                            (let ((_%$%tl96209842%_
                                   (##vector-ref _%__splice2182421825%_ '1))
                                  (_%$%target96189839%_
                                   (##vector-ref _%__splice2182421825%_ '0)))
                              (if (gx#stx-null? _%$%tl96209842%_)
                                  (_%__match2193221933%_
                                   _%$%e96099809%_
                                   _%$%hd96109813%_
                                   _%$%tl96119816%_
                                   _%$%e96129819%_
                                   _%$%hd96139823%_
                                   _%$%tl96149826%_
                                   _%$%e96159829%_
                                   _%$%hd96169833%_
                                   _%$%tl96179836%_
                                   _%__splice2182421825%_
                                   _%$%target96189839%_
                                   _%$%tl96209842%_)
                                  (_%__match2194421945%_
                                   _%$%e96099809%_
                                   _%$%hd96109813%_
                                   _%$%tl96119816%_
                                   _%$%e96129819%_
                                   _%$%hd96139823%_
                                   _%$%tl96149826%_))))
                          (_%__match2194421945%_
                           _%$%e96099809%_
                           _%$%hd96109813%_
                           _%$%tl96119816%_
                           _%$%e96129819%_
                           _%$%hd96139823%_
                           _%$%tl96149826%_))))
                   (_%__match2190621907%_
                    (lambda (_%$%e95819905%_
                             _%$%hd95829909%_
                             _%$%tl95839912%_
                             _%$%e95849915%_
                             _%$%hd95859919%_
                             _%$%tl95869922%_
                             _%$%e95879925%_
                             _%$%hd95889929%_
                             _%$%tl95899932%_
                             _%$%e95909935%_
                             _%$%hd95919939%_
                             _%$%tl95929942%_
                             _%$%e95939945%_
                             _%$%e95949949%_
                             _%$%hd95959953%_
                             _%$%tl95969956%_
                             _%__splice2182021821%_
                             _%$%target95979959%_
                             _%$%tl95999962%_)
                      (letrec ((_%$%loop96009965%_
                                (lambda (_%$%hd95989969%_ _%$%body96049972%_)
                                  (if (gx#stx-pair? _%$%hd95989969%_)
                                      (let ((_%$%e96019974%_
                                             (gx#syntax-e _%$%hd95989969%_)))
                                        (let ((_%$%lp-tl96039981%_
                                               (##cdr _%$%e96019974%_))
                                              (_%$%lp-hd96029978%_
                                               (##car _%$%e96019974%_)))
                                          (let ((__tmp23954
                                                 (cons _%$%lp-hd96029978%_
                                                       _%$%body96049972%_)))
                                            (declare (not safe))
                                            (_%$%loop96009965%_
                                             _%$%lp-tl96039981%_
                                             __tmp23954))))
                                      (let ((_%$%body96059984%_
                                             (reverse _%$%body96049972%_)))
                                        (let ((_%$%g95779987%_
                                               _%$%body96059984%_)
                                              (_%$%g95789989%_
                                               _%$%hd95959953%_)
                                              (_%$%g95799990%_
                                               _%$%tl95899932%_)
                                              (_%$%g95809991%_
                                               _%$%hd95889929%_))
                                          (if (and (gx#identifier?
                                                    _%$%g95809991%_)
                                                   (gx#identifier?
                                                    _%$%g95789989%_))
                                              (_%__kont2181821819%_
                                               _%$%g95779987%_
                                               _%$%g95789989%_
                                               _%$%g95799990%_
                                               _%$%g95809991%_)
                                              (_%__match2192421925%_
                                               _%$%e95819905%_
                                               _%$%hd95829909%_
                                               _%$%tl95839912%_
                                               _%$%e95849915%_
                                               _%$%hd95859919%_
                                               _%$%tl95869922%_
                                               _%$%e95879925%_
                                               _%$%hd95889929%_
                                               _%$%tl95899932%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop96009965%_ _%$%target95979959%_ '())))))
                   (_%__match2188021881%_
                    (lambda (_%$%e95819905%_
                             _%$%hd95829909%_
                             _%$%tl95839912%_
                             _%$%e95849915%_
                             _%$%hd95859919%_
                             _%$%tl95869922%_
                             _%$%e95879925%_
                             _%$%hd95889929%_
                             _%$%tl95899932%_)
                      (if (gx#stx-pair? _%$%tl95869922%_)
                          (let ((_%$%e95909935%_
                                 (gx#syntax-e _%$%tl95869922%_)))
                            (let ((_%$%tl95929942%_ (##cdr _%$%e95909935%_))
                                  (_%$%hd95919939%_ (##car _%$%e95909935%_)))
                              (if (gx#stx-datum? _%$%hd95919939%_)
                                  (let ((_%$%e95939945%_
                                         (gx#stx-e _%$%hd95919939%_)))
                                    (if (equal? _%$%e95939945%_ 'macro:)
                                        (if (gx#stx-pair? _%$%tl95929942%_)
                                            (let ((_%$%e95949949%_
                                                   (gx#syntax-e
                                                    _%$%tl95929942%_)))
                                              (let ((_%$%tl95969956%_
                                                     (##cdr _%$%e95949949%_))
                                                    (_%$%hd95959953%_
                                                     (##car _%$%e95949949%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl95969956%_)
                                                    (let ((_%__splice2182021821%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl95969956%_
                                                            '0)))
                                                      (let ((_%$%tl95999962%_
                                                             (##vector-ref
                                                              _%__splice2182021821%_
                                                              '1))
                                                            (_%$%target95979959%_
                                                             (##vector-ref
                                                              _%__splice2182021821%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl95999962%_)
                                                            (_%__match2190621907%_
                                                             _%$%e95819905%_
                                                             _%$%hd95829909%_
                                                             _%$%tl95839912%_
                                                             _%$%e95849915%_
                                                             _%$%hd95859919%_
                                                             _%$%tl95869922%_
                                                             _%$%e95879925%_
                                                             _%$%hd95889929%_
                                                             _%$%tl95899932%_
                                                             _%$%e95909935%_
                                                             _%$%hd95919939%_
                                                             _%$%tl95929942%_
                                                             _%$%e95939945%_
                                                             _%$%e95949949%_
                                                             _%$%hd95959953%_
                                                             _%$%tl95969956%_
                                                             _%__splice2182021821%_
                                                             _%$%target95979959%_
                                                             _%$%tl95999962%_)
                                                            (_%__match2192421925%_
                                                             _%$%e95819905%_
                                                             _%$%hd95829909%_
                                                             _%$%tl95839912%_
                                                             _%$%e95849915%_
                                                             _%$%hd95859919%_
                                                             _%$%tl95869922%_
                                                             _%$%e95879925%_
                                                             _%$%hd95889929%_
                                                             _%$%tl95899932%_))))
                                                    (_%__match2192421925%_
                                                     _%$%e95819905%_
                                                     _%$%hd95829909%_
                                                     _%$%tl95839912%_
                                                     _%$%e95849915%_
                                                     _%$%hd95859919%_
                                                     _%$%tl95869922%_
                                                     _%$%e95879925%_
                                                     _%$%hd95889929%_
                                                     _%$%tl95899932%_))))
                                            (_%__match2192421925%_
                                             _%$%e95819905%_
                                             _%$%hd95829909%_
                                             _%$%tl95839912%_
                                             _%$%e95849915%_
                                             _%$%hd95859919%_
                                             _%$%tl95869922%_
                                             _%$%e95879925%_
                                             _%$%hd95889929%_
                                             _%$%tl95899932%_))
                                        (_%__match2192421925%_
                                         _%$%e95819905%_
                                         _%$%hd95829909%_
                                         _%$%tl95839912%_
                                         _%$%e95849915%_
                                         _%$%hd95859919%_
                                         _%$%tl95869922%_
                                         _%$%e95879925%_
                                         _%$%hd95889929%_
                                         _%$%tl95899932%_)))
                                  (_%__match2192421925%_
                                   _%$%e95819905%_
                                   _%$%hd95829909%_
                                   _%$%tl95839912%_
                                   _%$%e95849915%_
                                   _%$%hd95859919%_
                                   _%$%tl95869922%_
                                   _%$%e95879925%_
                                   _%$%hd95889929%_
                                   _%$%tl95899932%_))))
                          (_%__match2192421925%_
                           _%$%e95819905%_
                           _%$%hd95829909%_
                           _%$%tl95839912%_
                           _%$%e95849915%_
                           _%$%hd95859919%_
                           _%$%tl95869922%_
                           _%$%e95879925%_
                           _%$%hd95889929%_
                           _%$%tl95899932%_))))
                   (_%__match2186221863%_
                    (lambda (_%$%e955610032%_
                             _%$%hd955710036%_
                             _%$%tl955810039%_
                             _%$%e955910042%_
                             _%$%hd956010046%_
                             _%$%tl956110049%_
                             _%$%e956210052%_
                             _%$%hd956310056%_
                             _%$%tl956410059%_
                             _%$%e956510062%_
                             _%$%hd956610066%_
                             _%$%tl956710069%_
                             _%__splice2181621817%_
                             _%$%target956810072%_
                             _%$%tl957010075%_)
                      (letrec ((_%$%loop957110078%_
                                (lambda (_%$%hd956910082%_ _%$%body957510085%_)
                                  (if (gx#stx-pair? _%$%hd956910082%_)
                                      (let ((_%$%e957210087%_
                                             (gx#syntax-e _%$%hd956910082%_)))
                                        (let ((_%$%lp-tl957410094%_
                                               (##cdr _%$%e957210087%_))
                                              (_%$%lp-hd957310091%_
                                               (##car _%$%e957210087%_)))
                                          (let ((__tmp23955
                                                 (cons _%$%lp-hd957310091%_
                                                       _%$%body957510085%_)))
                                            (declare (not safe))
                                            (_%$%loop957110078%_
                                             _%$%lp-tl957410094%_
                                             __tmp23955))))
                                      (let ((_%$%body957610097%_
                                             (reverse _%$%body957510085%_)))
                                        (_%__kont2181421815%_
                                         _%$%body957610097%_
                                         _%$%tl956410059%_
                                         _%$%tl956710069%_
                                         _%$%hd956610066%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop957110078%_ _%$%target956810072%_ '()))))))
              (if (gx#stx-pair? _%__stx2181121813%_)
                  (let ((_%$%e955610032%_ (gx#syntax-e _%__stx2181121813%_)))
                    (let ((_%$%tl955810039%_ (##cdr _%$%e955610032%_))
                          (_%$%hd955710036%_ (##car _%$%e955610032%_)))
                      (if (gx#stx-pair? _%$%tl955810039%_)
                          (let ((_%$%e955910042%_
                                 (gx#syntax-e _%$%tl955810039%_)))
                            (let ((_%$%tl956110049%_ (##cdr _%$%e955910042%_))
                                  (_%$%hd956010046%_ (##car _%$%e955910042%_)))
                              (if (gx#stx-pair? _%$%hd956010046%_)
                                  (let ((_%$%e956210052%_
                                         (gx#syntax-e _%$%hd956010046%_)))
                                    (let ((_%$%tl956410059%_
                                           (##cdr _%$%e956210052%_))
                                          (_%$%hd956310056%_
                                           (##car _%$%e956210052%_)))
                                      (if (gx#stx-pair? _%$%hd956310056%_)
                                          (let ((_%$%e956510062%_
                                                 (gx#syntax-e
                                                  _%$%hd956310056%_)))
                                            (let ((_%$%tl956710069%_
                                                   (##cdr _%$%e956510062%_))
                                                  (_%$%hd956610066%_
                                                   (##car _%$%e956510062%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%tl956110049%_)
                                                  (let ((_%__splice2181621817%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%tl956110049%_
                                                          '0)))
                                                    (let ((_%$%tl957010075%_
                                                           (##vector-ref
                                                            _%__splice2181621817%_
                                                            '1))
                                                          (_%$%target956810072%_
                                                           (##vector-ref
                                                            _%__splice2181621817%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl957010075%_)
                                                          (_%__match2186221863%_
                                                           _%$%e955610032%_
                                                           _%$%hd955710036%_
                                                           _%$%tl955810039%_
                                                           _%$%e955910042%_
                                                           _%$%hd956010046%_
                                                           _%$%tl956110049%_
                                                           _%$%e956210052%_
                                                           _%$%hd956310056%_
                                                           _%$%tl956410059%_
                                                           _%$%e956510062%_
                                                           _%$%hd956610066%_
                                                           _%$%tl956710069%_
                                                           _%__splice2181621817%_
                                                           _%$%target956810072%_
                                                           _%$%tl957010075%_)
                                                          (_%__match2188021881%_
                                                           _%$%e955610032%_
                                                           _%$%hd955710036%_
                                                           _%$%tl955810039%_
                                                           _%$%e955910042%_
                                                           _%$%hd956010046%_
                                                           _%$%tl956110049%_
                                                           _%$%e956210052%_
                                                           _%$%hd956310056%_
                                                           _%$%tl956410059%_))))
                                                  (_%__match2188021881%_
                                                   _%$%e955610032%_
                                                   _%$%hd955710036%_
                                                   _%$%tl955810039%_
                                                   _%$%e955910042%_
                                                   _%$%hd956010046%_
                                                   _%$%tl956110049%_
                                                   _%$%e956210052%_
                                                   _%$%hd956310056%_
                                                   _%$%tl956410059%_))))
                                          (_%__match2188021881%_
                                           _%$%e955610032%_
                                           _%$%hd955710036%_
                                           _%$%tl955810039%_
                                           _%$%e955910042%_
                                           _%$%hd956010046%_
                                           _%$%tl956110049%_
                                           _%$%e956210052%_
                                           _%$%hd956310056%_
                                           _%$%tl956410059%_))))
                                  (_%__match2194421945%_
                                   _%$%e955610032%_
                                   _%$%hd955710036%_
                                   _%$%tl955810039%_
                                   _%$%e955910042%_
                                   _%$%hd956010046%_
                                   _%$%tl956110049%_))))
                          (let () (declare (not safe)) (_%$%g95509662%_)))))
                  (let () (declare (not safe)) (_%$%g95509662%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#def*|
      (lambda (_%$stx10142%_)
        (let* ((_%$%g1014610170%_
                (lambda (_%$%g1014710166%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1014710166%_)))
               (_%$%g1014510253%_
                (lambda (_%$%g1014710174%_)
                  (if (gx#stx-pair? _%$%g1014710174%_)
                      (let ((_%$%e1015010177%_
                             (gx#syntax-e _%$%g1014710174%_)))
                        (let ((_%$%hd1015110181%_ (##car _%$%e1015010177%_))
                              (_%$%tl1015210184%_ (##cdr _%$%e1015010177%_)))
                          (if (gx#stx-pair? _%$%tl1015210184%_)
                              (let ((_%$%e1015310187%_
                                     (gx#syntax-e _%$%tl1015210184%_)))
                                (let ((_%$%hd1015410191%_
                                       (##car _%$%e1015310187%_))
                                      (_%$%tl1015510194%_
                                       (##cdr _%$%e1015310187%_)))
                                  (if (gx#stx-pair/null? _%$%tl1015510194%_)
                                      (let ((_g23956_
                                             (gx#syntax-split-splice
                                              _%$%tl1015510194%_
                                              '0)))
                                        (begin
                                          (let ((_g23957_
                                                 (if (##values? _g23956_)
                                                     (##values-length _g23956_)
                                                     1)))
                                            (if (not (##fx= _g23957_ 2))
                                                (error "Context expects 2 values"
                                                       _g23957_)))
                                          (let ((_%$%target1015610197%_
                                                 (##values-ref _g23956_ 0))
                                                (_%$%tl1015810200%_
                                                 (##values-ref _g23956_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1015810200%_)
                                                (letrec ((_%$%loop1015910203%_
                                                          (lambda (_%$%hd1015710207%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clauses1016310210%_)
                    (if (gx#stx-pair? _%$%hd1015710207%_)
                        (let ((_%$%e1016010212%_
                               (gx#syntax-e _%$%hd1015710207%_)))
                          (let ((_%$%lp-hd1016110216%_
                                 (##car _%$%e1016010212%_))
                                (_%$%lp-tl1016210219%_
                                 (##cdr _%$%e1016010212%_)))
                            (let ((__tmp23958
                                   (cons _%$%lp-hd1016110216%_
                                         _%$%clauses1016310210%_)))
                              (declare (not safe))
                              (_%$%loop1015910203%_
                               _%$%lp-tl1016210219%_
                               __tmp23958))))
                        (let ((_%$%clauses1016410222%_
                               (reverse _%$%clauses1016310210%_)))
                          (if (gx#identifier? _%$%hd1015410191%_)
                              (cons (gx#datum->syntax '#f 'define-values)
                                    (cons (cons _%$%hd1015410191%_ '())
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'case-lambda)
                                                      (foldr (lambda (_%$%g1024410247%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1024510250%_)
                       (cons _%$%g1024410247%_ _%$%g1024510250%_))
                     '()
                     _%$%clauses1016410222%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              (let ()
                                (declare (not safe))
                                (_%$%g1014610170%_ _%$%g1014710174%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1015910203%_
                                                     _%$%target1015610197%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1014610170%_
                                                   _%$%g1014710174%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1014610170%_
                                         _%$%g1014710174%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1014610170%_ _%$%g1014710174%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1014610170%_ _%$%g1014710174%_))))))
          (declare (not safe))
          (_%$%g1014510253%_ _%$stx10142%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#defvalues|
      (lambda (_%$stx10258%_)
        (let* ((_%$%g1026210280%_
                (lambda (_%$%g1026310276%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1026310276%_)))
               (_%$%g1026110335%_
                (lambda (_%$%g1026310284%_)
                  (if (gx#stx-pair? _%$%g1026310284%_)
                      (let ((_%$%e1026610287%_
                             (gx#syntax-e _%$%g1026310284%_)))
                        (let ((_%$%hd1026710291%_ (##car _%$%e1026610287%_))
                              (_%$%tl1026810294%_ (##cdr _%$%e1026610287%_)))
                          (if (gx#stx-pair? _%$%tl1026810294%_)
                              (let ((_%$%e1026910297%_
                                     (gx#syntax-e _%$%tl1026810294%_)))
                                (let ((_%$%hd1027010301%_
                                       (##car _%$%e1026910297%_))
                                      (_%$%tl1027110304%_
                                       (##cdr _%$%e1026910297%_)))
                                  (if (gx#stx-pair? _%$%tl1027110304%_)
                                      (let ((_%$%e1027210307%_
                                             (gx#syntax-e _%$%tl1027110304%_)))
                                        (let ((_%$%hd1027310311%_
                                               (##car _%$%e1027210307%_))
                                              (_%$%tl1027410314%_
                                               (##cdr _%$%e1027210307%_)))
                                          (if (gx#stx-null? _%$%tl1027410314%_)
                                              (if (gx#identifier-list?
                                                   _%$%hd1027010301%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'define-values)
                                                        (cons _%$%hd1027010301%_
                                                              (cons _%$%hd1027310311%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1026210280%_
                                                     _%$%g1026310284%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1026210280%_
                                                 _%$%g1026310284%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1026210280%_
                                         _%$%g1026310284%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1026210280%_ _%$%g1026310284%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1026210280%_ _%$%g1026310284%_))))))
          (declare (not safe))
          (_%$%g1026110335%_ _%$stx10258%_))))
    (define |gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
      (lambda (_%x10350%_)
        (if (or (eq? (gx#current-compilation-target) 'js)
                (gx#current-portable-fixnums?))
            (gx#portable-fixnum? _%x10350%_)
            (fixnum? _%x10350%_))))
    (define |gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
      (lambda (_%x10339%_)
        (let ((_%$e10342%_ (symbol? _%x10339%_)))
          (if _%$e10342%_
              _%$e10342%_
              (let ((_%$e10346%_ (keyword? _%x10339%_)))
                (if _%$e10346%_
                    _%$e10346%_
                    (if (number? _%x10339%_)
                        (|gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
                         _%x10339%_)
                        (immediate? _%x10339%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#case|
      (lambda (_%$stx10357%_)
        (let* ((_%$%g1036110385%_
                (lambda (_%$%g1036210381%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1036210381%_)))
               (_%$%g1036010468%_
                (lambda (_%$%g1036210389%_)
                  (if (gx#stx-pair? _%$%g1036210389%_)
                      (let ((_%$%e1036510392%_
                             (gx#syntax-e _%$%g1036210389%_)))
                        (let ((_%$%hd1036610396%_ (##car _%$%e1036510392%_))
                              (_%$%tl1036710399%_ (##cdr _%$%e1036510392%_)))
                          (if (gx#stx-pair? _%$%tl1036710399%_)
                              (let ((_%$%e1036810402%_
                                     (gx#syntax-e _%$%tl1036710399%_)))
                                (let ((_%$%hd1036910406%_
                                       (##car _%$%e1036810402%_))
                                      (_%$%tl1037010409%_
                                       (##cdr _%$%e1036810402%_)))
                                  (if (gx#stx-pair/null? _%$%tl1037010409%_)
                                      (let ((_g23959_
                                             (gx#syntax-split-splice
                                              _%$%tl1037010409%_
                                              '0)))
                                        (begin
                                          (let ((_g23960_
                                                 (if (##values? _g23959_)
                                                     (##values-length _g23959_)
                                                     1)))
                                            (if (not (##fx= _g23960_ 2))
                                                (error "Context expects 2 values"
                                                       _g23960_)))
                                          (let ((_%$%target1037110412%_
                                                 (##values-ref _g23959_ 0))
                                                (_%$%tl1037310415%_
                                                 (##values-ref _g23959_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1037310415%_)
                                                (letrec ((_%$%loop1037410418%_
                                                          (lambda (_%$%hd1037210422%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%clause1037810425%_)
                    (if (gx#stx-pair? _%$%hd1037210422%_)
                        (let ((_%$%e1037510427%_
                               (gx#syntax-e _%$%hd1037210422%_)))
                          (let ((_%$%lp-hd1037610431%_
                                 (##car _%$%e1037510427%_))
                                (_%$%lp-tl1037710434%_
                                 (##cdr _%$%e1037510427%_)))
                            (let ((__tmp23961
                                   (cons _%$%lp-hd1037610431%_
                                         _%$%clause1037810425%_)))
                              (declare (not safe))
                              (_%$%loop1037410418%_
                               _%$%lp-tl1037710434%_
                               __tmp23961))))
                        (let ((_%$%clause1037910437%_
                               (reverse _%$%clause1037810425%_)))
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (cons (gx#datum->syntax '#f '$e)
                                            (cons _%$%hd1036910406%_ '()))
                                      (cons (cons (gx#datum->syntax '#f '~case)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         '$e)
                                                        (foldr (lambda (_%$%g1045910462%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g1046010465%_)
                         (cons _%$%g1045910462%_ _%$%g1046010465%_))
                       '()
                       _%$%clause1037910437%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1037410418%_
                                                     _%$%target1037110412%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1036110385%_
                                                   _%$%g1036210389%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1036110385%_
                                         _%$%g1036210389%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1036110385%_ _%$%g1036210389%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1036110385%_ _%$%g1036210389%_))))))
          (declare (not safe))
          (_%$%g1036010468%_ _%$stx10357%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case|
      (lambda (_%stx10473%_)
        (letrec ((_%parse-clauses10476%_
                  (lambda (_%e12921%_ _%clauses12923%_)
                    (let _%lp12925%_ ((_%rest12928%_ _%clauses12923%_)
                                      (_%datums12930%_ '())
                                      (_%dispatch12931%_ '())
                                      (_%default12932%_ '#f))
                      (let* ((_%__stx2208922091%_ _%rest12928%_)
                             (_%$%g1293512947%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2208922091%_))))
                        (let ((_%__kont2209222093%_
                               (lambda (_%$%g1293712979%_ _%$%g1293812981%_)
                                 (let* ((_%__stx2199321995%_ _%$%g1293812981%_)
                                        (_%$%g1299913072%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2199321995%_))))
                                   (let ((_%__kont2199621997%_
                                          (lambda (_%$%g1300113429%_)
                                            (if (gx#stx-null?
                                                 _%$%g1293712979%_)
                                                (let* ((_%$%g1344413452%_
                                                        (lambda (_%$%g1344513448%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1344513448%_)))
                                                       (_%$%g1344313471%_
                                                        (lambda (_%$%g1344513456%_)
                                                          (let ((__tmp23962
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g1300113429%_
                               (cons _%$%g1344513456%_ '()))))
                    (declare (not safe))
                    (_%lp12925%_
                     '()
                     _%datums12930%_
                     _%dispatch12931%_
                     __tmp23962)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1344313471%_
                                                   _%e12921%_))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced else clause"
                                                 _%stx10473%_
                                                 _%$%g1293812981%_))))
                                         (_%__kont2199821999%_
                                          (lambda (_%$%g1301113369%_)
                                            (if (gx#stx-null?
                                                 _%$%g1293712979%_)
                                                (let ((__tmp23963
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              'begin)
                                                             (foldr (lambda (_%$%g1338313386%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g1338413389%_)
                              (cons _%$%g1338313386%_ _%$%g1338413389%_))
                            '()
                            _%$%g1301113369%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%lp12925%_
                                                   '()
                                                   _%datums12930%_
                                                   _%dispatch12931%_
                                                   __tmp23963))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Misplaced else clause"
                                                 _%stx10473%_
                                                 _%$%g1293812981%_))))
                                         (_%__kont2200222003%_
                                          (lambda (_%$%g1302413256%_
                                                   _%$%g1302513258%_)
                                            (if (null? (foldr (lambda (_%$%g1327613279%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1327713282%_)
                        (cons _%$%g1327613279%_ _%$%g1327713282%_))
                      '()
                      _%$%g1302513258%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp12925%_
                                                   _%$%g1293712979%_
                                                   _%datums12930%_
                                                   _%dispatch12931%_
                                                   _%default12932%_))
                                                (let* ((_%$%g1328513293%_
                                                        (lambda (_%$%g1328613289%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1328613289%_)))
                                                       (_%$%g1328413320%_
                                                        (lambda (_%$%g1328613297%_)
                                                          (let ((__tmp23965
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (map gx#stx-e
                                    (foldr (lambda (_%$%g1331113314%_
                                                    _%$%g1331213317%_)
                                             (cons _%$%g1331113314%_
                                                   _%$%g1331213317%_))
                                           '()
                                           _%$%g1302513258%_))
                               _%datums12930%_))
                        (__tmp23964
                         (cons (cons _%$%g1302413256%_
                                     (cons _%$%g1328613297%_ '()))
                               _%dispatch12931%_)))
                    (declare (not safe))
                    (_%lp12925%_
                     _%$%g1293712979%_
                     __tmp23965
                     __tmp23964
                     _%default12932%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1328413320%_
                                                   _%e12921%_)))))
                                         (_%__kont2200622007%_
                                          (lambda (_%$%g1304413145%_
                                                   _%$%g1304513147%_)
                                            (if (null? (foldr (lambda (_%$%g1316613169%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1316713172%_)
                        (cons _%$%g1316613169%_ _%$%g1316713172%_))
                      '()
                      _%$%g1304513147%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%lp12925%_
                                                   _%$%g1293712979%_
                                                   _%datums12930%_
                                                   _%dispatch12931%_
                                                   _%default12932%_))
                                                (let ((__tmp23967
                                                       (cons (map gx#stx-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g1317413177%_ _%$%g1317513180%_)
                                   (cons _%$%g1317413177%_ _%$%g1317513180%_))
                                 '()
                                 _%$%g1304513147%_))
                     _%datums12930%_))
              (__tmp23966
               (cons (cons (gx#datum->syntax '#f 'begin)
                           (foldr (lambda (_%$%g1318213185%_ _%$%g1318313188%_)
                                    (cons _%$%g1318213185%_ _%$%g1318313188%_))
                                  '()
                                  _%$%g1304413145%_))
                     _%dispatch12931%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%lp12925%_
                                                   _%$%g1293712979%_
                                                   __tmp23967
                                                   __tmp23966
                                                   _%default12932%_))))))
                                     (let* ((_%__match2208622087%_
                                             (lambda (_%$%e1304613079%_
                                                      _%$%hd1304713083%_
                                                      _%$%tl1304813086%_
                                                      _%__splice2200822009%_
                                                      _%$%target1304913089%_
                                                      _%$%tl1305113092%_)
                                               (letrec ((_%$%loop1305213095%_
                                                         (lambda (_%$%hd1305013099%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%datum1305613102%_)
                   (if (gx#stx-pair? _%$%hd1305013099%_)
                       (let ((_%$%e1305313104%_
                              (gx#syntax-e _%$%hd1305013099%_)))
                         (let ((_%$%lp-tl1305513111%_
                                (##cdr _%$%e1305313104%_))
                               (_%$%lp-hd1305413108%_
                                (##car _%$%e1305313104%_)))
                           (let ((__tmp23968
                                  (cons _%$%lp-hd1305413108%_
                                        _%$%datum1305613102%_)))
                             (declare (not safe))
                             (_%$%loop1305213095%_
                              _%$%lp-tl1305513111%_
                              __tmp23968))))
                       (let ((_%$%datum1305713114%_
                              (reverse _%$%datum1305613102%_)))
                         (if (gx#stx-pair/null? _%$%tl1304813086%_)
                             (let ((_%__splice2201022011%_
                                    (gx#syntax-split-splice->vector
                                     _%$%tl1304813086%_
                                     '0)))
                               (let ((_%$%tl1306013120%_
                                      (##vector-ref _%__splice2201022011%_ '1))
                                     (_%$%target1305813117%_
                                      (##vector-ref
                                       _%__splice2201022011%_
                                       '0)))
                                 (if (gx#stx-null? _%$%tl1306013120%_)
                                     (letrec ((_%$%loop1306113123%_
                                               (lambda (_%$%hd1305913127%_
                                                        _%$%body1306513130%_)
                                                 (if (gx#stx-pair?
                                                      _%$%hd1305913127%_)
                                                     (let ((_%$%e1306213132%_
                                                            (gx#syntax-e
                                                             _%$%hd1305913127%_)))
                                                       (let ((_%$%lp-tl1306413139%_
                                                              (##cdr _%$%e1306213132%_))
                                                             (_%$%lp-hd1306313136%_
                                                              (##car _%$%e1306213132%_)))
                                                         (let ((__tmp23969
                                                                (cons _%$%lp-hd1306313136%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%body1306513130%_)))
                   (declare (not safe))
                   (_%$%loop1306113123%_ _%$%lp-tl1306413139%_ __tmp23969))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%body1306613142%_
                                                            (reverse _%$%body1306513130%_)))
                                                       (_%__kont2200622007%_
                                                        _%$%body1306613142%_
                                                        _%$%datum1305713114%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop1306113123%_
                                          _%$%target1305813117%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1299913072%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g1299913072%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1305213095%_
                                                    _%$%target1304913089%_
                                                    '())))))
                                            (_%__match2207222073%_
                                             (lambda (_%$%e1302613198%_
                                                      _%$%hd1302713202%_
                                                      _%$%tl1302813205%_
                                                      _%__splice2200422005%_
                                                      _%$%target1302913208%_
                                                      _%$%tl1303113211%_)
                                               (letrec ((_%$%loop1303213214%_
                                                         (lambda (_%$%hd1303013218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%datum1303613221%_)
                   (if (gx#stx-pair? _%$%hd1303013218%_)
                       (let ((_%$%e1303313223%_
                              (gx#syntax-e _%$%hd1303013218%_)))
                         (let ((_%$%lp-tl1303513230%_
                                (##cdr _%$%e1303313223%_))
                               (_%$%lp-hd1303413227%_
                                (##car _%$%e1303313223%_)))
                           (let ((__tmp23970
                                  (cons _%$%lp-hd1303413227%_
                                        _%$%datum1303613221%_)))
                             (declare (not safe))
                             (_%$%loop1303213214%_
                              _%$%lp-tl1303513230%_
                              __tmp23970))))
                       (let ((_%$%datum1303713233%_
                              (reverse _%$%datum1303613221%_)))
                         (if (gx#stx-pair? _%$%tl1302813205%_)
                             (let ((_%$%e1303813236%_
                                    (gx#syntax-e _%$%tl1302813205%_)))
                               (let ((_%$%tl1304013243%_
                                      (##cdr _%$%e1303813236%_))
                                     (_%$%hd1303913240%_
                                      (##car _%$%e1303813236%_)))
                                 (if (gx#identifier? _%$%hd1303913240%_)
                                     (if (gx#free-identifier=?
                                          |gerbil/core/sugar~Sugar-2[1]#_g23971_|
                                          _%$%hd1303913240%_)
                                         (if (gx#stx-pair? _%$%tl1304013243%_)
                                             (let ((_%$%e1304113246%_
                                                    (gx#syntax-e
                                                     _%$%tl1304013243%_)))
                                               (let ((_%$%tl1304313253%_
                                                      (##cdr _%$%e1304113246%_))
                                                     (_%$%hd1304213250%_
                                                      (##car _%$%e1304113246%_)))
                                                 (if (gx#stx-null?
                                                      _%$%tl1304313253%_)
                                                     (_%__kont2200222003%_
                                                      _%$%hd1304213250%_
                                                      _%$%datum1303713233%_)
                                                     (_%__match2208622087%_
                                                      _%$%e1302613198%_
                                                      _%$%hd1302713202%_
                                                      _%$%tl1302813205%_
                                                      _%__splice2200422005%_
                                                      _%$%target1302913208%_
                                                      _%$%tl1303113211%_))))
                                             (_%__match2208622087%_
                                              _%$%e1302613198%_
                                              _%$%hd1302713202%_
                                              _%$%tl1302813205%_
                                              _%__splice2200422005%_
                                              _%$%target1302913208%_
                                              _%$%tl1303113211%_))
                                         (_%__match2208622087%_
                                          _%$%e1302613198%_
                                          _%$%hd1302713202%_
                                          _%$%tl1302813205%_
                                          _%__splice2200422005%_
                                          _%$%target1302913208%_
                                          _%$%tl1303113211%_))
                                     (_%__match2208622087%_
                                      _%$%e1302613198%_
                                      _%$%hd1302713202%_
                                      _%$%tl1302813205%_
                                      _%__splice2200422005%_
                                      _%$%target1302913208%_
                                      _%$%tl1303113211%_))))
                             (_%__match2208622087%_
                              _%$%e1302613198%_
                              _%$%hd1302713202%_
                              _%$%tl1302813205%_
                              _%__splice2200422005%_
                              _%$%target1302913208%_
                              _%$%tl1303113211%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1303213214%_
                                                    _%$%target1302913208%_
                                                    '())))))
                                            (_%__match2206422065%_
                                             (lambda (_%$%e1302613198%_
                                                      _%$%hd1302713202%_
                                                      _%$%tl1302813205%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%hd1302713202%_)
                                                   (let ((_%__splice2200422005%_
                                                          (gx#syntax-split-splice->vector
                                                           _%$%hd1302713202%_
                                                           '0)))
                                                     (let ((_%$%tl1303113211%_
                                                            (##vector-ref
                                                             _%__splice2200422005%_
                                                             '1))
                                                           (_%$%target1302913208%_
                                                            (##vector-ref
                                                             _%__splice2200422005%_
                                                             '0)))
                                                       (if (gx#stx-null?
                                                            _%$%tl1303113211%_)
                                                           (_%__match2207222073%_
                                                            _%$%e1302613198%_
                                                            _%$%hd1302713202%_
                                                            _%$%tl1302813205%_
                                                            _%__splice2200422005%_
                                                            _%$%target1302913208%_
                                                            _%$%tl1303113211%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g1299913072%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g1299913072%_)))))
                                            (_%__match2205822059%_
                                             (lambda (_%$%e1301213331%_
                                                      _%$%hd1301313335%_
                                                      _%$%tl1301413338%_
                                                      _%__splice2200022001%_
                                                      _%$%target1301513341%_
                                                      _%$%tl1301713344%_)
                                               (letrec ((_%$%loop1301813347%_
                                                         (lambda (_%$%hd1301613351%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%body1302213354%_)
                   (if (gx#stx-pair? _%$%hd1301613351%_)
                       (let ((_%$%e1301913356%_
                              (gx#syntax-e _%$%hd1301613351%_)))
                         (let ((_%$%lp-tl1302113363%_
                                (##cdr _%$%e1301913356%_))
                               (_%$%lp-hd1302013360%_
                                (##car _%$%e1301913356%_)))
                           (let ((__tmp23972
                                  (cons _%$%lp-hd1302013360%_
                                        _%$%body1302213354%_)))
                             (declare (not safe))
                             (_%$%loop1301813347%_
                              _%$%lp-tl1302113363%_
                              __tmp23972))))
                       (let ((_%$%body1302313366%_
                              (reverse _%$%body1302213354%_)))
                         (_%__kont2199821999%_ _%$%body1302313366%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1301813347%_
                                                    _%$%target1301513341%_
                                                    '())))))
                                            (_%__match2205022051%_
                                             (lambda (_%$%e1301213331%_
                                                      _%$%hd1301313335%_
                                                      _%$%tl1301413338%_)
                                               (if (gx#stx-pair/null?
                                                    _%$%tl1301413338%_)
                                                   (let ((_%__splice2200022001%_
                                                          (gx#syntax-split-splice->vector
                                                           _%$%tl1301413338%_
                                                           '0)))
                                                     (let ((_%$%tl1301713344%_
                                                            (##vector-ref
                                                             _%__splice2200022001%_
                                                             '1))
                                                           (_%$%target1301513341%_
                                                            (##vector-ref
                                                             _%__splice2200022001%_
                                                             '0)))
                                                       (if (gx#stx-null?
                                                            _%$%tl1301713344%_)
                                                           (_%__match2205822059%_
                                                            _%$%e1301213331%_
                                                            _%$%hd1301313335%_
                                                            _%$%tl1301413338%_
                                                            _%__splice2200022001%_
                                                            _%$%target1301513341%_
                                                            _%$%tl1301713344%_)
                                                           (_%__match2206422065%_
                                                            _%$%e1301213331%_
                                                            _%$%hd1301313335%_
                                                            _%$%tl1301413338%_))))
                                                   (_%__match2206422065%_
                                                    _%$%e1301213331%_
                                                    _%$%hd1301313335%_
                                                    _%$%tl1301413338%_)))))
                                       (if (gx#stx-pair? _%__stx2199321995%_)
                                           (let ((_%$%e1300213399%_
                                                  (gx#syntax-e
                                                   _%__stx2199321995%_)))
                                             (let ((_%$%tl1300413406%_
                                                    (##cdr _%$%e1300213399%_))
                                                   (_%$%hd1300313403%_
                                                    (##car _%$%e1300213399%_)))
                                               (if (gx#identifier?
                                                    _%$%hd1300313403%_)
                                                   (if (gx#free-identifier=?
                                                        |gerbil/core/sugar~Sugar-2[1]#_g23973_|
                                                        _%$%hd1300313403%_)
                                                       (if (gx#stx-pair?
                                                            _%$%tl1300413406%_)
                                                           (let ((_%$%e1300513409%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gx#syntax-e _%$%tl1300413406%_)))
                     (let ((_%$%tl1300713416%_ (##cdr _%$%e1300513409%_))
                           (_%$%hd1300613413%_ (##car _%$%e1300513409%_)))
                       (if (gx#identifier? _%$%hd1300613413%_)
                           (if (gx#free-identifier=?
                                |gerbil/core/sugar~Sugar-2[1]#_g23974_|
                                _%$%hd1300613413%_)
                               (if (gx#stx-pair? _%$%tl1300713416%_)
                                   (let ((_%$%e1300813419%_
                                          (gx#syntax-e _%$%tl1300713416%_)))
                                     (let ((_%$%tl1301013426%_
                                            (##cdr _%$%e1300813419%_))
                                           (_%$%hd1300913423%_
                                            (##car _%$%e1300813419%_)))
                                       (if (gx#stx-null? _%$%tl1301013426%_)
                                           (_%__kont2199621997%_
                                            _%$%hd1300913423%_)
                                           (_%__match2205022051%_
                                            _%$%e1300213399%_
                                            _%$%hd1300313403%_
                                            _%$%tl1300413406%_))))
                                   (_%__match2205022051%_
                                    _%$%e1300213399%_
                                    _%$%hd1300313403%_
                                    _%$%tl1300413406%_))
                               (_%__match2205022051%_
                                _%$%e1300213399%_
                                _%$%hd1300313403%_
                                _%$%tl1300413406%_))
                           (_%__match2205022051%_
                            _%$%e1300213399%_
                            _%$%hd1300313403%_
                            _%$%tl1300413406%_))))
                   (_%__match2205022051%_
                    _%$%e1300213399%_
                    _%$%hd1300313403%_
                    _%$%tl1300413406%_))
               (_%__match2206422065%_
                _%$%e1300213399%_
                _%$%hd1300313403%_
                _%$%tl1300413406%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__match2206422065%_
                                                    _%$%e1300213399%_
                                                    _%$%hd1300313403%_
                                                    _%$%tl1300413406%_))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g1299913072%_))))))))
                              (_%__kont2209422095%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (_%check-duplicate-datums10478%_
                                    _%datums12930%_))
                                 (values (reverse _%datums12930%_)
                                         (reverse _%dispatch12931%_)
                                         (let ((_%$e12958%_ _%default12932%_))
                                           (if _%$e12958%_
                                               _%$e12958%_
                                               '#!void))))))
                          (let ((_%$%g1293412962%_
                                 (lambda ()
                                   (if (gx#stx-null? _%__stx2208922091%_)
                                       (_%__kont2209422095%_)
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1293512947%_))))))
                            (if (gx#stx-pair? _%__stx2208922091%_)
                                (let ((_%$%e1293912969%_
                                       (gx#syntax-e _%__stx2208922091%_)))
                                  (let ((_%$%tl1294112976%_
                                         (##cdr _%$%e1293912969%_))
                                        (_%$%hd1294012973%_
                                         (##car _%$%e1293912969%_)))
                                    (_%__kont2209222093%_
                                     _%$%tl1294112976%_
                                     _%$%hd1294012973%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1293412962%_)))))))))
                 (_%check-duplicate-datums10478%_
                  (lambda (_%datums12909%_)
                    (let ((_%ht12912%_ (make-hash-table)))
                      (for-each
                       (lambda (_%lst12915%_)
                         (for-each
                          (lambda (_%datum12918%_)
                            (if (hash-get _%ht12912%_ _%datum12918%_)
                                (gx#raise-syntax-error
                                 '#f
                                 '"Duplicate datum"
                                 _%stx10473%_
                                 _%datum12918%_)
                                (hash-put! _%ht12912%_ _%datum12918%_ '#t)))
                          _%lst12915%_))
                       _%datums12909%_))))
                 (_%count-datums10479%_
                  (lambda (_%datums12902%_)
                    (foldl (lambda (_%lst12905%_ _%r12907%_)
                             (+ (length _%lst12905%_) _%r12907%_))
                           '0
                           _%datums12902%_)))
                 (_%symbolic-datums?10480%_
                  (lambda (_%datums12896%_)
                    (andmap (lambda (_%lst12899%_)
                              (andmap symbol? _%lst12899%_))
                            _%datums12896%_)))
                 (_%char-datums?10481%_
                  (lambda (_%datums12890%_)
                    (andmap (lambda (_%lst12893%_) (andmap char? _%lst12893%_))
                            _%datums12890%_)))
                 (_%fixnum-datums?10482%_
                  (lambda (_%datums12884%_)
                    (andmap (lambda (_%lst12887%_)
                              (andmap |gerbil/core/sugar~Sugar-2[1]#target-fixnum?|
                                      _%lst12887%_))
                            _%datums12884%_)))
                 (_%eq-datums?10483%_
                  (lambda (_%datums12878%_)
                    (andmap (lambda (_%lst12881%_)
                              (andmap |gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
                                      _%lst12881%_))
                            _%datums12878%_)))
                 (_%generate-simple-case10484%_
                  (lambda (_%e12644%_
                           _%datums12646%_
                           _%dispatch12647%_
                           _%default12648%_)
                    (let* ((_%$%g1265012658%_
                            (lambda (_%$%g1265112654%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g1265112654%_)))
                           (_%$%g1264912874%_
                            (lambda (_%$%g1265112662%_)
                              (let _%recur12677%_ ((_%datums12680%_
                                                    _%datums12646%_)
                                                   (_%dispatch12682%_
                                                    _%dispatch12647%_))
                                (let* ((_%__stx2210722109%_ _%datums12680%_)
                                       (_%$%g1268512706%_
                                        (lambda ()
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx2210722109%_))))
                                  (let ((_%__kont2211022111%_
                                         (lambda (_%$%g1268712762%_
                                                  _%$%g1268812764%_)
                                           (let* ((_%$%g1278412796%_
                                                   (lambda (_%$%g1278512792%_)
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%$%g1278512792%_)))
                                                  (_%$%g1278312866%_
                                                   (lambda (_%$%g1278512800%_)
                                                     (if (gx#stx-pair?
                                                          _%$%g1278512800%_)
                                                         (let ((_%$%e1278812803%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1278512800%_)))
                   (let ((_%$%hd1278912807%_ (##car _%$%e1278812803%_))
                         (_%$%tl1279012810%_ (##cdr _%$%e1278812803%_)))
                     (let* ((_%$%g1282712835%_
                             (lambda (_%$%g1282812831%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g1282812831%_)))
                            (_%$%g1282612862%_
                             (lambda (_%$%g1282812839%_)
                               (cons (gx#datum->syntax '#f 'if)
                                     (cons (cons (gx#datum->syntax '#f 'or)
                                                 (foldr (lambda (_%$%g1285312856%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1285412859%_)
                  (cons (cons (gx#datum->syntax '#f '~case-test)
                              (cons _%$%g1285312856%_
                                    (cons _%$%g1265112662%_ '())))
                        _%$%g1285412859%_))
                '()
                _%$%g1268812764%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons _%$%hd1278912807%_
                                                 (cons _%$%g1282812839%_
                                                       '()))))))
                            (__tmp23975
                             (let ()
                               (declare (not safe))
                               (_%recur12677%_
                                _%$%g1268712762%_
                                _%$%tl1279012810%_))))
                       (declare (not safe))
                       (_%$%g1282612862%_ __tmp23975))))
                 (let ()
                   (declare (not safe))
                   (_%$%g1278412796%_ _%$%g1278512800%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (declare (not safe))
                                             (_%$%g1278312866%_
                                              _%dispatch12682%_))))
                                        (_%__kont2211422115%_
                                         (lambda () _%default12648%_)))
                                    (let ((_%__match2213022131%_
                                           (lambda (_%$%e1268912724%_
                                                    _%$%hd1269012728%_
                                                    _%$%tl1269112731%_
                                                    _%__splice2211222113%_
                                                    _%$%target1269212734%_
                                                    _%$%tl1269412737%_)
                                             (letrec ((_%$%loop1269512740%_
                                                       (lambda (_%$%hd1269312744%_
                                                                _%$%datum1269912747%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd1269312744%_)
                                                             (let ((_%$%e1269612749%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd1269312744%_)))
                       (let ((_%$%lp-tl1269812756%_ (##cdr _%$%e1269612749%_))
                             (_%$%lp-hd1269712753%_ (##car _%$%e1269612749%_)))
                         (let ((__tmp23976
                                (cons _%$%lp-hd1269712753%_
                                      _%$%datum1269912747%_)))
                           (declare (not safe))
                           (_%$%loop1269512740%_
                            _%$%lp-tl1269812756%_
                            __tmp23976))))
                     (let ((_%$%datum1270012759%_
                            (reverse _%$%datum1269912747%_)))
                       (declare (not safe))
                       (_%__kont2211022111%_
                        _%$%tl1269112731%_
                        _%$%datum1270012759%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop1269512740%_
                                                  _%$%target1269212734%_
                                                  '()))))))
                                      (if (gx#stx-pair? _%__stx2210722109%_)
                                          (let ((_%$%e1268912724%_
                                                 (gx#syntax-e
                                                  _%__stx2210722109%_)))
                                            (let ((_%$%tl1269112731%_
                                                   (##cdr _%$%e1268912724%_))
                                                  (_%$%hd1269012728%_
                                                   (##car _%$%e1268912724%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd1269012728%_)
                                                  (let ((_%__splice2211222113%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%hd1269012728%_
                                                          '0)))
                                                    (let ((_%$%tl1269412737%_
                                                           (##vector-ref
                                                            _%__splice2211222113%_
                                                            '1))
                                                          (_%$%target1269212734%_
                                                           (##vector-ref
                                                            _%__splice2211222113%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1269412737%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match2213022131%_
                                                             _%$%e1268912724%_
                                                             _%$%hd1269012728%_
                                                             _%$%tl1269112731%_
                                                             _%__splice2211222113%_
                                                             _%$%target1269212734%_
                                                             _%$%tl1269412737%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont2211422115%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont2211422115%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont2211422115%_))))))))))
                      (declare (not safe))
                      (_%$%g1264912874%_ _%e12644%_))))
                 (_%datum-dispatch-index10485%_
                  (lambda (_%datums12518%_)
                    (let _%lp12521%_ ((_%rest12524%_ _%datums12518%_)
                                      (_%ix12526%_ '0)
                                      (_%r12527%_ '()))
                      (let* ((_%__stx2213322135%_ _%rest12524%_)
                             (_%$%g1253012551%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2213322135%_))))
                        (let ((_%__kont2213622137%_
                               (lambda (_%$%g1253212607%_ _%$%g1253312609%_)
                                 (let ((__tmp23978 (fx1+ _%ix12526%_))
                                       (__tmp23977
                                        (foldl (lambda (_%x12628%_ _%r12630%_)
                                                 (cons (cons _%x12628%_
                                                             _%ix12526%_)
                                                       _%r12630%_))
                                               _%r12527%_
                                               (foldr (lambda (_%$%g1263112634%_
                                                               _%$%g1263212637%_)
                                                        (cons _%$%g1263112634%_
                                                              _%$%g1263212637%_))
                                                      '()
                                                      _%$%g1253312609%_))))
                                   (declare (not safe))
                                   (_%lp12521%_
                                    _%$%g1253212607%_
                                    __tmp23978
                                    __tmp23977))))
                              (_%__kont2214022141%_ (lambda () _%r12527%_)))
                          (let ((_%__match2215622157%_
                                 (lambda (_%$%e1253412569%_
                                          _%$%hd1253512573%_
                                          _%$%tl1253612576%_
                                          _%__splice2213822139%_
                                          _%$%target1253712579%_
                                          _%$%tl1253912582%_)
                                   (letrec ((_%$%loop1254012585%_
                                             (lambda (_%$%hd1253812589%_
                                                      _%$%datum1254412592%_)
                                               (if (gx#stx-pair?
                                                    _%$%hd1253812589%_)
                                                   (let ((_%$%e1254112594%_
                                                          (gx#syntax-e
                                                           _%$%hd1253812589%_)))
                                                     (let ((_%$%lp-tl1254312601%_
                                                            (##cdr _%$%e1254112594%_))
                                                           (_%$%lp-hd1254212598%_
                                                            (##car _%$%e1254112594%_)))
                                                       (let ((__tmp23979
                                                              (cons _%$%lp-hd1254212598%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%datum1254412592%_)))
                 (declare (not safe))
                 (_%$%loop1254012585%_ _%$%lp-tl1254312601%_ __tmp23979))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ((_%$%datum1254512604%_
                                                          (reverse _%$%datum1254412592%_)))
                                                     (_%__kont2213622137%_
                                                      _%$%tl1253612576%_
                                                      _%$%datum1254512604%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%loop1254012585%_
                                        _%$%target1253712579%_
                                        '()))))))
                            (if (gx#stx-pair? _%__stx2213322135%_)
                                (let ((_%$%e1253412569%_
                                       (gx#syntax-e _%__stx2213322135%_)))
                                  (let ((_%$%tl1253612576%_
                                         (##cdr _%$%e1253412569%_))
                                        (_%$%hd1253512573%_
                                         (##car _%$%e1253412569%_)))
                                    (if (gx#stx-pair/null? _%$%hd1253512573%_)
                                        (let ((_%__splice2213822139%_
                                               (gx#syntax-split-splice->vector
                                                _%$%hd1253512573%_
                                                '0)))
                                          (let ((_%$%tl1253912582%_
                                                 (##vector-ref
                                                  _%__splice2213822139%_
                                                  '1))
                                                (_%$%target1253712579%_
                                                 (##vector-ref
                                                  _%__splice2213822139%_
                                                  '0)))
                                            (if (gx#stx-null?
                                                 _%$%tl1253912582%_)
                                                (_%__match2215622157%_
                                                 _%$%e1253412569%_
                                                 _%$%hd1253512573%_
                                                 _%$%tl1253612576%_
                                                 _%__splice2213822139%_
                                                 _%$%target1253712579%_
                                                 _%$%tl1253912582%_)
                                                (_%__kont2214022141%_))))
                                        (_%__kont2214022141%_))))
                                (_%__kont2214022141%_))))))))
                 (_%duplicate-indexes?10486%_
                  (lambda (_%xs12499%_)
                    (let ((_%ht12502%_ (make-hash-table-eq)))
                      (let _%lp12505%_ ((_%rest12508%_ _%xs12499%_))
                        (if (pair? _%rest12508%_)
                            (let* ((_%ix12511%_ (##car _%rest12508%_))
                                   (_%$e12514%_
                                    (hash-get _%ht12502%_ _%ix12511%_)))
                              (if _%$e12514%_
                                  _%$e12514%_
                                  (begin
                                    (hash-put! _%ht12502%_ _%ix12511%_ '#t)
                                    (let ((__tmp23980 (##cdr _%rest12508%_)))
                                      (declare (not safe))
                                      (_%lp12505%_ __tmp23980)))))
                            '#f)))))
                 (_%generate-hash-dispatch-table10487%_
                  (lambda (_%indexes12470%_ _%hash-e12472%_)
                    (let ((_%hs12477%_
                           (map (lambda (_%x12474%_)
                                  (_%hash-e12472%_ (car _%x12474%_)))
                                _%indexes12470%_)))
                      (if (let ()
                            (declare (not safe))
                            (_%duplicate-indexes?10486%_ _%hs12477%_))
                          '#f
                          (let _%lp12480%_ ((_%len12483%_
                                             (let ((_g20756_ '2)
                                                   (_g20757_
                                                    (length _%indexes12470%_)))
                                               (let ((_g20758_
                                                      (##fx*? _g20756_
                                                              _g20757_)))
                                                 (if _g20758_
                                                     _g20758_
                                                     (* _g20756_ _g20757_))))))
                            (if (<= _%len12483%_ '131072)
                                (let ((_%xs12489%_
                                       (map (lambda (_%h12486%_)
                                              (fxmodulo
                                               _%h12486%_
                                               _%len12483%_))
                                            _%hs12477%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (_%duplicate-indexes?10486%_
                                         _%xs12489%_))
                                      (let ((__tmp23981
                                             (##fxquotient
                                              (fx* _%len12483%_ '3)
                                              '2)))
                                        (declare (not safe))
                                        (_%lp12480%_ __tmp23981))
                                      (let ((_%tab12492%_
                                             (make-vector _%len12483%_ '#f)))
                                        (for-each
                                         (lambda (_%entry12495%_ _%x12497%_)
                                           (vector-set!
                                            _%tab12492%_
                                            _%x12497%_
                                            _%entry12495%_))
                                         _%indexes12470%_
                                         _%xs12489%_)
                                        _%tab12492%_)))
                                '#f))))))
                 (_%generate-hash-dispatch10488%_
                  (lambda (_%e12459%_
                           _%datums12461%_
                           _%dispatch12462%_
                           _%default12463%_
                           _%hash-e12464%_
                           _%generate12465%_)
                    (let ((_%tab12467%_
                           (let ((__tmp23982
                                  (let ()
                                    (declare (not safe))
                                    (_%datum-dispatch-index10485%_
                                     _%datums12461%_))))
                             (declare (not safe))
                             (_%generate-hash-dispatch-table10487%_
                              __tmp23982
                              _%hash-e12464%_))))
                      (if _%tab12467%_
                          (_%generate12465%_ _%tab12467%_)
                          (let ()
                            (declare (not safe))
                            (_%generate-simple-case10484%_
                             _%e12459%_
                             _%datums12461%_
                             _%dispatch12462%_
                             _%default12463%_))))))
                 (_%generate-symbolic-dispatch10489%_
                  (lambda (_%e12067%_
                           _%datums12069%_
                           _%dispatch12070%_
                           _%default12071%_)
                    (letrec ((_%generate12073%_
                              (lambda (_%tab12076%_)
                                (if (##fx= (length _%dispatch12070%_) '1)
                                    (let* ((_%tab12082%_
                                            (vector-map
                                             (lambda (_%x12079%_)
                                               (if _%x12079%_
                                                   (car _%x12079%_)
                                                   '#f))
                                             _%tab12076%_))
                                           (_%$%g1208512123%_
                                            (lambda (_%$%g1208612119%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g1208612119%_)))
                                           (_%$%g1208412253%_
                                            (lambda (_%$%g1208612127%_)
                                              (if (gx#stx-pair?
                                                   _%$%g1208612127%_)
                                                  (let ((_%$%e1209412130%_
                                                         (gx#syntax-e
                                                          _%$%g1208612127%_)))
                                                    (let ((_%$%hd1209512134%_
                                                           (##car _%$%e1209412130%_))
                                                          (_%$%tl1209612137%_
                                                           (##cdr _%$%e1209412130%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1209612137%_)
                                                          (let ((_%$%e1209712140%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1209612137%_)))
                    (let ((_%$%hd1209812144%_ (##car _%$%e1209712140%_))
                          (_%$%tl1209912147%_ (##cdr _%$%e1209712140%_)))
                      (if (gx#stx-pair? _%$%tl1209912147%_)
                          (let ((_%$%e1210012150%_
                                 (gx#syntax-e _%$%tl1209912147%_)))
                            (let ((_%$%hd1210112154%_
                                   (##car _%$%e1210012150%_))
                                  (_%$%tl1210212157%_
                                   (##cdr _%$%e1210012150%_)))
                              (if (gx#stx-pair? _%$%tl1210212157%_)
                                  (let ((_%$%e1210312160%_
                                         (gx#syntax-e _%$%tl1210212157%_)))
                                    (let ((_%$%hd1210412164%_
                                           (##car _%$%e1210312160%_))
                                          (_%$%tl1210512167%_
                                           (##cdr _%$%e1210312160%_)))
                                      (if (gx#stx-pair? _%$%hd1210412164%_)
                                          (let ((_%$%e1210612170%_
                                                 (gx#syntax-e
                                                  _%$%hd1210412164%_)))
                                            (let ((_%$%hd1210712174%_
                                                   (##car _%$%e1210612170%_))
                                                  (_%$%tl1210812177%_
                                                   (##cdr _%$%e1210612170%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1210812177%_)
                                                  (if (gx#stx-pair?
                                                       _%$%tl1210512167%_)
                                                      (let ((_%$%e1210912180%_
                                                             (gx#syntax-e
                                                              _%$%tl1210512167%_)))
                                                        (let ((_%$%hd1211012184%_
                                                               (##car _%$%e1210912180%_))
                                                              (_%$%tl1211112187%_
                                                               (##cdr _%$%e1210912180%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1211112187%_)
                                                              (let ((_%$%e1211212190%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1211112187%_)))
                        (let ((_%$%hd1211312194%_ (##car _%$%e1211212190%_))
                              (_%$%tl1211412197%_ (##cdr _%$%e1211212190%_)))
                          (if (gx#stx-pair? _%$%tl1211412197%_)
                              (let ((_%$%e1211512200%_
                                     (gx#syntax-e _%$%tl1211412197%_)))
                                (let ((_%$%hd1211612204%_
                                       (##car _%$%e1211512200%_))
                                      (_%$%tl1211712207%_
                                       (##cdr _%$%e1211512200%_)))
                                  (if (gx#stx-null? _%$%tl1211712207%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (cons _%$%hd1209812144%_
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'lambda)
                                  (cons '() (cons _%$%hd1211012184%_ '())))
                            '()))
                (cons (cons _%$%hd1210112154%_
                            (cons (cons (gx#datum->syntax '#f 'quote)
                                        (cons _%$%hd1211312194%_ '()))
                                  '()))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'if)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'symbol?)
                                  (cons _%$%hd1209512134%_ '()))
                            (cons (cons (gx#datum->syntax '#f 'let*)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'h)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##symbol-hash)
                              (cons _%$%hd1209512134%_ '()))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'ix)
                        (cons (cons (gx#datum->syntax '#f '##fxmodulo)
                                    (cons (gx#datum->syntax '#f 'h)
                                          (cons _%$%hd1211612204%_ '())))
                              '()))
                  (cons (cons (gx#datum->syntax '#f 'q)
                              (cons (cons (gx#datum->syntax '#f '##vector-ref)
                                          (cons _%$%hd1210112154%_
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'ix)
                                                      '())))
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'if)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'eq?)
                              (cons (gx#datum->syntax '#f 'q)
                                    (cons _%$%hd1209512134%_ '())))
                        (cons _%$%hd1210712174%_
                              (cons (cons _%$%hd1209812144%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  (cons (cons _%$%hd1209812144%_ '()) '()))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1208512123%_
                                         _%$%g1208612127%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1208512123%_ _%$%g1208612127%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1208512123%_ _%$%g1208612127%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1208512123%_ _%$%g1208612127%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1208512123%_
                                                     _%$%g1208612127%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1208512123%_
                                             _%$%g1208612127%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1208512123%_ _%$%g1208612127%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1208512123%_ _%$%g1208612127%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1208512123%_ _%$%g1208612127%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1208512123%_
                                                     _%$%g1208612127%_)))))
                                           (__tmp23983
                                            (list _%e12067%_
                                                  (gx#genident 'default)
                                                  (gx#genident 'table)
                                                  _%dispatch12070%_
                                                  _%default12071%_
                                                  _%tab12082%_
                                                  (##vector-length
                                                   _%tab12082%_))))
                                      (declare (not safe))
                                      (_%$%g1208412253%_ __tmp23983))
                                    (let* ((_%$%g1225712301%_
                                            (lambda (_%$%g1225812297%_)
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%$%g1225812297%_)))
                                           (_%$%g1225612455%_
                                            (lambda (_%$%g1225812305%_)
                                              (if (gx#stx-pair?
                                                   _%$%g1225812305%_)
                                                  (let ((_%$%e1226612308%_
                                                         (gx#syntax-e
                                                          _%$%g1225812305%_)))
                                                    (let ((_%$%hd1226712312%_
                                                           (##car _%$%e1226612308%_))
                                                          (_%$%tl1226812315%_
                                                           (##cdr _%$%e1226612308%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1226812315%_)
                                                          (let ((_%$%e1226912318%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1226812315%_)))
                    (let ((_%$%hd1227012322%_ (##car _%$%e1226912318%_))
                          (_%$%tl1227112325%_ (##cdr _%$%e1226912318%_)))
                      (if (gx#stx-pair? _%$%tl1227112325%_)
                          (let ((_%$%e1227212328%_
                                 (gx#syntax-e _%$%tl1227112325%_)))
                            (let ((_%$%hd1227312332%_
                                   (##car _%$%e1227212328%_))
                                  (_%$%tl1227412335%_
                                   (##cdr _%$%e1227212328%_)))
                              (if (gx#stx-pair? _%$%tl1227412335%_)
                                  (let ((_%$%e1227512338%_
                                         (gx#syntax-e _%$%tl1227412335%_)))
                                    (let ((_%$%hd1227612342%_
                                           (##car _%$%e1227512338%_))
                                          (_%$%tl1227712345%_
                                           (##cdr _%$%e1227512338%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd1227612342%_)
                                          (let ((_g23984_
                                                 (gx#syntax-split-splice
                                                  _%$%hd1227612342%_
                                                  '0)))
                                            (begin
                                              (let ((_g23985_
                                                     (if (##values? _g23984_)
                                                         (##values-length
                                                          _g23984_)
                                                         1)))
                                                (if (not (##fx= _g23985_ 2))
                                                    (error "Context expects 2 values"
                                                           _g23985_)))
                                              (let ((_%$%target1227812348%_
                                                     (##values-ref _g23984_ 0))
                                                    (_%$%tl1228012351%_
                                                     (##values-ref
                                                      _g23984_
                                                      1)))
                                                (if (gx#stx-null?
                                                     _%$%tl1228012351%_)
                                                    (letrec ((_%$%loop1228112354%_
                                                              (lambda (_%$%hd1227912358%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%dispatch1228512361%_)
                        (if (gx#stx-pair? _%$%hd1227912358%_)
                            (let ((_%$%e1228212363%_
                                   (gx#syntax-e _%$%hd1227912358%_)))
                              (let ((_%$%lp-hd1228312367%_
                                     (##car _%$%e1228212363%_))
                                    (_%$%lp-tl1228412370%_
                                     (##cdr _%$%e1228212363%_)))
                                (let ((__tmp23986
                                       (cons _%$%lp-hd1228312367%_
                                             _%$%dispatch1228512361%_)))
                                  (declare (not safe))
                                  (_%$%loop1228112354%_
                                   _%$%lp-tl1228412370%_
                                   __tmp23986))))
                            (let ((_%$%dispatch1228612373%_
                                   (reverse _%$%dispatch1228512361%_)))
                              (if (gx#stx-pair? _%$%tl1227712345%_)
                                  (let ((_%$%e1228712376%_
                                         (gx#syntax-e _%$%tl1227712345%_)))
                                    (let ((_%$%hd1228812380%_
                                           (##car _%$%e1228712376%_))
                                          (_%$%tl1228912383%_
                                           (##cdr _%$%e1228712376%_)))
                                      (if (gx#stx-pair? _%$%tl1228912383%_)
                                          (let ((_%$%e1229012386%_
                                                 (gx#syntax-e
                                                  _%$%tl1228912383%_)))
                                            (let ((_%$%hd1229112390%_
                                                   (##car _%$%e1229012386%_))
                                                  (_%$%tl1229212393%_
                                                   (##cdr _%$%e1229012386%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1229212393%_)
                                                  (let ((_%$%e1229312396%_
                                                         (gx#syntax-e
                                                          _%$%tl1229212393%_)))
                                                    (let ((_%$%hd1229412400%_
                                                           (##car _%$%e1229312396%_))
                                                          (_%$%tl1229512403%_
                                                           (##cdr _%$%e1229312396%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1229512403%_)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'let)
                        (cons (cons (cons _%$%hd1227012322%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons '()
                                                            (cons _%$%hd1228812380%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '()))
                                    (cons (cons _%$%hd1227312332%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'quote)
                                                            (cons _%$%hd1229112390%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))
                              (cons (cons (gx#datum->syntax '#f 'if)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'symbol?)
                                                      (cons _%$%hd1226712312%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'let*)
                                                            (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       '#f
                                       'h)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   '##symbol-hash)
                                                  (cons _%$%hd1226712312%_
                                                        '()))
                                            '()))
                                (cons (cons (gx#datum->syntax '#f 'ix)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##fxmodulo)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'h)
                                                              (cons _%$%hd1229412400%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'q)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##vector-ref)
                                                              (cons _%$%hd1227312332%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'ix) '())))
                '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (gx#datum->syntax '#f 'q)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'if)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'eq?)
                            (cons (cons (gx#datum->syntax '#f '##car)
                                        (cons (gx#datum->syntax '#f 'q) '()))
                                  (cons _%$%hd1226712312%_ '())))
                      (cons (cons (gx#datum->syntax '#f 'let)
                                  (cons (cons (gx#datum->syntax '#f 'x)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##cdr)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'q)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '~case-dispatch)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'x)
                                                          (foldr (lambda (_%$%g1244612449%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%$%g1244712452%_)
                           (cons _%$%g1244612449%_ _%$%g1244712452%_))
                         '()
                         _%$%dispatch1228612373%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            (cons (cons _%$%hd1227012322%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1227012322%_
                                                              '())
                                                        '()))))
                                '())))
              (cons (cons _%$%hd1227012322%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g1225712301%_ _%$%g1225812305%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1225712301%_
                                                     _%$%g1225812305%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1225712301%_
                                             _%$%g1225812305%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1225712301%_
                                     _%$%g1225812305%_))))))))
              (let ()
                (declare (not safe))
                (_%$%loop1228112354%_ _%$%target1227812348%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1225712301%_
                                                       _%$%g1225812305%_))))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1225712301%_
                                             _%$%g1225812305%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1225712301%_ _%$%g1225812305%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g1225712301%_ _%$%g1225812305%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1225712301%_ _%$%g1225812305%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1225712301%_
                                                     _%$%g1225812305%_)))))
                                           (__tmp23987
                                            (list _%e12067%_
                                                  (gx#genident 'default)
                                                  (gx#genident 'table)
                                                  _%dispatch12070%_
                                                  _%default12071%_
                                                  _%tab12076%_
                                                  (vector-length
                                                   _%tab12076%_))))
                                      (declare (not safe))
                                      (_%$%g1225612455%_ __tmp23987))))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10488%_
                         _%e12067%_
                         _%datums12069%_
                         _%dispatch12070%_
                         _%default12071%_
                         symbol-hash
                         _%generate12073%_)))))
                 (_%max-char10490%_
                  (lambda (_%datums12056%_)
                    (foldl (lambda (_%lst12059%_ _%r12061%_)
                             (foldl (lambda (_%char12063%_ _%r12065%_)
                                      (max (char->integer _%char12063%_)
                                           _%r12065%_))
                                    _%r12061%_
                                    _%lst12059%_))
                           '0
                           _%datums12056%_)))
                 (_%generate-char-dispatch-table10491%_
                  (lambda (_%indexes12035%_)
                    (let* ((_%ixs12041%_
                            (map (lambda (_%x12038%_)
                                   (char->integer (car _%x12038%_)))
                                 _%indexes12035%_))
                           (_%len12044%_ (fx1+ (foldl max '0 _%ixs12041%_)))
                           (_%vec12047%_ (make-vector _%len12044%_ '#f)))
                      (for-each
                       (lambda (_%entry12052%_ _%x12054%_)
                         (vector-set!
                          _%vec12047%_
                          _%x12054%_
                          (cdr _%entry12052%_)))
                       _%indexes12035%_
                       _%ixs12041%_)
                      _%vec12047%_)))
                 (_%simple-char-range?10492%_
                  (lambda (_%tab12011%_)
                    (let ((_%end12014%_ (vector-length _%tab12011%_)))
                      (let _%lp12017%_ ((_%i12020%_ '0))
                        (let ((_%ix12023%_
                               (vector-ref _%tab12011%_ _%i12020%_)))
                          (if _%ix12023%_
                              (let _%lp212026%_ ((_%i12029%_
                                                  (fx1+ _%i12020%_)))
                                (if (fx< _%i12029%_ _%end12014%_)
                                    (let ((_%ix*12032%_
                                           (vector-ref
                                            _%tab12011%_
                                            _%i12029%_)))
                                      (if (eq? _%ix12023%_ _%ix*12032%_)
                                          (let ((__tmp23988 (fx1+ _%i12029%_)))
                                            (declare (not safe))
                                            (_%lp212026%_ __tmp23988))
                                          '#f))
                                    '#t))
                              (let ((__tmp23989 (fx1+ _%i12020%_)))
                                (declare (not safe))
                                (_%lp12017%_ __tmp23989))))))))
                 (_%char-range-start10493%_
                  (lambda (_%tab12002%_)
                    (let _%lp12005%_ ((_%i12008%_ '0))
                      (if (vector-ref _%tab12002%_ _%i12008%_)
                          _%i12008%_
                          (let ((__tmp23990 (fx1+ _%i12008%_)))
                            (declare (not safe))
                            (_%lp12005%_ __tmp23990))))))
                 (_%generate-char-dispatch10494%_
                  (lambda (_%e11627%_
                           _%datums11629%_
                           _%dispatch11630%_
                           _%default11631%_)
                    (if (< (let ()
                             (declare (not safe))
                             (_%max-char10490%_ _%datums11629%_))
                           '128)
                        (let* ((_%indexes11633%_
                                (let ()
                                  (declare (not safe))
                                  (_%datum-dispatch-index10485%_
                                   _%datums11629%_)))
                               (_%tab11636%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-char-dispatch-table10491%_
                                   _%indexes11633%_))))
                          (if (let ()
                                (declare (not safe))
                                (_%simple-char-range?10492%_ _%tab11636%_))
                              (let ((_%start11641%_
                                     (let ()
                                       (declare (not safe))
                                       (_%char-range-start10493%_
                                        _%tab11636%_)))
                                    (_%end11643%_
                                     (##vector-length _%tab11636%_)))
                                (let* ((_%$%g1164511679%_
                                        (lambda (_%$%g1164611675%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1164611675%_)))
                                       (_%$%g1164411796%_
                                        (lambda (_%$%g1164611683%_)
                                          (if (gx#stx-pair? _%$%g1164611683%_)
                                              (let ((_%$%e1165311686%_
                                                     (gx#syntax-e
                                                      _%$%g1164611683%_)))
                                                (let ((_%$%hd1165411690%_
                                                       (##car _%$%e1165311686%_))
                                                      (_%$%tl1165511693%_
                                                       (##cdr _%$%e1165311686%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1165511693%_)
                                                      (let ((_%$%e1165611696%_
                                                             (gx#syntax-e
                                                              _%$%tl1165511693%_)))
                                                        (let ((_%$%hd1165711700%_
                                                               (##car _%$%e1165611696%_))
                                                              (_%$%tl1165811703%_
                                                               (##cdr _%$%e1165611696%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1165811703%_)
                                                              (let ((_%$%e1165911706%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1165811703%_)))
                        (let ((_%$%hd1166011710%_ (##car _%$%e1165911706%_))
                              (_%$%tl1166111713%_ (##cdr _%$%e1165911706%_)))
                          (if (gx#stx-pair? _%$%hd1166011710%_)
                              (let ((_%$%e1166211716%_
                                     (gx#syntax-e _%$%hd1166011710%_)))
                                (let ((_%$%hd1166311720%_
                                       (##car _%$%e1166211716%_))
                                      (_%$%tl1166411723%_
                                       (##cdr _%$%e1166211716%_)))
                                  (if (gx#stx-null? _%$%tl1166411723%_)
                                      (if (gx#stx-pair? _%$%tl1166111713%_)
                                          (let ((_%$%e1166511726%_
                                                 (gx#syntax-e
                                                  _%$%tl1166111713%_)))
                                            (let ((_%$%hd1166611730%_
                                                   (##car _%$%e1166511726%_))
                                                  (_%$%tl1166711733%_
                                                   (##cdr _%$%e1166511726%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl1166711733%_)
                                                  (let ((_%$%e1166811736%_
                                                         (gx#syntax-e
                                                          _%$%tl1166711733%_)))
                                                    (let ((_%$%hd1166911740%_
                                                           (##car _%$%e1166811736%_))
                                                          (_%$%tl1167011743%_
                                                           (##cdr _%$%e1166811736%_)))
                                                      (if (gx#stx-pair?
                                                           _%$%tl1167011743%_)
                                                          (let ((_%$%e1167111746%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gx#syntax-e _%$%tl1167011743%_)))
                    (let ((_%$%hd1167211750%_ (##car _%$%e1167111746%_))
                          (_%$%tl1167311753%_ (##cdr _%$%e1167111746%_)))
                      (if (gx#stx-null? _%$%tl1167311753%_)
                          (cons (gx#datum->syntax '#f 'let)
                                (cons (cons _%$%hd1165711700%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'lambda)
                                                        (cons '()
                                                              (cons _%$%hd1166611730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))
                                      (cons (cons (gx#datum->syntax '#f 'if)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'char?)
                                                              (cons _%$%hd1165411690%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                (cons (cons (gx#datum->syntax '#f 'let)
                            (cons (cons (gx#datum->syntax '#f 'ix)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##char->integer)
                                                    (cons _%$%hd1165411690%_
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'if)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'and)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##fx>=)
                              (cons (gx#datum->syntax '#f 'ix)
                                    (cons _%$%hd1166911740%_ '())))
                        (cons (cons (gx#datum->syntax '#f '##fx<)
                                    (cons (gx#datum->syntax '#f 'ix)
                                          (cons _%$%hd1167211750%_ '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd1166311720%_
                                                          (cons (cons _%$%hd1165711700%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (cons (cons _%$%hd1165711700%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g1164511679%_ _%$%g1164611683%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g1164511679%_ _%$%g1164611683%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1164511679%_
                                                     _%$%g1164611683%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1164511679%_
                                             _%$%g1164611683%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1164511679%_
                                         _%$%g1164611683%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1164511679%_ _%$%g1164611683%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1164511679%_ _%$%g1164611683%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1164511679%_ _%$%g1164611683%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1164511679%_
                                                 _%$%g1164611683%_)))))
                                       (__tmp23991
                                        (list _%e11627%_
                                              (gx#genident 'default)
                                              _%dispatch11630%_
                                              _%default11631%_
                                              _%start11641%_
                                              _%end11643%_)))
                                  (declare (not safe))
                                  (_%$%g1164411796%_ __tmp23991)))
                              (let* ((_%$%g1180011844%_
                                      (lambda (_%$%g1180111840%_)
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%$%g1180111840%_)))
                                     (_%$%g1179911998%_
                                      (lambda (_%$%g1180111848%_)
                                        (if (gx#stx-pair? _%$%g1180111848%_)
                                            (let ((_%$%e1180911851%_
                                                   (gx#syntax-e
                                                    _%$%g1180111848%_)))
                                              (let ((_%$%hd1181011855%_
                                                     (##car _%$%e1180911851%_))
                                                    (_%$%tl1181111858%_
                                                     (##cdr _%$%e1180911851%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1181111858%_)
                                                    (let ((_%$%e1181211861%_
                                                           (gx#syntax-e
                                                            _%$%tl1181111858%_)))
                                                      (let ((_%$%hd1181311865%_
                                                             (##car _%$%e1181211861%_))
                                                            (_%$%tl1181411868%_
                                                             (##cdr _%$%e1181211861%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1181411868%_)
                                                            (let ((_%$%e1181511871%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1181411868%_)))
                      (let ((_%$%hd1181611875%_ (##car _%$%e1181511871%_))
                            (_%$%tl1181711878%_ (##cdr _%$%e1181511871%_)))
                        (if (gx#stx-pair? _%$%tl1181711878%_)
                            (let ((_%$%e1181811881%_
                                   (gx#syntax-e _%$%tl1181711878%_)))
                              (let ((_%$%hd1181911885%_
                                     (##car _%$%e1181811881%_))
                                    (_%$%tl1182011888%_
                                     (##cdr _%$%e1181811881%_)))
                                (if (gx#stx-pair/null? _%$%hd1181911885%_)
                                    (let ((_g23992_
                                           (gx#syntax-split-splice
                                            _%$%hd1181911885%_
                                            '0)))
                                      (begin
                                        (let ((_g23993_
                                               (if (##values? _g23992_)
                                                   (##values-length _g23992_)
                                                   1)))
                                          (if (not (##fx= _g23993_ 2))
                                              (error "Context expects 2 values"
                                                     _g23993_)))
                                        (let ((_%$%target1182111891%_
                                               (##values-ref _g23992_ 0))
                                              (_%$%tl1182311894%_
                                               (##values-ref _g23992_ 1)))
                                          (if (gx#stx-null? _%$%tl1182311894%_)
                                              (letrec ((_%$%loop1182411897%_
                                                        (lambda (_%$%hd1182211901%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%dispatch1182811904%_)
                  (if (gx#stx-pair? _%$%hd1182211901%_)
                      (let ((_%$%e1182511906%_
                             (gx#syntax-e _%$%hd1182211901%_)))
                        (let ((_%$%lp-hd1182611910%_ (##car _%$%e1182511906%_))
                              (_%$%lp-tl1182711913%_
                               (##cdr _%$%e1182511906%_)))
                          (let ((__tmp23994
                                 (cons _%$%lp-hd1182611910%_
                                       _%$%dispatch1182811904%_)))
                            (declare (not safe))
                            (_%$%loop1182411897%_
                             _%$%lp-tl1182711913%_
                             __tmp23994))))
                      (let ((_%$%dispatch1182911916%_
                             (reverse _%$%dispatch1182811904%_)))
                        (if (gx#stx-pair? _%$%tl1182011888%_)
                            (let ((_%$%e1183011919%_
                                   (gx#syntax-e _%$%tl1182011888%_)))
                              (let ((_%$%hd1183111923%_
                                     (##car _%$%e1183011919%_))
                                    (_%$%tl1183211926%_
                                     (##cdr _%$%e1183011919%_)))
                                (if (gx#stx-pair? _%$%tl1183211926%_)
                                    (let ((_%$%e1183311929%_
                                           (gx#syntax-e _%$%tl1183211926%_)))
                                      (let ((_%$%hd1183411933%_
                                             (##car _%$%e1183311929%_))
                                            (_%$%tl1183511936%_
                                             (##cdr _%$%e1183311929%_)))
                                        (if (gx#stx-pair? _%$%tl1183511936%_)
                                            (let ((_%$%e1183611939%_
                                                   (gx#syntax-e
                                                    _%$%tl1183511936%_)))
                                              (let ((_%$%hd1183711943%_
                                                     (##car _%$%e1183611939%_))
                                                    (_%$%tl1183811946%_
                                                     (##cdr _%$%e1183611939%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl1183811946%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (cons _%$%hd1181311865%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons '()
                                                      (cons _%$%hd1183111923%_
                                                            '())))
                                          '()))
                              (cons (cons _%$%hd1181611875%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%hd1183411933%_
                                                            '()))
                                                '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'if)
                                    (cons (cons (gx#datum->syntax '#f 'char?)
                                                (cons _%$%hd1181011855%_ '()))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'let)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'ix)
                          (cons (cons (gx#datum->syntax '#f '##char->integer)
                                      (cons _%$%hd1181011855%_ '()))
                                '()))
                    (cons (cons (gx#datum->syntax '#f 'if)
                                (cons (cons (gx#datum->syntax '#f '##fx<)
                                            (cons (gx#datum->syntax '#f 'ix)
                                                  (cons _%$%hd1183711943%_
                                                        '())))
                                      (cons (cons (gx#datum->syntax '#f 'let)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'x)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '##vector-ref)
                                  (cons _%$%hd1181611875%_
                                        (cons (gx#datum->syntax '#f 'ix) '())))
                            '()))
                (cons (cons (gx#datum->syntax '#f 'if)
                            (cons (gx#datum->syntax '#f 'x)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '~case-dispatch)
                                              (cons (gx#datum->syntax '#f 'x)
                                                    (foldr (lambda (_%$%g1198911992%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g1199011995%_)
                     (cons _%$%g1198911992%_ _%$%g1199011995%_))
                   '()
                   _%$%dispatch1182911916%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons _%$%hd1181311865%_ '())
                                              '()))))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons _%$%hd1181311865%_ '())
                                                  '()))))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons _%$%hd1181311865%_
                                                            '())
                                                      '()))))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1180011844%_
                                                       _%$%g1180111848%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1180011844%_
                                               _%$%g1180111848%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1180011844%_ _%$%g1180111848%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1180011844%_ _%$%g1180111848%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop1182411897%_
                                                   _%$%target1182111891%_
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1180011844%_
                                                 _%$%g1180111848%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1180011844%_ _%$%g1180111848%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1180011844%_ _%$%g1180111848%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g1180011844%_ _%$%g1180111848%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1180011844%_
                                                       _%$%g1180111848%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1180011844%_
                                               _%$%g1180111848%_)))))
                                     (__tmp23995
                                      (list _%e11627%_
                                            (gx#genident 'default)
                                            (gx#genident 'table)
                                            _%dispatch11630%_
                                            _%default11631%_
                                            _%tab11636%_
                                            (##vector-length _%tab11636%_))))
                                (declare (not safe))
                                (_%$%g1179911998%_ __tmp23995))))
                        (let ()
                          (declare (not safe))
                          (_%generate-char-dispatch/hash10495%_
                           _%e11627%_
                           _%datums11629%_
                           _%dispatch11630%_
                           _%default11631%_)))))
                 (_%generate-char-dispatch/hash10495%_
                  (lambda (_%e11410%_
                           _%datums11412%_
                           _%dispatch11413%_
                           _%default11414%_)
                    (letrec ((_%generate11416%_
                              (lambda (_%tab11419%_)
                                (let* ((_%$%g1142211466%_
                                        (lambda (_%$%g1142311462%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1142311462%_)))
                                       (_%$%g1142111623%_
                                        (lambda (_%$%g1142311470%_)
                                          (if (gx#stx-pair? _%$%g1142311470%_)
                                              (let ((_%$%e1143111473%_
                                                     (gx#syntax-e
                                                      _%$%g1142311470%_)))
                                                (let ((_%$%hd1143211477%_
                                                       (##car _%$%e1143111473%_))
                                                      (_%$%tl1143311480%_
                                                       (##cdr _%$%e1143111473%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1143311480%_)
                                                      (let ((_%$%e1143411483%_
                                                             (gx#syntax-e
                                                              _%$%tl1143311480%_)))
                                                        (let ((_%$%hd1143511487%_
                                                               (##car _%$%e1143411483%_))
                                                              (_%$%tl1143611490%_
                                                               (##cdr _%$%e1143411483%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1143611490%_)
                                                              (let ((_%$%e1143711493%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1143611490%_)))
                        (let ((_%$%hd1143811497%_ (##car _%$%e1143711493%_))
                              (_%$%tl1143911500%_ (##cdr _%$%e1143711493%_)))
                          (if (gx#stx-pair? _%$%tl1143911500%_)
                              (let ((_%$%e1144011503%_
                                     (gx#syntax-e _%$%tl1143911500%_)))
                                (let ((_%$%hd1144111507%_
                                       (##car _%$%e1144011503%_))
                                      (_%$%tl1144211510%_
                                       (##cdr _%$%e1144011503%_)))
                                  (if (gx#stx-pair/null? _%$%hd1144111507%_)
                                      (let ((_g23996_
                                             (gx#syntax-split-splice
                                              _%$%hd1144111507%_
                                              '0)))
                                        (begin
                                          (let ((_g23997_
                                                 (if (##values? _g23996_)
                                                     (##values-length _g23996_)
                                                     1)))
                                            (if (not (##fx= _g23997_ 2))
                                                (error "Context expects 2 values"
                                                       _g23997_)))
                                          (let ((_%$%target1144311513%_
                                                 (##values-ref _g23996_ 0))
                                                (_%$%tl1144511516%_
                                                 (##values-ref _g23996_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1144511516%_)
                                                (letrec ((_%$%loop1144611519%_
                                                          (lambda (_%$%hd1144411523%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%dispatch1145011526%_)
                    (if (gx#stx-pair? _%$%hd1144411523%_)
                        (let ((_%$%e1144711528%_
                               (gx#syntax-e _%$%hd1144411523%_)))
                          (let ((_%$%lp-hd1144811532%_
                                 (##car _%$%e1144711528%_))
                                (_%$%lp-tl1144911535%_
                                 (##cdr _%$%e1144711528%_)))
                            (let ((__tmp23998
                                   (cons _%$%lp-hd1144811532%_
                                         _%$%dispatch1145011526%_)))
                              (declare (not safe))
                              (_%$%loop1144611519%_
                               _%$%lp-tl1144911535%_
                               __tmp23998))))
                        (let ((_%$%dispatch1145111538%_
                               (reverse _%$%dispatch1145011526%_)))
                          (if (gx#stx-pair? _%$%tl1144211510%_)
                              (let ((_%$%e1145211541%_
                                     (gx#syntax-e _%$%tl1144211510%_)))
                                (let ((_%$%hd1145311545%_
                                       (##car _%$%e1145211541%_))
                                      (_%$%tl1145411548%_
                                       (##cdr _%$%e1145211541%_)))
                                  (if (gx#stx-pair? _%$%tl1145411548%_)
                                      (let ((_%$%e1145511551%_
                                             (gx#syntax-e _%$%tl1145411548%_)))
                                        (let ((_%$%hd1145611555%_
                                               (##car _%$%e1145511551%_))
                                              (_%$%tl1145711558%_
                                               (##cdr _%$%e1145511551%_)))
                                          (if (gx#stx-pair? _%$%tl1145711558%_)
                                              (let ((_%$%e1145811561%_
                                                     (gx#syntax-e
                                                      _%$%tl1145711558%_)))
                                                (let ((_%$%hd1145911565%_
                                                       (##car _%$%e1145811561%_))
                                                      (_%$%tl1146011568%_
                                                       (##cdr _%$%e1145811561%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1146011568%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (cons _%$%hd1143511487%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'lambda)
                                                  (cons '()
                                                        (cons _%$%hd1145311545%_
                                                              '())))
                                            '()))
                                (cons (cons _%$%hd1143811497%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd1145611555%_
                                                              '()))
                                                  '()))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'char?)
                                                  (cons _%$%hd1143211477%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'let*)
                                                        (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'h)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##char->integer)
                                              (cons _%$%hd1143211477%_ '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'ix)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##fxmodulo)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'h)
                                                          (cons _%$%hd1145911565%_
                                                                '())))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'q)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##vector-ref)
                                                          (cons _%$%hd1143811497%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'ix)
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '())))
                      (cons (cons (gx#datum->syntax '#f 'if)
                                  (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax '#f 'if)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (cons (gx#datum->syntax '#f '##car)
                                    (cons (gx#datum->syntax '#f 'q) '()))
                              (cons _%$%hd1143211477%_ '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (gx#datum->syntax '#f 'x)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##cdr)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'q)
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '~case-dispatch)
                                                (cons (gx#datum->syntax '#f 'x)
                                                      (foldr (lambda (_%$%g1161411617%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1161511620%_)
                       (cons _%$%g1161411617%_ _%$%g1161511620%_))
                     '()
                     _%$%dispatch1145111538%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        (cons (cons _%$%hd1143511487%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons _%$%hd1143511487%_
                                                          '())
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1143511487%_
                                                              '())
                                                        '()))))
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g1142211466%_ _%$%g1142311470%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1142211466%_
                                                 _%$%g1142311470%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1142211466%_
                                         _%$%g1142311470%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1142211466%_ _%$%g1142311470%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1144611519%_
                                                     _%$%target1144311513%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1142211466%_
                                                   _%$%g1142311470%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1142211466%_
                                         _%$%g1142311470%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1142211466%_ _%$%g1142311470%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1142211466%_ _%$%g1142311470%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1142211466%_ _%$%g1142311470%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1142211466%_
                                                 _%$%g1142311470%_)))))
                                       (__tmp23999
                                        (list _%e11410%_
                                              (gx#genident 'default)
                                              (gx#genident 'table)
                                              _%dispatch11413%_
                                              _%default11414%_
                                              _%tab11419%_
                                              (vector-length _%tab11419%_))))
                                  (declare (not safe))
                                  (_%$%g1142111623%_ __tmp23999)))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10488%_
                         _%e11410%_
                         _%datums11412%_
                         _%dispatch11413%_
                         _%default11414%_
                         char->integer
                         _%generate11416%_)))))
                 (_%min-fixnum10496%_
                  (lambda (_%datums11403%_)
                    (foldl (lambda (_%lst11406%_ _%r11408%_)
                             (foldl min _%r11408%_ _%lst11406%_))
                           (##greatest-fixnum)
                           _%datums11403%_)))
                 (_%max-fixnum10497%_
                  (lambda (_%datums11396%_)
                    (foldl (lambda (_%lst11399%_ _%r11401%_)
                             (foldl max _%r11401%_ _%lst11399%_))
                           (##least-fixnum)
                           _%datums11396%_)))
                 (_%generate-fixnum-dispatch-table10498%_
                  (lambda (_%indexes11378%_)
                    (let* ((_%ixs11381%_ (map car _%indexes11378%_))
                           (_%len11384%_ (fx1+ (foldl max '0 _%ixs11381%_)))
                           (_%vec11387%_ (make-vector _%len11384%_ '#f)))
                      (for-each
                       (lambda (_%entry11392%_ _%x11394%_)
                         (vector-set!
                          _%vec11387%_
                          _%x11394%_
                          (cdr _%entry11392%_)))
                       _%indexes11378%_
                       _%ixs11381%_)
                      _%vec11387%_)))
                 (_%generate-fixnum-dispatch10499%_
                  (lambda (_%e11114%_
                           _%datums11116%_
                           _%dispatch11117%_
                           _%default11118%_)
                    (if (and (>= (let ()
                                   (declare (not safe))
                                   (_%min-fixnum10496%_ _%datums11116%_))
                                 '0)
                             (< (let ()
                                  (declare (not safe))
                                  (_%max-fixnum10497%_ _%datums11116%_))
                                '1024))
                        (let* ((_%indexes11120%_
                                (let ()
                                  (declare (not safe))
                                  (_%datum-dispatch-index10485%_
                                   _%datums11116%_)))
                               (_%tab11123%_
                                (let ()
                                  (declare (not safe))
                                  (_%generate-fixnum-dispatch-table10498%_
                                   _%indexes11120%_)))
                               (_%dense?11126%_
                                (andmap values (##vector->list _%tab11123%_)))
                               (_%$%g1113111175%_
                                (lambda (_%$%g1113211171%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g1113211171%_)))
                               (_%$%g1113011374%_
                                (lambda (_%$%g1113211179%_)
                                  (if (gx#stx-pair? _%$%g1113211179%_)
                                      (let ((_%$%e1114011182%_
                                             (gx#syntax-e _%$%g1113211179%_)))
                                        (let ((_%$%hd1114111186%_
                                               (##car _%$%e1114011182%_))
                                              (_%$%tl1114211189%_
                                               (##cdr _%$%e1114011182%_)))
                                          (if (gx#stx-pair? _%$%tl1114211189%_)
                                              (let ((_%$%e1114311192%_
                                                     (gx#syntax-e
                                                      _%$%tl1114211189%_)))
                                                (let ((_%$%hd1114411196%_
                                                       (##car _%$%e1114311192%_))
                                                      (_%$%tl1114511199%_
                                                       (##cdr _%$%e1114311192%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1114511199%_)
                                                      (let ((_%$%e1114611202%_
                                                             (gx#syntax-e
                                                              _%$%tl1114511199%_)))
                                                        (let ((_%$%hd1114711206%_
                                                               (##car _%$%e1114611202%_))
                                                              (_%$%tl1114811209%_
                                                               (##cdr _%$%e1114611202%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1114811209%_)
                                                              (let ((_%$%e1114911212%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1114811209%_)))
                        (let ((_%$%hd1115011216%_ (##car _%$%e1114911212%_))
                              (_%$%tl1115111219%_ (##cdr _%$%e1114911212%_)))
                          (if (gx#stx-pair/null? _%$%hd1115011216%_)
                              (let ((_g24000_
                                     (gx#syntax-split-splice
                                      _%$%hd1115011216%_
                                      '0)))
                                (begin
                                  (let ((_g24001_
                                         (if (##values? _g24000_)
                                             (##values-length _g24000_)
                                             1)))
                                    (if (not (##fx= _g24001_ 2))
                                        (error "Context expects 2 values"
                                               _g24001_)))
                                  (let ((_%$%target1115211222%_
                                         (##values-ref _g24000_ 0))
                                        (_%$%tl1115411225%_
                                         (##values-ref _g24000_ 1)))
                                    (if (gx#stx-null? _%$%tl1115411225%_)
                                        (letrec ((_%$%loop1115511228%_
                                                  (lambda (_%$%hd1115311232%_
                                                           _%$%dispatch1115911235%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1115311232%_)
                                                        (let ((_%$%e1115611237%_
                                                               (gx#syntax-e
                                                                _%$%hd1115311232%_)))
                                                          (let ((_%$%lp-hd1115711241%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1115611237%_))
                        (_%$%lp-tl1115811244%_ (##cdr _%$%e1115611237%_)))
                    (let ((__tmp24002
                           (cons _%$%lp-hd1115711241%_
                                 _%$%dispatch1115911235%_)))
                      (declare (not safe))
                      (_%$%loop1115511228%_
                       _%$%lp-tl1115811244%_
                       __tmp24002))))
                (let ((_%$%dispatch1116011247%_
                       (reverse _%$%dispatch1115911235%_)))
                  (if (gx#stx-pair? _%$%tl1115111219%_)
                      (let ((_%$%e1116111250%_
                             (gx#syntax-e _%$%tl1115111219%_)))
                        (let ((_%$%hd1116211254%_ (##car _%$%e1116111250%_))
                              (_%$%tl1116311257%_ (##cdr _%$%e1116111250%_)))
                          (if (gx#stx-pair? _%$%tl1116311257%_)
                              (let ((_%$%e1116411260%_
                                     (gx#syntax-e _%$%tl1116311257%_)))
                                (let ((_%$%hd1116511264%_
                                       (##car _%$%e1116411260%_))
                                      (_%$%tl1116611267%_
                                       (##cdr _%$%e1116411260%_)))
                                  (if (gx#stx-pair? _%$%tl1116611267%_)
                                      (let ((_%$%e1116711270%_
                                             (gx#syntax-e _%$%tl1116611267%_)))
                                        (let ((_%$%hd1116811274%_
                                               (##car _%$%e1116711270%_))
                                              (_%$%tl1116911277%_
                                               (##cdr _%$%e1116711270%_)))
                                          (if (gx#stx-null? _%$%tl1116911277%_)
                                              (let* ((_%$%g1132611334%_
                                                      (lambda (_%$%g1132711330%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g1132711330%_)))
                                                     (_%$%g1132511354%_
                                                      (lambda (_%$%g1132711338%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (cons _%$%hd1114411196%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'lambda)
                                                    (cons '()
                                                          (cons _%$%hd1116211254%_
                                                                '())))
                                              '()))
                                  (cons (cons _%$%hd1114711206%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons _%$%hd1116511264%_
                                                                '()))
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'if)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'fixnum?)
                                                    (cons _%$%hd1114111186%_
                                                          '()))
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'if)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'and)
                              (cons (cons (gx#datum->syntax '#f '##fx>=)
                                          (cons _%$%hd1114111186%_
                                                (cons '0 '())))
                                    (cons (cons (gx#datum->syntax '#f '##fx<)
                                                (cons _%$%hd1114111186%_
                                                      (cons _%$%hd1116811274%_
                                                            '())))
                                          '())))
                        (cons (cons (gx#datum->syntax '#f 'let)
                                    (cons (cons (gx#datum->syntax '#f 'x)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-ref)
                                                            (cons _%$%hd1114711206%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1114111186%_ '())))
              '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons _%$%g1132711338%_ '())))
                              (cons (cons _%$%hd1114411196%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd1114411196%_
                                                                '())
                                                          '()))))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp24003
                                                      (if _%dense?11126%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '~case-dispatch)
                        (cons (gx#datum->syntax '#f 'x)
                              (foldr (lambda (_%$%g1135711360%_
                                              _%$%g1135811363%_)
                                       (cons _%$%g1135711360%_
                                             _%$%g1135811363%_))
                                     '()
                                     _%$%dispatch1116011247%_)))
                  (cons (gx#datum->syntax '#f 'if)
                        (cons (gx#datum->syntax '#f 'x)
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           '~case-dispatch)
                                          (cons (gx#datum->syntax '#f 'x)
                                                (foldr (lambda (_%$%g1136511368%_
                                                                _%$%g1136611371%_)
                                                         (cons _%$%g1136511368%_
                                                               _%$%g1136611371%_))
                                                       '()
                                                       _%$%dispatch1116011247%_)))
                                    (cons (cons _%$%hd1114411196%_ '())
                                          '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g1132511354%_ __tmp24003))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1113111175%_
                                                 _%$%g1113211179%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1113111175%_
                                         _%$%g1113211179%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1113111175%_ _%$%g1113211179%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1113111175%_ _%$%g1113211179%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1115511228%_
                                             _%$%target1115211222%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1113111175%_
                                           _%$%g1113211179%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1113111175%_ _%$%g1113211179%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1113111175%_ _%$%g1113211179%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1113111175%_ _%$%g1113211179%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1113111175%_
                                                 _%$%g1113211179%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1113111175%_
                                         _%$%g1113211179%_)))))
                               (__tmp24004
                                (list _%e11114%_
                                      (gx#genident 'default)
                                      (gx#genident 'table)
                                      _%dispatch11117%_
                                      _%default11118%_
                                      _%tab11123%_
                                      (##vector-length _%tab11123%_))))
                          (declare (not safe))
                          (_%$%g1113011374%_ __tmp24004))
                        (let ()
                          (declare (not safe))
                          (_%generate-fixnum-dispatch/hash10500%_
                           _%e11114%_
                           _%datums11116%_
                           _%dispatch11117%_
                           _%default11118%_)))))
                 (_%generate-fixnum-dispatch/hash10500%_
                  (lambda (_%e10897%_
                           _%datums10899%_
                           _%dispatch10900%_
                           _%default10901%_)
                    (letrec ((_%generate10903%_
                              (lambda (_%tab10906%_)
                                (let* ((_%$%g1090910953%_
                                        (lambda (_%$%g1091010949%_)
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%$%g1091010949%_)))
                                       (_%$%g1090811110%_
                                        (lambda (_%$%g1091010957%_)
                                          (if (gx#stx-pair? _%$%g1091010957%_)
                                              (let ((_%$%e1091810960%_
                                                     (gx#syntax-e
                                                      _%$%g1091010957%_)))
                                                (let ((_%$%hd1091910964%_
                                                       (##car _%$%e1091810960%_))
                                                      (_%$%tl1092010967%_
                                                       (##cdr _%$%e1091810960%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl1092010967%_)
                                                      (let ((_%$%e1092110970%_
                                                             (gx#syntax-e
                                                              _%$%tl1092010967%_)))
                                                        (let ((_%$%hd1092210974%_
                                                               (##car _%$%e1092110970%_))
                                                              (_%$%tl1092310977%_
                                                               (##cdr _%$%e1092110970%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1092310977%_)
                                                              (let ((_%$%e1092410980%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1092310977%_)))
                        (let ((_%$%hd1092510984%_ (##car _%$%e1092410980%_))
                              (_%$%tl1092610987%_ (##cdr _%$%e1092410980%_)))
                          (if (gx#stx-pair? _%$%tl1092610987%_)
                              (let ((_%$%e1092710990%_
                                     (gx#syntax-e _%$%tl1092610987%_)))
                                (let ((_%$%hd1092810994%_
                                       (##car _%$%e1092710990%_))
                                      (_%$%tl1092910997%_
                                       (##cdr _%$%e1092710990%_)))
                                  (if (gx#stx-pair/null? _%$%hd1092810994%_)
                                      (let ((_g24005_
                                             (gx#syntax-split-splice
                                              _%$%hd1092810994%_
                                              '0)))
                                        (begin
                                          (let ((_g24006_
                                                 (if (##values? _g24005_)
                                                     (##values-length _g24005_)
                                                     1)))
                                            (if (not (##fx= _g24006_ 2))
                                                (error "Context expects 2 values"
                                                       _g24006_)))
                                          (let ((_%$%target1093011000%_
                                                 (##values-ref _g24005_ 0))
                                                (_%$%tl1093211003%_
                                                 (##values-ref _g24005_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1093211003%_)
                                                (letrec ((_%$%loop1093311006%_
                                                          (lambda (_%$%hd1093111010%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%dispatch1093711013%_)
                    (if (gx#stx-pair? _%$%hd1093111010%_)
                        (let ((_%$%e1093411015%_
                               (gx#syntax-e _%$%hd1093111010%_)))
                          (let ((_%$%lp-hd1093511019%_
                                 (##car _%$%e1093411015%_))
                                (_%$%lp-tl1093611022%_
                                 (##cdr _%$%e1093411015%_)))
                            (let ((__tmp24007
                                   (cons _%$%lp-hd1093511019%_
                                         _%$%dispatch1093711013%_)))
                              (declare (not safe))
                              (_%$%loop1093311006%_
                               _%$%lp-tl1093611022%_
                               __tmp24007))))
                        (let ((_%$%dispatch1093811025%_
                               (reverse _%$%dispatch1093711013%_)))
                          (if (gx#stx-pair? _%$%tl1092910997%_)
                              (let ((_%$%e1093911028%_
                                     (gx#syntax-e _%$%tl1092910997%_)))
                                (let ((_%$%hd1094011032%_
                                       (##car _%$%e1093911028%_))
                                      (_%$%tl1094111035%_
                                       (##cdr _%$%e1093911028%_)))
                                  (if (gx#stx-pair? _%$%tl1094111035%_)
                                      (let ((_%$%e1094211038%_
                                             (gx#syntax-e _%$%tl1094111035%_)))
                                        (let ((_%$%hd1094311042%_
                                               (##car _%$%e1094211038%_))
                                              (_%$%tl1094411045%_
                                               (##cdr _%$%e1094211038%_)))
                                          (if (gx#stx-pair? _%$%tl1094411045%_)
                                              (let ((_%$%e1094511048%_
                                                     (gx#syntax-e
                                                      _%$%tl1094411045%_)))
                                                (let ((_%$%hd1094611052%_
                                                       (##car _%$%e1094511048%_))
                                                      (_%$%tl1094711055%_
                                                       (##cdr _%$%e1094511048%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1094711055%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (cons _%$%hd1092210974%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'lambda)
                                                  (cons '()
                                                        (cons _%$%hd1094011032%_
                                                              '())))
                                            '()))
                                (cons (cons _%$%hd1092510984%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd1094311042%_
                                                              '()))
                                                  '()))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax
                                                   '#f
                                                   'fixnum?)
                                                  (cons _%$%hd1091910964%_
                                                        '()))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'let*)
                                                        (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'ix)
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##fxmodulo)
                                              (cons _%$%hd1091910964%_
                                                    (cons _%$%hd1094611052%_
                                                          '())))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##vector-ref)
                                                    (cons _%$%hd1092510984%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'ix)
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '()))
                      (cons (cons (gx#datum->syntax '#f 'if)
                                  (cons (gx#datum->syntax '#f 'q)
                                        (cons (cons (gx#datum->syntax '#f 'if)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'eq?)
                        (cons (cons (gx#datum->syntax '#f '##car)
                                    (cons (gx#datum->syntax '#f 'q) '()))
                              (cons _%$%hd1091910964%_ '())))
                  (cons (cons (gx#datum->syntax '#f 'let)
                              (cons (cons (gx#datum->syntax '#f 'x)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##cdr)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'q)
                                                            '()))
                                                '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '~case-dispatch)
                                                (cons (gx#datum->syntax '#f 'x)
                                                      (foldr (lambda (_%$%g1110111104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g1110211107%_)
                       (cons _%$%g1110111104%_ _%$%g1110211107%_))
                     '()
                     _%$%dispatch1093811025%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        (cons (cons _%$%hd1092210974%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons _%$%hd1092210974%_
                                                          '())
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons _%$%hd1092210974%_
                                                              '())
                                                        '()))))
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g1090910953%_ _%$%g1091010957%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1090910953%_
                                                 _%$%g1091010957%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1090910953%_
                                         _%$%g1091010957%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1090910953%_ _%$%g1091010957%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1093311006%_
                                                     _%$%target1093011000%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1090910953%_
                                                   _%$%g1091010957%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1090910953%_
                                         _%$%g1091010957%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1090910953%_ _%$%g1091010957%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1090910953%_ _%$%g1091010957%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1090910953%_ _%$%g1091010957%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1090910953%_
                                                 _%$%g1091010957%_)))))
                                       (__tmp24008
                                        (list _%e10897%_
                                              (gx#genident 'default)
                                              (gx#genident 'table)
                                              _%dispatch10900%_
                                              _%default10901%_
                                              _%tab10906%_
                                              (vector-length _%tab10906%_))))
                                  (declare (not safe))
                                  (_%$%g1090811110%_ __tmp24008)))))
                      (let ()
                        (declare (not safe))
                        (_%generate-hash-dispatch10488%_
                         _%e10897%_
                         _%datums10899%_
                         _%dispatch10900%_
                         _%default10901%_
                         values
                         _%generate10903%_)))))
                 (_%generate-generic-dispatch10501%_
                  (lambda (_%e10643%_
                           _%datums10645%_
                           _%dispatch10646%_
                           _%default10647%_)
                    (letrec* ((_%eq-only?10649%_
                               (let ()
                                 (declare (not safe))
                                 (_%eq-datums?10483%_ _%datums10645%_)))
                              (_%generate10651%_
                               (lambda (_%tab10653%_)
                                 (let* ((_%$%g1065610708%_
                                         (lambda (_%$%g1065710704%_)
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g1065710704%_)))
                                        (_%$%g1065510893%_
                                         (lambda (_%$%g1065710712%_)
                                           (if (gx#stx-pair? _%$%g1065710712%_)
                                               (let ((_%$%e1066710715%_
                                                      (gx#syntax-e
                                                       _%$%g1065710712%_)))
                                                 (let ((_%$%hd1066810719%_
                                                        (##car _%$%e1066710715%_))
                                                       (_%$%tl1066910722%_
                                                        (##cdr _%$%e1066710715%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl1066910722%_)
                                                       (let ((_%$%e1067010725%_
                                                              (gx#syntax-e
                                                               _%$%tl1066910722%_)))
                                                         (let ((_%$%hd1067110729%_
                                                                (##car _%$%e1067010725%_))
                                                               (_%$%tl1067210732%_
                                                                (##cdr _%$%e1067010725%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl1067210732%_)
                                                               (let ((_%$%e1067310735%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl1067210732%_)))
                         (let ((_%$%hd1067410739%_ (##car _%$%e1067310735%_))
                               (_%$%tl1067510742%_ (##cdr _%$%e1067310735%_)))
                           (if (gx#stx-pair? _%$%tl1067510742%_)
                               (let ((_%$%e1067610745%_
                                      (gx#syntax-e _%$%tl1067510742%_)))
                                 (let ((_%$%hd1067710749%_
                                        (##car _%$%e1067610745%_))
                                       (_%$%tl1067810752%_
                                        (##cdr _%$%e1067610745%_)))
                                   (if (gx#stx-pair/null? _%$%hd1067710749%_)
                                       (let ((_g24009_
                                              (gx#syntax-split-splice
                                               _%$%hd1067710749%_
                                               '0)))
                                         (begin
                                           (let ((_g24010_
                                                  (if (##values? _g24009_)
                                                      (##values-length
                                                       _g24009_)
                                                      1)))
                                             (if (not (##fx= _g24010_ 2))
                                                 (error "Context expects 2 values"
                                                        _g24010_)))
                                           (let ((_%$%target1067910755%_
                                                  (##values-ref _g24009_ 0))
                                                 (_%$%tl1068110758%_
                                                  (##values-ref _g24009_ 1)))
                                             (if (gx#stx-null?
                                                  _%$%tl1068110758%_)
                                                 (letrec ((_%$%loop1068210761%_
                                                           (lambda (_%$%hd1068010765%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%dispatch1068610768%_)
                     (if (gx#stx-pair? _%$%hd1068010765%_)
                         (let ((_%$%e1068310770%_
                                (gx#syntax-e _%$%hd1068010765%_)))
                           (let ((_%$%lp-hd1068410774%_
                                  (##car _%$%e1068310770%_))
                                 (_%$%lp-tl1068510777%_
                                  (##cdr _%$%e1068310770%_)))
                             (let ((__tmp24011
                                    (cons _%$%lp-hd1068410774%_
                                          _%$%dispatch1068610768%_)))
                               (declare (not safe))
                               (_%$%loop1068210761%_
                                _%$%lp-tl1068510777%_
                                __tmp24011))))
                         (let ((_%$%dispatch1068710780%_
                                (reverse _%$%dispatch1068610768%_)))
                           (if (gx#stx-pair? _%$%tl1067810752%_)
                               (let ((_%$%e1068810783%_
                                      (gx#syntax-e _%$%tl1067810752%_)))
                                 (let ((_%$%hd1068910787%_
                                        (##car _%$%e1068810783%_))
                                       (_%$%tl1069010790%_
                                        (##cdr _%$%e1068810783%_)))
                                   (if (gx#stx-pair? _%$%tl1069010790%_)
                                       (let ((_%$%e1069110793%_
                                              (gx#syntax-e
                                               _%$%tl1069010790%_)))
                                         (let ((_%$%hd1069210797%_
                                                (##car _%$%e1069110793%_))
                                               (_%$%tl1069310800%_
                                                (##cdr _%$%e1069110793%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl1069310800%_)
                                               (let ((_%$%e1069410803%_
                                                      (gx#syntax-e
                                                       _%$%tl1069310800%_)))
                                                 (let ((_%$%hd1069510807%_
                                                        (##car _%$%e1069410803%_))
                                                       (_%$%tl1069610810%_
                                                        (##cdr _%$%e1069410803%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl1069610810%_)
                                                       (let ((_%$%e1069710813%_
                                                              (gx#syntax-e
                                                               _%$%tl1069610810%_)))
                                                         (let ((_%$%hd1069810817%_
                                                                (##car _%$%e1069710813%_))
                                                               (_%$%tl1069910820%_
                                                                (##cdr _%$%e1069710813%_)))
                                                           (if (gx#stx-pair?
                                                                _%$%tl1069910820%_)
                                                               (let ((_%$%e1070010823%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gx#syntax-e _%$%tl1069910820%_)))
                         (let ((_%$%hd1070110827%_ (##car _%$%e1070010823%_))
                               (_%$%tl1070210830%_ (##cdr _%$%e1070010823%_)))
                           (if (gx#stx-null? _%$%tl1070210830%_)
                               (cons (gx#datum->syntax '#f 'let)
                                     (cons (cons (cons _%$%hd1067110729%_
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'lambda)
                           (cons '() (cons _%$%hd1068910787%_ '())))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons _%$%hd1067410739%_
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'quote)
                                 (cons _%$%hd1069210797%_ '()))
                           '()))
               '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'let*)
                                                       (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'h)
                                 (cons (cons _%$%hd1069810817%_
                                             (cons _%$%hd1066810719%_ '()))
                                       '()))
                           (cons (cons (gx#datum->syntax '#f 'ix)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '##fxmodulo)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'h)
                                                         (cons _%$%hd1069510807%_
                                                               '())))
                                             '()))
                                 (cons (cons (gx#datum->syntax '#f 'q)
                                             (cons (cons (gx#datum->syntax
                                                          '#f
                                                          '##vector-ref)
                                                         (cons _%$%hd1067410739%_
                                                               (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '#f
                              'ix)
                             '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '()))
                                       '())))
                     (cons (cons (gx#datum->syntax '#f 'if)
                                 (cons (gx#datum->syntax '#f 'q)
                                       (cons (cons (gx#datum->syntax '#f 'if)
                                                   (cons (cons _%$%hd1070110827%_
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '##car)
                                   (cons (gx#datum->syntax '#f 'q) '()))
                             (cons _%$%hd1066810719%_ '())))
                 (cons (cons (gx#datum->syntax '#f 'let)
                             (cons (cons (gx#datum->syntax '#f 'x)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      '##cdr)
                                                     (cons (gx#datum->syntax
                                                            '#f
                                                            'q)
                                                           '()))
                                               '()))
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                '~case-dispatch)
                                               (cons (gx#datum->syntax '#f 'x)
                                                     (foldr (lambda (_%$%g1088410887%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g1088510890%_)
                      (cons _%$%g1088410887%_ _%$%g1088510890%_))
                    '()
                    _%$%dispatch1068710780%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         '())))
                       (cons (cons _%$%hd1067110729%_ '()) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (cons (cons _%$%hd1067110729%_
                                                         '())
                                                   '()))))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1065610708%_ _%$%g1065710712%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g1065610708%_ _%$%g1065710712%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g1065610708%_ _%$%g1065710712%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1065610708%_
                                                  _%$%g1065710712%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1065610708%_
                                          _%$%g1065710712%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1065610708%_ _%$%g1065710712%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%loop1068210761%_
                                                      _%$%target1067910755%_
                                                      '())))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g1065610708%_
                                                    _%$%g1065710712%_))))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g1065610708%_
                                          _%$%g1065710712%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g1065610708%_ _%$%g1065710712%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g1065610708%_ _%$%g1065710712%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g1065610708%_ _%$%g1065710712%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1065610708%_
                                                  _%$%g1065710712%_)))))
                                        (__tmp24012
                                         (list _%e10643%_
                                               (gx#genident 'default)
                                               (gx#genident 'table)
                                               _%dispatch10646%_
                                               _%default10647%_
                                               _%tab10653%_
                                               (vector-length _%tab10653%_)
                                               (if _%eq-only?10649%_
                                                   'eq?-hash
                                                   'equal?-hash)
                                               (if _%eq-only?10649%_
                                                   'eq?
                                                   'equal?))))
                                   (declare (not safe))
                                   (_%$%g1065510893%_ __tmp24012)))))
                      (let ((__tmp24013
                             (if _%eq-only?10649%_ eq?-hash equal?-hash)))
                        (declare (not safe))
                        (_%generate-hash-dispatch10488%_
                         _%e10643%_
                         _%datums10645%_
                         _%dispatch10646%_
                         _%default10647%_
                         __tmp24013
                         _%generate10651%_))))))
          (let* ((_%$%g1050310527%_
                  (lambda (_%$%g1050410523%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1050410523%_)))
                 (_%$%g1050210639%_
                  (lambda (_%$%g1050410531%_)
                    (if (gx#stx-pair? _%$%g1050410531%_)
                        (let ((_%$%e1050710534%_
                               (gx#syntax-e _%$%g1050410531%_)))
                          (let ((_%$%hd1050810538%_ (##car _%$%e1050710534%_))
                                (_%$%tl1050910541%_ (##cdr _%$%e1050710534%_)))
                            (if (gx#stx-pair? _%$%tl1050910541%_)
                                (let ((_%$%e1051010544%_
                                       (gx#syntax-e _%$%tl1050910541%_)))
                                  (let ((_%$%hd1051110548%_
                                         (##car _%$%e1051010544%_))
                                        (_%$%tl1051210551%_
                                         (##cdr _%$%e1051010544%_)))
                                    (if (gx#stx-pair/null? _%$%tl1051210551%_)
                                        (let ((_g24014_
                                               (gx#syntax-split-splice
                                                _%$%tl1051210551%_
                                                '0)))
                                          (begin
                                            (let ((_g24015_
                                                   (if (##values? _g24014_)
                                                       (##values-length
                                                        _g24014_)
                                                       1)))
                                              (if (not (##fx= _g24015_ 2))
                                                  (error "Context expects 2 values"
                                                         _g24015_)))
                                            (let ((_%$%target1051310554%_
                                                   (##values-ref _g24014_ 0))
                                                  (_%$%tl1051510557%_
                                                   (##values-ref _g24014_ 1)))
                                              (if (gx#stx-null?
                                                   _%$%tl1051510557%_)
                                                  (letrec ((_%$%loop1051610560%_
                                                            (lambda (_%$%hd1051410564%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%clause1052010567%_)
                      (if (gx#stx-pair? _%$%hd1051410564%_)
                          (let ((_%$%e1051710569%_
                                 (gx#syntax-e _%$%hd1051410564%_)))
                            (let ((_%$%lp-hd1051810573%_
                                   (##car _%$%e1051710569%_))
                                  (_%$%lp-tl1051910576%_
                                   (##cdr _%$%e1051710569%_)))
                              (let ((__tmp24016
                                     (cons _%$%lp-hd1051810573%_
                                           _%$%clause1052010567%_)))
                                (declare (not safe))
                                (_%$%loop1051610560%_
                                 _%$%lp-tl1051910576%_
                                 __tmp24016))))
                          (let* ((_%$%clause1052110579%_
                                  (reverse _%$%clause1052010567%_))
                                 (_g24017_
                                  (let ((__tmp24019
                                         (foldr (lambda (_%$%g1060210605%_
                                                         _%$%g1060310608%_)
                                                  (cons _%$%g1060210605%_
                                                        _%$%g1060310608%_))
                                                '()
                                                _%$%clause1052110579%_)))
                                    (declare (not safe))
                                    (_%parse-clauses10476%_
                                     _%$%hd1051110548%_
                                     __tmp24019))))
                            (begin
                              (let ((_g24018_
                                     (if (##values? _g24017_)
                                         (##values-length _g24017_)
                                         1)))
                                (if (not (##fx= _g24018_ 3))
                                    (error "Context expects 3 values"
                                           _g24018_)))
                              (let ((_%datums10611%_ (##values-ref _g24017_ 0))
                                    (_%dispatch10613%_
                                     (##values-ref _g24017_ 1))
                                    (_%default10614%_
                                     (##values-ref _g24017_ 2)))
                                (let ((_%datum-count10616%_
                                       (let ()
                                         (declare (not safe))
                                         (_%count-datums10479%_
                                          _%datums10611%_))))
                                  (if (< _%datum-count10616%_ '6)
                                      (let ()
                                        (declare (not safe))
                                        (_%generate-simple-case10484%_
                                         _%$%hd1051110548%_
                                         _%datums10611%_
                                         _%dispatch10613%_
                                         _%default10614%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%char-datums?10481%_
                                             _%datums10611%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%generate-char-dispatch10494%_
                                             _%$%hd1051110548%_
                                             _%datums10611%_
                                             _%dispatch10613%_
                                             _%default10614%_))
                                          (if (let ()
                                                (declare (not safe))
                                                (_%fixnum-datums?10482%_
                                                 _%datums10611%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-fixnum-dispatch10499%_
                                                 _%$%hd1051110548%_
                                                 _%datums10611%_
                                                 _%dispatch10613%_
                                                 _%default10614%_))
                                              (if (< _%datum-count10616%_ '12)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%generate-simple-case10484%_
                                                     _%$%hd1051110548%_
                                                     _%datums10611%_
                                                     _%dispatch10613%_
                                                     _%default10614%_))
                                                  (if (let ()
                                                        (declare (not safe))
                                                        (_%symbolic-datums?10480%_
                                                         _%datums10611%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%generate-symbolic-dispatch10489%_
                                                         _%$%hd1051110548%_
                                                         _%datums10611%_
                                                         _%dispatch10613%_
                                                         _%default10614%_))
                                                      (if (or (not (eq? (gx#current-compilation-target)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                'C))
                      (gx#current-portable-fixnums?))
                  (let ()
                    (declare (not safe))
                    (_%generate-simple-case10484%_
                     _%$%hd1051110548%_
                     _%datums10611%_
                     _%dispatch10613%_
                     _%default10614%_))
                  (let ()
                    (declare (not safe))
                    (_%generate-generic-dispatch10501%_
                     _%$%hd1051110548%_
                     _%datums10611%_
                     _%dispatch10613%_
                     _%default10614%_))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%loop1051610560%_
                                                       _%$%target1051310554%_
                                                       '())))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g1050310527%_
                                                     _%$%g1050410531%_))))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1050310527%_
                                           _%$%g1050410531%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1050310527%_ _%$%g1050410531%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1050310527%_ _%$%g1050410531%_))))))
            (declare (not safe))
            (_%$%g1050210639%_ _%stx10473%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-test|
      (lambda (_%stx13497%_)
        (let* ((_%$%g1350013518%_
                (lambda (_%$%g1350113514%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1350113514%_)))
               (_%$%g1349913582%_
                (lambda (_%$%g1350113522%_)
                  (if (gx#stx-pair? _%$%g1350113522%_)
                      (let ((_%$%e1350413525%_
                             (gx#syntax-e _%$%g1350113522%_)))
                        (let ((_%$%hd1350513529%_ (##car _%$%e1350413525%_))
                              (_%$%tl1350613532%_ (##cdr _%$%e1350413525%_)))
                          (if (gx#stx-pair? _%$%tl1350613532%_)
                              (let ((_%$%e1350713535%_
                                     (gx#syntax-e _%$%tl1350613532%_)))
                                (let ((_%$%hd1350813539%_
                                       (##car _%$%e1350713535%_))
                                      (_%$%tl1350913542%_
                                       (##cdr _%$%e1350713535%_)))
                                  (if (gx#stx-pair? _%$%tl1350913542%_)
                                      (let ((_%$%e1351013545%_
                                             (gx#syntax-e _%$%tl1350913542%_)))
                                        (let ((_%$%hd1351113549%_
                                               (##car _%$%e1351013545%_))
                                              (_%$%tl1351213552%_
                                               (##cdr _%$%e1351013545%_)))
                                          (if (gx#stx-null? _%$%tl1351213552%_)
                                              (let ((_%datum-e13573%_
                                                     (gx#stx-e
                                                      _%$%hd1350813539%_)))
                                                (if (|gerbil/core/sugar~Sugar-2[1]#case-eq-datum?|
                                                     _%datum-e13573%_)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'eq?)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%hd1350813539%_ '()))
                        (cons _%$%hd1351113549%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (number? _%datum-e13573%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'eqv?)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%hd1350813539%_ '()))
                            (cons _%$%hd1351113549%_ '())))
                (cons (gx#datum->syntax '#f 'equal?)
                      (cons (cons (gx#datum->syntax '#f 'quote)
                                  (cons _%$%hd1350813539%_ '()))
                            (cons _%$%hd1351113549%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1350013518%_
                                                 _%$%g1350113522%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1350013518%_
                                         _%$%g1350113522%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1350013518%_ _%$%g1350113522%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1350013518%_ _%$%g1350113522%_))))))
          (declare (not safe))
          (_%$%g1349913582%_ _%stx13497%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch|
      (lambda (_%$stx13586%_)
        (let* ((_%$%g1359013614%_
                (lambda (_%$%g1359113610%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1359113610%_)))
               (_%$%g1358913697%_
                (lambda (_%$%g1359113618%_)
                  (if (gx#stx-pair? _%$%g1359113618%_)
                      (let ((_%$%e1359413621%_
                             (gx#syntax-e _%$%g1359113618%_)))
                        (let ((_%$%hd1359513625%_ (##car _%$%e1359413621%_))
                              (_%$%tl1359613628%_ (##cdr _%$%e1359413621%_)))
                          (if (gx#stx-pair? _%$%tl1359613628%_)
                              (let ((_%$%e1359713631%_
                                     (gx#syntax-e _%$%tl1359613628%_)))
                                (let ((_%$%hd1359813635%_
                                       (##car _%$%e1359713631%_))
                                      (_%$%tl1359913638%_
                                       (##cdr _%$%e1359713631%_)))
                                  (if (gx#stx-pair/null? _%$%tl1359913638%_)
                                      (let ((_g24020_
                                             (gx#syntax-split-splice
                                              _%$%tl1359913638%_
                                              '0)))
                                        (begin
                                          (let ((_g24021_
                                                 (if (##values? _g24020_)
                                                     (##values-length _g24020_)
                                                     1)))
                                            (if (not (##fx= _g24021_ 2))
                                                (error "Context expects 2 values"
                                                       _g24021_)))
                                          (let ((_%$%target1360013641%_
                                                 (##values-ref _g24020_ 0))
                                                (_%$%tl1360213644%_
                                                 (##values-ref _g24020_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl1360213644%_)
                                                (letrec ((_%$%loop1360313647%_
                                                          (lambda (_%$%hd1360113651%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%K1360713654%_)
                    (if (gx#stx-pair? _%$%hd1360113651%_)
                        (let ((_%$%e1360413656%_
                               (gx#syntax-e _%$%hd1360113651%_)))
                          (let ((_%$%lp-hd1360513660%_
                                 (##car _%$%e1360413656%_))
                                (_%$%lp-tl1360613663%_
                                 (##cdr _%$%e1360413656%_)))
                            (let ((__tmp24022
                                   (cons _%$%lp-hd1360513660%_
                                         _%$%K1360713654%_)))
                              (declare (not safe))
                              (_%$%loop1360313647%_
                               _%$%lp-tl1360613663%_
                               __tmp24022))))
                        (let ((_%$%K1360813666%_ (reverse _%$%K1360713654%_)))
                          (cons (gx#datum->syntax '#f '~case-dispatch*)
                                (cons '0
                                      (cons _%$%hd1359813635%_
                                            (foldr (lambda (_%$%g1368813691%_
                                                            _%$%g1368913694%_)
                                                     (cons _%$%g1368813691%_
                                                           _%$%g1368913694%_))
                                                   '()
                                                   _%$%K1360813666%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop1360313647%_
                                                     _%$%target1360013641%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1359013614%_
                                                   _%$%g1359113618%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1359013614%_
                                         _%$%g1359113618%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1359013614%_ _%$%g1359113618%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1359013614%_ _%$%g1359113618%_))))))
          (declare (not safe))
          (_%$%g1358913697%_ _%$stx13586%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch*|
      (lambda (_%stx13702%_)
        (let* ((_%__stx2215922161%_ _%stx13702%_)
               (_%$%g1370913805%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2215922161%_))))
          (let ((_%__kont2216222163%_
                 (lambda (_%$%g1371114280%_ _%$%g1371214282%_)
                   (cons (gx#datum->syntax '#f 'quote) (cons '#!void '()))))
                (_%__kont2216422165%_
                 (lambda (_%$%g1372214222%_
                          _%$%g1372314224%_
                          _%$%g1372414225%_)
                   _%$%g1372214222%_))
                (_%__kont2216622167%_
                 (lambda (_%$%g1373714119%_
                          _%$%g1373814121%_
                          _%$%g1373914122%_
                          _%$%g1374014123%_)
                   (let* ((_%$%g1414414152%_
                           (lambda (_%$%g1414514148%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g1414514148%_)))
                          (_%$%g1414314171%_
                           (lambda (_%$%g1414514156%_)
                             (cons (gx#datum->syntax '#f 'if)
                                   (cons (cons (gx#datum->syntax '#f '##fx=)
                                               (cons _%$%g1373914122%_
                                                     (cons _%$%g1414514156%_
                                                           '())))
                                         (cons _%$%g1373814121%_
                                               (cons _%$%g1373714119%_
                                                     '()))))))
                          (__tmp24023 (gx#stx-e _%$%g1374014123%_)))
                     (declare (not safe))
                     (_%$%g1414314171%_ __tmp24023))))
                (_%__kont2216822169%_
                 (lambda (_%$%g1375613969%_
                          _%$%g1375713971%_
                          _%$%g1375813972%_
                          _%$%g1375913973%_
                          _%$%g1376013974%_)
                   (let* ((_%$%g1399814013%_
                           (lambda (_%$%g1399914009%_)
                             (gx#raise-syntax-error
                              '#f
                              '"Bad syntax; invalid match target"
                              _%$%g1399914009%_)))
                          (_%$%g1399714058%_
                           (lambda (_%$%g1399914017%_)
                             (if (gx#stx-pair? _%$%g1399914017%_)
                                 (let ((_%$%e1400214020%_
                                        (gx#syntax-e _%$%g1399914017%_)))
                                   (let ((_%$%hd1400314024%_
                                          (##car _%$%e1400214020%_))
                                         (_%$%tl1400414027%_
                                          (##cdr _%$%e1400214020%_)))
                                     (if (gx#stx-pair? _%$%tl1400414027%_)
                                         (let ((_%$%e1400514030%_
                                                (gx#syntax-e
                                                 _%$%tl1400414027%_)))
                                           (let ((_%$%hd1400614034%_
                                                  (##car _%$%e1400514030%_))
                                                 (_%$%tl1400714037%_
                                                  (##cdr _%$%e1400514030%_)))
                                             (if (gx#stx-null?
                                                  _%$%tl1400714037%_)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'if)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##fx=)
                           (cons _%$%g1375913973%_
                                 (cons _%$%hd1400314024%_ '())))
                     (cons _%$%g1375813972%_
                           (cons (cons (gx#datum->syntax '#f 'if)
                                       (cons (cons (gx#datum->syntax
                                                    '#f
                                                    '##fx=)
                                                   (cons _%$%g1375913973%_
                                                         (cons _%$%hd1400614034%_
                                                               '())))
                                             (cons _%$%g1375713971%_
                                                   (cons _%$%g1375613969%_
                                                         '()))))
                                 '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g1399814013%_
                                                    _%$%g1399914017%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g1399814013%_
                                            _%$%g1399914017%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g1399814013%_ _%$%g1399914017%_)))))
                          (__tmp24024
                           (list (gx#stx-e _%$%g1376013974%_)
                                 (fx1+ (gx#stx-e _%$%g1376013974%_)))))
                     (declare (not safe))
                     (_%$%g1399714058%_ __tmp24024))))
                (_%__kont2217022171%_
                 (lambda (_%$%g1377913870%_
                          _%$%g1378013872%_
                          _%$%g1378113873%_)
                   (cons (gx#datum->syntax '#f '~case-dispatch-bsearch)
                         (cons _%$%g1378113873%_
                               (cons _%$%g1378013872%_
                                     (foldr (lambda (_%$%g1389313896%_
                                                     _%$%g1389413899%_)
                                              (cons _%$%g1389313896%_
                                                    _%$%g1389413899%_))
                                            '()
                                            _%$%g1377913870%_)))))))
            (let* ((_%__match2231622317%_
                    (lambda (_%$%e1378213812%_
                             _%$%hd1378313816%_
                             _%$%tl1378413819%_
                             _%$%e1378513822%_
                             _%$%hd1378613826%_
                             _%$%tl1378713829%_
                             _%$%e1378813832%_
                             _%$%hd1378913836%_
                             _%$%tl1379013839%_
                             _%__splice2217222173%_
                             _%$%target1379113842%_
                             _%$%tl1379313845%_)
                      (letrec ((_%$%loop1379413848%_
                                (lambda (_%$%hd1379213852%_ _%$%K1379813855%_)
                                  (if (gx#stx-pair? _%$%hd1379213852%_)
                                      (let ((_%$%e1379513857%_
                                             (gx#syntax-e _%$%hd1379213852%_)))
                                        (let ((_%$%lp-tl1379713864%_
                                               (##cdr _%$%e1379513857%_))
                                              (_%$%lp-hd1379613861%_
                                               (##car _%$%e1379513857%_)))
                                          (let ((__tmp24025
                                                 (cons _%$%lp-hd1379613861%_
                                                       _%$%K1379813855%_)))
                                            (declare (not safe))
                                            (_%$%loop1379413848%_
                                             _%$%lp-tl1379713864%_
                                             __tmp24025))))
                                      (let ((_%$%K1379913867%_
                                             (reverse _%$%K1379813855%_)))
                                        (_%__kont2217022171%_
                                         _%$%K1379913867%_
                                         _%$%hd1378913836%_
                                         _%$%hd1378613826%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1379413848%_ _%$%target1379113842%_ '())))))
                   (_%__match2230822309%_
                    (lambda (_%$%e1378213812%_
                             _%$%hd1378313816%_
                             _%$%tl1378413819%_
                             _%$%e1378513822%_
                             _%$%hd1378613826%_
                             _%$%tl1378713829%_
                             _%$%e1378813832%_
                             _%$%hd1378913836%_
                             _%$%tl1379013839%_)
                      (if (gx#stx-pair/null? _%$%tl1379013839%_)
                          (let ((_%__splice2217222173%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1379013839%_
                                  '0)))
                            (let ((_%$%tl1379313845%_
                                   (##vector-ref _%__splice2217222173%_ '1))
                                  (_%$%target1379113842%_
                                   (##vector-ref _%__splice2217222173%_ '0)))
                              (if (gx#stx-null? _%$%tl1379313845%_)
                                  (_%__match2231622317%_
                                   _%$%e1378213812%_
                                   _%$%hd1378313816%_
                                   _%$%tl1378413819%_
                                   _%$%e1378513822%_
                                   _%$%hd1378613826%_
                                   _%$%tl1378713829%_
                                   _%$%e1378813832%_
                                   _%$%hd1378913836%_
                                   _%$%tl1379013839%_
                                   _%__splice2217222173%_
                                   _%$%target1379113842%_
                                   _%$%tl1379313845%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1370913805%_)))))
                          (let () (declare (not safe)) (_%$%g1370913805%_)))))
                   (_%__match2228222283%_
                    (lambda (_%$%e1376113909%_
                             _%$%hd1376213913%_
                             _%$%tl1376313916%_
                             _%$%e1376413919%_
                             _%$%hd1376513923%_
                             _%$%tl1376613926%_
                             _%$%e1376713929%_
                             _%$%hd1376813933%_
                             _%$%tl1376913936%_
                             _%$%e1377013939%_
                             _%$%hd1377113943%_
                             _%$%tl1377213946%_
                             _%$%e1377313949%_
                             _%$%hd1377413953%_
                             _%$%tl1377513956%_)
                      (if (gx#stx-pair? _%$%tl1377513956%_)
                          (let ((_%$%e1377613959%_
                                 (gx#syntax-e _%$%tl1377513956%_)))
                            (let ((_%$%tl1377813966%_
                                   (##cdr _%$%e1377613959%_))
                                  (_%$%hd1377713963%_
                                   (##car _%$%e1377613959%_)))
                              (if (gx#stx-null? _%$%tl1377813966%_)
                                  (_%__kont2216822169%_
                                   _%$%hd1377713963%_
                                   _%$%hd1377413953%_
                                   _%$%hd1377113943%_
                                   _%$%hd1376813933%_
                                   _%$%hd1376513923%_)
                                  (_%__match2230822309%_
                                   _%$%e1376113909%_
                                   _%$%hd1376213913%_
                                   _%$%tl1376313916%_
                                   _%$%e1376413919%_
                                   _%$%hd1376513923%_
                                   _%$%tl1376613926%_
                                   _%$%e1376713929%_
                                   _%$%hd1376813933%_
                                   _%$%tl1376913936%_))))
                          (_%__match2230822309%_
                           _%$%e1376113909%_
                           _%$%hd1376213913%_
                           _%$%tl1376313916%_
                           _%$%e1376413919%_
                           _%$%hd1376513923%_
                           _%$%tl1376613926%_
                           _%$%e1376713929%_
                           _%$%hd1376813933%_
                           _%$%tl1376913936%_))))
                   (_%__match2224422245%_
                    (lambda (_%$%e1374114069%_
                             _%$%hd1374214073%_
                             _%$%tl1374314076%_
                             _%$%e1374414079%_
                             _%$%hd1374514083%_
                             _%$%tl1374614086%_
                             _%$%e1374714089%_
                             _%$%hd1374814093%_
                             _%$%tl1374914096%_
                             _%$%e1375014099%_
                             _%$%hd1375114103%_
                             _%$%tl1375214106%_)
                      (if (gx#stx-pair? _%$%tl1375214106%_)
                          (let ((_%$%e1375314109%_
                                 (gx#syntax-e _%$%tl1375214106%_)))
                            (let ((_%$%tl1375514116%_
                                   (##cdr _%$%e1375314109%_))
                                  (_%$%hd1375414113%_
                                   (##car _%$%e1375314109%_)))
                              (if (gx#stx-null? _%$%tl1375514116%_)
                                  (_%__kont2216622167%_
                                   _%$%hd1375414113%_
                                   _%$%hd1375114103%_
                                   _%$%hd1374814093%_
                                   _%$%hd1374514083%_)
                                  (_%__match2228222283%_
                                   _%$%e1374114069%_
                                   _%$%hd1374214073%_
                                   _%$%tl1374314076%_
                                   _%$%e1374414079%_
                                   _%$%hd1374514083%_
                                   _%$%tl1374614086%_
                                   _%$%e1374714089%_
                                   _%$%hd1374814093%_
                                   _%$%tl1374914096%_
                                   _%$%e1375014099%_
                                   _%$%hd1375114103%_
                                   _%$%tl1375214106%_
                                   _%$%e1375314109%_
                                   _%$%hd1375414113%_
                                   _%$%tl1375514116%_))))
                          (_%__match2230822309%_
                           _%$%e1374114069%_
                           _%$%hd1374214073%_
                           _%$%tl1374314076%_
                           _%$%e1374414079%_
                           _%$%hd1374514083%_
                           _%$%tl1374614086%_
                           _%$%e1374714089%_
                           _%$%hd1374814093%_
                           _%$%tl1374914096%_))))
                   (_%__match2221222213%_
                    (lambda (_%$%e1372514182%_
                             _%$%hd1372614186%_
                             _%$%tl1372714189%_
                             _%$%e1372814192%_
                             _%$%hd1372914196%_
                             _%$%tl1373014199%_
                             _%$%e1373114202%_
                             _%$%hd1373214206%_
                             _%$%tl1373314209%_)
                      (if (gx#stx-pair? _%$%tl1373314209%_)
                          (let ((_%$%e1373414212%_
                                 (gx#syntax-e _%$%tl1373314209%_)))
                            (let ((_%$%tl1373614219%_
                                   (##cdr _%$%e1373414212%_))
                                  (_%$%hd1373514216%_
                                   (##car _%$%e1373414212%_)))
                              (if (gx#stx-null? _%$%tl1373614219%_)
                                  (_%__kont2216422165%_
                                   _%$%hd1373514216%_
                                   _%$%hd1373214206%_
                                   _%$%hd1372914196%_)
                                  (_%__match2224422245%_
                                   _%$%e1372514182%_
                                   _%$%hd1372614186%_
                                   _%$%tl1372714189%_
                                   _%$%e1372814192%_
                                   _%$%hd1372914196%_
                                   _%$%tl1373014199%_
                                   _%$%e1373114202%_
                                   _%$%hd1373214206%_
                                   _%$%tl1373314209%_
                                   _%$%e1373414212%_
                                   _%$%hd1373514216%_
                                   _%$%tl1373614219%_))))
                          (_%__match2230822309%_
                           _%$%e1372514182%_
                           _%$%hd1372614186%_
                           _%$%tl1372714189%_
                           _%$%e1372814192%_
                           _%$%hd1372914196%_
                           _%$%tl1373014199%_
                           _%$%e1373114202%_
                           _%$%hd1373214206%_
                           _%$%tl1373314209%_)))))
              (if (gx#stx-pair? _%__stx2215922161%_)
                  (let ((_%$%e1371314250%_ (gx#syntax-e _%__stx2215922161%_)))
                    (let ((_%$%tl1371514257%_ (##cdr _%$%e1371314250%_))
                          (_%$%hd1371414254%_ (##car _%$%e1371314250%_)))
                      (if (gx#stx-pair? _%$%tl1371514257%_)
                          (let ((_%$%e1371614260%_
                                 (gx#syntax-e _%$%tl1371514257%_)))
                            (let ((_%$%tl1371814267%_
                                   (##cdr _%$%e1371614260%_))
                                  (_%$%hd1371714264%_
                                   (##car _%$%e1371614260%_)))
                              (if (gx#stx-pair? _%$%tl1371814267%_)
                                  (let ((_%$%e1371914270%_
                                         (gx#syntax-e _%$%tl1371814267%_)))
                                    (let ((_%$%tl1372114277%_
                                           (##cdr _%$%e1371914270%_))
                                          (_%$%hd1372014274%_
                                           (##car _%$%e1371914270%_)))
                                      (if (gx#stx-null? _%$%tl1372114277%_)
                                          (_%__kont2216222163%_
                                           _%$%hd1372014274%_
                                           _%$%hd1371714264%_)
                                          (_%__match2221222213%_
                                           _%$%e1371314250%_
                                           _%$%hd1371414254%_
                                           _%$%tl1371514257%_
                                           _%$%e1371614260%_
                                           _%$%hd1371714264%_
                                           _%$%tl1371814267%_
                                           _%$%e1371914270%_
                                           _%$%hd1372014274%_
                                           _%$%tl1372114277%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1370913805%_)))))
                          (let () (declare (not safe)) (_%$%g1370913805%_)))))
                  (let () (declare (not safe)) (_%$%g1370913805%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~case-dispatch-bsearch|
      (lambda (_%stx14302%_)
        (letrec ((_%split14305%_
                  (lambda (_%lst14660%_ _%mid14662%_)
                    (let _%lp14664%_ ((_%i14667%_ '0)
                                      (_%rest14669%_ _%lst14660%_)
                                      (_%left14670%_ '()))
                      (if (fx< _%i14667%_ _%mid14662%_)
                          (let ((__tmp24028 (fx1+ _%i14667%_))
                                (__tmp24027 (cdr _%rest14669%_))
                                (__tmp24026
                                 (cons (car _%rest14669%_) _%left14670%_)))
                            (declare (not safe))
                            (_%lp14664%_ __tmp24028 __tmp24027 __tmp24026))
                          (values (reverse _%left14670%_) _%rest14669%_))))))
          (let* ((_%$%g1430814336%_
                  (lambda (_%$%g1430914332%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1430914332%_)))
                 (_%$%g1430714656%_
                  (lambda (_%$%g1430914340%_)
                    (if (gx#stx-pair? _%$%g1430914340%_)
                        (let ((_%$%e1431314343%_
                               (gx#syntax-e _%$%g1430914340%_)))
                          (let ((_%$%hd1431414347%_ (##car _%$%e1431314343%_))
                                (_%$%tl1431514350%_ (##cdr _%$%e1431314343%_)))
                            (if (gx#stx-pair? _%$%tl1431514350%_)
                                (let ((_%$%e1431614353%_
                                       (gx#syntax-e _%$%tl1431514350%_)))
                                  (let ((_%$%hd1431714357%_
                                         (##car _%$%e1431614353%_))
                                        (_%$%tl1431814360%_
                                         (##cdr _%$%e1431614353%_)))
                                    (if (gx#stx-pair? _%$%tl1431814360%_)
                                        (let ((_%$%e1431914363%_
                                               (gx#syntax-e
                                                _%$%tl1431814360%_)))
                                          (let ((_%$%hd1432014367%_
                                                 (##car _%$%e1431914363%_))
                                                (_%$%tl1432114370%_
                                                 (##cdr _%$%e1431914363%_)))
                                            (if (gx#stx-pair/null?
                                                 _%$%tl1432114370%_)
                                                (let ((_g24029_
                                                       (gx#syntax-split-splice
                                                        _%$%tl1432114370%_
                                                        '0)))
                                                  (begin
                                                    (let ((_g24030_
                                                           (if (##values?
                                                                _g24029_)
                                                               (##values-length
                                                                _g24029_)
                                                               1)))
                                                      (if (not (##fx= _g24030_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              2))
                  (error "Context expects 2 values" _g24030_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ((_%$%target1432214373%_
                                                           (##values-ref
                                                            _g24029_
                                                            0))
                                                          (_%$%tl1432414376%_
                                                           (##values-ref
                                                            _g24029_
                                                            1)))
                                                      (if (gx#stx-null?
                                                           _%$%tl1432414376%_)
                                                          (letrec ((_%$%loop1432514379%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%hd1432314383%_ _%$%K1432914386%_)
                              (if (gx#stx-pair? _%$%hd1432314383%_)
                                  (let ((_%$%e1432614388%_
                                         (gx#syntax-e _%$%hd1432314383%_)))
                                    (let ((_%$%lp-hd1432714392%_
                                           (##car _%$%e1432614388%_))
                                          (_%$%lp-tl1432814395%_
                                           (##cdr _%$%e1432614388%_)))
                                      (let ((__tmp24031
                                             (cons _%$%lp-hd1432714392%_
                                                   _%$%K1432914386%_)))
                                        (declare (not safe))
                                        (_%$%loop1432514379%_
                                         _%$%lp-tl1432814395%_
                                         __tmp24031))))
                                  (let* ((_%$%K1433014398%_
                                          (reverse _%$%K1432914386%_))
                                         (_%len14434%_
                                          (length (foldr (lambda (_%$%g1442514428%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g1442614431%_)
                   (cons _%$%g1442514428%_ _%$%g1442614431%_))
                 '()
                 _%$%K1433014398%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (_%mid14437%_
                                          (##fxquotient _%len14434%_ '2))
                                         (_g24032_
                                          (let ((__tmp24034
                                                 (foldr (lambda (_%$%g1443914442%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1444014445%_)
                  (cons _%$%g1443914442%_ _%$%g1444014445%_))
                '()
                _%$%K1433014398%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (declare (not safe))
                                            (_%split14305%_
                                             __tmp24034
                                             _%mid14437%_))))
                                    (begin
                                      (let ((_g24033_
                                             (if (##values? _g24032_)
                                                 (##values-length _g24032_)
                                                 1)))
                                        (if (not (##fx= _g24033_ 2))
                                            (error "Context expects 2 values"
                                                   _g24033_)))
                                      (let ((_%left14448%_
                                             (##values-ref _g24032_ 0))
                                            (_%right14450%_
                                             (##values-ref _g24032_ 1)))
                                        (let* ((_%$%g1445414495%_
                                                (lambda (_%$%g1445514491%_)
                                                  (gx#raise-syntax-error
                                                   '#f
                                                   '"Bad syntax; invalid match target"
                                                   _%$%g1445514491%_)))
                                               (_%$%g1445314652%_
                                                (lambda (_%$%g1445514499%_)
                                                  (if (gx#stx-pair?
                                                       _%$%g1445514499%_)
                                                      (let ((_%$%e1446014502%_
                                                             (gx#syntax-e
                                                              _%$%g1445514499%_)))
                                                        (let ((_%$%hd1446114506%_
                                                               (##car _%$%e1446014502%_))
                                                              (_%$%tl1446214509%_
                                                               (##cdr _%$%e1446014502%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl1446214509%_)
                                                              (let ((_%$%e1446314512%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl1446214509%_)))
                        (let ((_%$%hd1446414516%_ (##car _%$%e1446314512%_))
                              (_%$%tl1446514519%_ (##cdr _%$%e1446314512%_)))
                          (if (gx#stx-pair/null? _%$%hd1446414516%_)
                              (let ((_g24035_
                                     (gx#syntax-split-splice
                                      _%$%hd1446414516%_
                                      '0)))
                                (begin
                                  (let ((_g24036_
                                         (if (##values? _g24035_)
                                             (##values-length _g24035_)
                                             1)))
                                    (if (not (##fx= _g24036_ 2))
                                        (error "Context expects 2 values"
                                               _g24036_)))
                                  (let ((_%$%target1446614522%_
                                         (##values-ref _g24035_ 0))
                                        (_%$%tl1446814525%_
                                         (##values-ref _g24035_ 1)))
                                    (if (gx#stx-null? _%$%tl1446814525%_)
                                        (letrec ((_%$%loop1446914528%_
                                                  (lambda (_%$%hd1446714532%_
                                                           _%$%K-left1447314535%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1446714532%_)
                                                        (let ((_%$%e1447014537%_
                                                               (gx#syntax-e
                                                                _%$%hd1446714532%_)))
                                                          (let ((_%$%lp-hd1447114541%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1447014537%_))
                        (_%$%lp-tl1447214544%_ (##cdr _%$%e1447014537%_)))
                    (let ((__tmp24037
                           (cons _%$%lp-hd1447114541%_
                                 _%$%K-left1447314535%_)))
                      (declare (not safe))
                      (_%$%loop1446914528%_
                       _%$%lp-tl1447214544%_
                       __tmp24037))))
                (let ((_%$%K-left1447414547%_
                       (reverse _%$%K-left1447314535%_)))
                  (if (gx#stx-pair? _%$%tl1446514519%_)
                      (let ((_%$%e1447514550%_
                             (gx#syntax-e _%$%tl1446514519%_)))
                        (let ((_%$%hd1447614554%_ (##car _%$%e1447514550%_))
                              (_%$%tl1447714557%_ (##cdr _%$%e1447514550%_)))
                          (if (gx#stx-pair/null? _%$%hd1447614554%_)
                              (let ((_g24038_
                                     (gx#syntax-split-splice
                                      _%$%hd1447614554%_
                                      '0)))
                                (begin
                                  (let ((_g24039_
                                         (if (##values? _g24038_)
                                             (##values-length _g24038_)
                                             1)))
                                    (if (not (##fx= _g24039_ 2))
                                        (error "Context expects 2 values"
                                               _g24039_)))
                                  (let ((_%$%target1447814560%_
                                         (##values-ref _g24038_ 0))
                                        (_%$%tl1448014563%_
                                         (##values-ref _g24038_ 1)))
                                    (if (gx#stx-null? _%$%tl1448014563%_)
                                        (letrec ((_%$%loop1448114566%_
                                                  (lambda (_%$%hd1447914570%_
                                                           _%$%K-right1448514573%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd1447914570%_)
                                                        (let ((_%$%e1448214575%_
                                                               (gx#syntax-e
                                                                _%$%hd1447914570%_)))
                                                          (let ((_%$%lp-hd1448314579%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e1448214575%_))
                        (_%$%lp-tl1448414582%_ (##cdr _%$%e1448214575%_)))
                    (let ((__tmp24040
                           (cons _%$%lp-hd1448314579%_
                                 _%$%K-right1448514573%_)))
                      (declare (not safe))
                      (_%$%loop1448114566%_
                       _%$%lp-tl1448414582%_
                       __tmp24040))))
                (let ((_%$%K-right1448614585%_
                       (reverse _%$%K-right1448514573%_)))
                  (if (gx#stx-pair? _%$%tl1447714557%_)
                      (let ((_%$%e1448714588%_
                             (gx#syntax-e _%$%tl1447714557%_)))
                        (let ((_%$%hd1448814592%_ (##car _%$%e1448714588%_))
                              (_%$%tl1448914595%_ (##cdr _%$%e1448714588%_)))
                          (if (gx#stx-null? _%$%tl1448914595%_)
                              (cons (gx#datum->syntax '#f 'if)
                                    (cons (cons (gx#datum->syntax '#f '##fx<)
                                                (cons _%$%hd1432014367%_
                                                      (cons _%$%hd1448814592%_
                                                            '())))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '~case-dispatch*)
                                                      (cons _%$%hd1431714357%_
                                                            (cons _%$%hd1432014367%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (foldr (lambda (_%$%g1463514640%_ _%$%g1463614643%_)
                                   (cons _%$%g1463514640%_ _%$%g1463614643%_))
                                 '()
                                 _%$%K-left1447414547%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '~case-dispatch*)
                                                            (cons _%$%hd1448814592%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%hd1432014367%_
                                (foldr (lambda (_%$%g1463714646%_
                                                _%$%g1463814649%_)
                                         (cons _%$%g1463714646%_
                                               _%$%g1463814649%_))
                                       '()
                                       _%$%K-right1448614585%_))))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%g1445414495%_ _%$%g1445514499%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1445414495%_ _%$%g1445514499%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1448114566%_
                                             _%$%target1447814560%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1445414495%_
                                           _%$%g1445514499%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1445414495%_ _%$%g1445514499%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1445414495%_ _%$%g1445514499%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop1446914528%_
                                             _%$%target1446614522%_
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1445414495%_
                                           _%$%g1445514499%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1445414495%_ _%$%g1445514499%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1445414495%_ _%$%g1445514499%_)))))
              (let ()
                (declare (not safe))
                (_%$%g1445414495%_ _%$%g1445514499%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp24041
                                                (list _%mid14437%_
                                                      _%left14448%_
                                                      _%right14450%_
                                                      (fx+ _%mid14437%_
                                                           (gx#stx-e
                                                            _%$%hd1431714357%_)))))
                                          (declare (not safe))
                                          (_%$%g1445314652%_
                                           __tmp24041)))))))))
                    (let ()
                      (declare (not safe))
                      (_%$%loop1432514379%_ _%$%target1432214373%_ '())))
                  (let ()
                    (declare (not safe))
                    (_%$%g1430814336%_ _%$%g1430914340%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g1430814336%_
                                                   _%$%g1430914340%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g1430814336%_
                                           _%$%g1430914340%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1430814336%_ _%$%g1430914340%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1430814336%_ _%$%g1430914340%_))))))
            (declare (not safe))
            (_%$%g1430714656%_ _%stx14302%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#begin0|
      (lambda (_%$stx14676%_)
        (let* ((_%__stx2231922321%_ _%$stx14676%_)
               (_%$%g1468114712%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2231922321%_))))
          (let ((_%__kont2232222323%_
                 (lambda (_%$%g1468314822%_) _%$%g1468314822%_))
                (_%__kont2232422325%_
                 (lambda (_%$%g1469014767%_ _%$%g1469114769%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons (gx#datum->syntax '#f '$r)
                                     (cons _%$%g1469114769%_ '()))
                               (cons (cons (gx#datum->syntax '#f '%#expression)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'begin)
                                                       (foldr (lambda (_%$%g1478614789%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1478714792%_)
                        (cons _%$%g1478614789%_ _%$%g1478714792%_))
                      '()
                      _%$%g1469014767%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))
                                     (cons (gx#datum->syntax '#f '$r)
                                           '())))))))
            (let* ((_%__match2236222363%_
                    (lambda (_%$%e1469214719%_
                             _%$%hd1469314723%_
                             _%$%tl1469414726%_
                             _%$%e1469514729%_
                             _%$%hd1469614733%_
                             _%$%tl1469714736%_
                             _%__splice2232622327%_
                             _%$%target1469814739%_
                             _%$%tl1470014742%_)
                      (letrec ((_%$%loop1470114745%_
                                (lambda (_%$%hd1469914749%_
                                         _%$%rest1470514752%_)
                                  (if (gx#stx-pair? _%$%hd1469914749%_)
                                      (let ((_%$%e1470214754%_
                                             (gx#syntax-e _%$%hd1469914749%_)))
                                        (let ((_%$%lp-tl1470414761%_
                                               (##cdr _%$%e1470214754%_))
                                              (_%$%lp-hd1470314758%_
                                               (##car _%$%e1470214754%_)))
                                          (let ((__tmp24042
                                                 (cons _%$%lp-hd1470314758%_
                                                       _%$%rest1470514752%_)))
                                            (declare (not safe))
                                            (_%$%loop1470114745%_
                                             _%$%lp-tl1470414761%_
                                             __tmp24042))))
                                      (let ((_%$%rest1470614764%_
                                             (reverse _%$%rest1470514752%_)))
                                        (_%__kont2232422325%_
                                         _%$%rest1470614764%_
                                         _%$%hd1469614733%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1470114745%_ _%$%target1469814739%_ '())))))
                   (_%__match2235422355%_
                    (lambda (_%$%e1469214719%_
                             _%$%hd1469314723%_
                             _%$%tl1469414726%_
                             _%$%e1469514729%_
                             _%$%hd1469614733%_
                             _%$%tl1469714736%_)
                      (if (gx#stx-pair/null? _%$%tl1469714736%_)
                          (let ((_%__splice2232622327%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1469714736%_
                                  '0)))
                            (let ((_%$%tl1470014742%_
                                   (##vector-ref _%__splice2232622327%_ '1))
                                  (_%$%target1469814739%_
                                   (##vector-ref _%__splice2232622327%_ '0)))
                              (if (gx#stx-null? _%$%tl1470014742%_)
                                  (_%__match2236222363%_
                                   _%$%e1469214719%_
                                   _%$%hd1469314723%_
                                   _%$%tl1469414726%_
                                   _%$%e1469514729%_
                                   _%$%hd1469614733%_
                                   _%$%tl1469714736%_
                                   _%__splice2232622327%_
                                   _%$%target1469814739%_
                                   _%$%tl1470014742%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1468114712%_)))))
                          (let () (declare (not safe)) (_%$%g1468114712%_))))))
              (if (gx#stx-pair? _%__stx2231922321%_)
                  (let ((_%$%e1468414802%_ (gx#syntax-e _%__stx2231922321%_)))
                    (let ((_%$%tl1468614809%_ (##cdr _%$%e1468414802%_))
                          (_%$%hd1468514806%_ (##car _%$%e1468414802%_)))
                      (if (gx#stx-pair? _%$%tl1468614809%_)
                          (let ((_%$%e1468714812%_
                                 (gx#syntax-e _%$%tl1468614809%_)))
                            (let ((_%$%tl1468914819%_
                                   (##cdr _%$%e1468714812%_))
                                  (_%$%hd1468814816%_
                                   (##car _%$%e1468714812%_)))
                              (if (gx#stx-null? _%$%tl1468914819%_)
                                  (_%__kont2232222323%_ _%$%hd1468814816%_)
                                  (_%__match2235422355%_
                                   _%$%e1468414802%_
                                   _%$%hd1468514806%_
                                   _%$%tl1468614809%_
                                   _%$%e1468714812%_
                                   _%$%hd1468814816%_
                                   _%$%tl1468914819%_))))
                          (let () (declare (not safe)) (_%$%g1468114712%_)))))
                  (let () (declare (not safe)) (_%$%g1468114712%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#rec|
      (lambda (_%$stx14840%_)
        (let* ((_%__stx2236522367%_ _%$stx14840%_)
               (_%$%g1484614899%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2236522367%_))))
          (let ((_%__kont2236822369%_
                 (lambda (_%$%g1484815099%_ _%$%g1484915101%_)
                   (cons (gx#datum->syntax '#f 'letrec)
                         (cons (cons (cons _%$%g1484915101%_
                                           (cons _%$%g1484815099%_ '()))
                                     '())
                               (cons _%$%g1484915101%_ '())))))
                (_%__kont2237022371%_
                 (lambda (_%$%g1485915043%_ _%$%g1486015045%_)
                   (cons (gx#datum->syntax '#f 'letrec-values)
                         (cons (cons (cons _%$%g1486015045%_
                                           (cons _%$%g1485915043%_ '()))
                                     '())
                               (cons (cons (gx#datum->syntax '#f 'values)
                                           _%$%g1486015045%_)
                                     '())))))
                (_%__kont2237222373%_
                 (lambda (_%$%g1487314964%_
                          _%$%g1487414966%_
                          _%$%g1487514967%_)
                   (cons (gx#datum->syntax '#f 'letrec)
                         (cons (cons (cons _%$%g1487514967%_
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'lambda)
                                                       (cons _%$%g1487414966%_
                                                             (foldr (lambda (_%$%g1498714990%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     _%$%g1498814993%_)
                              (cons _%$%g1498714990%_ _%$%g1498814993%_))
                            '()
                            _%$%g1487314964%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))
                                     '())
                               (cons _%$%g1487514967%_ '()))))))
            (let* ((_%__match2245222453%_
                    (lambda (_%$%e1487614906%_
                             _%$%hd1487714910%_
                             _%$%tl1487814913%_
                             _%$%e1487914916%_
                             _%$%hd1488014920%_
                             _%$%tl1488114923%_
                             _%$%e1488214926%_
                             _%$%hd1488314930%_
                             _%$%tl1488414933%_
                             _%__splice2237422375%_
                             _%$%target1488514936%_
                             _%$%tl1488714939%_)
                      (letrec ((_%$%loop1488814942%_
                                (lambda (_%$%hd1488614946%_
                                         _%$%body1489214949%_)
                                  (if (gx#stx-pair? _%$%hd1488614946%_)
                                      (let ((_%$%e1488914951%_
                                             (gx#syntax-e _%$%hd1488614946%_)))
                                        (let ((_%$%lp-tl1489114958%_
                                               (##cdr _%$%e1488914951%_))
                                              (_%$%lp-hd1489014955%_
                                               (##car _%$%e1488914951%_)))
                                          (let ((__tmp24043
                                                 (cons _%$%lp-hd1489014955%_
                                                       _%$%body1489214949%_)))
                                            (declare (not safe))
                                            (_%$%loop1488814942%_
                                             _%$%lp-tl1489114958%_
                                             __tmp24043))))
                                      (let ((_%$%body1489314961%_
                                             (reverse _%$%body1489214949%_)))
                                        (let ((_%$%g1487314964%_
                                               _%$%body1489314961%_)
                                              (_%$%g1487414966%_
                                               _%$%tl1488414933%_)
                                              (_%$%g1487514967%_
                                               _%$%hd1488314930%_))
                                          (if (gx#identifier?
                                               _%$%g1487514967%_)
                                              (_%__kont2237222373%_
                                               _%$%g1487314964%_
                                               _%$%g1487414966%_
                                               _%$%g1487514967%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1484614899%_)))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1488814942%_ _%$%target1488514936%_ '())))))
                   (_%__match2244422445%_
                    (lambda (_%$%e1487614906%_
                             _%$%hd1487714910%_
                             _%$%tl1487814913%_
                             _%$%e1487914916%_
                             _%$%hd1488014920%_
                             _%$%tl1488114923%_
                             _%$%e1488214926%_
                             _%$%hd1488314930%_
                             _%$%tl1488414933%_)
                      (if (gx#stx-pair/null? _%$%tl1488114923%_)
                          (let ((_%__splice2237422375%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1488114923%_
                                  '0)))
                            (let ((_%$%tl1488714939%_
                                   (##vector-ref _%__splice2237422375%_ '1))
                                  (_%$%target1488514936%_
                                   (##vector-ref _%__splice2237422375%_ '0)))
                              (if (gx#stx-null? _%$%tl1488714939%_)
                                  (_%__match2245222453%_
                                   _%$%e1487614906%_
                                   _%$%hd1487714910%_
                                   _%$%tl1487814913%_
                                   _%$%e1487914916%_
                                   _%$%hd1488014920%_
                                   _%$%tl1488114923%_
                                   _%$%e1488214926%_
                                   _%$%hd1488314930%_
                                   _%$%tl1488414933%_
                                   _%__splice2237422375%_
                                   _%$%target1488514936%_
                                   _%$%tl1488714939%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1484614899%_)))))
                          (let () (declare (not safe)) (_%$%g1484614899%_)))))
                   (_%__match2242622427%_
                    (lambda (_%$%e1486115003%_
                             _%$%hd1486215007%_
                             _%$%tl1486315010%_
                             _%$%e1486415013%_
                             _%$%hd1486515017%_
                             _%$%tl1486615020%_
                             _%$%e1486715023%_
                             _%$%hd1486815027%_
                             _%$%tl1486915030%_
                             _%$%e1487015033%_
                             _%$%hd1487115037%_
                             _%$%tl1487215040%_)
                      (let ((_%$%g1485915043%_ _%$%hd1487115037%_)
                            (_%$%g1486015045%_ _%$%tl1486915030%_))
                        (if (gx#identifier-list? _%$%g1486015045%_)
                            (_%__kont2237022371%_
                             _%$%g1485915043%_
                             _%$%g1486015045%_)
                            (_%__match2244422445%_
                             _%$%e1486115003%_
                             _%$%hd1486215007%_
                             _%$%tl1486315010%_
                             _%$%e1486415013%_
                             _%$%hd1486515017%_
                             _%$%tl1486615020%_
                             _%$%e1486715023%_
                             _%$%hd1486815027%_
                             _%$%tl1486915030%_)))))
                   (_%__match2240822409%_
                    (lambda (_%$%e1486115003%_
                             _%$%hd1486215007%_
                             _%$%tl1486315010%_
                             _%$%e1486415013%_
                             _%$%hd1486515017%_
                             _%$%tl1486615020%_)
                      (if (gx#stx-pair? _%$%hd1486515017%_)
                          (let ((_%$%e1486715023%_
                                 (gx#syntax-e _%$%hd1486515017%_)))
                            (let ((_%$%tl1486915030%_
                                   (##cdr _%$%e1486715023%_))
                                  (_%$%hd1486815027%_
                                   (##car _%$%e1486715023%_)))
                              (if (gx#identifier? _%$%hd1486815027%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24044_|
                                       _%$%hd1486815027%_)
                                      (if (gx#stx-pair? _%$%tl1486615020%_)
                                          (let ((_%$%e1487015033%_
                                                 (gx#syntax-e
                                                  _%$%tl1486615020%_)))
                                            (let ((_%$%tl1487215040%_
                                                   (##cdr _%$%e1487015033%_))
                                                  (_%$%hd1487115037%_
                                                   (##car _%$%e1487015033%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1487215040%_)
                                                  (_%__match2242622427%_
                                                   _%$%e1486115003%_
                                                   _%$%hd1486215007%_
                                                   _%$%tl1486315010%_
                                                   _%$%e1486415013%_
                                                   _%$%hd1486515017%_
                                                   _%$%tl1486615020%_
                                                   _%$%e1486715023%_
                                                   _%$%hd1486815027%_
                                                   _%$%tl1486915030%_
                                                   _%$%e1487015033%_
                                                   _%$%hd1487115037%_
                                                   _%$%tl1487215040%_)
                                                  (_%__match2244422445%_
                                                   _%$%e1486115003%_
                                                   _%$%hd1486215007%_
                                                   _%$%tl1486315010%_
                                                   _%$%e1486415013%_
                                                   _%$%hd1486515017%_
                                                   _%$%tl1486615020%_
                                                   _%$%e1486715023%_
                                                   _%$%hd1486815027%_
                                                   _%$%tl1486915030%_))))
                                          (_%__match2244422445%_
                                           _%$%e1486115003%_
                                           _%$%hd1486215007%_
                                           _%$%tl1486315010%_
                                           _%$%e1486415013%_
                                           _%$%hd1486515017%_
                                           _%$%tl1486615020%_
                                           _%$%e1486715023%_
                                           _%$%hd1486815027%_
                                           _%$%tl1486915030%_))
                                      (_%__match2244422445%_
                                       _%$%e1486115003%_
                                       _%$%hd1486215007%_
                                       _%$%tl1486315010%_
                                       _%$%e1486415013%_
                                       _%$%hd1486515017%_
                                       _%$%tl1486615020%_
                                       _%$%e1486715023%_
                                       _%$%hd1486815027%_
                                       _%$%tl1486915030%_))
                                  (_%__match2244422445%_
                                   _%$%e1486115003%_
                                   _%$%hd1486215007%_
                                   _%$%tl1486315010%_
                                   _%$%e1486415013%_
                                   _%$%hd1486515017%_
                                   _%$%tl1486615020%_
                                   _%$%e1486715023%_
                                   _%$%hd1486815027%_
                                   _%$%tl1486915030%_))))
                          (let () (declare (not safe)) (_%$%g1484614899%_)))))
                   (_%__match2239622397%_
                    (lambda (_%$%e1485015069%_
                             _%$%hd1485115073%_
                             _%$%tl1485215076%_
                             _%$%e1485315079%_
                             _%$%hd1485415083%_
                             _%$%tl1485515086%_
                             _%$%e1485615089%_
                             _%$%hd1485715093%_
                             _%$%tl1485815096%_)
                      (let ((_%$%g1484815099%_ _%$%hd1485715093%_)
                            (_%$%g1484915101%_ _%$%hd1485415083%_))
                        (if (gx#identifier? _%$%g1484915101%_)
                            (_%__kont2236822369%_
                             _%$%g1484815099%_
                             _%$%g1484915101%_)
                            (_%__match2240822409%_
                             _%$%e1485015069%_
                             _%$%hd1485115073%_
                             _%$%tl1485215076%_
                             _%$%e1485315079%_
                             _%$%hd1485415083%_
                             _%$%tl1485515086%_))))))
              (if (gx#stx-pair? _%__stx2236522367%_)
                  (let ((_%$%e1485015069%_ (gx#syntax-e _%__stx2236522367%_)))
                    (let ((_%$%tl1485215076%_ (##cdr _%$%e1485015069%_))
                          (_%$%hd1485115073%_ (##car _%$%e1485015069%_)))
                      (if (gx#stx-pair? _%$%tl1485215076%_)
                          (let ((_%$%e1485315079%_
                                 (gx#syntax-e _%$%tl1485215076%_)))
                            (let ((_%$%tl1485515086%_
                                   (##cdr _%$%e1485315079%_))
                                  (_%$%hd1485415083%_
                                   (##car _%$%e1485315079%_)))
                              (if (gx#stx-pair? _%$%tl1485515086%_)
                                  (let ((_%$%e1485615089%_
                                         (gx#syntax-e _%$%tl1485515086%_)))
                                    (let ((_%$%tl1485815096%_
                                           (##cdr _%$%e1485615089%_))
                                          (_%$%hd1485715093%_
                                           (##car _%$%e1485615089%_)))
                                      (if (gx#stx-null? _%$%tl1485815096%_)
                                          (_%__match2239622397%_
                                           _%$%e1485015069%_
                                           _%$%hd1485115073%_
                                           _%$%tl1485215076%_
                                           _%$%e1485315079%_
                                           _%$%hd1485415083%_
                                           _%$%tl1485515086%_
                                           _%$%e1485615089%_
                                           _%$%hd1485715093%_
                                           _%$%tl1485815096%_)
                                          (_%__match2240822409%_
                                           _%$%e1485015069%_
                                           _%$%hd1485115073%_
                                           _%$%tl1485215076%_
                                           _%$%e1485315079%_
                                           _%$%hd1485415083%_
                                           _%$%tl1485515086%_))))
                                  (_%__match2240822409%_
                                   _%$%e1485015069%_
                                   _%$%hd1485115073%_
                                   _%$%tl1485215076%_
                                   _%$%e1485315079%_
                                   _%$%hd1485415083%_
                                   _%$%tl1485515086%_))))
                          (let () (declare (not safe)) (_%$%g1484614899%_)))))
                  (let () (declare (not safe)) (_%$%g1484614899%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#alet|
      (lambda (_%$stx15121%_)
        (let* ((_%$%g1512515136%_
                (lambda (_%$%g1512615132%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1512615132%_)))
               (_%$%g1512415165%_
                (lambda (_%$%g1512615140%_)
                  (if (gx#stx-pair? _%$%g1512615140%_)
                      (let ((_%$%e1512815143%_
                             (gx#syntax-e _%$%g1512615140%_)))
                        (let ((_%$%hd1512915147%_ (##car _%$%e1512815143%_))
                              (_%$%tl1513015150%_ (##cdr _%$%e1512815143%_)))
                          (cons (gx#datum->syntax '#f '~alet)
                                (cons (gx#datum->syntax '#f 'let)
                                      _%$%tl1513015150%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1512515136%_ _%$%g1512615140%_))))))
          (declare (not safe))
          (_%$%g1512415165%_ _%$stx15121%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~alet|
      (lambda (_%stx15169%_)
        (letrec ((_%let-bind?15172%_
                  (lambda (_%x15993%_)
                    (let* ((_%__stx2245522457%_ _%x15993%_)
                           (_%$%g1599816017%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2245522457%_))))
                      (let ((_%__kont2245822459%_
                             (lambda (_%$%g1600016085%_ _%$%g1600116087%_)
                               (let ()
                                 (declare (not safe))
                                 (_%let-head?15175%_ _%$%g1600116087%_))))
                            (_%__kont2246022461%_
                             (lambda (_%$%g1600816045%_) '#t))
                            (_%__kont2246222463%_ (lambda () '#f)))
                        (let ((_%__match2248422485%_
                               (lambda (_%$%e1600916035%_
                                        _%$%hd1601016039%_
                                        _%$%tl1601116042%_)
                                 (if (gx#stx-null? _%$%tl1601116042%_)
                                     (_%__kont2246022461%_ _%$%hd1601016039%_)
                                     (_%__kont2246222463%_)))))
                          (if (gx#stx-pair? _%__stx2245522457%_)
                              (let ((_%$%e1600216065%_
                                     (gx#syntax-e _%__stx2245522457%_)))
                                (let ((_%$%tl1600416072%_
                                       (##cdr _%$%e1600216065%_))
                                      (_%$%hd1600316069%_
                                       (##car _%$%e1600216065%_)))
                                  (if (gx#stx-pair? _%$%tl1600416072%_)
                                      (let ((_%$%e1600516075%_
                                             (gx#syntax-e _%$%tl1600416072%_)))
                                        (let ((_%$%tl1600716082%_
                                               (##cdr _%$%e1600516075%_))
                                              (_%$%hd1600616079%_
                                               (##car _%$%e1600516075%_)))
                                          (if (gx#stx-null? _%$%tl1600716082%_)
                                              (_%__kont2245822459%_
                                               _%$%hd1600616079%_
                                               _%$%hd1600316069%_)
                                              (_%__kont2246222463%_))))
                                      (_%__match2248422485%_
                                       _%$%e1600216065%_
                                       _%$%hd1600316069%_
                                       _%$%tl1600416072%_))))
                              (_%__kont2246222463%_)))))))
                 (_%let-bind15174%_
                  (lambda (_%x15895%_)
                    (let* ((_%__stx2248922491%_ _%x15895%_)
                           (_%$%g1589915918%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2248922491%_))))
                      (let ((_%__kont2249222493%_
                             (lambda (_%$%g1590115974%_ _%$%g1590215976%_)
                               _%x15895%_))
                            (_%__kont2249422495%_
                             (lambda (_%$%g1590915935%_)
                               (cons (gx#datum->syntax '#f '_)
                                     (cons _%$%g1590915935%_ '())))))
                        (let ((_%__match2251622517%_
                               (lambda (_%$%e1591015925%_
                                        _%$%hd1591115929%_
                                        _%$%tl1591215932%_)
                                 (if (gx#stx-null? _%$%tl1591215932%_)
                                     (_%__kont2249422495%_ _%$%hd1591115929%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1589915918%_))))))
                          (if (gx#stx-pair? _%__stx2248922491%_)
                              (let ((_%$%e1590315954%_
                                     (gx#syntax-e _%__stx2248922491%_)))
                                (let ((_%$%tl1590515961%_
                                       (##cdr _%$%e1590315954%_))
                                      (_%$%hd1590415958%_
                                       (##car _%$%e1590315954%_)))
                                  (if (gx#stx-pair? _%$%tl1590515961%_)
                                      (let ((_%$%e1590615964%_
                                             (gx#syntax-e _%$%tl1590515961%_)))
                                        (let ((_%$%tl1590815971%_
                                               (##cdr _%$%e1590615964%_))
                                              (_%$%hd1590715968%_
                                               (##car _%$%e1590615964%_)))
                                          (if (gx#stx-null? _%$%tl1590815971%_)
                                              (_%__kont2249222493%_
                                               _%$%hd1590715968%_
                                               _%$%hd1590415958%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1589915918%_)))))
                                      (_%__match2251622517%_
                                       _%$%e1590315954%_
                                       _%$%hd1590415958%_
                                       _%$%tl1590515961%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%g1589915918%_))))))))
                 (_%let-head?15175%_
                  (lambda (_%x15835%_)
                    (let* ((_%__stx2252122523%_ _%x15835%_)
                           (_%$%g1583915850%_
                            (lambda ()
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx2252122523%_))))
                      (let ((_%__kont2252422525%_
                             (lambda (_%$%g1584115878%_)
                               (gx#stx-andmap
                                gx#identifier?
                                _%$%g1584115878%_)))
                            (_%__kont2252622527%_
                             (lambda () (gx#identifier? _%x15835%_))))
                        (if (gx#stx-pair? _%__stx2252122523%_)
                            (let ((_%$%e1584215868%_
                                   (gx#syntax-e _%__stx2252122523%_)))
                              (let ((_%$%tl1584415875%_
                                     (##cdr _%$%e1584215868%_))
                                    (_%$%hd1584315872%_
                                     (##car _%$%e1584215868%_)))
                                (if (gx#identifier? _%$%hd1584315872%_)
                                    (if (gx#free-identifier=?
                                         |gerbil/core/sugar~Sugar-2[1]#_g24045_|
                                         _%$%hd1584315872%_)
                                        (_%__kont2252422525%_
                                         _%$%tl1584415875%_)
                                        (_%__kont2252622527%_))
                                    (_%__kont2252622527%_))))
                            (_%__kont2252622527%_)))))))
          (let* ((_%__stx2254122543%_ _%stx15169%_)
                 (_%$%g1517915263%_
                  (lambda ()
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx2254122543%_))))
            (let ((_%__kont2254422545%_
                   (lambda (_%$%g1518115804%_
                            _%$%g1518215806%_
                            _%$%g1518315807%_
                            _%$%g1518415808%_
                            _%$%g1518515809%_)
                     (cons _%$%g1518515809%_
                           (cons _%$%g1518415808%_
                                 (cons (cons (cons _%$%g1518315807%_
                                                   (cons _%$%g1518215806%_
                                                         '()))
                                             '())
                                       _%$%g1518115804%_)))))
                  (_%__kont2254622547%_
                   (lambda (_%$%g1520115712%_
                            _%$%g1520215714%_
                            _%$%g1520315715%_)
                     (cons (gx#datum->syntax '#f 'and)
                           (cons _%$%g1520215714%_
                                 (cons (cons (gx#datum->syntax '#f 'let)
                                             (cons '()
                                                   (foldr (lambda (_%$%g1573815741%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g1573915744%_)
                    (cons _%$%g1573815741%_ _%$%g1573915744%_))
                  '()
                  _%$%g1520115712%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '())))))
                  (_%__kont2255022551%_
                   (lambda (_%$%g1522815356%_
                            _%$%g1522915358%_
                            _%$%g1523015359%_)
                     (let* ((_%$%g1539315419%_
                             (lambda (_%$%g1539415415%_)
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g1539415415%_)))
                            (_%$%g1539215615%_
                             (lambda (_%$%g1539415423%_)
                               (if (gx#stx-pair/null? _%$%g1539415423%_)
                                   (let ((_g24046_
                                          (gx#syntax-split-splice
                                           _%$%g1539415423%_
                                           '0)))
                                     (begin
                                       (let ((_g24047_
                                              (if (##values? _g24046_)
                                                  (##values-length _g24046_)
                                                  1)))
                                         (if (not (##fx= _g24047_ 2))
                                             (error "Context expects 2 values"
                                                    _g24047_)))
                                       (let ((_%$%target1539715426%_
                                              (##values-ref _g24046_ 0))
                                             (_%$%tl1539915429%_
                                              (##values-ref _g24046_ 1)))
                                         (if (gx#stx-null? _%$%tl1539915429%_)
                                             (letrec ((_%$%loop1540015432%_
                                                       (lambda (_%$%hd1539815436%_
                                                                _%$%e1540415439%_
                                                                _%$%hd1540515440%_)
                                                         (if (gx#stx-pair?
                                                              _%$%hd1539815436%_)
                                                             (let ((_%$%e1540115442%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#syntax-e _%$%hd1539815436%_)))
                       (let ((_%$%lp-hd1540215446%_ (##car _%$%e1540115442%_))
                             (_%$%lp-tl1540315449%_ (##cdr _%$%e1540115442%_)))
                         (if (gx#stx-pair? _%$%lp-hd1540215446%_)
                             (let ((_%$%e1540815452%_
                                    (gx#syntax-e _%$%lp-hd1540215446%_)))
                               (let ((_%$%hd1540915456%_
                                      (##car _%$%e1540815452%_))
                                     (_%$%tl1541015459%_
                                      (##cdr _%$%e1540815452%_)))
                                 (if (gx#stx-pair? _%$%tl1541015459%_)
                                     (let ((_%$%e1541115462%_
                                            (gx#syntax-e _%$%tl1541015459%_)))
                                       (let ((_%$%hd1541215466%_
                                              (##car _%$%e1541115462%_))
                                             (_%$%tl1541315469%_
                                              (##cdr _%$%e1541115462%_)))
                                         (if (gx#stx-null? _%$%tl1541315469%_)
                                             (let ((__tmp24049
                                                    (cons _%$%hd1541215466%_
                                                          _%$%e1540415439%_))
                                                   (__tmp24048
                                                    (cons _%$%hd1540915456%_
                                                          _%$%hd1540515440%_)))
                                               (declare (not safe))
                                               (_%$%loop1540015432%_
                                                _%$%lp-tl1540315449%_
                                                __tmp24049
                                                __tmp24048))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g1539315419%_
                                                _%$%g1539415423%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1539315419%_
                                        _%$%g1539415423%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g1539315419%_ _%$%g1539415423%_)))))
                     (let ((_%$%e1540615472%_ (reverse _%$%e1540415439%_))
                           (_%$%hd1540715474%_ (reverse _%$%hd1540515440%_)))
                       (let* ((_%$%g1549415511%_
                               (lambda (_%$%g1549515507%_)
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g1549515507%_)))
                              (_%$%g1549315603%_
                               (lambda (_%$%g1549515515%_)
                                 (if (gx#stx-pair/null? _%$%g1549515515%_)
                                     (let ((_g24050_
                                            (gx#syntax-split-splice
                                             _%$%g1549515515%_
                                             '0)))
                                       (begin
                                         (let ((_g24051_
                                                (if (##values? _g24050_)
                                                    (##values-length _g24050_)
                                                    1)))
                                           (if (not (##fx= _g24051_ 2))
                                               (error "Context expects 2 values"
                                                      _g24051_)))
                                         (let ((_%$%target1549715518%_
                                                (##values-ref _g24050_ 0))
                                               (_%$%tl1549915521%_
                                                (##values-ref _g24050_ 1)))
                                           (if (gx#stx-null?
                                                _%$%tl1549915521%_)
                                               (letrec ((_%$%loop1550015524%_
                                                         (lambda (_%$%hd1549815528%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%$e1550415531%_)
                   (if (gx#stx-pair? _%$%hd1549815528%_)
                       (let ((_%$%e1550115533%_
                              (gx#syntax-e _%$%hd1549815528%_)))
                         (let ((_%$%lp-hd1550215537%_
                                (##car _%$%e1550115533%_))
                               (_%$%lp-tl1550315540%_
                                (##cdr _%$%e1550115533%_)))
                           (let ((__tmp24052
                                  (cons _%$%lp-hd1550215537%_
                                        _%$%$e1550415531%_)))
                             (declare (not safe))
                             (_%$%loop1550015524%_
                              _%$%lp-tl1550315540%_
                              __tmp24052))))
                       (let ((_%$%$e1550515543%_ (reverse _%$%$e1550415531%_)))
                         (cons _%$%g1523015359%_
                               (cons (begin
                                       (gx#syntax-check-splice-targets
                                        _%$%e1540615472%_
                                        _%$%$e1550515543%_)
                                       (foldr (lambda (_%$%g1556415575%_
                                                       _%$%g1556515578%_
                                                       _%$%g1556615580%_)
                                                (cons (cons _%$%g1556515578%_
                                                            (cons _%$%g1556415575%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%$%g1556615580%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()
                                              _%$%e1540615472%_
                                              _%$%$e1550515543%_))
                                     (cons (cons (gx#datum->syntax '#f 'and)
                                                 (foldr (lambda (_%$%g1556715583%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g1556815586%_)
                  (cons _%$%g1556715583%_ _%$%g1556815586%_))
                (cons (cons _%$%g1523015359%_
                            (cons (begin
                                    (gx#syntax-check-splice-targets
                                     _%$%$e1550515543%_
                                     _%$%hd1540715474%_)
                                    (foldr (lambda (_%$%g1556915589%_
                                                    _%$%g1557015592%_
                                                    _%$%g1557115594%_)
                                             (cons (cons _%$%g1557015592%_
                                                         (cons _%$%g1556915589%_
                                                               '()))
                                                   _%$%g1557115594%_))
                                           '()
                                           _%$%$e1550515543%_
                                           _%$%hd1540715474%_))
                                  (foldr (lambda (_%$%g1557215597%_
                                                  _%$%g1557315600%_)
                                           (cons _%$%g1557215597%_
                                                 _%$%g1557315600%_))
                                         '()
                                         _%$%g1522815356%_)))
                      '())
                _%$%$e1550515543%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%loop1550015524%_
                                                    _%$%target1549715518%_
                                                    '())))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g1549415511%_
                                                  _%$%g1549515515%_))))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g1549415511%_
                                        _%$%g1549515515%_)))))
                              (__tmp24053
                               (gx#gentemps
                                (foldr (lambda (_%$%g1560615609%_
                                                _%$%g1560715612%_)
                                         (cons _%$%g1560615609%_
                                               _%$%g1560715612%_))
                                       '()
                                       _%$%hd1540715474%_))))
                         (declare (not safe))
                         (_%$%g1549315603%_ __tmp24053)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop1540015432%_
                                                  _%$%target1539715426%_
                                                  '()
                                                  '())))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g1539315419%_
                                                _%$%g1539415423%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g1539315419%_ _%$%g1539415423%_)))))
                            (__tmp24054
                             (gx#stx-map
                              _%let-bind15174%_
                              (foldr (lambda (_%$%g1561815621%_
                                              _%$%g1561915624%_)
                                       (cons _%$%g1561815621%_
                                             _%$%g1561915624%_))
                                     '()
                                     _%$%g1522915358%_))))
                       (declare (not safe))
                       (_%$%g1539215615%_ __tmp24054)))))
              (let* ((_%__match2265622657%_
                      (lambda (_%$%e1523115270%_
                               _%$%hd1523215274%_
                               _%$%tl1523315277%_
                               _%$%e1523415280%_
                               _%$%hd1523515284%_
                               _%$%tl1523615287%_
                               _%$%e1523715290%_
                               _%$%hd1523815294%_
                               _%$%tl1523915297%_
                               _%__splice2255222553%_
                               _%$%target1524015300%_
                               _%$%tl1524215303%_)
                        (letrec ((_%$%loop1524315306%_
                                  (lambda (_%$%hd1524115310%_
                                           _%$%clause1524715313%_)
                                    (if (gx#stx-pair? _%$%hd1524115310%_)
                                        (let ((_%$%e1524415315%_
                                               (gx#syntax-e
                                                _%$%hd1524115310%_)))
                                          (let ((_%$%lp-tl1524615322%_
                                                 (##cdr _%$%e1524415315%_))
                                                (_%$%lp-hd1524515319%_
                                                 (##car _%$%e1524415315%_)))
                                            (let ((__tmp24055
                                                   (cons _%$%lp-hd1524515319%_
                                                         _%$%clause1524715313%_)))
                                              (declare (not safe))
                                              (_%$%loop1524315306%_
                                               _%$%lp-tl1524615322%_
                                               __tmp24055))))
                                        (let ((_%$%clause1524815325%_
                                               (reverse _%$%clause1524715313%_)))
                                          (if (gx#stx-pair/null?
                                               _%$%tl1523915297%_)
                                              (let ((_%__splice2255422555%_
                                                     (gx#syntax-split-splice->vector
                                                      _%$%tl1523915297%_
                                                      '0)))
                                                (let ((_%$%tl1525115331%_
                                                       (##vector-ref
                                                        _%__splice2255422555%_
                                                        '1))
                                                      (_%$%target1524915328%_
                                                       (##vector-ref
                                                        _%__splice2255422555%_
                                                        '0)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1525115331%_)
                                                      (letrec ((_%$%loop1525215334%_
                                                                (lambda (_%$%hd1525015338%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 _%$%body1525615341%_)
                          (if (gx#stx-pair? _%$%hd1525015338%_)
                              (let ((_%$%e1525315343%_
                                     (gx#syntax-e _%$%hd1525015338%_)))
                                (let ((_%$%lp-tl1525515350%_
                                       (##cdr _%$%e1525315343%_))
                                      (_%$%lp-hd1525415347%_
                                       (##car _%$%e1525315343%_)))
                                  (let ((__tmp24056
                                         (cons _%$%lp-hd1525415347%_
                                               _%$%body1525615341%_)))
                                    (declare (not safe))
                                    (_%$%loop1525215334%_
                                     _%$%lp-tl1525515350%_
                                     __tmp24056))))
                              (let ((_%$%body1525715353%_
                                     (reverse _%$%body1525615341%_)))
                                (let ((_%$%g1522815356%_ _%$%body1525715353%_)
                                      (_%$%g1522915358%_
                                       _%$%clause1524815325%_)
                                      (_%$%g1523015359%_ _%$%hd1523515284%_))
                                  (if (gx#stx-andmap
                                       _%let-bind?15172%_
                                       (foldr (lambda (_%$%g1538415387%_
                                                       _%$%g1538515390%_)
                                                (cons _%$%g1538415387%_
                                                      _%$%g1538515390%_))
                                              '()
                                              _%$%g1522915358%_))
                                      (_%__kont2255022551%_
                                       _%$%g1522815356%_
                                       _%$%g1522915358%_
                                       _%$%g1523015359%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g1517915263%_)))))))))
                (let ()
                  (declare (not safe))
                  (_%$%loop1525215334%_ _%$%target1524915328%_ '())))
              (let () (declare (not safe)) (_%$%g1517915263%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g1517915263%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop1524315306%_
                             _%$%target1524015300%_
                             '())))))
                     (_%__match2264822649%_
                      (lambda (_%$%e1523115270%_
                               _%$%hd1523215274%_
                               _%$%tl1523315277%_
                               _%$%e1523415280%_
                               _%$%hd1523515284%_
                               _%$%tl1523615287%_
                               _%$%e1523715290%_
                               _%$%hd1523815294%_
                               _%$%tl1523915297%_)
                        (if (gx#stx-pair/null? _%$%hd1523815294%_)
                            (let ((_%__splice2255222553%_
                                   (gx#syntax-split-splice->vector
                                    _%$%hd1523815294%_
                                    '0)))
                              (let ((_%$%tl1524215303%_
                                     (##vector-ref _%__splice2255222553%_ '1))
                                    (_%$%target1524015300%_
                                     (##vector-ref _%__splice2255222553%_ '0)))
                                (if (gx#stx-null? _%$%tl1524215303%_)
                                    (_%__match2265622657%_
                                     _%$%e1523115270%_
                                     _%$%hd1523215274%_
                                     _%$%tl1523315277%_
                                     _%$%e1523415280%_
                                     _%$%hd1523515284%_
                                     _%$%tl1523615287%_
                                     _%$%e1523715290%_
                                     _%$%hd1523815294%_
                                     _%$%tl1523915297%_
                                     _%__splice2255222553%_
                                     _%$%target1524015300%_
                                     _%$%tl1524215303%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1517915263%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1517915263%_)))))
                     (_%__match2263022631%_
                      (lambda (_%$%e1520415634%_
                               _%$%hd1520515638%_
                               _%$%tl1520615641%_
                               _%$%e1520715644%_
                               _%$%hd1520815648%_
                               _%$%tl1520915651%_
                               _%$%e1521015654%_
                               _%$%hd1521115658%_
                               _%$%tl1521215661%_
                               _%$%e1521315664%_
                               _%$%hd1521415668%_
                               _%$%tl1521515671%_
                               _%$%e1521615674%_
                               _%$%hd1521715678%_
                               _%$%tl1521815681%_
                               _%__splice2254822549%_
                               _%$%target1521915684%_
                               _%$%tl1522115687%_)
                        (letrec ((_%$%loop1522215690%_
                                  (lambda (_%$%hd1522015694%_
                                           _%$%body1522615697%_)
                                    (if (gx#stx-pair? _%$%hd1522015694%_)
                                        (let ((_%$%e1522315699%_
                                               (gx#syntax-e
                                                _%$%hd1522015694%_)))
                                          (let ((_%$%lp-tl1522515706%_
                                                 (##cdr _%$%e1522315699%_))
                                                (_%$%lp-hd1522415703%_
                                                 (##car _%$%e1522315699%_)))
                                            (let ((__tmp24057
                                                   (cons _%$%lp-hd1522415703%_
                                                         _%$%body1522615697%_)))
                                              (declare (not safe))
                                              (_%$%loop1522215690%_
                                               _%$%lp-tl1522515706%_
                                               __tmp24057))))
                                        (let ((_%$%body1522715709%_
                                               (reverse _%$%body1522615697%_)))
                                          (_%__kont2254622547%_
                                           _%$%body1522715709%_
                                           _%$%hd1521715678%_
                                           _%$%hd1520815648%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop1522215690%_
                             _%$%target1521915684%_
                             '())))))
                     (_%__match2261222613%_
                      (lambda (_%$%e1520415634%_
                               _%$%hd1520515638%_
                               _%$%tl1520615641%_
                               _%$%e1520715644%_
                               _%$%hd1520815648%_
                               _%$%tl1520915651%_
                               _%$%e1521015654%_
                               _%$%hd1521115658%_
                               _%$%tl1521215661%_
                               _%$%e1521315664%_
                               _%$%hd1521415668%_
                               _%$%tl1521515671%_)
                        (if (gx#stx-pair? _%$%hd1521415668%_)
                            (let ((_%$%e1521615674%_
                                   (gx#syntax-e _%$%hd1521415668%_)))
                              (let ((_%$%tl1521815681%_
                                     (##cdr _%$%e1521615674%_))
                                    (_%$%hd1521715678%_
                                     (##car _%$%e1521615674%_)))
                                (if (gx#stx-null? _%$%tl1521815681%_)
                                    (if (gx#stx-null? _%$%tl1521515671%_)
                                        (if (gx#stx-pair/null?
                                             _%$%tl1521215661%_)
                                            (let ((_%__splice2254822549%_
                                                   (gx#syntax-split-splice->vector
                                                    _%$%tl1521215661%_
                                                    '0)))
                                              (let ((_%$%tl1522115687%_
                                                     (##vector-ref
                                                      _%__splice2254822549%_
                                                      '1))
                                                    (_%$%target1521915684%_
                                                     (##vector-ref
                                                      _%__splice2254822549%_
                                                      '0)))
                                                (if (gx#stx-null?
                                                     _%$%tl1522115687%_)
                                                    (_%__match2263022631%_
                                                     _%$%e1520415634%_
                                                     _%$%hd1520515638%_
                                                     _%$%tl1520615641%_
                                                     _%$%e1520715644%_
                                                     _%$%hd1520815648%_
                                                     _%$%tl1520915651%_
                                                     _%$%e1521015654%_
                                                     _%$%hd1521115658%_
                                                     _%$%tl1521215661%_
                                                     _%$%e1521315664%_
                                                     _%$%hd1521415668%_
                                                     _%$%tl1521515671%_
                                                     _%$%e1521615674%_
                                                     _%$%hd1521715678%_
                                                     _%$%tl1521815681%_
                                                     _%__splice2254822549%_
                                                     _%$%target1521915684%_
                                                     _%$%tl1522115687%_)
                                                    (_%__match2264822649%_
                                                     _%$%e1520415634%_
                                                     _%$%hd1520515638%_
                                                     _%$%tl1520615641%_
                                                     _%$%e1520715644%_
                                                     _%$%hd1520815648%_
                                                     _%$%tl1520915651%_
                                                     _%$%e1521015654%_
                                                     _%$%hd1521115658%_
                                                     _%$%tl1521215661%_))))
                                            (_%__match2264822649%_
                                             _%$%e1520415634%_
                                             _%$%hd1520515638%_
                                             _%$%tl1520615641%_
                                             _%$%e1520715644%_
                                             _%$%hd1520815648%_
                                             _%$%tl1520915651%_
                                             _%$%e1521015654%_
                                             _%$%hd1521115658%_
                                             _%$%tl1521215661%_))
                                        (_%__match2264822649%_
                                         _%$%e1520415634%_
                                         _%$%hd1520515638%_
                                         _%$%tl1520615641%_
                                         _%$%e1520715644%_
                                         _%$%hd1520815648%_
                                         _%$%tl1520915651%_
                                         _%$%e1521015654%_
                                         _%$%hd1521115658%_
                                         _%$%tl1521215661%_))
                                    (_%__match2264822649%_
                                     _%$%e1520415634%_
                                     _%$%hd1520515638%_
                                     _%$%tl1520615641%_
                                     _%$%e1520715644%_
                                     _%$%hd1520815648%_
                                     _%$%tl1520915651%_
                                     _%$%e1521015654%_
                                     _%$%hd1521115658%_
                                     _%$%tl1521215661%_))))
                            (_%__match2264822649%_
                             _%$%e1520415634%_
                             _%$%hd1520515638%_
                             _%$%tl1520615641%_
                             _%$%e1520715644%_
                             _%$%hd1520815648%_
                             _%$%tl1520915651%_
                             _%$%e1521015654%_
                             _%$%hd1521115658%_
                             _%$%tl1521215661%_))))
                     (_%__match2258822589%_
                      (lambda (_%$%e1518615754%_
                               _%$%hd1518715758%_
                               _%$%tl1518815761%_
                               _%$%e1518915764%_
                               _%$%hd1519015768%_
                               _%$%tl1519115771%_
                               _%$%e1519215774%_
                               _%$%hd1519315778%_
                               _%$%tl1519415781%_
                               _%$%e1519515784%_
                               _%$%hd1519615788%_
                               _%$%tl1519715791%_
                               _%$%e1519815794%_
                               _%$%hd1519915798%_
                               _%$%tl1520015801%_)
                        (let ((_%$%g1518115804%_ _%$%tl1519415781%_)
                              (_%$%g1518215806%_ _%$%hd1519915798%_)
                              (_%$%g1518315807%_ _%$%hd1519615788%_)
                              (_%$%g1518415808%_ _%$%hd1519015768%_)
                              (_%$%g1518515809%_ _%$%hd1518715758%_))
                          (if (let ()
                                (declare (not safe))
                                (_%let-head?15175%_ _%$%g1518315807%_))
                              (_%__kont2254422545%_
                               _%$%g1518115804%_
                               _%$%g1518215806%_
                               _%$%g1518315807%_
                               _%$%g1518415808%_
                               _%$%g1518515809%_)
                              (_%__match2261222613%_
                               _%$%e1518615754%_
                               _%$%hd1518715758%_
                               _%$%tl1518815761%_
                               _%$%e1518915764%_
                               _%$%hd1519015768%_
                               _%$%tl1519115771%_
                               _%$%e1519215774%_
                               _%$%hd1519315778%_
                               _%$%tl1519415781%_
                               _%$%e1519515784%_
                               _%$%hd1519615788%_
                               _%$%tl1519715791%_))))))
                (if (gx#stx-pair? _%__stx2254122543%_)
                    (let ((_%$%e1518615754%_
                           (gx#syntax-e _%__stx2254122543%_)))
                      (let ((_%$%tl1518815761%_ (##cdr _%$%e1518615754%_))
                            (_%$%hd1518715758%_ (##car _%$%e1518615754%_)))
                        (if (gx#stx-pair? _%$%tl1518815761%_)
                            (let ((_%$%e1518915764%_
                                   (gx#syntax-e _%$%tl1518815761%_)))
                              (let ((_%$%tl1519115771%_
                                     (##cdr _%$%e1518915764%_))
                                    (_%$%hd1519015768%_
                                     (##car _%$%e1518915764%_)))
                                (if (gx#stx-pair? _%$%tl1519115771%_)
                                    (let ((_%$%e1519215774%_
                                           (gx#syntax-e _%$%tl1519115771%_)))
                                      (let ((_%$%tl1519415781%_
                                             (##cdr _%$%e1519215774%_))
                                            (_%$%hd1519315778%_
                                             (##car _%$%e1519215774%_)))
                                        (if (gx#stx-pair? _%$%hd1519315778%_)
                                            (let ((_%$%e1519515784%_
                                                   (gx#syntax-e
                                                    _%$%hd1519315778%_)))
                                              (let ((_%$%tl1519715791%_
                                                     (##cdr _%$%e1519515784%_))
                                                    (_%$%hd1519615788%_
                                                     (##car _%$%e1519515784%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl1519715791%_)
                                                    (let ((_%$%e1519815794%_
                                                           (gx#syntax-e
                                                            _%$%tl1519715791%_)))
                                                      (let ((_%$%tl1520015801%_
                                                             (##cdr _%$%e1519815794%_))
                                                            (_%$%hd1519915798%_
                                                             (##car _%$%e1519815794%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1520015801%_)
                                                            (_%__match2258822589%_
                                                             _%$%e1518615754%_
                                                             _%$%hd1518715758%_
                                                             _%$%tl1518815761%_
                                                             _%$%e1518915764%_
                                                             _%$%hd1519015768%_
                                                             _%$%tl1519115771%_
                                                             _%$%e1519215774%_
                                                             _%$%hd1519315778%_
                                                             _%$%tl1519415781%_
                                                             _%$%e1519515784%_
                                                             _%$%hd1519615788%_
                                                             _%$%tl1519715791%_
                                                             _%$%e1519815794%_
                                                             _%$%hd1519915798%_
                                                             _%$%tl1520015801%_)
                                                            (_%__match2261222613%_
                                                             _%$%e1518615754%_
                                                             _%$%hd1518715758%_
                                                             _%$%tl1518815761%_
                                                             _%$%e1518915764%_
                                                             _%$%hd1519015768%_
                                                             _%$%tl1519115771%_
                                                             _%$%e1519215774%_
                                                             _%$%hd1519315778%_
                                                             _%$%tl1519415781%_
                                                             _%$%e1519515784%_
                                                             _%$%hd1519615788%_
                                                             _%$%tl1519715791%_))))
                                                    (_%__match2261222613%_
                                                     _%$%e1518615754%_
                                                     _%$%hd1518715758%_
                                                     _%$%tl1518815761%_
                                                     _%$%e1518915764%_
                                                     _%$%hd1519015768%_
                                                     _%$%tl1519115771%_
                                                     _%$%e1519215774%_
                                                     _%$%hd1519315778%_
                                                     _%$%tl1519415781%_
                                                     _%$%e1519515784%_
                                                     _%$%hd1519615788%_
                                                     _%$%tl1519715791%_))))
                                            (_%__match2264822649%_
                                             _%$%e1518615754%_
                                             _%$%hd1518715758%_
                                             _%$%tl1518815761%_
                                             _%$%e1518915764%_
                                             _%$%hd1519015768%_
                                             _%$%tl1519115771%_
                                             _%$%e1519215774%_
                                             _%$%hd1519315778%_
                                             _%$%tl1519415781%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g1517915263%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g1517915263%_)))))
                    (let () (declare (not safe)) (_%$%g1517915263%_)))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#alet*|
      (lambda (_%$stx16109%_)
        (let* ((_%$%g1611316124%_
                (lambda (_%$%g1611416120%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g1611416120%_)))
               (_%$%g1611216153%_
                (lambda (_%$%g1611416128%_)
                  (if (gx#stx-pair? _%$%g1611416128%_)
                      (let ((_%$%e1611616131%_
                             (gx#syntax-e _%$%g1611416128%_)))
                        (let ((_%$%hd1611716135%_ (##car _%$%e1611616131%_))
                              (_%$%tl1611816138%_ (##cdr _%$%e1611616131%_)))
                          (cons (gx#datum->syntax '#f '~alet*)
                                (cons (gx#datum->syntax '#f 'alet)
                                      _%$%tl1611816138%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g1611316124%_ _%$%g1611416128%_))))))
          (declare (not safe))
          (_%$%g1611216153%_ _%$stx16109%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~alet*|
      (lambda (_%$stx16157%_)
        (let* ((_%__stx2265922661%_ _%$stx16157%_)
               (_%$%g1616316226%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2265922661%_))))
          (let ((_%__kont2266222663%_ (lambda (_%$%g1616516470%_) '#t))
                (_%__kont2266422665%_
                 (lambda (_%$%g1617516404%_ _%$%g1617616406%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons '()
                               (foldr (lambda (_%$%g1642416427%_
                                               _%$%g1642516430%_)
                                        (cons _%$%g1642416427%_
                                              _%$%g1642516430%_))
                                      '()
                                      _%$%g1617516404%_)))))
                (_%__kont2266822669%_
                 (lambda (_%$%g1619516301%_
                          _%$%g1619616303%_
                          _%$%g1619716304%_
                          _%$%g1619816305%_
                          _%$%g1619916306%_)
                   (cons _%$%g1619816305%_
                         (cons (cons _%$%g1619716304%_ '())
                               (cons (cons _%$%g1619916306%_
                                           (cons _%$%g1619816305%_
                                                 (cons _%$%g1619616303%_
                                                       (foldr (lambda (_%$%g1633016333%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g1633116336%_)
                        (cons _%$%g1633016333%_ _%$%g1633116336%_))
                      '()
                      _%$%g1619516301%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
            (let* ((_%__match2275422755%_
                    (lambda (_%$%e1620016233%_
                             _%$%hd1620116237%_
                             _%$%tl1620216240%_
                             _%$%e1620316243%_
                             _%$%hd1620416247%_
                             _%$%tl1620516250%_
                             _%$%e1620616253%_
                             _%$%hd1620716257%_
                             _%$%tl1620816260%_
                             _%$%e1620916263%_
                             _%$%hd1621016267%_
                             _%$%tl1621116270%_
                             _%__splice2267022671%_
                             _%$%target1621216273%_
                             _%$%tl1621416276%_)
                      (letrec ((_%$%loop1621516279%_
                                (lambda (_%$%hd1621316283%_
                                         _%$%body1621916286%_)
                                  (if (gx#stx-pair? _%$%hd1621316283%_)
                                      (let ((_%$%e1621616288%_
                                             (gx#syntax-e _%$%hd1621316283%_)))
                                        (let ((_%$%lp-tl1621816295%_
                                               (##cdr _%$%e1621616288%_))
                                              (_%$%lp-hd1621716292%_
                                               (##car _%$%e1621616288%_)))
                                          (let ((__tmp24058
                                                 (cons _%$%lp-hd1621716292%_
                                                       _%$%body1621916286%_)))
                                            (declare (not safe))
                                            (_%$%loop1621516279%_
                                             _%$%lp-tl1621816295%_
                                             __tmp24058))))
                                      (let ((_%$%body1622016298%_
                                             (reverse _%$%body1621916286%_)))
                                        (_%__kont2266822669%_
                                         _%$%body1622016298%_
                                         _%$%tl1621116270%_
                                         _%$%hd1621016267%_
                                         _%$%hd1620416247%_
                                         _%$%hd1620116237%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1621516279%_ _%$%target1621216273%_ '())))))
                   (_%__match2274022741%_
                    (lambda (_%$%e1620016233%_
                             _%$%hd1620116237%_
                             _%$%tl1620216240%_
                             _%$%e1620316243%_
                             _%$%hd1620416247%_
                             _%$%tl1620516250%_
                             _%$%e1620616253%_
                             _%$%hd1620716257%_
                             _%$%tl1620816260%_)
                      (if (gx#stx-pair? _%$%hd1620716257%_)
                          (let ((_%$%e1620916263%_
                                 (gx#syntax-e _%$%hd1620716257%_)))
                            (let ((_%$%tl1621116270%_
                                   (##cdr _%$%e1620916263%_))
                                  (_%$%hd1621016267%_
                                   (##car _%$%e1620916263%_)))
                              (if (gx#stx-pair/null? _%$%tl1620816260%_)
                                  (let ((_%__splice2267022671%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl1620816260%_
                                          '0)))
                                    (let ((_%$%tl1621416276%_
                                           (##vector-ref
                                            _%__splice2267022671%_
                                            '1))
                                          (_%$%target1621216273%_
                                           (##vector-ref
                                            _%__splice2267022671%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl1621416276%_)
                                          (_%__match2275422755%_
                                           _%$%e1620016233%_
                                           _%$%hd1620116237%_
                                           _%$%tl1620216240%_
                                           _%$%e1620316243%_
                                           _%$%hd1620416247%_
                                           _%$%tl1620516250%_
                                           _%$%e1620616253%_
                                           _%$%hd1620716257%_
                                           _%$%tl1620816260%_
                                           _%$%e1620916263%_
                                           _%$%hd1621016267%_
                                           _%$%tl1621116270%_
                                           _%__splice2267022671%_
                                           _%$%target1621216273%_
                                           _%$%tl1621416276%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1616316226%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1616316226%_)))))
                          (let () (declare (not safe)) (_%$%g1616316226%_)))))
                   (_%__match2272222723%_
                    (lambda (_%$%e1617716346%_
                             _%$%hd1617816350%_
                             _%$%tl1617916353%_
                             _%$%e1618016356%_
                             _%$%hd1618116360%_
                             _%$%tl1618216363%_
                             _%$%e1618316366%_
                             _%$%hd1618416370%_
                             _%$%tl1618516373%_
                             _%__splice2266622667%_
                             _%$%target1618616376%_
                             _%$%tl1618816379%_)
                      (letrec ((_%$%loop1618916382%_
                                (lambda (_%$%hd1618716386%_
                                         _%$%body1619316389%_)
                                  (if (gx#stx-pair? _%$%hd1618716386%_)
                                      (let ((_%$%e1619016391%_
                                             (gx#syntax-e _%$%hd1618716386%_)))
                                        (let ((_%$%lp-tl1619216398%_
                                               (##cdr _%$%e1619016391%_))
                                              (_%$%lp-hd1619116395%_
                                               (##car _%$%e1619016391%_)))
                                          (let ((__tmp24059
                                                 (cons _%$%lp-hd1619116395%_
                                                       _%$%body1619316389%_)))
                                            (declare (not safe))
                                            (_%$%loop1618916382%_
                                             _%$%lp-tl1619216398%_
                                             __tmp24059))))
                                      (let ((_%$%body1619416401%_
                                             (reverse _%$%body1619316389%_)))
                                        (_%__kont2266422665%_
                                         _%$%body1619416401%_
                                         _%$%hd1618116360%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1618916382%_ _%$%target1618616376%_ '())))))
                   (_%__match2271422715%_
                    (lambda (_%$%e1617716346%_
                             _%$%hd1617816350%_
                             _%$%tl1617916353%_
                             _%$%e1618016356%_
                             _%$%hd1618116360%_
                             _%$%tl1618216363%_
                             _%$%e1618316366%_
                             _%$%hd1618416370%_
                             _%$%tl1618516373%_)
                      (if (gx#stx-pair/null? _%$%tl1618516373%_)
                          (let ((_%__splice2266622667%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl1618516373%_
                                  '0)))
                            (let ((_%$%tl1618816379%_
                                   (##vector-ref _%__splice2266622667%_ '1))
                                  (_%$%target1618616376%_
                                   (##vector-ref _%__splice2266622667%_ '0)))
                              (if (gx#stx-null? _%$%tl1618816379%_)
                                  (_%__match2272222723%_
                                   _%$%e1617716346%_
                                   _%$%hd1617816350%_
                                   _%$%tl1617916353%_
                                   _%$%e1618016356%_
                                   _%$%hd1618116360%_
                                   _%$%tl1618216363%_
                                   _%$%e1618316366%_
                                   _%$%hd1618416370%_
                                   _%$%tl1618516373%_
                                   _%__splice2266622667%_
                                   _%$%target1618616376%_
                                   _%$%tl1618816379%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1616316226%_)))))
                          (let () (declare (not safe)) (_%$%g1616316226%_))))))
              (if (gx#stx-pair? _%__stx2265922661%_)
                  (let ((_%$%e1616616440%_ (gx#syntax-e _%__stx2265922661%_)))
                    (let ((_%$%tl1616816447%_ (##cdr _%$%e1616616440%_))
                          (_%$%hd1616716444%_ (##car _%$%e1616616440%_)))
                      (if (gx#stx-pair? _%$%tl1616816447%_)
                          (let ((_%$%e1616916450%_
                                 (gx#syntax-e _%$%tl1616816447%_)))
                            (let ((_%$%tl1617116457%_
                                   (##cdr _%$%e1616916450%_))
                                  (_%$%hd1617016454%_
                                   (##car _%$%e1616916450%_)))
                              (if (gx#stx-pair? _%$%tl1617116457%_)
                                  (let ((_%$%e1617216460%_
                                         (gx#syntax-e _%$%tl1617116457%_)))
                                    (let ((_%$%tl1617416467%_
                                           (##cdr _%$%e1617216460%_))
                                          (_%$%hd1617316464%_
                                           (##car _%$%e1617216460%_)))
                                      (if (gx#stx-null? _%$%hd1617316464%_)
                                          (if (gx#stx-null? _%$%tl1617416467%_)
                                              (_%__kont2266222663%_
                                               _%$%hd1617016454%_)
                                              (_%__match2271422715%_
                                               _%$%e1616616440%_
                                               _%$%hd1616716444%_
                                               _%$%tl1616816447%_
                                               _%$%e1616916450%_
                                               _%$%hd1617016454%_
                                               _%$%tl1617116457%_
                                               _%$%e1617216460%_
                                               _%$%hd1617316464%_
                                               _%$%tl1617416467%_))
                                          (_%__match2274022741%_
                                           _%$%e1616616440%_
                                           _%$%hd1616716444%_
                                           _%$%tl1616816447%_
                                           _%$%e1616916450%_
                                           _%$%hd1617016454%_
                                           _%$%tl1617116457%_
                                           _%$%e1617216460%_
                                           _%$%hd1617316464%_
                                           _%$%tl1617416467%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1616316226%_)))))
                          (let () (declare (not safe)) (_%$%g1616316226%_)))))
                  (let () (declare (not safe)) (_%$%g1616316226%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#@list|
      (lambda (_%$stx16491%_)
        (let* ((_%__stx2275722759%_ _%$stx16491%_)
               (_%$%g1650216580%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2275722759%_))))
          (let ((_%__kont2276022761%_
                 (lambda ()
                   (cons (gx#datum->syntax '#f 'quote) (cons '() '()))))
                (_%__kont2276222763%_
                 (lambda (_%$%g1650716911%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1650716911%_ '()))))
                (_%__kont2276422765%_
                 (lambda (_%$%g1651716859%_)
                   (cons (gx#datum->syntax '#f 'quasiquote)
                         (cons _%$%g1651716859%_ '()))))
                (_%__kont2276622767%_
                 (lambda (_%$%g1652716806%_) _%$%g1652716806%_))
                (_%__kont2276822769%_
                 (lambda (_%$%g1653816748%_ _%$%g1653916750%_)
                   _%$%g1653916750%_))
                (_%__kont2277022771%_
                 (lambda (_%$%g1654916690%_
                          _%$%g1655016692%_
                          _%$%g1655116693%_
                          _%$%g1655216694%_)
                   (cons (gx#datum->syntax '#f 'append)
                         (cons _%$%g1655116693%_
                               (cons (cons _%$%g1655216694%_ _%$%g1654916690%_)
                                     '())))))
                (_%__kont2277222773%_
                 (lambda (_%$%g1656216636%_
                          _%$%g1656316638%_
                          _%$%g1656416639%_)
                   (cons (gx#datum->syntax '#f 'cons)
                         (cons _%$%g1656316638%_
                               (cons (cons _%$%g1656416639%_ _%$%g1656216636%_)
                                     '())))))
                (_%__kont2277422775%_
                 (lambda (_%$%g1657116597%_) _%$%g1657116597%_)))
            (let* ((_%__match2289622897%_
                    (lambda (_%$%e1655316660%_
                             _%$%hd1655416664%_
                             _%$%tl1655516667%_
                             _%$%e1655616670%_
                             _%$%hd1655716674%_
                             _%$%tl1655816677%_
                             _%$%e1655916680%_
                             _%$%hd1656016684%_
                             _%$%tl1656116687%_)
                      (let ((_%$%g1654916690%_ _%$%tl1656116687%_)
                            (_%$%g1655016692%_ _%$%hd1656016684%_)
                            (_%$%g1655116693%_ _%$%hd1655716674%_)
                            (_%$%g1655216694%_ _%$%hd1655416664%_))
                        (if (gx#ellipsis? _%$%g1655016692%_)
                            (_%__kont2277022771%_
                             _%$%g1654916690%_
                             _%$%g1655016692%_
                             _%$%g1655116693%_
                             _%$%g1655216694%_)
                            (_%__kont2277222773%_
                             _%$%tl1655816677%_
                             _%$%hd1655716674%_
                             _%$%hd1655416664%_)))))
                   (_%__match2287822879%_
                    (lambda (_%$%e1654016718%_
                             _%$%hd1654116722%_
                             _%$%tl1654216725%_
                             _%$%e1654316728%_
                             _%$%hd1654416732%_
                             _%$%tl1654516735%_
                             _%$%e1654616738%_
                             _%$%hd1654716742%_
                             _%$%tl1654816745%_)
                      (let ((_%$%g1653816748%_ _%$%hd1654716742%_)
                            (_%$%g1653916750%_ _%$%hd1654416732%_))
                        (if (gx#ellipsis? _%$%g1653816748%_)
                            (_%__kont2276822769%_
                             _%$%g1653816748%_
                             _%$%g1653916750%_)
                            (_%__match2289622897%_
                             _%$%e1654016718%_
                             _%$%hd1654116722%_
                             _%$%tl1654216725%_
                             _%$%e1654316728%_
                             _%$%hd1654416732%_
                             _%$%tl1654516735%_
                             _%$%e1654616738%_
                             _%$%hd1654716742%_
                             _%$%tl1654816745%_)))))
                   (_%__match2287022871%_
                    (lambda (_%$%e1654016718%_
                             _%$%hd1654116722%_
                             _%$%tl1654216725%_
                             _%$%e1654316728%_
                             _%$%hd1654416732%_
                             _%$%tl1654516735%_)
                      (if (gx#stx-pair? _%$%tl1654516735%_)
                          (let ((_%$%e1654616738%_
                                 (gx#syntax-e _%$%tl1654516735%_)))
                            (let ((_%$%tl1654816745%_
                                   (##cdr _%$%e1654616738%_))
                                  (_%$%hd1654716742%_
                                   (##car _%$%e1654616738%_)))
                              (if (gx#stx-null? _%$%tl1654816745%_)
                                  (_%__match2287822879%_
                                   _%$%e1654016718%_
                                   _%$%hd1654116722%_
                                   _%$%tl1654216725%_
                                   _%$%e1654316728%_
                                   _%$%hd1654416732%_
                                   _%$%tl1654516735%_
                                   _%$%e1654616738%_
                                   _%$%hd1654716742%_
                                   _%$%tl1654816745%_)
                                  (_%__match2289622897%_
                                   _%$%e1654016718%_
                                   _%$%hd1654116722%_
                                   _%$%tl1654216725%_
                                   _%$%e1654316728%_
                                   _%$%hd1654416732%_
                                   _%$%tl1654516735%_
                                   _%$%e1654616738%_
                                   _%$%hd1654716742%_
                                   _%$%tl1654816745%_))))
                          (_%__kont2277222773%_
                           _%$%tl1654516735%_
                           _%$%hd1654416732%_
                           _%$%hd1654116722%_))))
                   (_%__match2284422845%_
                    (lambda (_%$%e1652816772%_
                             _%$%hd1652916776%_
                             _%$%tl1653016779%_
                             _%$%e1653116782%_
                             _%$%hd1653216786%_
                             _%$%tl1653316789%_)
                      (if (gx#stx-datum? _%$%hd1653216786%_)
                          (let ((_%$%e1653416792%_
                                 (gx#stx-e _%$%hd1653216786%_)))
                            (if (equal? _%$%e1653416792%_ '::)
                                (if (gx#stx-pair? _%$%tl1653316789%_)
                                    (let ((_%$%e1653516796%_
                                           (gx#syntax-e _%$%tl1653316789%_)))
                                      (let ((_%$%tl1653716803%_
                                             (##cdr _%$%e1653516796%_))
                                            (_%$%hd1653616800%_
                                             (##car _%$%e1653516796%_)))
                                        (if (gx#stx-null? _%$%tl1653716803%_)
                                            (_%__kont2276622767%_
                                             _%$%hd1653616800%_)
                                            (_%__match2289622897%_
                                             _%$%e1652816772%_
                                             _%$%hd1652916776%_
                                             _%$%tl1653016779%_
                                             _%$%e1653116782%_
                                             _%$%hd1653216786%_
                                             _%$%tl1653316789%_
                                             _%$%e1653516796%_
                                             _%$%hd1653616800%_
                                             _%$%tl1653716803%_))))
                                    (_%__kont2277222773%_
                                     _%$%tl1653316789%_
                                     _%$%hd1653216786%_
                                     _%$%hd1652916776%_))
                                (_%__match2287022871%_
                                 _%$%e1652816772%_
                                 _%$%hd1652916776%_
                                 _%$%tl1653016779%_
                                 _%$%e1653116782%_
                                 _%$%hd1653216786%_
                                 _%$%tl1653316789%_)))
                          (_%__match2287022871%_
                           _%$%e1652816772%_
                           _%$%hd1652916776%_
                           _%$%tl1653016779%_
                           _%$%e1653116782%_
                           _%$%hd1653216786%_
                           _%$%tl1653316789%_))))
                   (_%__match2282222823%_
                    (lambda (_%$%e1651816829%_
                             _%$%hd1651916833%_
                             _%$%tl1652016836%_
                             _%$%e1652116839%_
                             _%$%hd1652216843%_
                             _%$%tl1652316846%_)
                      (if (gx#free-identifier=?
                           |gerbil/core/sugar~Sugar-2[1]#_g24060_|
                           _%$%hd1652216843%_)
                          (if (gx#stx-pair? _%$%tl1652316846%_)
                              (let ((_%$%e1652416849%_
                                     (gx#syntax-e _%$%tl1652316846%_)))
                                (let ((_%$%tl1652616856%_
                                       (##cdr _%$%e1652416849%_))
                                      (_%$%hd1652516853%_
                                       (##car _%$%e1652416849%_)))
                                  (if (gx#stx-null? _%$%tl1652616856%_)
                                      (_%__kont2276422765%_ _%$%hd1652516853%_)
                                      (_%__match2284422845%_
                                       _%$%e1651816829%_
                                       _%$%hd1651916833%_
                                       _%$%tl1652016836%_
                                       _%$%e1652116839%_
                                       _%$%hd1652216843%_
                                       _%$%tl1652316846%_))))
                              (_%__match2284422845%_
                               _%$%e1651816829%_
                               _%$%hd1651916833%_
                               _%$%tl1652016836%_
                               _%$%e1652116839%_
                               _%$%hd1652216843%_
                               _%$%tl1652316846%_))
                          (_%__match2284422845%_
                           _%$%e1651816829%_
                           _%$%hd1651916833%_
                           _%$%tl1652016836%_
                           _%$%e1652116839%_
                           _%$%hd1652216843%_
                           _%$%tl1652316846%_))))
                   (_%__match2279022791%_
                    (lambda (_%$%e1650816881%_
                             _%$%hd1650916885%_
                             _%$%tl1651016888%_)
                      (if (gx#stx-pair? _%$%tl1651016888%_)
                          (let ((_%$%e1651116891%_
                                 (gx#syntax-e _%$%tl1651016888%_)))
                            (let ((_%$%tl1651316898%_
                                   (##cdr _%$%e1651116891%_))
                                  (_%$%hd1651216895%_
                                   (##car _%$%e1651116891%_)))
                              (if (gx#identifier? _%$%hd1651216895%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24061_|
                                       _%$%hd1651216895%_)
                                      (if (gx#stx-pair? _%$%tl1651316898%_)
                                          (let ((_%$%e1651416901%_
                                                 (gx#syntax-e
                                                  _%$%tl1651316898%_)))
                                            (let ((_%$%tl1651616908%_
                                                   (##cdr _%$%e1651416901%_))
                                                  (_%$%hd1651516905%_
                                                   (##car _%$%e1651416901%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1651616908%_)
                                                  (_%__kont2276222763%_
                                                   _%$%hd1651516905%_)
                                                  (_%__match2284422845%_
                                                   _%$%e1650816881%_
                                                   _%$%hd1650916885%_
                                                   _%$%tl1651016888%_
                                                   _%$%e1651116891%_
                                                   _%$%hd1651216895%_
                                                   _%$%tl1651316898%_))))
                                          (_%__match2284422845%_
                                           _%$%e1650816881%_
                                           _%$%hd1650916885%_
                                           _%$%tl1651016888%_
                                           _%$%e1651116891%_
                                           _%$%hd1651216895%_
                                           _%$%tl1651316898%_))
                                      (_%__match2282222823%_
                                       _%$%e1650816881%_
                                       _%$%hd1650916885%_
                                       _%$%tl1651016888%_
                                       _%$%e1651116891%_
                                       _%$%hd1651216895%_
                                       _%$%tl1651316898%_))
                                  (_%__match2284422845%_
                                   _%$%e1650816881%_
                                   _%$%hd1650916885%_
                                   _%$%tl1651016888%_
                                   _%$%e1651116891%_
                                   _%$%hd1651216895%_
                                   _%$%tl1651316898%_))))
                          (_%__kont2277422775%_ _%$%tl1651016888%_)))))
              (if (gx#stx-pair? _%__stx2275722759%_)
                  (let ((_%$%e1650416933%_ (gx#syntax-e _%__stx2275722759%_)))
                    (let ((_%$%tl1650616940%_ (##cdr _%$%e1650416933%_))
                          (_%$%hd1650516937%_ (##car _%$%e1650416933%_)))
                      (if (gx#stx-null? _%$%tl1650616940%_)
                          (_%__kont2276022761%_)
                          (_%__match2279022791%_
                           _%$%e1650416933%_
                           _%$%hd1650516937%_
                           _%$%tl1650616940%_))))
                  (let () (declare (not safe)) (_%$%g1650216580%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#@template|
      (lambda (_%$stx16951%_)
        (let* ((_%__stx2291722919%_ _%$stx16951%_)
               (_%$%g1695617005%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2291722919%_))))
          (let ((_%__kont2292022921%_
                 (lambda (_%$%g1695817171%_ _%$%g1695917173%_)
                   (cons (gx#datum->syntax '#f '~template)
                         (cons '()
                               (cons _%$%g1695917173%_
                                     (foldr (lambda (_%$%g1719217195%_
                                                     _%$%g1719317198%_)
                                              (cons _%$%g1719217195%_
                                                    _%$%g1719317198%_))
                                            '()
                                            _%$%g1695817171%_))))))
                (_%__kont2292422925%_
                 (lambda (_%$%g1697917070%_
                          _%$%g1698017072%_
                          _%$%g1698117073%_)
                   (cons _%$%g1698117073%_
                         (cons (cons (gx#datum->syntax '#f 'quote)
                                     (cons _%$%g1698017072%_ '()))
                               (foldr (lambda (_%$%g1709317096%_
                                               _%$%g1709417099%_)
                                        (cons _%$%g1709317096%_
                                              _%$%g1709417099%_))
                                      '()
                                      _%$%g1697917070%_))))))
            (let* ((_%__match2298622987%_
                    (lambda (_%$%e1698217012%_
                             _%$%hd1698317016%_
                             _%$%tl1698417019%_
                             _%$%e1698517022%_
                             _%$%hd1698617026%_
                             _%$%tl1698717029%_
                             _%$%e1698817032%_
                             _%$%hd1698917036%_
                             _%$%tl1699017039%_
                             _%__splice2292622927%_
                             _%$%target1699117042%_
                             _%$%tl1699317045%_)
                      (letrec ((_%$%loop1699417048%_
                                (lambda (_%$%hd1699217052%_
                                         _%$%datum1699817055%_)
                                  (if (gx#stx-pair? _%$%hd1699217052%_)
                                      (let ((_%$%e1699517057%_
                                             (gx#syntax-e _%$%hd1699217052%_)))
                                        (let ((_%$%lp-tl1699717064%_
                                               (##cdr _%$%e1699517057%_))
                                              (_%$%lp-hd1699617061%_
                                               (##car _%$%e1699517057%_)))
                                          (let ((__tmp24062
                                                 (cons _%$%lp-hd1699617061%_
                                                       _%$%datum1699817055%_)))
                                            (declare (not safe))
                                            (_%$%loop1699417048%_
                                             _%$%lp-tl1699717064%_
                                             __tmp24062))))
                                      (let ((_%$%datum1699917067%_
                                             (reverse _%$%datum1699817055%_)))
                                        (_%__kont2292422925%_
                                         _%$%datum1699917067%_
                                         _%$%hd1698917036%_
                                         _%$%hd1698617026%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1699417048%_ _%$%target1699117042%_ '())))))
                   (_%__match2297222973%_
                    (lambda (_%$%e1698217012%_
                             _%$%hd1698317016%_
                             _%$%tl1698417019%_
                             _%$%e1698517022%_
                             _%$%hd1698617026%_
                             _%$%tl1698717029%_)
                      (if (gx#stx-pair? _%$%tl1698717029%_)
                          (let ((_%$%e1698817032%_
                                 (gx#syntax-e _%$%tl1698717029%_)))
                            (let ((_%$%tl1699017039%_
                                   (##cdr _%$%e1698817032%_))
                                  (_%$%hd1698917036%_
                                   (##car _%$%e1698817032%_)))
                              (if (gx#stx-pair/null? _%$%tl1699017039%_)
                                  (let ((_%__splice2292622927%_
                                         (gx#syntax-split-splice->vector
                                          _%$%tl1699017039%_
                                          '0)))
                                    (let ((_%$%tl1699317045%_
                                           (##vector-ref
                                            _%__splice2292622927%_
                                            '1))
                                          (_%$%target1699117042%_
                                           (##vector-ref
                                            _%__splice2292622927%_
                                            '0)))
                                      (if (gx#stx-null? _%$%tl1699317045%_)
                                          (_%__match2298622987%_
                                           _%$%e1698217012%_
                                           _%$%hd1698317016%_
                                           _%$%tl1698417019%_
                                           _%$%e1698517022%_
                                           _%$%hd1698617026%_
                                           _%$%tl1698717029%_
                                           _%$%e1698817032%_
                                           _%$%hd1698917036%_
                                           _%$%tl1699017039%_
                                           _%__splice2292622927%_
                                           _%$%target1699117042%_
                                           _%$%tl1699317045%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g1695617005%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1695617005%_)))))
                          (let () (declare (not safe)) (_%$%g1695617005%_)))))
                   (_%__match2296022961%_
                    (lambda (_%$%e1696017109%_
                             _%$%hd1696117113%_
                             _%$%tl1696217116%_
                             _%$%e1696317119%_
                             _%$%hd1696417123%_
                             _%$%tl1696517126%_
                             _%$%e1696617129%_
                             _%$%e1696717133%_
                             _%$%hd1696817137%_
                             _%$%tl1696917140%_
                             _%__splice2292222923%_
                             _%$%target1697017143%_
                             _%$%tl1697217146%_)
                      (letrec ((_%$%loop1697317149%_
                                (lambda (_%$%hd1697117153%_
                                         _%$%datum1697717156%_)
                                  (if (gx#stx-pair? _%$%hd1697117153%_)
                                      (let ((_%$%e1697417158%_
                                             (gx#syntax-e _%$%hd1697117153%_)))
                                        (let ((_%$%lp-tl1697617165%_
                                               (##cdr _%$%e1697417158%_))
                                              (_%$%lp-hd1697517162%_
                                               (##car _%$%e1697417158%_)))
                                          (let ((__tmp24063
                                                 (cons _%$%lp-hd1697517162%_
                                                       _%$%datum1697717156%_)))
                                            (declare (not safe))
                                            (_%$%loop1697317149%_
                                             _%$%lp-tl1697617165%_
                                             __tmp24063))))
                                      (let ((_%$%datum1697817168%_
                                             (reverse _%$%datum1697717156%_)))
                                        (_%__kont2292022921%_
                                         _%$%datum1697817168%_
                                         _%$%hd1696817137%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1697317149%_
                           _%$%target1697017143%_
                           '()))))))
              (if (gx#stx-pair? _%__stx2291722919%_)
                  (let ((_%$%e1696017109%_ (gx#syntax-e _%__stx2291722919%_)))
                    (let ((_%$%tl1696217116%_ (##cdr _%$%e1696017109%_))
                          (_%$%hd1696117113%_ (##car _%$%e1696017109%_)))
                      (if (gx#stx-pair? _%$%tl1696217116%_)
                          (let ((_%$%e1696317119%_
                                 (gx#syntax-e _%$%tl1696217116%_)))
                            (let ((_%$%tl1696517126%_
                                   (##cdr _%$%e1696317119%_))
                                  (_%$%hd1696417123%_
                                   (##car _%$%e1696317119%_)))
                              (if (gx#stx-datum? _%$%hd1696417123%_)
                                  (let ((_%$%e1696617129%_
                                         (gx#stx-e _%$%hd1696417123%_)))
                                    (if (equal? _%$%e1696617129%_ '#f)
                                        (if (gx#stx-pair? _%$%tl1696517126%_)
                                            (let ((_%$%e1696717133%_
                                                   (gx#syntax-e
                                                    _%$%tl1696517126%_)))
                                              (let ((_%$%tl1696917140%_
                                                     (##cdr _%$%e1696717133%_))
                                                    (_%$%hd1696817137%_
                                                     (##car _%$%e1696717133%_)))
                                                (if (gx#stx-pair/null?
                                                     _%$%tl1696917140%_)
                                                    (let ((_%__splice2292222923%_
                                                           (gx#syntax-split-splice->vector
                                                            _%$%tl1696917140%_
                                                            '0)))
                                                      (let ((_%$%tl1697217146%_
                                                             (##vector-ref
                                                              _%__splice2292222923%_
                                                              '1))
                                                            (_%$%target1697017143%_
                                                             (##vector-ref
                                                              _%__splice2292222923%_
                                                              '0)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1697217146%_)
                                                            (_%__match2296022961%_
                                                             _%$%e1696017109%_
                                                             _%$%hd1696117113%_
                                                             _%$%tl1696217116%_
                                                             _%$%e1696317119%_
                                                             _%$%hd1696417123%_
                                                             _%$%tl1696517126%_
                                                             _%$%e1696617129%_
                                                             _%$%e1696717133%_
                                                             _%$%hd1696817137%_
                                                             _%$%tl1696917140%_
                                                             _%__splice2292222923%_
                                                             _%$%target1697017143%_
                                                             _%$%tl1697217146%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g1695617005%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1695617005%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1695617005%_)))
                                        (_%__match2297222973%_
                                         _%$%e1696017109%_
                                         _%$%hd1696117113%_
                                         _%$%tl1696217116%_
                                         _%$%e1696317119%_
                                         _%$%hd1696417123%_
                                         _%$%tl1696517126%_)))
                                  (_%__match2297222973%_
                                   _%$%e1696017109%_
                                   _%$%hd1696117113%_
                                   _%$%tl1696217116%_
                                   _%$%e1696317119%_
                                   _%$%hd1696417123%_
                                   _%$%tl1696517126%_))))
                          (let () (declare (not safe)) (_%$%g1695617005%_)))))
                  (let () (declare (not safe)) (_%$%g1695617005%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#~template|
      (lambda (_%$stx17207%_)
        (let* ((_%__stx2298922991%_ _%$stx17207%_)
               (_%$%g1721517332%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2298922991%_))))
          (let ((_%__kont2299222993%_
                 (lambda (_%$%g1721717810%_) _%$%g1721717810%_))
                (_%__kont2299422995%_
                 (lambda (_%$%g1723017745%_)
                   (cons (gx#datum->syntax '#f 'string-template)
                         _%$%g1723017745%_)))
                (_%__kont2299622997%_
                 (lambda (_%$%g1724417663%_ _%$%g1724517665%_)
                   (cons (gx#datum->syntax '#f 'string-template)
                         (foldr (lambda (_%$%g1768517688%_ _%$%g1768617691%_)
                                  (cons _%$%g1768517688%_ _%$%g1768617691%_))
                                (cons _%$%g1724417663%_ '())
                                _%$%g1724517665%_))))
                (_%__kont2300023001%_
                 (lambda (_%$%g1726717548%_
                          _%$%g1726817550%_
                          _%$%g1726917551%_
                          _%$%g1727017552%_
                          _%$%g1727117553%_)
                   (cons _%$%g1727117553%_
                         (cons (foldr (lambda (_%$%g1757917582%_
                                               _%$%g1758017585%_)
                                        (cons _%$%g1757917582%_
                                              _%$%g1758017585%_))
                                      (cons _%$%g1726817550%_ '())
                                      _%$%g1727017552%_)
                               (cons _%$%g1726917551%_ _%$%g1726717548%_)))))
                (_%__kont2300423005%_
                 (lambda (_%$%g1729717417%_
                          _%$%g1729817419%_
                          _%$%g1729917420%_
                          _%$%g1730017421%_
                          _%$%g1730117422%_
                          _%$%g1730217423%_)
                   (cons _%$%g1730217423%_
                         (cons (foldr (lambda (_%$%g1745017453%_
                                               _%$%g1745117456%_)
                                        (cons _%$%g1745017453%_
                                              _%$%g1745117456%_))
                                      (cons _%$%g1730017421%_
                                            (cons _%$%g1729817419%_ '()))
                                      _%$%g1730117422%_)
                               (cons _%$%g1729917420%_ _%$%g1729717417%_))))))
            (let* ((_%__match2313223133%_
                    (lambda (_%$%e1730317339%_
                             _%$%hd1730417343%_
                             _%$%tl1730517346%_
                             _%$%e1730617349%_
                             _%$%hd1730717353%_
                             _%$%tl1730817356%_
                             _%__splice2300623007%_
                             _%$%target1730917359%_
                             _%$%tl1731117362%_)
                      (letrec ((_%$%loop1731217365%_
                                (lambda (_%$%hd1731017369%_
                                         _%$%part1731617372%_)
                                  (if (gx#stx-pair? _%$%hd1731017369%_)
                                      (let ((_%$%e1731317374%_
                                             (gx#syntax-e _%$%hd1731017369%_)))
                                        (let ((_%$%lp-tl1731517381%_
                                               (##cdr _%$%e1731317374%_))
                                              (_%$%lp-hd1731417378%_
                                               (##car _%$%e1731317374%_)))
                                          (let ((__tmp24064
                                                 (cons _%$%lp-hd1731417378%_
                                                       _%$%part1731617372%_)))
                                            (declare (not safe))
                                            (_%$%loop1731217365%_
                                             _%$%lp-tl1731517381%_
                                             __tmp24064))))
                                      (let ((_%$%part1731717384%_
                                             (reverse _%$%part1731617372%_)))
                                        (if (gx#stx-pair? _%$%tl1730817356%_)
                                            (let ((_%$%e1731817387%_
                                                   (gx#syntax-e
                                                    _%$%tl1730817356%_)))
                                              (let ((_%$%tl1732017394%_
                                                     (##cdr _%$%e1731817387%_))
                                                    (_%$%hd1731917391%_
                                                     (##car _%$%e1731817387%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1731917391%_)
                                                    (let ((_%$%e1732117397%_
                                                           (gx#syntax-e
                                                            _%$%hd1731917391%_)))
                                                      (let ((_%$%tl1732317404%_
                                                             (##cdr _%$%e1732117397%_))
                                                            (_%$%hd1732217401%_
                                                             (##car _%$%e1732117397%_)))
                                                        (if (gx#stx-pair?
                                                             _%$%tl1732017394%_)
                                                            (let ((_%$%e1732417407%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#syntax-e _%$%tl1732017394%_)))
                      (let ((_%$%tl1732617414%_ (##cdr _%$%e1732417407%_))
                            (_%$%hd1732517411%_ (##car _%$%e1732417407%_)))
                        (_%__kont2300423005%_
                         _%$%tl1732617414%_
                         _%$%hd1732517411%_
                         _%$%tl1732317404%_
                         _%$%hd1732217401%_
                         _%$%part1731717384%_
                         _%$%hd1730417343%_)))
                    (let () (declare (not safe)) (_%$%g1721517332%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g1721517332%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g1721517332%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1731217365%_ _%$%target1730917359%_ '())))))
                   (_%__match2311223113%_
                    (lambda (_%$%e1727217466%_
                             _%$%hd1727317470%_
                             _%$%tl1727417473%_
                             _%$%e1727517476%_
                             _%$%hd1727617480%_
                             _%$%tl1727717483%_
                             _%__splice2300223003%_
                             _%$%target1727817486%_
                             _%$%tl1728017489%_)
                      (letrec ((_%$%loop1728117492%_
                                (lambda (_%$%hd1727917496%_
                                         _%$%part1728517499%_)
                                  (if (gx#stx-pair? _%$%hd1727917496%_)
                                      (let ((_%$%e1728217501%_
                                             (gx#syntax-e _%$%hd1727917496%_)))
                                        (let ((_%$%lp-tl1728417508%_
                                               (##cdr _%$%e1728217501%_))
                                              (_%$%lp-hd1728317505%_
                                               (##car _%$%e1728217501%_)))
                                          (let ((__tmp24065
                                                 (cons _%$%lp-hd1728317505%_
                                                       _%$%part1728517499%_)))
                                            (declare (not safe))
                                            (_%$%loop1728117492%_
                                             _%$%lp-tl1728417508%_
                                             __tmp24065))))
                                      (let ((_%$%part1728617511%_
                                             (reverse _%$%part1728517499%_)))
                                        (if (gx#stx-pair? _%$%tl1727717483%_)
                                            (let ((_%$%e1728717514%_
                                                   (gx#syntax-e
                                                    _%$%tl1727717483%_)))
                                              (let ((_%$%tl1728917521%_
                                                     (##cdr _%$%e1728717514%_))
                                                    (_%$%hd1728817518%_
                                                     (##car _%$%e1728717514%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1728817518%_)
                                                    (let ((_%$%e1729017524%_
                                                           (gx#syntax-e
                                                            _%$%hd1728817518%_)))
                                                      (let ((_%$%tl1729217531%_
                                                             (##cdr _%$%e1729017524%_))
                                                            (_%$%hd1729117528%_
                                                             (##car _%$%e1729017524%_)))
                                                        (if (gx#stx-datum?
                                                             _%$%hd1729117528%_)
                                                            (let ((_%$%e1729317534%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gx#stx-e _%$%hd1729117528%_)))
                      (if (equal? _%$%e1729317534%_ '"")
                          (if (gx#stx-pair? _%$%tl1728917521%_)
                              (let ((_%$%e1729417538%_
                                     (gx#syntax-e _%$%tl1728917521%_)))
                                (let ((_%$%tl1729617545%_
                                       (##cdr _%$%e1729417538%_))
                                      (_%$%hd1729517542%_
                                       (##car _%$%e1729417538%_)))
                                  (_%__kont2300023001%_
                                   _%$%tl1729617545%_
                                   _%$%hd1729517542%_
                                   _%$%tl1729217531%_
                                   _%$%part1728617511%_
                                   _%$%hd1727317470%_)))
                              (_%__match2313223133%_
                               _%$%e1727217466%_
                               _%$%hd1727317470%_
                               _%$%tl1727417473%_
                               _%$%e1727517476%_
                               _%$%hd1727617480%_
                               _%$%tl1727717483%_
                               _%__splice2300223003%_
                               _%$%target1727817486%_
                               _%$%tl1728017489%_))
                          (_%__match2313223133%_
                           _%$%e1727217466%_
                           _%$%hd1727317470%_
                           _%$%tl1727417473%_
                           _%$%e1727517476%_
                           _%$%hd1727617480%_
                           _%$%tl1727717483%_
                           _%__splice2300223003%_
                           _%$%target1727817486%_
                           _%$%tl1728017489%_)))
                    (_%__match2313223133%_
                     _%$%e1727217466%_
                     _%$%hd1727317470%_
                     _%$%tl1727417473%_
                     _%$%e1727517476%_
                     _%$%hd1727617480%_
                     _%$%tl1727717483%_
                     _%__splice2300223003%_
                     _%$%target1727817486%_
                     _%$%tl1728017489%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match2313223133%_
                                                     _%$%e1727217466%_
                                                     _%$%hd1727317470%_
                                                     _%$%tl1727417473%_
                                                     _%$%e1727517476%_
                                                     _%$%hd1727617480%_
                                                     _%$%tl1727717483%_
                                                     _%__splice2300223003%_
                                                     _%$%target1727817486%_
                                                     _%$%tl1728017489%_))))
                                            (_%__match2313223133%_
                                             _%$%e1727217466%_
                                             _%$%hd1727317470%_
                                             _%$%tl1727417473%_
                                             _%$%e1727517476%_
                                             _%$%hd1727617480%_
                                             _%$%tl1727717483%_
                                             _%__splice2300223003%_
                                             _%$%target1727817486%_
                                             _%$%tl1728017489%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1728117492%_ _%$%target1727817486%_ '())))))
                   (_%__match2309223093%_
                    (lambda (_%$%e1724617595%_
                             _%$%hd1724717599%_
                             _%$%tl1724817602%_
                             _%$%e1724917605%_
                             _%$%hd1725017609%_
                             _%$%tl1725117612%_
                             _%__splice2299822999%_
                             _%$%target1725217615%_
                             _%$%tl1725417618%_)
                      (letrec ((_%$%loop1725517621%_
                                (lambda (_%$%hd1725317625%_
                                         _%$%part1725917628%_)
                                  (if (gx#stx-pair? _%$%hd1725317625%_)
                                      (let ((_%$%e1725617630%_
                                             (gx#syntax-e _%$%hd1725317625%_)))
                                        (let ((_%$%lp-tl1725817637%_
                                               (##cdr _%$%e1725617630%_))
                                              (_%$%lp-hd1725717634%_
                                               (##car _%$%e1725617630%_)))
                                          (let ((__tmp24066
                                                 (cons _%$%lp-hd1725717634%_
                                                       _%$%part1725917628%_)))
                                            (declare (not safe))
                                            (_%$%loop1725517621%_
                                             _%$%lp-tl1725817637%_
                                             __tmp24066))))
                                      (let ((_%$%part1726017640%_
                                             (reverse _%$%part1725917628%_)))
                                        (if (gx#stx-pair? _%$%tl1725117612%_)
                                            (let ((_%$%e1726117643%_
                                                   (gx#syntax-e
                                                    _%$%tl1725117612%_)))
                                              (let ((_%$%tl1726317650%_
                                                     (##cdr _%$%e1726117643%_))
                                                    (_%$%hd1726217647%_
                                                     (##car _%$%e1726117643%_)))
                                                (if (gx#stx-pair?
                                                     _%$%hd1726217647%_)
                                                    (let ((_%$%e1726417653%_
                                                           (gx#syntax-e
                                                            _%$%hd1726217647%_)))
                                                      (let ((_%$%tl1726617660%_
                                                             (##cdr _%$%e1726417653%_))
                                                            (_%$%hd1726517657%_
                                                             (##car _%$%e1726417653%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl1726617660%_)
                                                            (if (gx#stx-null?
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl1726317650%_)
                        (_%__kont2299622997%_
                         _%$%hd1726517657%_
                         _%$%part1726017640%_)
                        (_%__match2311223113%_
                         _%$%e1724617595%_
                         _%$%hd1724717599%_
                         _%$%tl1724817602%_
                         _%$%e1724917605%_
                         _%$%hd1725017609%_
                         _%$%tl1725117612%_
                         _%__splice2299822999%_
                         _%$%target1725217615%_
                         _%$%tl1725417618%_))
                    (_%__match2311223113%_
                     _%$%e1724617595%_
                     _%$%hd1724717599%_
                     _%$%tl1724817602%_
                     _%$%e1724917605%_
                     _%$%hd1725017609%_
                     _%$%tl1725117612%_
                     _%__splice2299822999%_
                     _%$%target1725217615%_
                     _%$%tl1725417618%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match2311223113%_
                                                     _%$%e1724617595%_
                                                     _%$%hd1724717599%_
                                                     _%$%tl1724817602%_
                                                     _%$%e1724917605%_
                                                     _%$%hd1725017609%_
                                                     _%$%tl1725117612%_
                                                     _%__splice2299822999%_
                                                     _%$%target1725217615%_
                                                     _%$%tl1725417618%_))))
                                            (_%__match2311223113%_
                                             _%$%e1724617595%_
                                             _%$%hd1724717599%_
                                             _%$%tl1724817602%_
                                             _%$%e1724917605%_
                                             _%$%hd1725017609%_
                                             _%$%tl1725117612%_
                                             _%__splice2299822999%_
                                             _%$%target1725217615%_
                                             _%$%tl1725417618%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop1725517621%_ _%$%target1725217615%_ '())))))
                   (_%__match2308423085%_
                    (lambda (_%$%e1724617595%_
                             _%$%hd1724717599%_
                             _%$%tl1724817602%_
                             _%$%e1724917605%_
                             _%$%hd1725017609%_
                             _%$%tl1725117612%_)
                      (if (gx#stx-pair/null? _%$%hd1725017609%_)
                          (let ((_%__splice2299822999%_
                                 (gx#syntax-split-splice->vector
                                  _%$%hd1725017609%_
                                  '0)))
                            (let ((_%$%tl1725417618%_
                                   (##vector-ref _%__splice2299822999%_ '1))
                                  (_%$%target1725217615%_
                                   (##vector-ref _%__splice2299822999%_ '0)))
                              (if (gx#stx-null? _%$%tl1725417618%_)
                                  (_%__match2309223093%_
                                   _%$%e1724617595%_
                                   _%$%hd1724717599%_
                                   _%$%tl1724817602%_
                                   _%$%e1724917605%_
                                   _%$%hd1725017609%_
                                   _%$%tl1725117612%_
                                   _%__splice2299822999%_
                                   _%$%target1725217615%_
                                   _%$%tl1725417618%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g1721517332%_)))))
                          (let () (declare (not safe)) (_%$%g1721517332%_)))))
                   (_%__match2306223063%_
                    (lambda (_%$%e1723117701%_
                             _%$%hd1723217705%_
                             _%$%tl1723317708%_
                             _%$%e1723417711%_
                             _%$%hd1723517715%_
                             _%$%tl1723617718%_
                             _%$%e1723717721%_
                             _%$%hd1723817725%_
                             _%$%tl1723917728%_
                             _%$%e1724017731%_
                             _%$%hd1724117735%_
                             _%$%tl1724217738%_)
                      (if (gx#stx-datum? _%$%hd1724117735%_)
                          (let ((_%$%e1724317741%_
                                 (gx#stx-e _%$%hd1724117735%_)))
                            (if (equal? _%$%e1724317741%_ '"")
                                (if (gx#stx-null? _%$%tl1724217738%_)
                                    (if (gx#stx-null? _%$%tl1723917728%_)
                                        (_%__kont2299422995%_
                                         _%$%hd1723517715%_)
                                        (_%__match2308423085%_
                                         _%$%e1723117701%_
                                         _%$%hd1723217705%_
                                         _%$%tl1723317708%_
                                         _%$%e1723417711%_
                                         _%$%hd1723517715%_
                                         _%$%tl1723617718%_))
                                    (_%__match2308423085%_
                                     _%$%e1723117701%_
                                     _%$%hd1723217705%_
                                     _%$%tl1723317708%_
                                     _%$%e1723417711%_
                                     _%$%hd1723517715%_
                                     _%$%tl1723617718%_))
                                (_%__match2308423085%_
                                 _%$%e1723117701%_
                                 _%$%hd1723217705%_
                                 _%$%tl1723317708%_
                                 _%$%e1723417711%_
                                 _%$%hd1723517715%_
                                 _%$%tl1723617718%_)))
                          (_%__match2308423085%_
                           _%$%e1723117701%_
                           _%$%hd1723217705%_
                           _%$%tl1723317708%_
                           _%$%e1723417711%_
                           _%$%hd1723517715%_
                           _%$%tl1723617718%_))))
                   (_%__match2305023051%_
                    (lambda (_%$%e1723117701%_
                             _%$%hd1723217705%_
                             _%$%tl1723317708%_
                             _%$%e1723417711%_
                             _%$%hd1723517715%_
                             _%$%tl1723617718%_)
                      (if (gx#stx-pair? _%$%tl1723617718%_)
                          (let ((_%$%e1723717721%_
                                 (gx#syntax-e _%$%tl1723617718%_)))
                            (let ((_%$%tl1723917728%_
                                   (##cdr _%$%e1723717721%_))
                                  (_%$%hd1723817725%_
                                   (##car _%$%e1723717721%_)))
                              (if (gx#stx-pair? _%$%hd1723817725%_)
                                  (let ((_%$%e1724017731%_
                                         (gx#syntax-e _%$%hd1723817725%_)))
                                    (let ((_%$%tl1724217738%_
                                           (##cdr _%$%e1724017731%_))
                                          (_%$%hd1724117735%_
                                           (##car _%$%e1724017731%_)))
                                      (if (gx#stx-datum? _%$%hd1724117735%_)
                                          (let ((_%$%e1724317741%_
                                                 (gx#stx-e
                                                  _%$%hd1724117735%_)))
                                            (if (equal? _%$%e1724317741%_ '"")
                                                (if (gx#stx-null?
                                                     _%$%tl1724217738%_)
                                                    (if (gx#stx-null?
                                                         _%$%tl1723917728%_)
                                                        (_%__kont2299422995%_
                                                         _%$%hd1723517715%_)
                                                        (_%__match2308423085%_
                                                         _%$%e1723117701%_
                                                         _%$%hd1723217705%_
                                                         _%$%tl1723317708%_
                                                         _%$%e1723417711%_
                                                         _%$%hd1723517715%_
                                                         _%$%tl1723617718%_))
                                                    (_%__match2308423085%_
                                                     _%$%e1723117701%_
                                                     _%$%hd1723217705%_
                                                     _%$%tl1723317708%_
                                                     _%$%e1723417711%_
                                                     _%$%hd1723517715%_
                                                     _%$%tl1723617718%_))
                                                (_%__match2308423085%_
                                                 _%$%e1723117701%_
                                                 _%$%hd1723217705%_
                                                 _%$%tl1723317708%_
                                                 _%$%e1723417711%_
                                                 _%$%hd1723517715%_
                                                 _%$%tl1723617718%_)))
                                          (_%__match2308423085%_
                                           _%$%e1723117701%_
                                           _%$%hd1723217705%_
                                           _%$%tl1723317708%_
                                           _%$%e1723417711%_
                                           _%$%hd1723517715%_
                                           _%$%tl1723617718%_))))
                                  (_%__match2308423085%_
                                   _%$%e1723117701%_
                                   _%$%hd1723217705%_
                                   _%$%tl1723317708%_
                                   _%$%e1723417711%_
                                   _%$%hd1723517715%_
                                   _%$%tl1723617718%_))))
                          (_%__match2308423085%_
                           _%$%e1723117701%_
                           _%$%hd1723217705%_
                           _%$%tl1723317708%_
                           _%$%e1723417711%_
                           _%$%hd1723517715%_
                           _%$%tl1723617718%_)))))
              (if (gx#stx-pair? _%__stx2298922991%_)
                  (let ((_%$%e1721817770%_ (gx#syntax-e _%__stx2298922991%_)))
                    (let ((_%$%tl1722017777%_ (##cdr _%$%e1721817770%_))
                          (_%$%hd1721917774%_ (##car _%$%e1721817770%_)))
                      (if (gx#stx-pair? _%$%tl1722017777%_)
                          (let ((_%$%e1722117780%_
                                 (gx#syntax-e _%$%tl1722017777%_)))
                            (let ((_%$%tl1722317787%_
                                   (##cdr _%$%e1722117780%_))
                                  (_%$%hd1722217784%_
                                   (##car _%$%e1722117780%_)))
                              (if (gx#stx-null? _%$%hd1722217784%_)
                                  (if (gx#stx-pair? _%$%tl1722317787%_)
                                      (let ((_%$%e1722417790%_
                                             (gx#syntax-e _%$%tl1722317787%_)))
                                        (let ((_%$%tl1722617797%_
                                               (##cdr _%$%e1722417790%_))
                                              (_%$%hd1722517794%_
                                               (##car _%$%e1722417790%_)))
                                          (if (gx#stx-pair? _%$%hd1722517794%_)
                                              (let ((_%$%e1722717800%_
                                                     (gx#syntax-e
                                                      _%$%hd1722517794%_)))
                                                (let ((_%$%tl1722917807%_
                                                       (##cdr _%$%e1722717800%_))
                                                      (_%$%hd1722817804%_
                                                       (##car _%$%e1722717800%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl1722917807%_)
                                                      (if (gx#stx-null?
                                                           _%$%tl1722617797%_)
                                                          (_%__kont2299222993%_
                                                           _%$%hd1722817804%_)
                                                          (_%__match2306223063%_
                                                           _%$%e1721817770%_
                                                           _%$%hd1721917774%_
                                                           _%$%tl1722017777%_
                                                           _%$%e1722117780%_
                                                           _%$%hd1722217784%_
                                                           _%$%tl1722317787%_
                                                           _%$%e1722417790%_
                                                           _%$%hd1722517794%_
                                                           _%$%tl1722617797%_
                                                           _%$%e1722717800%_
                                                           _%$%hd1722817804%_
                                                           _%$%tl1722917807%_))
                                                      (_%__match2306223063%_
                                                       _%$%e1721817770%_
                                                       _%$%hd1721917774%_
                                                       _%$%tl1722017777%_
                                                       _%$%e1722117780%_
                                                       _%$%hd1722217784%_
                                                       _%$%tl1722317787%_
                                                       _%$%e1722417790%_
                                                       _%$%hd1722517794%_
                                                       _%$%tl1722617797%_
                                                       _%$%e1722717800%_
                                                       _%$%hd1722817804%_
                                                       _%$%tl1722917807%_))))
                                              (_%__match2308423085%_
                                               _%$%e1721817770%_
                                               _%$%hd1721917774%_
                                               _%$%tl1722017777%_
                                               _%$%e1722117780%_
                                               _%$%hd1722217784%_
                                               _%$%tl1722317787%_))))
                                      (_%__match2308423085%_
                                       _%$%e1721817770%_
                                       _%$%hd1721917774%_
                                       _%$%tl1722017777%_
                                       _%$%e1722117780%_
                                       _%$%hd1722217784%_
                                       _%$%tl1722317787%_))
                                  (_%__match2305023051%_
                                   _%$%e1721817770%_
                                   _%$%hd1721917774%_
                                   _%$%tl1722017777%_
                                   _%$%e1722117780%_
                                   _%$%hd1722217784%_
                                   _%$%tl1722317787%_))))
                          (let () (declare (not safe)) (_%$%g1721517332%_)))))
                  (let () (declare (not safe)) (_%$%g1721517332%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#delay|
      (lambda (_%$stx17834%_)
        (let* ((_%__stx2313523137%_ _%$stx17834%_)
               (_%$%g1784017874%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2313523137%_))))
          (let ((_%__kont2313823139%_
                 (lambda (_%$%g1784218006%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1784218006%_ '()))))
                (_%__kont2314023141%_
                 (lambda (_%$%g1784917962%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1784917962%_ '()))))
                (_%__kont2314223143%_
                 (lambda (_%$%g1786217901%_)
                   (cons (gx#datum->syntax '#f 'make-promise)
                         (cons (cons (gx#datum->syntax '#f 'lambda%)
                                     (cons '() (cons _%$%g1786217901%_ '())))
                               '())))))
            (let* ((_%__match2320223203%_
                    (lambda (_%$%e1786317881%_
                             _%$%hd1786417885%_
                             _%$%tl1786517888%_
                             _%$%e1786617891%_
                             _%$%hd1786717895%_
                             _%$%tl1786817898%_)
                      (if (gx#stx-null? _%$%tl1786817898%_)
                          (_%__kont2314223143%_ _%$%hd1786717895%_)
                          (let () (declare (not safe)) (_%$%g1784017874%_)))))
                   (_%__match2317023171%_
                    (lambda (_%$%e1785017922%_
                             _%$%hd1785117926%_
                             _%$%tl1785217929%_
                             _%$%e1785317932%_
                             _%$%hd1785417936%_
                             _%$%tl1785517939%_)
                      (if (gx#stx-pair? _%$%hd1785417936%_)
                          (let ((_%$%e1785617942%_
                                 (gx#syntax-e _%$%hd1785417936%_)))
                            (let ((_%$%tl1785817949%_
                                   (##cdr _%$%e1785617942%_))
                                  (_%$%hd1785717946%_
                                   (##car _%$%e1785617942%_)))
                              (if (gx#identifier? _%$%hd1785717946%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24067_|
                                       _%$%hd1785717946%_)
                                      (if (gx#stx-pair? _%$%tl1785817949%_)
                                          (let ((_%$%e1785917952%_
                                                 (gx#syntax-e
                                                  _%$%tl1785817949%_)))
                                            (let ((_%$%tl1786117959%_
                                                   (##cdr _%$%e1785917952%_))
                                                  (_%$%hd1786017956%_
                                                   (##car _%$%e1785917952%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1786117959%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1785517939%_)
                                                      (_%__kont2314023141%_
                                                       _%$%hd1786017956%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g1784017874%_)))
                                                  (_%__match2320223203%_
                                                   _%$%e1785017922%_
                                                   _%$%hd1785117926%_
                                                   _%$%tl1785217929%_
                                                   _%$%e1785317932%_
                                                   _%$%hd1785417936%_
                                                   _%$%tl1785517939%_))))
                                          (_%__match2320223203%_
                                           _%$%e1785017922%_
                                           _%$%hd1785117926%_
                                           _%$%tl1785217929%_
                                           _%$%e1785317932%_
                                           _%$%hd1785417936%_
                                           _%$%tl1785517939%_))
                                      (_%__match2320223203%_
                                       _%$%e1785017922%_
                                       _%$%hd1785117926%_
                                       _%$%tl1785217929%_
                                       _%$%e1785317932%_
                                       _%$%hd1785417936%_
                                       _%$%tl1785517939%_))
                                  (_%__match2320223203%_
                                   _%$%e1785017922%_
                                   _%$%hd1785117926%_
                                   _%$%tl1785217929%_
                                   _%$%e1785317932%_
                                   _%$%hd1785417936%_
                                   _%$%tl1785517939%_))))
                          (_%__match2320223203%_
                           _%$%e1785017922%_
                           _%$%hd1785117926%_
                           _%$%tl1785217929%_
                           _%$%e1785317932%_
                           _%$%hd1785417936%_
                           _%$%tl1785517939%_))))
                   (_%__match2315823159%_
                    (lambda (_%$%e1784317986%_
                             _%$%hd1784417990%_
                             _%$%tl1784517993%_
                             _%$%e1784617996%_
                             _%$%hd1784718000%_
                             _%$%tl1784818003%_)
                      (let ((_%$%g1784218006%_ _%$%hd1784718000%_))
                        (if (gx#stx-datum? _%$%g1784218006%_)
                            (_%__kont2313823139%_ _%$%g1784218006%_)
                            (_%__match2317023171%_
                             _%$%e1784317986%_
                             _%$%hd1784417990%_
                             _%$%tl1784517993%_
                             _%$%e1784617996%_
                             _%$%hd1784718000%_
                             _%$%tl1784818003%_))))))
              (if (gx#stx-pair? _%__stx2313523137%_)
                  (let ((_%$%e1784317986%_ (gx#syntax-e _%__stx2313523137%_)))
                    (let ((_%$%tl1784517993%_ (##cdr _%$%e1784317986%_))
                          (_%$%hd1784417990%_ (##car _%$%e1784317986%_)))
                      (if (gx#stx-pair? _%$%tl1784517993%_)
                          (let ((_%$%e1784617996%_
                                 (gx#syntax-e _%$%tl1784517993%_)))
                            (let ((_%$%tl1784818003%_
                                   (##cdr _%$%e1784617996%_))
                                  (_%$%hd1784718000%_
                                   (##car _%$%e1784617996%_)))
                              (if (gx#stx-null? _%$%tl1784818003%_)
                                  (_%__match2315823159%_
                                   _%$%e1784317986%_
                                   _%$%hd1784417990%_
                                   _%$%tl1784517993%_
                                   _%$%e1784617996%_
                                   _%$%hd1784718000%_
                                   _%$%tl1784818003%_)
                                  (_%__match2317023171%_
                                   _%$%e1784317986%_
                                   _%$%hd1784417990%_
                                   _%$%tl1784517993%_
                                   _%$%e1784617996%_
                                   _%$%hd1784718000%_
                                   _%$%tl1784818003%_))))
                          (let () (declare (not safe)) (_%$%g1784017874%_)))))
                  (let () (declare (not safe)) (_%$%g1784017874%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#delay-atomic|
      (lambda (_%$stx18023%_)
        (let* ((_%__stx2320723209%_ _%$stx18023%_)
               (_%$%g1802918063%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx2320723209%_))))
          (let ((_%__kont2321023211%_
                 (lambda (_%$%g1803118195%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1803118195%_ '()))))
                (_%__kont2321223213%_
                 (lambda (_%$%g1803818151%_)
                   (cons (gx#datum->syntax '#f 'quote)
                         (cons _%$%g1803818151%_ '()))))
                (_%__kont2321423215%_
                 (lambda (_%$%g1805118090%_)
                   (cons (gx#datum->syntax '#f 'make-atomic-promise)
                         (cons (cons (gx#datum->syntax '#f 'lambda%)
                                     (cons '() (cons _%$%g1805118090%_ '())))
                               '())))))
            (let* ((_%__match2327423275%_
                    (lambda (_%$%e1805218070%_
                             _%$%hd1805318074%_
                             _%$%tl1805418077%_
                             _%$%e1805518080%_
                             _%$%hd1805618084%_
                             _%$%tl1805718087%_)
                      (if (gx#stx-null? _%$%tl1805718087%_)
                          (_%__kont2321423215%_ _%$%hd1805618084%_)
                          (let () (declare (not safe)) (_%$%g1802918063%_)))))
                   (_%__match2324223243%_
                    (lambda (_%$%e1803918111%_
                             _%$%hd1804018115%_
                             _%$%tl1804118118%_
                             _%$%e1804218121%_
                             _%$%hd1804318125%_
                             _%$%tl1804418128%_)
                      (if (gx#stx-pair? _%$%hd1804318125%_)
                          (let ((_%$%e1804518131%_
                                 (gx#syntax-e _%$%hd1804318125%_)))
                            (let ((_%$%tl1804718138%_
                                   (##cdr _%$%e1804518131%_))
                                  (_%$%hd1804618135%_
                                   (##car _%$%e1804518131%_)))
                              (if (gx#identifier? _%$%hd1804618135%_)
                                  (if (gx#free-identifier=?
                                       |gerbil/core/sugar~Sugar-2[1]#_g24068_|
                                       _%$%hd1804618135%_)
                                      (if (gx#stx-pair? _%$%tl1804718138%_)
                                          (let ((_%$%e1804818141%_
                                                 (gx#syntax-e
                                                  _%$%tl1804718138%_)))
                                            (let ((_%$%tl1805018148%_
                                                   (##cdr _%$%e1804818141%_))
                                                  (_%$%hd1804918145%_
                                                   (##car _%$%e1804818141%_)))
                                              (if (gx#stx-null?
                                                   _%$%tl1805018148%_)
                                                  (if (gx#stx-null?
                                                       _%$%tl1804418128%_)
                                                      (_%__kont2321223213%_
                                                       _%$%hd1804918145%_)
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g1802918063%_)))
                                                  (_%__match2327423275%_
                                                   _%$%e1803918111%_
                                                   _%$%hd1804018115%_
                                                   _%$%tl1804118118%_
                                                   _%$%e1804218121%_
                                                   _%$%hd1804318125%_
                                                   _%$%tl1804418128%_))))
                                          (_%__match2327423275%_
                                           _%$%e1803918111%_
                                           _%$%hd1804018115%_
                                           _%$%tl1804118118%_
                                           _%$%e1804218121%_
                                           _%$%hd1804318125%_
                                           _%$%tl1804418128%_))
                                      (_%__match2327423275%_
                                       _%$%e1803918111%_
                                       _%$%hd1804018115%_
                                       _%$%tl1804118118%_
                                       _%$%e1804218121%_
                                       _%$%hd1804318125%_
                                       _%$%tl1804418128%_))
                                  (_%__match2327423275%_
                                   _%$%e1803918111%_
                                   _%$%hd1804018115%_
                                   _%$%tl1804118118%_
                                   _%$%e1804218121%_
                                   _%$%hd1804318125%_
                                   _%$%tl1804418128%_))))
                          (_%__match2327423275%_
                           _%$%e1803918111%_
                           _%$%hd1804018115%_
                           _%$%tl1804118118%_
                           _%$%e1804218121%_
                           _%$%hd1804318125%_
                           _%$%tl1804418128%_))))
                   (_%__match2323023231%_
                    (lambda (_%$%e1803218175%_
                             _%$%hd1803318179%_
                             _%$%tl1803418182%_
                             _%$%e1803518185%_
                             _%$%hd1803618189%_
                             _%$%tl1803718192%_)
                      (let ((_%$%g1803118195%_ _%$%hd1803618189%_))
                        (if (gx#stx-datum? _%$%g1803118195%_)
                            (_%__kont2321023211%_ _%$%g1803118195%_)
                            (_%__match2324223243%_
                             _%$%e1803218175%_
                             _%$%hd1803318179%_
                             _%$%tl1803418182%_
                             _%$%e1803518185%_
                             _%$%hd1803618189%_
                             _%$%tl1803718192%_))))))
              (if (gx#stx-pair? _%__stx2320723209%_)
                  (let ((_%$%e1803218175%_ (gx#syntax-e _%__stx2320723209%_)))
                    (let ((_%$%tl1803418182%_ (##cdr _%$%e1803218175%_))
                          (_%$%hd1803318179%_ (##car _%$%e1803218175%_)))
                      (if (gx#stx-pair? _%$%tl1803418182%_)
                          (let ((_%$%e1803518185%_
                                 (gx#syntax-e _%$%tl1803418182%_)))
                            (let ((_%$%tl1803718192%_
                                   (##cdr _%$%e1803518185%_))
                                  (_%$%hd1803618189%_
                                   (##car _%$%e1803518185%_)))
                              (if (gx#stx-null? _%$%tl1803718192%_)
                                  (_%__match2323023231%_
                                   _%$%e1803218175%_
                                   _%$%hd1803318179%_
                                   _%$%tl1803418182%_
                                   _%$%e1803518185%_
                                   _%$%hd1803618189%_
                                   _%$%tl1803718192%_)
                                  (_%__match2324223243%_
                                   _%$%e1803218175%_
                                   _%$%hd1803318179%_
                                   _%$%tl1803418182%_
                                   _%$%e1803518185%_
                                   _%$%hd1803618189%_
                                   _%$%tl1803718192%_))))
                          (let () (declare (not safe)) (_%$%g1802918063%_)))))
                  (let () (declare (not safe)) (_%$%g1802918063%_))))))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#cut|
      (lambda (_%stx18212%_)
        (letrec ((_%generate18215%_
                  (lambda (_%rest18334%_)
                    (let _%lp18337%_ ((_%rest18340%_ _%rest18334%_)
                                      (_%hd18342%_ '())
                                      (_%body18343%_ '()))
                      (let* ((_%__stx2329923301%_ _%rest18340%_)
                             (_%$%g1834618358%_
                              (lambda ()
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx2329923301%_))))
                        (let ((_%__kont2330223303%_
                               (lambda (_%$%g1834818386%_ _%$%g1834918388%_)
                                 (let* ((_%__stx2327923281%_ _%$%g1834918388%_)
                                        (_%$%g1840518412%_
                                         (lambda ()
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx2327923281%_))))
                                   (let ((_%__kont2328223283%_
                                          (lambda ()
                                            (let ((_%arg18448%_ (gx#genident)))
                                              (let ((__tmp24070
                                                     (cons _%arg18448%_
                                                           _%hd18342%_))
                                                    (__tmp24069
                                                     (cons _%arg18448%_
                                                           _%body18343%_)))
                                                (declare (not safe))
                                                (_%lp18337%_
                                                 _%$%g1834818386%_
                                                 __tmp24070
                                                 __tmp24069)))))
                                         (_%__kont2328423285%_
                                          (lambda ()
                                            (if (gx#stx-null?
                                                 _%$%g1834818386%_)
                                                (let ((_%tail18434%_
                                                       (gx#genident)))
                                                  (values (foldl cons
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%tail18434%_
                         _%hd18342%_)
                  (foldl cons (list _%tail18434%_) _%body18343%_)
                  '#t))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"bad syntax; cut ellipsis <...> not in tail position"
                                                 _%stx18212%_
                                                 _%$%g1834918388%_))))
                                         (_%__kont2328623287%_
                                          (lambda ()
                                            (let ((__tmp24071
                                                   (cons _%$%g1834918388%_
                                                         _%body18343%_)))
                                              (declare (not safe))
                                              (_%lp18337%_
                                               _%$%g1834818386%_
                                               _%hd18342%_
                                               __tmp24071)))))
                                     (let ((_%__match2329423295%_
                                            (lambda ()
                                              (if (gx#free-identifier=?
                                                   |gerbil/core/sugar~Sugar-2[1]#_g24072_|
                                                   _%__stx2327923281%_)
                                                  (_%__kont2328423285%_)
                                                  (_%__kont2328623287%_)))))
                                       (if (gx#identifier? _%__stx2327923281%_)
                                           (if (gx#free-identifier=?
                                                |gerbil/core/sugar~Sugar-2[1]#_g24073_|
                                                _%__stx2327923281%_)
                                               (_%__kont2328223283%_)
                                               (_%__match2329423295%_))
                                           (_%__kont2328623287%_)))))))
                              (_%__kont2330423305%_
                               (lambda ()
                                 (values (reverse _%hd18342%_)
                                         (reverse _%body18343%_)
                                         '#f))))
                          (if (gx#stx-pair? _%__stx2329923301%_)
                              (let ((_%$%e1835018376%_
                                     (gx#syntax-e _%__stx2329923301%_)))
                                (let ((_%$%tl1835218383%_
                                       (##cdr _%$%e1835018376%_))
                                      (_%$%hd1835118380%_
                                       (##car _%$%e1835018376%_)))
                                  (_%__kont2330223303%_
                                   _%$%tl1835218383%_
                                   _%$%hd1835118380%_)))
                              (_%__kont2330423305%_))))))))
          (let* ((_%$%g1821818229%_
                  (lambda (_%$%g1821918225%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g1821918225%_)))
                 (_%$%g1821718330%_
                  (lambda (_%$%g1821918233%_)
                    (if (gx#stx-pair? _%$%g1821918233%_)
                        (let ((_%$%e1822118236%_
                               (gx#syntax-e _%$%g1821918233%_)))
                          (let ((_%$%hd1822218240%_ (##car _%$%e1822118236%_))
                                (_%$%tl1822318243%_ (##cdr _%$%e1822118236%_)))
                            (if (and (gx#stx-list? _%$%tl1822318243%_)
                                     (not (gx#stx-null? _%$%tl1822318243%_)))
                                (let ((_g24074_
                                       (let ()
                                         (declare (not safe))
                                         (_%generate18215%_
                                          _%$%tl1822318243%_))))
                                  (begin
                                    (let ((_g24075_
                                           (if (##values? _g24074_)
                                               (##values-length _g24074_)
                                               1)))
                                      (if (not (##fx= _g24075_ 3))
                                          (error "Context expects 3 values"
                                                 _g24075_)))
                                    (let ((_%hd18259%_
                                           (##values-ref _g24074_ 0))
                                          (_%body18261%_
                                           (##values-ref _g24074_ 1))
                                          (_%tail?18262%_
                                           (##values-ref _g24074_ 2)))
                                      (let* ((_%$%g1826418272%_
                                              (lambda (_%$%g1826518268%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g1826518268%_)))
                                             (_%$%g1826318326%_
                                              (lambda (_%$%g1826518276%_)
                                                (let* ((_%$%g1829218300%_
                                                        (lambda (_%$%g1829318296%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g1829318296%_)))
                                                       (_%$%g1829118322%_
                                                        (lambda (_%$%g1829318304%_)
                                                          (if _%tail?18262%_
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'lambda%)
                            (cons _%$%g1826518276%_
                                  (cons (cons (gx#datum->syntax '#f 'apply)
                                              _%$%g1829318304%_)
                                        '())))
                      (cons (gx#datum->syntax '#f 'lambda%)
                            (cons _%$%g1826518276%_
                                  (cons _%$%g1829318304%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g1829118322%_
                                                   _%body18261%_)))))
                                        (declare (not safe))
                                        (_%$%g1826318326%_ _%hd18259%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g1821818229%_ _%$%g1821918233%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g1821818229%_ _%$%g1821918233%_))))))
            (declare (not safe))
            (_%$%g1821718330%_ _%stx18212%_)))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#<>|
      (lambda (_%$stx18460%_)
        (let ((_%$%g1846318470%_
               (lambda (_%$%g1846418466%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g1846418466%_))))
          (declare (not safe))
          (_%$%g1846318470%_ _%$stx18460%_))))
    (define |gerbil/core/sugar~Sugar-2[:0:]#<...>|
      (lambda (_%$stx18474%_)
        (let ((_%$%g1847718484%_
               (lambda (_%$%g1847818480%_)
                 (gx#raise-syntax-error
                  '#f
                  '"Bad syntax; invalid match target"
                  _%$%g1847818480%_))))
          (declare (not safe))
          (_%$%g1847718484%_ _%$stx18474%_))))))
