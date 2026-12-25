(declare (block) (standard-bindings) (extended-bindings) (inlining-limit 200))
(begin
  (define |gxc[1]#_g479529_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479530_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies::t
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479531_|
    (##structure
     gx#syntax-quote::t
     'make-ModuleDependencies
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479532_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies?
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479533_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479534_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479535_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479536_|
    (##structure
     gx#syntax-quote::t
     'ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479537_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479538_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479539_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-id-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479540_|
    (##structure
     gx#syntax-quote::t
     '&ModuleDependencies-imports-set!
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479541_|
    (##structure
     gx#syntax-quote::t
     'List
     #f
     (gx#current-expander-context)
     '()
     #f))
  (define |gxc[1]#_g479542_|
    (##structure
     gx#syntax-quote::t
     ':symbol
     #f
     (gx#current-expander-context)
     '()
     #f))
  (begin
    (define |gxc[:0:]#with-driver-mutex|
      (lambda (_%$stx474924%_)
        (let* ((_%$%g474928474942%_
                (lambda (_%$%g474929474938%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g474929474938%_))))
               (_%$%g474927474984%_
                (lambda (_%$%g474929474946%_)
                  (if (let ()
                        (declare (not safe))
                        (gx#stx-pair? _%$%g474929474946%_))
                      (let ((_%$%e474931474949%_
                             (let ()
                               (declare (not safe))
                               (gx#syntax-e _%$%g474929474946%_))))
                        (let ((_%$%hd474932474953%_
                               (##car _%$%e474931474949%_))
                              (_%$%tl474933474956%_
                               (##cdr _%$%e474931474949%_)))
                          (if (let ()
                                (declare (not safe))
                                (gx#stx-pair? _%$%tl474933474956%_))
                              (let ((_%$%e474934474959%_
                                     (let ()
                                       (declare (not safe))
                                       (gx#syntax-e _%$%tl474933474956%_))))
                                (let ((_%$%hd474935474963%_
                                       (##car _%$%e474934474959%_))
                                      (_%$%tl474936474966%_
                                       (##cdr _%$%e474934474959%_)))
                                  (if (let ()
                                        (declare (not safe))
                                        (gx#stx-null? _%$%tl474936474966%_))
                                      (cons (let ()
                                              (declare (not safe))
                                              (gx#datum->syntax__0
                                               '#f
                                               'with-lock))
                                            (cons (let ()
                                                    (declare (not safe))
                                                    (gx#datum->syntax__0
                                                     '#f
                                                     '+driver-mutex+))
                                                  (cons (cons (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#datum->syntax__0 '#f 'lambda))
                      (cons '() (cons _%$%hd474935474963%_ '())))
                '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g474928474942%_
                                         _%$%g474929474946%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g474928474942%_ _%$%g474929474946%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g474928474942%_ _%$%g474929474946%_))))))
          (declare (not safe))
          (_%$%g474927474984%_ _%$stx474924%_))))
    (define |gxc[:0:]#ModuleDependencies|
      (let ((__obj479285
             (##structure
              gerbil/core/mop~MOP-2#class-type-info::t
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f
              '#f)))
        (##unchecked-structure-set!
         __obj479285
         'gxc#ModuleDependencies::t
         '2
         '#f
         '#f)
        (##unchecked-structure-set! __obj479285 'ModuleDependencies '3 '#f '#f)
        (##unchecked-structure-set! __obj479285 |gxc[1]#_g479529_| '5 '#f '#f)
        (##unchecked-structure-set! __obj479285 '(id imports) '7 '#f '#f)
        (##unchecked-structure-set! __obj479285 '(id imports) '9 '#f '#f)
        (##unchecked-structure-set! __obj479285 '() '6 '#f '#f)
        (##unchecked-structure-set! __obj479285 '#t '10 '#f '#f)
        (##unchecked-structure-set! __obj479285 '#t '11 '#f '#f)
        (##unchecked-structure-set! __obj479285 '#f '13 '#f '#f)
        (##unchecked-structure-set! __obj479285 '#f '14 '#f '#f)
        (##unchecked-structure-set! __obj479285 |gxc[1]#_g479530_| '4 '#f '#f)
        (##unchecked-structure-set! __obj479285 |gxc[1]#_g479531_| '15 '#f '#f)
        (##unchecked-structure-set! __obj479285 |gxc[1]#_g479532_| '16 '#f '#f)
        (##unchecked-structure-set!
         __obj479285
         (cons (cons 'id |gxc[1]#_g479533_|)
               (cons (cons 'imports |gxc[1]#_g479534_|) '()))
         '17
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj479285
         (cons (cons 'id |gxc[1]#_g479535_|)
               (cons (cons 'imports |gxc[1]#_g479536_|) '()))
         '18
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj479285
         (cons (cons 'id |gxc[1]#_g479537_|)
               (cons (cons 'imports |gxc[1]#_g479538_|) '()))
         '19
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj479285
         (cons (cons 'id |gxc[1]#_g479539_|)
               (cons (cons 'imports |gxc[1]#_g479540_|) '()))
         '20
         '#f
         '#f)
        (##unchecked-structure-set!
         __obj479285
         (cons (cons 'imports |gxc[1]#_g479541_|)
               (cons (cons 'id |gxc[1]#_g479542_|) '()))
         '21
         '#f
         '#f)
        (##unchecked-structure-set! __obj479285 '() '23 '#f '#f)
        (##unchecked-structure-set! __obj479285 '() '22 '#f '#f)
        __obj479285))
    (define |gxc[:0:]#@module-file-id|
      (let ((__tmp479545
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-file-id)))
            (__tmp479544
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-file-id)))
            (__tmp479543
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'id))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':symbol))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479545
         __tmp479544
         __tmp479543)))
    (define |gxc[:0:]#@module-source-file?|
      (let ((__tmp479548
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-file?)))
            (__tmp479547
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-file?)))
            (__tmp479546
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'path))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479548
         __tmp479547
         __tmp479546)))
    (define |gxc[:0:]#@module-source-changed?|
      (let ((__tmp479551
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-source-changed?)))
            (__tmp479550
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-source-changed?)))
            (__tmp479549
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'ctx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'file))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':string))
                                           '())))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479551
         __tmp479550
         __tmp479549)))
    (define |gxc[:0:]#@module-stale-source|
      (let ((__tmp479554
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-stale-source)))
            (__tmp479553
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-stale-source)))
            (__tmp479552
             (cons (let () (declare (not safe)) (gx#datum->syntax__0 '#f 'ctx))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'path))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              ':string))
                                           '())))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'checked))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'import-source))
                                     '()))))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479554
         __tmp479553
         __tmp479552)))
    (define |gxc[:0:]#@module-build-dependencies|
      (let ((__tmp479557
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-build-dependencies)))
            (__tmp479556
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-build-dependencies)))
            (__tmp479555
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'path))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'checked))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0
                                              '#f
                                              'HashTable))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    ':=))
                                                 (cons (cons (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#datum->syntax__0 '#f 'make-hash-table-eq))
                     '())
               '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479557
         __tmp479556
         __tmp479555)))
    (define |gxc[:0:]#@module-dependencies->datum|
      (let ((__tmp479560
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-dependencies->datum)))
            (__tmp479559
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-dependencies->datum)))
            (__tmp479558
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'dependencies))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'ModuleDependencies))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479560
         __tmp479559
         __tmp479558)))
    (define |gxc[:0:]#@compile-dependency-graph|
      (let ((__tmp479563
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-dependency-graph)))
            (__tmp479562
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-dependency-graph)))
            (__tmp479561
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'paths))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'opts))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '@list))
                                           '())
                                     '()))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479563
         __tmp479562
         __tmp479561)))
    (define |gxc[:0:]#@compile-module-source|
      (let ((__tmp479566
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-module-source)))
            (__tmp479565
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-module-source)))
            (__tmp479564
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'srcpath))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f 'opts))
                               (cons (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f '@list))
                                           '())
                                     '()))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479566
         __tmp479565
         __tmp479564)))
    (define |gxc[:0:]#@module-build-options|
      (let ((__tmp479569
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'module-build-options)))
            (__tmp479568
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__module-build-options)))
            (__tmp479567
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'modules))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479569
         __tmp479568
         __tmp479567)))
    (define |gxc[:0:]#@order-link-options|
      (let ((__tmp479572
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'order-link-options)))
            (__tmp479571
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__order-link-options)))
            (__tmp479570
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'options))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'List))
                                     '())))
                   '())))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479572
         __tmp479571
         __tmp479570)))
    (define |gxc[:0:]#@delete-exe-stub-files|
      (let ((__tmp479575
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'delete-exe-stub-files)))
            (__tmp479574
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__delete-exe-stub-files)))
            (__tmp479573
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'output-scm))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f ':string))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'keep-scm?))
                         (cons (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0 '#f 'files))
                                     (cons (let ()
                                             (declare (not safe))
                                             (gx#datum->syntax__0 '#f ':))
                                           (cons (let ()
                                                   (declare (not safe))
                                                   (gx#datum->syntax__0
                                                    '#f
                                                    'List))
                                                 '())))
                               '())))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479575
         __tmp479574
         __tmp479573)))
    (define |gxc[:0:]#@compile-ssxi-code|
      (let ((__tmp479578
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f 'compile-ssxi-code)))
            (__tmp479577
             (let ()
               (declare (not safe))
               (gx#datum->syntax__0 '#f '__compile-ssxi-code)))
            (__tmp479576
             (cons (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'ctx))
                         (cons (let ()
                                 (declare (not safe))
                                 (gx#datum->syntax__0 '#f ':-))
                               (cons (let ()
                                       (declare (not safe))
                                       (gx#datum->syntax__0
                                        '#f
                                        'module-context))
                                     '())))
                   (cons (let ()
                           (declare (not safe))
                           (gx#datum->syntax__0 '#f 'records))
                         '()))))
        (declare (not safe))
        (|gerbil/core/contract~TypedDefinitions[1]#make-typed-call-expander__0|
         __tmp479578
         __tmp479577
         __tmp479576)))))
