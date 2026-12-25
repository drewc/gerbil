(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#optimizer-info-init!
    (lambda ()
      (if (let () (declare (not safe)) (gxc#current-compile-optimizer-info))
          '#!void
          (let ((__tmp474761
                 (let ((__obj474728
                        (##structure
                         gxc#optimizer-info::t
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
                   (let ()
                     (##fast-call gxc#optimizer-info:::init! __obj474728))
                   __obj474728)))
            (declare (not safe))
            (gxc#current-compile-optimizer-info __tmp474761)))))
  (define gxc#optimize!__%
    (lambda (_%ctx473856%_ _%rewrite?473857%_ _%method-modules473858%_)
      (let ((__tmp474763
             (lambda ()
               (let ((__tmp474765
                      (lambda ()
                        (gxc#optimizer-load-builtin-ssxi _%ctx473856%_)
                        (gxc#optimizer-load-ssxi-deps _%ctx473856%_)
                        (let* ((_%h473870%_
                                (##structure-ref
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-optimizer-info))
                                 '3
                                 gxc#optimizer-info::t
                                 '#f))
                               (_%key473873%_
                                (##structure-ref
                                 _%ctx473856%_
                                 '1
                                 gx#expander-context::t
                                 '#f))
                               (_%value473876%_ '#t)
                               (_%key473898%_
                                (let ((_%owner473890%_ _%h473870%_)
                                      (_%candidate473892%_ _%key473873%_))
                                  _%candidate473892%_))
                               (_%value473908%_
                                (let ((_%owner473900%_ _%h473870%_)
                                      (_%candidate473902%_ _%value473876%_))
                                  _%candidate473902%_)))
                          (##fast-call
                           __hash-put!
                           _%h473870%_
                           _%key473898%_
                           _%value473908%_))
                        (let* ((_%source473910%_
                                (##structure-ref
                                 _%ctx473856%_
                                 '11
                                 gx#module-context::t
                                 '#f))
                               (_%sources473912%_
                                (let ()
                                  (declare (not safe))
                                  (make-hash-table-eq)))
                               (_%methods473914%_ '())
                               (_%code473998%_
                                (gxc#check-source__%
                                 _%source473910%_
                                 _%rewrite?473857%_
                                 _%sources473912%_
                                 (lambda (_%decl473916%_)
                                   (if (and _%method-modules473858%_
                                            (fxzero? (let ()
                                                       (declare (not safe))
                                                       (gx#current-expander-phi))))
                                       (let* ((_%h473927%_
                                               _%method-modules473858%_)
                                              (_%key473930%_
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#current-expander-context)))
                                              (_%value473933%_ '#t))
                                         (if (##structure-instance-of?
                                              _%h473927%_
                                              'Table::template::t)
                                             (let* ((_%key473955%_
                                                     (let ((_%owner473947%_
                                                            _%h473927%_)
                                                           (_%candidate473949%_
                                                            _%key473930%_))
                                                       ((let* ((_%obj473952%_
                                                                _%owner473947%_)
                                                               (__method474729
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           method-ref
                           _%obj473952%_
                           '|[:0:]#Table::check-argument-0|))))
                  (if __method474729
                      (let ()
                        (declare (not safe))
                        (__method474729 _%obj473952%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (error '"Missing method"
                                 _%obj473952%_
                                 '|[:0:]#Table::check-argument-0|))
                        '#!void)))
                _%candidate473949%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%value473965%_
                                                     (let ((_%owner473957%_
                                                            _%h473927%_)
                                                           (_%candidate473959%_
                                                            _%value473933%_))
                                                       ((let* ((_%obj473962%_
                                                                _%owner473957%_)
                                                               (__method474730
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           method-ref
                           _%obj473962%_
                           '|[:0:]#Table::check-argument-1|))))
                  (if __method474730
                      (let ()
                        (declare (not safe))
                        (__method474730 _%obj473962%_))
                      (begin
                        (let ()
                          (declare (not safe))
                          (error '"Missing method"
                                 _%obj473962%_
                                 '|[:0:]#Table::check-argument-1|))
                        '#!void)))
                _%candidate473959%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                __hash-put!
                                                _%h473927%_
                                                _%key473955%_
                                                _%value473965%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (raise-contract-violation-error
                                                  '"contract violation"
                                                  'context:
                                                  'gerbil/compiler/optimize
                                                  'contract:
                                                  '(Table::template? h)
                                                  'value:
                                                  _%h473927%_))
                                               '#!void)))
                                       '#!void)
                                   (if (let* ((_%h473972%_ _%sources473912%_)
                                              (_%key473975%_
                                               (cadr _%decl473916%_))
                                              (_%key473996%_
                                               (let ((_%owner473988%_
                                                      _%h473972%_)
                                                     (_%candidate473990%_
                                                      _%key473975%_))
                                                 _%candidate473990%_)))
                                         (##fast-call
                                          __hash-get
                                          _%h473972%_
                                          _%key473996%_))
                                       '#!void
                                       (set! _%methods473914%_
                                             (cons _%decl473916%_
                                                   _%methods473914%_)))))))
                          (if _%rewrite?473857%_
                              (##structure-set!
                               _%ctx473856%_
                               (gxc#optimize-checked-source__%
                                _%code473998%_
                                _%sources473912%_)
                               '11
                               gx#module-context::t
                               '#f)
                              (let ()
                                (##structure-set!
                                 _%ctx473856%_
                                 _%code473998%_
                                 '11
                                 gx#module-context::t
                                 '#f)
                                (let ()
                                  (##fast-call
                                   gxc#apply-collect-top-level-declarations
                                   _%code473998%_))))
                          (reverse _%methods473914%_))))
                     (__tmp474764
                      (let () (declare (not safe)) (make-hash-table-eq))))
                 (##fast-call
                  call-with-parameters__1
                  __tmp474765
                  gxc#current-module-pragmas
                  __tmp474764))))
            (__tmp474762 (let () (declare (not safe)) (make-hash-table-eq))))
        (##fast-call
         call-with-parameters__1
         __tmp474763
         gxc#current-compile-local-type
         __tmp474762))))
  (define gxc#optimize!__0
    (lambda (_%ctx474006%_)
      (let* ((_%rewrite?474008%_ '#t) (_%method-modules474010%_ '#f))
        (gxc#optimize!__%
         _%ctx474006%_
         _%rewrite?474008%_
         _%method-modules474010%_))))
  (define gxc#optimize!__1
    (lambda (_%ctx474012%_ _%rewrite?474013%_)
      (let ((_%method-modules474015%_ '#f))
        (gxc#optimize!__%
         _%ctx474012%_
         _%rewrite?474013%_
         _%method-modules474015%_))))
  (define gxc#optimize!
    (lambda (_g474766_
             #!optional
             (_g474767_ '#!missing-argument)
             (_g474768_ '#!missing-argument))
      (cond ((##eq? _g474767_ '#!missing-argument)
             (gxc#optimize!__0 _g474766_))
            ((##eq? _g474768_ '#!missing-argument)
             (gxc#optimize!__1 _g474766_ _g474767_))
            (else (gxc#optimize!__% _g474766_ _g474767_ _g474768_)))))
  (define gxc#builtin-ssxi-path
    (lambda ()
      (path-expand
       '"builtin.ssxi"
       (path-directory
        (let ()
          (##fast-call
           gx#core-resolve-library-module-path__0
           ':gerbil/compiler))))))
  (define gxc#optimizer-load-builtin-ssxi
    (lambda (_%ctx473690%_)
      (letrec ((_%load-it!473692%_
                (lambda (_%id473702%_)
                  (if (let* ((_%h473712%_
                              (##structure-ref
                               (let ()
                                 (declare (not safe))
                                 (gxc#current-compile-optimizer-info))
                               '3
                               gxc#optimizer-info::t
                               '#f))
                             (_%key473715%_ _%id473702%_)
                             (_%key473736%_
                              (let ((_%owner473728%_ _%h473712%_)
                                    (_%candidate473730%_ _%key473715%_))
                                _%candidate473730%_)))
                        (##fast-call __hash-get _%h473712%_ _%key473736%_))
                      '#!void
                      (begin
                        (if (eq? _%id473702%_ 'gerbil/builtin)
                            (let* ((_%path473738%_ (gxc#builtin-ssxi-path))
                                   (_%id473741%_ _%id473702%_)
                                   (_%path473745%_ _%path473738%_)
                                   (_%id473751%_ _%id473741%_))
                              (gxc#__read-ssxi! _%path473745%_ _%id473751%_))
                            (let ((_%provider473789%_
                                   (let ((_%$e473786%_
                                          (let* ((_%h473760%_
                                                  gx#__module-registry)
                                                 (_%key473763%_ _%id473702%_)
                                                 (_%key473784%_
                                                  (let ((_%owner473776%_
                                                         _%h473760%_)
                                                        (_%candidate473778%_
                                                         _%key473763%_))
                                                    _%candidate473778%_)))
                                            (##fast-call
                                             __hash-get
                                             _%h473760%_
                                             _%key473784%_))))
                                     (if _%$e473786%_
                                         _%$e473786%_
                                         (let ((__tmp474769
                                                (let ()
                                                  (declare (not safe))
                                                  (make-symbol__1
                                                   '":"
                                                   _%id473702%_))))
                                           (##fast-call
                                            gx#core-resolve-library-module-path__0
                                            __tmp474769))))))
                              (if (##structure-instance-of?
                                   _%provider473789%_
                                   'gx#module-context::t)
                                  (gxc#optimizer-import-ssxi
                                   _%provider473789%_)
                                  (let* ((_%provider473791%_
                                          _%provider473789%_)
                                         (_%id473794%_ _%id473702%_)
                                         (_%provider473798%_
                                          _%provider473791%_)
                                         (_%id473805%_ _%id473794%_))
                                    (gxc#__load-adjacent-ssxi!
                                     _%provider473798%_
                                     _%id473805%_)))))
                        (let* ((_%h473814%_
                                (##structure-ref
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-optimizer-info))
                                 '3
                                 gxc#optimizer-info::t
                                 '#f))
                               (_%key473817%_ _%id473702%_)
                               (_%value473820%_ '#t)
                               (_%key473842%_
                                (let ((_%owner473834%_ _%h473814%_)
                                      (_%candidate473836%_ _%key473817%_))
                                  _%candidate473836%_))
                               (_%value473852%_
                                (let ((_%owner473844%_ _%h473814%_)
                                      (_%candidate473846%_ _%value473820%_))
                                  _%candidate473846%_)))
                          (##fast-call
                           __hash-put!
                           _%h473814%_
                           _%key473842%_
                           _%value473852%_)))))))
        (let* ((_%modid473694%_
                (##structure-ref _%ctx473690%_ '1 gx#expander-context::t '#f))
               (_%modid-str473696%_ (symbol->string _%modid473694%_)))
          (if (or (##string-prefix? '"gerbil/runtime" _%modid-str473696%_)
                  (##string-prefix? '"gerbil/core" _%modid-str473696%_))
              (for-each _%load-it!473692%_ '(gerbil/builtin))
              (for-each
               _%load-it!473692%_
               '(gerbil/builtin
                 gerbil/runtime/gambit
                 gerbil/runtime/util
                 gerbil/runtime/table
                 gerbil/runtime/control
                 gerbil/runtime/system
                 gerbil/runtime/c3
                 gerbil/runtime/mop
                 gerbil/runtime/mop-system-classes
                 gerbil/runtime/error
                 gerbil/runtime/interface
                 gerbil/runtime/hash
                 gerbil/runtime/thread
                 gerbil/runtime/readtable
                 gerbil/runtime/repl
                 gerbil/runtime/loader
                 gerbil/runtime/init
                 gerbil/runtime)))))))
  (define gxc#optimizer-load-ssxi-deps
    (lambda (_%ctx473497%_)
      (letrec* ((_%loaded473499%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '3
                  gxc#optimizer-info::t
                  '#f))
                (_%seen473502%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%visit-file473503%_
                 (lambda (_%mod473679%_)
                   (let ((_%$%prelude473680473682%_
                          (let ()
                            (##fast-call
                             gx#core-context-prelude__%
                             _%mod473679%_))))
                     (if _%$%prelude473680473682%_
                         (let ((_%prelude473684%_ _%$%prelude473680473682%_))
                           (declare (not safe))
                           (_%load-context473504%_ _%prelude473684%_))
                         '#f))
                   (let _%walk473686%_ ((_%mod473688%_ _%mod473679%_))
                     (for-each
                      _%visit-import473505%_
                      (##structure-ref
                       _%mod473688%_
                       '8
                       gx#module-context::t
                       '#f))
                     (for-each
                      _%walk473686%_
                      (##structure-ref
                       _%mod473688%_
                       '12
                       gx#module-context::t
                       '#f)))))
                (_%load-context473504%_
                 (lambda (_%mod473562%_)
                   (if (or (let* ((_%h473570%_ _%loaded473499%_)
                                  (_%key473573%_
                                   (##structure-ref
                                    _%mod473562%_
                                    '1
                                    gx#expander-context::t
                                    '#f))
                                  (_%key473594%_
                                   (let ((_%owner473586%_ _%h473570%_)
                                         (_%candidate473588%_ _%key473573%_))
                                     _%candidate473588%_)))
                             (##fast-call
                              __hash-get
                              _%h473570%_
                              _%key473594%_))
                           (let* ((_%h473605%_ _%seen473502%_)
                                  (_%key473608%_ _%mod473562%_)
                                  (_%key473629%_
                                   (let ((_%owner473621%_ _%h473605%_)
                                         (_%candidate473623%_ _%key473608%_))
                                     _%candidate473623%_)))
                             (##fast-call
                              __hash-get
                              _%h473605%_
                              _%key473629%_)))
                       '#!void
                       (begin
                         (let* ((_%h473636%_ _%seen473502%_)
                                (_%key473639%_ _%mod473562%_)
                                (_%value473642%_ '#t)
                                (_%key473664%_
                                 (let ((_%owner473656%_ _%h473636%_)
                                       (_%candidate473658%_ _%key473639%_))
                                   _%candidate473658%_))
                                (_%value473674%_
                                 (let ((_%owner473666%_ _%h473636%_)
                                       (_%candidate473668%_ _%value473642%_))
                                   _%candidate473668%_)))
                           (##fast-call
                            __hash-put!
                            _%h473636%_
                            _%key473664%_
                            _%value473674%_))
                         (if (##structure-instance-of?
                              _%mod473562%_
                              'gx#prelude-context::t)
                             (let ()
                               (for-each
                                _%visit-import473505%_
                                (##unchecked-structure-ref
                                 _%mod473562%_
                                 '7
                                 '#f
                                 '#f))
                               (gxc#optimizer-load-ssxi _%mod473562%_))
                             (if (##structure-instance-of?
                                  (##structure-ref
                                   _%mod473562%_
                                   '3
                                   gx#phi-context::t
                                   '#f)
                                  'gx#module-context::t)
                                 (let ((__tmp474770
                                        (##structure-ref
                                         _%mod473562%_
                                         '3
                                         gx#phi-context::t
                                         '#f)))
                                   (declare (not safe))
                                   (_%load-context473504%_ __tmp474770))
                                 (let ()
                                   (let ()
                                     (declare (not safe))
                                     (_%visit-file473503%_ _%mod473562%_))
                                   (gxc#optimizer-load-ssxi
                                    _%mod473562%_))))))))
                (_%visit-import473505%_
                 (lambda (_%in473552%_)
                   (if (or (##structure-instance-of?
                            _%in473552%_
                            'gx#module-context::t)
                           (##structure-instance-of?
                            _%in473552%_
                            'gx#prelude-context::t))
                       (let ()
                         (declare (not safe))
                         (_%load-context473504%_ _%in473552%_))
                       (if (##structure-direct-instance-of?
                            _%in473552%_
                            'gx#module-import::t)
                           (let ((__tmp474771
                                  (##unchecked-structure-ref
                                   _%in473552%_
                                   '1
                                   '#f
                                   '#f)))
                             (declare (not safe))
                             (_%visit-import473505%_ __tmp474771))
                           (if (##structure-direct-instance-of?
                                _%in473552%_
                                'gx#module-export::t)
                               (let ((__tmp474772
                                      (##unchecked-structure-ref
                                       _%in473552%_
                                       '1
                                       '#f
                                       '#f)))
                                 (declare (not safe))
                                 (_%visit-import473505%_ __tmp474772))
                               (if (##structure-direct-instance-of?
                                    _%in473552%_
                                    'gx#import-set::t)
                                   (let ((__tmp474773
                                          (##unchecked-structure-ref
                                           _%in473552%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%visit-import473505%_ __tmp474773))
                                   (let ()
                                     (declare (not safe))
                                     (error '"Unexpected module import"
                                            _%in473552%_)))))))))
        (let* ((_%h473512%_ _%seen473502%_)
               (_%key473515%_ _%ctx473497%_)
               (_%value473518%_ '#t)
               (_%key473540%_
                (let ((_%owner473532%_ _%h473512%_)
                      (_%candidate473534%_ _%key473515%_))
                  _%candidate473534%_))
               (_%value473550%_
                (let ((_%owner473542%_ _%h473512%_)
                      (_%candidate473544%_ _%value473518%_))
                  _%candidate473544%_)))
          (##fast-call __hash-put! _%h473512%_ _%key473540%_ _%value473550%_))
        (let () (declare (not safe)) (_%visit-file473503%_ _%ctx473497%_)))))
  (define gxc#optimizer-load-ssxi
    (lambda (_%ctx473392%_)
      (if (and (##structure-instance-of? _%ctx473392%_ 'gx#module-context::t)
               (list? (##unchecked-structure-ref _%ctx473392%_ '7 '#f '#f)))
          '#!void
          (let* ((_%ht473394%_
                  (##structure-ref
                   (let ()
                     (declare (not safe))
                     (gxc#current-compile-optimizer-info))
                   '3
                   gxc#optimizer-info::t
                   '#f))
                 (_%id473398%_
                  (##structure-ref
                   _%ctx473392%_
                   '1
                   gx#expander-context::t
                   '#f))
                 (_%mod473432%_
                  (let* ((_%h473406%_ _%ht473394%_)
                         (_%key473409%_ _%id473398%_)
                         (_%key473430%_
                          (let ((_%owner473422%_ _%h473406%_)
                                (_%candidate473424%_ _%key473409%_))
                            _%candidate473424%_)))
                    (##fast-call __hash-get _%h473406%_ _%key473430%_)))
                 (_%$e473436%_ _%mod473432%_))
            (if _%$e473436%_
                _%$e473436%_
                (let* ((_%mod473439%_
                        (gxc#optimizer-import-ssxi _%ctx473392%_))
                       (_%val473444%_
                        (let ((_%$e473441%_ _%mod473439%_))
                          (if _%$e473441%_ _%$e473441%_ '#!void))))
                  (let* ((_%h473457%_ _%ht473394%_)
                         (_%key473460%_ _%id473398%_)
                         (_%value473463%_ _%val473444%_)
                         (_%key473485%_
                          (let ((_%owner473477%_ _%h473457%_)
                                (_%candidate473479%_ _%key473460%_))
                            _%candidate473479%_))
                         (_%value473495%_
                          (let ((_%owner473487%_ _%h473457%_)
                                (_%candidate473489%_ _%value473463%_))
                            _%candidate473489%_)))
                    (##fast-call
                     __hash-put!
                     _%h473457%_
                     _%key473485%_
                     _%value473495%_))
                  _%val473444%_))))))
  (define gxc#compiled-ssxi-sources
    (let ()
      (##fast-call
       make-hash-table__%
       '#f
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       absent-value
       '#t)))
  (define gxc#optimizer-import-ssxi
    (lambda (_%ctx473314%_)
      (let ((_%$%path473315473317%_
             (if (##structure-instance-of? _%ctx473314%_ 'gx#module-context::t)
                 (##unchecked-structure-ref _%ctx473314%_ '7 '#f '#f)
                 (##structure-ref
                  _%ctx473314%_
                  '6
                  gx#prelude-context::t
                  '#f))))
        (if _%$%path473315473317%_
            (let ((_%path473319%_ _%$%path473315473317%_))
              (if (string? _%path473319%_)
                  (if (and (##structure-instance-of?
                            _%ctx473314%_
                            'gx#module-context::t)
                           (not (equal? (path-extension _%path473319%_)
                                        '".ssi")))
                      (let ((_%sidecar473321%_
                             (path-expand
                              (##string-append
                               (let ()
                                 (##fast-call
                                  gxc#compile-module-output-base
                                  _%ctx473314%_))
                               '".ssxi"))))
                        (if (##file-exists? _%sidecar473321%_)
                            (if (eq? _%ctx473314%_
                                     (let* ((_%h473332%_
                                             gxc#compiled-ssxi-sources)
                                            (_%key473335%_ _%sidecar473321%_)
                                            (_%key473356%_
                                             (let ((_%owner473348%_
                                                    _%h473332%_)
                                                   (_%candidate473350%_
                                                    _%key473335%_))
                                               _%candidate473350%_)))
                                       (##fast-call
                                        __hash-get
                                        _%h473332%_
                                        _%key473356%_)))
                                (let* ((_%path473358%_ _%sidecar473321%_)
                                       (_%id473361%_
                                        (##unchecked-structure-ref
                                         _%ctx473314%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%path473365%_ _%path473358%_)
                                       (_%id473371%_ _%id473361%_))
                                  (gxc#__read-ssxi!
                                   _%path473365%_
                                   _%id473371%_))
                                (if (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimize))
                                    (if (eq? (let ()
                                               (declare (not safe))
                                               (gx#current-compilation-target))
                                             'C)
                                        (gxc#import-source-fixed-entries!
                                         _%ctx473314%_
                                         _%sidecar473321%_)
                                        '#f)
                                    '#f))
                            '#f))
                      (let* ((_%provider473375%_ _%path473319%_)
                             (_%id473378%_
                              (##structure-ref
                               _%ctx473314%_
                               '1
                               gx#expander-context::t
                               '#f))
                             (_%provider473382%_ _%provider473375%_)
                             (_%id473388%_ _%id473378%_))
                        (gxc#__load-adjacent-ssxi!
                         _%provider473382%_
                         _%id473388%_)))
                  '#f))
            '#f))))
  (define gxc#import-source-fixed-entries!
    (lambda (_%ctx473025%_ _%path473026%_)
      (letrec* ((_%entries473028%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '8
                  gxc#optimizer-info::t
                  '#f))
                (_%arities473031%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%read-arities473032%_
                 (lambda (_%port473197%_)
                   (if (equal? (read _%port473197%_)
                               (cons 'gerbil-ssxi
                                     (cons '1
                                           (cons (##structure-ref
                                                  _%ctx473025%_
                                                  '1
                                                  gx#expander-context::t
                                                  '#f)
                                                 '()))))
                       (let _%loop473199%_ ()
                         (let ((_%record473202%_ (read _%port473197%_)))
                           (if (eof-object? _%record473202%_)
                               '#!void
                               (begin
                                 (let* ((_%$%record473203473218%_
                                         _%record473202%_)
                                        (_%$%E473206473222%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (error '"No clause matching"
                                                    _%$%record473203473218%_
                                                    '(['declare-type
                                                       name
                                                       _
                                                       arity])
                                                    '(_)))
                                           '#!void)))
                                   (let ((_%$%K473208473289%_
                                          (lambda (_%arity473233%_
                                                   _%name473234%_)
                                            (let* ((_%h473249%_
                                                    _%arities473031%_)
                                                   (_%key473252%_
                                                    _%name473234%_)
                                                   (_%value473255%_
                                                    _%arity473233%_)
                                                   (_%key473277%_
                                                    (let ((_%owner473269%_
                                                           _%h473249%_)
                                                          (_%candidate473271%_
                                                           _%key473252%_))
                                                      _%candidate473271%_))
                                                   (_%value473287%_
                                                    (let ((_%owner473279%_
                                                           _%h473249%_)
                                                          (_%candidate473281%_
                                                           _%value473255%_))
                                                      _%candidate473281%_)))
                                              (##fast-call
                                               __hash-put!
                                               _%h473249%_
                                               _%key473277%_
                                               _%value473287%_))))
                                         (_%$%K473207473227%_
                                          (lambda () '#!void)))
                                     (if (pair? _%$%record473203473218%_)
                                         (let ((_%$%tl473210473294%_
                                                (##cdr _%$%record473203473218%_))
                                               (_%$%hd473209473292%_
                                                (##car _%$%record473203473218%_)))
                                           (if (##eq? _%$%hd473209473292%_
                                                      'declare-type)
                                               (if (pair? _%$%tl473210473294%_)
                                                   (let ((_%$%tl473212473299%_
                                                          (##cdr _%$%tl473210473294%_))
                                                         (_%$%hd473211473297%_
                                                          (##car _%$%tl473210473294%_)))
                                                     (if (pair? _%$%tl473212473299%_)
                                                         (let ((_%$%tl473214473304%_
                                                                (##cdr _%$%tl473212473299%_)))
                                                           (if (pair? _%$%tl473214473304%_)
                                                               (let ((_%$%tl473216473309%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl473214473304%_))
                             (_%$%hd473215473307%_
                              (##car _%$%tl473214473304%_)))
                         (if (null? _%$%tl473216473309%_)
                             (let ((_%name473302%_ _%$%hd473211473297%_)
                                   (_%arity473312%_ _%$%hd473215473307%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%K473208473289%_
                                  _%arity473312%_
                                  _%name473302%_)))
                             '#!void))
                       '#!void))
                 '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)
                                               '#!void))
                                         '#!void)))
                                 (let ()
                                   (declare (not safe))
                                   (_%loop473199%_))))))
                       '#!void)))
                (_%visit473033%_
                 (lambda (_%hd473056%_ _%rhs473057%_)
                   (let* ((_%__stx474054474055%_ _%hd473056%_)
                          (_%$%g473060473070%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx474054474055%_)))))
                     (let ((_%__kont474056474057%_
                            (lambda (_%$%g473062473090%_)
                              (if (and (fxzero? (let ()
                                                  (declare (not safe))
                                                  (gx#current-expander-phi)))
                                       (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g473062473090%_)))
                                  (let ((_%$%name473100473102%_
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g473062473090%_))))
                                    (if _%$%name473100473102%_
                                        (let* ((_%name473104%_
                                                _%$%name473100473102%_)
                                               (_%$%arity473105473141%_
                                                (let* ((_%h473115%_
                                                        _%arities473031%_)
                                                       (_%key473118%_
                                                        _%name473104%_)
                                                       (_%key473139%_
                                                        (let ((_%owner473131%_
                                                               _%h473115%_)
                                                              (_%candidate473133%_
                                                               _%key473118%_))
                                                          _%candidate473133%_)))
                                                  (##fast-call
                                                   __hash-get
                                                   _%h473115%_
                                                   _%key473139%_))))
                                          (if _%$%arity473105473141%_
                                              (let ((_%arity473143%_
                                                     _%$%arity473105473141%_))
                                                (if (eqv? _%arity473143%_
                                                          (gxc#fixed-entry-arity
                                                           _%$%g473062473090%_
                                                           _%rhs473057%_))
                                                    (let* ((_%h473154%_
                                                            _%entries473028%_)
                                                           (_%key473157%_
                                                            _%name473104%_)
                                                           (_%value473160%_
                                                            _%arity473143%_)
                                                           (_%key473182%_
                                                            (let ((_%owner473174%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h473154%_)
                          (_%candidate473176%_ _%key473157%_))
                      _%candidate473176%_))
                   (_%value473192%_
                    (let ((_%owner473184%_ _%h473154%_)
                          (_%candidate473186%_ _%value473160%_))
                      _%candidate473186%_)))
              (##fast-call
               __hash-put!
               _%h473154%_
               _%key473182%_
               _%value473192%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))
                                              '#f))
                                        '#f))
                                  '#!void)))
                           (_%__kont474058474059%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx474054474055%_))
                           (let ((_%$%e473063473082%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx474054474055%_))))
                             (let ((_%$%tl473065473087%_
                                    (##cdr _%$%e473063473082%_))
                                   (_%$%hd473064473085%_
                                    (##car _%$%e473063473082%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl473065473087%_))
                                   (_%__kont474056474057%_
                                    _%$%hd473064473085%_)
                                   (_%__kont474058474059%_))))
                           (_%__kont474058474059%_)))))))
        (##call-with-input-file _%path473026%_ _%read-arities473032%_)
        (if (##fxpositive?
             (let () (##fast-call hash-length _%arities473031%_)))
            (let ((__tmp474774
                   (lambda ()
                     (let ((__tmp474775
                            (lambda ()
                              (let* ((_%stx473037%_
                                      (##structure-ref
                                       _%ctx473025%_
                                       '11
                                       gx#module-context::t
                                       '#f))
                                     (_%visit473040%_ _%visit473033%_)
                                     (_%visit473047%_
                                      (let ((_%val473044%_ _%visit473040%_))
                                        _%val473044%_)))
                                (##fast-call
                                 gxc#__apply-module-proof-definitions__%
                                 '#f
                                 _%visit473047%_
                                 _%stx473037%_))
                              '#t)))
                       (##fast-call
                        call-with-parameters__1
                        __tmp474775
                        gx#current-expander-phi
                        '0)))))
              (##fast-call
               call-with-parameters__1
               __tmp474774
               gx#current-expander-context
               _%ctx473025%_))
            '#f))))
  (define gxc#__load-adjacent-ssxi!
    (lambda (_%provider472979%_ _%id472980%_)
      (let* ((_%provider472989%_ _%provider472979%_)
             (_%id472994%_ _%id472980%_))
        (if (equal? (path-extension _%provider472989%_) '".ssi")
            (let ((_%path473004%_
                   (##string-append
                    (path-strip-extension _%provider472989%_)
                    '".ssxi")))
              (if (##file-exists? _%path473004%_)
                  '#!void
                  (let ()
                    (declare (not safe))
                    (gxc#raise-compile-error
                     '"Missing SSXI, rebuild the provider"
                     _%provider472989%_
                     _%id472994%_
                     _%path473004%_)))
              (let* ((_%path473006%_ _%path473004%_)
                     (_%id473009%_ _%id472994%_)
                     (_%path473013%_ _%path473006%_)
                     (_%id473021%_ _%id473009%_))
                (gxc#__read-ssxi! _%path473013%_ _%id473021%_)))
            '#f))))
  (define gxc#load-adjacent-ssxi!
    (lambda (_%provider472954%_ _%id472955%_)
      (let* ((_%provider472964%_ _%provider472954%_)
             (_%id472969%_ _%id472955%_))
        (gxc#__load-adjacent-ssxi! _%provider472964%_ _%id472969%_))))
  (define gxc#__read-ssxi!
    (lambda (_%path471755%_ _%id471756%_)
      (let* ((_%path471765%_ _%path471755%_) (_%id471770%_ _%id471756%_))
        (letrec ((_%decode471780%_
                  (lambda (_%type472353%_)
                    (letrec ((_%procedure472355%_
                              (lambda (_%make472869%_ _%args472870%_)
                                (let* ((_%$%args472871472890%_ _%args472870%_)
                                       (_%$%E472874472894%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%args472871472890%_
                                                   '([arity
                                                      dispatch
                                                      signature:
                                                      sig])
                                                   '([arity dispatch])))
                                          '#!void)))
                                  (let ((_%$%K472880472925%_
                                         (lambda (_%sig472921%_
                                                  _%dispatch472922%_
                                                  _%arity472923%_)
                                           (_%make472869%_
                                            _%arity472923%_
                                            _%dispatch472922%_
                                            'signature:
                                            (let ((_g474731_
                                                   gxc#make-!signature)
                                                  (_g474732_ _%sig472921%_))
                                              (if (list? _g474732_)
                                                  (##apply _g474731_ _g474732_)
                                                  (apply _g474731_
                                                         _g474732_))))))
                                        (_%$%K472875472901%_
                                         (lambda (_%dispatch472898%_
                                                  _%arity472899%_)
                                           (_%make472869%_
                                            _%arity472899%_
                                            _%dispatch472898%_))))
                                    (let* ((_%__match474104474105%_
                                            (lambda (_%$%hd472876472904%_
                                                     _%$%tl472877472906%_
                                                     _%$%hd472878472911%_
                                                     _%$%tl472879472913%_)
                                              (let ((_%arity472909%_
                                                     _%$%hd472876472904%_)
                                                    (_%dispatch472916%_
                                                     _%$%hd472878472911%_))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%E472874472894%_)))))
                                           (_%__match474098474099%_
                                            (lambda (_%$%hd472876472904%_
                                                     _%$%tl472877472906%_)
                                              (let ((_%arity472909%_
                                                     _%$%hd472876472904%_))
                                                (declare (not safe))
                                                (_%$%E472874472894%_)))))
                                      (if (pair? _%$%args472871472890%_)
                                          (let ((_%$%tl472882472930%_
                                                 (##cdr _%$%args472871472890%_))
                                                (_%$%hd472881472928%_
                                                 (##car _%$%args472871472890%_)))
                                            (if (pair? _%$%tl472882472930%_)
                                                (let ((_%$%tl472884472937%_
                                                       (##cdr _%$%tl472882472930%_))
                                                      (_%$%hd472883472935%_
                                                       (##car _%$%tl472882472930%_)))
                                                  (if (pair? _%$%tl472884472937%_)
                                                      (let ((_%$%tl472886472944%_
                                                             (##cdr _%$%tl472884472937%_))
                                                            (_%$%hd472885472942%_
                                                             (##car _%$%tl472884472937%_)))
                                                        (if (##eq? _%$%hd472885472942%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           'signature:)
                    (if (pair? _%$%tl472886472944%_)
                        (let ((_%$%tl472888472949%_
                               (##cdr _%$%tl472886472944%_))
                              (_%$%hd472887472947%_
                               (##car _%$%tl472886472944%_)))
                          (if (null? _%$%tl472888472949%_)
                              (let ((_%arity472933%_ _%$%hd472881472928%_)
                                    (_%dispatch472940%_ _%$%hd472883472935%_)
                                    (_%sig472952%_ _%$%hd472887472947%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K472880472925%_
                                   _%sig472952%_
                                   _%dispatch472940%_
                                   _%arity472933%_)))
                              (_%__match474104474105%_
                               _%$%hd472881472928%_
                               _%$%tl472882472930%_
                               _%$%hd472883472935%_
                               _%$%tl472884472937%_)))
                        (_%__match474104474105%_
                         _%$%hd472881472928%_
                         _%$%tl472882472930%_
                         _%$%hd472883472935%_
                         _%$%tl472884472937%_))
                    (_%__match474104474105%_
                     _%$%hd472881472928%_
                     _%$%tl472882472930%_
                     _%$%hd472883472935%_
                     _%$%tl472884472937%_)))
              (if (null? _%$%tl472884472937%_)
                  (let ((_%arity472909%_ _%$%hd472881472928%_)
                        (_%dispatch472916%_ _%$%hd472883472935%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K472875472901%_
                       _%dispatch472916%_
                       _%arity472909%_)))
                  (_%__match474104474105%_
                   _%$%hd472881472928%_
                   _%$%tl472882472930%_
                   _%$%hd472883472935%_
                   _%$%tl472884472937%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match474098474099%_
                                                 _%$%hd472881472928%_
                                                 _%$%tl472882472930%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E472874472894%_)))))))))
                      (let* ((_%$%type472356472466%_ _%type472353%_)
                             (_%$%else472374472474%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gxc#raise-compile-error
                                   '"Unknown SSXI type declaration"
                                   _%path471765%_
                                   _%type472353%_)))))
                        (let ((_%$%K472460472854%_
                               (lambda (_%expr472852%_)
                                 (let ()
                                   (##fast-call
                                    gxc#optimizer-resolve-type-expression
                                    _%path471765%_
                                    _%expr472852%_))))
                              (_%$%K472457472839%_
                               (lambda (_%args472837%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure472355%_
                                    gxc#make-!lambda
                                    _%args472837%_))))
                              (_%$%K472454472823%_
                               (lambda (_%clauses472817%_)
                                 (let ((__obj474733
                                        (##structure
                                         gxc#!case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp474776
                                          (map (lambda (_%$%g472818472820%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure472355%_
                                                    gxc#make-!lambda
                                                    _%$%g472818472820%_)))
                                               _%clauses472817%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj474733
                                      __tmp474776))
                                   __obj474733)))
                              (_%$%K472451472803%_
                               (lambda (_%args472801%_)
                                 (let ()
                                   (declare (not safe))
                                   (_%procedure472355%_
                                    gxc#make-!primitive-lambda
                                    _%args472801%_))))
                              (_%$%K472448472787%_
                               (lambda (_%clauses472781%_)
                                 (let ((__obj474734
                                        (##structure
                                         gxc#!primitive-case-lambda::t
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ((__tmp474777
                                          (map (lambda (_%$%g472782472784%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%procedure472355%_
                                                    gxc#make-!primitive-lambda
                                                    _%$%g472782472784%_)))
                                               _%clauses472781%_)))
                                     (##fast-call
                                      gxc#!case-lambda:::init!__%
                                      '#f
                                      absent-value
                                      __obj474734
                                      __tmp474777))
                                   __obj474734)))
                              (_%$%K472445472767%_
                               (lambda (_%fields472765%_)
                                 (let ((_g474735_ gxc#make-!class)
                                       (_g474736_ _%fields472765%_))
                                   (if (list? _g474736_)
                                       (##apply _g474735_ _g474736_)
                                       (apply _g474735_ _g474736_)))))
                              (_%$%K472440472746%_
                               (lambda (_%name472744%_)
                                 (##structure gxc#!alias::t _%name472744%_)))
                              (_%$%K472435472725%_
                               (lambda (_%klass472723%_)
                                 (let ((__obj474737
                                        (##structure
                                         gxc#!predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!predicate:::init!
                                      __obj474737
                                      _%klass472723%_))
                                   __obj474737)))
                              (_%$%K472430472704%_
                               (lambda (_%klass472702%_)
                                 (let ((__obj474738
                                        (##structure
                                         gxc#!primitive-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!primitive-predicate:::init!
                                      __obj474738
                                      _%klass472702%_))
                                   __obj474738)))
                              (_%$%K472425472683%_
                               (lambda (_%klass472681%_)
                                 (let ((__obj474739
                                        (##structure
                                         gxc#!instance-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (declare (not safe))
                                     (gxc#!instance-predicate:::init!
                                      __obj474739
                                      _%klass472681%_))
                                   __obj474739)))
                              (_%$%K472420472662%_
                               (lambda (_%klass472660%_)
                                 (let ((__obj474740
                                        (##structure
                                         gxc#!interface-satisfiability-predicate::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!interface-satisfiability-predicate:::init!
                                      __obj474740
                                      _%klass472660%_))
                                   __obj474740)))
                              (_%$%K472415472641%_
                               (lambda (_%klass472639%_)
                                 (let ((__obj474741
                                        (##structure
                                         gxc#!constructor::t
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!constructor:::init!
                                      __obj474741
                                      _%klass472639%_))
                                   __obj474741)))
                              (_%$%K472406472606%_
                               (lambda (_%checked?472602%_
                                        _%slot472603%_
                                        _%klass472604%_)
                                 (let ((__obj474742
                                        (##structure
                                         gxc#!accessor::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!accessor:::init!
                                      __obj474742
                                      _%klass472604%_
                                      _%slot472603%_
                                      _%checked?472602%_))
                                   __obj474742)))
                              (_%$%K472397472569%_
                               (lambda (_%checked?472565%_
                                        _%slot472566%_
                                        _%klass472567%_)
                                 (let ((__obj474743
                                        (##structure
                                         gxc#!mutator::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!mutator:::init!
                                      __obj474743
                                      _%klass472567%_
                                      _%slot472566%_
                                      _%checked?472565%_))
                                   __obj474743)))
                              (_%$%K472390472539%_
                               (lambda (_%methods472536%_ _%klass472537%_)
                                 (##structure
                                  gxc#!interface::t
                                  _%klass472537%_
                                  _%methods472536%_)))
                              (_%$%K472383472510%_
                               (lambda (_%dispatch472507%_ _%table472508%_)
                                 (let ((__obj474744
                                        (##structure
                                         gxc#!kw-lambda::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda:::init!
                                      __obj474744
                                      _%table472508%_
                                      _%dispatch472507%_))
                                   __obj474744)))
                              (_%$%K472376472481%_
                               (lambda (_%main472478%_ _%keys472479%_)
                                 (let ((__obj474745
                                        (##structure
                                         gxc#!kw-lambda-primary::t
                                         '#f
                                         '#f
                                         '#f
                                         '#f)))
                                   (let ()
                                     (##fast-call
                                      gxc#!kw-lambda-primary:::init!
                                      __obj474745
                                      _%keys472479%_
                                      _%main472478%_))
                                   __obj474745))))
                          (if (pair? _%$%type472356472466%_)
                              (let ((_%$%tl472462472859%_
                                     (##cdr _%$%type472356472466%_))
                                    (_%$%hd472461472857%_
                                     (##car _%$%type472356472466%_)))
                                (if (##eq? _%$%hd472461472857%_ '@type)
                                    (if (pair? _%$%tl472462472859%_)
                                        (let ((_%$%tl472464472864%_
                                               (##cdr _%$%tl472462472859%_))
                                              (_%$%hd472463472862%_
                                               (##car _%$%tl472462472859%_)))
                                          (if (null? _%$%tl472464472864%_)
                                              (let ((_%expr472867%_
                                                     _%$%hd472463472862%_))
                                                (declare (not safe))
                                                (_%$%K472460472854%_
                                                 _%expr472867%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else472374472474%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else472374472474%_)))
                                    (if (##eq? _%$%hd472461472857%_ '@lambda)
                                        (let ((_%args472847%_
                                               _%$%tl472462472859%_))
                                          (declare (not safe))
                                          (_%$%K472457472839%_ _%args472847%_))
                                        (if (##eq? _%$%hd472461472857%_
                                                   '@case-lambda)
                                            (let ((_%clauses472831%_
                                                   _%$%tl472462472859%_))
                                              (declare (not safe))
                                              (_%$%K472454472823%_
                                               _%clauses472831%_))
                                            (if (##eq? _%$%hd472461472857%_
                                                       '@primitive-lambda)
                                                (let ((_%args472811%_
                                                       _%$%tl472462472859%_))
                                                  (declare (not safe))
                                                  (_%$%K472451472803%_
                                                   _%args472811%_))
                                                (if (##eq? _%$%hd472461472857%_
                                                           '@primitive-case-lambda)
                                                    (let ((_%clauses472795%_
                                                           _%$%tl472462472859%_))
                                                      (declare (not safe))
                                                      (_%$%K472448472787%_
                                                       _%clauses472795%_))
                                                    (if (##eq? _%$%hd472461472857%_
                                                               '@class)
                                                        (let ((_%fields472775%_
                                                               _%$%tl472462472859%_))
                                                          (declare (not safe))
                                                          (_%$%K472445472767%_
                                                           _%fields472775%_))
                                                        (if (##eq? _%$%hd472461472857%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '@alias)
                    (if (pair? _%$%tl472462472859%_)
                        (let ((_%$%tl472444472756%_
                               (##cdr _%$%tl472462472859%_))
                              (_%$%hd472443472754%_
                               (##car _%$%tl472462472859%_)))
                          (if (null? _%$%tl472444472756%_)
                              (let ((_%name472759%_ _%$%hd472443472754%_))
                                (##structure gxc#!alias::t _%name472759%_))
                              (let ()
                                (declare (not safe))
                                (_%$%else472374472474%_))))
                        (let () (declare (not safe)) (_%$%else472374472474%_)))
                    (if (##eq? _%$%hd472461472857%_ '@predicate)
                        (if (pair? _%$%tl472462472859%_)
                            (let ((_%$%tl472439472735%_
                                   (##cdr _%$%tl472462472859%_))
                                  (_%$%hd472438472733%_
                                   (##car _%$%tl472462472859%_)))
                              (if (null? _%$%tl472439472735%_)
                                  (let* ((_%klass472738%_ _%$%hd472438472733%_)
                                         (__obj474750
                                          (##structure
                                           gxc#!predicate::t
                                           '#f
                                           '#f)))
                                    (let ()
                                      (##fast-call
                                       gxc#!predicate:::init!
                                       __obj474750
                                       _%klass472738%_))
                                    __obj474750)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else472374472474%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else472374472474%_)))
                        (if (##eq? _%$%hd472461472857%_ '@primitive-predicate)
                            (if (pair? _%$%tl472462472859%_)
                                (let ((_%$%tl472434472714%_
                                       (##cdr _%$%tl472462472859%_))
                                      (_%$%hd472433472712%_
                                       (##car _%$%tl472462472859%_)))
                                  (if (null? _%$%tl472434472714%_)
                                      (let* ((_%klass472717%_
                                              _%$%hd472433472712%_)
                                             (__obj474749
                                              (##structure
                                               gxc#!primitive-predicate::t
                                               '#f
                                               '#f)))
                                        (let ()
                                          (##fast-call
                                           gxc#!primitive-predicate:::init!
                                           __obj474749
                                           _%klass472717%_))
                                        __obj474749)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else472374472474%_))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else472374472474%_)))
                            (if (##eq? _%$%hd472461472857%_
                                       '@instance-predicate)
                                (if (pair? _%$%tl472462472859%_)
                                    (let ((_%$%tl472429472693%_
                                           (##cdr _%$%tl472462472859%_))
                                          (_%$%hd472428472691%_
                                           (##car _%$%tl472462472859%_)))
                                      (if (null? _%$%tl472429472693%_)
                                          (let* ((_%klass472696%_
                                                  _%$%hd472428472691%_)
                                                 (__obj474748
                                                  (##structure
                                                   gxc#!instance-predicate::t
                                                   '#f
                                                   '#f)))
                                            (let ()
                                              (declare (not safe))
                                              (gxc#!instance-predicate:::init!
                                               __obj474748
                                               _%klass472696%_))
                                            __obj474748)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else472374472474%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else472374472474%_)))
                                (if (##eq? _%$%hd472461472857%_
                                           '@interface-satisfiability-predicate)
                                    (if (pair? _%$%tl472462472859%_)
                                        (let ((_%$%tl472424472672%_
                                               (##cdr _%$%tl472462472859%_))
                                              (_%$%hd472423472670%_
                                               (##car _%$%tl472462472859%_)))
                                          (if (null? _%$%tl472424472672%_)
                                              (let* ((_%klass472675%_
                                                      _%$%hd472423472670%_)
                                                     (__obj474747
                                                      (##structure
                                                       gxc#!interface-satisfiability-predicate::t
                                                       '#f
                                                       '#f)))
                                                (let ()
                                                  (##fast-call
                                                   gxc#!interface-satisfiability-predicate:::init!
                                                   __obj474747
                                                   _%klass472675%_))
                                                __obj474747)
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else472374472474%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else472374472474%_)))
                                    (if (##eq? _%$%hd472461472857%_
                                               '@constructor)
                                        (if (pair? _%$%tl472462472859%_)
                                            (let ((_%$%tl472419472651%_
                                                   (##cdr _%$%tl472462472859%_))
                                                  (_%$%hd472418472649%_
                                                   (##car _%$%tl472462472859%_)))
                                              (if (null? _%$%tl472419472651%_)
                                                  (let* ((_%klass472654%_
                                                          _%$%hd472418472649%_)
                                                         (__obj474746
                                                          (##structure
                                                           gxc#!constructor::t
                                                           '#f
                                                           '#f)))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#!constructor:::init!
                                                       __obj474746
                                                       _%klass472654%_))
                                                    __obj474746)
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else472374472474%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else472374472474%_)))
                                        (if (##eq? _%$%hd472461472857%_
                                                   '@accessor)
                                            (if (pair? _%$%tl472462472859%_)
                                                (let ((_%$%tl472410472616%_
                                                       (##cdr _%$%tl472462472859%_))
                                                      (_%$%hd472409472614%_
                                                       (##car _%$%tl472462472859%_)))
                                                  (if (pair? _%$%tl472410472616%_)
                                                      (let ((_%$%tl472412472623%_
                                                             (##cdr _%$%tl472410472616%_))
                                                            (_%$%hd472411472621%_
                                                             (##car _%$%tl472410472616%_)))
                                                        (if (pair? _%$%tl472412472623%_)
                                                            (let ((_%$%tl472414472630%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl472412472623%_))
                          (_%$%hd472413472628%_ (##car _%$%tl472412472623%_)))
                      (if (null? _%$%tl472414472630%_)
                          (let ((_%klass472619%_ _%$%hd472409472614%_)
                                (_%slot472626%_ _%$%hd472411472621%_)
                                (_%checked?472633%_ _%$%hd472413472628%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K472406472606%_
                               _%checked?472633%_
                               _%slot472626%_
                               _%klass472619%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%else472374472474%_))))
                    (let () (declare (not safe)) (_%$%else472374472474%_))))
              (let () (declare (not safe)) (_%$%else472374472474%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else472374472474%_)))
                                            (if (##eq? _%$%hd472461472857%_
                                                       '@mutator)
                                                (if (pair? _%$%tl472462472859%_)
                                                    (let ((_%$%tl472401472579%_
                                                           (##cdr _%$%tl472462472859%_))
                                                          (_%$%hd472400472577%_
                                                           (##car _%$%tl472462472859%_)))
                                                      (if (pair? _%$%tl472401472579%_)
                                                          (let ((_%$%tl472403472586%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##cdr _%$%tl472401472579%_))
                        (_%$%hd472402472584%_ (##car _%$%tl472401472579%_)))
                    (if (pair? _%$%tl472403472586%_)
                        (let ((_%$%tl472405472593%_
                               (##cdr _%$%tl472403472586%_))
                              (_%$%hd472404472591%_
                               (##car _%$%tl472403472586%_)))
                          (if (null? _%$%tl472405472593%_)
                              (let ((_%klass472582%_ _%$%hd472400472577%_)
                                    (_%slot472589%_ _%$%hd472402472584%_)
                                    (_%checked?472596%_ _%$%hd472404472591%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%K472397472569%_
                                   _%checked?472596%_
                                   _%slot472589%_
                                   _%klass472582%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else472374472474%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else472374472474%_))))
                  (let () (declare (not safe)) (_%$%else472374472474%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else472374472474%_)))
                                                (if (##eq? _%$%hd472461472857%_
                                                           '@interface)
                                                    (if (pair? _%$%tl472462472859%_)
                                                        (let ((_%$%tl472394472549%_
                                                               (##cdr _%$%tl472462472859%_))
                                                              (_%$%hd472393472547%_
                                                               (##car _%$%tl472462472859%_)))
                                                          (if (pair? _%$%tl472394472549%_)
                                                              (let ((_%$%tl472396472556%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##cdr _%$%tl472394472549%_))
                            (_%$%hd472395472554%_
                             (##car _%$%tl472394472549%_)))
                        (if (null? _%$%tl472396472556%_)
                            (let ((_%klass472552%_ _%$%hd472393472547%_)
                                  (_%methods472559%_ _%$%hd472395472554%_))
                              (let ()
                                (declare (not safe))
                                (_%$%K472390472539%_
                                 _%methods472559%_
                                 _%klass472552%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%else472374472474%_))))
                      (let () (declare (not safe)) (_%$%else472374472474%_))))
                (let () (declare (not safe)) (_%$%else472374472474%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (##eq? _%$%hd472461472857%_
                                                               '@kw-lambda)
                                                        (if (pair? _%$%tl472462472859%_)
                                                            (let ((_%$%tl472387472520%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl472462472859%_))
                          (_%$%hd472386472518%_ (##car _%$%tl472462472859%_)))
                      (if (pair? _%$%tl472387472520%_)
                          (let ((_%$%tl472389472527%_
                                 (##cdr _%$%tl472387472520%_))
                                (_%$%hd472388472525%_
                                 (##car _%$%tl472387472520%_)))
                            (if (null? _%$%tl472389472527%_)
                                (let ((_%table472523%_ _%$%hd472386472518%_)
                                      (_%dispatch472530%_
                                       _%$%hd472388472525%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%K472383472510%_
                                     _%dispatch472530%_
                                     _%table472523%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else472374472474%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else472374472474%_))))
                    (let () (declare (not safe)) (_%$%else472374472474%_)))
                (if (##eq? _%$%hd472461472857%_ '@kw-lambda-dispatch)
                    (if (pair? _%$%tl472462472859%_)
                        (let ((_%$%tl472380472491%_
                               (##cdr _%$%tl472462472859%_))
                              (_%$%hd472379472489%_
                               (##car _%$%tl472462472859%_)))
                          (if (pair? _%$%tl472380472491%_)
                              (let ((_%$%tl472382472498%_
                                     (##cdr _%$%tl472380472491%_))
                                    (_%$%hd472381472496%_
                                     (##car _%$%tl472380472491%_)))
                                (if (null? _%$%tl472382472498%_)
                                    (let ((_%keys472494%_ _%$%hd472379472489%_)
                                          (_%main472501%_
                                           _%$%hd472381472496%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K472376472481%_
                                         _%main472501%_
                                         _%keys472494%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else472374472474%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%else472374472474%_))))
                        (let () (declare (not safe)) (_%$%else472374472474%_)))
                    (let ()
                      (declare (not safe))
                      (_%$%else472374472474%_))))))))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              (let ()
                                (declare (not safe))
                                (_%$%else472374472474%_)))))))))
          (let ()
            (declare (not safe))
            (gxc#verbose '"Loading SSXI " _%path471765%_))
          (##call-with-input-file
           _%path471765%_
           (lambda (_%port471782%_)
             (let ((_%header471789%_ (read _%port471782%_)))
               (if (equal? _%header471789%_
                           (cons 'gerbil-ssxi
                                 (cons '1 (cons _%id471770%_ '()))))
                   '#!void
                   (let ()
                     (declare (not safe))
                     (gxc#raise-compile-error
                      '"Incompatible SSXI header; rebuild the provider"
                      _%path471765%_
                      _%id471770%_
                      _%header471789%_))))
             (let _%loop471791%_ ()
               (let ((_%record471794%_ (read _%port471782%_)))
                 (if (eof-object? _%record471794%_)
                     '#!void
                     (begin
                       (let* ((_%$%record471795471883%_ _%record471794%_)
                              (_%$%else471806471891%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gxc#raise-compile-error
                                    '"Unknown SSXI declaration"
                                    _%path471765%_
                                    _%record471794%_)))))
                         (let ((_%$%K471873472324%_
                                (lambda (_%arity472272%_
                                         _%type472273%_
                                         _%name472274%_)
                                  (let ((__tmp474778
                                         (let ()
                                           (declare (not safe))
                                           (_%decode471780%_ _%type472273%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name472274%_
                                     __tmp474778))
                                  (let* ((_%h472284%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '8
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%key472287%_ _%name472274%_)
                                         (_%value472290%_ _%arity472272%_)
                                         (_%key472312%_
                                          (let ((_%owner472304%_ _%h472284%_)
                                                (_%candidate472306%_
                                                 _%key472287%_))
                                            _%candidate472306%_))
                                         (_%value472322%_
                                          (let ((_%owner472314%_ _%h472284%_)
                                                (_%candidate472316%_
                                                 _%value472290%_))
                                            _%candidate472316%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h472284%_
                                     _%key472312%_
                                     _%value472322%_))))
                               (_%$%K471866472247%_
                                (lambda (_%type472244%_ _%name472245%_)
                                  (let ((__tmp474779
                                         (let ()
                                           (declare (not safe))
                                           (_%decode471780%_ _%type472244%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name472245%_
                                     __tmp474779))))
                               (_%$%K471859472218%_
                                (lambda (_%type472162%_ _%name472163%_)
                                  (let* ((_%h472178%_
                                          (let ()
                                            (##fast-call
                                             gxc#optimizer-case-dispatch)))
                                         (_%key472181%_ _%name472163%_)
                                         (_%value472184%_
                                          (let ()
                                            (declare (not safe))
                                            (_%decode471780%_ _%type472162%_)))
                                         (_%key472206%_
                                          (let ((_%owner472198%_ _%h472178%_)
                                                (_%candidate472200%_
                                                 _%key472181%_))
                                            _%candidate472200%_))
                                         (_%value472216%_
                                          (let ((_%owner472208%_ _%h472178%_)
                                                (_%candidate472210%_
                                                 _%value472184%_))
                                            _%candidate472210%_)))
                                    (##fast-call
                                     __hash-put!
                                     _%h472178%_
                                     _%key472206%_
                                     _%value472216%_))))
                               (_%$%K471852472136%_
                                (lambda (_%type472133%_ _%name472134%_)
                                  (let ((__tmp474780
                                         (let ()
                                           (declare (not safe))
                                           (_%decode471780%_ _%type472133%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-class!
                                     _%name472134%_
                                     __tmp474780))
                                  (let ((__tmp474781
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-resolve-class
                                            _%path471765%_
                                            'class::t))))
                                    (##fast-call
                                     gxc#optimizer-declare-type!__0
                                     _%name472134%_
                                     __tmp474781))))
                               (_%$%K471845472107%_
                                (lambda (_%type472104%_ _%name472105%_)
                                  (let ((__tmp474782
                                         (let ()
                                           (declare (not safe))
                                           (_%decode471780%_ _%type472104%_))))
                                    (##fast-call
                                     gxc#optimizer-declare-builtin-class!
                                     _%name472105%_
                                     __tmp474782))))
                               (_%$%K471834472064%_
                                (lambda (_%rebind?472059%_
                                         _%impl472060%_
                                         _%method472061%_
                                         _%klass472062%_)
                                  (let ()
                                    (##fast-call
                                     gxc#optimizer-declare-method!__%
                                     _%klass472062%_
                                     _%method472061%_
                                     _%impl472060%_
                                     _%rebind?472059%_))))
                               (_%$%K471829472038%_
                                (lambda (_%clauses472035%_ _%name472036%_)
                                  (let ()
                                    (##fast-call
                                     gxc#load-predicate-summary!
                                     _%name472036%_
                                     _%clauses472035%_))))
                               (_%$%K471822472009%_
                                (lambda (_%summary472006%_ _%name472007%_)
                                  (let ()
                                    (##fast-call
                                     gxc#register-higher-order-summary!
                                     _%name472007%_
                                     _%summary472006%_))))
                               (_%$%K471815471978%_
                                (lambda (_%premises471949%_
                                         _%head471950%_
                                         _%name471951%_)
                                  (let* ((_%rules471953%_
                                          (##structure-ref
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-optimizer-info))
                                           '9
                                           gxc#optimizer-info::t
                                           '#f))
                                         (_%name471956%_ _%name471951%_)
                                         (_%head471959%_ _%head471950%_)
                                         (_%premises471962%_
                                          _%premises471949%_)
                                         (_%rules471966%_ _%rules471953%_))
                                    (##fast-call
                                     gxc#__inference-add-rule!
                                     _%rules471966%_
                                     _%name471956%_
                                     _%head471959%_
                                     _%premises471962%_))))
                               (_%$%K471808471923%_
                                (lambda (_%code471895%_ _%name471896%_)
                                  (let ((_%proc471898%_
                                         (let ()
                                           (##fast-call
                                            gxc#optimizer-lookup-type
                                            _%name471896%_))))
                                    (if (##structure-instance-of?
                                         _%proc471898%_
                                         'gxc#!lambda::t)
                                        '#!void
                                        (let ()
                                          (declare (not safe))
                                          (gxc#raise-compile-error
                                           '"SSXI inline rule requires a procedure declaration"
                                           _%path471765%_
                                           _%name471896%_)))
                                    (let* ((_%type471900%_ _%proc471898%_)
                                           (_%code471903%_ _%code471895%_)
                                           (_%type471907%_ _%type471900%_))
                                      (##fast-call
                                       gxc#__install-compiled-inline-rule!
                                       _%type471907%_
                                       _%code471903%_))))))
                           (if (pair? _%$%record471795471883%_)
                               (let ((_%$%tl471875472329%_
                                      (##cdr _%$%record471795471883%_))
                                     (_%$%hd471874472327%_
                                      (##car _%$%record471795471883%_)))
                                 (if (##eq? _%$%hd471874472327%_ 'declare-type)
                                     (if (pair? _%$%tl471875472329%_)
                                         (let ((_%$%tl471877472334%_
                                                (##cdr _%$%tl471875472329%_))
                                               (_%$%hd471876472332%_
                                                (##car _%$%tl471875472329%_)))
                                           (if (pair? _%$%tl471877472334%_)
                                               (let ((_%$%tl471879472341%_
                                                      (##cdr _%$%tl471877472334%_))
                                                     (_%$%hd471878472339%_
                                                      (##car _%$%tl471877472334%_)))
                                                 (if (pair? _%$%tl471879472341%_)
                                                     (let ((_%$%tl471881472348%_
                                                            (##cdr _%$%tl471879472341%_))
                                                           (_%$%hd471880472346%_
                                                            (##car _%$%tl471879472341%_)))
                                                       (if (null? _%$%tl471881472348%_)
                                                           (let ((_%name472337%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%hd471876472332%_)
                         (_%type472344%_ _%$%hd471878472339%_)
                         (_%arity472351%_ _%$%hd471880472346%_))
                     (let ()
                       (declare (not safe))
                       (_%$%K471873472324%_
                        _%arity472351%_
                        _%type472344%_
                        _%name472337%_)))
                   (let () (declare (not safe)) (_%$%else471806471891%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (null? _%$%tl471879472341%_)
                                                         (let ((_%name472260%_
                                                                _%$%hd471876472332%_)
                                                               (_%type472267%_
                                                                _%$%hd471878472339%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K471866472247%_
                                                              _%type472267%_
                                                              _%name472260%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else471806471891%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else471806471891%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else471806471891%_)))
                                     (if (##eq? _%$%hd471874472327%_
                                                'declare-case-dispatch)
                                         (if (pair? _%$%tl471875472329%_)
                                             (let ((_%$%tl471863472228%_
                                                    (##cdr _%$%tl471875472329%_))
                                                   (_%$%hd471862472226%_
                                                    (##car _%$%tl471875472329%_)))
                                               (if (pair? _%$%tl471863472228%_)
                                                   (let ((_%$%tl471865472235%_
                                                          (##cdr _%$%tl471863472228%_))
                                                         (_%$%hd471864472233%_
                                                          (##car _%$%tl471863472228%_)))
                                                     (if (null? _%$%tl471865472235%_)
                                                         (let ((_%name472231%_
                                                                _%$%hd471862472226%_)
                                                               (_%type472238%_
                                                                _%$%hd471864472233%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K471859472218%_
                                                              _%type472238%_
                                                              _%name472231%_)))
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%$%else471806471891%_))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else471806471891%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else471806471891%_)))
                                         (if (##eq? _%$%hd471874472327%_
                                                    'declare-class)
                                             (if (pair? _%$%tl471875472329%_)
                                                 (let ((_%$%tl471856472146%_
                                                        (##cdr _%$%tl471875472329%_))
                                                       (_%$%hd471855472144%_
                                                        (##car _%$%tl471875472329%_)))
                                                   (if (pair? _%$%tl471856472146%_)
                                                       (let ((_%$%tl471858472153%_
                                                              (##cdr _%$%tl471856472146%_))
                                                             (_%$%hd471857472151%_
                                                              (##car _%$%tl471856472146%_)))
                                                         (if (null? _%$%tl471858472153%_)
                                                             (let ((_%name472149%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%hd471855472144%_)
                           (_%type472156%_ _%$%hd471857472151%_))
                       (let ()
                         (declare (not safe))
                         (_%$%K471852472136%_ _%type472156%_ _%name472149%_)))
                     (let () (declare (not safe)) (_%$%else471806471891%_))))
               (let () (declare (not safe)) (_%$%else471806471891%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%else471806471891%_)))
                                             (if (##eq? _%$%hd471874472327%_
                                                        'declare-builtin-class)
                                                 (if (pair? _%$%tl471875472329%_)
                                                     (let ((_%$%tl471849472117%_
                                                            (##cdr _%$%tl471875472329%_))
                                                           (_%$%hd471848472115%_
                                                            (##car _%$%tl471875472329%_)))
                                                       (if (pair? _%$%tl471849472117%_)
                                                           (let ((_%$%tl471851472124%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##cdr _%$%tl471849472117%_))
                         (_%$%hd471850472122%_ (##car _%$%tl471849472117%_)))
                     (if (null? _%$%tl471851472124%_)
                         (let ((_%name472120%_ _%$%hd471848472115%_)
                               (_%type472127%_ _%$%hd471850472122%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K471845472107%_
                              _%type472127%_
                              _%name472120%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%else471806471891%_))))
                   (let () (declare (not safe)) (_%$%else471806471891%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else471806471891%_)))
                                                 (if (##eq? _%$%hd471874472327%_
                                                            'declare-method)
                                                     (if (pair? _%$%tl471875472329%_)
                                                         (let ((_%$%tl471838472074%_
                                                                (##cdr _%$%tl471875472329%_))
                                                               (_%$%hd471837472072%_
                                                                (##car _%$%tl471875472329%_)))
                                                           (if (pair? _%$%tl471838472074%_)
                                                               (let ((_%$%tl471840472081%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##cdr _%$%tl471838472074%_))
                             (_%$%hd471839472079%_
                              (##car _%$%tl471838472074%_)))
                         (if (pair? _%$%tl471840472081%_)
                             (let ((_%$%tl471842472088%_
                                    (##cdr _%$%tl471840472081%_))
                                   (_%$%hd471841472086%_
                                    (##car _%$%tl471840472081%_)))
                               (if (pair? _%$%tl471842472088%_)
                                   (let ((_%$%tl471844472095%_
                                          (##cdr _%$%tl471842472088%_))
                                         (_%$%hd471843472093%_
                                          (##car _%$%tl471842472088%_)))
                                     (if (null? _%$%tl471844472095%_)
                                         (let ((_%klass472077%_
                                                _%$%hd471837472072%_)
                                               (_%method472084%_
                                                _%$%hd471839472079%_)
                                               (_%impl472091%_
                                                _%$%hd471841472086%_)
                                               (_%rebind?472098%_
                                                _%$%hd471843472093%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%K471834472064%_
                                              _%rebind?472098%_
                                              _%impl472091%_
                                              _%method472084%_
                                              _%klass472077%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else471806471891%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else471806471891%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else471806471891%_))))
                       (let () (declare (not safe)) (_%$%else471806471891%_))))
                 (let () (declare (not safe)) (_%$%else471806471891%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (##eq? _%$%hd471874472327%_
                                                                'declare-predicate)
                                                         (if (pair? _%$%tl471875472329%_)
                                                             (let ((_%$%tl471833472048%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##cdr _%$%tl471875472329%_))
                           (_%$%hd471832472046%_ (##car _%$%tl471875472329%_)))
                       (let ((_%name472051%_ _%$%hd471832472046%_)
                             (_%clauses472053%_ _%$%tl471833472048%_))
                         (let ()
                           (declare (not safe))
                           (_%$%K471829472038%_
                            _%clauses472053%_
                            _%name472051%_))))
                     (let () (declare (not safe)) (_%$%else471806471891%_)))
                 (if (##eq? _%$%hd471874472327%_ 'declare-higher-order-summary)
                     (if (pair? _%$%tl471875472329%_)
                         (let ((_%$%tl471826472019%_
                                (##cdr _%$%tl471875472329%_))
                               (_%$%hd471825472017%_
                                (##car _%$%tl471875472329%_)))
                           (if (pair? _%$%tl471826472019%_)
                               (let ((_%$%tl471828472026%_
                                      (##cdr _%$%tl471826472019%_))
                                     (_%$%hd471827472024%_
                                      (##car _%$%tl471826472019%_)))
                                 (if (null? _%$%tl471828472026%_)
                                     (let ((_%name472022%_
                                            _%$%hd471825472017%_)
                                           (_%summary472029%_
                                            _%$%hd471827472024%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K471822472009%_
                                          _%summary472029%_
                                          _%name472022%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else471806471891%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else471806471891%_))))
                         (let ()
                           (declare (not safe))
                           (_%$%else471806471891%_)))
                     (if (##eq? _%$%hd471874472327%_ 'declare-inference-rule)
                         (if (pair? _%$%tl471875472329%_)
                             (let ((_%$%tl471819471988%_
                                    (##cdr _%$%tl471875472329%_))
                                   (_%$%hd471818471986%_
                                    (##car _%$%tl471875472329%_)))
                               (if (pair? _%$%tl471819471988%_)
                                   (let ((_%$%tl471821471995%_
                                          (##cdr _%$%tl471819471988%_))
                                         (_%$%hd471820471993%_
                                          (##car _%$%tl471819471988%_)))
                                     (let ((_%name471991%_
                                            _%$%hd471818471986%_)
                                           (_%head471998%_
                                            _%$%hd471820471993%_)
                                           (_%premises472000%_
                                            _%$%tl471821471995%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%K471815471978%_
                                          _%premises472000%_
                                          _%head471998%_
                                          _%name471991%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else471806471891%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else471806471891%_)))
                         (if (##eq? _%$%hd471874472327%_ 'declare-inline-rule!)
                             (if (pair? _%$%tl471875472329%_)
                                 (let ((_%$%tl471812471933%_
                                        (##cdr _%$%tl471875472329%_))
                                       (_%$%hd471811471931%_
                                        (##car _%$%tl471875472329%_)))
                                   (if (pair? _%$%tl471812471933%_)
                                       (let ((_%$%tl471814471940%_
                                              (##cdr _%$%tl471812471933%_))
                                             (_%$%hd471813471938%_
                                              (##car _%$%tl471812471933%_)))
                                         (if (null? _%$%tl471814471940%_)
                                             (let ((_%name471936%_
                                                    _%$%hd471811471931%_)
                                                   (_%code471943%_
                                                    _%$%hd471813471938%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%K471808471923%_
                                                  _%code471943%_
                                                  _%name471936%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else471806471891%_))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else471806471891%_))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else471806471891%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else471806471891%_))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               (let ()
                                 (declare (not safe))
                                 (_%$%else471806471891%_)))))
                       (let () (declare (not safe)) (_%loop471791%_))))))))
          '#t))))
  (define gxc#read-ssxi!
    (lambda (_%path471730%_ _%id471731%_)
      (let* ((_%path471740%_ _%path471730%_) (_%id471745%_ _%id471731%_))
        (gxc#__read-ssxi! _%path471740%_ _%id471745%_))))
  (define gxc#__write-ssxi
    (lambda (_%id471703%_ _%records471704%_ _%port471705%_)
      (let ((_%id471714%_ _%id471703%_))
        (letrec ((_%emit471726%_
                  (lambda (_%record471728%_)
                    (if (and (pair? _%record471728%_)
                             (eq? (##car _%record471728%_) 'begin))
                        (for-each _%emit471726%_ (##cdr _%record471728%_))
                        (begin
                          (write _%record471728%_ _%port471705%_)
                          (newline _%port471705%_))))))
          (let ((__tmp474783
                 (cons 'gerbil-ssxi (cons '1 (cons _%id471714%_ '())))))
            (declare (not safe))
            (_%emit471726%_ __tmp474783))
          (let () (declare (not safe)) (_%emit471726%_ _%records471704%_))))))
  (define gxc#write-ssxi
    (lambda (_%id471680%_ _%records471681%_ _%port471682%_)
      (let ((_%id471691%_ _%id471680%_))
        (gxc#__write-ssxi _%id471691%_ _%records471681%_ _%port471682%_))))
  (define gxc#check-source__%
    (lambda (_%stx471440%_
             _%generate-specializers?471441%_
             _%sources471442%_
             _%emit-method471443%_)
      (letrec* ((_%rules471445%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '9
                  gxc#optimizer-info::t
                  '#f))
                (_%calls471448%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%writes471449%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%candidates471450%_
                 (let* ((_%stx471616%_ _%stx471440%_)
                        (_%rules471619%_ _%rules471445%_)
                        (_%sources471622%_ _%sources471442%_)
                        (_%calls471625%_ _%calls471448%_)
                        (_%writes471628%_ _%writes471449%_)
                        (_%rules471632%_ _%rules471619%_)
                        (_%sources471649%_
                         (let ((_%val471641%_ _%sources471622%_))
                           (if (or (not _%val471641%_)
                                   (##structure-direct-instance-of?
                                    _%val471641%_
                                    'HashTable::t))
                               _%val471641%_
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (raise-contract-violation-error
                                    '"contract violation"
                                    'context:
                                    'gerbil/compiler/optimize
                                    'contract:
                                    '((lambda (val)
                                        (or (not val) (HashTable? val)))
                                      val)
                                    'value:
                                    _%val471641%_))
                                 '#!void))))
                        (_%calls471652%_ _%calls471625%_)
                        (_%writes471655%_ _%writes471628%_))
                   (##fast-call
                    gxc#__collect-source-bindings__%
                    _%stx471616%_
                    _%rules471632%_
                    _%sources471649%_
                    _%calls471652%_
                    _%writes471655%_))))
        (let ()
          (##fast-call gxc#apply-collect-top-level-type-info _%stx471440%_))
        (let* ((_%stx471452%_ _%stx471440%_)
               (_%emit471457%_
                (lambda (_%decl471455%_)
                  (let ((_g474751_ gxc#optimizer-declare-method!)
                        (_g474752_ (cdr _%decl471455%_)))
                    (if (list? _g474752_)
                        (##apply _g474751_ _g474752_)
                        (apply _g474751_ _g474752_)))
                  (_%emit-method471443%_ _%decl471455%_)))
               (_%emit471464%_
                (let ((_%val471461%_ _%emit471457%_)) _%val471461%_)))
          (gxc#__collect-method-declarations__%
           '#f
           _%emit471464%_
           _%stx471452%_))
        (let* ((_%predicate-facts471492%_
                (let* ((_%stx471471%_ _%stx471440%_)
                       (_%rules471474%_ _%rules471445%_)
                       (_%candidates471477%_ _%candidates471450%_)
                       (_%rules471481%_ _%rules471474%_)
                       (_%candidates471488%_ _%candidates471477%_))
                  (##fast-call
                   gxc#__infer-predicate-summaries!
                   _%stx471471%_
                   _%rules471481%_
                   _%candidates471488%_)))
               (_%arithmetic471513%_
                (let* ((_%rules471494%_ _%rules471445%_)
                       (_%predicates471497%_ _%predicate-facts471492%_)
                       (_%sources471500%_ _%sources471442%_)
                       (_%rules471504%_ _%rules471494%_))
                  (##fast-call
                   gxc#__make-arithmetic-context__%
                   _%rules471504%_
                   _%predicates471497%_
                   _%sources471500%_)))
               (_%stx471515%_
                (if _%generate-specializers?471441%_
                    (let ((__tmp474784
                           (let ()
                             (##fast-call
                              gxc#apply-generate-method-specializers
                              _%stx471440%_))))
                      (##fast-call gxc#apply-lift-top-lambdas __tmp474784))
                    _%stx471440%_)))
          (let () (##fast-call gxc#apply-collect-type-info _%stx471515%_))
          (let ((__tmp474786
                 (lambda ()
                   (letrec* ((_%guarded471519%_
                              (let ()
                                (##fast-call
                                 gxc#check-component-operations
                                 _%stx471515%_
                                 _%sources471442%_))))
                     (let ()
                       (##fast-call
                        gxc#refine-types!
                        _%guarded471519%_
                        _%calls471448%_
                        _%writes471449%_))
                     (let* ((_%pass471567%_
                             (let* ((_%calls471526%_ _%calls471448%_)
                                    (_%writes471529%_ _%writes471449%_)
                                    (_%changed?471532%_ '#f)
                                    (_%widen?471535%_ '#f)
                                    (_%calls471547%_ _%calls471526%_)
                                    (_%writes471563%_ _%writes471529%_))
                               (##fast-call
                                gxc#__make-::refine-type-info__%
                                '#f
                                _%changed?471532%_
                                _%widen?471535%_
                                _%calls471547%_
                                _%writes471563%_)))
                            (_%projections471570%_
                             (let ()
                               (declare (not safe))
                               (make-hash-table-eq)))
                            (_%checked471613%_
                             (let* ((_%stx471572%_ _%guarded471519%_)
                                    (_%rules471575%_ _%rules471445%_)
                                    (_%rewrite?471578%_
                                     _%generate-specializers?471441%_)
                                    (_%call-atoms471581%_
                                     _%predicate-facts471492%_)
                                    (_%refinement471584%_ _%pass471567%_)
                                    (_%projections471587%_
                                     _%projections471570%_)
                                    (_%arithmetic471590%_
                                     (let ()
                                       (##fast-call
                                        gxc#arithmetic-proof-lowerer
                                        _%arithmetic471513%_)))
                                    (_%rules471594%_ _%rules471575%_)
                                    (_%call-atoms471609%_
                                     (let ((_%val471606%_
                                            _%call-atoms471581%_))
                                       _%val471606%_)))
                               (##fast-call
                                gxc#__infer-source-checks
                                _%stx471572%_
                                _%rules471594%_
                                _%rewrite?471578%_
                                _%call-atoms471609%_
                                _%refinement471584%_
                                _%projections471587%_
                                _%arithmetic471590%_))))
                       (if (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%pass471567%_
                              'changed?))
                           (let ()
                             (##fast-call
                              gxc#refine-types!
                              _%checked471613%_
                              _%calls471448%_
                              _%writes471449%_))
                           '#!void)
                       (let ()
                         (##fast-call
                          gxc#apply-check-return-type__%
                          _%guarded471519%_
                          _%projections471570%_
                          _%sources471442%_))
                       (if _%generate-specializers?471441%_
                           (let ()
                             (##fast-call
                              gxc#optimize-arithmetic__%
                              _%checked471613%_
                              _%rules471445%_
                              _%predicate-facts471492%_
                              _%arithmetic471513%_))
                           _%guarded471519%_)))))
                (__tmp474785
                 (let ()
                   (##fast-call
                    gxc#arithmetic-result-refiner
                    _%arithmetic471513%_))))
            (##fast-call
             call-with-parameters__1
             __tmp474786
             gxc#current-primitive-result-refiner
             __tmp474785))))))
  (define gxc#check-source__0
    (lambda (_%stx471662%_ _%generate-specializers?471663%_)
      (let* ((_%sources471665%_
              (let () (declare (not safe)) (make-hash-table-eq)))
             (_%emit-method471667%_ void))
        (gxc#check-source__%
         _%stx471662%_
         _%generate-specializers?471663%_
         _%sources471665%_
         _%emit-method471667%_))))
  (define gxc#check-source__1
    (lambda (_%stx471669%_ _%generate-specializers?471670%_ _%sources471671%_)
      (let ((_%emit-method471673%_ void))
        (gxc#check-source__%
         _%stx471669%_
         _%generate-specializers?471670%_
         _%sources471671%_
         _%emit-method471673%_))))
  (define gxc#check-source
    (lambda (_g474787_
             _g474788_
             #!optional
             (_g474789_ '#!missing-argument)
             (_g474790_ '#!missing-argument))
      (cond ((##eq? _g474789_ '#!missing-argument)
             (gxc#check-source__0 _g474787_ _g474788_))
            ((##eq? _g474790_ '#!missing-argument)
             (gxc#check-source__1 _g474787_ _g474788_ _g474789_))
            (else
             (gxc#check-source__% _g474787_ _g474788_ _g474789_ _g474790_)))))
  (define gxc#optimize-checked-source__%
    (lambda (_%stx471426%_ _%sources471427%_)
      (let ()
        (##fast-call gxc#apply-collect-top-level-declarations _%stx471426%_))
      (let ((__tmp474791
             (let ()
               (##fast-call gxc#apply-optimize-annotated _%stx471426%_))))
        (##fast-call
         gxc#apply-optimize-call__%
         __tmp474791
         _%sources471427%_))))
  (define gxc#optimize-checked-source__0
    (lambda (_%stx471432%_)
      (let ((_%sources471434%_ '#f))
        (gxc#optimize-checked-source__% _%stx471432%_ _%sources471434%_))))
  (define gxc#optimize-checked-source
    (lambda (_g474792_ #!optional (_g474793_ '#!missing-argument))
      (cond ((##eq? _g474793_ '#!missing-argument)
             (gxc#optimize-checked-source__0 _g474792_))
            (else (gxc#optimize-checked-source__% _g474792_ _g474793_)))))
  (define gxc#optimize-source
    (lambda (_%stx471421%_)
      (let ((_%sources471423%_
             (let () (declare (not safe)) (make-hash-table-eq))))
        (gxc#optimize-checked-source__%
         (gxc#check-source__1 _%stx471421%_ '#t _%sources471423%_)
         _%sources471423%_))))
  (define gxc#::generate-ssxi::t
    (let ((__tmp474795 (list gxc#::generate-runtime-empty::t))
          (__tmp474794 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-ssxi::t
       '::generate-ssxi
       __tmp474795
       '()
       __tmp474794
       '#f)))
  (define gxc#::generate-ssxi?
    (let () (##fast-call __make-class-predicate gxc#::generate-ssxi::t)))
  (define gxc#make-::generate-ssxi
    (lambda _%$args471418%_
      (##apply make-instance gxc#::generate-ssxi::t _%$args471418%_)))
  (define gxc#::generate-ssxi-bind-methods!
    (let ((__tmp474796
           (lambda ()
             (force gxc#::generate-runtime-empty-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin
                gxc#generate-runtime-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin-syntax
                gxc#generate-ssxi-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#begin-annotation
                gxc#generate-ssxi-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#module
                gxc#generate-ssxi-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-ssxi::t
                '%#define-values
                gxc#generate-ssxi-define-values%))
             (let () (##fast-call __seal-class! gxc#::generate-ssxi::t)))))
      (##fast-call make-atomic-promise __tmp474796)))
  (define gxc#apply-generate-ssxi
    (lambda (_%stx471408%_)
      (force gxc#::generate-ssxi-bind-methods!)
      (let* ((_%self471411%_
              (let ((__obj474754 (##structure gxc#::generate-ssxi::t)))
                __obj474754))
             (__tmp474797
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self471411%_
                   _%stx471408%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp474797
         gxc#current-compile-method
         _%self471411%_))))
  (define gxc#generate-ssxi-begin-syntax%
    (lambda (_%self471368%_ _%stx471369%_)
      (let* ((_%$%g471371471381%_
              (lambda (_%$%g471372471378%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g471372471378%_))))
             (_%$%g471370471405%_
              (lambda (_%$%g471372471384%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g471372471384%_))
                    (let ((_%$%e471374471386%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g471372471384%_))))
                      (let ((_%$%hd471375471389%_ (##car _%$%e471374471386%_))
                            (_%$%tl471376471391%_ (##cdr _%$%e471374471386%_)))
                        (let ((__tmp474799
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#generate-runtime-begin%
                                    _%self471368%_
                                    _%stx471369%_))))
                              (__tmp474798
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp474799
                           gx#current-expander-phi
                           __tmp474798))))
                    (let ()
                      (declare (not safe))
                      (_%$%g471371471381%_ _%$%g471372471384%_))))))
        (declare (not safe))
        (_%$%g471370471405%_ _%stx471369%_))))
  (define gxc#generate-ssxi-module%
    (lambda (_%self471307%_ _%stx471308%_)
      (let* ((_%$%g471310471324%_
              (lambda (_%$%g471311471321%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g471311471321%_))))
             (_%$%g471309471365%_
              (lambda (_%$%g471311471327%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g471311471327%_))
                    (let ((_%$%e471314471329%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g471311471327%_))))
                      (let ((_%$%hd471315471332%_ (##car _%$%e471314471329%_))
                            (_%$%tl471316471334%_ (##cdr _%$%e471314471329%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl471316471334%_))
                            (let ((_%$%e471317471337%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl471316471334%_))))
                              (let ((_%$%hd471318471340%_
                                     (##car _%$%e471317471337%_))
                                    (_%$%tl471319471342%_
                                     (##cdr _%$%e471317471337%_)))
                                (let* ((_%ctx471359%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd471318471340%_)))
                                       (_%code471361%_
                                        (##structure-ref
                                         _%ctx471359%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp474800
                                        (lambda ()
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self471307%_
                                             _%code471361%_)))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp474800
                                   gx#current-expander-context
                                   _%ctx471359%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g471310471324%_ _%$%g471311471327%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g471310471324%_ _%$%g471311471327%_))))))
        (declare (not safe))
        (_%$%g471309471365%_ _%stx471308%_))))
  (define gxc#fixed-entry-arity
    (lambda (_%id471132%_ _%rhs471133%_)
      (if (fxzero? (let () (declare (not safe)) (gx#current-expander-phi)))
          (if (let () (##fast-call gxc#mutable-binding? _%id471132%_))
              '#f
              (let _%recur471135%_ ((_%expr471137%_ _%rhs471133%_))
                (let* ((_%__stx474475474476%_ _%expr471137%_)
                       (_%$%g471141471176%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx474475474476%_)))))
                  (let ((_%__kont474477474478%_
                         (lambda (_%$%g471143471291%_)
                           (let ()
                             (declare (not safe))
                             (_%recur471135%_ _%$%g471143471291%_))))
                        (_%__kont474479474480%_
                         (lambda (_%$%g471153471234%_)
                           (length (let ((__tmp474801
                                          (lambda (_%$%g471254471257%_
                                                   _%$%g471255471259%_)
                                            (cons _%$%g471254471257%_
                                                  _%$%g471255471259%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp474801
                                      '()
                                      _%$%g471153471234%_)))))
                        (_%__kont474483474484%_ (lambda () '#f)))
                    (let* ((_%__match474532474533%_
                            (lambda (_%$%e471154471188%_
                                     _%$%hd471155471191%_
                                     _%$%tl471156471193%_
                                     _%$%e471157471196%_
                                     _%$%hd471158471199%_
                                     _%$%tl471159471201%_
                                     _%__splice474481474482%_
                                     _%$%target471160471204%_
                                     _%$%tl471162471206%_)
                              (letrec ((_%$%loop471163471209%_
                                        (lambda (_%$%hd471161471212%_
                                                 _%$%arg471167471214%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd471161471212%_))
                                              (let ((_%$%e471164471216%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd471161471212%_))))
                                                (let ((_%$%lp-tl471166471221%_
                                                       (##cdr _%$%e471164471216%_))
                                                      (_%$%lp-hd471165471219%_
                                                       (##car _%$%e471164471216%_)))
                                                  (let ((__tmp474802
                                                         (cons _%$%lp-hd471165471219%_
                                                               _%$%arg471167471214%_)))
                                                    (declare (not safe))
                                                    (_%$%loop471163471209%_
                                                     _%$%lp-tl471166471221%_
                                                     __tmp474802))))
                                              (let ((_%$%arg471168471224%_
                                                     (reverse _%$%arg471167471214%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl471159471201%_))
                                                    (let ((_%$%e471169471226%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl471159471201%_))))
                                                      (let ((_%$%tl471171471231%_
                                                             (##cdr _%$%e471169471226%_))
                                                            (_%$%hd471170471229%_
                                                             (##car _%$%e471169471226%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl471171471231%_))
                                                            (_%__kont474479474480%_
                                                             _%$%arg471168471224%_)
                                                            (_%__kont474483474484%_))))
                                                    (_%__kont474483474484%_)))))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop471163471209%_
                                   _%$%target471160471204%_
                                   '())))))
                           (_%__match474516474517%_
                            (lambda (_%$%e471154471188%_
                                     _%$%hd471155471191%_
                                     _%$%tl471156471193%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd471155471191%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl471156471193%_))
                                      (let ((_%$%e471157471196%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl471156471193%_))))
                                        (let ((_%$%tl471159471201%_
                                               (##cdr _%$%e471157471196%_))
                                              (_%$%hd471158471199%_
                                               (##car _%$%e471157471196%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd471158471199%_))
                                              (let ((_%__splice474481474482%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd471158471199%_
                                                        '0))))
                                                (let ((_%$%tl471162471206%_
                                                       (##vector-ref
                                                        _%__splice474481474482%_
                                                        '1))
                                                      (_%$%target471160471204%_
                                                       (##vector-ref
                                                        _%__splice474481474482%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl471162471206%_))
                                                      (_%__match474532474533%_
                                                       _%$%e471154471188%_
                                                       _%$%hd471155471191%_
                                                       _%$%tl471156471193%_
                                                       _%$%e471157471196%_
                                                       _%$%hd471158471199%_
                                                       _%$%tl471159471201%_
                                                       _%__splice474481474482%_
                                                       _%$%target471160471204%_
                                                       _%$%tl471162471206%_)
                                                      (_%__kont474483474484%_))))
                                              (_%__kont474483474484%_))))
                                      (_%__kont474483474484%_))
                                  (_%__kont474483474484%_)))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx474475474476%_))
                          (let ((_%$%e471144471267%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx474475474476%_))))
                            (let ((_%$%tl471146471272%_
                                   (##cdr _%$%e471144471267%_))
                                  (_%$%hd471145471270%_
                                   (##car _%$%e471144471267%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd471145471270%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd471145471270%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl471146471272%_))
                                          (let ((_%$%e471147471275%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl471146471272%_))))
                                            (let ((_%$%tl471149471280%_
                                                   (##cdr _%$%e471147471275%_))
                                                  (_%$%hd471148471278%_
                                                   (##car _%$%e471147471275%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl471149471280%_))
                                                  (let ((_%$%e471150471283%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl471149471280%_))))
                                                    (let ((_%$%tl471152471288%_
                                                           (##cdr _%$%e471150471283%_))
                                                          (_%$%hd471151471286%_
                                                           (##car _%$%e471150471283%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl471152471288%_))
                                                          (_%__kont474477474478%_
                                                           _%$%hd471151471286%_)
                                                          (_%__kont474483474484%_))))
                                                  (_%__kont474483474484%_))))
                                          (_%__kont474483474484%_))
                                      (_%__match474516474517%_
                                       _%$%e471144471267%_
                                       _%$%hd471145471270%_
                                       _%$%tl471146471272%_))
                                  (_%__kont474483474484%_))))
                          (_%__kont474483474484%_)))))))
          '#f)))
  (define gxc#generate-ssxi-define-values%
    (lambda (_%self470800%_ _%stx470801%_)
      (letrec* ((_%generate-type470803%_
                 (lambda (_%sym471076%_)
                   (let ((_%$e471078%_
                          (let ()
                            (##fast-call
                             gxc#optimizer-lookup-class
                             _%sym471076%_))))
                     (if _%$e471078%_
                         (let ((_%klass471081%_ _%$e471078%_))
                           (let ()
                             (declare (not safe))
                             (gxc#verbose
                              '"generate class decl"
                              _%sym471076%_))
                           (cons 'declare-class
                                 (cons _%sym471076%_
                                       (cons (let ((__method474758
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%klass471081%_
                                                       'typedecl))))
                                               (if __method474758
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method474758
                                                      _%klass471081%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%klass471081%_
                                                              'typedecl))
                                                     '#!void)))
                                             '()))))
                         (let ((_%$e471083%_
                                (let ()
                                  (##fast-call
                                   gxc#optimizer-lookup-type
                                   _%sym471076%_))))
                           (if _%$e471083%_
                               (let ((_%type471086%_ _%$e471083%_))
                                 (let ()
                                   (declare (not safe))
                                   (gxc#verbose
                                    '"generate typedecl "
                                    _%sym471076%_
                                    '" "
                                    _%type471086%_))
                                 (if (##structure-instance-of?
                                      _%type471086%_
                                      'gxc#!class::t)
                                     (cons 'declare-type
                                           (cons _%sym471076%_
                                                 (cons (cons '@type
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call
                              gxc#optimizer-lookup-class-name
                              _%type471086%_))
                           '()))
               '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (and (##structure-instance-of?
                                               _%type471086%_
                                               'gxc#!kw-lambda::t)
                                              (let ((__tmp474803
                                                     (##unchecked-structure-ref
                                                      _%type471086%_
                                                      '4
                                                      '#f
                                                      '#f)))
                                                (##fast-call
                                                 gxc#gensym-reference?
                                                 __tmp474803)))
                                         '(begin)
                                         (let ((_%$e471125%_
                                                (if (##structure-instance-of?
                                                     _%type471086%_
                                                     'gxc#!forall::t)
                                                    (let* ((_%h471099%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#optimizer-case-dispatch)))
                                                           (_%key471102%_
                                                            _%sym471076%_)
                                                           (_%key471123%_
                                                            (let ((_%owner471115%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h471099%_)
                          (_%candidate471117%_ _%key471102%_))
                      _%candidate471117%_)))
              (##fast-call __hash-get _%h471099%_ _%key471123%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#f)))
                                           (if _%$e471125%_
                                               (let ((_%dispatch471128%_
                                                      _%$e471125%_))
                                                 (cons 'begin
                                                       (cons (cons 'declare-type
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym471076%_
                                 (cons (let ((__method474756
                                              (let ()
                                                (##fast-call
                                                 method-ref
                                                 _%type471086%_
                                                 'typedecl))))
                                         (if __method474756
                                             (let ()
                                               (declare (not safe))
                                               (__method474756 _%type471086%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (error '"Missing method"
                                                        _%type471086%_
                                                        'typedecl))
                                               '#!void)))
                                       '())))
                     (cons (cons 'declare-case-dispatch
                                 (cons _%sym471076%_
                                       (cons (let ((__method474757
                                                    (let ()
                                                      (##fast-call
                                                       method-ref
                                                       _%dispatch471128%_
                                                       'typedecl))))
                                               (if __method474757
                                                   (let ()
                                                     (declare (not safe))
                                                     (__method474757
                                                      _%dispatch471128%_))
                                                   (begin
                                                     (let ()
                                                       (declare (not safe))
                                                       (error '"Missing method"
                                                              _%dispatch471128%_
                                                              'typedecl))
                                                     '#!void)))
                                             '())))
                           '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (cons 'declare-type
                                                     (cons _%sym471076%_
                                                           (cons (let ((__method474755
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%type471086%_
                                   'typedecl))))
                           (if __method474755
                               (let ()
                                 (declare (not safe))
                                 (__method474755 _%type471086%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%type471086%_
                                          'typedecl))
                                 '#!void)))
                         '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                               '(begin)))))))
                (_%generate-e__474028474029%_
                 (lambda (_%id470983%_ _%rhs470984%_)
                   (let* ((_%sym470986%_
                           (if (let ()
                                 (##fast-call gx#identifier? _%id470983%_))
                               (let ()
                                 (##fast-call
                                  gxc#identifier-symbol
                                  _%id470983%_))
                               '#f))
                          (_%type470988%_
                           (let ()
                             (declare (not safe))
                             (_%generate-type470803%_ _%sym470986%_)))
                          (_%type471046%_
                           (let ((_%$e470990%_
                                  (if _%rhs470984%_
                                      (if (eq? (##car _%type470988%_)
                                               'declare-type)
                                          (gxc#fixed-entry-arity
                                           _%id470983%_
                                           _%rhs470984%_)
                                          '#f)
                                      '#f)))
                             (if _%$e470990%_
                                 (let ((_%arity470993%_ _%$e470990%_))
                                   (let* ((_%h471005%_
                                           (##structure-ref
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-compile-optimizer-info))
                                            '8
                                            gxc#optimizer-info::t
                                            '#f))
                                          (_%key471008%_ _%sym470986%_)
                                          (_%value471011%_ _%arity470993%_)
                                          (_%key471033%_
                                           (let ((_%owner471025%_ _%h471005%_)
                                                 (_%candidate471027%_
                                                  _%key471008%_))
                                             _%candidate471027%_))
                                          (_%value471043%_
                                           (let ((_%owner471035%_ _%h471005%_)
                                                 (_%candidate471037%_
                                                  _%value471011%_))
                                             _%candidate471037%_)))
                                     (##fast-call
                                      __hash-put!
                                      _%h471005%_
                                      _%key471033%_
                                      _%value471043%_))
                                   (append _%type470988%_
                                           (cons _%arity470993%_ '())))
                                 _%type470988%_)))
                          (_%proofs471063%_
                           (let* ((_%rules471048%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '9
                                    gxc#optimizer-info::t
                                    '#f))
                                  (_%name471051%_ _%sym470986%_)
                                  (_%rules471055%_ _%rules471048%_))
                             (##fast-call
                              gxc#__binding-proof-declarations
                              _%rules471055%_
                              _%name471051%_))))
                     (if (null? _%proofs471063%_)
                         _%type471046%_
                         (cons 'begin
                               (cons _%type471046%_ _%proofs471063%_))))))
                (_%generate-e__0__474030474031%_
                 (lambda (_%id471069%_)
                   (let ((_%rhs471071%_ '#f))
                     (declare (not safe))
                     (_%generate-e__474028474029%_
                      _%id471069%_
                      _%rhs471071%_))))
                (_%generate-e470804%_
                 (lambda (_g474804_ #!optional (_g474805_ '#!missing-argument))
                   (cond ((##eq? _g474805_ '#!missing-argument)
                          ((lambda (_%id471069%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__0__474030474031%_ _%id471069%_)))
                           _g474804_))
                         (else
                          ((lambda (_%id471073%_ _%rhs471074%_)
                             (let ()
                               (declare (not safe))
                               (_%generate-e__474028474029%_
                                _%id471073%_
                                _%rhs471074%_)))
                           _g474804_
                           _g474805_))))))
        (let* ((_%__stx474535474536%_ _%stx470801%_)
               (_%$%g470809470848%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx474535474536%_)))))
          (let ((_%__kont474537474538%_
                 (lambda (_%$%g470811470962%_ _%$%g470812470963%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-e__474028474029%_
                      _%$%g470812470963%_
                      _%$%g470811470962%_))))
                (_%__kont474539474540%_
                 (lambda (_%$%g470825470899%_)
                   (let ((_%types470923%_
                          (map _%generate-e470804%_
                               (let ((__tmp474806
                                      (lambda (_%$%g470915470918%_
                                               _%$%g470916470920%_)
                                        (cons _%$%g470915470918%_
                                              _%$%g470916470920%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp474806
                                  '()
                                  _%$%g470825470899%_)))))
                     (cons 'begin _%types470923%_)))))
            (let* ((_%__match474590474591%_
                    (lambda (_%$%e470826470853%_
                             _%$%hd470827470856%_
                             _%$%tl470828470858%_
                             _%$%e470829470861%_
                             _%$%hd470830470864%_
                             _%$%tl470831470866%_
                             _%__splice474541474542%_
                             _%$%target470832470869%_
                             _%$%tl470834470871%_)
                      (letrec ((_%$%loop470835470874%_
                                (lambda (_%$%hd470833470877%_
                                         _%$%id470839470879%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%hd470833470877%_))
                                      (let ((_%$%e470836470881%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%hd470833470877%_))))
                                        (let ((_%$%lp-tl470838470886%_
                                               (##cdr _%$%e470836470881%_))
                                              (_%$%lp-hd470837470884%_
                                               (##car _%$%e470836470881%_)))
                                          (let ((__tmp474807
                                                 (cons _%$%lp-hd470837470884%_
                                                       _%$%id470839470879%_)))
                                            (declare (not safe))
                                            (_%$%loop470835470874%_
                                             _%$%lp-tl470838470886%_
                                             __tmp474807))))
                                      (let ((_%$%id470840470889%_
                                             (reverse _%$%id470839470879%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl470831470866%_))
                                            (let ((_%$%e470841470891%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl470831470866%_))))
                                              (let ((_%$%tl470843470896%_
                                                     (##cdr _%$%e470841470891%_))
                                                    (_%$%hd470842470894%_
                                                     (##car _%$%e470841470891%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl470843470896%_))
                                                    (_%__kont474539474540%_
                                                     _%$%id470840470889%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g470809470848%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g470809470848%_))))))))
                        (let ()
                          (declare (not safe))
                          (_%$%loop470835470874%_
                           _%$%target470832470869%_
                           '())))))
                   (_%__match474582474583%_
                    (lambda (_%$%e470826470853%_
                             _%$%hd470827470856%_
                             _%$%tl470828470858%_
                             _%$%e470829470861%_
                             _%$%hd470830470864%_
                             _%$%tl470831470866%_)
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%hd470830470864%_))
                          (let ((_%__splice474541474542%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%hd470830470864%_
                                    '0))))
                            (let ((_%$%tl470834470871%_
                                   (##vector-ref _%__splice474541474542%_ '1))
                                  (_%$%target470832470869%_
                                   (##vector-ref _%__splice474541474542%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl470834470871%_))
                                  (_%__match474590474591%_
                                   _%$%e470826470853%_
                                   _%$%hd470827470856%_
                                   _%$%tl470828470858%_
                                   _%$%e470829470861%_
                                   _%$%hd470830470864%_
                                   _%$%tl470831470866%_
                                   _%__splice474541474542%_
                                   _%$%target470832470869%_
                                   _%$%tl470834470871%_)
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g470809470848%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g470809470848%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx474535474536%_))
                  (let ((_%$%e470813470930%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx474535474536%_))))
                    (let ((_%$%tl470815470935%_ (##cdr _%$%e470813470930%_))
                          (_%$%hd470814470933%_ (##car _%$%e470813470930%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl470815470935%_))
                          (let ((_%$%e470816470938%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl470815470935%_))))
                            (let ((_%$%tl470818470943%_
                                   (##cdr _%$%e470816470938%_))
                                  (_%$%hd470817470941%_
                                   (##car _%$%e470816470938%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd470817470941%_))
                                  (let ((_%$%e470819470946%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd470817470941%_))))
                                    (let ((_%$%tl470821470951%_
                                           (##cdr _%$%e470819470946%_))
                                          (_%$%hd470820470949%_
                                           (##car _%$%e470819470946%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl470821470951%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl470818470943%_))
                                              (let ((_%$%e470822470954%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl470818470943%_))))
                                                (let ((_%$%tl470824470959%_
                                                       (##cdr _%$%e470822470954%_))
                                                      (_%$%hd470823470957%_
                                                       (##car _%$%e470822470954%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl470824470959%_))
                                                      (_%__kont474537474538%_
                                                       _%$%hd470823470957%_
                                                       _%$%hd470820470949%_)
                                                      (_%__match474582474583%_
                                                       _%$%e470813470930%_
                                                       _%$%hd470814470933%_
                                                       _%$%tl470815470935%_
                                                       _%$%e470816470938%_
                                                       _%$%hd470817470941%_
                                                       _%$%tl470818470943%_))))
                                              (_%__match474582474583%_
                                               _%$%e470813470930%_
                                               _%$%hd470814470933%_
                                               _%$%tl470815470935%_
                                               _%$%e470816470938%_
                                               _%$%hd470817470941%_
                                               _%$%tl470818470943%_))
                                          (_%__match474582474583%_
                                           _%$%e470813470930%_
                                           _%$%hd470814470933%_
                                           _%$%tl470815470935%_
                                           _%$%e470816470938%_
                                           _%$%hd470817470941%_
                                           _%$%tl470818470943%_))))
                                  (_%__match474582474583%_
                                   _%$%e470813470930%_
                                   _%$%hd470814470933%_
                                   _%$%tl470815470935%_
                                   _%$%e470816470938%_
                                   _%$%hd470817470941%_
                                   _%$%tl470818470943%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%g470809470848%_)))))
                  (let () (declare (not safe)) (_%$%g470809470848%_)))))))))
  (define gxc#::method-declarations::t
    (let ((__tmp474809 (list gxc#::void::t))
          (__tmp474808 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::method-declarations::t
       '::method-declarations
       __tmp474809
       '(emit)
       __tmp474808
       '#f)))
  (define gxc#::method-declarations?
    (let () (##fast-call __make-class-predicate gxc#::method-declarations::t)))
  (define gxc#::method-declarations-emit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::method-declarations::t
       'emit)))
  (define gxc#::method-declarations-unchecked-emit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::method-declarations::t
       'emit)))
  (define gxc#&::method-declarations-emit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::method-declarations::t
       'emit)))
  (define gxc#&::method-declarations-unchecked-emit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::method-declarations::t
       'emit)))
  (define gxc#__make-::method-declarations__%
    (lambda (_%@@keywords470761%_ _%$%emit470758470762%_)
      (let* ((_%emit470765%_
              (if (eq? _%$%emit470758470762%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit470758470762%_))
             (_%emit470775%_ _%emit470765%_))
        (##structure gxc#::method-declarations::t _%emit470775%_))))
  (define gxc#__make-::method-declarations__@
    (letrec ((_g474811_
              (lambda (_g474812_
                       #!optional
                       (_g474814_ '#!missing-argument)
                       #!rest
                       _g474813_)
                (if (##vector? _g474812_)
                    (let _g474815_ ((_g474817_ _g474814_) (_g474818_ #f))
                      (cond ((##not (##pair? _g474817_))
                             (##apply gxc#__make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g474814_))
                            ((##keyword? (##car _g474817_))
                             (let _g474816_ ((_g474817_ _g474817_)
                                             (_g474810_ absent-value))
                               (if (##pair? _g474817_)
                                   (let ((_g474819_ (##car _g474817_))
                                         (_g474820_ (##cdr _g474817_)))
                                     (cond ((##not (##pair? _g474820_))
                                            (##apply keyword-dispatch
                                                     _g474812_
                                                     _g474811_
                                                     _g474814_))
                                           ((and (##eq? _g474819_ 'emit:)
                                                 (##eq? _g474810_
                                                        absent-value))
                                            (_g474816_
                                             (##cdr _g474820_)
                                             (##car _g474820_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g474812_
                                                     _g474811_
                                                     _g474814_))))
                                   (if _g474818_
                                       (begin
                                         (##set-cdr! _g474818_ '())
                                         (##apply gxc#__make-::method-declarations__%
                                                  #f
                                                  _g474810_
                                                  _g474814_))
                                       (gxc#__make-::method-declarations__%
                                        #f
                                        _g474810_)))))
                            ((or (##eq? (##car _g474817_) '#!key)
                                 (##eq? (##car _g474817_) '#!rest))
                             (##apply keyword-dispatch
                                      _g474812_
                                      _g474811_
                                      _g474814_))
                            (else (_g474815_ (##cdr _g474817_) _g474817_))))
                    (##apply gxc#__make-::method-declarations__%
                             _g474812_
                             (symbolic-table-ref _g474812_ 'emit: absent-value)
                             (if (##eq? _g474814_ '#!missing-argument)
                                 _g474813_
                                 (##cons _g474814_ _g474813_)))))))
      _g474811_))
  (define gxc#__make-::method-declarations
    (lambda _%$%args470759470797%_
      (gxc#__make-::method-declarations__@ '#(emit:) _%$%args470759470797%_)))
  (define gxc#make-::method-declarations__%
    (lambda (_%@@keywords470715%_ _%$%emit470712470716%_)
      (let* ((_%emit470719%_
              (if (eq? _%$%emit470712470716%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit470712470716%_))
             (_%emit470732%_
              (let ((_%val470729%_ _%emit470719%_))
                (if (procedure? _%val470729%_)
                    _%val470729%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val470729%_))
                      '#!void)))))
        (gxc#__make-::method-declarations__% '#f _%emit470732%_))))
  (define gxc#make-::method-declarations__@
    (letrec ((_g474822_
              (lambda (_g474823_
                       #!optional
                       (_g474825_ '#!missing-argument)
                       #!rest
                       _g474824_)
                (if (##vector? _g474823_)
                    (let _g474826_ ((_g474828_ _g474825_) (_g474829_ #f))
                      (cond ((##not (##pair? _g474828_))
                             (##apply gxc#make-::method-declarations__%
                                      #f
                                      absent-value
                                      _g474825_))
                            ((##keyword? (##car _g474828_))
                             (let _g474827_ ((_g474828_ _g474828_)
                                             (_g474821_ absent-value))
                               (if (##pair? _g474828_)
                                   (let ((_g474830_ (##car _g474828_))
                                         (_g474831_ (##cdr _g474828_)))
                                     (cond ((##not (##pair? _g474831_))
                                            (##apply keyword-dispatch
                                                     _g474823_
                                                     _g474822_
                                                     _g474825_))
                                           ((and (##eq? _g474830_ 'emit:)
                                                 (##eq? _g474821_
                                                        absent-value))
                                            (_g474827_
                                             (##cdr _g474831_)
                                             (##car _g474831_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g474823_
                                                     _g474822_
                                                     _g474825_))))
                                   (if _g474829_
                                       (begin
                                         (##set-cdr! _g474829_ '())
                                         (##apply gxc#make-::method-declarations__%
                                                  #f
                                                  _g474821_
                                                  _g474825_))
                                       (gxc#make-::method-declarations__%
                                        #f
                                        _g474821_)))))
                            ((or (##eq? (##car _g474828_) '#!key)
                                 (##eq? (##car _g474828_) '#!rest))
                             (##apply keyword-dispatch
                                      _g474823_
                                      _g474822_
                                      _g474825_))
                            (else (_g474826_ (##cdr _g474828_) _g474828_))))
                    (##apply gxc#make-::method-declarations__%
                             _g474823_
                             (symbolic-table-ref _g474823_ 'emit: absent-value)
                             (if (##eq? _g474825_ '#!missing-argument)
                                 _g474824_
                                 (##cons _g474825_ _g474824_)))))))
      _g474822_))
  (define gxc#make-::method-declarations
    (lambda _%$%args470713470754%_
      (gxc#make-::method-declarations__@ '#(emit:) _%$%args470713470754%_)))
  (define gxc#__::method-declarations-emit-set!
    (lambda (_%$obj470686%_ _%emit470687%_)
      (let* ((_%$obj470696%_ _%$obj470686%_) (_%emit470701%_ _%emit470687%_))
        (##unchecked-structure-set!
         _%$obj470696%_
         _%emit470701%_
         '1
         '#f
         '#f))))
  (define gxc#::method-declarations-emit-set!
    (lambda (_%$obj470653%_ _%emit470655%_)
      (let* ((_%$obj470668%_
              (let ((_%val470665%_ _%$obj470653%_))
                (if (##structure-direct-instance-of?
                     _%val470665%_
                     'gxc#::method-declarations::t)
                    _%val470665%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize
                         'contract:
                         '(::method-declarations? val)
                         'value:
                         _%val470665%_))
                      '#!void))))
             (_%emit470676%_
              (let ((_%val470673%_ _%emit470655%_))
                (if (procedure? _%val470673%_)
                    _%val470673%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val470673%_))
                      '#!void)))))
        (gxc#__::method-declarations-emit-set!
         _%$obj470668%_
         _%emit470676%_))))
  (define gxc#::method-declarations-bind-methods!
    (let ((__tmp474832
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin-syntax
                gxc#apply-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::method-declarations::t
                '%#call
                gxc#collect-method-declaration%))
             (let ()
               (##fast-call __seal-class! gxc#::method-declarations::t)))))
      (##fast-call make-atomic-promise __tmp474832)))
  (define gxc#__collect-method-declarations__%
    (lambda (_%@@keywords470594%_ _%$%emit470591470595%_ _%stx470596%_)
      (let* ((_%emit470598%_
              (if (eq? _%$%emit470591470595%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit470591470595%_))
             (_%emit470608%_ _%emit470598%_))
        (force gxc#::method-declarations-bind-methods!)
        (let* ((_%self470634%_
                (let* ((_%emit470620%_ _%emit470608%_)
                       (_%emit470627%_
                        (let ((_%val470624%_ _%emit470620%_)) _%val470624%_)))
                  (gxc#__make-::method-declarations__% '#f _%emit470627%_)))
               (__tmp474833
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self470634%_
                     _%stx470596%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp474833
           gxc#current-compile-method
           _%self470634%_)))))
  (define gxc#__collect-method-declarations__@
    (letrec ((_g474835_
              (lambda (_g474836_
                       #!optional
                       (_g474838_ '#!missing-argument)
                       #!rest
                       _g474837_)
                (if (##vector? _g474836_)
                    (let _g474839_ ((_g474841_ _g474838_) (_g474842_ #f))
                      (cond ((##not (##pair? _g474841_))
                             (##apply gxc#__collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g474838_))
                            ((##keyword? (##car _g474841_))
                             (let _g474840_ ((_g474841_ _g474841_)
                                             (_g474834_ absent-value))
                               (if (##pair? _g474841_)
                                   (let ((_g474843_ (##car _g474841_))
                                         (_g474844_ (##cdr _g474841_)))
                                     (cond ((##not (##pair? _g474844_))
                                            (##apply keyword-dispatch
                                                     _g474836_
                                                     _g474835_
                                                     _g474838_))
                                           ((and (##eq? _g474843_ 'emit:)
                                                 (##eq? _g474834_
                                                        absent-value))
                                            (_g474840_
                                             (##cdr _g474844_)
                                             (##car _g474844_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g474836_
                                                     _g474835_
                                                     _g474838_))))
                                   (if _g474842_
                                       (begin
                                         (##set-cdr! _g474842_ '())
                                         (##apply gxc#__collect-method-declarations__%
                                                  #f
                                                  _g474834_
                                                  _g474838_))
                                       (gxc#__collect-method-declarations__%
                                        #f
                                        _g474834_)))))
                            ((or (##eq? (##car _g474841_) '#!key)
                                 (##eq? (##car _g474841_) '#!rest))
                             (##apply keyword-dispatch
                                      _g474836_
                                      _g474835_
                                      _g474838_))
                            (else (_g474839_ (##cdr _g474841_) _g474841_))))
                    (##apply gxc#__collect-method-declarations__%
                             _g474836_
                             (symbolic-table-ref _g474836_ 'emit: absent-value)
                             (if (##eq? _g474838_ '#!missing-argument)
                                 _g474837_
                                 (##cons _g474838_ _g474837_)))))))
      _g474835_))
  (define gxc#__collect-method-declarations
    (lambda _%$%args470592470649%_
      (gxc#__collect-method-declarations__@ '#(emit:) _%$%args470592470649%_)))
  (define gxc#collect-method-declarations__%
    (lambda (_%@@keywords470547%_ _%$%emit470544470548%_ _%stx470549%_)
      (let* ((_%emit470552%_
              (if (eq? _%$%emit470544470548%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'emit:))
                  _%$%emit470544470548%_))
             (_%emit470565%_
              (let ((_%val470562%_ _%emit470552%_))
                (if (procedure? _%val470562%_)
                    _%val470562%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize.ss\"@436.55-436.59"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val470562%_))
                      '#!void)))))
        (gxc#__collect-method-declarations__%
         '#f
         _%emit470565%_
         _%stx470549%_))))
  (define gxc#collect-method-declarations__@
    (letrec ((_g474846_
              (lambda (_g474847_
                       #!optional
                       (_g474849_ '#!missing-argument)
                       #!rest
                       _g474848_)
                (if (##vector? _g474847_)
                    (let _g474850_ ((_g474852_ _g474849_) (_g474853_ #f))
                      (cond ((##not (##pair? _g474852_))
                             (##apply gxc#collect-method-declarations__%
                                      #f
                                      absent-value
                                      _g474849_))
                            ((##keyword? (##car _g474852_))
                             (let _g474851_ ((_g474852_ _g474852_)
                                             (_g474845_ absent-value))
                               (if (##pair? _g474852_)
                                   (let ((_g474854_ (##car _g474852_))
                                         (_g474855_ (##cdr _g474852_)))
                                     (cond ((##not (##pair? _g474855_))
                                            (##apply keyword-dispatch
                                                     _g474847_
                                                     _g474846_
                                                     _g474849_))
                                           ((and (##eq? _g474854_ 'emit:)
                                                 (##eq? _g474845_
                                                        absent-value))
                                            (_g474851_
                                             (##cdr _g474855_)
                                             (##car _g474855_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g474847_
                                                     _g474846_
                                                     _g474849_))))
                                   (if _g474853_
                                       (begin
                                         (##set-cdr! _g474853_ '())
                                         (##apply gxc#collect-method-declarations__%
                                                  #f
                                                  _g474845_
                                                  _g474849_))
                                       (gxc#collect-method-declarations__%
                                        #f
                                        _g474845_)))))
                            ((or (##eq? (##car _g474852_) '#!key)
                                 (##eq? (##car _g474852_) '#!rest))
                             (##apply keyword-dispatch
                                      _g474847_
                                      _g474846_
                                      _g474849_))
                            (else (_g474850_ (##cdr _g474852_) _g474852_))))
                    (##apply gxc#collect-method-declarations__%
                             _g474847_
                             (symbolic-table-ref _g474847_ 'emit: absent-value)
                             (if (##eq? _g474849_ '#!missing-argument)
                                 _g474848_
                                 (##cons _g474849_ _g474848_)))))))
      _g474846_))
  (define gxc#collect-method-declarations
    (lambda _%$%args470545470587%_
      (gxc#collect-method-declarations__@ '#(emit:) _%$%args470545470587%_)))
  (define gxc#__collect-method-declaration%
    (lambda (_%self470516%_ _%stx470517%_)
      (let* ((_%self470526%_ _%self470516%_)
             (_%$%decl470537470539%_
              (let () (##fast-call gxc#method-declaration _%stx470517%_))))
        (if _%$%decl470537470539%_
            (let* ((_%decl470541%_ _%$%decl470537470539%_)
                   (__tmp474856
                    (##unchecked-structure-ref _%self470526%_ '1 '#f '#f)))
              (declare (not safe))
              (__tmp474856 _%decl470541%_))
            '#f))))
  (define gxc#collect-method-declaration%
    (lambda (_%self470494%_ _%stx470495%_)
      (let ((_%self470504%_ _%self470494%_))
        (gxc#__collect-method-declaration% _%self470504%_ _%stx470495%_))))
  (define gxc#generate-ssxi-begin-annotation%
    (lambda (_%self470192%_ _%stx470193%_)
      (let* ((_%__stx474593474594%_ _%stx470193%_)
             (_%$%g470197470261%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx474593474594%_)))))
        (let ((_%__kont474595474596%_
               (lambda (_%$%g470199470456%_
                        _%$%g470200470457%_
                        _%$%g470201470458%_)
                 (let* ((_%rule470481%_
                         (let ()
                           (##fast-call
                            gxc#procedure-specializer-rule
                            _%$%g470201470458%_
                            _%$%g470200470457%_
                            _%$%g470199470456%_)))
                        (_%binding470483%_
                         (let ()
                           (##fast-call
                            gxc#compile-resolve-identifier
                            _%$%g470199470456%_)))
                        (_%signature470488%_
                         (let ((__tmp474857
                                (##structure-ref
                                 _%binding470483%_
                                 '5
                                 gx#runtime-binding::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-meta-type-expression
                            _%stx470193%_
                            __tmp474857))))
                   (cons 'begin
                         (cons (cons 'declare-type
                                     (cons (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g470199470456%_))
                                           (cons (cons '@type
                                                       (cons _%signature470488%_
                                                             '()))
                                                 '())))
                               (cons (cons 'declare-inference-rule
                                           (cons (list-ref _%rule470481%_ '3)
                                                 (cons _%rule470481%_ '())))
                                     '()))))))
              (_%__kont474597474598%_
               (lambda (_%$%g470223470367%_ _%$%g470224470368%_)
                 (let* ((_%id470390%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%$%g470224470368%_)))
                        (_%type470392%_
                         (let ()
                           (##fast-call
                            gxc#optimizer-lookup-type
                            _%id470390%_))))
                   (cons 'declare-inline-rule!
                         (cons _%id470390%_
                               (cons (##structure-ref
                                      _%type470392%_
                                      '6
                                      gxc#!lambda::t
                                      '#f)
                                     '()))))))
              (_%__kont474599474600%_
               (lambda (_%$%g470246470290%_ _%$%g470247470291%_) '(begin))))
          (let* ((_%__match474724474725%_
                  (lambda (_%$%e470248470266%_
                           _%$%hd470249470269%_
                           _%$%tl470250470271%_
                           _%$%e470251470274%_
                           _%$%hd470252470277%_
                           _%$%tl470253470279%_
                           _%$%e470254470282%_
                           _%$%hd470255470285%_
                           _%$%tl470256470287%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl470256470287%_))
                        (_%__kont474599474600%_
                         _%$%hd470255470285%_
                         _%$%hd470252470277%_)
                        (let () (declare (not safe)) (_%$%g470197470261%_)))))
                 (_%__match474718474719%_
                  (lambda (_%$%e470248470266%_
                           _%$%hd470249470269%_
                           _%$%tl470250470271%_
                           _%$%e470251470274%_
                           _%$%hd470252470277%_
                           _%$%tl470253470279%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl470253470279%_))
                        (let ((_%$%e470254470282%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl470253470279%_))))
                          (let ((_%$%tl470256470287%_
                                 (##cdr _%$%e470254470282%_))
                                (_%$%hd470255470285%_
                                 (##car _%$%e470254470282%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl470256470287%_))
                                (_%__kont474599474600%_
                                 _%$%hd470255470285%_
                                 _%$%hd470252470277%_)
                                (let ()
                                  (declare (not safe))
                                  (_%$%g470197470261%_)))))
                        (let () (declare (not safe)) (_%$%g470197470261%_)))))
                 (_%__match474670474671%_
                  (lambda (_%$%e470225470311%_
                           _%$%hd470226470314%_
                           _%$%tl470227470316%_
                           _%$%e470228470319%_
                           _%$%hd470229470322%_
                           _%$%tl470230470324%_
                           _%$%e470231470327%_
                           _%$%hd470232470330%_
                           _%$%tl470233470332%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '@inline
                           _%$%hd470232470330%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl470233470332%_))
                            (let ((_%$%e470234470335%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl470233470332%_))))
                              (let ((_%$%tl470236470340%_
                                     (##cdr _%$%e470234470335%_))
                                    (_%$%hd470235470338%_
                                     (##car _%$%e470234470335%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl470236470340%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl470230470324%_))
                                        (let ((_%$%e470237470343%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl470230470324%_))))
                                          (let ((_%$%tl470239470348%_
                                                 (##cdr _%$%e470237470343%_))
                                                (_%$%hd470238470346%_
                                                 (##car _%$%e470237470343%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd470238470346%_))
                                                (let ((_%$%e470240470351%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd470238470346%_))))
                                                  (let ((_%$%tl470242470356%_
                                                         (##cdr _%$%e470240470351%_))
                                                        (_%$%hd470241470354%_
                                                         (##car _%$%e470240470351%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd470241470354%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd470241470354%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl470242470356%_))
                        (let ((_%$%e470243470359%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl470242470356%_))))
                          (let ((_%$%tl470245470364%_
                                 (##cdr _%$%e470243470359%_))
                                (_%$%hd470244470362%_
                                 (##car _%$%e470243470359%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl470245470364%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl470239470348%_))
                                    (_%__kont474597474598%_
                                     _%$%hd470244470362%_
                                     _%$%hd470235470338%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g470197470261%_)))
                                (_%__match474724474725%_
                                 _%$%e470225470311%_
                                 _%$%hd470226470314%_
                                 _%$%tl470227470316%_
                                 _%$%e470228470319%_
                                 _%$%hd470229470322%_
                                 _%$%tl470230470324%_
                                 _%$%e470237470343%_
                                 _%$%hd470238470346%_
                                 _%$%tl470239470348%_))))
                        (_%__match474724474725%_
                         _%$%e470225470311%_
                         _%$%hd470226470314%_
                         _%$%tl470227470316%_
                         _%$%e470228470319%_
                         _%$%hd470229470322%_
                         _%$%tl470230470324%_
                         _%$%e470237470343%_
                         _%$%hd470238470346%_
                         _%$%tl470239470348%_))
                    (_%__match474724474725%_
                     _%$%e470225470311%_
                     _%$%hd470226470314%_
                     _%$%tl470227470316%_
                     _%$%e470228470319%_
                     _%$%hd470229470322%_
                     _%$%tl470230470324%_
                     _%$%e470237470343%_
                     _%$%hd470238470346%_
                     _%$%tl470239470348%_))
                (_%__match474724474725%_
                 _%$%e470225470311%_
                 _%$%hd470226470314%_
                 _%$%tl470227470316%_
                 _%$%e470228470319%_
                 _%$%hd470229470322%_
                 _%$%tl470230470324%_
                 _%$%e470237470343%_
                 _%$%hd470238470346%_
                 _%$%tl470239470348%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match474724474725%_
                                                 _%$%e470225470311%_
                                                 _%$%hd470226470314%_
                                                 _%$%tl470227470316%_
                                                 _%$%e470228470319%_
                                                 _%$%hd470229470322%_
                                                 _%$%tl470230470324%_
                                                 _%$%e470237470343%_
                                                 _%$%hd470238470346%_
                                                 _%$%tl470239470348%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g470197470261%_)))
                                    (_%__match474718474719%_
                                     _%$%e470225470311%_
                                     _%$%hd470226470314%_
                                     _%$%tl470227470316%_
                                     _%$%e470228470319%_
                                     _%$%hd470229470322%_
                                     _%$%tl470230470324%_))))
                            (_%__match474718474719%_
                             _%$%e470225470311%_
                             _%$%hd470226470314%_
                             _%$%tl470227470316%_
                             _%$%e470228470319%_
                             _%$%hd470229470322%_
                             _%$%tl470230470324%_))
                        (_%__match474718474719%_
                         _%$%e470225470311%_
                         _%$%hd470226470314%_
                         _%$%tl470227470316%_
                         _%$%e470228470319%_
                         _%$%hd470229470322%_
                         _%$%tl470230470324%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx474593474594%_))
                (let ((_%$%e470202470400%_
                       (let () (##fast-call gx#stx-e _%__stx474593474594%_))))
                  (let ((_%$%tl470204470405%_ (##cdr _%$%e470202470400%_))
                        (_%$%hd470203470403%_ (##car _%$%e470202470400%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl470204470405%_))
                        (let ((_%$%e470205470408%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl470204470405%_))))
                          (let ((_%$%tl470207470413%_
                                 (##cdr _%$%e470205470408%_))
                                (_%$%hd470206470411%_
                                 (##car _%$%e470205470408%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd470206470411%_))
                                (let ((_%$%e470208470416%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd470206470411%_))))
                                  (let ((_%$%tl470210470421%_
                                         (##cdr _%$%e470208470416%_))
                                        (_%$%hd470209470419%_
                                         (##car _%$%e470208470416%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd470209470419%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@procedure-specializer
                                               _%$%hd470209470419%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl470210470421%_))
                                                (let ((_%$%e470211470424%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl470210470421%_))))
                                                  (let ((_%$%tl470213470429%_
                                                         (##cdr _%$%e470211470424%_))
                                                        (_%$%hd470212470427%_
                                                         (##car _%$%e470211470424%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl470213470429%_))
                                                        (let ((_%$%e470214470432%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl470213470429%_))))
                  (let ((_%$%tl470216470437%_ (##cdr _%$%e470214470432%_))
                        (_%$%hd470215470435%_ (##car _%$%e470214470432%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl470216470437%_))
                        (let ((_%$%e470217470440%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl470216470437%_))))
                          (let ((_%$%tl470219470445%_
                                 (##cdr _%$%e470217470440%_))
                                (_%$%hd470218470443%_
                                 (##car _%$%e470217470440%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl470219470445%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl470207470413%_))
                                    (let ((_%$%e470220470448%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl470207470413%_))))
                                      (let ((_%$%tl470222470453%_
                                             (##cdr _%$%e470220470448%_))
                                            (_%$%hd470221470451%_
                                             (##car _%$%e470220470448%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl470222470453%_))
                                            (_%__kont474595474596%_
                                             _%$%hd470218470443%_
                                             _%$%hd470215470435%_
                                             _%$%hd470212470427%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g470197470261%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g470197470261%_)))
                                (_%__match474718474719%_
                                 _%$%e470202470400%_
                                 _%$%hd470203470403%_
                                 _%$%tl470204470405%_
                                 _%$%e470205470408%_
                                 _%$%hd470206470411%_
                                 _%$%tl470207470413%_))))
                        (_%__match474718474719%_
                         _%$%e470202470400%_
                         _%$%hd470203470403%_
                         _%$%tl470204470405%_
                         _%$%e470205470408%_
                         _%$%hd470206470411%_
                         _%$%tl470207470413%_))))
                (_%__match474718474719%_
                 _%$%e470202470400%_
                 _%$%hd470203470403%_
                 _%$%tl470204470405%_
                 _%$%e470205470408%_
                 _%$%hd470206470411%_
                 _%$%tl470207470413%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match474718474719%_
                                                 _%$%e470202470400%_
                                                 _%$%hd470203470403%_
                                                 _%$%tl470204470405%_
                                                 _%$%e470205470408%_
                                                 _%$%hd470206470411%_
                                                 _%$%tl470207470413%_))
                                            (_%__match474670474671%_
                                             _%$%e470202470400%_
                                             _%$%hd470203470403%_
                                             _%$%tl470204470405%_
                                             _%$%e470205470408%_
                                             _%$%hd470206470411%_
                                             _%$%tl470207470413%_
                                             _%$%e470208470416%_
                                             _%$%hd470209470419%_
                                             _%$%tl470210470421%_))
                                        (_%__match474718474719%_
                                         _%$%e470202470400%_
                                         _%$%hd470203470403%_
                                         _%$%tl470204470405%_
                                         _%$%e470205470408%_
                                         _%$%hd470206470411%_
                                         _%$%tl470207470413%_))))
                                (_%__match474718474719%_
                                 _%$%e470202470400%_
                                 _%$%hd470203470403%_
                                 _%$%tl470204470405%_
                                 _%$%e470205470408%_
                                 _%$%hd470206470411%_
                                 _%$%tl470207470413%_))))
                        (let () (declare (not safe)) (_%$%g470197470261%_)))))
                (let () (declare (not safe)) (_%$%g470197470261%_))))))))
  (define gxc#!unspecified::typedecl
    (lambda (_%self470170%_)
      (let ((_%self470180%_ _%self470170%_)) '(@type (unspecified)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!unspecified::t
     'typedecl
     gxc#!unspecified::typedecl
     '#f))
  (define gxc#!abort::typedecl
    (lambda (_%self470026%_)
      (let ((_%self470036%_ _%self470026%_)) '(@type (abort)))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!abort::t
     'typedecl
     gxc#!abort::typedecl
     '#f))
  (define gxc#!values::typedecl
    (lambda (_%self469882%_)
      (let ((_%self469892%_ _%self469882%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self469892%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!values::t
     'typedecl
     gxc#!values::typedecl
     '#f))
  (define gxc#!application::typedecl
    (lambda (_%self469738%_)
      (let ((_%self469748%_ _%self469738%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self469748%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!application::t
     'typedecl
     gxc#!application::typedecl
     '#f))
  (define gxc#!union::typedecl
    (lambda (_%self469594%_)
      (let ((_%self469604%_ _%self469594%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self469604%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!union::t
     'typedecl
     gxc#!union::typedecl
     '#f))
  (define gxc#!nullable::typedecl
    (lambda (_%self469450%_)
      (let ((_%self469460%_ _%self469450%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self469460%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!nullable::t
     'typedecl
     gxc#!nullable::typedecl
     '#f))
  (define gxc#!alias::typedecl
    (lambda (_%self469306%_)
      (let ((_%self469316%_ _%self469306%_))
        (cons '@alias
              (cons (##unchecked-structure-ref _%self469316%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!alias::t
     'typedecl
     gxc#!alias::typedecl
     '#f))
  (define gxc#!class::typedecl
    (lambda (_%self469050%_)
      (let* ((_%self469060%_ _%self469050%_)
             (_%$%self469071469087%_ _%self469060%_)
             (_%$%E469073469090%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (error '"No clause matching"
                         _%$%self469071469087%_
                         '((!class id
                                   super
                                   precendence-list
                                   slots
                                   fields
                                   constructor
                                   struct?
                                   final?
                                   system?
                                   metaclass
                                   methods))))
                '#!void))
             (_%$%K469074469126%_
              (lambda (_%methods469093%_
                       _%metaclass469094%_
                       _%system?469095%_
                       _%final?469096%_
                       _%struct?469097%_
                       _%constructor469098%_
                       _%fields469099%_
                       _%slots469100%_
                       _%precendence-list469101%_
                       _%super469102%_
                       _%id469103%_)
                (cons '@class
                      (cons _%id469103%_
                            (cons _%super469102%_
                                  (cons _%precendence-list469101%_
                                        (cons _%slots469100%_
                                              (cons _%fields469099%_
                                                    (cons _%constructor469098%_
                                                          (cons _%struct?469097%_
                                                                (cons _%final?469096%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%system?469095%_
                                    (cons _%metaclass469094%_
                                          (cons (if _%methods469093%_
                                                    (let ((_%h469114%_
                                                           _%methods469093%_))
                                                      (##fast-call
                                                       __hash->list
                                                       _%h469114%_))
                                                    '#f)
                                                '()))))))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
             (_%$%e469075469129%_
              (##unchecked-structure-ref _%$%self469071469087%_ '1 '#f '#f))
             (_%id469132%_ _%$%e469075469129%_)
             (_%$%e469076469134%_
              (##unchecked-structure-ref _%$%self469071469087%_ '2 '#f '#f))
             (_%super469137%_ _%$%e469076469134%_)
             (_%$%e469077469139%_
              (##unchecked-structure-ref _%$%self469071469087%_ '3 '#f '#f))
             (_%precendence-list469142%_ _%$%e469077469139%_)
             (_%$%e469078469144%_
              (##unchecked-structure-ref _%$%self469071469087%_ '4 '#f '#f))
             (_%slots469147%_ _%$%e469078469144%_)
             (_%$%e469079469149%_
              (##unchecked-structure-ref _%$%self469071469087%_ '5 '#f '#f))
             (_%fields469152%_ _%$%e469079469149%_)
             (_%$%e469080469154%_
              (##unchecked-structure-ref _%$%self469071469087%_ '6 '#f '#f))
             (_%constructor469157%_ _%$%e469080469154%_)
             (_%$%e469081469159%_
              (##unchecked-structure-ref _%$%self469071469087%_ '7 '#f '#f))
             (_%struct?469162%_ _%$%e469081469159%_)
             (_%$%e469082469164%_
              (##unchecked-structure-ref _%$%self469071469087%_ '8 '#f '#f))
             (_%final?469167%_ _%$%e469082469164%_)
             (_%$%e469083469169%_
              (##unchecked-structure-ref _%$%self469071469087%_ '9 '#f '#f))
             (_%system?469172%_ _%$%e469083469169%_)
             (_%$%e469084469174%_
              (##unchecked-structure-ref _%$%self469071469087%_ '10 '#f '#f))
             (_%metaclass469177%_ _%$%e469084469174%_)
             (_%$%e469085469179%_
              (##unchecked-structure-ref _%$%self469071469087%_ '11 '#f '#f))
             (_%methods469182%_ _%$%e469085469179%_))
        (declare (not safe))
        (_%$%K469074469126%_
         _%methods469182%_
         _%metaclass469177%_
         _%system?469172%_
         _%final?469167%_
         _%struct?469162%_
         _%constructor469157%_
         _%fields469152%_
         _%slots469147%_
         _%precendence-list469142%_
         _%super469137%_
         _%id469132%_))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!class::t
     'typedecl
     gxc#!class::typedecl
     '#f))
  (define gxc#!predicate::typedecl
    (lambda (_%self468906%_)
      (let ((_%self468916%_ _%self468906%_))
        (cons '@predicate
              (cons (##unchecked-structure-ref _%self468916%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!predicate::t
     'typedecl
     gxc#!predicate::typedecl
     '#f))
  (define gxc#!instance-predicate::typedecl
    (lambda (_%self468762%_)
      (let ((_%self468772%_ _%self468762%_))
        (cons '@instance-predicate
              (cons (##unchecked-structure-ref _%self468772%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!instance-predicate::t
     'typedecl
     gxc#!instance-predicate::typedecl
     '#f))
  (define gxc#!interface-satisfiability-predicate::typedecl
    (lambda (_%self468618%_)
      (let ((_%self468628%_ _%self468618%_))
        (cons '@interface-satisfiability-predicate
              (cons (##unchecked-structure-ref _%self468628%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface-satisfiability-predicate::t
     'typedecl
     gxc#!interface-satisfiability-predicate::typedecl
     '#f))
  (define gxc#!constructor::typedecl
    (lambda (_%self468474%_)
      (let ((_%self468484%_ _%self468474%_))
        (cons '@constructor
              (cons (##unchecked-structure-ref _%self468484%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!constructor::t
     'typedecl
     gxc#!constructor::typedecl
     '#f))
  (define gxc#!accessor::typedecl
    (lambda (_%self468330%_)
      (let ((_%self468340%_ _%self468330%_))
        (cons '@accessor
              (cons (##unchecked-structure-ref _%self468340%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self468340%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self468340%_
                                 '4
                                 '#f
                                 '#f)
                                '())))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!accessor::t
     'typedecl
     gxc#!accessor::typedecl
     '#f))
  (define gxc#!mutator::typedecl
    (lambda (_%self468186%_)
      (let ((_%self468196%_ _%self468186%_))
        (cons '@mutator
              (cons (##unchecked-structure-ref _%self468196%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self468196%_ '3 '#f '#f)
                          (cons (##unchecked-structure-ref
                                 _%self468196%_
                                 '4
                                 '#f
                                 '#f)
                                '())))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!mutator::t
     'typedecl
     gxc#!mutator::typedecl
     '#f))
  (define gxc#!interface::typedecl
    (lambda (_%self468042%_)
      (let ((_%self468052%_ _%self468042%_))
        (cons '@interface
              (cons (##unchecked-structure-ref _%self468052%_ '1 '#f '#f)
                    (cons (##unchecked-structure-ref _%self468052%_ '2 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!interface::t
     'typedecl
     gxc#!interface::typedecl
     '#f))
  (define gxc#!fn::typedecl
    (lambda (_%self467898%_)
      (let ((_%self467908%_ _%self467898%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self467908%_))
                    '())))))
  (let ()
    (##fast-call bind-method!__% gxc#!fn::t 'typedecl gxc#!fn::typedecl '#f))
  (define gxc#!forall::typedecl
    (lambda (_%self467754%_)
      (let ((_%self467764%_ _%self467754%_))
        (cons '@type
              (cons (let ()
                      (##fast-call
                       gxc#optimizer-type-expression__0
                       _%self467764%_))
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!forall::t
     'typedecl
     gxc#!forall::typedecl
     '#f))
  (define gxc#!lambda::typedecl
    (lambda (_%self467548%_)
      (let ((_%self467558%_ _%self467548%_))
        (letrec ((_%open?467571%_
                  (lambda (_%term467624%_)
                    (let ((_%$e467626%_
                           (##structure-instance-of?
                            _%term467624%_
                            'gxc#!parameter::t)))
                      (if _%$e467626%_
                          _%$e467626%_
                          (if (pair? _%term467624%_)
                              (let ((_%$e467629%_
                                     (let ((__tmp474858
                                            (##car _%term467624%_)))
                                       (declare (not safe))
                                       (_%open?467571%_ __tmp474858))))
                                (if _%$e467629%_
                                    _%$e467629%_
                                    (let ((__tmp474859 (##cdr _%term467624%_)))
                                      (declare (not safe))
                                      (_%open?467571%_ __tmp474859))))
                              '#f))))))
          (let* ((_%$%self467572467581%_ _%self467558%_)
                 (_%$%E467574467584%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%self467572467581%_
                             '((!lambda _ signature arity dispatch))))
                    '#!void))
                 (_%$%K467575467603%_
                  (lambda (_%dispatch467587%_
                           _%arity467588%_
                           _%signature467589%_)
                    (let ((_%entry467591%_
                           (if _%dispatch467587%_
                               (if (let ()
                                     (##fast-call
                                      gxc#gensym-reference?
                                      _%dispatch467587%_))
                                   '#f
                                   _%dispatch467587%_)
                               '#f)))
                      (if (and _%signature467589%_
                               (if (let ((__tmp474860
                                          (##unchecked-structure-ref
                                           _%signature467589%_
                                           '1
                                           '#f
                                           '#f)))
                                     (declare (not safe))
                                     (_%open?467571%_ __tmp474860))
                                   '#f
                                   (not (let ((__tmp474861
                                               (##unchecked-structure-ref
                                                _%signature467589%_
                                                '3
                                                '#f
                                                '#f)))
                                          (declare (not safe))
                                          (_%open?467571%_ __tmp474861)))))
                          (let ((_%signature467593%_ _%signature467589%_))
                            (cons '@lambda
                                  (cons _%arity467588%_
                                        (cons _%entry467591%_
                                              (cons 'signature:
                                                    (cons (cons 'return:
                                                                (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%signature467593%_
                               '1
                               '#f
                               '#f)
                              (cons 'effect:
                                    (cons (##unchecked-structure-ref
                                           _%signature467593%_
                                           '2
                                           '#f
                                           '#f)
                                          (cons 'arguments:
                                                (cons (##unchecked-structure-ref
                                                       _%signature467593%_
                                                       '3
                                                       '#f
                                                       '#f)
                                                      (cons 'unchecked:
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%signature467593%_
                           '4
                           '#f
                           '#f)
                          (cons 'origin:
                                (cons (##unchecked-structure-ref
                                       _%signature467593%_
                                       '5
                                       '#f
                                       '#f)
                                      (if (and (pair? (##unchecked-structure-ref
                                                       _%signature467593%_
                                                       '1
                                                       '#f
                                                       '#f))
                                               (##unchecked-structure-ref
                                                _%signature467593%_
                                                '6
                                                '#f
                                                '#f))
                                          (cons 'declared-return?:
                                                (cons '#t '()))
                                          '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                          (cons '@lambda
                                (cons _%arity467588%_
                                      (cons _%entry467591%_ '())))))))
                 (_%$%e467576467606%_
                  (##unchecked-structure-ref
                   _%$%self467572467581%_
                   '1
                   '#f
                   '#f))
                 (_%$%e467577467609%_
                  (##unchecked-structure-ref
                   _%$%self467572467581%_
                   '2
                   '#f
                   '#f))
                 (_%signature467612%_ _%$%e467577467609%_)
                 (_%$%e467578467614%_
                  (##unchecked-structure-ref
                   _%$%self467572467581%_
                   '3
                   '#f
                   '#f))
                 (_%arity467617%_ _%$%e467578467614%_)
                 (_%$%e467579467619%_
                  (##unchecked-structure-ref
                   _%$%self467572467581%_
                   '4
                   '#f
                   '#f))
                 (_%dispatch467622%_ _%$%e467579467619%_))
            (declare (not safe))
            (_%$%K467575467603%_
             _%dispatch467622%_
             _%arity467617%_
             _%signature467612%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!lambda::t
     'typedecl
     gxc#!lambda::typedecl
     '#f))
  (define gxc#!case-lambda::typedecl
    (lambda (_%self467399%_)
      (let ((_%self467409%_ _%self467399%_))
        (letrec ((_%clause-e467422%_
                  (lambda (_%clause467424%_)
                    (cdr (let ((__method474760
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%clause467424%_
                                   'typedecl))))
                           (if __method474760
                               (let ()
                                 (declare (not safe))
                                 (__method474760 _%clause467424%_))
                               (begin
                                 (let ()
                                   (declare (not safe))
                                   (error '"Missing method"
                                          _%clause467424%_
                                          'typedecl))
                                 '#!void)))))))
          (cons '@case-lambda
                (map _%clause-e467422%_
                     (##unchecked-structure-ref
                      _%self467409%_
                      '3
                      '#f
                      '#f)))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!case-lambda::t
     'typedecl
     gxc#!case-lambda::typedecl
     '#f))
  (define gxc#!kw-lambda::typedecl
    (lambda (_%self467255%_)
      (let ((_%self467265%_ _%self467255%_))
        (cons '@kw-lambda
              (cons (##unchecked-structure-ref _%self467265%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self467265%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda::t
     'typedecl
     gxc#!kw-lambda::typedecl
     '#f))
  (define gxc#!kw-lambda-primary::typedecl
    (lambda (_%self467111%_)
      (let ((_%self467121%_ _%self467111%_))
        (cons '@kw-lambda-dispatch
              (cons (##unchecked-structure-ref _%self467121%_ '3 '#f '#f)
                    (cons (##unchecked-structure-ref _%self467121%_ '4 '#f '#f)
                          '()))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!kw-lambda-primary::t
     'typedecl
     gxc#!kw-lambda-primary::typedecl
     '#f))
  (define gxc#!primitive-predicate::typedecl
    (lambda (_%self466967%_)
      (let ((_%self466977%_ _%self466967%_))
        (cons '@primitive-predicate
              (cons (##unchecked-structure-ref _%self466977%_ '1 '#f '#f)
                    '())))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-predicate::t
     'typedecl
     gxc#!primitive-predicate::typedecl
     '#f))
  (define gxc#!primitive-lambda::typedecl
    (lambda (_%self466823%_)
      (let ((_%self466833%_ _%self466823%_))
        (cons '@primitive-lambda
              (##cdr (gxc#!lambda::typedecl _%self466833%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-lambda::t
     'typedecl
     gxc#!primitive-lambda::typedecl
     '#f))
  (define gxc#!primitive-case-lambda::typedecl
    (lambda (_%self466679%_)
      (let ((_%self466689%_ _%self466679%_))
        (cons '@primitive-case-lambda
              (##cdr (gxc#!case-lambda::typedecl _%self466689%_))))))
  (let ()
    (##fast-call
     bind-method!__%
     gxc#!primitive-case-lambda::t
     'typedecl
     gxc#!primitive-case-lambda::typedecl
     '#f)))
