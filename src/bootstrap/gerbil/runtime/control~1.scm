(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g189990_|
    (gx#core-deserialize-mark
     '(0
       ($%arg188911 . _%$%arg188911189133%_)
       ($%arg188906 . _%$%arg188906189255%_)
       ($%arg188910 . _%$%arg188910189135%_)
       ($%arg188908 . _%$%arg188908189212%_)
       ($%arg188912 . _%$%arg188912189131%_)
       ($%arg188907 . _%$%arg188907189214%_)
       (actuals . _%actuals189027%_)
       ($%extra188969 . _%$%extra188969189090%_)
       (extra . _%extra189129%_)
       ($%extra188970 . _%$%extra188970189104%_)
       ($%arg188909 . _%$%arg188909189210%_)
       (ref . _%ref188998%_))
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g189991_|
    (##structure
     gx#syntax-quote::t
     'call-case-procedure
     #f
     (gx#current-expander-context)
     (list |[1]#_g189990_|)
     #f))
  (define |[1]#_g189993_|
    (##structure
     gx#syntax-quote::t
     'call-case-procedure
     #f
     (gx#current-expander-context)
     (list |[1]#_g189990_|)
     #f))
  (begin
    (define |[:0:]#@make-promise|
      (let ((__tmp189977 (gx#datum->syntax '#f 'make-promise))
            (__tmp189976 (gx#datum->syntax '#f '__make-promise))
            (__tmp189975
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp189974 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp189977
         __tmp189976
         __tmp189975
         __tmp189974)))
    (define |[:0:]#@make-atomic-promise|
      (let ((__tmp189981 (gx#datum->syntax '#f 'make-atomic-promise))
            (__tmp189980 (gx#datum->syntax '#f '__make-atomic-promise))
            (__tmp189979
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp189978 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp189981
         __tmp189980
         __tmp189979
         __tmp189978)))
    (define |[:0:]#@call-with-parameters__case0|
      (let ((__tmp189985 (gx#datum->syntax '#f 'call-with-parameters__case0))
            (__tmp189984 (gx#datum->syntax '#f '__call-with-parameters__case0))
            (__tmp189983
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   '()))
            (__tmp189982 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp189985
         __tmp189984
         __tmp189983
         __tmp189982)))
    (define |[:0:]#@call-with-parameters__case1|
      (let ((__tmp189989 (gx#datum->syntax '#f 'call-with-parameters__case1))
            (__tmp189988 (gx#datum->syntax '#f '__call-with-parameters__case1))
            (__tmp189987
             (cons (cons (gx#datum->syntax '#f 'thunk)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (gx#datum->syntax '#f 'param)
                         (cons (gx#datum->syntax '#f 'val) '()))))
            (__tmp189986 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp189989
         __tmp189988
         __tmp189987
         __tmp189986)))
    (define |[:0:]#@call-with-parameters|
      (lambda (_%$stx188914%_)
        (let* ((_%__stx189875189877%_ _%$stx188914%_)
               (_%$%g188922188981%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx189875189877%_))))
          (let ((_%__kont189878189879%_
                 (lambda (_%$%g188924189243%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters__case0)
                         (cons _%$%g188924189243%_ '()))))
                (_%__kont189880189881%_
                 (lambda (_%$%g188931189192%_
                          _%$%g188932189194%_
                          _%$%g188933189195%_)
                   (cons (gx#datum->syntax '#f 'call-with-parameters__case1)
                         (cons _%$%g188933189195%_
                               (cons _%$%g188932189194%_
                                     (cons _%$%g188931189192%_ '()))))))
                (_%__kont189882189883%_
                 (lambda (_%$%g188946189106%_
                          _%$%g188947189108%_
                          _%$%g188948189109%_
                          _%$%g188949189110%_)
                   (cons (gx#datum->syntax
                          |[1]#_g189991_|
                          'call-case-procedure
                          '#f
                          '#f)
                         (cons (gx#datum->syntax '#f 'call-with-parameters)
                               (cons _%$%g188949189110%_
                                     (cons _%$%g188948189109%_
                                           (cons _%$%g188947189108%_
                                                 (let ((__tmp189992
                                                        (lambda (_%$%g189136189139%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g189137189142%_)
                  (cons _%$%g189136189139%_ _%$%g189137189142%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (foldr__0
                                                    __tmp189992
                                                    '()
                                                    _%$%g188946189106%_)))))))))
                (_%__kont189886189887%_
                 (lambda (_%$%g188971189017%_)
                   (cons (gx#datum->syntax
                          |[1]#_g189993_|
                          'call-case-procedure
                          '#f
                          '#f)
                         (cons (gx#datum->syntax '#f 'call-with-parameters)
                               _%$%g188971189017%_))))
                (_%__kont189888189889%_
                 (lambda (_%$%g188975188988%_)
                   (gx#datum->syntax '#f 'call-with-parameters))))
            (let* ((_%$%g188921189000%_
                    (lambda ()
                      (let ((_%$%g188975188988%_ _%__stx189875189877%_))
                        (if (gx#identifier? _%$%g188975188988%_)
                            (_%__kont189888189889%_ _%$%g188975188988%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g188922188981%_))))))
                   (_%__match189962189963%_
                    (lambda (_%$%e188950189036%_
                             _%$%hd188951189040%_
                             _%$%tl188952189043%_
                             _%$%e188953189046%_
                             _%$%hd188954189050%_
                             _%$%tl188955189053%_
                             _%$%e188956189056%_
                             _%$%hd188957189060%_
                             _%$%tl188958189063%_
                             _%$%e188959189066%_
                             _%$%hd188960189070%_
                             _%$%tl188961189073%_
                             _%__splice189884189885%_
                             _%$%target188962189076%_
                             _%$%tl188964189079%_)
                      (letrec ((_%$%loop188965189082%_
                                (lambda (_%$%hd188963189086%_
                                         _%$%extra188969189089%_)
                                  (if (gx#stx-pair? _%$%hd188963189086%_)
                                      (let ((_%$%e188966189092%_
                                             (gx#syntax-e
                                              _%$%hd188963189086%_)))
                                        (let ((_%$%lp-tl188968189099%_
                                               (##cdr _%$%e188966189092%_))
                                              (_%$%lp-hd188967189096%_
                                               (##car _%$%e188966189092%_)))
                                          (let ((__tmp189994
                                                 (cons _%$%lp-hd188967189096%_
                                                       _%$%extra188969189089%_)))
                                            (declare (not safe))
                                            (_%$%loop188965189082%_
                                             _%$%lp-tl188968189099%_
                                             __tmp189994))))
                                      (let ((_%$%extra188970189102%_
                                             (reverse _%$%extra188969189089%_)))
                                        (_%__kont189882189883%_
                                         _%$%extra188970189102%_
                                         _%$%hd188960189070%_
                                         _%$%hd188957189060%_
                                         _%$%hd188954189050%_))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop188965189082%_
                           _%$%target188962189076%_
                           '())))))
                   (_%__match189954189955%_
                    (lambda (_%$%e188950189036%_
                             _%$%hd188951189040%_
                             _%$%tl188952189043%_
                             _%$%e188953189046%_
                             _%$%hd188954189050%_
                             _%$%tl188955189053%_
                             _%$%e188956189056%_
                             _%$%hd188957189060%_
                             _%$%tl188958189063%_
                             _%$%e188959189066%_
                             _%$%hd188960189070%_
                             _%$%tl188961189073%_)
                      (if (gx#stx-pair/null? _%$%tl188961189073%_)
                          (let ((_%__splice189884189885%_
                                 (gx#syntax-split-splice->vector
                                  _%$%tl188961189073%_
                                  '0)))
                            (let ((_%$%tl188964189079%_
                                   (##vector-ref _%__splice189884189885%_ '1))
                                  (_%$%target188962189076%_
                                   (##vector-ref _%__splice189884189885%_ '0)))
                              (if (gx#stx-null? _%$%tl188964189079%_)
                                  (_%__match189962189963%_
                                   _%$%e188950189036%_
                                   _%$%hd188951189040%_
                                   _%$%tl188952189043%_
                                   _%$%e188953189046%_
                                   _%$%hd188954189050%_
                                   _%$%tl188955189053%_
                                   _%$%e188956189056%_
                                   _%$%hd188957189060%_
                                   _%$%tl188958189063%_
                                   _%$%e188959189066%_
                                   _%$%hd188960189070%_
                                   _%$%tl188961189073%_
                                   _%__splice189884189885%_
                                   _%$%target188962189076%_
                                   _%$%tl188964189079%_)
                                  (_%__kont189886189887%_
                                   _%$%tl188952189043%_))))
                          (_%__kont189886189887%_ _%$%tl188952189043%_))))
                   (_%__match189916189917%_
                    (lambda (_%$%e188934189152%_
                             _%$%hd188935189156%_
                             _%$%tl188936189159%_
                             _%$%e188937189162%_
                             _%$%hd188938189166%_
                             _%$%tl188939189169%_)
                      (if (gx#stx-pair? _%$%tl188939189169%_)
                          (let ((_%$%e188940189172%_
                                 (gx#syntax-e _%$%tl188939189169%_)))
                            (let ((_%$%tl188942189179%_
                                   (##cdr _%$%e188940189172%_))
                                  (_%$%hd188941189176%_
                                   (##car _%$%e188940189172%_)))
                              (if (gx#stx-pair? _%$%tl188942189179%_)
                                  (let ((_%$%e188943189182%_
                                         (gx#syntax-e _%$%tl188942189179%_)))
                                    (let ((_%$%tl188945189189%_
                                           (##cdr _%$%e188943189182%_))
                                          (_%$%hd188944189186%_
                                           (##car _%$%e188943189182%_)))
                                      (if (gx#stx-null? _%$%tl188945189189%_)
                                          (_%__kont189880189881%_
                                           _%$%hd188944189186%_
                                           _%$%hd188941189176%_
                                           _%$%hd188938189166%_)
                                          (_%__match189954189955%_
                                           _%$%e188934189152%_
                                           _%$%hd188935189156%_
                                           _%$%tl188936189159%_
                                           _%$%e188937189162%_
                                           _%$%hd188938189166%_
                                           _%$%tl188939189169%_
                                           _%$%e188940189172%_
                                           _%$%hd188941189176%_
                                           _%$%tl188942189179%_
                                           _%$%e188943189182%_
                                           _%$%hd188944189186%_
                                           _%$%tl188945189189%_))))
                                  (_%__kont189886189887%_
                                   _%$%tl188936189159%_))))
                          (_%__kont189886189887%_ _%$%tl188936189159%_)))))
              (if (gx#stx-pair? _%__stx189875189877%_)
                  (let ((_%$%e188925189223%_
                         (gx#syntax-e _%__stx189875189877%_)))
                    (let ((_%$%tl188927189230%_ (##cdr _%$%e188925189223%_))
                          (_%$%hd188926189227%_ (##car _%$%e188925189223%_)))
                      (if (gx#stx-pair? _%$%tl188927189230%_)
                          (let ((_%$%e188928189233%_
                                 (gx#syntax-e _%$%tl188927189230%_)))
                            (let ((_%$%tl188930189240%_
                                   (##cdr _%$%e188928189233%_))
                                  (_%$%hd188929189237%_
                                   (##car _%$%e188928189233%_)))
                              (if (gx#stx-null? _%$%tl188930189240%_)
                                  (_%__kont189878189879%_ _%$%hd188929189237%_)
                                  (_%__match189916189917%_
                                   _%$%e188925189223%_
                                   _%$%hd188926189227%_
                                   _%$%tl188927189230%_
                                   _%$%e188928189233%_
                                   _%$%hd188929189237%_
                                   _%$%tl188930189240%_))))
                          (_%__kont189886189887%_ _%$%tl188927189230%_))))
                  (let () (declare (not safe)) (_%$%g188921189000%_))))))))
    (define |[:0:]#@with-unwind-protect|
      (let ((__tmp189998 (gx#datum->syntax '#f 'with-unwind-protect))
            (__tmp189997 (gx#datum->syntax '#f '__with-unwind-protect))
            (__tmp189996
             (cons (cons (gx#datum->syntax '#f 'K)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (cons (gx#datum->syntax '#f 'fini)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':t)
                                                             '())))
                                           '())))
                         '())))
            (__tmp189995 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp189998
         __tmp189997
         __tmp189996
         __tmp189995)))
    (define |[:0:]#@with-unwind-protect!|
      (let ((__tmp190002 (gx#datum->syntax '#f 'with-unwind-protect!))
            (__tmp190001 (gx#datum->syntax '#f '__with-unwind-protect!))
            (__tmp190000
             (cons (cons (gx#datum->syntax '#f 'K)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (cons (gx#datum->syntax '#f 'Fn)
                                           (cons '()
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        'R)
                                                       '())))
                                     '())))
                   (cons (cons (gx#datum->syntax '#f 'fini)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (cons (gx#datum->syntax '#f 'Fn)
                                                 (cons '()
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':t)
                                                             '())))
                                           '())))
                         '())))
            (__tmp189999 (cons (gx#datum->syntax '#f 'R) '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__%|
         __tmp190002
         __tmp190001
         __tmp190000
         __tmp189999)))))
