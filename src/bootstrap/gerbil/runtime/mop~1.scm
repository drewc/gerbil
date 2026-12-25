(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |[1]#_g202830_|
    (gx#core-deserialize-mark
     '(0)
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g202831_|
    (##structure
     gx#syntax-quote::t
     'return-contract
     #f
     (gx#current-expander-context)
     (list |[1]#_g202830_|)
     #f))
  (define |[1]#_g202832_|
    (##structure
     gx#syntax-quote::t
     'using
     #f
     (gx#current-expander-context)
     (list |[1]#_g202830_|)
     #f))
  (define |[1]#_g202969_|
    (gx#core-deserialize-mark
     '(0)
     (gx#import-module '(:gerbil/core/contract TypedDefinitions))))
  (define |[1]#_g202970_|
    (##structure
     gx#syntax-quote::t
     'return-contract
     #f
     (gx#current-expander-context)
     (list |[1]#_g202969_|)
     #f))
  (define |[1]#_g202971_|
    (##structure
     gx#syntax-quote::t
     'using
     #f
     (gx#current-expander-context)
     (list |[1]#_g202969_|)
     #f))
  (begin
    (define |[:0:]#@class-type|
      (let ((__tmp202813 (gx#datum->syntax '#f 'class-type))
            (__tmp202812 (gx#datum->syntax '#f '__class-type))
            (__tmp202811
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202813
         __tmp202812
         __tmp202811)))
    (define |[:0:]#@class-type=?|
      (let ((__tmp202816 (gx#datum->syntax '#f 'class-type=?))
            (__tmp202815 (gx#datum->syntax '#f '__class-type=?))
            (__tmp202814
             (cons (cons (gx#datum->syntax '#f 'x)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'y)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202816
         __tmp202815
         __tmp202814)))
    (define |[:0:]#fxflag-set?|
      (lambda (_%$stx191469%_)
        (let* ((_%__stx202411202413%_ _%$stx191469%_)
               (_%$%g191474191503%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx202411202413%_))))
          (let ((_%__kont202414202415%_
                 (lambda (_%$%g191476191596%_ _%$%g191477191598%_)
                   (cons (gx#datum->syntax '#f '##fx=)
                         (cons (cons (gx#datum->syntax '#f '##fxand)
                                     (cons _%$%g191477191598%_
                                           (cons _%$%g191476191596%_ '())))
                               (cons _%$%g191476191596%_ '())))))
                (_%__kont202416202417%_
                 (lambda (_%$%g191487191540%_ _%$%g191488191542%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons _%$%g191487191540%_
                                     (cons _%$%g191487191540%_ '()))
                               (cons (cons (gx#datum->syntax '#f '##fx=)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '##fxand)
                                                       (cons _%$%g191488191542%_
                                                             (cons _%$%g191487191540%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%g191487191540%_
                                                       '())))
                                     '()))))))
            (let ((_%__match202438202439%_
                   (lambda (_%$%e191478191566%_
                            _%$%hd191479191570%_
                            _%$%tl191480191573%_
                            _%$%e191481191576%_
                            _%$%hd191482191580%_
                            _%$%tl191483191583%_
                            _%$%e191484191586%_
                            _%$%hd191485191590%_
                            _%$%tl191486191593%_)
                     (let ((_%$%g191476191596%_ _%$%hd191485191590%_)
                           (_%$%g191477191598%_ _%$%hd191482191580%_))
                       (if (or (gx#identifier? _%$%g191476191596%_)
                               (gx#stx-fixnum? _%$%g191476191596%_))
                           (_%__kont202414202415%_
                            _%$%g191476191596%_
                            _%$%g191477191598%_)
                           (_%__kont202416202417%_
                            _%$%hd191485191590%_
                            _%$%hd191482191580%_))))))
              (if (gx#stx-pair? _%__stx202411202413%_)
                  (let ((_%$%e191478191566%_
                         (gx#syntax-e _%__stx202411202413%_)))
                    (let ((_%$%tl191480191573%_ (##cdr _%$%e191478191566%_))
                          (_%$%hd191479191570%_ (##car _%$%e191478191566%_)))
                      (if (gx#stx-pair? _%$%tl191480191573%_)
                          (let ((_%$%e191481191576%_
                                 (gx#syntax-e _%$%tl191480191573%_)))
                            (let ((_%$%tl191483191583%_
                                   (##cdr _%$%e191481191576%_))
                                  (_%$%hd191482191580%_
                                   (##car _%$%e191481191576%_)))
                              (if (gx#stx-pair? _%$%tl191483191583%_)
                                  (let ((_%$%e191484191586%_
                                         (gx#syntax-e _%$%tl191483191583%_)))
                                    (let ((_%$%tl191486191593%_
                                           (##cdr _%$%e191484191586%_))
                                          (_%$%hd191485191590%_
                                           (##car _%$%e191484191586%_)))
                                      (if (gx#stx-null? _%$%tl191486191593%_)
                                          (_%__match202438202439%_
                                           _%$%e191478191566%_
                                           _%$%hd191479191570%_
                                           _%$%tl191480191573%_
                                           _%$%e191481191576%_
                                           _%$%hd191482191580%_
                                           _%$%tl191483191583%_
                                           _%$%e191484191586%_
                                           _%$%hd191485191590%_
                                           _%$%tl191486191593%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g191474191503%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g191474191503%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g191474191503%_)))))
                  (let () (declare (not safe)) (_%$%g191474191503%_))))))))
    (define |[:0:]#fxflag-unset?|
      (lambda (_%$stx191621%_)
        (let* ((_%__stx202461202463%_ _%$stx191621%_)
               (_%$%g191626191655%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx202461202463%_))))
          (let ((_%__kont202464202465%_
                 (lambda (_%$%g191628191747%_ _%$%g191629191749%_)
                   (cons (gx#datum->syntax '#f '##fx=)
                         (cons (cons (gx#datum->syntax '#f '##fxand)
                                     (cons _%$%g191629191749%_
                                           (cons _%$%g191628191747%_ '())))
                               (cons '0 '())))))
                (_%__kont202466202467%_
                 (lambda (_%$%g191639191692%_ _%$%g191640191694%_)
                   (cons (gx#datum->syntax '#f 'let)
                         (cons (cons _%$%g191639191692%_
                                     (cons _%$%g191639191692%_ '()))
                               (cons (cons (gx#datum->syntax '#f '##fx=)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '##fxand)
                                                       (cons _%$%g191640191694%_
                                                             (cons _%$%g191639191692%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons '0 '())))
                                     '()))))))
            (let ((_%__match202488202489%_
                   (lambda (_%$%e191630191717%_
                            _%$%hd191631191721%_
                            _%$%tl191632191724%_
                            _%$%e191633191727%_
                            _%$%hd191634191731%_
                            _%$%tl191635191734%_
                            _%$%e191636191737%_
                            _%$%hd191637191741%_
                            _%$%tl191638191744%_)
                     (let ((_%$%g191628191747%_ _%$%hd191637191741%_)
                           (_%$%g191629191749%_ _%$%hd191634191731%_))
                       (if (or (gx#identifier? _%$%g191628191747%_)
                               (gx#stx-fixnum? _%$%g191628191747%_))
                           (_%__kont202464202465%_
                            _%$%g191628191747%_
                            _%$%g191629191749%_)
                           (_%__kont202466202467%_
                            _%$%hd191637191741%_
                            _%$%hd191634191731%_))))))
              (if (gx#stx-pair? _%__stx202461202463%_)
                  (let ((_%$%e191630191717%_
                         (gx#syntax-e _%__stx202461202463%_)))
                    (let ((_%$%tl191632191724%_ (##cdr _%$%e191630191717%_))
                          (_%$%hd191631191721%_ (##car _%$%e191630191717%_)))
                      (if (gx#stx-pair? _%$%tl191632191724%_)
                          (let ((_%$%e191633191727%_
                                 (gx#syntax-e _%$%tl191632191724%_)))
                            (let ((_%$%tl191635191734%_
                                   (##cdr _%$%e191633191727%_))
                                  (_%$%hd191634191731%_
                                   (##car _%$%e191633191727%_)))
                              (if (gx#stx-pair? _%$%tl191635191734%_)
                                  (let ((_%$%e191636191737%_
                                         (gx#syntax-e _%$%tl191635191734%_)))
                                    (let ((_%$%tl191638191744%_
                                           (##cdr _%$%e191636191737%_))
                                          (_%$%hd191637191741%_
                                           (##car _%$%e191636191737%_)))
                                      (if (gx#stx-null? _%$%tl191638191744%_)
                                          (_%__match202488202489%_
                                           _%$%e191630191717%_
                                           _%$%hd191631191721%_
                                           _%$%tl191632191724%_
                                           _%$%e191633191727%_
                                           _%$%hd191634191731%_
                                           _%$%tl191635191734%_
                                           _%$%e191636191737%_
                                           _%$%hd191637191741%_
                                           _%$%tl191638191744%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g191626191655%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g191626191655%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g191626191655%_)))))
                  (let () (declare (not safe)) (_%$%g191626191655%_))))))))
    (define |[:0:]#@type-opaque?|
      (let ((__tmp202819 (gx#datum->syntax '#f 'type-opaque?))
            (__tmp202818 (gx#datum->syntax '#f '__type-opaque?))
            (__tmp202817
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':~)
                               (cons (gx#datum->syntax '#f '##type?)
                                     (cons (gx#datum->syntax '#f ':-)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202819
         __tmp202818
         __tmp202817)))
    (define |[:0:]#@class-type-opaque?|
      (let ((__tmp202822 (gx#datum->syntax '#f 'class-type-opaque?))
            (__tmp202821 (gx#datum->syntax '#f '__class-type-opaque?))
            (__tmp202820
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202822
         __tmp202821
         __tmp202820)))
    (define |[:0:]#@type-extensible?|
      (let ((__tmp202825 (gx#datum->syntax '#f 'type-extensible?))
            (__tmp202824 (gx#datum->syntax '#f '__type-extensible?))
            (__tmp202823
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':~)
                               (cons (gx#datum->syntax '#f '##type?)
                                     (cons (gx#datum->syntax '#f ':-)
                                           (cons (gx#datum->syntax '#f ':t)
                                                 '())))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202825
         __tmp202824
         __tmp202823)))
    (define |[:0:]#@class-type-final?|
      (let ((__tmp202828 (gx#datum->syntax '#f 'class-type-final?))
            (__tmp202827 (gx#datum->syntax '#f '__class-type-final?))
            (__tmp202826
             (cons (cons (gx#datum->syntax '#f 'type)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202828
         __tmp202827
         __tmp202826)))
    (define |[:0:]#@class-type-abstract?|
      (let ((__tmp202834 (gx#datum->syntax '#f 'class-type-abstract?))
            (__tmp202833 (cons (gx#datum->syntax '#f 'klass) '()))
            (__tmp202829
             (cons (cons (gx#datum->syntax
                          |[1]#_g202831_|
                          'return-contract
                          '#f
                          '#f)
                         (cons (cons (gx#datum->syntax
                                      |[1]#_g202832_|
                                      'using
                                      '#f
                                      '#f)
                                     (cons (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'klass)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            ':class)
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'fxflag-unset?)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '##type-flags)
                           (cons (gx#datum->syntax '#f 'klass) '()))
                     (cons (gx#datum->syntax '#f 'type-flag-concrete) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons (gx#datum->syntax '#f ':boolean)
                                     (cons '#t '()))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~Interface[1]#make-dispatch-expander|
         __tmp202834
         __tmp202833
         __tmp202829)))
    (define |[:0:]#@class-type-struct?|
      (let ((__tmp202837 (gx#datum->syntax '#f 'class-type-struct?))
            (__tmp202836 (gx#datum->syntax '#f '__class-type-struct?))
            (__tmp202835
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202837
         __tmp202836
         __tmp202835)))
    (define |[:0:]#@class-type-sealed?|
      (let ((__tmp202840 (gx#datum->syntax '#f 'class-type-sealed?))
            (__tmp202839 (gx#datum->syntax '#f '__class-type-sealed?))
            (__tmp202838
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202840
         __tmp202839
         __tmp202838)))
    (define |[:0:]#@class-type-metaclass?|
      (let ((__tmp202843 (gx#datum->syntax '#f 'class-type-metaclass?))
            (__tmp202842 (gx#datum->syntax '#f '__class-type-metaclass?))
            (__tmp202841
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202843
         __tmp202842
         __tmp202841)))
    (define |[:0:]#@class-type-system?|
      (let ((__tmp202846 (gx#datum->syntax '#f 'class-type-system?))
            (__tmp202845 (gx#datum->syntax '#f '__class-type-system?))
            (__tmp202844
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202846
         __tmp202845
         __tmp202844)))
    (define |[:0:]#@class-type-acyclic?|
      (let ((__tmp202849 (gx#datum->syntax '#f 'class-type-acyclic?))
            (__tmp202848 (gx#datum->syntax '#f '__class-type-acyclic?))
            (__tmp202847
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202849
         __tmp202848
         __tmp202847)))
    (define |[:0:]#defrefset|
      (lambda (_%stx191772%_)
        (let* ((_%$%g191775191796%_
                (lambda (_%$%g191776191792%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g191776191792%_)))
               (_%$%g191774192024%_
                (lambda (_%$%g191776191800%_)
                  (if (gx#stx-pair? _%$%g191776191800%_)
                      (let ((_%$%e191779191803%_
                             (gx#syntax-e _%$%g191776191800%_)))
                        (let ((_%$%hd191780191807%_
                               (##car _%$%e191779191803%_))
                              (_%$%tl191781191810%_
                               (##cdr _%$%e191779191803%_)))
                          (if (gx#stx-pair? _%$%tl191781191810%_)
                              (let ((_%$%e191782191813%_
                                     (gx#syntax-e _%$%tl191781191810%_)))
                                (let ((_%$%hd191783191817%_
                                       (##car _%$%e191782191813%_))
                                      (_%$%tl191784191820%_
                                       (##cdr _%$%e191782191813%_)))
                                  (if (gx#stx-pair? _%$%hd191783191817%_)
                                      (let ((_%$%e191785191823%_
                                             (gx#syntax-e
                                              _%$%hd191783191817%_)))
                                        (let ((_%$%hd191786191827%_
                                               (##car _%$%e191785191823%_))
                                              (_%$%tl191787191830%_
                                               (##cdr _%$%e191785191823%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl191787191830%_)
                                              (let ((_%$%e191788191833%_
                                                     (gx#syntax-e
                                                      _%$%tl191787191830%_)))
                                                (let ((_%$%hd191789191837%_
                                                       (##car _%$%e191788191833%_))
                                                      (_%$%tl191790191840%_
                                                       (##cdr _%$%e191788191833%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl191790191840%_)
                                                      (if (gx#stx-null?
                                                           _%$%tl191784191820%_)
                                                          (let* ((_%$%g191863191871%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g191864191867%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g191864191867%_)))
                         (_%$%g191862192020%_
                          (lambda (_%$%g191864191875%_)
                            (let* ((_%$%g191890191898%_
                                    (lambda (_%$%g191891191894%_)
                                      (gx#raise-syntax-error
                                       '#f
                                       '"Bad syntax; invalid match target"
                                       _%$%g191891191894%_)))
                                   (_%$%g191889192016%_
                                    (lambda (_%$%g191891191902%_)
                                      (let* ((_%$%g191918191926%_
                                              (lambda (_%$%g191919191922%_)
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%$%g191919191922%_)))
                                             (_%$%g191917192012%_
                                              (lambda (_%$%g191919191930%_)
                                                (let* ((_%$%g191946191954%_
                                                        (lambda (_%$%g191947191950%_)
                                                          (gx#raise-syntax-error
                                                           '#f
                                                           '"Bad syntax; invalid match target"
                                                           _%$%g191947191950%_)))
                                                       (_%$%g191945192008%_
                                                        (lambda (_%$%g191947191958%_)
                                                          (let* ((_%$%g191974191982%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g191975191978%_)
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g191975191978%_)))
                         (_%$%g191973192004%_
                          (lambda (_%$%g191975191986%_)
                            (cons (gx#datum->syntax '#f 'begin)
                                  (cons (cons (gx#datum->syntax '#f 'def)
                                              (cons _%$%g191891191902%_
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'begin-annotation)
                        (cons (cons (gx#datum->syntax '#f '@mop.accessor)
                                    (cons _%$%g191864191875%_
                                          (cons _%$%hd191786191827%_
                                                (cons '#t '()))))
                              (cons (cons (gx#datum->syntax '#f 'lambda)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      '())
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##structure-ref)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          (cons _%$%hd191789191837%_
                                (cons (gx#datum->syntax '#f 'class::t)
                                      (cons (cons (gx#datum->syntax '#f 'quote)
                                                  (cons _%$%hd191786191827%_
                                                        '()))
                                            '())))))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (cons (gx#datum->syntax '#f 'def)
                                                    (cons _%$%g191919191930%_
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'begin-annotation)
                              (cons (cons (gx#datum->syntax '#f '@mop.accessor)
                                          (cons _%$%g191864191875%_
                                                (cons _%$%hd191786191827%_
                                                      (cons '#f '()))))
                                    (cons (cons (gx#datum->syntax '#f 'lambda)
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'klass)
                                                            '())
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '##unchecked-structure-ref)
                          (cons (gx#datum->syntax '#f 'klass)
                                (cons _%$%hd191789191837%_
                                      (cons (gx#datum->syntax '#f 'class::t)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'quote)
                                                        (cons _%$%hd191786191827%_
                                                              '()))
                                                  '())))))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'def)
                                                          (cons _%$%g191947191958%_
                                                                (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                     '#f
                                     'begin-annotation)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '@mop.mutator)
                                                (cons _%$%g191864191875%_
                                                      (cons _%$%hd191786191827%_
                                                            (cons '#t '()))))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'lambda)
                                                      (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          (cons (gx#datum->syntax '#f 'val) '()))
                    (cons (cons (gx#datum->syntax '#f '##structure-set!)
                                (cons (gx#datum->syntax '#f 'klass)
                                      (cons (gx#datum->syntax '#f 'val)
                                            (cons _%$%hd191789191837%_
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'class::t)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'quote)
                            (cons _%$%hd191786191827%_ '()))
                      '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'def)
                        (cons _%$%g191975191986%_
                              (cons (cons (gx#datum->syntax
                                           '#f
                                           'begin-annotation)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '@mop.mutator)
                                                      (cons _%$%g191864191875%_
                                                            (cons _%$%hd191786191827%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons '#f '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             'lambda)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'klass)
                                (cons (gx#datum->syntax '#f 'val) '()))
                          (cons (cons (gx#datum->syntax
                                       '#f
                                       '##unchecked-structure-set!)
                                      (cons (gx#datum->syntax '#f 'klass)
                                            (cons (gx#datum->syntax '#f 'val)
                                                  (cons _%$%hd191789191837%_
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               'class::t)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'quote)
                                  (cons _%$%hd191786191827%_ '()))
                            '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '())))
                  '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (__tmp202850
                          (gx#stx-identifier
                           _%$%hd191786191827%_
                           '"&"
                           _%$%g191947191958%_)))
                    (declare (not safe))
                    (_%$%g191973192004%_ __tmp202850))))
               (__tmp202851
                (gx#stx-identifier
                 _%$%hd191786191827%_
                 _%$%g191891191902%_
                 '"-set!")))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%$%g191945192008%_
                                                   __tmp202851))))
                                             (__tmp202852
                                              (gx#stx-identifier
                                               _%$%hd191786191827%_
                                               '"&"
                                               _%$%g191891191902%_)))
                                        (declare (not safe))
                                        (_%$%g191917192012%_ __tmp202852))))
                                   (__tmp202853
                                    (gx#stx-identifier
                                     _%$%hd191786191827%_
                                     '"class-type-"
                                     _%$%hd191786191827%_)))
                              (declare (not safe))
                              (_%$%g191889192016%_ __tmp202853))))
                         (__tmp202854 (gx#core-quote-syntax 'class::t)))
                    (declare (not safe))
                    (_%$%g191862192020%_ __tmp202854))
                  (let ()
                    (declare (not safe))
                    (_%$%g191775191796%_ _%$%g191776191800%_)))
              (let ()
                (declare (not safe))
                (_%$%g191775191796%_ _%$%g191776191800%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g191775191796%_
                                                 _%$%g191776191800%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g191775191796%_
                                         _%$%g191776191800%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g191775191796%_ _%$%g191776191800%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g191775191796%_ _%$%g191776191800%_))))))
          (declare (not safe))
          (_%$%g191774192024%_ _%stx191772%_))))
    (define |[:0:]#defrefset*|
      (lambda (_%$stx192028%_)
        (let* ((_%$%g192032192061%_
                (lambda (_%$%g192033192057%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192033192057%_)))
               (_%$%g192031192157%_
                (lambda (_%$%g192033192065%_)
                  (if (gx#stx-pair? _%$%g192033192065%_)
                      (let ((_%$%e192036192068%_
                             (gx#syntax-e _%$%g192033192065%_)))
                        (let ((_%$%hd192037192072%_
                               (##car _%$%e192036192068%_))
                              (_%$%tl192038192075%_
                               (##cdr _%$%e192036192068%_)))
                          (if (gx#stx-pair/null? _%$%tl192038192075%_)
                              (let ((_g202855_
                                     (gx#syntax-split-splice
                                      _%$%tl192038192075%_
                                      '0)))
                                (begin
                                  (let ((_g202856_
                                         (if (##values? _g202855_)
                                             (##values-length _g202855_)
                                             1)))
                                    (if (not (##fx= _g202856_ 2))
                                        (error "Context expects 2 values"
                                               _g202856_)))
                                  (let ((_%$%target192039192078%_
                                         (##values-ref _g202855_ 0))
                                        (_%$%tl192041192081%_
                                         (##values-ref _g202855_ 1)))
                                    (if (gx#stx-null? _%$%tl192041192081%_)
                                        (letrec ((_%$%loop192042192084%_
                                                  (lambda (_%$%hd192040192088%_
                                                           _%$%field192046192091%_
                                                           _%$%slot192047192092%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd192040192088%_)
                                                        (let ((_%$%e192043192094%_
                                                               (gx#syntax-e
                                                                _%$%hd192040192088%_)))
                                                          (let ((_%$%lp-hd192044192098%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e192043192094%_))
                        (_%$%lp-tl192045192101%_ (##cdr _%$%e192043192094%_)))
                    (if (gx#stx-pair? _%$%lp-hd192044192098%_)
                        (let ((_%$%e192050192104%_
                               (gx#syntax-e _%$%lp-hd192044192098%_)))
                          (let ((_%$%hd192051192108%_
                                 (##car _%$%e192050192104%_))
                                (_%$%tl192052192111%_
                                 (##cdr _%$%e192050192104%_)))
                            (if (gx#stx-pair? _%$%tl192052192111%_)
                                (let ((_%$%e192053192114%_
                                       (gx#syntax-e _%$%tl192052192111%_)))
                                  (let ((_%$%hd192054192118%_
                                         (##car _%$%e192053192114%_))
                                        (_%$%tl192055192121%_
                                         (##cdr _%$%e192053192114%_)))
                                    (if (gx#stx-null? _%$%tl192055192121%_)
                                        (let ((__tmp202858
                                               (cons _%$%hd192054192118%_
                                                     _%$%field192046192091%_))
                                              (__tmp202857
                                               (cons _%$%hd192051192108%_
                                                     _%$%slot192047192092%_)))
                                          (declare (not safe))
                                          (_%$%loop192042192084%_
                                           _%$%lp-tl192045192101%_
                                           __tmp202858
                                           __tmp202857))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g192032192061%_
                                           _%$%g192033192065%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g192032192061%_ _%$%g192033192065%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g192032192061%_ _%$%g192033192065%_)))))
                (let ((_%$%field192048192124%_
                       (reverse _%$%field192046192091%_))
                      (_%$%slot192049192126%_
                       (reverse _%$%slot192047192092%_)))
                  (cons (gx#datum->syntax '#f 'begin)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%field192048192124%_
                           _%$%slot192049192126%_)
                          (let ((__tmp202859
                                 (lambda (_%$%g192145192149%_
                                          _%$%g192146192152%_
                                          _%$%g192147192154%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'defrefset)
                                               (cons (cons _%$%g192146192152%_
                                                           (cons _%$%g192145192149%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))
                                         _%$%g192147192154%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp202859
                             '()
                             _%$%field192048192124%_
                             _%$%slot192049192126%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop192042192084%_
                                             _%$%target192039192078%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g192032192061%_
                                           _%$%g192033192065%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192032192061%_ _%$%g192033192065%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192032192061%_ _%$%g192033192065%_))))))
          (declare (not safe))
          (_%$%g192031192157%_ _%$stx192028%_))))
    (define |[:0:]#@class-type-field-list|
      (let ((__tmp202862 (gx#datum->syntax '#f 'class-type-field-list))
            (__tmp202861 (gx#datum->syntax '#f '__class-type-field-list))
            (__tmp202860
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202862
         __tmp202861
         __tmp202860)))
    (define |[:0:]#@class-type-slot-list|
      (let ((__tmp202865 (gx#datum->syntax '#f 'class-type-slot-list))
            (__tmp202864 (gx#datum->syntax '#f '__class-type-slot-list))
            (__tmp202863
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202865
         __tmp202864
         __tmp202863)))
    (define |[:0:]#@class-type-field-count|
      (let ((__tmp202868 (gx#datum->syntax '#f 'class-type-field-count))
            (__tmp202867 (gx#datum->syntax '#f '__class-type-field-count))
            (__tmp202866
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202868
         __tmp202867
         __tmp202866)))
    (define |[:0:]#@class-type-seal!|
      (let ((__tmp202871 (gx#datum->syntax '#f 'class-type-seal!))
            (__tmp202870 (gx#datum->syntax '#f '__class-type-seal!))
            (__tmp202869
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202871
         __tmp202870
         __tmp202869)))
    (define |[:0:]#@class-type-properties-put!|
      (let ((__tmp202874 (gx#datum->syntax '#f 'class-type-properties-put!))
            (__tmp202873 (gx#datum->syntax '#f '__class-type-properties-put!))
            (__tmp202872
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'key)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':keyword)
                                           '())))
                         (cons (gx#datum->syntax '#f 'val) '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202874
         __tmp202873
         __tmp202872)))
    (define |[:0:]#@class-type-printable-slots|
      (let ((__tmp202877 (gx#datum->syntax '#f 'class-type-printable-slots))
            (__tmp202876 (gx#datum->syntax '#f '__class-type-printable-slots))
            (__tmp202875
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202877
         __tmp202876
         __tmp202875)))
    (define |[:0:]#@substruct?|
      (let ((__tmp202880 (gx#datum->syntax '#f 'substruct?))
            (__tmp202879 (gx#datum->syntax '#f '__substruct?))
            (__tmp202878
             (cons (cons (gx#datum->syntax '#f 'maybe-sub-struct)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'maybe-super-struct)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202880
         __tmp202879
         __tmp202878)))
    (define |[:0:]#@make-class-type|
      (let ((__tmp202883 (gx#datum->syntax '#f 'make-class-type))
            (__tmp202882 (gx#datum->syntax '#f '__make-class-type))
            (__tmp202881
             (cons (cons (gx#datum->syntax '#f 'id)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':symbol) '())))
                   (cons (cons (gx#datum->syntax '#f 'name)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'direct-supers)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'List)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':class)
                                                             '()))
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'direct-slots)
                                           (cons (gx#datum->syntax '#f ':)
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              'List)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            ':symbol)
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (cons (cons (gx#datum->syntax
                                                  '#f
                                                  'properties)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            'AList)
                           (cons (gx#datum->syntax '#f ':t)
                                 (cons (gx#datum->syntax '#f ':t) '())))
                     '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'constructor)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':~)
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  '?)
                                 (cons (cons (gx#datum->syntax '#f 'or)
                                             (cons (gx#datum->syntax '#f 'not)
                                                   (cons (gx#datum->syntax
                                                          '#f
                                                          'symbol?)
                                                         '())))
                                       '()))
                           (cons (gx#datum->syntax '#f ':-)
                                 (cons (gx#datum->syntax '#f ':symbol) '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202883
         __tmp202882
         __tmp202881)))
    (define |[:0:]#@class-precedence-list|
      (let ((__tmp202886 (gx#datum->syntax '#f 'class-precedence-list))
            (__tmp202885 (gx#datum->syntax '#f '__class-precedence-list))
            (__tmp202884
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202886
         __tmp202885
         __tmp202884)))
    (define |[:0:]#@make-class-predicate|
      (let ((__tmp202889 (gx#datum->syntax '#f 'make-class-predicate))
            (__tmp202888 (gx#datum->syntax '#f '__make-class-predicate))
            (__tmp202887
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202889
         __tmp202888
         __tmp202887)))
    (define |[:0:]#if-class-slot-field|
      (lambda (_%$stx192162%_)
        (let* ((_%$%g192166192200%_
                (lambda (_%$%g192167192196%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192167192196%_)))
               (_%$%g192165192311%_
                (lambda (_%$%g192167192204%_)
                  (if (gx#stx-pair? _%$%g192167192204%_)
                      (let ((_%$%e192174192207%_
                             (gx#syntax-e _%$%g192167192204%_)))
                        (let ((_%$%hd192175192211%_
                               (##car _%$%e192174192207%_))
                              (_%$%tl192176192214%_
                               (##cdr _%$%e192174192207%_)))
                          (if (gx#stx-pair? _%$%tl192176192214%_)
                              (let ((_%$%e192177192217%_
                                     (gx#syntax-e _%$%tl192176192214%_)))
                                (let ((_%$%hd192178192221%_
                                       (##car _%$%e192177192217%_))
                                      (_%$%tl192179192224%_
                                       (##cdr _%$%e192177192217%_)))
                                  (if (gx#stx-pair? _%$%tl192179192224%_)
                                      (let ((_%$%e192180192227%_
                                             (gx#syntax-e
                                              _%$%tl192179192224%_)))
                                        (let ((_%$%hd192181192231%_
                                               (##car _%$%e192180192227%_))
                                              (_%$%tl192182192234%_
                                               (##cdr _%$%e192180192227%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192182192234%_)
                                              (let ((_%$%e192183192237%_
                                                     (gx#syntax-e
                                                      _%$%tl192182192234%_)))
                                                (let ((_%$%hd192184192241%_
                                                       (##car _%$%e192183192237%_))
                                                      (_%$%tl192185192244%_
                                                       (##cdr _%$%e192183192237%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl192185192244%_)
                                                      (let ((_%$%e192186192247%_
                                                             (gx#syntax-e
                                                              _%$%tl192185192244%_)))
                                                        (let ((_%$%hd192187192251%_
                                                               (##car _%$%e192186192247%_))
                                                              (_%$%tl192188192254%_
                                                               (##cdr _%$%e192186192247%_)))
                                                          (if (gx#stx-pair?
                                                               _%$%tl192188192254%_)
                                                              (let ((_%$%e192189192257%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gx#syntax-e _%$%tl192188192254%_)))
                        (let ((_%$%hd192190192261%_
                               (##car _%$%e192189192257%_))
                              (_%$%tl192191192264%_
                               (##cdr _%$%e192189192257%_)))
                          (if (gx#stx-pair? _%$%tl192191192264%_)
                              (let ((_%$%e192192192267%_
                                     (gx#syntax-e _%$%tl192191192264%_)))
                                (let ((_%$%hd192193192271%_
                                       (##car _%$%e192192192267%_))
                                      (_%$%tl192194192274%_
                                       (##cdr _%$%e192192192267%_)))
                                  (if (gx#stx-null? _%$%tl192194192274%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'field)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'symbolic-table-ref)
                            (cons (cons (gx#datum->syntax
                                         '#f
                                         '&class-type-slot-table)
                                        (cons _%$%hd192178192221%_ '()))
                                  (cons _%$%hd192181192231%_ (cons '#f '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'cond)
                                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                         '#f
                                         'not)
                                        (cons (gx#datum->syntax '#f 'field)
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'abort!)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'error)
                                                          (cons '"unknown slot"
                                                                (cons 'class:
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd192178192221%_
                                    (cons 'slot:
                                          (cons _%$%hd192181192231%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        '()))
                            (cons (cons (cons (gx#datum->syntax
                                               '#f
                                               'class-type-final?)
                                              (cons _%$%hd192178192221%_ '()))
                                        (cons (cons _%$%hd192184192241%_
                                                    (cons _%$%hd192178192221%_
                                                          (cons _%$%hd192181192231%_
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'field)
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  (cons (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'class-type-struct?)
                                                    (cons _%$%hd192178192221%_
                                                          '()))
                                              (cons (cons _%$%hd192187192251%_
                                                          (cons _%$%hd192178192221%_
                                                                (cons _%$%hd192181192231%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (gx#datum->syntax '#f 'field) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'let)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'strukt)
                              (cons (cons (gx#datum->syntax '#f 'base-struct/1)
                                          (cons _%$%hd192178192221%_ '()))
                                    '()))
                        (cons (cons (gx#datum->syntax '#f 'and)
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 'class-type?)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       'strukt)
                                                      '()))
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       '##fx<)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'field)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 '##vector-length)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '&class-type-slot-vector)
                                            (cons (gx#datum->syntax
                                                   '#f
                                                   'strukt)
                                                  '()))
                                      '()))
                          '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '())))
                              '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons _%$%hd192190192261%_
                                                                (cons _%$%hd192178192221%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd192181192231%_
                                    (cons (gx#datum->syntax '#f 'field) '()))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'else)
                                                          (cons (cons _%$%hd192193192271%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd192178192221%_
                                    (cons _%$%hd192181192231%_
                                          (cons (gx#datum->syntax '#f 'field)
                                                '()))))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '()))))))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192166192200%_
                                         _%$%g192167192204%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192166192200%_ _%$%g192167192204%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192166192200%_ _%$%g192167192204%_)))))
              (let ()
                (declare (not safe))
                (_%$%g192166192200%_ _%$%g192167192204%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192166192200%_
                                                 _%$%g192167192204%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192166192200%_
                                         _%$%g192167192204%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192166192200%_ _%$%g192167192204%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192166192200%_ _%$%g192167192204%_))))))
          (declare (not safe))
          (_%$%g192165192311%_ _%$stx192162%_))))
    (define |[:0:]#@make-class-slot-accessor|
      (let ((__tmp202892 (gx#datum->syntax '#f 'make-class-slot-accessor))
            (__tmp202891 (gx#datum->syntax '#f '__make-class-slot-accessor))
            (__tmp202890
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202892
         __tmp202891
         __tmp202890)))
    (define |[:0:]#@make-class-slot-mutator|
      (let ((__tmp202895 (gx#datum->syntax '#f 'make-class-slot-mutator))
            (__tmp202894 (gx#datum->syntax '#f '__make-class-slot-mutator))
            (__tmp202893
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202895
         __tmp202894
         __tmp202893)))
    (define |[:0:]#@make-class-slot-unchecked-accessor|
      (let ((__tmp202898
             (gx#datum->syntax '#f 'make-class-slot-unchecked-accessor))
            (__tmp202897
             (gx#datum->syntax '#f '__make-class-slot-unchecked-accessor))
            (__tmp202896
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202898
         __tmp202897
         __tmp202896)))
    (define |[:0:]#@make-class-slot-unchecked-mutator|
      (let ((__tmp202901
             (gx#datum->syntax '#f 'make-class-slot-unchecked-mutator))
            (__tmp202900
             (gx#datum->syntax '#f '__make-class-slot-unchecked-mutator))
            (__tmp202899
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202901
         __tmp202900
         __tmp202899)))
    (define |[:0:]#@class-slot-offset|
      (let ((__tmp202904 (gx#datum->syntax '#f 'class-slot-offset))
            (__tmp202903 (gx#datum->syntax '#f '__class-slot-offset))
            (__tmp202902
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbolic)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202904
         __tmp202903
         __tmp202902)))
    (define |[:0:]#__checked-class-slot-offset|
      (lambda (_%$stx192315%_)
        (let* ((_%$%g192319192341%_
                (lambda (_%$%g192320192337%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192320192337%_)))
               (_%$%g192318192410%_
                (lambda (_%$%g192320192345%_)
                  (if (gx#stx-pair? _%$%g192320192345%_)
                      (let ((_%$%e192324192348%_
                             (gx#syntax-e _%$%g192320192345%_)))
                        (let ((_%$%hd192325192352%_
                               (##car _%$%e192324192348%_))
                              (_%$%tl192326192355%_
                               (##cdr _%$%e192324192348%_)))
                          (if (gx#stx-pair? _%$%tl192326192355%_)
                              (let ((_%$%e192327192358%_
                                     (gx#syntax-e _%$%tl192326192355%_)))
                                (let ((_%$%hd192328192362%_
                                       (##car _%$%e192327192358%_))
                                      (_%$%tl192329192365%_
                                       (##cdr _%$%e192327192358%_)))
                                  (if (gx#stx-pair? _%$%tl192329192365%_)
                                      (let ((_%$%e192330192368%_
                                             (gx#syntax-e
                                              _%$%tl192329192365%_)))
                                        (let ((_%$%hd192331192372%_
                                               (##car _%$%e192330192368%_))
                                              (_%$%tl192332192375%_
                                               (##cdr _%$%e192330192368%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192332192375%_)
                                              (let ((_%$%e192333192378%_
                                                     (gx#syntax-e
                                                      _%$%tl192332192375%_)))
                                                (let ((_%$%hd192334192382%_
                                                       (##car _%$%e192333192378%_))
                                                      (_%$%tl192335192385%_
                                                       (##cdr _%$%e192333192378%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl192335192385%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'actual)
                                (cons (cons (gx#datum->syntax '#f 'and)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##structure?)
                                                        (cons _%$%hd192331192372%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##structure-type)
                                                              (cons _%$%hd192331192372%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'and)
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'class-type?)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'actual)
                            '()))
                (cons (cons (gx#datum->syntax '#f 'subclass?)
                            (cons (gx#datum->syntax '#f 'actual)
                                  (cons _%$%hd192328192362%_ '())))
                      '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'or)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'class-slot-offset)
                            (cons (gx#datum->syntax '#f 'actual)
                                  (cons _%$%hd192334192382%_ '())))
                      (cons (cons (gx#datum->syntax '#f '__slot-error)
                                  (cons _%$%hd192331192372%_
                                        (cons _%$%hd192334192382%_ '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'not-an-instance)
                                                              (cons _%$%hd192331192372%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$%hd192328192362%_ '())))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g192319192341%_ _%$%g192320192345%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192319192341%_
                                                 _%$%g192320192345%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192319192341%_
                                         _%$%g192320192345%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192319192341%_ _%$%g192320192345%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192319192341%_ _%$%g192320192345%_))))))
          (declare (not safe))
          (_%$%g192318192410%_ _%$stx192315%_))))
    (define |[:0:]#@class-slot-ref|
      (let ((__tmp202907 (gx#datum->syntax '#f 'class-slot-ref))
            (__tmp202906 (gx#datum->syntax '#f '__class-slot-ref))
            (__tmp202905
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'slot)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbolic)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202907
         __tmp202906
         __tmp202905)))
    (define |[:0:]#@class-slot-set!|
      (let ((__tmp202910 (gx#datum->syntax '#f 'class-slot-set!))
            (__tmp202909 (gx#datum->syntax '#f '__class-slot-set!))
            (__tmp202908
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'slot)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbolic)
                                                 '())))
                               (cons (gx#datum->syntax '#f 'val) '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202910
         __tmp202909
         __tmp202908)))
    (define |[:0:]#__slot-e|
      (lambda (_%$stx192414%_)
        (let* ((_%$%g192418192444%_
                (lambda (_%$%g192419192440%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192419192440%_)))
               (_%$%g192417192527%_
                (lambda (_%$%g192419192448%_)
                  (if (gx#stx-pair? _%$%g192419192448%_)
                      (let ((_%$%e192424192451%_
                             (gx#syntax-e _%$%g192419192448%_)))
                        (let ((_%$%hd192425192455%_
                               (##car _%$%e192424192451%_))
                              (_%$%tl192426192458%_
                               (##cdr _%$%e192424192451%_)))
                          (if (gx#stx-pair? _%$%tl192426192458%_)
                              (let ((_%$%e192427192461%_
                                     (gx#syntax-e _%$%tl192426192458%_)))
                                (let ((_%$%hd192428192465%_
                                       (##car _%$%e192427192461%_))
                                      (_%$%tl192429192468%_
                                       (##cdr _%$%e192427192461%_)))
                                  (if (gx#stx-pair? _%$%tl192429192468%_)
                                      (let ((_%$%e192430192471%_
                                             (gx#syntax-e
                                              _%$%tl192429192468%_)))
                                        (let ((_%$%hd192431192475%_
                                               (##car _%$%e192430192471%_))
                                              (_%$%tl192432192478%_
                                               (##cdr _%$%e192430192471%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192432192478%_)
                                              (let ((_%$%e192433192481%_
                                                     (gx#syntax-e
                                                      _%$%tl192432192478%_)))
                                                (let ((_%$%hd192434192485%_
                                                       (##car _%$%e192433192481%_))
                                                      (_%$%tl192435192488%_
                                                       (##cdr _%$%e192433192481%_)))
                                                  (if (gx#stx-pair?
                                                       _%$%tl192435192488%_)
                                                      (let ((_%$%e192436192491%_
                                                             (gx#syntax-e
                                                              _%$%tl192435192488%_)))
                                                        (let ((_%$%hd192437192495%_
                                                               (##car _%$%e192436192491%_))
                                                              (_%$%tl192438192498%_
                                                               (##cdr _%$%e192436192491%_)))
                                                          (if (gx#stx-null?
                                                               _%$%tl192438192498%_)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'let)
                            (cons (cons (gx#datum->syntax '#f 'klass)
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     'class-of)
                                                    (cons _%$%hd192428192465%_
                                                          '()))
                                              '()))
                                  (cons (cons (gx#datum->syntax '#f 'cond)
                                              (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'class-slot-offset)
                        (cons (gx#datum->syntax '#f 'klass)
                              (cons _%$%hd192431192475%_ '())))
                  (cons (gx#datum->syntax '#f '=>)
                        (cons _%$%hd192434192485%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'else)
                        (cons (cons _%$%hd192437192495%_
                                    (cons _%$%hd192428192465%_
                                          (cons _%$%hd192431192475%_ '())))
                              '()))
                  '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '())))
                      (let ()
                        (declare (not safe))
                        (_%$%g192418192444%_ _%$%g192419192448%_)))))
              (let ()
                (declare (not safe))
                (_%$%g192418192444%_ _%$%g192419192448%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192418192444%_
                                                 _%$%g192419192448%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192418192444%_
                                         _%$%g192419192448%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192418192444%_ _%$%g192419192448%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192418192444%_ _%$%g192419192448%_))))))
          (declare (not safe))
          (_%$%g192417192527%_ _%$stx192414%_))))
    (define |[:0:]#@slot-ref|
      (let ((__tmp202913 (gx#datum->syntax '#f 'slot-ref))
            (__tmp202912 (gx#datum->syntax '#f '__slot-ref))
            (__tmp202911
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'E)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':procedure)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':=)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              '__slot-error)
                                                             '())))))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202913
         __tmp202912
         __tmp202911)))
    (define |[:0:]#@slot-set!|
      (let ((__tmp202916 (gx#datum->syntax '#f 'slot-set!))
            (__tmp202915 (gx#datum->syntax '#f '__slot-set!))
            (__tmp202914
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'slot)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (gx#datum->syntax '#f 'val)
                               (cons (cons (gx#datum->syntax '#f 'E)
                                           (cons (gx#datum->syntax '#f ':)
                                                 (cons (gx#datum->syntax
                                                        '#f
                                                        ':procedure)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':=)
                                                             (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '__slot-error)
                           '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202916
         __tmp202915
         __tmp202914)))
    (define |[:0:]#@subclass?|
      (let ((__tmp202919 (gx#datum->syntax '#f 'subclass?))
            (__tmp202918 (gx#datum->syntax '#f '__subclass?))
            (__tmp202917
             (cons (cons (gx#datum->syntax '#f 'maybe-sub-class)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'maybe-super-class)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':class)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202919
         __tmp202918
         __tmp202917)))
    (define |[:0:]#@direct-instance?|
      (let ((__tmp202922 (gx#datum->syntax '#f 'direct-instance?))
            (__tmp202921 (gx#datum->syntax '#f '__direct-instance?))
            (__tmp202920
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202922
         __tmp202921
         __tmp202920)))
    (define |[:0:]#@struct-instance?|
      (let ((__tmp202925 (gx#datum->syntax '#f 'struct-instance?))
            (__tmp202924 (gx#datum->syntax '#f '__struct-instance?))
            (__tmp202923
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202925
         __tmp202924
         __tmp202923)))
    (define |[:0:]#@class-instance?|
      (let ((__tmp202928 (gx#datum->syntax '#f 'class-instance?))
            (__tmp202927 (gx#datum->syntax '#f '__class-instance?))
            (__tmp202926
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202928
         __tmp202927
         __tmp202926)))
    (define |[:0:]#@object-class|
      (let ((__tmp202931 (gx#datum->syntax '#f 'object-class))
            (__tmp202930 (gx#datum->syntax '#f '__object-class))
            (__tmp202929
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202931
         __tmp202930
         __tmp202929)))
    (define |[:0:]#@object-fill!|
      (let ((__tmp202934 (gx#datum->syntax '#f 'object-fill!))
            (__tmp202933 (gx#datum->syntax '#f '__object-fill!))
            (__tmp202932
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (cons (gx#datum->syntax '#f 'fill) '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202934
         __tmp202933
         __tmp202932)))
    (define |[:0:]#check-concrete-class!|
      (lambda (_%$stx192531%_)
        (let* ((_%$%g192535192549%_
                (lambda (_%$%g192536192545%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192536192545%_)))
               (_%$%g192534192590%_
                (lambda (_%$%g192536192553%_)
                  (if (gx#stx-pair? _%$%g192536192553%_)
                      (let ((_%$%e192538192556%_
                             (gx#syntax-e _%$%g192536192553%_)))
                        (let ((_%$%hd192539192560%_
                               (##car _%$%e192538192556%_))
                              (_%$%tl192540192563%_
                               (##cdr _%$%e192538192556%_)))
                          (if (gx#stx-pair? _%$%tl192540192563%_)
                              (let ((_%$%e192541192566%_
                                     (gx#syntax-e _%$%tl192540192563%_)))
                                (let ((_%$%hd192542192570%_
                                       (##car _%$%e192541192566%_))
                                      (_%$%tl192543192573%_
                                       (##cdr _%$%e192541192566%_)))
                                  (if (gx#stx-null? _%$%tl192543192573%_)
                                      (cons (gx#datum->syntax '#f 'let)
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'type)
                                                        (cons _%$%hd192542192570%_
                                                              '()))
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'when)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'class-type-abstract?)
                                  (cons (gx#datum->syntax '#f 'type) '()))
                            (cons (cons (gx#datum->syntax '#f 'error)
                                        (cons '"cannot instantiate abstract class"
                                              (cons 'class:
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           'type)
                                                          '()))))
                                  '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192535192549%_
                                         _%$%g192536192553%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192535192549%_ _%$%g192536192553%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192535192549%_ _%$%g192536192553%_))))))
          (declare (not safe))
          (_%$%g192534192590%_ _%$stx192531%_))))
    (define |[:0:]#@struct-instance-init!|
      (let ((__tmp202937 (gx#datum->syntax '#f 'struct-instance-init!))
            (__tmp202936 (gx#datum->syntax '#f '__struct-instance-init!))
            (__tmp202935
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202937
         __tmp202936
         __tmp202935)))
    (define |[:0:]#@class-instance-init!|
      (let ((__tmp202940 (gx#datum->syntax '#f 'class-instance-init!))
            (__tmp202939 (gx#datum->syntax '#f '__class-instance-init!))
            (__tmp202938
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   (gx#datum->syntax '#f 'args))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202940
         __tmp202939
         __tmp202938)))
    (define |[:0:]#@constructor-init!|
      (let ((__tmp202943 (gx#datum->syntax '#f 'constructor-init!))
            (__tmp202942 (gx#datum->syntax '#f '__constructor-init!))
            (__tmp202941
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (cons (gx#datum->syntax '#f 'kons-id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'obj)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':object)
                                                 '())))
                               (gx#datum->syntax '#f 'args))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202943
         __tmp202942
         __tmp202941)))
    (define |[:0:]#@struct-copy|
      (let ((__tmp202946 (gx#datum->syntax '#f 'struct-copy))
            (__tmp202945 (gx#datum->syntax '#f '__struct-copy))
            (__tmp202944
             (cons (cons (gx#datum->syntax '#f 'struct)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202946
         __tmp202945
         __tmp202944)))
    (define |[:0:]#@struct->list|
      (let ((__tmp202949 (gx#datum->syntax '#f 'struct->list))
            (__tmp202948 (gx#datum->syntax '#f '__struct->list))
            (__tmp202947
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202949
         __tmp202948
         __tmp202947)))
    (define |[:0:]#@class->list|
      (let ((__tmp202952 (gx#datum->syntax '#f 'class->list))
            (__tmp202951 (gx#datum->syntax '#f '__class->list))
            (__tmp202950
             (cons (cons (gx#datum->syntax '#f 'obj)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':object) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202952
         __tmp202951
         __tmp202950)))
    (define |[:0:]#@call-method|
      (let ((__tmp202955 (gx#datum->syntax '#f 'call-method))
            (__tmp202954 (gx#datum->syntax '#f '__call-method))
            (__tmp202953
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (gx#datum->syntax '#f 'args)))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202955
         __tmp202954
         __tmp202953)))
    (define |[:0:]#@method-ref|
      (let ((__tmp202958 (gx#datum->syntax '#f 'method-ref))
            (__tmp202957 (gx#datum->syntax '#f '__method-ref))
            (__tmp202956
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202958
         __tmp202957
         __tmp202956)))
    (define |[:0:]#@bound-method-ref|
      (let ((__tmp202961 (gx#datum->syntax '#f 'bound-method-ref))
            (__tmp202960 (gx#datum->syntax '#f '__bound-method-ref))
            (__tmp202959
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202961
         __tmp202960
         __tmp202959)))
    (define |[:0:]#@checked-bound-method-ref|
      (let ((__tmp202964 (gx#datum->syntax '#f 'checked-bound-method-ref))
            (__tmp202963 (gx#datum->syntax '#f '__checked-bound-method-ref))
            (__tmp202962
             (cons (gx#datum->syntax '#f 'obj)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202964
         __tmp202963
         __tmp202962)))
    (define |[:0:]#@find-method|
      (let ((__tmp202967 (gx#datum->syntax '#f 'find-method))
            (__tmp202966 (gx#datum->syntax '#f '__find-method))
            (__tmp202965
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202967
         __tmp202966
         __tmp202965)))
    (define |[:0:]#@__class-initializer|
      (let ((__tmp202973 (gx#datum->syntax '#f '__class-initializer))
            (__tmp202972
             (cons (gx#datum->syntax '#f 'klass)
                   (cons (gx#datum->syntax '#f 'obj) '())))
            (__tmp202968
             (cons (cons (gx#datum->syntax
                          |[1]#_g202970_|
                          'return-contract
                          '#f
                          '#f)
                         (cons (cons (gx#datum->syntax
                                      |[1]#_g202971_|
                                      'using
                                      '#f
                                      '#f)
                                     (cons '()
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'or)
                                                       (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '#f
                            '&class-type-initializer)
                           (cons (gx#datum->syntax '#f 'klass) '()))
                     (cons (cons (gx#datum->syntax
                                  '#f
                                  '__resolve-class-initializer)
                                 (cons (gx#datum->syntax '#f 'klass)
                                       (cons (gx#datum->syntax '#f 'obj) '())))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f ':-)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        'Maybe)
                                                       (cons (gx#datum->syntax
                                                              '#f
                                                              ':procedure)
                                                             '()))
                                                 '()))
                                     (cons '#t '()))))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~Interface[1]#make-dispatch-expander|
         __tmp202973
         __tmp202972
         __tmp202968)))
    (define |[:0:]#@mixin-find-method|
      (let ((__tmp202976 (gx#datum->syntax '#f 'mixin-find-method))
            (__tmp202975 (gx#datum->syntax '#f '__mixin-find-method))
            (__tmp202974
             (cons (gx#datum->syntax '#f 'mixins)
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202976
         __tmp202975
         __tmp202974)))
    (define |[:0:]#@direct-method-ref|
      (let ((__tmp202979 (gx#datum->syntax '#f 'direct-method-ref))
            (__tmp202978 (gx#datum->syntax '#f '__direct-method-ref))
            (__tmp202977
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202979
         __tmp202978
         __tmp202977)))
    (define |[:0:]#@mixin-method-ref|
      (let ((__tmp202982 (gx#datum->syntax '#f 'mixin-method-ref))
            (__tmp202981 (gx#datum->syntax '#f '__mixin-method-ref))
            (__tmp202980
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202982
         __tmp202981
         __tmp202980)))
    (define |[:0:]#@bind-method!|
      (let ((__tmp202985 (gx#datum->syntax '#f 'bind-method!))
            (__tmp202984 (gx#datum->syntax '#f '__bind-method!))
            (__tmp202983
             (cons (gx#datum->syntax '#f 'klass)
                   (cons (cons (gx#datum->syntax '#f 'id)
                               (cons (gx#datum->syntax '#f ':)
                                     (cons (gx#datum->syntax '#f ':symbol)
                                           '())))
                         (cons (cons (gx#datum->syntax '#f 'proc)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':procedure)
                                                 '())))
                               (cons (cons (gx#datum->syntax '#f 'rebind?)
                                           (cons '#f '()))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202985
         __tmp202984
         __tmp202983)))
    (define |[:0:]#@specialize-class|
      (let ((__tmp202988 (gx#datum->syntax '#f 'specialize-class))
            (__tmp202987 (gx#datum->syntax '#f '__specialize-class))
            (__tmp202986
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202988
         __tmp202987
         __tmp202986)))
    (define |[:0:]#@seal-class!|
      (let ((__tmp202991 (gx#datum->syntax '#f 'seal-class!))
            (__tmp202990 (gx#datum->syntax '#f '__seal-class!))
            (__tmp202989
             (cons (cons (gx#datum->syntax '#f 'klass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202991
         __tmp202990
         __tmp202989)))
    (define |[:0:]#@next-method|
      (let ((__tmp202994 (gx#datum->syntax '#f 'next-method))
            (__tmp202993 (gx#datum->syntax '#f '__next-method))
            (__tmp202992
             (cons (cons (gx#datum->syntax '#f 'subklass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202994
         __tmp202993
         __tmp202992)))
    (define |[:0:]#@call-next-method|
      (let ((__tmp202997 (gx#datum->syntax '#f 'call-next-method))
            (__tmp202996 (gx#datum->syntax '#f '__call-next-method))
            (__tmp202995
             (cons (cons (gx#datum->syntax '#f 'subklass)
                         (cons (gx#datum->syntax '#f ':)
                               (cons (gx#datum->syntax '#f ':class) '())))
                   (cons (gx#datum->syntax '#f 'obj)
                         (cons (cons (gx#datum->syntax '#f 'id)
                                     (cons (gx#datum->syntax '#f ':)
                                           (cons (gx#datum->syntax
                                                  '#f
                                                  ':symbol)
                                                 '())))
                               (gx#datum->syntax '#f 'args))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp202997
         __tmp202996
         __tmp202995)))
    (define |[:0:]#@primclass|
      (lambda (_%$stx192594%_)
        (let* ((_%$%g192598192616%_
                (lambda (_%$%g192599192612%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192599192612%_)))
               (_%$%g192597192671%_
                (lambda (_%$%g192599192620%_)
                  (if (gx#stx-pair? _%$%g192599192620%_)
                      (let ((_%$%e192602192623%_
                             (gx#syntax-e _%$%g192599192620%_)))
                        (let ((_%$%hd192603192627%_
                               (##car _%$%e192602192623%_))
                              (_%$%tl192604192630%_
                               (##cdr _%$%e192602192623%_)))
                          (if (gx#stx-pair? _%$%tl192604192630%_)
                              (let ((_%$%e192605192633%_
                                     (gx#syntax-e _%$%tl192604192630%_)))
                                (let ((_%$%hd192606192637%_
                                       (##car _%$%e192605192633%_))
                                      (_%$%tl192607192640%_
                                       (##cdr _%$%e192605192633%_)))
                                  (if (gx#stx-pair? _%$%tl192607192640%_)
                                      (let ((_%$%e192608192643%_
                                             (gx#syntax-e
                                              _%$%tl192607192640%_)))
                                        (let ((_%$%hd192609192647%_
                                               (##car _%$%e192608192643%_))
                                              (_%$%tl192610192650%_
                                               (##cdr _%$%e192608192643%_)))
                                          (if (gx#stx-null?
                                               _%$%tl192610192650%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'cond)
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##vector-ref)
                              (cons (gx#datum->syntax '#f '__primitive-class)
                                    (cons _%$%hd192606192637%_ '())))
                        '())
                  (cons (cons (gx#datum->syntax '#f 'else)
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      (cons _%$%hd192609192647%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-set!)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '__primitive-class)
                          (cons _%$%hd192606192637%_
                                (cons (gx#datum->syntax '#f 'klass) '()))))
              (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192598192616%_
                                                 _%$%g192599192620%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192598192616%_
                                         _%$%g192599192620%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192598192616%_ _%$%g192599192620%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192598192616%_ _%$%g192599192620%_))))))
          (declare (not safe))
          (_%$%g192597192671%_ _%$stx192594%_))))
    (define |[:0:]#@boxvalues|
      (lambda (_%$stx192675%_)
        (let* ((_%$%g192679192701%_
                (lambda (_%$%g192680192697%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192680192697%_)))
               (_%$%g192678192770%_
                (lambda (_%$%g192680192705%_)
                  (if (gx#stx-pair? _%$%g192680192705%_)
                      (let ((_%$%e192684192708%_
                             (gx#syntax-e _%$%g192680192705%_)))
                        (let ((_%$%hd192685192712%_
                               (##car _%$%e192684192708%_))
                              (_%$%tl192686192715%_
                               (##cdr _%$%e192684192708%_)))
                          (if (gx#stx-pair? _%$%tl192686192715%_)
                              (let ((_%$%e192687192718%_
                                     (gx#syntax-e _%$%tl192686192715%_)))
                                (let ((_%$%hd192688192722%_
                                       (##car _%$%e192687192718%_))
                                      (_%$%tl192689192725%_
                                       (##cdr _%$%e192687192718%_)))
                                  (if (gx#stx-pair? _%$%tl192689192725%_)
                                      (let ((_%$%e192690192728%_
                                             (gx#syntax-e
                                              _%$%tl192689192725%_)))
                                        (let ((_%$%hd192691192732%_
                                               (##car _%$%e192690192728%_))
                                              (_%$%tl192692192735%_
                                               (##cdr _%$%e192690192728%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192692192735%_)
                                              (let ((_%$%e192693192738%_
                                                     (gx#syntax-e
                                                      _%$%tl192692192735%_)))
                                                (let ((_%$%hd192694192742%_
                                                       (##car _%$%e192693192738%_))
                                                      (_%$%tl192695192745%_
                                                       (##cdr _%$%e192693192738%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl192695192745%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'if)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'fx=)
                                (cons (cons (gx#datum->syntax
                                             '#f
                                             '##values-length)
                                            (cons _%$%hd192688192722%_ '()))
                                      (cons '1 '())))
                          (cons (cons (gx#datum->syntax '#f 'cond)
                                      (cons (cons (cons (gx#datum->syntax
                                                         '#f
                                                         '##vector-ref)
                                                        (cons (gx#datum->syntax
                                                               '#f
                                                               '__boxvalues-class)
                                                              (cons '0 '())))
                                                  '())
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'else)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             'let)
                            (cons (cons (gx#datum->syntax '#f 'klass)
                                        (cons _%$%hd192691192732%_ '()))
                                  (cons (cons (gx#datum->syntax
                                               '#f
                                               '##vector-set!)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     '__boxvalues-class)
                                                    (cons '0
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'klass)
                        '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (cons (gx#datum->syntax '#f 'klass)
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                (cons (cons (gx#datum->syntax '#f 'cond)
                                            (cons (cons (cons (gx#datum->syntax
                                                               '#f
                                                               '##vector-ref)
                                                              (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '__boxvalues-class)
                            (cons '1 '())))
                '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'else)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   'let)
                                  (cons (cons (gx#datum->syntax '#f 'klass)
                                              (cons _%$%hd192694192742%_ '()))
                                        (cons (cons (gx#datum->syntax
                                                     '#f
                                                     '##vector-set!)
                                                    (cons (gx#datum->syntax
                                                           '#f
                                                           '__boxvalues-class)
                                                          (cons '1
                                                                (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'klass)
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'klass)
                                                    '()))))
                            '()))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '()))))
              (let ()
                (declare (not safe))
                (_%$%g192679192701%_ _%$%g192680192705%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192679192701%_
                                                 _%$%g192680192705%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192679192701%_
                                         _%$%g192680192705%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192679192701%_ _%$%g192680192705%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192679192701%_ _%$%g192680192705%_))))))
          (declare (not safe))
          (_%$%g192678192770%_ _%$stx192675%_))))
    (define |[:0:]#@subclass|
      (lambda (_%$stx192774%_)
        (let* ((_%$%g192778192796%_
                (lambda (_%$%g192779192792%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192779192792%_)))
               (_%$%g192777192851%_
                (lambda (_%$%g192779192800%_)
                  (if (gx#stx-pair? _%$%g192779192800%_)
                      (let ((_%$%e192782192803%_
                             (gx#syntax-e _%$%g192779192800%_)))
                        (let ((_%$%hd192783192807%_
                               (##car _%$%e192782192803%_))
                              (_%$%tl192784192810%_
                               (##cdr _%$%e192782192803%_)))
                          (if (gx#stx-pair? _%$%tl192784192810%_)
                              (let ((_%$%e192785192813%_
                                     (gx#syntax-e _%$%tl192784192810%_)))
                                (let ((_%$%hd192786192817%_
                                       (##car _%$%e192785192813%_))
                                      (_%$%tl192787192820%_
                                       (##cdr _%$%e192785192813%_)))
                                  (if (gx#stx-pair? _%$%tl192787192820%_)
                                      (let ((_%$%e192788192823%_
                                             (gx#syntax-e
                                              _%$%tl192787192820%_)))
                                        (let ((_%$%hd192789192827%_
                                               (##car _%$%e192788192823%_))
                                              (_%$%tl192790192830%_
                                               (##cdr _%$%e192788192823%_)))
                                          (if (gx#stx-null?
                                               _%$%tl192790192830%_)
                                              (cons (gx#datum->syntax
                                                     '#f
                                                     'cond)
                                                    (cons (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               '##vector-ref)
                              (cons (gx#datum->syntax '#f '__subtype-class)
                                    (cons _%$%hd192786192817%_ '())))
                        '())
                  (cons (cons (gx#datum->syntax '#f 'else)
                              (cons (cons (gx#datum->syntax '#f 'let)
                                          (cons (cons (gx#datum->syntax
                                                       '#f
                                                       'klass)
                                                      (cons _%$%hd192789192827%_
                                                            '()))
                                                (cons (cons (gx#datum->syntax
                                                             '#f
                                                             '##vector-set!)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           '__subtype-class)
                          (cons _%$%hd192786192817%_
                                (cons (gx#datum->syntax '#f 'klass) '()))))
              (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    '()))
                        '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192778192796%_
                                                 _%$%g192779192800%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192778192796%_
                                         _%$%g192779192800%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192778192796%_ _%$%g192779192800%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192778192796%_ _%$%g192779192800%_))))))
          (declare (not safe))
          (_%$%g192777192851%_ _%$stx192774%_))))
    (define |[:0:]#@special|
      (lambda (_%$stx192855%_)
        (let* ((_%$%g192859192881%_
                (lambda (_%$%g192860192877%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192860192877%_)))
               (_%$%g192858192950%_
                (lambda (_%$%g192860192885%_)
                  (if (gx#stx-pair? _%$%g192860192885%_)
                      (let ((_%$%e192864192888%_
                             (gx#syntax-e _%$%g192860192885%_)))
                        (let ((_%$%hd192865192892%_
                               (##car _%$%e192864192888%_))
                              (_%$%tl192866192895%_
                               (##cdr _%$%e192864192888%_)))
                          (if (gx#stx-pair? _%$%tl192866192895%_)
                              (let ((_%$%e192867192898%_
                                     (gx#syntax-e _%$%tl192866192895%_)))
                                (let ((_%$%hd192868192902%_
                                       (##car _%$%e192867192898%_))
                                      (_%$%tl192869192905%_
                                       (##cdr _%$%e192867192898%_)))
                                  (if (gx#stx-pair? _%$%tl192869192905%_)
                                      (let ((_%$%e192870192908%_
                                             (gx#syntax-e
                                              _%$%tl192869192905%_)))
                                        (let ((_%$%hd192871192912%_
                                               (##car _%$%e192870192908%_))
                                              (_%$%tl192872192915%_
                                               (##cdr _%$%e192870192908%_)))
                                          (if (gx#stx-pair?
                                               _%$%tl192872192915%_)
                                              (let ((_%$%e192873192918%_
                                                     (gx#syntax-e
                                                      _%$%tl192872192915%_)))
                                                (let ((_%$%hd192874192922%_
                                                       (##car _%$%e192873192918%_))
                                                      (_%$%tl192875192925%_
                                                       (##cdr _%$%e192873192918%_)))
                                                  (if (gx#stx-null?
                                                       _%$%tl192875192925%_)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             'let)
                                                            (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '#f
                                 'x)
                                (cons (cons (gx#datum->syntax '#f '##type-cast)
                                            (cons _%$%hd192868192902%_
                                                  (cons '0 '())))
                                      '()))
                          (cons (cons (gx#datum->syntax '#f 'if)
                                      (cons (cons (gx#datum->syntax '#f 'fx>)
                                                  (cons (gx#datum->syntax
                                                         '#f
                                                         'x)
                                                        (cons '0 '())))
                                            (cons (cons (gx#datum->syntax
                                                         '#f
                                                         'cond)
                                                        (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '#f
                             '__char-class)
                            '())
                      (cons (cons (gx#datum->syntax '#f 'else)
                                  (cons (cons (gx#datum->syntax '#f 'let)
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'klass)
                                                          (cons _%$%hd192871192912%_
                                                                '()))
                                                    (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         'set!)
                        (cons (gx#datum->syntax '#f '__char-class)
                              (cons (gx#datum->syntax '#f 'klass) '())))
                  (cons (gx#datum->syntax '#f 'klass) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        '()))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (cons (cons (gx#datum->syntax
                                                               '#f
                                                               'let)
                                                              (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   '#f
                                   't)
                                  (cons (cons (gx#datum->syntax '#f 'fx-)
                                              (cons (gx#datum->syntax '#f 'x)
                                                    '()))
                                        '()))
                            (cons (cons (gx#datum->syntax '#f 'cond)
                                        (cons (cons (cons (gx#datum->syntax
                                                           '#f
                                                           '##vector-ref)
                                                          (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '#f
                         '__special-class)
                        (cons (gx#datum->syntax '#f 't) '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())
                                              (cons (cons (gx#datum->syntax
                                                           '#f
                                                           'else)
                                                          (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '#f
                               'let)
                              (cons (cons (gx#datum->syntax '#f 'klass)
                                          (cons _%$%hd192874192922%_ '()))
                                    (cons (cons (gx#datum->syntax
                                                 '#f
                                                 '##vector-set!)
                                                (cons (gx#datum->syntax
                                                       '#f
                                                       '__special-class)
                                                      (cons (gx#datum->syntax
                                                             '#f
                                                             't)
                                                            (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '#f
                           'klass)
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (cons (gx#datum->syntax '#f 'klass)
                                                '()))))
                        '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '())))
                                  '())))
                '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                '())))
              (let ()
                (declare (not safe))
                (_%$%g192859192881%_ _%$%g192860192885%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g192859192881%_
                                                 _%$%g192860192885%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g192859192881%_
                                         _%$%g192860192885%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192859192881%_ _%$%g192860192885%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192859192881%_ _%$%g192860192885%_))))))
          (declare (not safe))
          (_%$%g192858192950%_ _%$stx192855%_))))
    (define |[:0:]#defsubtype|
      (lambda (_%$stx192954%_)
        (let* ((_%$%g192958192987%_
                (lambda (_%$%g192959192983%_)
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g192959192983%_)))
               (_%$%g192957193083%_
                (lambda (_%$%g192959192991%_)
                  (if (gx#stx-pair? _%$%g192959192991%_)
                      (let ((_%$%e192962192994%_
                             (gx#syntax-e _%$%g192959192991%_)))
                        (let ((_%$%hd192963192998%_
                               (##car _%$%e192962192994%_))
                              (_%$%tl192964193001%_
                               (##cdr _%$%e192962192994%_)))
                          (if (gx#stx-pair/null? _%$%tl192964193001%_)
                              (let ((_g202998_
                                     (gx#syntax-split-splice
                                      _%$%tl192964193001%_
                                      '0)))
                                (begin
                                  (let ((_g202999_
                                         (if (##values? _g202998_)
                                             (##values-length _g202998_)
                                             1)))
                                    (if (not (##fx= _g202999_ 2))
                                        (error "Context expects 2 values"
                                               _g202999_)))
                                  (let ((_%$%target192965193004%_
                                         (##values-ref _g202998_ 0))
                                        (_%$%tl192967193007%_
                                         (##values-ref _g202998_ 1)))
                                    (if (gx#stx-null? _%$%tl192967193007%_)
                                        (letrec ((_%$%loop192968193010%_
                                                  (lambda (_%$%hd192966193014%_
                                                           _%$%name192972193017%_
                                                           _%$%t192973193018%_)
                                                    (if (gx#stx-pair?
                                                         _%$%hd192966193014%_)
                                                        (let ((_%$%e192969193020%_
                                                               (gx#syntax-e
                                                                _%$%hd192966193014%_)))
                                                          (let ((_%$%lp-hd192970193024%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##car _%$%e192969193020%_))
                        (_%$%lp-tl192971193027%_ (##cdr _%$%e192969193020%_)))
                    (if (gx#stx-pair? _%$%lp-hd192970193024%_)
                        (let ((_%$%e192976193030%_
                               (gx#syntax-e _%$%lp-hd192970193024%_)))
                          (let ((_%$%hd192977193034%_
                                 (##car _%$%e192976193030%_))
                                (_%$%tl192978193037%_
                                 (##cdr _%$%e192976193030%_)))
                            (if (gx#stx-pair? _%$%tl192978193037%_)
                                (let ((_%$%e192979193040%_
                                       (gx#syntax-e _%$%tl192978193037%_)))
                                  (let ((_%$%hd192980193044%_
                                         (##car _%$%e192979193040%_))
                                        (_%$%tl192981193047%_
                                         (##cdr _%$%e192979193040%_)))
                                    (if (gx#stx-null? _%$%tl192981193047%_)
                                        (let ((__tmp203001
                                               (cons _%$%hd192980193044%_
                                                     _%$%name192972193017%_))
                                              (__tmp203000
                                               (cons _%$%hd192977193034%_
                                                     _%$%t192973193018%_)))
                                          (declare (not safe))
                                          (_%$%loop192968193010%_
                                           _%$%lp-tl192971193027%_
                                           __tmp203001
                                           __tmp203000))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g192958192987%_
                                           _%$%g192959192991%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g192958192987%_ _%$%g192959192991%_)))))
                        (let ()
                          (declare (not safe))
                          (_%$%g192958192987%_ _%$%g192959192991%_)))))
                (let ((_%$%name192974193050%_ (reverse _%$%name192972193017%_))
                      (_%$%t192975193052%_ (reverse _%$%t192973193018%_)))
                  (cons (gx#datum->syntax '#f 'begin)
                        (begin
                          (gx#syntax-check-splice-targets
                           _%$%name192974193050%_
                           _%$%t192975193052%_)
                          (let ((__tmp203002
                                 (lambda (_%$%g193071193075%_
                                          _%$%g193072193078%_
                                          _%$%g193073193080%_)
                                   (cons (cons (gx#datum->syntax
                                                '#f
                                                'vector-set!)
                                               (cons (gx#datum->syntax
                                                      '#f
                                                      '__subtype-id)
                                                     (cons _%$%g193072193078%_
                                                           (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f
                                'quote)
                               (cons _%$%g193071193075%_ '()))
                         '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         _%$%g193073193080%_))))
                            (declare (not safe))
                            (foldr__1
                             __tmp203002
                             '()
                             _%$%name192974193050%_
                             _%$%t192975193052%_)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (let ()
                                            (declare (not safe))
                                            (_%$%loop192968193010%_
                                             _%$%target192965193004%_
                                             '()
                                             '())))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g192958192987%_
                                           _%$%g192959192991%_))))))
                              (let ()
                                (declare (not safe))
                                (_%$%g192958192987%_ _%$%g192959192991%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g192958192987%_ _%$%g192959192991%_))))))
          (declare (not safe))
          (_%$%g192957193083%_ _%$stx192954%_))))
    (define |[:0:]#defsystem-class|
      (lambda (_%$stx193088%_)
        (let* ((_%__stx202536202538%_ _%$stx193088%_)
               (_%$%g193093193152%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx202536202538%_))))
          (let ((_%__kont202539202540%_
                 (lambda (_%$%g193095193346%_
                          _%$%g193096193348%_
                          _%$%g193097193349%_
                          _%$%g193098193350%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons _%$%g193098193350%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.system)
                                                       (cons _%$%g193097193349%_
                                                             (cons (let ((__tmp203003
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g193374193379%_
                                           _%$%g193375193382%_)
                                    (cons _%$%g193374193379%_
                                          _%$%g193375193382%_))))
                             (declare (not safe))
                             (foldr__0 __tmp203003 '() _%$%g193096193348%_))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              '__make-system-class)
                                                             (cons (cons (gx#datum->syntax
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  '#f
                                  'quote)
                                 (cons _%$%g193097193349%_ '()))
                           (cons (cons (gx#datum->syntax '#f '@list)
                                       (let ((__tmp203004
                                              (lambda (_%$%g193376193385%_
                                                       _%$%g193377193388%_)
                                                (cons _%$%g193376193385%_
                                                      _%$%g193377193388%_))))
                                         (declare (not safe))
                                         (foldr__0
                                          __tmp203004
                                          '()
                                          _%$%g193096193348%_)))
                                 (cons (cons (gx#datum->syntax '#f 'quote)
                                             (cons _%$%g193095193346%_ '()))
                                       '()))))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont202543202544%_
                 (lambda (_%$%g193123193227%_
                          _%$%g193124193229%_
                          _%$%g193125193230%_)
                   (cons (gx#datum->syntax '#f 'defsystem-class)
                         (cons _%$%g193125193230%_
                               (cons _%$%g193124193229%_
                                     (cons (let ((__tmp203005
                                                  (lambda (_%$%g193252193255%_
                                                           _%$%g193253193258%_)
                                                    (cons _%$%g193252193255%_
                                                          _%$%g193253193258%_))))
                                             (declare (not safe))
                                             (foldr__0
                                              __tmp203005
                                              '()
                                              _%$%g193123193227%_))
                                           (cons '() '()))))))))
            (let* ((_%__match202611202612%_
                    (lambda (_%$%e193126193159%_
                             _%$%hd193127193163%_
                             _%$%tl193128193166%_
                             _%$%e193129193169%_
                             _%$%hd193130193173%_
                             _%$%tl193131193176%_
                             _%$%e193132193179%_
                             _%$%hd193133193183%_
                             _%$%tl193134193186%_
                             _%$%e193135193189%_
                             _%$%hd193136193193%_
                             _%$%tl193137193196%_
                             _%__splice202545202546%_
                             _%$%target193138193199%_
                             _%$%tl193140193202%_)
                      (letrec ((_%$%loop193141193205%_
                                (lambda (_%$%hd193139193209%_
                                         _%$%super193145193212%_)
                                  (if (gx#stx-pair? _%$%hd193139193209%_)
                                      (let ((_%$%e193142193214%_
                                             (gx#syntax-e
                                              _%$%hd193139193209%_)))
                                        (let ((_%$%lp-tl193144193221%_
                                               (##cdr _%$%e193142193214%_))
                                              (_%$%lp-hd193143193218%_
                                               (##car _%$%e193142193214%_)))
                                          (let ((__tmp203006
                                                 (cons _%$%lp-hd193143193218%_
                                                       _%$%super193145193212%_)))
                                            (declare (not safe))
                                            (_%$%loop193141193205%_
                                             _%$%lp-tl193144193221%_
                                             __tmp203006))))
                                      (let ((_%$%super193146193224%_
                                             (reverse _%$%super193145193212%_)))
                                        (if (gx#stx-null? _%$%tl193137193196%_)
                                            (_%__kont202543202544%_
                                             _%$%super193146193224%_
                                             _%$%hd193133193183%_
                                             _%$%hd193130193173%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g193093193152%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop193141193205%_
                           _%$%target193138193199%_
                           '())))))
                   (_%__match202579202580%_
                    (lambda (_%$%e193099193268%_
                             _%$%hd193100193272%_
                             _%$%tl193101193275%_
                             _%$%e193102193278%_
                             _%$%hd193103193282%_
                             _%$%tl193104193285%_
                             _%$%e193105193288%_
                             _%$%hd193106193292%_
                             _%$%tl193107193295%_
                             _%$%e193108193298%_
                             _%$%hd193109193302%_
                             _%$%tl193110193305%_
                             _%__splice202541202542%_
                             _%$%target193111193308%_
                             _%$%tl193113193311%_)
                      (letrec ((_%$%loop193114193314%_
                                (lambda (_%$%hd193112193318%_
                                         _%$%super193118193321%_)
                                  (if (gx#stx-pair? _%$%hd193112193318%_)
                                      (let ((_%$%e193115193323%_
                                             (gx#syntax-e
                                              _%$%hd193112193318%_)))
                                        (let ((_%$%lp-tl193117193330%_
                                               (##cdr _%$%e193115193323%_))
                                              (_%$%lp-hd193116193327%_
                                               (##car _%$%e193115193323%_)))
                                          (let ((__tmp203007
                                                 (cons _%$%lp-hd193116193327%_
                                                       _%$%super193118193321%_)))
                                            (declare (not safe))
                                            (_%$%loop193114193314%_
                                             _%$%lp-tl193117193330%_
                                             __tmp203007))))
                                      (let ((_%$%super193119193333%_
                                             (reverse _%$%super193118193321%_)))
                                        (if (gx#stx-pair? _%$%tl193110193305%_)
                                            (let ((_%$%e193120193336%_
                                                   (gx#syntax-e
                                                    _%$%tl193110193305%_)))
                                              (let ((_%$%tl193122193343%_
                                                     (##cdr _%$%e193120193336%_))
                                                    (_%$%hd193121193340%_
                                                     (##car _%$%e193120193336%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl193122193343%_)
                                                    (_%__kont202539202540%_
                                                     _%$%hd193121193340%_
                                                     _%$%super193119193333%_
                                                     _%$%hd193106193292%_
                                                     _%$%hd193103193282%_)
                                                    (_%__match202611202612%_
                                                     _%$%e193099193268%_
                                                     _%$%hd193100193272%_
                                                     _%$%tl193101193275%_
                                                     _%$%e193102193278%_
                                                     _%$%hd193103193282%_
                                                     _%$%tl193104193285%_
                                                     _%$%e193105193288%_
                                                     _%$%hd193106193292%_
                                                     _%$%tl193107193295%_
                                                     _%$%e193108193298%_
                                                     _%$%hd193109193302%_
                                                     _%$%tl193110193305%_
                                                     _%__splice202541202542%_
                                                     _%$%target193111193308%_
                                                     _%$%tl193113193311%_))))
                                            (_%__match202611202612%_
                                             _%$%e193099193268%_
                                             _%$%hd193100193272%_
                                             _%$%tl193101193275%_
                                             _%$%e193102193278%_
                                             _%$%hd193103193282%_
                                             _%$%tl193104193285%_
                                             _%$%e193105193288%_
                                             _%$%hd193106193292%_
                                             _%$%tl193107193295%_
                                             _%$%e193108193298%_
                                             _%$%hd193109193302%_
                                             _%$%tl193110193305%_
                                             _%__splice202541202542%_
                                             _%$%target193111193308%_
                                             _%$%tl193113193311%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop193114193314%_
                           _%$%target193111193308%_
                           '()))))))
              (if (gx#stx-pair? _%__stx202536202538%_)
                  (let ((_%$%e193099193268%_
                         (gx#syntax-e _%__stx202536202538%_)))
                    (let ((_%$%tl193101193275%_ (##cdr _%$%e193099193268%_))
                          (_%$%hd193100193272%_ (##car _%$%e193099193268%_)))
                      (if (gx#stx-pair? _%$%tl193101193275%_)
                          (let ((_%$%e193102193278%_
                                 (gx#syntax-e _%$%tl193101193275%_)))
                            (let ((_%$%tl193104193285%_
                                   (##cdr _%$%e193102193278%_))
                                  (_%$%hd193103193282%_
                                   (##car _%$%e193102193278%_)))
                              (if (gx#stx-pair? _%$%tl193104193285%_)
                                  (let ((_%$%e193105193288%_
                                         (gx#syntax-e _%$%tl193104193285%_)))
                                    (let ((_%$%tl193107193295%_
                                           (##cdr _%$%e193105193288%_))
                                          (_%$%hd193106193292%_
                                           (##car _%$%e193105193288%_)))
                                      (if (gx#stx-pair? _%$%tl193107193295%_)
                                          (let ((_%$%e193108193298%_
                                                 (gx#syntax-e
                                                  _%$%tl193107193295%_)))
                                            (let ((_%$%tl193110193305%_
                                                   (##cdr _%$%e193108193298%_))
                                                  (_%$%hd193109193302%_
                                                   (##car _%$%e193108193298%_)))
                                              (if (gx#stx-pair/null?
                                                   _%$%hd193109193302%_)
                                                  (let ((_%__splice202541202542%_
                                                         (gx#syntax-split-splice->vector
                                                          _%$%hd193109193302%_
                                                          '0)))
                                                    (let ((_%$%tl193113193311%_
                                                           (##vector-ref
                                                            _%__splice202541202542%_
                                                            '1))
                                                          (_%$%target193111193308%_
                                                           (##vector-ref
                                                            _%__splice202541202542%_
                                                            '0)))
                                                      (if (gx#stx-null?
                                                           _%$%tl193113193311%_)
                                                          (_%__match202579202580%_
                                                           _%$%e193099193268%_
                                                           _%$%hd193100193272%_
                                                           _%$%tl193101193275%_
                                                           _%$%e193102193278%_
                                                           _%$%hd193103193282%_
                                                           _%$%tl193104193285%_
                                                           _%$%e193105193288%_
                                                           _%$%hd193106193292%_
                                                           _%$%tl193107193295%_
                                                           _%$%e193108193298%_
                                                           _%$%hd193109193302%_
                                                           _%$%tl193110193305%_
                                                           _%__splice202541202542%_
                                                           _%$%target193111193308%_
                                                           _%$%tl193113193311%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%g193093193152%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g193093193152%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g193093193152%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g193093193152%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g193093193152%_)))))
                  (let () (declare (not safe)) (_%$%g193093193152%_))))))))
    (define |[:0:]#defshadow-class|
      (lambda (_%$stx193397%_)
        (let* ((_%__stx202614202616%_ _%$stx193397%_)
               (_%$%g193402193461%_
                (lambda ()
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx202614202616%_))))
          (let ((_%__kont202617202618%_
                 (lambda (_%$%g193404193655%_
                          _%$%g193405193657%_
                          _%$%g193406193658%_
                          _%$%g193407193659%_)
                   (cons (gx#datum->syntax '#f 'def)
                         (cons _%$%g193407193659%_
                               (cons (cons (gx#datum->syntax
                                            '#f
                                            'begin-annotation)
                                           (cons (cons (gx#datum->syntax
                                                        '#f
                                                        '@mop.system)
                                                       (cons _%$%g193407193659%_
                                                             (cons (let ((__tmp203008
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (lambda (_%$%g193683193686%_
                                           _%$%g193684193689%_)
                                    (cons _%$%g193683193686%_
                                          _%$%g193684193689%_))))
                             (declare (not safe))
                             (foldr__0 __tmp203008 '() _%$%g193406193658%_))
                           '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons (cons (gx#datum->syntax
                                                              '#f
                                                              '__shadow-class)
                                                             (cons _%$%g193405193657%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (gx#datum->syntax '#f 'quote)
                                       (cons _%$%g193404193655%_ '()))
                                 '())))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     '())))))
                (_%__kont202621202622%_
                 (lambda (_%$%g193432193536%_
                          _%$%g193433193538%_
                          _%$%g193434193539%_)
                   (cons (gx#datum->syntax '#f 'defshadow-class)
                         (cons _%$%g193434193539%_
                               (cons (let ((__tmp203009
                                            (lambda (_%$%g193561193564%_
                                                     _%$%g193562193567%_)
                                              (cons _%$%g193561193564%_
                                                    _%$%g193562193567%_))))
                                       (declare (not safe))
                                       (foldr__0
                                        __tmp203009
                                        '()
                                        _%$%g193433193538%_))
                                     (cons _%$%g193432193536%_
                                           (cons '() '()))))))))
            (let* ((_%__match202677202678%_
                    (lambda (_%$%e193435193468%_
                             _%$%hd193436193472%_
                             _%$%tl193437193475%_
                             _%$%e193438193478%_
                             _%$%hd193439193482%_
                             _%$%tl193440193485%_
                             _%$%e193441193488%_
                             _%$%hd193442193492%_
                             _%$%tl193443193495%_
                             _%__splice202623202624%_
                             _%$%target193444193498%_
                             _%$%tl193446193501%_)
                      (letrec ((_%$%loop193447193504%_
                                (lambda (_%$%hd193445193508%_
                                         _%$%super193451193511%_)
                                  (if (gx#stx-pair? _%$%hd193445193508%_)
                                      (let ((_%$%e193448193513%_
                                             (gx#syntax-e
                                              _%$%hd193445193508%_)))
                                        (let ((_%$%lp-tl193450193520%_
                                               (##cdr _%$%e193448193513%_))
                                              (_%$%lp-hd193449193517%_
                                               (##car _%$%e193448193513%_)))
                                          (let ((__tmp203010
                                                 (cons _%$%lp-hd193449193517%_
                                                       _%$%super193451193511%_)))
                                            (declare (not safe))
                                            (_%$%loop193447193504%_
                                             _%$%lp-tl193450193520%_
                                             __tmp203010))))
                                      (let ((_%$%super193452193523%_
                                             (reverse _%$%super193451193511%_)))
                                        (if (gx#stx-pair? _%$%tl193443193495%_)
                                            (let ((_%$%e193453193526%_
                                                   (gx#syntax-e
                                                    _%$%tl193443193495%_)))
                                              (let ((_%$%tl193455193533%_
                                                     (##cdr _%$%e193453193526%_))
                                                    (_%$%hd193454193530%_
                                                     (##car _%$%e193453193526%_)))
                                                (if (gx#stx-null?
                                                     _%$%tl193455193533%_)
                                                    (_%__kont202621202622%_
                                                     _%$%hd193454193530%_
                                                     _%$%super193452193523%_
                                                     _%$%hd193439193482%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g193402193461%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g193402193461%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop193447193504%_
                           _%$%target193444193498%_
                           '())))))
                   (_%__match202651202652%_
                    (lambda (_%$%e193408193577%_
                             _%$%hd193409193581%_
                             _%$%tl193410193584%_
                             _%$%e193411193587%_
                             _%$%hd193412193591%_
                             _%$%tl193413193594%_
                             _%$%e193414193597%_
                             _%$%hd193415193601%_
                             _%$%tl193416193604%_
                             _%__splice202619202620%_
                             _%$%target193417193607%_
                             _%$%tl193419193610%_)
                      (letrec ((_%$%loop193420193613%_
                                (lambda (_%$%hd193418193617%_
                                         _%$%super193424193620%_)
                                  (if (gx#stx-pair? _%$%hd193418193617%_)
                                      (let ((_%$%e193421193622%_
                                             (gx#syntax-e
                                              _%$%hd193418193617%_)))
                                        (let ((_%$%lp-tl193423193629%_
                                               (##cdr _%$%e193421193622%_))
                                              (_%$%lp-hd193422193626%_
                                               (##car _%$%e193421193622%_)))
                                          (let ((__tmp203011
                                                 (cons _%$%lp-hd193422193626%_
                                                       _%$%super193424193620%_)))
                                            (declare (not safe))
                                            (_%$%loop193420193613%_
                                             _%$%lp-tl193423193629%_
                                             __tmp203011))))
                                      (let ((_%$%super193425193632%_
                                             (reverse _%$%super193424193620%_)))
                                        (if (gx#stx-pair? _%$%tl193416193604%_)
                                            (let ((_%$%e193426193635%_
                                                   (gx#syntax-e
                                                    _%$%tl193416193604%_)))
                                              (let ((_%$%tl193428193642%_
                                                     (##cdr _%$%e193426193635%_))
                                                    (_%$%hd193427193639%_
                                                     (##car _%$%e193426193635%_)))
                                                (if (gx#stx-pair?
                                                     _%$%tl193428193642%_)
                                                    (let ((_%$%e193429193645%_
                                                           (gx#syntax-e
                                                            _%$%tl193428193642%_)))
                                                      (let ((_%$%tl193431193652%_
                                                             (##cdr _%$%e193429193645%_))
                                                            (_%$%hd193430193649%_
                                                             (##car _%$%e193429193645%_)))
                                                        (if (gx#stx-null?
                                                             _%$%tl193431193652%_)
                                                            (_%__kont202617202618%_
                                                             _%$%hd193430193649%_
                                                             _%$%hd193427193639%_
                                                             _%$%super193425193632%_
                                                             _%$%hd193412193591%_)
                                                            (_%__match202677202678%_
                                                             _%$%e193408193577%_
                                                             _%$%hd193409193581%_
                                                             _%$%tl193410193584%_
                                                             _%$%e193411193587%_
                                                             _%$%hd193412193591%_
                                                             _%$%tl193413193594%_
                                                             _%$%e193414193597%_
                                                             _%$%hd193415193601%_
                                                             _%$%tl193416193604%_
                                                             _%__splice202619202620%_
                                                             _%$%target193417193607%_
                                                             _%$%tl193419193610%_))))
                                                    (_%__match202677202678%_
                                                     _%$%e193408193577%_
                                                     _%$%hd193409193581%_
                                                     _%$%tl193410193584%_
                                                     _%$%e193411193587%_
                                                     _%$%hd193412193591%_
                                                     _%$%tl193413193594%_
                                                     _%$%e193414193597%_
                                                     _%$%hd193415193601%_
                                                     _%$%tl193416193604%_
                                                     _%__splice202619202620%_
                                                     _%$%target193417193607%_
                                                     _%$%tl193419193610%_))))
                                            (_%__match202677202678%_
                                             _%$%e193408193577%_
                                             _%$%hd193409193581%_
                                             _%$%tl193410193584%_
                                             _%$%e193411193587%_
                                             _%$%hd193412193591%_
                                             _%$%tl193413193594%_
                                             _%$%e193414193597%_
                                             _%$%hd193415193601%_
                                             _%$%tl193416193604%_
                                             _%__splice202619202620%_
                                             _%$%target193417193607%_
                                             _%$%tl193419193610%_)))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop193420193613%_
                           _%$%target193417193607%_
                           '()))))))
              (if (gx#stx-pair? _%__stx202614202616%_)
                  (let ((_%$%e193408193577%_
                         (gx#syntax-e _%__stx202614202616%_)))
                    (let ((_%$%tl193410193584%_ (##cdr _%$%e193408193577%_))
                          (_%$%hd193409193581%_ (##car _%$%e193408193577%_)))
                      (if (gx#stx-pair? _%$%tl193410193584%_)
                          (let ((_%$%e193411193587%_
                                 (gx#syntax-e _%$%tl193410193584%_)))
                            (let ((_%$%tl193413193594%_
                                   (##cdr _%$%e193411193587%_))
                                  (_%$%hd193412193591%_
                                   (##car _%$%e193411193587%_)))
                              (if (gx#stx-pair? _%$%tl193413193594%_)
                                  (let ((_%$%e193414193597%_
                                         (gx#syntax-e _%$%tl193413193594%_)))
                                    (let ((_%$%tl193416193604%_
                                           (##cdr _%$%e193414193597%_))
                                          (_%$%hd193415193601%_
                                           (##car _%$%e193414193597%_)))
                                      (if (gx#stx-pair/null?
                                           _%$%hd193415193601%_)
                                          (let ((_%__splice202619202620%_
                                                 (gx#syntax-split-splice->vector
                                                  _%$%hd193415193601%_
                                                  '0)))
                                            (let ((_%$%tl193419193610%_
                                                   (##vector-ref
                                                    _%__splice202619202620%_
                                                    '1))
                                                  (_%$%target193417193607%_
                                                   (##vector-ref
                                                    _%__splice202619202620%_
                                                    '0)))
                                              (if (gx#stx-null?
                                                   _%$%tl193419193610%_)
                                                  (_%__match202651202652%_
                                                   _%$%e193408193577%_
                                                   _%$%hd193409193581%_
                                                   _%$%tl193410193584%_
                                                   _%$%e193411193587%_
                                                   _%$%hd193412193591%_
                                                   _%$%tl193413193594%_
                                                   _%$%e193414193597%_
                                                   _%$%hd193415193601%_
                                                   _%$%tl193416193604%_
                                                   _%__splice202619202620%_
                                                   _%$%target193417193607%_
                                                   _%$%tl193419193610%_)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g193402193461%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g193402193461%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g193402193461%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g193402193461%_)))))
                  (let () (declare (not safe)) (_%$%g193402193461%_))))))))))
