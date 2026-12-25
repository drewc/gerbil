(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gerbil/core/mop~MOP-1[1]#_g30802_|
    (##structure
     gx#syntax-quote::t
     'quote
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gerbil/core/mop~MOP-1[1]#module-type-id|
      (lambda (_%type-t25665%_)
        (let ((_%ns25668%_
               (gx#module-context-ns (gx#current-expander-context)))
              (_%phi25670%_ (gx#current-expander-phi)))
          (if (fxzero? _%phi25670%_)
              (if _%ns25668%_
                  (gx#stx-identifier
                   _%type-t25665%_
                   _%ns25668%_
                   '"#"
                   _%type-t25665%_
                   '"::t")
                  (gx#stx-identifier _%type-t25665%_ _%type-t25665%_ '"::t"))
              (gx#stx-identifier
               _%type-t25665%_
               (let ((_%$e25674%_ _%ns25668%_))
                 (if _%$e25674%_ _%$e25674%_ '""))
               '"["
               (number->string _%phi25670%_)
               '"]#"
               _%type-t25665%_
               '"::t")))))
    (define |gerbil/core/mop~MOP-1[1]#make-class-type-id|
      (lambda (_%type-t25662%_)
        (if (gx#module-context? (gx#current-expander-context))
            (|gerbil/core/mop~MOP-1[1]#module-type-id| _%type-t25662%_)
            (make-symbol '"__" (gensym (gx#stx-e _%type-t25662%_)) '"::t"))))
    (define |gerbil/core/mop~MOP-1[1]#generate-typedef|
      (lambda (_%stx24097%_ _%struct?24099%_)
        (letrec ((_%wrap24101%_
                  (lambda (_%e-stx25659%_)
                    (gx#stx-wrap-source
                     _%e-stx25659%_
                     (gx#stx-source _%stx24097%_))))
                 (_%slot-name24103%_
                  (lambda (_%slot-spec25576%_)
                    (let* ((_%$%g2557925598%_
                            (lambda (_%$%g2558025594%_)
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g2558025594%_)))
                           (_%$%g2557825655%_
                            (lambda (_%$%g2558025602%_)
                              (if (gx#stx-pair? _%$%g2558025602%_)
                                  (let ((_%$%e2558425605%_
                                         (gx#syntax-e _%$%g2558025602%_)))
                                    (let ((_%$%hd2558525609%_
                                           (##car _%$%e2558425605%_))
                                          (_%$%tl2558625612%_
                                           (##cdr _%$%e2558425605%_)))
                                      (if (gx#stx-pair? _%$%tl2558625612%_)
                                          (let ((_%$%e2558725615%_
                                                 (gx#syntax-e
                                                  _%$%tl2558625612%_)))
                                            (let ((_%$%hd2558825619%_
                                                   (##car _%$%e2558725615%_))
                                                  (_%$%tl2558925622%_
                                                   (##cdr _%$%e2558725615%_)))
                                              (if (gx#stx-pair?
                                                   _%$%tl2558925622%_)
                                                  (let ((_%$%e2559025625%_
                                                         (gx#syntax-e
                                                          _%$%tl2558925622%_)))
                                                    (let ((_%$%hd2559125629%_
                                                           (##car _%$%e2559025625%_))
                                                          (_%$%tl2559225632%_
                                                           (##cdr _%$%e2559025625%_)))
                                                      (if (gx#stx-null?
                                                           _%$%tl2559225632%_)
                                                          _%$%hd2558525609%_
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g2557925598%_
                                                             _%$%g2558025602%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g2557925598%_
                                                     _%$%g2558025602%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g2557925598%_
                                             _%$%g2558025602%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g2557925598%_ _%$%g2558025602%_))))))
                      (declare (not safe))
                      (_%$%g2557825655%_ _%slot-spec25576%_))))
                 (_%class-opt?24104%_
                  (lambda (_%key25573%_)
                    (memq (gx#stx-e _%key25573%_)
                          '(struct:
                            slots:
                            id:
                            name:
                            properties:
                            constructor:
                            final:
                            mixin:
                            metaclass:))))
                 (_%abstract-class?24105%_
                  (lambda (_%props25491%_)
                    (if _%props25491%_
                        (let* ((_%__stx3038230384%_ _%props25491%_)
                               (_%$%g2549525509%_
                                (lambda ()
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx3038230384%_))))
                          (let ((_%__kont3038530386%_
                                 (lambda (_%$%g2549725547%_)
                                   (let ((_%properties25562%_
                                          (gx#syntax->datum
                                           _%$%g2549725547%_)))
                                     (if (or (agetq 'abstract:
                                                    _%properties25562%_)
                                             (agetq 'system:
                                                    _%properties25562%_))
                                         '#t
                                         '#f))))
                                (_%__kont3038730388%_ (lambda () 'unknown)))
                            (if (gx#stx-pair? _%__stx3038230384%_)
                                (let ((_%$%e2549825527%_
                                       (gx#syntax-e _%__stx3038230384%_)))
                                  (let ((_%$%tl2550025534%_
                                         (##cdr _%$%e2549825527%_))
                                        (_%$%hd2549925531%_
                                         (##car _%$%e2549825527%_)))
                                    (if (gx#identifier? _%$%hd2549925531%_)
                                        (if (gx#free-identifier=?
                                             |gerbil/core/mop~MOP-1[1]#_g30802_|
                                             _%$%hd2549925531%_)
                                            (if (gx#stx-pair?
                                                 _%$%tl2550025534%_)
                                                (let ((_%$%e2550125537%_
                                                       (gx#syntax-e
                                                        _%$%tl2550025534%_)))
                                                  (let ((_%$%tl2550325544%_
                                                         (##cdr _%$%e2550125537%_))
                                                        (_%$%hd2550225541%_
                                                         (##car _%$%e2550125537%_)))
                                                    (if (gx#stx-null?
                                                         _%$%tl2550325544%_)
                                                        (_%__kont3038530386%_
                                                         _%$%hd2550225541%_)
                                                        (_%__kont3038730388%_))))
                                                (_%__kont3038730388%_))
                                            (_%__kont3038730388%_))
                                        (_%__kont3038730388%_))))
                                (_%__kont3038730388%_))))
                        '#f))))
          (let* ((_%$%g2410724134%_
                  (lambda (_%$%g2410824130%_)
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g2410824130%_)))
                 (_%$%g2410625487%_
                  (lambda (_%$%g2410824138%_)
                    (if (gx#stx-pair? _%$%g2410824138%_)
                        (let ((_%$%e2411424141%_
                               (gx#syntax-e _%$%g2410824138%_)))
                          (let ((_%$%hd2411524145%_ (##car _%$%e2411424141%_))
                                (_%$%tl2411624148%_ (##cdr _%$%e2411424141%_)))
                            (if (gx#stx-pair? _%$%tl2411624148%_)
                                (let ((_%$%e2411724151%_
                                       (gx#syntax-e _%$%tl2411624148%_)))
                                  (let ((_%$%hd2411824155%_
                                         (##car _%$%e2411724151%_))
                                        (_%$%tl2411924158%_
                                         (##cdr _%$%e2411724151%_)))
                                    (if (gx#stx-pair? _%$%tl2411924158%_)
                                        (let ((_%$%e2412024161%_
                                               (gx#syntax-e
                                                _%$%tl2411924158%_)))
                                          (let ((_%$%hd2412124165%_
                                                 (##car _%$%e2412024161%_))
                                                (_%$%tl2412224168%_
                                                 (##cdr _%$%e2412024161%_)))
                                            (if (gx#stx-pair?
                                                 _%$%tl2412224168%_)
                                                (let ((_%$%e2412324171%_
                                                       (gx#syntax-e
                                                        _%$%tl2412224168%_)))
                                                  (let ((_%$%hd2412424175%_
                                                         (##car _%$%e2412324171%_))
                                                        (_%$%tl2412524178%_
                                                         (##cdr _%$%e2412324171%_)))
                                                    (if (gx#stx-pair?
                                                         _%$%tl2412524178%_)
                                                        (let ((_%$%e2412624181%_
                                                               (gx#syntax-e
                                                                _%$%tl2412524178%_)))
                                                          (let ((_%$%hd2412724185%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2412624181%_))
                        (_%$%tl2412824188%_ (##cdr _%$%e2412624181%_)))
                    (if (and (gx#identifier? _%$%hd2411824155%_)
                             (gx#identifier-list? _%$%hd2412124165%_)
                             (or (gx#identifier? _%$%hd2412424175%_)
                                 (gx#stx-false? _%$%hd2412424175%_))
                             (gx#identifier? _%$%hd2412724185%_)
                             (gx#stx-plist?
                              _%$%tl2412824188%_
                              _%class-opt?24104%_))
                        (let* ((_%struct?24236%_
                                (let ((_%$e24226%_ _%struct?24099%_))
                                  (if _%$e24226%_
                                      _%$e24226%_
                                      (let ((_%$e24230%_
                                             (gx#stx-getq
                                              'struct:
                                              _%$%tl2412824188%_)))
                                        (if _%$e24230%_
                                            (gx#stx-e _%$e24230%_)
                                            '#f)))))
                               (_%slots24243%_
                                (let ((_%$e24239%_
                                       (gx#stx-getq
                                        'slots:
                                        _%$%tl2412824188%_)))
                                  (if _%$e24239%_ _%$e24239%_ '())))
                               (_%mixin-slots24250%_
                                (let ((_%$e24246%_
                                       (gx#stx-getq
                                        'mixin:
                                        _%$%tl2412824188%_)))
                                  (if _%$e24246%_ _%$e24246%_ '())))
                               (_%accessible-slots24253%_
                                (append (gx#syntax->list _%slots24243%_)
                                        (gx#syntax->list
                                         _%mixin-slots24250%_)))
                               (_%metaclass24256%_
                                (gx#stx-getq 'metaclass: _%$%tl2412824188%_))
                               (_%$%g2425924276%_
                                (lambda (_%$%g2426024272%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2426024272%_)))
                               (_%$%g2425825483%_
                                (lambda (_%$%g2426024280%_)
                                  (if (gx#stx-pair/null? _%$%g2426024280%_)
                                      (let ((_g30803_
                                             (gx#syntax-split-splice
                                              _%$%g2426024280%_
                                              '0)))
                                        (begin
                                          (let ((_g30804_
                                                 (if (##values? _g30803_)
                                                     (##values-length _g30803_)
                                                     1)))
                                            (if (not (##fx= _g30804_ 2))
                                                (error "Context expects 2 values"
                                                       _g30804_)))
                                          (let ((_%$%target2426224283%_
                                                 (##values-ref _g30803_ 0))
                                                (_%$%tl2426424286%_
                                                 (##values-ref _g30803_ 1)))
                                            (if (gx#stx-null?
                                                 _%$%tl2426424286%_)
                                                (letrec ((_%$%loop2426524289%_
                                                          (lambda (_%$%hd2426324293%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%slot2426924296%_)
                    (if (gx#stx-pair? _%$%hd2426324293%_)
                        (let ((_%$%e2426624298%_
                               (gx#syntax-e _%$%hd2426324293%_)))
                          (let ((_%$%lp-hd2426724302%_
                                 (##car _%$%e2426624298%_))
                                (_%$%lp-tl2426824305%_
                                 (##cdr _%$%e2426624298%_)))
                            (let ((__tmp30805
                                   (cons _%$%lp-hd2426724302%_
                                         _%$%slot2426924296%_)))
                              (declare (not safe))
                              (_%$%loop2426524289%_
                               _%$%lp-tl2426824305%_
                               __tmp30805))))
                        (let* ((_%$%slot2427024308%_
                                (reverse _%$%slot2426924296%_))
                               (_%$%g2433224340%_
                                (lambda (_%$%g2433324336%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2433324336%_)))
                               (_%$%g2433125479%_
                                (lambda (_%$%g2433324344%_)
                                  (let* ((_%$%g2436024368%_
                                          (lambda (_%$%g2436124364%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2436124364%_)))
                                         (_%$%g2435925475%_
                                          (lambda (_%$%g2436124372%_)
                                            (let* ((_%$%g2438824396%_
                                                    (lambda (_%$%g2438924392%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2438924392%_)))
                                                   (_%$%g2438725467%_
                                                    (lambda (_%$%g2438924400%_)
                                                      (let* ((_%$%g2441624424%_
                                                              (lambda (_%$%g2441724420%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2441724420%_)))
                     (_%$%g2441525459%_
                      (lambda (_%$%g2441724428%_)
                        (let* ((_%$%g2444424452%_
                                (lambda (_%$%g2444524448%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2444524448%_)))
                               (_%$%g2444325455%_
                                (lambda (_%$%g2444524456%_)
                                  (let* ((_%$%g2447224480%_
                                          (lambda (_%$%g2447324476%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2447324476%_)))
                                         (_%$%g2447125451%_
                                          (lambda (_%$%g2447324484%_)
                                            (let* ((_%$%g2450024508%_
                                                    (lambda (_%$%g2450124504%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2450124504%_)))
                                                   (_%$%g2449925447%_
                                                    (lambda (_%$%g2450124512%_)
                                                      (let* ((_%$%g2452824536%_
                                                              (lambda (_%$%g2452924532%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2452924532%_)))
                     (_%$%g2452725443%_
                      (lambda (_%$%g2452924540%_)
                        (let* ((_%$%g2455624564%_
                                (lambda (_%$%g2455724560%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2455724560%_)))
                               (_%$%g2455525439%_
                                (lambda (_%$%g2455724568%_)
                                  (let* ((_%$%g2458424592%_
                                          (lambda (_%$%g2458524588%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2458524588%_)))
                                         (_%$%g2458325435%_
                                          (lambda (_%$%g2458524596%_)
                                            (let* ((_%$%g2461224620%_
                                                    (lambda (_%$%g2461324616%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2461324616%_)))
                                                   (_%$%g2461125427%_
                                                    (lambda (_%$%g2461324624%_)
                                                      (let* ((_%$%g2464024648%_
                                                              (lambda (_%$%g2464124644%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2464124644%_)))
                     (_%$%g2463925423%_
                      (lambda (_%$%g2464124652%_)
                        (let* ((_%$%g2466824676%_
                                (lambda (_%$%g2466924672%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2466924672%_)))
                               (_%$%g2466725419%_
                                (lambda (_%$%g2466924680%_)
                                  (let* ((_%$%g2469624704%_
                                          (lambda (_%$%g2469724700%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2469724700%_)))
                                         (_%$%g2469525384%_
                                          (lambda (_%$%g2469724708%_)
                                            (let* ((_%$%g2472424732%_
                                                    (lambda (_%$%g2472524728%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2472524728%_)))
                                                   (_%$%g2472325380%_
                                                    (lambda (_%$%g2472524736%_)
                                                      (let* ((_%$%g2475224760%_
                                                              (lambda (_%$%g2475324756%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2475324756%_)))
                     (_%$%g2475125368%_
                      (lambda (_%$%g2475324764%_)
                        (let* ((_%$%g2478024788%_
                                (lambda (_%$%g2478124784%_)
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%$%g2478124784%_)))
                               (_%$%g2477925356%_
                                (lambda (_%$%g2478124792%_)
                                  (let* ((_%$%g2480824816%_
                                          (lambda (_%$%g2480924812%_)
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g2480924812%_)))
                                         (_%$%g2480725346%_
                                          (lambda (_%$%g2480924820%_)
                                            (let* ((_%$%g2483624844%_
                                                    (lambda (_%$%g2483724840%_)
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%$%g2483724840%_)))
                                                   (_%$%g2483525342%_
                                                    (lambda (_%$%g2483724848%_)
                                                      (let* ((_%$%g2486424890%_
                                                              (lambda (_%$%g2486524886%_)
                                                                (gx#raise-syntax-error
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g2486524886%_)))
                     (_%$%g2486325254%_
                      (lambda (_%$%g2486524894%_)
                        (if (gx#stx-pair/null? _%$%g2486524894%_)
                            (let ((_g30806_
                                   (gx#syntax-split-splice
                                    _%$%g2486524894%_
                                    '0)))
                              (begin
                                (let ((_g30807_
                                       (if (##values? _g30806_)
                                           (##values-length _g30806_)
                                           1)))
                                  (if (not (##fx= _g30807_ 2))
                                      (error "Context expects 2 values"
                                             _g30807_)))
                                (let ((_%$%target2486824897%_
                                       (##values-ref _g30806_ 0))
                                      (_%$%tl2487024900%_
                                       (##values-ref _g30806_ 1)))
                                  (if (gx#stx-null? _%$%tl2487024900%_)
                                      (letrec ((_%$%loop2487124903%_
                                                (lambda (_%$%hd2486924907%_
                                                         _%$%def-setf2487524910%_
                                                         _%$%def-getf2487624911%_)
                                                  (if (gx#stx-pair?
                                                       _%$%hd2486924907%_)
                                                      (let ((_%$%e2487224913%_
                                                             (gx#syntax-e
                                                              _%$%hd2486924907%_)))
                                                        (let ((_%$%lp-hd2487324917%_
                                                               (##car _%$%e2487224913%_))
                                                              (_%$%lp-tl2487424920%_
                                                               (##cdr _%$%e2487224913%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%lp-hd2487324917%_)
                                                              (let ((_%$%e2487924923%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%lp-hd2487324917%_)))
                        (let ((_%$%hd2488024927%_ (##car _%$%e2487924923%_))
                              (_%$%tl2488124930%_ (##cdr _%$%e2487924923%_)))
                          (if (gx#stx-pair? _%$%tl2488124930%_)
                              (let ((_%$%e2488224933%_
                                     (gx#syntax-e _%$%tl2488124930%_)))
                                (let ((_%$%hd2488324937%_
                                       (##car _%$%e2488224933%_))
                                      (_%$%tl2488424940%_
                                       (##cdr _%$%e2488224933%_)))
                                  (if (gx#stx-null? _%$%tl2488424940%_)
                                      (let ((__tmp30809
                                             (cons _%$%hd2488324937%_
                                                   _%$%def-setf2487524910%_))
                                            (__tmp30808
                                             (cons _%$%hd2488024927%_
                                                   _%$%def-getf2487624911%_)))
                                        (declare (not safe))
                                        (_%$%loop2487124903%_
                                         _%$%lp-tl2487424920%_
                                         __tmp30809
                                         __tmp30808))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2486424890%_
                                         _%$%g2486524894%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2486424890%_ _%$%g2486524894%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g2486424890%_ _%$%g2486524894%_)))))
              (let ((_%$%def-setf2487724943%_
                     (reverse _%$%def-setf2487524910%_))
                    (_%$%def-getf2487824945%_
                     (reverse _%$%def-getf2487624911%_)))
                (let* ((_%$%g2496624992%_
                        (lambda (_%$%g2496724988%_)
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%$%g2496724988%_)))
                       (_%$%g2496525102%_
                        (lambda (_%$%g2496724996%_)
                          (if (gx#stx-pair/null? _%$%g2496724996%_)
                              (let ((_g30810_
                                     (gx#syntax-split-splice
                                      _%$%g2496724996%_
                                      '0)))
                                (begin
                                  (let ((_g30811_
                                         (if (##values? _g30810_)
                                             (##values-length _g30810_)
                                             1)))
                                    (if (not (##fx= _g30811_ 2))
                                        (error "Context expects 2 values"
                                               _g30811_)))
                                  (let ((_%$%target2497024999%_
                                         (##values-ref _g30810_ 0))
                                        (_%$%tl2497225002%_
                                         (##values-ref _g30810_ 1)))
                                    (if (gx#stx-null? _%$%tl2497225002%_)
                                        (letrec ((_%$%loop2497325005%_
                                                  (lambda (_%$%hd2497125009%_
                                                           _%$%def-usetf2497725012%_
                                                           _%$%def-ugetf2497825013%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd2497125009%_)
                                                        (let ((_%$%e2497425015%_
                                                               (gx#syntax-e
                                                                _%$%hd2497125009%_)))
                                                          (let ((_%$%lp-hd2497525019%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e2497425015%_))
                        (_%$%lp-tl2497625022%_ (##cdr _%$%e2497425015%_)))
                    (if (gx#stx-pair? _%$%lp-hd2497525019%_)
                        (let ((_%$%e2498125025%_
                               (gx#syntax-e _%$%lp-hd2497525019%_)))
                          (let ((_%$%hd2498225029%_ (##car _%$%e2498125025%_))
                                (_%$%tl2498325032%_ (##cdr _%$%e2498125025%_)))
                            (if (gx#stx-pair? _%$%tl2498325032%_)
                                (let ((_%$%e2498425035%_
                                       (gx#syntax-e _%$%tl2498325032%_)))
                                  (let ((_%$%hd2498525039%_
                                         (##car _%$%e2498425035%_))
                                        (_%$%tl2498625042%_
                                         (##cdr _%$%e2498425035%_)))
                                    (if (gx#stx-null? _%$%tl2498625042%_)
                                        (let ((__tmp30813
                                               (cons _%$%hd2498525039%_
                                                     _%$%def-usetf2497725012%_))
                                              (__tmp30812
                                               (cons _%$%hd2498225029%_
                                                     _%$%def-ugetf2497825013%_)))
                                          (declare (not safe))
                                          (_%$%loop2497325005%_
                                           _%$%lp-tl2497625022%_
                                           __tmp30813
                                           __tmp30812))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2496624992%_
                                           _%$%g2496724996%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2496624992%_ _%$%g2496724996%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2496624992%_ _%$%g2496724996%_)))))
                (let ((_%$%def-usetf2497925045%_
                       (reverse _%$%def-usetf2497725012%_))
                      (_%$%def-ugetf2498025047%_
                       (reverse _%$%def-ugetf2497825013%_)))
                  (let ((__tmp30814
                         (cons (gx#datum->syntax '#f 'begin)
                               (cons _%$%g2478124792%_
                                     (cons _%$%g2436124372%_
                                           (cons _%$%g2483724848%_
                                                 (cons _%$%g2480924820%_
                                                       (foldr (lambda (_%$%g2506925078%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g2507025081%_)
                        (cons _%$%g2506925078%_ _%$%g2507025081%_))
                      (foldr (lambda (_%$%g2507125084%_ _%$%g2507225087%_)
                               (cons _%$%g2507125084%_ _%$%g2507225087%_))
                             (foldr (lambda (_%$%g2507325090%_
                                             _%$%g2507425093%_)
                                      (cons _%$%g2507325090%_
                                            _%$%g2507425093%_))
                                    (foldr (lambda (_%$%g2507525096%_
                                                    _%$%g2507625099%_)
                                             (cons _%$%g2507525096%_
                                                   _%$%g2507625099%_))
                                           '()
                                           _%$%def-usetf2497925045%_)
                                    _%$%def-ugetf2498025047%_)
                             _%$%def-setf2487724943%_)
                      _%$%def-getf2487824945%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    (declare (not safe))
                    (_%wrap24101%_ __tmp30814)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop2497325005%_
                                             _%$%target2497024999%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2496624992%_
                                           _%$%g2496724996%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g2496624992%_ _%$%g2496724996%_)))))
                       (__tmp30815
                        (gx#stx-map
                         (lambda (_%ref25106%_)
                           (let* ((_%$%g2510925128%_
                                   (lambda (_%$%g2511025124%_)
                                     (gx#raise-syntax-error
                                      '#f
                                      '"Bad syntax; invalid match target"
                                      _%$%g2511025124%_)))
                                  (_%$%g2510825250%_
                                   (lambda (_%$%g2511025132%_)
                                     (if (gx#stx-pair? _%$%g2511025132%_)
                                         (let ((_%$%e2511425135%_
                                                (gx#syntax-e
                                                 _%$%g2511025132%_)))
                                           (let ((_%$%hd2511525139%_
                                                  (##car _%$%e2511425135%_))
                                                 (_%$%tl2511625142%_
                                                  (##cdr _%$%e2511425135%_)))
                                             (if (gx#stx-pair?
                                                  _%$%tl2511625142%_)
                                                 (let ((_%$%e2511725145%_
                                                        (gx#syntax-e
                                                         _%$%tl2511625142%_)))
                                                   (let ((_%$%hd2511825149%_
                                                          (##car _%$%e2511725145%_))
                                                         (_%$%tl2511925152%_
                                                          (##cdr _%$%e2511725145%_)))
                                                     (if (gx#stx-pair?
                                                          _%$%tl2511925152%_)
                                                         (let ((_%$%e2512025155%_
                                                                (gx#syntax-e
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%tl2511925152%_)))
                   (let ((_%$%hd2512125159%_ (##car _%$%e2512025155%_))
                         (_%$%tl2512225162%_ (##cdr _%$%e2512025155%_)))
                     (if (gx#stx-null? _%$%tl2512225162%_)
                         (let* ((_%$%g2518625201%_
                                 (lambda (_%$%g2518725197%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2518725197%_)))
                                (_%$%g2518525246%_
                                 (lambda (_%$%g2518725205%_)
                                   (if (gx#stx-pair? _%$%g2518725205%_)
                                       (let ((_%$%e2519025208%_
                                              (gx#syntax-e _%$%g2518725205%_)))
                                         (let ((_%$%hd2519125212%_
                                                (##car _%$%e2519025208%_))
                                               (_%$%tl2519225215%_
                                                (##cdr _%$%e2519025208%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl2519225215%_)
                                               (let ((_%$%e2519325218%_
                                                      (gx#syntax-e
                                                       _%$%tl2519225215%_)))
                                                 (let ((_%$%hd2519425222%_
                                                        (##car _%$%e2519325218%_))
                                                       (_%$%tl2519525225%_
                                                        (##cdr _%$%e2519325218%_)))
                                                   (if (gx#stx-null?
                                                        _%$%tl2519525225%_)
                                                       (cons (let ((__tmp30816
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (gx#datum->syntax '#f 'def)
                                  (cons _%$%hd2519125212%_
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'begin-annotation)
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '@mop.accessor)
                        (cons _%$%g2447324484%_
                              (cons _%$%hd2511525139%_ (cons '#f '()))))
                  (cons (cons (gx#datum->syntax
                               '#f
                               'make-class-slot-unchecked-accessor)
                              (cons _%$%hd2411824155%_
                                    (cons (cons (gx#datum->syntax '#f 'quote)
                                                (cons _%$%hd2511525139%_ '()))
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))))
                       (declare (not safe))
                       (_%wrap24101%_ __tmp30816))
                     (cons (let ((__tmp30817
                                  (cons (gx#datum->syntax '#f 'def)
                                        (cons _%$%hd2519425222%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'begin-annotation)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '@mop.mutator)
                              (cons _%$%g2447324484%_
                                    (cons _%$%hd2511525139%_ (cons '#f '()))))
                        (cons (cons (gx#datum->syntax
                                     '#f
                                     'make-class-slot-unchecked-mutator)
                                    (cons _%$%hd2411824155%_
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'quote)
                                                      (cons _%$%hd2511525139%_
                                                            '()))
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))))
                             (declare (not safe))
                             (_%wrap24101%_ __tmp30817))
                           '()))
               (let ()
                 (declare (not safe))
                 (_%$%g2518625201%_ _%$%g2518725205%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g2518625201%_
                                                  _%$%g2518725205%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2518625201%_
                                          _%$%g2518725205%_)))))
                                (__tmp30818
                                 (list (gx#stx-identifier
                                        _%$%hd2511825149%_
                                        '"&"
                                        _%$%hd2511825149%_)
                                       (gx#stx-identifier
                                        _%$%hd2512125159%_
                                        '"&"
                                        _%$%hd2512125159%_))))
                           (declare (not safe))
                           (_%$%g2518525246%_ __tmp30818))
                         (let ()
                           (declare (not safe))
                           (_%$%g2510925128%_ _%$%g2511025132%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g2510925128%_ _%$%g2511025132%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g2510925128%_
                                                    _%$%g2511025132%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g2510925128%_
                                            _%$%g2511025132%_))))))
                             (declare (not safe))
                             (_%$%g2510825250%_ _%ref25106%_)))
                         _%accessible-slots24253%_)))
                  (declare (not safe))
                  (_%$%g2496525102%_ __tmp30815)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop2487124903%_
                                           _%$%target2486824897%_
                                           '()
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2486424890%_
                                         _%$%g2486524894%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g2486424890%_ _%$%g2486524894%_)))))
                     (__tmp30819
                      (gx#stx-map
                       (lambda (_%ref25258%_)
                         (let* ((_%$%g2526125280%_
                                 (lambda (_%$%g2526225276%_)
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%$%g2526225276%_)))
                                (_%$%g2526025338%_
                                 (lambda (_%$%g2526225284%_)
                                   (if (gx#stx-pair? _%$%g2526225284%_)
                                       (let ((_%$%e2526625287%_
                                              (gx#syntax-e _%$%g2526225284%_)))
                                         (let ((_%$%hd2526725291%_
                                                (##car _%$%e2526625287%_))
                                               (_%$%tl2526825294%_
                                                (##cdr _%$%e2526625287%_)))
                                           (if (gx#stx-pair?
                                                _%$%tl2526825294%_)
                                               (let ((_%$%e2526925297%_
                                                      (gx#syntax-e
                                                       _%$%tl2526825294%_)))
                                                 (let ((_%$%hd2527025301%_
                                                        (##car _%$%e2526925297%_))
                                                       (_%$%tl2527125304%_
                                                        (##cdr _%$%e2526925297%_)))
                                                   (if (gx#stx-pair?
                                                        _%$%tl2527125304%_)
                                                       (let ((_%$%e2527225307%_
                                                              (gx#syntax-e
                                                               _%$%tl2527125304%_)))
                                                         (let ((_%$%hd2527325311%_
                                                                (##car _%$%e2527225307%_))
                                                               (_%$%tl2527425314%_
                                                                (##cdr _%$%e2527225307%_)))
                                                           (if (gx#stx-null?
                                                                _%$%tl2527425314%_)
                                                               (cons (let ((__tmp30820
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons (gx#datum->syntax '#f 'def)
                                          (cons _%$%hd2527025301%_
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'begin-annotation)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '@mop.accessor)
                                (cons _%$%g2447324484%_
                                      (cons _%$%hd2526725291%_
                                            (cons '#t '()))))
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       'make-class-slot-accessor)
                                      (cons _%$%hd2411824155%_
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd2526725291%_
                                                              '()))
                                                  '())))
                                '())))
              '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (declare (not safe))
                               (_%wrap24101%_ __tmp30820))
                             (cons (let ((__tmp30821
                                          (cons (gx#datum->syntax '#f 'def)
                                                (cons _%$%hd2527325311%_
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'begin-annotation)
                          (cons (cons (gx#datum->syntax '#f '@mop.mutator)
                                      (cons _%$%g2447324484%_
                                            (cons _%$%hd2526725291%_
                                                  (cons '#t '()))))
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             'make-class-slot-mutator)
                                            (cons _%$%hd2411824155%_
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'quote)
                                                              (cons _%$%hd2526725291%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '())))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (declare (not safe))
                                     (_%wrap24101%_ __tmp30821))
                                   '()))
                       (let ()
                         (declare (not safe))
                         (_%$%g2526125280%_ _%$%g2526225284%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g2526125280%_ _%$%g2526225284%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g2526125280%_
                                                  _%$%g2526225284%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g2526125280%_
                                          _%$%g2526225284%_))))))
                           (declare (not safe))
                           (_%$%g2526025338%_ _%ref25258%_)))
                       _%accessible-slots24253%_)))
                (declare (not safe))
                (_%$%g2486325254%_ __tmp30819))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30822
                                                    (let ((__tmp30823
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          'def)
                         (cons _%$%hd2412724185%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.predicate)
                                                       (cons _%$%g2447324484%_
                                                             '()))
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'make-class-predicate)
                                                             (cons _%$%hd2411824155%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
              (declare (not safe))
              (_%wrap24101%_ __tmp30823))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2483525342%_ __tmp30822))))
                                         (__tmp30824
                                          (if (gx#stx-false?
                                               _%$%hd2412424175%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    '())
                                              (if (gx#stx-e _%$%g2433324344%_)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'def)
                                                        (cons (cons _%$%hd2412424175%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (gx#datum->syntax '#f 'args))
                      (cons (cons (gx#datum->syntax '#f 'apply)
                                  (cons (gx#datum->syntax '#f 'make-instance)
                                        (cons _%$%hd2411824155%_
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'args)
                                                    '()))))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp30825
                                                         (cons (gx#datum->syntax
                                                                '#f
                                                                'def)
                                                               (cons _%$%hd2412424175%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (cons (gx#datum->syntax
                                          '#f
                                          'begin-annotation)
                                         (cons (cons (gx#datum->syntax
                                                      '#f
                                                      '@mop.constructor)
                                                     (cons _%$%g2447324484%_
                                                           '()))
                                               (cons (cons (gx#datum->syntax
                                                            '#f
                                                            'lambda)
                                                           (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '#f
                          '$args)
                         (cons (cons (gx#datum->syntax '#f 'apply)
                                     (cons (gx#datum->syntax
                                            '#f
                                            'make-instance)
                                           (cons _%$%hd2411824155%_
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        '$args)
                                                       '()))))
                               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '())))
                                   '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%wrap24101%_
                                                     __tmp30825))))))
                                    (declare (not safe))
                                    (_%$%g2480725346%_ __tmp30824))))
                               (__tmp30826
                                (let ((__tmp30827
                                       (cons (gx#datum->syntax '#f 'def)
                                             (cons _%$%hd2411824155%_
                                                   (cons (cons (gx#datum->syntax
                                                                '#f
                                                                'begin-annotation)
                                                               (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '#f
                                    '@mop.class)
                                   (cons _%$%g2438924400%_
                                         (cons _%$%g2450124512%_
                                               (cons (foldr (lambda (_%$%g2535925362%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g2536025365%_)
                      (cons _%$%g2535925362%_ _%$%g2536025365%_))
                    '()
                    _%$%slot2427024308%_)
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g2444524456%_
                                                           (cons _%$%g2452924540%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%g2455724568%_
                               (cons _%$%g2458524596%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (cons _%$%g2475324764%_ '())))
                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (declare (not safe))
                                  (_%wrap24101%_ __tmp30827))))
                          (declare (not safe))
                          (_%$%g2477925356%_ __tmp30826))))
                     (__tmp30828
                      (cons (gx#datum->syntax '#f 'make-class-type)
                            (cons (cons (gx#datum->syntax '#f 'quote)
                                        (cons _%$%g2438924400%_ '()))
                                  (cons (cons (gx#datum->syntax '#f 'quote)
                                              (cons _%$%g2441724428%_ '()))
                                        (cons _%$%g2472524736%_
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'quote)
                                                          (cons (foldr (lambda (_%$%g2537125374%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        _%$%g2537225377%_)
                                 (cons _%$%g2537125374%_ _%$%g2537225377%_))
                               '()
                               _%$%slot2427024308%_)
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%g2469724708%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'quote)
                              (cons _%$%g2444524456%_ '()))
                        '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                (declare (not safe))
                (_%$%g2475125368%_ __tmp30828))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30829
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'list)
                                                          _%$%hd2412124165%_)))
                                              (declare (not safe))
                                              (_%$%g2472325380%_ __tmp30829))))
                                         (__tmp30830
                                          (if (gx#stx-e _%metaclass24256%_)
                                              (let* ((_%$%g2538825396%_
                                                      (lambda (_%$%g2538925392%_)
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%$%g2538925392%_)))
                                                     (_%$%g2538725415%_
                                                      (lambda (_%$%g2538925400%_)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '@list)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   '@list)
                                  (cons 'metaclass:
                                        (cons '::
                                              (cons _%$%g2538925400%_ '()))))
                            (cons ':: (cons _%$%g2466924680%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (declare (not safe))
                                                (_%$%g2538725415%_
                                                 _%metaclass24256%_))
                                              _%$%g2466924680%_)))
                                    (declare (not safe))
                                    (_%$%g2469525384%_ __tmp30830))))
                               (__tmp30831
                                (if _%struct?24236%_
                                    (cons (gx#datum->syntax '#f '@list)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '@list)
                                                      (cons 'struct: '#t))
                                                (cons '::
                                                      (cons _%$%g2464124652%_
                                                            '()))))
                                    _%$%g2464124652%_)))
                          (declare (not safe))
                          (_%$%g2466725419%_ __tmp30831))))
                     (__tmp30832
                      (if (gx#stx-e _%$%g2455724568%_)
                          (cons (gx#datum->syntax '#f '@list)
                                (cons (cons (gx#datum->syntax '#f '@list)
                                            (cons 'final: '#t))
                                      (cons ':: (cons _%$%g2461324624%_ '()))))
                          _%$%g2461324624%_)))
                (declare (not safe))
                (_%$%g2463925423%_ __tmp30832))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30833
                                                    (let ((_%$e25431%_
                                                           (gx#stx-getq
                                                            'properties:
                                                            _%$%tl2412824188%_)))
                                                      (if _%$e25431%_
                                                          _%$e25431%_
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '@list)
                        '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%$%g2461125427%_ __tmp30833))))
                                         (__tmp30834
                                          (if (gx#stx-e _%metaclass24256%_)
                                              (gx#core-quote-syntax
                                               _%metaclass24256%_)
                                              '#f)))
                                    (declare (not safe))
                                    (_%$%g2458325435%_ __tmp30834))))
                               (__tmp30835
                                (gx#stx-getq 'final: _%$%tl2412824188%_)))
                          (declare (not safe))
                          (_%$%g2455525439%_ __tmp30835)))))
                (declare (not safe))
                (_%$%g2452725443%_ _%struct?24236%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30836
                                                    (gx#stx-map
                                                     gx#core-quote-syntax
                                                     _%$%hd2412124165%_)))
                                              (declare (not safe))
                                              (_%$%g2449925447%_ __tmp30836))))
                                         (__tmp30837
                                          (gx#core-quote-syntax
                                           _%$%hd2411824155%_)))
                                    (declare (not safe))
                                    (_%$%g2447125451%_ __tmp30837))))
                               (__tmp30838
                                (gx#stx-getq
                                 'constructor:
                                 _%$%tl2412824188%_)))
                          (declare (not safe))
                          (_%$%g2444325455%_ __tmp30838))))
                     (__tmp30839
                      (let ((_%$e25463%_
                             (gx#stx-getq 'name: _%$%tl2412824188%_)))
                        (if _%$e25463%_ _%$e25463%_ _%$%hd2411824155%_))))
                (declare (not safe))
                (_%$%g2441525459%_ __tmp30839))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (__tmp30840
                                                    (let ((_%$e25471%_
                                                           (gx#stx-getq
                                                            'id:
                                                            _%$%tl2412824188%_)))
                                                      (if _%$e25471%_
                                                          _%$e25471%_
                                                          (|gerbil/core/mop~MOP-1[1]#make-class-type-id|
                                                           _%$%hd2411824155%_)))))
                                              (declare (not safe))
                                              (_%$%g2438725467%_ __tmp30840))))
                                         (__tmp30841
                                          (if (gx#stx-e _%$%g2433324344%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     '%#bind-runtime-properties!)
                                                    (cons (cons _%$%hd2411824155%_
                                                                '())
                                                          (cons (cons 'abstract:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (cons (gx#datum->syntax '#f 'quote)
                                          (cons _%$%g2433324344%_ '()))
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'begin)
                                                    '()))))
                                    (declare (not safe))
                                    (_%$%g2435925475%_ __tmp30841))))
                               (__tmp30842
                                (let ((__tmp30843
                                       (gx#stx-getq
                                        'properties:
                                        _%$%tl2412824188%_)))
                                  (declare (not safe))
                                  (_%abstract-class?24105%_ __tmp30843))))
                          (declare (not safe))
                          (_%$%g2433125479%_ __tmp30842))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop2426524289%_
                                                     _%$%target2426224283%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2425924276%_
                                                   _%$%g2426024280%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g2425924276%_
                                         _%$%g2426024280%_)))))
                               (__tmp30844
                                (gx#stx-map
                                 _%slot-name24103%_
                                 _%slots24243%_)))
                          (declare (not safe))
                          (_%$%g2425825483%_ __tmp30844))
                        (let ()
                          (declare (not safe))
                          (_%$%g2410724134%_ _%$%g2410824138%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g2410724134%_ _%$%g2410824138%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g2410724134%_
                                                   _%$%g2410824138%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g2410724134%_
                                           _%$%g2410824138%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g2410724134%_ _%$%g2410824138%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g2410724134%_ _%$%g2410824138%_))))))
            (declare (not safe))
            (_%$%g2410625487%_ _%stx24097%_)))))
    (define |gerbil/core/mop~MOP-1[:0:]#defstruct-type|
      (lambda (_%stx25685%_)
        (|gerbil/core/mop~MOP-1[1]#generate-typedef| _%stx25685%_ '#t)))
    (define |gerbil/core/mop~MOP-1[:0:]#defclass-type|
      (lambda (_%stx25688%_)
        (|gerbil/core/mop~MOP-1[1]#generate-typedef| _%stx25688%_ '#f)))))
