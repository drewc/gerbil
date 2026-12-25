(declare (block) (standard-bindings) (extended-bindings))
(begin
  (declare (inlining-limit 200))
  (define gxc#::optimize-annotated::t
    (let ((__tmp437542 (list gxc#::basic-xform::t))
          (__tmp437541 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::optimize-annotated::t
       '::optimize-annotated
       __tmp437542
       '()
       __tmp437541
       '#f)))
  (define gxc#::optimize-annotated?
    (let () (##fast-call __make-class-predicate gxc#::optimize-annotated::t)))
  (define gxc#make-::optimize-annotated
    (lambda _%$args434420%_
      (##apply make-instance gxc#::optimize-annotated::t _%$args434420%_)))
  (define gxc#::optimize-annotated-bind-methods!
    (let ((__tmp437543
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::optimize-annotated::t
                '%#begin-annotation
                gxc#optimize-annotation%))
             (let ()
               (##fast-call __seal-class! gxc#::optimize-annotated::t)))))
      (##fast-call make-atomic-promise __tmp437543)))
  (define gxc#apply-optimize-annotated
    (lambda (_%stx434410%_)
      (force gxc#::optimize-annotated-bind-methods!)
      (let* ((_%self434413%_
              (let ((__obj437533 (##structure gxc#::optimize-annotated::t)))
                __obj437533))
             (__tmp437544
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self434413%_
                   _%stx434410%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp437544
         gxc#current-compile-method
         _%self434413%_))))
  (define gxc#::generate-runtime-repr::t
    (let ((__tmp437546 (list gxc#::generate-runtime::t))
          (__tmp437545 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-runtime-repr::t
       '::generate-runtime-repr
       __tmp437546
       '()
       __tmp437545
       '#f)))
  (define gxc#::generate-runtime-repr?
    (let ()
      (##fast-call __make-class-predicate gxc#::generate-runtime-repr::t)))
  (define gxc#make-::generate-runtime-repr
    (lambda _%$args434407%_
      (##apply make-instance gxc#::generate-runtime-repr::t _%$args434407%_)))
  (define gxc#::generate-runtime-repr-bind-methods!
    (let ((__tmp437547
           (lambda ()
             (force gxc#::generate-runtime-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-runtime-repr::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::generate-runtime-repr::t)))))
      (##fast-call make-atomic-promise __tmp437547)))
  (define gxc#apply-generate-runtime-repr
    (lambda (_%stx434397%_)
      (force gxc#::generate-runtime-repr-bind-methods!)
      (let* ((_%self434400%_
              (let ((__obj437535 (##structure gxc#::generate-runtime-repr::t)))
                __obj437535))
             (__tmp437548
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self434400%_
                   _%stx434397%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp437548
         gxc#current-compile-method
         _%self434400%_))))
  (define gxc#::push-match-vars::t
    (let ((__tmp437550 (list)) (__tmp437549 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::push-match-vars::t
       '::push-match-vars
       __tmp437550
       '(vars K)
       __tmp437549
       '#f)))
  (define gxc#::push-match-vars?
    (let () (##fast-call __make-class-predicate gxc#::push-match-vars::t)))
  (define gxc#make-::push-match-vars
    (lambda _%$args434394%_
      (##apply make-instance gxc#::push-match-vars::t _%$args434394%_)))
  (define gxc#::push-match-vars-vars
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::push-match-vars::t 'vars)))
  (define gxc#::push-match-vars-K
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::push-match-vars::t 'K)))
  (define gxc#::push-match-vars-vars-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::push-match-vars::t 'vars)))
  (define gxc#::push-match-vars-K-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::push-match-vars::t 'K)))
  (define gxc#&::push-match-vars-vars
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::push-match-vars::t
       'vars)))
  (define gxc#&::push-match-vars-K
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::push-match-vars::t
       'K)))
  (define gxc#&::push-match-vars-vars-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::push-match-vars::t
       'vars)))
  (define gxc#&::push-match-vars-K-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::push-match-vars::t
       'K)))
  (define gxc#::push-match-vars-bind-methods!
    (let ((__tmp437551
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#lambda
                gxc#xform-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#let-values
                gxc#push-match-vars-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#letrec-values
                gxc#push-match-vars-stop))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#if
                gxc#push-match-vars-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#call
                gxc#push-match-vars-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::push-match-vars::t
                '%#begin-annotation
                gxc#push-match-vars-stop))
             (let () (##fast-call __seal-class! gxc#::push-match-vars::t)))))
      (##fast-call make-atomic-promise __tmp437551)))
  (define gxc#apply-push-match-vars__%
    (lambda (_%@@keywords434362%_
             _%$%vars434358434363%_
             _%$%K434359434364%_
             _%stx434365%_)
      (let* ((_%vars434368%_
              (if (eq? _%$%vars434358434363%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'vars:))
                  _%$%vars434358434363%_))
             (_%K434370%_
              (if (eq? _%$%K434359434364%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'K:))
                  _%$%K434359434364%_)))
        (force gxc#::push-match-vars-bind-methods!)
        (let* ((_%self434372%_
                (let ((__obj437537
                       (##structure gxc#::push-match-vars::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj437537
                   _%vars434368%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj437537
                   _%K434370%_
                   '2
                   '#f
                   '#f)
                  __obj437537))
               (__tmp437552
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self434372%_
                     _%stx434365%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp437552
           gxc#current-compile-method
           _%self434372%_)))))
  (define gxc#apply-push-match-vars__@
    (letrec ((_g437555_
              (lambda (_g437556_
                       #!optional
                       (_g437558_ '#!missing-argument)
                       #!rest
                       _g437557_)
                (if (##vector? _g437556_)
                    (let _g437559_ ((_g437561_ _g437558_) (_g437562_ #f))
                      (cond ((##not (##pair? _g437561_))
                             (##apply gxc#apply-push-match-vars__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g437558_))
                            ((##keyword? (##car _g437561_))
                             (let _g437560_ ((_g437561_ _g437561_)
                                             (_g437553_ absent-value)
                                             (_g437554_ absent-value))
                               (if (##pair? _g437561_)
                                   (let ((_g437563_ (##car _g437561_))
                                         (_g437564_ (##cdr _g437561_)))
                                     (cond ((##not (##pair? _g437564_))
                                            (##apply keyword-dispatch
                                                     _g437556_
                                                     _g437555_
                                                     _g437558_))
                                           ((and (##eq? _g437563_ 'vars:)
                                                 (##eq? _g437553_
                                                        absent-value))
                                            (_g437560_
                                             (##cdr _g437564_)
                                             (##car _g437564_)
                                             _g437554_))
                                           ((and (##eq? _g437563_ 'K:)
                                                 (##eq? _g437554_
                                                        absent-value))
                                            (_g437560_
                                             (##cdr _g437564_)
                                             _g437553_
                                             (##car _g437564_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g437556_
                                                     _g437555_
                                                     _g437558_))))
                                   (if _g437562_
                                       (begin
                                         (##set-cdr! _g437562_ '())
                                         (##apply gxc#apply-push-match-vars__%
                                                  #f
                                                  _g437553_
                                                  _g437554_
                                                  _g437558_))
                                       (gxc#apply-push-match-vars__%
                                        #f
                                        _g437553_
                                        _g437554_)))))
                            ((or (##eq? (##car _g437561_) '#!key)
                                 (##eq? (##car _g437561_) '#!rest))
                             (##apply keyword-dispatch
                                      _g437556_
                                      _g437555_
                                      _g437558_))
                            (else (_g437559_ (##cdr _g437561_) _g437561_))))
                    (##apply gxc#apply-push-match-vars__%
                             _g437556_
                             (symbolic-table-ref _g437556_ 'vars: absent-value)
                             (symbolic-table-ref _g437556_ 'K: absent-value)
                             (if (##eq? _g437558_ '#!missing-argument)
                                 _g437557_
                                 (##cons _g437558_ _g437557_)))))))
      _g437555_))
  (define gxc#apply-push-match-vars
    (lambda _%$%args434360434390%_
      (gxc#apply-push-match-vars__@ '#(K: vars:) _%$%args434360434390%_)))
  (define gxc#current-annotation-optimizer (make-parameter '()))
  (define gxc#optimize-annotation%
    (lambda (_%self434270%_ _%stx434271%_)
      (let* ((_%__stx434443434444%_ _%stx434271%_)
             (_%$%g434274434291%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx434443434444%_)))))
        (let ((_%__kont434445434446%_
               (lambda (_%$%g434276434327%_ _%$%g434277434328%_)
                 (let ((_%ann434344%_
                        (let () (##fast-call gx#stx-e _%$%g434277434328%_))))
                   (let ((__tmp437566
                          (lambda ()
                            (let ((_%$e434347%_ _%ann434344%_))
                              (if (eq? '@match _%$e434347%_)
                                  (if (memq '@no-optimize-match
                                            (let ()
                                              (declare (not safe))
                                              (gxc#current-annotation-optimizer)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g434276434327%_))
                                      (let ()
                                        (let ()
                                          (declare (not safe))
                                          (gxc#verbose
                                           '"Optimizing match expansion"))
                                        (gxc#optimize-match
                                         _%$%g434276434327%_)))
                                  (if (eq? '@syntax-case _%$e434347%_)
                                      (if (memq '@no-optimize-syntax-case
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#current-annotation-optimizer)))
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__0
                                             _%$%g434276434327%_))
                                          (let ()
                                            (let ()
                                              (declare (not safe))
                                              (gxc#verbose
                                               '"Optimizing syntax-case expansion"))
                                            (gxc#optimize-syntax-case
                                             _%$%g434276434327%_)))
                                      (let ()
                                        (##fast-call
                                         gxc#compile-e__0
                                         _%$%g434276434327%_)))))))
                         (__tmp437565
                          (cons _%ann434344%_
                                (let ()
                                  (declare (not safe))
                                  (gxc#current-annotation-optimizer)))))
                     (##fast-call
                      call-with-parameters__1
                      __tmp437566
                      gxc#current-annotation-optimizer
                      __tmp437565)))))
              (_%__kont434447434448%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self434270%_
                    _%stx434271%_)))))
          (let ((_%__match434468434469%_
                 (lambda (_%$%e434278434303%_
                          _%$%hd434279434306%_
                          _%$%tl434280434308%_
                          _%$%e434281434311%_
                          _%$%hd434282434314%_
                          _%$%tl434283434316%_
                          _%$%e434284434319%_
                          _%$%hd434285434322%_
                          _%$%tl434286434324%_)
                   (let ((_%$%g434276434327%_ _%$%hd434285434322%_)
                         (_%$%g434277434328%_ _%$%hd434282434314%_))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%g434277434328%_))
                         (_%__kont434445434446%_
                          _%$%g434276434327%_
                          _%$%g434277434328%_)
                         (_%__kont434447434448%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx434443434444%_))
                (let ((_%$%e434278434303%_
                       (let () (##fast-call gx#stx-e _%__stx434443434444%_))))
                  (let ((_%$%tl434280434308%_ (##cdr _%$%e434278434303%_))
                        (_%$%hd434279434306%_ (##car _%$%e434278434303%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl434280434308%_))
                        (let ((_%$%e434281434311%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl434280434308%_))))
                          (let ((_%$%tl434283434316%_
                                 (##cdr _%$%e434281434311%_))
                                (_%$%hd434282434314%_
                                 (##car _%$%e434281434311%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl434283434316%_))
                                (let ((_%$%e434284434319%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl434283434316%_))))
                                  (let ((_%$%tl434286434324%_
                                         (##cdr _%$%e434284434319%_))
                                        (_%$%hd434285434322%_
                                         (##car _%$%e434284434319%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl434286434324%_))
                                        (_%__match434468434469%_
                                         _%$%e434278434303%_
                                         _%$%hd434279434306%_
                                         _%$%tl434280434308%_
                                         _%$%e434281434311%_
                                         _%$%hd434282434314%_
                                         _%$%tl434283434316%_
                                         _%$%e434284434319%_
                                         _%$%hd434285434322%_
                                         _%$%tl434286434324%_)
                                        (_%__kont434447434448%_))))
                                (_%__kont434447434448%_))))
                        (_%__kont434447434448%_))))
                (_%__kont434447434448%_)))))))
  (define gxc#optimize-match
    (lambda (_%stx433571%_)
      (let* ((_%$%g433573433603%_
              (lambda (_%$%g433574433600%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g433574433600%_))))
             (_%$%g433572434267%_
              (lambda (_%$%g433574433606%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g433574433606%_))
                    (let ((_%$%e433578433608%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g433574433606%_))))
                      (let ((_%$%hd433579433611%_ (##car _%$%e433578433608%_))
                            (_%$%tl433580433613%_ (##cdr _%$%e433578433608%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd433579433611%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd433579433611%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl433580433613%_))
                                    (let ((_%$%e433581433616%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl433580433613%_))))
                                      (let ((_%$%hd433582433619%_
                                             (##car _%$%e433581433616%_))
                                            (_%$%tl433583433621%_
                                             (##cdr _%$%e433581433616%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd433582433619%_))
                                            (let ((_%$%e433584433624%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd433582433619%_))))
                                              (let ((_%$%hd433585433627%_
                                                     (##car _%$%e433584433624%_))
                                                    (_%$%tl433586433629%_
                                                     (##cdr _%$%e433584433624%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd433585433627%_))
                                                    (let ((_%$%e433587433632%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd433585433627%_))))
                                                      (let ((_%$%hd433588433635%_
                                                             (##car _%$%e433587433632%_))
                                                            (_%$%tl433589433637%_
                                                             (##cdr _%$%e433587433632%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd433588433635%_))
                                                            (let ((_%$%e433590433640%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd433588433635%_))))
                      (let ((_%$%hd433591433643%_ (##car _%$%e433590433640%_))
                            (_%$%tl433592433645%_ (##cdr _%$%e433590433640%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl433592433645%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl433589433637%_))
                                (let ((_%$%e433593433648%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl433589433637%_))))
                                  (let ((_%$%hd433594433651%_
                                         (##car _%$%e433593433648%_))
                                        (_%$%tl433595433653%_
                                         (##cdr _%$%e433593433648%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl433595433653%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl433586433629%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl433583433621%_))
                                                (let ((_%$%e433596433656%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl433583433621%_))))
                                                  (let ((_%$%hd433597433659%_
                                                         (##car _%$%e433596433656%_))
                                                        (_%$%tl433598433661%_
                                                         (##cdr _%$%e433596433656%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl433598433661%_))
                                                        (let _%lp433690%_ ((_%body433692%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd433597433659%_)
                                   (_%negation433693%_
                                    (cons _%$%hd433591433643%_
                                          _%$%hd433594433651%_))
                                   (_%clauses433694%_ '())
                                   (_%konts433695%_ '()))
                  (let* ((_%__stx434651434652%_ _%body433692%_)
                         (_%$%g433698433738%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx434651434652%_)))))
                    (let ((_%__kont434653434654%_
                           (lambda (_%$%g433700434068%_)
                             (let* ((_%__stx434587434588%_ _%$%g433700434068%_)
                                    (_%$%g434082434112%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx434587434588%_)))))
                               (let ((_%__kont434589434590%_
                                      (lambda (_%$%g434084434207%_
                                               _%$%g434085434208%_
                                               _%$%g434086434209%_)
                                        (if (null? _%clauses433694%_)
                                            (let* ((_%$%negation434233434240%_
                                                    _%negation433693%_)
                                                   (_%$%E434235434243%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%negation434233434240%_
                                                               '([E
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          .
                          negate])))
              '#!void))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$%K434236434249%_
                                                    (lambda (_%negate434246%_
                                                             _%E434247%_)
                                                      (let ((__tmp437567
                                                             (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cons (cons (cons _%E434247%_ '())
                                             (cons _%negate434246%_ '()))
                                       '())
                                 (cons (cons '%#let-values
                                             (cons (cons (cons (cons _%$%g434086434209%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())
                       (cons (let ()
                               (##fast-call
                                gxc#compile-e__0
                                _%$%g434085434208%_))
                             '()))
                 '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (cons _%$%g434084434207%_
                                                         '())))
                                       '())))))
                (##fast-call
                 gxc#xform-wrap-source
                 __tmp437567
                 _%stx433571%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%negation434233434240%_)
                                                  (let ((_%$%hd434237434252%_
                                                         (##car _%$%negation434233434240%_))
                                                        (_%$%tl434238434254%_
                                                         (##cdr _%$%negation434233434240%_)))
                                                    (let* ((_%E434257%_
                                                            _%$%hd434237434252%_)
                                                           (_%negate434259%_
                                                            _%$%tl434238434254%_))
                                                      (declare (not safe))
                                                      (_%$%K434236434249%_
                                                       _%negate434259%_
                                                       _%E434257%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E434235434243%_))))
                                            (gxc#optimize-match-body
                                             _%stx433571%_
                                             _%negation433693%_
                                             (cons (cons '#f
                                                         (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                       (cons '() (cons _%$%g434084434207%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   _%clauses433694%_)
                                             (cons (cons _%$%g434086434209%_
                                                         (let ()
                                                           (##fast-call
                                                            gxc#compile-e__0
                                                            _%$%g434085434208%_)))
                                                   _%konts433695%_)))))
                                     (_%__kont434591434592%_
                                      (lambda ()
                                        (let* ((_%$%negation434118434125%_
                                                _%negation433693%_)
                                               (_%$%E434120434128%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%negation434118434125%_
                                                           '([E . negate])))
                                                  '#!void))
                                               (_%$%K434121434134%_
                                                (lambda (_%negate434131%_
                                                         _%E434132%_)
                                                  (let ((__tmp437568
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%E434132%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%negate434131%_ '()))
                                   '())
                             (cons _%$%g433700434068%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     gxc#xform-wrap-source
                                                     __tmp437568
                                                     _%stx433571%_)))))
                                          (if (pair? _%$%negation434118434125%_)
                                              (let ((_%$%hd434122434137%_
                                                     (##car _%$%negation434118434125%_))
                                                    (_%$%tl434123434139%_
                                                     (##cdr _%$%negation434118434125%_)))
                                                (let* ((_%E434142%_
                                                        _%$%hd434122434137%_)
                                                       (_%negate434144%_
                                                        _%$%tl434123434139%_))
                                                  (declare (not safe))
                                                  (_%$%K434121434134%_
                                                   _%negate434144%_
                                                   _%E434142%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E434120434128%_)))))))
                                 (let ((_%$%g434081434146%_
                                        (lambda ()
                                          (if (null? _%clauses433694%_)
                                              (let ()
                                                (declare (not safe))
                                                (_%__kont434591434592%_))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g434082434112%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx434587434588%_))
                                       (let ((_%$%e434087434151%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx434587434588%_))))
                                         (let ((_%$%tl434089434156%_
                                                (##cdr _%$%e434087434151%_))
                                               (_%$%hd434088434154%_
                                                (##car _%$%e434087434151%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd434088434154%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#let-values
                                                      _%$%hd434088434154%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl434089434156%_))
                                                       (let ((_%$%e434090434159%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl434089434156%_))))
                 (let ((_%$%tl434092434164%_ (##cdr _%$%e434090434159%_))
                       (_%$%hd434091434162%_ (##car _%$%e434090434159%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd434091434162%_))
                       (let ((_%$%e434093434167%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd434091434162%_))))
                         (let ((_%$%tl434095434172%_
                                (##cdr _%$%e434093434167%_))
                               (_%$%hd434094434170%_
                                (##car _%$%e434093434167%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd434094434170%_))
                               (let ((_%$%e434096434175%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd434094434170%_))))
                                 (let ((_%$%tl434098434180%_
                                        (##cdr _%$%e434096434175%_))
                                       (_%$%hd434097434178%_
                                        (##car _%$%e434096434175%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd434097434178%_))
                                       (let ((_%$%e434099434183%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd434097434178%_))))
                                         (let ((_%$%tl434101434188%_
                                                (##cdr _%$%e434099434183%_))
                                               (_%$%hd434100434186%_
                                                (##car _%$%e434099434183%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl434101434188%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl434098434180%_))
                                                   (let ((_%$%e434102434191%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl434098434180%_))))
                                                     (let ((_%$%tl434104434196%_
                                                            (##cdr _%$%e434102434191%_))
                                                           (_%$%hd434103434194%_
                                                            (##car _%$%e434102434191%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl434104434196%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl434095434172%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl434092434164%_))
                           (let ((_%$%e434105434199%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl434092434164%_))))
                             (let ((_%$%tl434107434204%_
                                    (##cdr _%$%e434105434199%_))
                                   (_%$%hd434106434202%_
                                    (##car _%$%e434105434199%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl434107434204%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont434589434590%_
                                      _%$%hd434106434202%_
                                      _%$%hd434103434194%_
                                      _%$%hd434100434186%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g434081434146%_)))))
                           (let () (declare (not safe)) (_%$%g434081434146%_)))
                       (let () (declare (not safe)) (_%$%g434081434146%_)))
                   (let () (declare (not safe)) (_%$%g434081434146%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g434081434146%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g434081434146%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g434081434146%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g434081434146%_)))))
                       (let () (declare (not safe)) (_%$%g434081434146%_)))))
               (let () (declare (not safe)) (_%$%g434081434146%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g434081434146%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g434081434146%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g434081434146%_))))))))
                          (_%__kont434655434656%_
                           (lambda (_%$%g433710433799%_
                                    _%$%g433711433800%_
                                    _%$%g433712433801%_)
                             (let* ((_%__stx434471434472%_ _%$%g433711433800%_)
                                    (_%$%g433828433877%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx434471434472%_)))))
                               (let ((_%__kont434473434474%_
                                      (lambda (_%$%g433830434005%_
                                               _%$%g433831434006%_
                                               _%$%g433832434007%_)
                                        (let ((__tmp437570
                                               (cons (cons _%$%g433712433801%_
                                                           (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#datum->syntax__0 '#f '%#lambda))
                         (cons '() (cons _%$%g433830434005%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%clauses433694%_))
                                              (__tmp437569
                                               (cons (cons _%$%g433832434007%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__0
                                                              _%$%g433831434006%_)))
                                                     _%konts433695%_)))
                                          (declare (not safe))
                                          (_%lp433690%_
                                           _%$%g433710433799%_
                                           _%negation433693%_
                                           __tmp437570
                                           __tmp437569))))
                                     (_%__kont434475434476%_
                                      (lambda (_%$%g433863433906%_)
                                        (let ((__tmp437571
                                               (cons _%$%g433712433801%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-e__0
                                                        _%$%g433863433906%_)))))
                                          (declare (not safe))
                                          (_%lp433690%_
                                           _%$%g433710433799%_
                                           __tmp437571
                                           _%clauses433694%_
                                           _%konts433695%_)))))
                                 (let ((_%__match434564434565%_
                                        (lambda (_%$%e433864433882%_
                                                 _%$%hd433865433885%_
                                                 _%$%tl433866433887%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd433865433885%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl433866433887%_))
                                                  (let ((_%$%e433867433890%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl433866433887%_))))
                                                    (let ((_%$%tl433869433895%_
                                                           (##cdr _%$%e433867433890%_))
                                                          (_%$%hd433868433893%_
                                                           (##car _%$%e433867433890%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd433868433893%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '@match-else
                         _%$%hd433868433893%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl433869433895%_))
                          (let ((_%$%e433870433898%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl433869433895%_))))
                            (let ((_%$%tl433872433903%_
                                   (##cdr _%$%e433870433898%_))
                                  (_%$%hd433871433901%_
                                   (##car _%$%e433870433898%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl433872433903%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont434475434476%_
                                     _%$%hd433871433901%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g433828433877%_)))))
                          (let () (declare (not safe)) (_%$%g433828433877%_)))
                      (let () (declare (not safe)) (_%$%g433828433877%_)))
                  (let () (declare (not safe)) (_%$%g433828433877%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g433828433877%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g433828433877%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx434471434472%_))
                                       (let ((_%$%e433833433925%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx434471434472%_))))
                                         (let ((_%$%tl433835433930%_
                                                (##cdr _%$%e433833433925%_))
                                               (_%$%hd433834433928%_
                                                (##car _%$%e433833433925%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd433834433928%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#lambda
                                                      _%$%hd433834433928%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl433835433930%_))
                                                       (let ((_%$%e433836433933%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl433835433930%_))))
                 (let ((_%$%tl433838433938%_ (##cdr _%$%e433836433933%_))
                       (_%$%hd433837433936%_ (##car _%$%e433836433933%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%hd433837433936%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl433838433938%_))
                           (let ((_%$%e433839433941%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl433838433938%_))))
                             (let ((_%$%tl433841433946%_
                                    (##cdr _%$%e433839433941%_))
                                   (_%$%hd433840433944%_
                                    (##car _%$%e433839433941%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd433840433944%_))
                                   (let ((_%$%e433842433949%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd433840433944%_))))
                                     (let ((_%$%tl433844433954%_
                                            (##cdr _%$%e433842433949%_))
                                           (_%$%hd433843433952%_
                                            (##car _%$%e433842433949%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd433843433952%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#let-values
                                                  _%$%hd433843433952%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl433844433954%_))
                                                   (let ((_%$%e433845433957%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl433844433954%_))))
                                                     (let ((_%$%tl433847433962%_
                                                            (##cdr _%$%e433845433957%_))
                                                           (_%$%hd433846433960%_
                                                            (##car _%$%e433845433957%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd433846433960%_))
                                                           (let ((_%$%e433848433965%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd433846433960%_))))
                     (let ((_%$%tl433850433970%_ (##cdr _%$%e433848433965%_))
                           (_%$%hd433849433968%_ (##car _%$%e433848433965%_)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%hd433849433968%_))
                           (let ((_%$%e433851433973%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%hd433849433968%_))))
                             (let ((_%$%tl433853433978%_
                                    (##cdr _%$%e433851433973%_))
                                   (_%$%hd433852433976%_
                                    (##car _%$%e433851433973%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd433852433976%_))
                                   (let ((_%$%e433854433981%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd433852433976%_))))
                                     (let ((_%$%tl433856433986%_
                                            (##cdr _%$%e433854433981%_))
                                           (_%$%hd433855433984%_
                                            (##car _%$%e433854433981%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl433856433986%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl433853433978%_))
                                               (let ((_%$%e433857433989%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl433853433978%_))))
                                                 (let ((_%$%tl433859433994%_
                                                        (##cdr _%$%e433857433989%_))
                                                       (_%$%hd433858433992%_
                                                        (##car _%$%e433857433989%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl433859433994%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl433850433970%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl433847433962%_))
                       (let ((_%$%e433860433997%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl433847433962%_))))
                         (let ((_%$%tl433862434002%_
                                (##cdr _%$%e433860433997%_))
                               (_%$%hd433861434000%_
                                (##car _%$%e433860433997%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl433862434002%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl433841433946%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%__kont434473434474%_
                                      _%$%hd433861434000%_
                                      _%$%hd433858433992%_
                                      _%$%hd433855433984%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g433828433877%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g433828433877%_)))))
                       (let () (declare (not safe)) (_%$%g433828433877%_)))
                   (let () (declare (not safe)) (_%$%g433828433877%_)))
               (let () (declare (not safe)) (_%$%g433828433877%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g433828433877%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g433828433877%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g433828433877%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g433828433877%_)))))
                   (let () (declare (not safe)) (_%$%g433828433877%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g433828433877%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g433828433877%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g433828433877%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g433828433877%_)))))
                           (let () (declare (not safe)) (_%$%g433828433877%_)))
                       (let () (declare (not safe)) (_%$%g433828433877%_)))))
               (let () (declare (not safe)) (_%$%g433828433877%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__match434564434565%_
                                                      _%$%e433833433925%_
                                                      _%$%hd433834433928%_
                                                      _%$%tl433835433930%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g433828433877%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g433828433877%_)))))))))
                      (let ((_%__match434692434693%_
                             (lambda (_%$%e433713433743%_
                                      _%$%hd433714433746%_
                                      _%$%tl433715433748%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#let-values
                                      _%$%hd433714433746%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl433715433748%_))
                                       (let ((_%$%e433716433751%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl433715433748%_))))
                                         (let ((_%$%tl433718433756%_
                                                (##cdr _%$%e433716433751%_))
                                               (_%$%hd433717433754%_
                                                (##car _%$%e433716433751%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd433717433754%_))
                                               (let ((_%$%e433719433759%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd433717433754%_))))
                                                 (let ((_%$%tl433721433764%_
                                                        (##cdr _%$%e433719433759%_))
                                                       (_%$%hd433720433762%_
                                                        (##car _%$%e433719433759%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd433720433762%_))
                                                       (let ((_%$%e433722433767%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd433720433762%_))))
                 (let ((_%$%tl433724433772%_ (##cdr _%$%e433722433767%_))
                       (_%$%hd433723433770%_ (##car _%$%e433722433767%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd433723433770%_))
                       (let ((_%$%e433725433775%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd433723433770%_))))
                         (let ((_%$%tl433727433780%_
                                (##cdr _%$%e433725433775%_))
                               (_%$%hd433726433778%_
                                (##car _%$%e433725433775%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl433727433780%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl433724433772%_))
                                   (let ((_%$%e433728433783%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl433724433772%_))))
                                     (let ((_%$%tl433730433788%_
                                            (##cdr _%$%e433728433783%_))
                                           (_%$%hd433729433786%_
                                            (##car _%$%e433728433783%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl433730433788%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl433721433764%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl433718433756%_))
                                                   (let ((_%$%e433731433791%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl433718433756%_))))
                                                     (let ((_%$%tl433733433796%_
                                                            (##cdr _%$%e433731433791%_))
                                                           (_%$%hd433732433794%_
                                                            (##car _%$%e433731433791%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl433733433796%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont434655434656%_
                                                              _%$%hd433732433794%_
                                                              _%$%hd433729433786%_
                                                              _%$%hd433726433778%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g433698433738%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g433698433738%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g433698433738%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g433698433738%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g433698433738%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g433698433738%_)))))
                       (let () (declare (not safe)) (_%$%g433698433738%_)))))
               (let () (declare (not safe)) (_%$%g433698433738%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g433698433738%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g433698433738%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g433698433738%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx434651434652%_))
                            (let ((_%$%e433701434044%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx434651434652%_))))
                              (let ((_%$%tl433703434049%_
                                     (##cdr _%$%e433701434044%_))
                                    (_%$%hd433702434047%_
                                     (##car _%$%e433701434044%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd433702434047%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#begin-annotation
                                           _%$%hd433702434047%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl433703434049%_))
                                            (let ((_%$%e433704434052%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl433703434049%_))))
                                              (let ((_%$%tl433706434057%_
                                                     (##cdr _%$%e433704434052%_))
                                                    (_%$%hd433705434055%_
                                                     (##car _%$%e433704434052%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd433705434055%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '@match-body
                                                           _%$%hd433705434055%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl433706434057%_))
                                                            (let ((_%$%e433707434060%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl433706434057%_))))
                      (let ((_%$%tl433709434065%_ (##cdr _%$%e433707434060%_))
                            (_%$%hd433708434063%_ (##car _%$%e433707434060%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl433709434065%_))
                            (let ()
                              (declare (not safe))
                              (_%__kont434653434654%_ _%$%hd433708434063%_))
                            (let ()
                              (declare (not safe))
                              (_%$%g433698433738%_)))))
                    (let () (declare (not safe)) (_%$%g433698433738%_)))
                (let () (declare (not safe)) (_%$%g433698433738%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g433698433738%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g433698433738%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match434692434693%_
                                           _%$%e433701434044%_
                                           _%$%hd433702434047%_
                                           _%$%tl433703434049%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g433698433738%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g433698433738%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g433573433603%_ _%$%g433574433606%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g433573433603%_
                                                   _%$%g433574433606%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g433573433603%_
                                               _%$%g433574433606%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g433573433603%_
                                           _%$%g433574433606%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g433573433603%_ _%$%g433574433606%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g433573433603%_ _%$%g433574433606%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g433573433603%_ _%$%g433574433606%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g433573433603%_
                                                       _%$%g433574433606%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g433573433603%_
                                               _%$%g433574433606%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g433573433603%_
                                       _%$%g433574433606%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g433573433603%_ _%$%g433574433606%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g433573433603%_ _%$%g433574433606%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g433573433603%_ _%$%g433574433606%_))))))
        (declare (not safe))
        (_%$%g433572434267%_ _%stx433571%_))))
  (define gxc#optimize-match-body
    (lambda (_%stx433282%_
             _%negation433283%_
             _%clauses433284%_
             _%konts433285%_)
      (letrec ((_%push-variables433287%_
                (lambda (_%clause433531%_ _%kont433532%_)
                  (let ((_%$%clause433533433543%_ _%clause433531%_)
                        (_%$%kont433534433544%_ _%kont433532%_))
                    (let* ((_%$%E433536433547%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause433533433543%_
                                       _%$%kont433534433544%_
                                       '([clause-name . clause-lambda]
                                         [K . _])))
                              '#!void))
                           (_%$%K433537433554%_
                            (lambda (_%clause-lambda433550%_
                                     _%clause-name433551%_
                                     _%K433552%_)
                              (cons _%clause-name433551%_
                                    (gxc#apply-push-match-vars__%
                                     '#f
                                     '()
                                     _%K433552%_
                                     _%clause-lambda433550%_)))))
                      (if (pair? _%$%clause433533433543%_)
                          (let ((_%$%hd433540433557%_
                                 (##car _%$%clause433533433543%_))
                                (_%$%tl433541433559%_
                                 (##cdr _%$%clause433533433543%_)))
                            (let* ((_%clause-name433562%_ _%$%hd433540433557%_)
                                   (_%clause-lambda433564%_
                                    _%$%tl433541433559%_))
                              (if (pair? _%$%kont433534433544%_)
                                  (let* ((_%$%hd433538433566%_
                                          (##car _%$%kont433534433544%_))
                                         (_%K433569%_ _%$%hd433538433566%_))
                                    (declare (not safe))
                                    (_%$%K433537433554%_
                                     _%clause-lambda433564%_
                                     _%clause-name433562%_
                                     _%K433569%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E433536433547%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E433536433547%_)))))))
               (_%start-match433288%_
                (lambda (_%kont433465%_)
                  (let* ((_%$%g433467433483%_
                          (lambda (_%$%g433468433480%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g433468433480%_))))
                         (_%$%g433466433528%_
                          (lambda (_%$%g433468433486%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g433468433486%_))
                                (let ((_%$%e433470433488%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g433468433486%_))))
                                  (let ((_%$%hd433471433491%_
                                         (##car _%$%e433470433488%_))
                                        (_%$%tl433472433493%_
                                         (##cdr _%$%e433470433488%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd433471433491%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd433471433491%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl433472433493%_))
                                                (let ((_%$%e433473433496%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl433472433493%_))))
                                                  (let ((_%$%hd433474433499%_
                                                         (##car _%$%e433473433496%_))
                                                        (_%$%tl433475433501%_
                                                         (##cdr _%$%e433473433496%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd433474433499%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl433475433501%_))
                                                            (let ((_%$%e433476433504%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl433475433501%_))))
                      (let ((_%$%hd433477433507%_ (##car _%$%e433476433504%_))
                            (_%$%tl433478433509%_ (##cdr _%$%e433476433504%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl433478433509%_))
                            _%$%hd433477433507%_
                            (let ()
                              (declare (not safe))
                              (_%$%g433467433483%_ _%$%g433468433486%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g433467433483%_ _%$%g433468433486%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g433467433483%_ _%$%g433468433486%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g433467433483%_
                                                   _%$%g433468433486%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g433467433483%_
                                               _%$%g433468433486%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g433467433483%_
                                           _%$%g433468433486%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g433467433483%_
                                   _%$%g433468433486%_))))))
                    (declare (not safe))
                    (_%$%g433466433528%_ _%kont433465%_))))
               (_%match-body433289%_
                (lambda (_%blocks433364%_)
                  (let* ((_%$%blocks433365433374%_ _%blocks433364%_)
                         (_%$%E433367433377%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%blocks433365433374%_
                                     '([[#f . start] . rest])))
                            '#!void))
                         (_%$%K433368433448%_
                          (lambda (_%rest433380%_ _%start433381%_)
                            (let _%lp433383%_ ((_%rest433385%_ _%rest433380%_)
                                               (_%body433386%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%start-match433288%_
                                                   _%start433381%_))))
                              (let* ((_%$%rest433387433395%_ _%rest433385%_)
                                     (_%$%else433389433403%_
                                      (lambda () _%body433386%_))
                                     (_%$%K433391433436%_
                                      (lambda (_%rest433406%_ _%block433407%_)
                                        (let* ((_%$%block433408433415%_
                                                _%block433407%_)
                                               (_%$%E433410433418%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%block433408433415%_
                                                           '([K . kont])))
                                                  '#!void))
                                               (_%$%K433411433424%_
                                                (lambda (_%kont433421%_
                                                         _%K433422%_)
                                                  (let ((__tmp437572
                                                         (cons '%#let-values
                                                               (cons (cons (cons (cons _%K433422%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                               '())
                                         (cons _%kont433421%_ '()))
                                   '())
                             (cons _%body433386%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%lp433383%_
                                                     _%rest433406%_
                                                     __tmp437572)))))
                                          (if (pair? _%$%block433408433415%_)
                                              (let ((_%$%hd433412433427%_
                                                     (##car _%$%block433408433415%_))
                                                    (_%$%tl433413433429%_
                                                     (##cdr _%$%block433408433415%_)))
                                                (let* ((_%K433432%_
                                                        _%$%hd433412433427%_)
                                                       (_%kont433434%_
                                                        _%$%tl433413433429%_))
                                                  (declare (not safe))
                                                  (_%$%K433411433424%_
                                                   _%kont433434%_
                                                   _%K433432%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E433410433418%_)))))))
                                (if (pair? _%$%rest433387433395%_)
                                    (let ((_%$%hd433392433439%_
                                           (##car _%$%rest433387433395%_))
                                          (_%$%tl433393433441%_
                                           (##cdr _%$%rest433387433395%_)))
                                      (let* ((_%block433444%_
                                              _%$%hd433392433439%_)
                                             (_%rest433446%_
                                              _%$%tl433393433441%_))
                                        (declare (not safe))
                                        (_%$%K433391433436%_
                                         _%rest433446%_
                                         _%block433444%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else433389433403%_))))))))
                    (if (pair? _%$%blocks433365433374%_)
                        (let ((_%$%hd433369433451%_
                               (##car _%$%blocks433365433374%_))
                              (_%$%tl433370433453%_
                               (##cdr _%$%blocks433365433374%_)))
                          (if (pair? _%$%hd433369433451%_)
                              (let ((_%$%hd433371433456%_
                                     (##car _%$%hd433369433451%_))
                                    (_%$%tl433372433458%_
                                     (##cdr _%$%hd433369433451%_)))
                                (if (##eq? _%$%hd433371433456%_ '#f)
                                    (let* ((_%start433461%_
                                            _%$%tl433372433458%_)
                                           (_%rest433463%_
                                            _%$%tl433370433453%_))
                                      (declare (not safe))
                                      (_%$%K433368433448%_
                                       _%rest433463%_
                                       _%start433461%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%E433367433377%_))))
                              (let ()
                                (declare (not safe))
                                (_%$%E433367433377%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E433367433377%_)))))))
        (let ((__tmp437574
               (lambda ()
                 (let* ((_%clauses433292%_
                         (map _%push-variables433287%_
                              _%clauses433284%_
                              _%konts433285%_))
                        (_%blocks433294%_
                         (gxc#optimize-match-basic-blocks _%clauses433292%_))
                        (_%blocks433296%_
                         (gxc#optimize-match-fold-basic-blocks
                          _%blocks433294%_))
                        (_%body433298%_
                         (let ()
                           (declare (not safe))
                           (_%match-body433289%_ _%blocks433296%_)))
                        (_%bind433332%_
                         (map (lambda (_%$%e433299433301%_)
                                (let* ((_%$%$%e433299433303433310%_
                                        _%$%e433299433301%_)
                                       (_%$%E433305433314%_
                                        (lambda ()
                                          (let ()
                                            (declare (not safe))
                                            (error '"No clause matching"
                                                   _%$%$%e433299433303433310%_
                                                   '([K . kont])))
                                          '#!void))
                                       (_%$%K433306433320%_
                                        (lambda (_%kont433317%_ _%K433318%_)
                                          (cons (cons _%K433318%_ '())
                                                (cons _%kont433317%_ '())))))
                                  (if (pair? _%$%$%e433299433303433310%_)
                                      (let ((_%$%hd433307433323%_
                                             (##car _%$%$%e433299433303433310%_))
                                            (_%$%tl433308433325%_
                                             (##cdr _%$%$%e433299433303433310%_)))
                                        (let* ((_%K433328%_
                                                _%$%hd433307433323%_)
                                               (_%kont433330%_
                                                _%$%tl433308433325%_))
                                          (declare (not safe))
                                          (_%$%K433306433320%_
                                           _%kont433330%_
                                           _%K433328%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E433305433314%_)))))
                              _%konts433285%_))
                        (_%negate433361%_
                         (let* ((_%$%negation433333433340%_ _%negation433283%_)
                                (_%$%E433335433343%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (error '"No clause matching"
                                            _%$%negation433333433340%_
                                            '([K . kont])))
                                   '#!void))
                                (_%$%K433336433349%_
                                 (lambda (_%kont433346%_ _%K433347%_)
                                   (cons (cons _%K433347%_ '())
                                         (cons _%kont433346%_ '())))))
                           (if (pair? _%$%negation433333433340%_)
                               (let ((_%$%hd433337433352%_
                                      (##car _%$%negation433333433340%_))
                                     (_%$%tl433338433354%_
                                      (##cdr _%$%negation433333433340%_)))
                                 (let* ((_%K433357%_ _%$%hd433337433352%_)
                                        (_%kont433359%_ _%$%tl433338433354%_))
                                   (declare (not safe))
                                   (_%$%K433336433349%_
                                    _%kont433359%_
                                    _%K433357%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%E433335433343%_)))))
                        (__tmp437575
                         (cons '%#let-values
                               (cons (cons _%negate433361%_ '())
                                     (cons (cons '%#let-values
                                                 (cons _%bind433332%_
                                                       (cons _%body433298%_
                                                             '())))
                                           '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp437575
                    _%stx433282%_))))
              (__tmp437573
               (let ((__obj437538
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj437538))
                 __obj437538)))
          (##fast-call
           call-with-parameters__1
           __tmp437574
           gx#current-expander-context
           __tmp437573)))))
  (define gxc#optimize-match-basic-blocks
    (lambda (_%clauses433242%_)
      (let _%lp433244%_ ((_%rest433246%_ _%clauses433242%_)
                         (_%blocks433247%_ '()))
        (let* ((_%$%rest433248433256%_ _%rest433246%_)
               (_%$%else433250433264%_ (lambda () (reverse _%blocks433247%_)))
               (_%$%K433252433270%_
                (lambda (_%rest433267%_ _%clause433268%_)
                  (let ((__tmp437576
                         (gxc#optimize-match-lift-basic-blocks
                          _%clause433268%_
                          _%blocks433247%_)))
                    (declare (not safe))
                    (_%lp433244%_ _%rest433267%_ __tmp437576)))))
          (if (pair? _%$%rest433248433256%_)
              (let ((_%$%hd433253433273%_ (##car _%$%rest433248433256%_))
                    (_%$%tl433254433275%_ (##cdr _%$%rest433248433256%_)))
                (let* ((_%clause433278%_ _%$%hd433253433273%_)
                       (_%rest433280%_ _%$%tl433254433275%_))
                  (declare (not safe))
                  (_%$%K433252433270%_ _%rest433280%_ _%clause433278%_)))
              (let () (declare (not safe)) (_%$%else433250433264%_)))))))
  (define gxc#optimize-match-lift-basic-blocks
    (lambda (_%clause432590%_ _%blocks432591%_)
      (letrec ((_%bind->args432593%_
                (lambda (_%bind433237%_)
                  (let ((__tmp437577
                         (lambda (_%b433239%_ _%r433240%_)
                           (cons (cons '%#ref (cons (car _%b433239%_) '()))
                                 _%r433240%_))))
                    (##fast-call foldl__0 __tmp437577 '() _%bind433237%_))))
               (_%create-block432594%_
                (lambda (_%body433185%_
                         _%let-bind433186%_
                         _%bind433187%_
                         _%assert433188%_)
                  (let* ((_%id433190%_
                          (let ((__tmp437578 (##gensym '__match)))
                            (##fast-call make-symbol__0 __tmp437578)))
                         (_%id433192%_
                          (let ()
                            (##fast-call
                             gx#core-quote-syntax__0
                             _%id433190%_)))
                         (_%_433194%_
                          (let ()
                            (##fast-call
                             gxc#compile-bind-runtime!
                             _%id433192%_)))
                         (_%block433196%_
                          (cons _%id433192%_
                                (cons _%body433185%_
                                      (cons _%bind433187%_
                                            (cons _%assert433188%_ '())))))
                         (_%continue433198%_
                          (cons '%#call
                                (cons (cons '%#ref (cons _%id433192%_ '()))
                                      (let ()
                                        (declare (not safe))
                                        (_%bind->args432593%_
                                         _%bind433187%_)))))
                         (_%continue433234%_
                          (if (null? _%let-bind433186%_)
                              _%continue433198%_
                              (let ((_%locals433232%_
                                     (map (lambda (_%$%e433199433201%_)
                                            (let* ((_%$%$%e433199433203433210%_
                                                    _%$%e433199433201%_)
                                                   (_%$%E433205433214%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (error '"No clause matching"
                                                               _%$%$%e433199433203433210%_
                                                               '([id . expr])))
                                                      '#!void))
                                                   (_%$%K433206433220%_
                                                    (lambda (_%expr433217%_
                                                             _%id433218%_)
                                                      (cons (cons _%id433218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%expr433217%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if (pair? _%$%$%e433199433203433210%_)
                                                  (let ((_%$%hd433207433223%_
                                                         (##car _%$%$%e433199433203433210%_))
                                                        (_%$%tl433208433225%_
                                                         (##cdr _%$%$%e433199433203433210%_)))
                                                    (let* ((_%id433228%_
                                                            _%$%hd433207433223%_)
                                                           (_%expr433230%_
                                                            _%$%tl433208433225%_))
                                                      (declare (not safe))
                                                      (_%$%K433206433220%_
                                                       _%expr433230%_
                                                       _%id433228%_)))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%E433205433214%_)))))
                                          _%let-bind433186%_)))
                                (cons '%#let-values
                                      (cons _%locals433232%_
                                            (cons _%continue433198%_ '())))))))
                    (values _%continue433234%_ _%block433196%_))))
               (_%basic-block432595%_
                (lambda (_%body432775%_ _%bind432776%_ _%assert432777%_)
                  (let* ((_%__stx434759434760%_ _%body432775%_)
                         (_%$%g432782432866%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx434759434760%_)))))
                    (let ((_%__kont434761434762%_
                           (lambda (_%$%g432784433121%_
                                    _%$%g432785433122%_
                                    _%$%g432786433123%_)
                             (let ((_g437579_
                                    (let ((__tmp437580
                                           (cons (cons _%$%g432786433123%_ '#t)
                                                 _%assert432777%_)))
                                      (declare (not safe))
                                      (_%create-block432594%_
                                       _%$%g432785433122%_
                                       '()
                                       _%bind432776%_
                                       __tmp437580))))
                               (begin
                                 #!void
                                 (let ((_%k-continue433141%_
                                        (##values-ref _g437579_ 0))
                                       (_%k-block433142%_
                                        (##values-ref _g437579_ 1)))
                                   (let* ((_%__stx434741434742%_
                                           _%$%g432784433121%_)
                                          (_%$%g433145433154%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%__stx434741434742%_)))))
                                     (let ((_%__kont434743434744%_
                                            (lambda ()
                                              (values (cons '%#if
                                                            (cons _%$%g432786433123%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%k-continue433141%_
                                (cons _%$%g432784433121%_ '()))))
              (cons _%k-block433142%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (_%__kont434745434746%_
                                            (lambda ()
                                              (let ((_g437581_
                                                     (let ((__tmp437582
                                                            (cons (cons _%$%g432786433123%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '#f)
                          _%assert432777%_)))
               (declare (not safe))
               (_%create-block432594%_
                _%$%g432784433121%_
                '()
                _%bind432776%_
                __tmp437582))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (begin
                                                  #!void
                                                  (let ((_%e-continue433161%_
                                                         (##values-ref
                                                          _g437581_
                                                          0))
                                                        (_%e-block433162%_
                                                         (##values-ref
                                                          _g437581_
                                                          1)))
                                                    (values (cons '%#if
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (cons _%$%g432786433123%_
                                (cons _%k-continue433141%_
                                      (cons _%e-continue433161%_ '()))))
                    (cons _%k-block433142%_
                          (cons _%e-block433162%_ '())))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx434741434742%_))
                                           (let ((_%$%e433147433169%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx434741434742%_))))
                                             (let ((_%$%tl433149433174%_
                                                    (##cdr _%$%e433147433169%_))
                                                   (_%$%hd433148433172%_
                                                    (##car _%$%e433147433169%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd433148433172%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#call
                                                          _%$%hd433148433172%_))
                                                       (_%__kont434743434744%_)
                                                       (_%__kont434745434746%_))
                                                   (_%__kont434745434746%_))))
                                           (_%__kont434745434746%_)))))))))
                          (_%__kont434763434764%_
                           (lambda () (values _%body432775%_ '())))
                          (_%__kont434767434768%_
                           (lambda (_%$%g432830432950%_
                                    _%$%g432831432951%_
                                    _%$%g432832432952%_)
                             (let* ((_%let-bind432987%_
                                     (map cons
                                          (let ((__tmp437583
                                                 (lambda (_%$%g432972432975%_
                                                          _%$%g432973432977%_)
                                                   (cons _%$%g432972432975%_
                                                         _%$%g432973432977%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp437583
                                             '()
                                             _%$%g432832432952%_))
                                          (let ((__tmp437584
                                                 (lambda (_%$%g432979432982%_
                                                          _%$%g432980432984%_)
                                                   (cons _%$%g432979432982%_
                                                         _%$%g432980432984%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp437584
                                             '()
                                             _%$%g432831432951%_))))
                                    (_g437585_
                                     (let ((__tmp437586
                                            (let ()
                                              (##fast-call
                                               foldl__0
                                               cons
                                               _%bind432776%_
                                               _%let-bind432987%_))))
                                       (declare (not safe))
                                       (_%create-block432594%_
                                        _%$%g432830432950%_
                                        _%let-bind432987%_
                                        __tmp437586
                                        _%assert432777%_))))
                               (begin
                                 #!void
                                 (let ((_%continue432989%_
                                        (##values-ref _g437585_ 0))
                                       (_%block432990%_
                                        (##values-ref _g437585_ 1)))
                                   (values _%continue432989%_
                                           (cons _%block432990%_ '())))))))
                          (_%__kont434771434772%_
                           (lambda () (values _%body432775%_ '()))))
                      (let* ((_%__match434850434851%_
                              (lambda (_%$%e432833432878%_
                                       _%$%hd432834432881%_
                                       _%$%tl432835432883%_
                                       _%$%e432836432886%_
                                       _%$%hd432837432889%_
                                       _%$%tl432838432891%_
                                       _%__splice434769434770%_
                                       _%$%target432839432894%_
                                       _%$%tl432841432896%_)
                                (letrec ((_%$%loop432842432899%_
                                          (lambda (_%$%hd432840432902%_
                                                   _%$%expr432846432904%_
                                                   _%$%id432847432905%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd432840432902%_))
                                                (let ((_%$%e432843432907%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd432840432902%_))))
                                                  (let ((_%$%lp-tl432845432912%_
                                                         (##cdr _%$%e432843432907%_))
                                                        (_%$%lp-hd432844432910%_
                                                         (##car _%$%e432843432907%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd432844432910%_))
                                                        (let ((_%$%e432850432915%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd432844432910%_))))
                  (let ((_%$%tl432852432920%_ (##cdr _%$%e432850432915%_))
                        (_%$%hd432851432918%_ (##car _%$%e432850432915%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd432851432918%_))
                        (let ((_%$%e432853432923%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd432851432918%_))))
                          (let ((_%$%tl432855432928%_
                                 (##cdr _%$%e432853432923%_))
                                (_%$%hd432854432926%_
                                 (##car _%$%e432853432923%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl432855432928%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl432852432920%_))
                                    (let ((_%$%e432856432931%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl432852432920%_))))
                                      (let ((_%$%tl432858432936%_
                                             (##cdr _%$%e432856432931%_))
                                            (_%$%hd432857432934%_
                                             (##car _%$%e432856432931%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl432858432936%_))
                                            (let ((__tmp437588
                                                   (cons _%$%hd432857432934%_
                                                         _%$%expr432846432904%_))
                                                  (__tmp437587
                                                   (cons _%$%hd432854432926%_
                                                         _%$%id432847432905%_)))
                                              (declare (not safe))
                                              (_%$%loop432842432899%_
                                               _%$%lp-tl432845432912%_
                                               __tmp437588
                                               __tmp437587))
                                            (_%__kont434771434772%_))))
                                    (_%__kont434771434772%_))
                                (_%__kont434771434772%_))))
                        (_%__kont434771434772%_))))
                (_%__kont434771434772%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id432849432940%_
                                                       (reverse _%$%id432847432905%_))
                                                      (_%$%expr432848432939%_
                                                       (reverse _%$%expr432846432904%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl432838432891%_))
                                                      (let ((_%$%e432859432942%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl432838432891%_))))
                                                        (let ((_%$%tl432861432947%_
                                                               (##cdr _%$%e432859432942%_))
                                                              (_%$%hd432860432945%_
                                                               (##car _%$%e432859432942%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl432861432947%_))
                      (_%__kont434767434768%_
                       _%$%hd432860432945%_
                       _%$%expr432848432939%_
                       _%$%id432849432940%_)
                      (_%__kont434771434772%_))))
              (_%__kont434771434772%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop432842432899%_
                                     _%$%target432839432894%_
                                     '()
                                     '())))))
                             (_%__match434826434827%_
                              (lambda (_%$%e432799432998%_
                                       _%$%hd432800433001%_
                                       _%$%tl432801433003%_
                                       _%$%e432802433006%_
                                       _%$%hd432803433009%_
                                       _%$%tl432804433011%_
                                       _%__splice434765434766%_
                                       _%$%target432805433014%_
                                       _%$%tl432807433016%_)
                                (letrec ((_%$%loop432808433019%_
                                          (lambda (_%$%hd432806433022%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd432806433022%_))
                                                (let ((_%$%e432809433025%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd432806433022%_))))
                                                  (let ((_%$%lp-tl432811433030%_
                                                         (##cdr _%$%e432809433025%_))
                                                        (_%$%lp-hd432810433028%_
                                                         (##car _%$%e432809433025%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%lp-hd432810433028%_))
                                                        (let ((_%$%e432812433033%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%lp-hd432810433028%_))))
                  (let ((_%$%tl432814433038%_ (##cdr _%$%e432812433033%_))
                        (_%$%hd432813433036%_ (##car _%$%e432812433033%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd432813433036%_))
                        (let ((_%$%e432815433041%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd432813433036%_))))
                          (let ((_%$%tl432817433046%_
                                 (##cdr _%$%e432815433041%_))
                                (_%$%hd432816433044%_
                                 (##car _%$%e432815433041%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl432817433046%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl432814433038%_))
                                    (let ((_%$%e432818433049%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl432814433038%_))))
                                      (let ((_%$%tl432820433054%_
                                             (##cdr _%$%e432818433049%_))
                                            (_%$%hd432819433052%_
                                             (##car _%$%e432818433049%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd432819433052%_))
                                            (let ((_%$%e432821433057%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd432819433052%_))))
                                              (let ((_%$%tl432823433062%_
                                                     (##cdr _%$%e432821433057%_))
                                                    (_%$%hd432822433060%_
                                                     (##car _%$%e432821433057%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd432822433060%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#ref
                                                           _%$%hd432822433060%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl432823433062%_))
                                                            (let ((_%$%e432824433065%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl432823433062%_))))
                      (let ((_%$%tl432826433070%_ (##cdr _%$%e432824433065%_))
                            (_%$%hd432825433068%_ (##car _%$%e432824433065%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl432826433070%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl432820433054%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop432808433019%_
                                   _%$%lp-tl432811433030%_))
                                (_%__match434850434851%_
                                 _%$%e432799432998%_
                                 _%$%hd432800433001%_
                                 _%$%tl432801433003%_
                                 _%$%e432802433006%_
                                 _%$%hd432803433009%_
                                 _%$%tl432804433011%_
                                 _%__splice434765434766%_
                                 _%$%target432805433014%_
                                 _%$%tl432807433016%_))
                            (_%__match434850434851%_
                             _%$%e432799432998%_
                             _%$%hd432800433001%_
                             _%$%tl432801433003%_
                             _%$%e432802433006%_
                             _%$%hd432803433009%_
                             _%$%tl432804433011%_
                             _%__splice434765434766%_
                             _%$%target432805433014%_
                             _%$%tl432807433016%_))))
                    (_%__match434850434851%_
                     _%$%e432799432998%_
                     _%$%hd432800433001%_
                     _%$%tl432801433003%_
                     _%$%e432802433006%_
                     _%$%hd432803433009%_
                     _%$%tl432804433011%_
                     _%__splice434765434766%_
                     _%$%target432805433014%_
                     _%$%tl432807433016%_))
                (_%__match434850434851%_
                 _%$%e432799432998%_
                 _%$%hd432800433001%_
                 _%$%tl432801433003%_
                 _%$%e432802433006%_
                 _%$%hd432803433009%_
                 _%$%tl432804433011%_
                 _%__splice434765434766%_
                 _%$%target432805433014%_
                 _%$%tl432807433016%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match434850434851%_
                                                     _%$%e432799432998%_
                                                     _%$%hd432800433001%_
                                                     _%$%tl432801433003%_
                                                     _%$%e432802433006%_
                                                     _%$%hd432803433009%_
                                                     _%$%tl432804433011%_
                                                     _%__splice434765434766%_
                                                     _%$%target432805433014%_
                                                     _%$%tl432807433016%_))))
                                            (_%__match434850434851%_
                                             _%$%e432799432998%_
                                             _%$%hd432800433001%_
                                             _%$%tl432801433003%_
                                             _%$%e432802433006%_
                                             _%$%hd432803433009%_
                                             _%$%tl432804433011%_
                                             _%__splice434765434766%_
                                             _%$%target432805433014%_
                                             _%$%tl432807433016%_))))
                                    (_%__match434850434851%_
                                     _%$%e432799432998%_
                                     _%$%hd432800433001%_
                                     _%$%tl432801433003%_
                                     _%$%e432802433006%_
                                     _%$%hd432803433009%_
                                     _%$%tl432804433011%_
                                     _%__splice434765434766%_
                                     _%$%target432805433014%_
                                     _%$%tl432807433016%_))
                                (_%__match434850434851%_
                                 _%$%e432799432998%_
                                 _%$%hd432800433001%_
                                 _%$%tl432801433003%_
                                 _%$%e432802433006%_
                                 _%$%hd432803433009%_
                                 _%$%tl432804433011%_
                                 _%__splice434765434766%_
                                 _%$%target432805433014%_
                                 _%$%tl432807433016%_))))
                        (_%__match434850434851%_
                         _%$%e432799432998%_
                         _%$%hd432800433001%_
                         _%$%tl432801433003%_
                         _%$%e432802433006%_
                         _%$%hd432803433009%_
                         _%$%tl432804433011%_
                         _%__splice434765434766%_
                         _%$%target432805433014%_
                         _%$%tl432807433016%_))))
                (_%__match434850434851%_
                 _%$%e432799432998%_
                 _%$%hd432800433001%_
                 _%$%tl432801433003%_
                 _%$%e432802433006%_
                 _%$%hd432803433009%_
                 _%$%tl432804433011%_
                 _%__splice434765434766%_
                 _%$%target432805433014%_
                 _%$%tl432807433016%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl432804433011%_))
                                                    (let ((_%$%e432827433074%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl432804433011%_))))
                                                      (let ((_%$%tl432829433079%_
                                                             (##cdr _%$%e432827433074%_))
                                                            (_%$%hd432828433077%_
                                                             (##car _%$%e432827433074%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl432829433079%_))
                                                            (_%__kont434763434764%_)
                                                            (_%__match434850434851%_
                                                             _%$%e432799432998%_
                                                             _%$%hd432800433001%_
                                                             _%$%tl432801433003%_
                                                             _%$%e432802433006%_
                                                             _%$%hd432803433009%_
                                                             _%$%tl432804433011%_
                                                             _%__splice434765434766%_
                                                             _%$%target432805433014%_
                                                             _%$%tl432807433016%_))))
                                                    (_%__match434850434851%_
                                                     _%$%e432799432998%_
                                                     _%$%hd432800433001%_
                                                     _%$%tl432801433003%_
                                                     _%$%e432802433006%_
                                                     _%$%hd432803433009%_
                                                     _%$%tl432804433011%_
                                                     _%__splice434765434766%_
                                                     _%$%target432805433014%_
                                                     _%$%tl432807433016%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop432808433019%_
                                     _%$%target432805433014%_)))))
                             (_%__match434810434811%_
                              (lambda (_%$%e432799432998%_
                                       _%$%hd432800433001%_
                                       _%$%tl432801433003%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd432800433001%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl432801433003%_))
                                        (let ((_%$%e432802433006%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl432801433003%_))))
                                          (let ((_%$%tl432804433011%_
                                                 (##cdr _%$%e432802433006%_))
                                                (_%$%hd432803433009%_
                                                 (##car _%$%e432802433006%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd432803433009%_))
                                                (let ((_%__splice434765434766%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd432803433009%_
                                                          '0))))
                                                  (let ((_%$%tl432807433016%_
                                                         (##vector-ref
                                                          _%__splice434765434766%_
                                                          '1))
                                                        (_%$%target432805433014%_
                                                         (##vector-ref
                                                          _%__splice434765434766%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl432807433016%_))
                                                        (_%__match434826434827%_
                                                         _%$%e432799432998%_
                                                         _%$%hd432800433001%_
                                                         _%$%tl432801433003%_
                                                         _%$%e432802433006%_
                                                         _%$%hd432803433009%_
                                                         _%$%tl432804433011%_
                                                         _%__splice434765434766%_
                                                         _%$%target432805433014%_
                                                         _%$%tl432807433016%_)
                                                        (_%__kont434771434772%_))))
                                                (_%__kont434771434772%_))))
                                        (_%__kont434771434772%_))
                                    (_%__kont434771434772%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx434759434760%_))
                            (let ((_%$%e432787433089%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx434759434760%_))))
                              (let ((_%$%tl432789433094%_
                                     (##cdr _%$%e432787433089%_))
                                    (_%$%hd432788433092%_
                                     (##car _%$%e432787433089%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd432788433092%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd432788433092%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl432789433094%_))
                                            (let ((_%$%e432790433097%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl432789433094%_))))
                                              (let ((_%$%tl432792433102%_
                                                     (##cdr _%$%e432790433097%_))
                                                    (_%$%hd432791433100%_
                                                     (##car _%$%e432790433097%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl432792433102%_))
                                                    (let ((_%$%e432793433105%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl432792433102%_))))
                                                      (let ((_%$%tl432795433110%_
                                                             (##cdr _%$%e432793433105%_))
                                                            (_%$%hd432794433108%_
                                                             (##car _%$%e432793433105%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl432795433110%_))
                                                            (let ((_%$%e432796433113%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl432795433110%_))))
                      (let ((_%$%tl432798433118%_ (##cdr _%$%e432796433113%_))
                            (_%$%hd432797433116%_ (##car _%$%e432796433113%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl432798433118%_))
                            (_%__kont434761434762%_
                             _%$%hd432797433116%_
                             _%$%hd432794433108%_
                             _%$%hd432791433100%_)
                            (_%__kont434771434772%_))))
                    (_%__kont434771434772%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont434771434772%_))))
                                            (_%__kont434771434772%_))
                                        (_%__match434810434811%_
                                         _%$%e432787433089%_
                                         _%$%hd432788433092%_
                                         _%$%tl432789433094%_))
                                    (_%__kont434771434772%_))))
                            (_%__kont434771434772%_)))))))
               (_%fold-blocks432596%_
                (lambda (_%rest432694%_ _%blocks432695%_)
                  (let* ((_%$%rest432696432713%_ _%rest432694%_)
                         (_%$%E432699432717%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%rest432696432713%_
                                     '([[name body bind assert] . rest])
                                     '([])))
                            '#!void)))
                    (let ((_%$%K432701432737%_
                           (lambda (_%rest432728%_
                                    _%assert432729%_
                                    _%bind432730%_
                                    _%body432731%_
                                    _%name432732%_)
                             (let ((_g437589_
                                    (let ()
                                      (declare (not safe))
                                      (_%basic-block432595%_
                                       _%body432731%_
                                       _%bind432730%_
                                       _%assert432729%_))))
                               (begin
                                 #!void
                                 (let ((_%body432734%_
                                        (##values-ref _g437589_ 0))
                                       (_%body-blocks432735%_
                                        (##values-ref _g437589_ 1)))
                                   (let ((__tmp437591
                                          (let ()
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%rest432728%_
                                             _%body-blocks432735%_)))
                                         (__tmp437590
                                          (cons (cons _%name432732%_
                                                      (cons 'continue:
                                                            (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (cons (reverse (map car _%bind432730%_))
                                      (cons _%body432734%_ '())))
                          (cons _%assert432729%_ (cons _%bind432730%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%blocks432695%_)))
                                     (declare (not safe))
                                     (_%fold-blocks432596%_
                                      __tmp437591
                                      __tmp437590)))))))
                          (_%$%K432700432722%_ (lambda () _%blocks432695%_)))
                      (let ((_%$%try-match432698432725%_
                             (lambda ()
                               (if (null? _%$%rest432696432713%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%$%K432700432722%_))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%E432699432717%_))))))
                        (if (pair? _%$%rest432696432713%_)
                            (let ((_%$%tl432703432742%_
                                   (##cdr _%$%rest432696432713%_))
                                  (_%$%hd432702432740%_
                                   (##car _%$%rest432696432713%_)))
                              (if (pair? _%$%hd432702432740%_)
                                  (let ((_%$%tl432705432747%_
                                         (##cdr _%$%hd432702432740%_))
                                        (_%$%hd432704432745%_
                                         (##car _%$%hd432702432740%_)))
                                    (if (pair? _%$%tl432705432747%_)
                                        (let ((_%$%tl432707432754%_
                                               (##cdr _%$%tl432705432747%_))
                                              (_%$%hd432706432752%_
                                               (##car _%$%tl432705432747%_)))
                                          (if (pair? _%$%tl432707432754%_)
                                              (let ((_%$%tl432709432761%_
                                                     (##cdr _%$%tl432707432754%_))
                                                    (_%$%hd432708432759%_
                                                     (##car _%$%tl432707432754%_)))
                                                (if (pair? _%$%tl432709432761%_)
                                                    (let ((_%$%tl432711432768%_
                                                           (##cdr _%$%tl432709432761%_))
                                                          (_%$%hd432710432766%_
                                                           (##car _%$%tl432709432761%_)))
                                                      (if (null? _%$%tl432711432768%_)
                                                          (let ((_%name432750%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd432704432745%_)
                        (_%body432757%_ _%$%hd432706432752%_)
                        (_%bind432764%_ _%$%hd432708432759%_)
                        (_%assert432771%_ _%$%hd432710432766%_)
                        (_%rest432773%_ _%$%tl432703432742%_))
                    (let ()
                      (declare (not safe))
                      (_%$%K432701432737%_
                       _%rest432773%_
                       _%assert432771%_
                       _%bind432764%_
                       _%body432757%_
                       _%name432750%_)))
                  (let () (declare (not safe)) (_%$%E432699432717%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E432699432717%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E432699432717%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%E432699432717%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E432699432717%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%try-match432698432725%_)))))))))
        (let* ((_%$%clause432597432604%_ _%clause432590%_)
               (_%$%E432599432607%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause432597432604%_
                           '([name . body])))
                  '#!void))
               (_%$%K432600432682%_
                (lambda (_%body432610%_ _%name432611%_)
                  (let* ((_%$%g432613432629%_
                          (lambda (_%$%g432614432626%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g432614432626%_))))
                         (_%$%g432612432679%_
                          (lambda (_%$%g432614432632%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g432614432632%_))
                                (let ((_%$%e432616432634%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g432614432632%_))))
                                  (let ((_%$%hd432617432637%_
                                         (##car _%$%e432616432634%_))
                                        (_%$%tl432618432639%_
                                         (##cdr _%$%e432616432634%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd432617432637%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd432617432637%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl432618432639%_))
                                                (let ((_%$%e432619432642%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl432618432639%_))))
                                                  (let ((_%$%hd432620432645%_
                                                         (##car _%$%e432619432642%_))
                                                        (_%$%tl432621432647%_
                                                         (##cdr _%$%e432619432642%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%hd432620432645%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl432621432647%_))
                                                            (let ((_%$%e432622432650%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl432621432647%_))))
                      (let ((_%$%hd432623432653%_ (##car _%$%e432622432650%_))
                            (_%$%tl432624432655%_ (##cdr _%$%e432622432650%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl432624432655%_))
                            (let ((_g437592_
                                   (let ()
                                     (declare (not safe))
                                     (_%basic-block432595%_
                                      _%$%hd432623432653%_
                                      '()
                                      '()))))
                              (begin
                                #!void
                                (let ((_%body432676%_
                                       (##values-ref _g437592_ 0))
                                      (_%body-blocks432677%_
                                       (##values-ref _g437592_ 1)))
                                  (let ((__tmp437593
                                         (cons (cons _%name432611%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body432676%_ '())))
                         (cons '() '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%blocks432591%_)))
                                    (declare (not safe))
                                    (_%fold-blocks432596%_
                                     _%body-blocks432677%_
                                     __tmp437593)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g432613432629%_ _%$%g432614432632%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g432613432629%_ _%$%g432614432632%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g432613432629%_ _%$%g432614432632%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g432613432629%_
                                                   _%$%g432614432632%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g432613432629%_
                                               _%$%g432614432632%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g432613432629%_
                                           _%$%g432614432632%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g432613432629%_
                                   _%$%g432614432632%_))))))
                    (declare (not safe))
                    (_%$%g432612432679%_ _%body432610%_)))))
          (if (pair? _%$%clause432597432604%_)
              (let ((_%$%hd432601432685%_ (##car _%$%clause432597432604%_))
                    (_%$%tl432602432687%_ (##cdr _%$%clause432597432604%_)))
                (let* ((_%name432690%_ _%$%hd432601432685%_)
                       (_%body432692%_ _%$%tl432602432687%_))
                  (declare (not safe))
                  (_%$%K432600432682%_ _%body432692%_ _%name432690%_)))
              (let () (declare (not safe)) (_%$%E432599432607%_)))))))
  (define gxc#optimize-match-fold-basic-blocks
    (lambda (_%blocks432199%_)
      (let _%lp432201%_ ((_%rest432203%_ _%blocks432199%_)
                         (_%blocks432204%_ '()))
        (let* ((_%$%rest432205432213%_ _%rest432203%_)
               (_%$%else432207432261%_
                (lambda ()
                  (let ((__tmp437594
                         (lambda (_%block432221%_ _%r432222%_)
                           (let* ((_%$%block432223432234%_ _%block432221%_)
                                  (_%$%E432225432237%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (error '"No clause matching"
                                              _%$%block432223432234%_
                                              '([name _ kont . _])))
                                     '#!void))
                                  (_%$%K432226432243%_
                                   (lambda (_%kont432240%_ _%name432241%_)
                                     (cons (cons _%name432241%_ _%kont432240%_)
                                           _%r432222%_))))
                             (if (pair? _%$%block432223432234%_)
                                 (let ((_%$%hd432227432246%_
                                        (##car _%$%block432223432234%_))
                                       (_%$%tl432228432248%_
                                        (##cdr _%$%block432223432234%_)))
                                   (let ((_%name432251%_ _%$%hd432227432246%_))
                                     (if (pair? _%$%tl432228432248%_)
                                         (let ((_%$%tl432230432253%_
                                                (##cdr _%$%tl432228432248%_)))
                                           (if (pair? _%$%tl432230432253%_)
                                               (let* ((_%$%hd432231432256%_
                                                       (##car _%$%tl432230432253%_))
                                                      (_%kont432259%_
                                                       _%$%hd432231432256%_))
                                                 (declare (not safe))
                                                 (_%$%K432226432243%_
                                                  _%kont432259%_
                                                  _%name432251%_))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%E432225432237%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E432225432237%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%E432225432237%_)))))))
                    (##fast-call foldl__0 __tmp437594 '() _%blocks432204%_))))
               (_%$%K432209432578%_
                (lambda (_%rest432264%_ _%block432265%_)
                  (let* ((_%$%block432266432291%_ _%block432265%_)
                         (_%$%E432269432295%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%block432266432291%_
                                     '([name restart: kont assert])
                                     '([name continue: kont assert bind])))
                            '#!void)))
                    (let ((_%$%K432281432549%_
                           (lambda (_%assert432471%_
                                    _%kont432472%_
                                    _%name432473%_)
                             (let* ((_%$%g432475432491%_
                                     (lambda (_%$%g432476432488%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g432476432488%_))))
                                    (_%$%g432474432546%_
                                     (lambda (_%$%g432476432494%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g432476432494%_))
                                           (let ((_%$%e432478432496%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g432476432494%_))))
                                             (let ((_%$%hd432479432499%_
                                                    (##car _%$%e432478432496%_))
                                                   (_%$%tl432480432501%_
                                                    (##cdr _%$%e432478432496%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd432479432499%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd432479432499%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl432480432501%_))
                                                           (let ((_%$%e432481432504%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl432480432501%_))))
                     (let ((_%$%hd432482432507%_ (##car _%$%e432481432504%_))
                           (_%$%tl432483432509%_ (##cdr _%$%e432481432504%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%hd432482432507%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl432483432509%_))
                               (let ((_%$%e432484432512%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl432483432509%_))))
                                 (let ((_%$%hd432485432515%_
                                        (##car _%$%e432484432512%_))
                                       (_%$%tl432486432517%_
                                        (##cdr _%$%e432484432512%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl432486432517%_))
                                       (let* ((_%body432535%_
                                               (gxc#optimize-match-block
                                                _%$%hd432485432515%_
                                                _%assert432471%_
                                                '()
                                                _%rest432264%_))
                                              (_%block432537%_
                                               (cons _%name432473%_
                                                     (cons 'restart:
                                                           (cons (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (cons '() (cons _%body432535%_ '())))
                         (cons _%assert432471%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%blocks432539%_
                                               (cons _%block432537%_
                                                     _%blocks432204%_))
                                              (_%rest432541%_
                                               (gxc#optimize-match-prune-blocks
                                                _%rest432264%_
                                                _%blocks432539%_))
                                              (_%rest432543%_
                                               (gxc#optimize-match-fuse-restart-blocks
                                                _%rest432541%_
                                                _%blocks432539%_)))
                                         (declare (not safe))
                                         (_%lp432201%_
                                          _%rest432543%_
                                          _%blocks432539%_))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g432475432491%_
                                          _%$%g432476432494%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g432475432491%_ _%$%g432476432494%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g432475432491%_ _%$%g432476432494%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g432475432491%_ _%$%g432476432494%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g432475432491%_ _%$%g432476432494%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g432475432491%_
                                                      _%$%g432476432494%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g432475432491%_
                                              _%$%g432476432494%_))))))
                               (declare (not safe))
                               (_%$%g432474432546%_ _%kont432472%_))))
                          (_%$%K432270432432%_
                           (lambda (_%bind432299%_
                                    _%assert432300%_
                                    _%kont432301%_
                                    _%name432302%_)
                             (let* ((_%$%g432304432330%_
                                     (lambda (_%$%g432305432327%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g432305432327%_))))
                                    (_%$%g432303432429%_
                                     (lambda (_%$%g432305432333%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g432305432333%_))
                                           (let ((_%$%e432308432335%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g432305432333%_))))
                                             (let ((_%$%hd432309432338%_
                                                    (##car _%$%e432308432335%_))
                                                   (_%$%tl432310432340%_
                                                    (##cdr _%$%e432308432335%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#identifier?
                                                      _%$%hd432309432338%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-eq?
                                                          '%#lambda
                                                          _%$%hd432309432338%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl432310432340%_))
                                                           (let ((_%$%e432311432343%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl432310432340%_))))
                     (let ((_%$%hd432312432346%_ (##car _%$%e432311432343%_))
                           (_%$%tl432313432348%_ (##cdr _%$%e432311432343%_)))
                       (if (let ()
                             (##fast-call
                              gx#stx-pair/null?
                              _%$%hd432312432346%_))
                           (let ((_g437595_
                                  (let ()
                                    (##fast-call
                                     gx#syntax-split-splice
                                     _%$%hd432312432346%_
                                     '0))))
                             (begin
                               #!void
                               (let ((_%$%target432314432351%_
                                      (##values-ref _g437595_ 0))
                                     (_%$%tl432316432353%_
                                      (##values-ref _g437595_ 1)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl432316432353%_))
                                     (letrec ((_%$%loop432317432356%_
                                               (lambda (_%$%hd432315432359%_
                                                        _%$%id432321432361%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd432315432359%_))
                                                     (let ((_%$%e432318432363%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd432315432359%_))))
                                                       (let ((_%$%lp-hd432319432366%_
                                                              (##car _%$%e432318432363%_))
                                                             (_%$%lp-tl432320432368%_
                                                              (##cdr _%$%e432318432363%_)))
                                                         (let ((__tmp437596
                                                                (cons _%$%lp-hd432319432366%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%id432321432361%_)))
                   (declare (not safe))
                   (_%$%loop432317432356%_
                    _%$%lp-tl432320432368%_
                    __tmp437596))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%$%id432322432371%_
                                                            (reverse _%$%id432321432361%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl432313432348%_))
                                                           (let ((_%$%e432323432373%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl432313432348%_))))
                     (let ((_%$%hd432324432376%_ (##car _%$%e432323432373%_))
                           (_%$%tl432325432378%_ (##cdr _%$%e432323432373%_)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl432325432378%_))
                           (let* ((_%body432411%_
                                   (gxc#optimize-match-block
                                    _%$%hd432324432376%_
                                    _%assert432300%_
                                    _%bind432299%_
                                    _%rest432264%_))
                                  (_%block432420%_
                                   (cons _%name432302%_
                                         (cons 'continue:
                                               (cons (cons '%#lambda
                                                           (cons (let ((__tmp437597
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                (lambda (_%$%g432412432415%_
                                         _%$%g432413432417%_)
                                  (cons _%$%g432412432415%_
                                        _%$%g432413432417%_))))
                           (##fast-call
                            foldr__0
                            __tmp437597
                            '()
                            _%$%id432322432371%_))
                         (cons _%body432411%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%assert432300%_
                                                           (cons _%bind432299%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (_%blocks432422%_
                                   (cons _%block432420%_ _%blocks432204%_))
                                  (_%rest432424%_
                                   (gxc#optimize-match-prune-blocks
                                    _%rest432264%_
                                    _%blocks432422%_))
                                  (_%rest432426%_
                                   (gxc#optimize-match-fuse-restart-blocks
                                    _%rest432424%_
                                    _%blocks432422%_)))
                             (declare (not safe))
                             (_%lp432201%_ _%rest432426%_ _%blocks432422%_))
                           (let ()
                             (declare (not safe))
                             (_%$%g432304432330%_ _%$%g432305432333%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g432304432330%_ _%$%g432305432333%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       (let ()
                                         (declare (not safe))
                                         (_%$%loop432317432356%_
                                          _%$%target432314432351%_
                                          '())))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g432304432330%_
                                        _%$%g432305432333%_))))))
                           (let ()
                             (declare (not safe))
                             (_%$%g432304432330%_ _%$%g432305432333%_)))))
                   (let ()
                     (declare (not safe))
                     (_%$%g432304432330%_ _%$%g432305432333%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g432304432330%_ _%$%g432305432333%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g432304432330%_
                                                      _%$%g432305432333%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g432304432330%_
                                              _%$%g432305432333%_))))))
                               (declare (not safe))
                               (_%$%g432303432429%_ _%kont432301%_)))))
                      (let* ((_%__match434936434937%_
                              (lambda (_%$%hd432271432435%_
                                       _%$%tl432272432437%_
                                       _%$%hd432273432442%_
                                       _%$%tl432274432444%_
                                       _%$%hd432275432447%_
                                       _%$%tl432276432449%_
                                       _%$%hd432277432454%_
                                       _%$%tl432278432456%_
                                       _%$%hd432279432461%_
                                       _%$%tl432280432463%_)
                                (let ((_%name432440%_ _%$%hd432271432435%_)
                                      (_%kont432452%_ _%$%hd432275432447%_)
                                      (_%assert432459%_ _%$%hd432277432454%_)
                                      (_%bind432466%_ _%$%hd432279432461%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E432269432295%_)))))
                             (_%__match434930434931%_
                              (lambda (_%$%hd432271432435%_
                                       _%$%tl432272432437%_
                                       _%$%hd432273432442%_
                                       _%$%tl432274432444%_
                                       _%$%hd432275432447%_
                                       _%$%tl432276432449%_
                                       _%$%hd432277432454%_
                                       _%$%tl432278432456%_)
                                (let ((_%name432440%_ _%$%hd432271432435%_)
                                      (_%kont432452%_ _%$%hd432275432447%_)
                                      (_%assert432459%_ _%$%hd432277432454%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E432269432295%_)))))
                             (_%__match434924434925%_
                              (lambda (_%$%hd432271432435%_
                                       _%$%tl432272432437%_
                                       _%$%hd432273432442%_
                                       _%$%tl432274432444%_
                                       _%$%hd432275432447%_
                                       _%$%tl432276432449%_)
                                (let ((_%name432440%_ _%$%hd432271432435%_)
                                      (_%kont432452%_ _%$%hd432275432447%_))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E432269432295%_)))))
                             (_%__match434918434919%_
                              (lambda (_%$%hd432271432435%_
                                       _%$%tl432272432437%_
                                       _%$%hd432273432442%_
                                       _%$%tl432274432444%_)
                                (let ((_%name432440%_ _%$%hd432271432435%_))
                                  (declare (not safe))
                                  (_%$%E432269432295%_))))
                             (_%__match434914434915%_
                              (lambda (_%$%hd432271432435%_
                                       _%$%tl432272432437%_
                                       _%$%hd432273432442%_
                                       _%$%tl432274432444%_)
                                (let ((_%name432440%_ _%$%hd432271432435%_))
                                  (declare (not safe))
                                  (_%$%E432269432295%_))))
                             (_%__match434908434909%_
                              (lambda (_%$%hd432271432435%_
                                       _%$%tl432272432437%_)
                                (let ((_%name432440%_ _%$%hd432271432435%_))
                                  (declare (not safe))
                                  (_%$%E432269432295%_)))))
                        (if (pair? _%$%block432266432291%_)
                            (let ((_%$%tl432283432554%_
                                   (##cdr _%$%block432266432291%_))
                                  (_%$%hd432282432552%_
                                   (##car _%$%block432266432291%_)))
                              (if (pair? _%$%tl432283432554%_)
                                  (let ((_%$%tl432285432561%_
                                         (##cdr _%$%tl432283432554%_))
                                        (_%$%hd432284432559%_
                                         (##car _%$%tl432283432554%_)))
                                    (if (##eq? _%$%hd432284432559%_ 'restart:)
                                        (if (pair? _%$%tl432285432561%_)
                                            (let ((_%$%tl432287432566%_
                                                   (##cdr _%$%tl432285432561%_))
                                                  (_%$%hd432286432564%_
                                                   (##car _%$%tl432285432561%_)))
                                              (if (pair? _%$%tl432287432566%_)
                                                  (let ((_%$%tl432289432573%_
                                                         (##cdr _%$%tl432287432566%_))
                                                        (_%$%hd432288432571%_
                                                         (##car _%$%tl432287432566%_)))
                                                    (if (null? _%$%tl432289432573%_)
                                                        (let ((_%name432557%_
                                                               _%$%hd432282432552%_)
                                                              (_%kont432569%_
                                                               _%$%hd432286432564%_)
                                                              (_%assert432576%_
                                                               _%$%hd432288432571%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K432281432549%_
                                                             _%assert432576%_
                                                             _%kont432569%_
                                                             _%name432557%_)))
                                                        (_%__match434914434915%_
                                                         _%$%hd432282432552%_
                                                         _%$%tl432283432554%_
                                                         _%$%hd432284432559%_
                                                         _%$%tl432285432561%_)))
                                                  (_%__match434914434915%_
                                                   _%$%hd432282432552%_
                                                   _%$%tl432283432554%_
                                                   _%$%hd432284432559%_
                                                   _%$%tl432285432561%_)))
                                            (_%__match434914434915%_
                                             _%$%hd432282432552%_
                                             _%$%tl432283432554%_
                                             _%$%hd432284432559%_
                                             _%$%tl432285432561%_))
                                        (if (##eq? _%$%hd432284432559%_
                                                   'continue:)
                                            (if (pair? _%$%tl432285432561%_)
                                                (let ((_%$%tl432276432449%_
                                                       (##cdr _%$%tl432285432561%_))
                                                      (_%$%hd432275432447%_
                                                       (##car _%$%tl432285432561%_)))
                                                  (if (pair? _%$%tl432276432449%_)
                                                      (let ((_%$%tl432278432456%_
                                                             (##cdr _%$%tl432276432449%_))
                                                            (_%$%hd432277432454%_
                                                             (##car _%$%tl432276432449%_)))
                                                        (if (pair? _%$%tl432278432456%_)
                                                            (let ((_%$%tl432280432463%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##cdr _%$%tl432278432456%_))
                          (_%$%hd432279432461%_ (##car _%$%tl432278432456%_)))
                      (if (null? _%$%tl432280432463%_)
                          (let ((_%name432440%_ _%$%hd432282432552%_)
                                (_%kont432452%_ _%$%hd432275432447%_)
                                (_%assert432459%_ _%$%hd432277432454%_)
                                (_%bind432466%_ _%$%hd432279432461%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K432270432432%_
                               _%bind432466%_
                               _%assert432459%_
                               _%kont432452%_
                               _%name432440%_)))
                          (_%__match434936434937%_
                           _%$%hd432282432552%_
                           _%$%tl432283432554%_
                           _%$%hd432284432559%_
                           _%$%tl432285432561%_
                           _%$%hd432275432447%_
                           _%$%tl432276432449%_
                           _%$%hd432277432454%_
                           _%$%tl432278432456%_
                           _%$%hd432279432461%_
                           _%$%tl432280432463%_)))
                    (_%__match434930434931%_
                     _%$%hd432282432552%_
                     _%$%tl432283432554%_
                     _%$%hd432284432559%_
                     _%$%tl432285432561%_
                     _%$%hd432275432447%_
                     _%$%tl432276432449%_
                     _%$%hd432277432454%_
                     _%$%tl432278432456%_)))
              (_%__match434924434925%_
               _%$%hd432282432552%_
               _%$%tl432283432554%_
               _%$%hd432284432559%_
               _%$%tl432285432561%_
               _%$%hd432275432447%_
               _%$%tl432276432449%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match434918434919%_
                                                 _%$%hd432282432552%_
                                                 _%$%tl432283432554%_
                                                 _%$%hd432284432559%_
                                                 _%$%tl432285432561%_))
                                            (_%__match434914434915%_
                                             _%$%hd432282432552%_
                                             _%$%tl432283432554%_
                                             _%$%hd432284432559%_
                                             _%$%tl432285432561%_))))
                                  (_%__match434908434909%_
                                   _%$%hd432282432552%_
                                   _%$%tl432283432554%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%E432269432295%_)))))))))
          (if (pair? _%$%rest432205432213%_)
              (let ((_%$%hd432210432581%_ (##car _%$%rest432205432213%_))
                    (_%$%tl432211432583%_ (##cdr _%$%rest432205432213%_)))
                (let* ((_%block432586%_ _%$%hd432210432581%_)
                       (_%rest432588%_ _%$%tl432211432583%_))
                  (declare (not safe))
                  (_%$%K432209432578%_ _%rest432588%_ _%block432586%_)))
              (let () (declare (not safe)) (_%$%else432207432261%_)))))))
  (define gxc#optimize-match-block
    (lambda (_%body426758%_ _%assert426759%_ _%bind426760%_ _%blocks426761%_)
      (letrec* ((_%env-assert426996%_ '())
                (_%env-type426997%_ '())
                (_%env-bind426998%_ '())
                (_%prefix-only?426999%_
                 (let ((_%context432194%_
                        (let ()
                          (declare (not safe))
                          (gxc#current-annotation-optimizer))))
                   (if (pair? _%context432194%_)
                       (let ((_%$e432196%_
                              (eq? (##car _%context432194%_) '@syntax-case)))
                         (if _%$e432196%_
                             _%$e432196%_
                             (memq '@match:prefix _%context432194%_)))
                       '#f)))
                (_%block-index427000%_
                 (map (lambda (_%block432192%_)
                        (cons (let ((__tmp437598 (car _%block432192%_)))
                                (##fast-call
                                 gxc#identifier-symbol
                                 __tmp437598))
                              _%block432192%_))
                      _%blocks426761%_))
                (_%inline-cache427001%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%do-assert427002%_
                 (lambda (_%assert432116%_ _%K432117%_)
                   (if (pair? _%assert432116%_)
                       (let _%lp432119%_ ((_%rest432121%_ _%assert432116%_)
                                          (_%env-assert432122%_
                                           _%env-assert426996%_)
                                          (_%env-type432123%_
                                           _%env-type426997%_))
                         (let* ((_%$%rest432124432132%_ _%rest432121%_)
                                (_%$%else432126432140%_
                                 (lambda ()
                                   (let ()
                                     (declare (not safe))
                                     (_%do-assert!427008%_
                                      _%env-assert432122%_
                                      _%env-type432123%_
                                      _%K432117%_))))
                                (_%$%K432128432180%_
                                 (lambda (_%rest432143%_ _%assert432144%_)
                                   (let* ((_%$%assert432145432152%_
                                           _%assert432144%_)
                                          (_%$%E432147432155%_
                                           (lambda ()
                                             (let ()
                                               (declare (not safe))
                                               (error '"No clause matching"
                                                      _%$%assert432145432152%_
                                                      '([expr . val])))
                                             '#!void))
                                          (_%$%K432148432168%_
                                           (lambda (_%val432158%_
                                                    _%expr432159%_)
                                             (let* ((_%sexpr432161%_
                                                     (gxc#apply-generate-runtime-repr
                                                      _%expr432159%_))
                                                    (_%env-assert432163%_
                                                     (cons (cons _%sexpr432161%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%val432158%_)
                   _%env-assert432122%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%env-type432165%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%fold-assert-type427004%_
                                                        _%expr432159%_
                                                        _%val432158%_
                                                        _%env-type432123%_))))
                                               (declare (not safe))
                                               (_%lp432119%_
                                                _%rest432143%_
                                                _%env-assert432163%_
                                                _%env-type432165%_)))))
                                     (if (pair? _%$%assert432145432152%_)
                                         (let ((_%$%hd432149432171%_
                                                (##car _%$%assert432145432152%_))
                                               (_%$%tl432150432173%_
                                                (##cdr _%$%assert432145432152%_)))
                                           (let* ((_%expr432176%_
                                                   _%$%hd432149432171%_)
                                                  (_%val432178%_
                                                   _%$%tl432150432173%_))
                                             (declare (not safe))
                                             (_%$%K432148432168%_
                                              _%val432178%_
                                              _%expr432176%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%E432147432155%_)))))))
                           (if (pair? _%$%rest432124432132%_)
                               (let ((_%$%hd432129432183%_
                                      (##car _%$%rest432124432132%_))
                                     (_%$%tl432130432185%_
                                      (##cdr _%$%rest432124432132%_)))
                                 (let* ((_%assert432188%_ _%$%hd432129432183%_)
                                        (_%rest432190%_ _%$%tl432130432185%_))
                                   (declare (not safe))
                                   (_%$%K432128432180%_
                                    _%rest432190%_
                                    _%assert432188%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else432126432140%_)))))
                       (_%K432117%_))))
                (_%predicate-type427003%_
                 (lambda (_%id432061%_)
                   (let* ((_%sym432063%_
                           (let ()
                             (##fast-call gxc#identifier-symbol _%id432061%_)))
                          (_%$e432065%_ _%sym432063%_))
                     (let ((_%$%default432067432098%_
                            (lambda ()
                              (let* ((_%$%g432070432077%_
                                      (let ()
                                        (##fast-call
                                         gxc#optimizer-resolve-type
                                         _%sym432063%_)))
                                     (_%$%else432072432085%_ (lambda () '#f))
                                     (_%$%K432074432090%_
                                      (lambda (_%t432088%_)
                                        (let ((__tmp437599
                                               (list 'predicate-type
                                                     _%id432061%_)))
                                          (##fast-call
                                           gxc#optimizer-resolve-class
                                           __tmp437599
                                           _%t432088%_)))))
                                (if (##structure-instance-of?
                                     _%$%g432070432077%_
                                     'gxc#!predicate::t)
                                    (let* ((_%$%e432075432093%_
                                            (##unchecked-structure-ref
                                             _%$%g432070432077%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%t432096%_ _%$%e432075432093%_))
                                      (declare (not safe))
                                      (_%$%K432074432090%_ _%t432096%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else432072432085%_))))))
                           (_%$%table432068432100%_
                            '#(#f
                               (##box? . 3)
                               #f
                               (##pair? . 0)
                               #f
                               (gx#stx-vector? . 7)
                               (gx#identifier? . 4)
                               #f
                               #f
                               #f
                               (vector? . 2)
                               #f
                               #f
                               #f
                               #f
                               #f
                               (null? . 1)
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-pair? . 5)
                               #f
                               (gx#stx-null? . 6)
                               #f
                               #f
                               #f
                               (##vector? . 2)
                               #f
                               (pair? . 0)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-datum? . 9)
                               (box? . 3)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (##null? . 1)
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               #f
                               (gx#stx-box? . 8)
                               #f
                               #f
                               #f)))
                       (if (symbol? _%$e432065%_)
                           (let* ((_%h432103%_ (##symbol-hash _%$e432065%_))
                                  (_%ix432106%_ (##fxmodulo _%h432103%_ '63))
                                  (_%q432109%_
                                   (##vector-ref
                                    _%$%table432068432100%_
                                    _%ix432106%_)))
                             (if _%q432109%_
                                 (if (eq? (##car _%q432109%_) _%$e432065%_)
                                     (let ((_%x432113%_ (##cdr _%q432109%_)))
                                       (if (##fx< _%x432113%_ '5)
                                           (if (##fx< _%x432113%_ '2)
                                               (if (##fx= _%x432113%_ '0)
                                                   'pair
                                                   'null)
                                               (if (##fx= _%x432113%_ '2)
                                                   'vector
                                                   (if (##fx= _%x432113%_ '3)
                                                       'box
                                                       'identifier)))
                                           (if (##fx< _%x432113%_ '7)
                                               (if (##fx= _%x432113%_ '5)
                                                   'stx-pair
                                                   'stx-null)
                                               (if (##fx= _%x432113%_ '7)
                                                   'stx-vector
                                                   (if (##fx= _%x432113%_ '8)
                                                       'stx-box
                                                       'stx-datum)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%default432067432098%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%default432067432098%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%default432067432098%_)))))))
                (_%fold-assert-type427004%_
                 (lambda (_%expr431007%_ _%val431008%_ _%env431009%_)
                   (let* ((_%__stx435033435034%_ _%expr431007%_)
                          (_%$%g431017431196%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx435033435034%_)))))
                     (let ((_%__kont435035435036%_
                            (lambda (_%$%g431019432029%_ _%$%g431020432030%_)
                              (let ((_%$e432052%_
                                     (let ()
                                       (declare (not safe))
                                       (_%predicate-type427003%_
                                        _%$%g431020432030%_))))
                                (if _%$e432052%_
                                    (let ((_%t432055%_ _%$e432052%_))
                                      (cons (cons _%$%g431019432029%_
                                                  (cons _%t432055%_
                                                        (cons _%val431008%_
                                                              '())))
                                            _%env431009%_))
                                    _%env431009%_))))
                           (_%__kont435037435038%_
                            (lambda (_%$%g431042431718%_
                                     _%$%g431043431719%_
                                     _%$%g431044431720%_)
                              (let ((_%$e431745%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g431044431720%_))))
                                (if (or (eq? '##fx= _%$e431745%_)
                                        (eq? 'fx= _%$e431745%_))
                                    (let* ((_%__stx434939434940%_
                                            _%$%g431043431719%_)
                                           (_%$%g431752431781%_
                                            (lambda ()
                                              (let ()
                                                (declare (not safe))
                                                (gx#raise-syntax-error
                                                 '#f
                                                 '"Bad syntax; invalid match target"
                                                 _%__stx434939434940%_)))))
                                      (let ((_%__kont434941434942%_
                                             (lambda (_%$%g431754431849%_
                                                      _%$%g431755431850%_)
                                               (let ((_%$e431875%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%countf-symbol427005%_
                                                         _%$%g431755431850%_))))
                                                 (if _%$e431875%_
                                                     (let ((_%sym431878%_
                                                            _%$e431875%_))
                                                       (cons (cons _%$%g431754431849%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%sym431878%_
                                 (cons (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g431042431718%_))
                                       (cons _%val431008%_ '()))))
                     _%env431009%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%env431009%_))))
                                            (_%__kont434943434944%_
                                             (lambda () _%env431009%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%__stx434939434940%_))
                                            (let ((_%$%e431756431793%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%__stx434939434940%_))))
                                              (let ((_%$%tl431758431798%_
                                                     (##cdr _%$%e431756431793%_))
                                                    (_%$%hd431757431796%_
                                                     (##car _%$%e431756431793%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd431757431796%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#call
                                                           _%$%hd431757431796%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl431758431798%_))
                                                            (let ((_%$%e431759431801%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl431758431798%_))))
                      (let ((_%$%tl431761431806%_ (##cdr _%$%e431759431801%_))
                            (_%$%hd431760431804%_ (##car _%$%e431759431801%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd431760431804%_))
                            (let ((_%$%e431762431809%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd431760431804%_))))
                              (let ((_%$%tl431764431814%_
                                     (##cdr _%$%e431762431809%_))
                                    (_%$%hd431763431812%_
                                     (##car _%$%e431762431809%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd431763431812%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd431763431812%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl431764431814%_))
                                            (let ((_%$%e431765431817%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl431764431814%_))))
                                              (let ((_%$%tl431767431822%_
                                                     (##cdr _%$%e431765431817%_))
                                                    (_%$%hd431766431820%_
                                                     (##car _%$%e431765431817%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl431767431822%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl431761431806%_))
                                                        (let ((_%$%e431768431825%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl431761431806%_))))
                  (let ((_%$%tl431770431830%_ (##cdr _%$%e431768431825%_))
                        (_%$%hd431769431828%_ (##car _%$%e431768431825%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd431769431828%_))
                        (let ((_%$%e431771431833%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd431769431828%_))))
                          (let ((_%$%tl431773431838%_
                                 (##cdr _%$%e431771431833%_))
                                (_%$%hd431772431836%_
                                 (##car _%$%e431771431833%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd431772431836%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#ref
                                       _%$%hd431772431836%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl431773431838%_))
                                        (let ((_%$%e431774431841%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl431773431838%_))))
                                          (let ((_%$%tl431776431846%_
                                                 (##cdr _%$%e431774431841%_))
                                                (_%$%hd431775431844%_
                                                 (##car _%$%e431774431841%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl431776431846%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl431770431830%_))
                                                    (_%__kont434941434942%_
                                                     _%$%hd431775431844%_
                                                     _%$%hd431766431820%_)
                                                    (_%__kont434943434944%_))
                                                (_%__kont434943434944%_))))
                                        (_%__kont434943434944%_))
                                    (_%__kont434943434944%_))
                                (_%__kont434943434944%_))))
                        (_%__kont434943434944%_))))
                (_%__kont434943434944%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont434943434944%_))))
                                            (_%__kont434943434944%_))
                                        (_%__kont434943434944%_))
                                    (_%__kont434943434944%_))))
                            (_%__kont434943434944%_))))
                    (_%__kont434943434944%_))
                (_%__kont434943434944%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont434943434944%_))))
                                            (_%__kont434943434944%_))))
                                    (if (or (eq? '##eq? _%$e431745%_)
                                            (eq? 'eq? _%$e431745%_)
                                            (eq? '##eqv? _%$e431745%_)
                                            (eq? 'eqv? _%$e431745%_)
                                            (eq? '##equal? _%$e431745%_)
                                            (eq? 'equal? _%$e431745%_)
                                            (eq? 'gx#free-identifier=?
                                                 _%$e431745%_)
                                            (eq? 'gx#stx-eq? _%$e431745%_))
                                        (let* ((_%sym431907%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%eqf-symbol427006%_
                                                   _%$e431745%_)))
                                               (_%__stx435007435008%_
                                                _%$%g431043431719%_)
                                               (_%$%g431910431923%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (gx#raise-syntax-error
                                                     '#f
                                                     '"Bad syntax; invalid match target"
                                                     _%__stx435007435008%_)))))
                                          (let ((_%__kont435009435010%_
                                                 (lambda (_%$%g431912431951%_)
                                                   (cons (cons _%$%g431912431951%_
                                                               (cons _%sym431907%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%g431042431718%_))
                                   (cons _%val431008%_ '()))))
                 _%env431009%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont435011435012%_
                                                 (lambda () _%env431009%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%__stx435007435008%_))
                                                (let ((_%$%e431913431935%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%__stx435007435008%_))))
                                                  (let ((_%$%tl431915431940%_
                                                         (##cdr _%$%e431913431935%_))
                                                        (_%$%hd431914431938%_
                                                         (##car _%$%e431913431935%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd431914431938%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd431914431938%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl431915431940%_))
                        (let ((_%$%e431916431943%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl431915431940%_))))
                          (let ((_%$%tl431918431948%_
                                 (##cdr _%$%e431916431943%_))
                                (_%$%hd431917431946%_
                                 (##car _%$%e431916431943%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl431918431948%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont435009435010%_
                                   _%$%hd431917431946%_))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont435011435012%_)))))
                        (let () (declare (not safe)) (_%__kont435011435012%_)))
                    (let () (declare (not safe)) (_%__kont435011435012%_)))
                (let () (declare (not safe)) (_%__kont435011435012%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%__kont435011435012%_)))))
                                        _%env431009%_)))))
                           (_%__kont435039435040%_
                            (lambda (_%$%g431069431622%_
                                     _%$%g431070431623%_
                                     _%$%g431071431624%_)
                              (let ((__tmp437600
                                     (cons (let ()
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              '%#call))
                                           (cons (cons (let ()
                                                         (##fast-call
                                                          gx#datum->syntax__0
                                                          '#f
                                                          '%#ref))
                                                       (cons _%$%g431071431624%_
                                                             '()))
                                                 (cons _%$%g431069431622%_
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#quote))
                           (cons _%$%g431070431623%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type427004%_
                                 __tmp437600
                                 _%val431008%_
                                 _%env431009%_))))
                           (_%__kont435041435042%_
                            (lambda (_%$%g431096431512%_
                                     _%$%g431097431513%_
                                     _%$%g431098431514%_)
                              (let ((_%$e431543%_
                                     (let ()
                                       (##fast-call
                                        gxc#identifier-symbol
                                        _%$%g431098431514%_))))
                                (if (or (eq? 'gx#free-identifier=?
                                             _%$e431543%_)
                                        (eq? 'gx#stx-eq? _%$e431543%_))
                                    (let ((_%sym431551%_
                                           (let ()
                                             (declare (not safe))
                                             (_%eqf-symbol427006%_
                                              _%$e431543%_))))
                                      (cons (cons _%$%g431097431513%_
                                                  (cons _%sym431551%_
                                                        (cons _%$%g431096431512%_
                                                              (cons _%val431008%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%env431009%_))
                                    _%env431009%_))))
                           (_%__kont435043435044%_
                            (lambda (_%$%g431129431396%_
                                     _%$%g431130431397%_
                                     _%$%g431131431398%_)
                              (let ((__tmp437601
                                     (cons (let ()
                                             (##fast-call
                                              gx#datum->syntax__0
                                              '#f
                                              '%#call))
                                           (cons (cons (let ()
                                                         (##fast-call
                                                          gx#datum->syntax__0
                                                          '#f
                                                          '%#ref))
                                                       (cons _%$%g431131431398%_
                                                             '()))
                                                 (cons (cons (let ()
                                                               (##fast-call
                                                                gx#datum->syntax__0
                                                                '#f
                                                                '%#ref))
                                                             (cons _%$%g431129431396%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '()))
               (cons (cons (let ()
                             (##fast-call
                              gx#datum->syntax__0
                              '#f
                              '%#quote-syntax))
                           (cons _%$%g431130431397%_ '()))
                     '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (declare (not safe))
                                (_%fold-assert-type427004%_
                                 __tmp437601
                                 _%val431008%_
                                 _%env431009%_))))
                           (_%__kont435045435046%_
                            (lambda (_%$%g431162431280%_
                                     _%$%g431163431281%_
                                     _%$%g431164431282%_)
                              (let ((__tmp437602
                                     (let ()
                                       (##fast-call
                                        gxc#apply-expression-subst__%
                                        '#f
                                        _%$%g431164431282%_
                                        _%$%g431162431280%_
                                        _%$%g431163431281%_))))
                                (declare (not safe))
                                (_%fold-assert-type427004%_
                                 __tmp437602
                                 _%val431008%_
                                 _%env431009%_))))
                           (_%__kont435047435048%_ (lambda () _%env431009%_)))
                       (let* ((_%__match435432435433%_
                               (lambda (_%$%e431165431208%_
                                        _%$%hd431166431211%_
                                        _%$%tl431167431213%_
                                        _%$%e431168431216%_
                                        _%$%hd431169431219%_
                                        _%$%tl431170431221%_
                                        _%$%e431171431224%_
                                        _%$%hd431172431227%_
                                        _%$%tl431173431229%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd431172431227%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl431173431229%_))
                                         (let ((_%$%e431174431232%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl431173431229%_))))
                                           (let ((_%$%tl431176431237%_
                                                  (##cdr _%$%e431174431232%_))
                                                 (_%$%hd431175431235%_
                                                  (##car _%$%e431174431232%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd431175431235%_))
                                                 (let ((_%$%e431177431240%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd431175431235%_))))
                                                   (let ((_%$%tl431179431245%_
                                                          (##cdr _%$%e431177431240%_))
                                                         (_%$%hd431178431243%_
                                                          (##car _%$%e431177431240%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl431179431245%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl431176431237%_))
                                                             (let ((_%$%e431180431248%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl431176431237%_))))
                       (let ((_%$%tl431182431253%_ (##cdr _%$%e431180431248%_))
                             (_%$%hd431181431251%_
                              (##car _%$%e431180431248%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl431182431253%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl431170431221%_))
                                 (let ((_%$%e431183431256%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl431170431221%_))))
                                   (let ((_%$%tl431185431261%_
                                          (##cdr _%$%e431183431256%_))
                                         (_%$%hd431184431259%_
                                          (##car _%$%e431183431256%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd431184431259%_))
                                         (let ((_%$%e431186431264%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd431184431259%_))))
                                           (let ((_%$%tl431188431269%_
                                                  (##cdr _%$%e431186431264%_))
                                                 (_%$%hd431187431267%_
                                                  (##car _%$%e431186431264%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd431187431267%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#ref
                                                        _%$%hd431187431267%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl431188431269%_))
                                                         (let ((_%$%e431189431272%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl431188431269%_))))
                   (let ((_%$%tl431191431277%_ (##cdr _%$%e431189431272%_))
                         (_%$%hd431190431275%_ (##car _%$%e431189431272%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl431191431277%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl431185431261%_))
                             (_%__kont435045435046%_
                              _%$%hd431190431275%_
                              _%$%hd431181431251%_
                              _%$%hd431178431243%_)
                             (_%__kont435047435048%_))
                         (_%__kont435047435048%_))))
                 (_%__kont435047435048%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont435047435048%_))
                                                 (_%__kont435047435048%_))))
                                         (_%__kont435047435048%_))))
                                 (_%__kont435047435048%_))
                             (_%__kont435047435048%_))))
                     (_%__kont435047435048%_))
                 (_%__kont435047435048%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont435047435048%_))))
                                         (_%__kont435047435048%_))
                                     (_%__kont435047435048%_))))
                              (_%__match435372435373%_
                               (lambda (_%$%e431132431316%_
                                        _%$%hd431133431319%_
                                        _%$%tl431134431321%_
                                        _%$%e431135431324%_
                                        _%$%hd431136431327%_
                                        _%$%tl431137431329%_
                                        _%$%e431138431332%_
                                        _%$%hd431139431335%_
                                        _%$%tl431140431337%_
                                        _%$%e431141431340%_
                                        _%$%hd431142431343%_
                                        _%$%tl431143431345%_
                                        _%$%e431144431348%_
                                        _%$%hd431145431351%_
                                        _%$%tl431146431353%_
                                        _%$%e431147431356%_
                                        _%$%hd431148431359%_
                                        _%$%tl431149431361%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#quote-syntax
                                        _%$%hd431148431359%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl431149431361%_))
                                         (let ((_%$%e431150431364%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl431149431361%_))))
                                           (let ((_%$%tl431152431369%_
                                                  (##cdr _%$%e431150431364%_))
                                                 (_%$%hd431151431367%_
                                                  (##car _%$%e431150431364%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl431152431369%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl431146431353%_))
                                                     (let ((_%$%e431153431372%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl431146431353%_))))
                                                       (let ((_%$%tl431155431377%_
                                                              (##cdr _%$%e431153431372%_))
                                                             (_%$%hd431154431375%_
                                                              (##car _%$%e431153431372%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd431154431375%_))
                                                             (let ((_%$%e431156431380%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd431154431375%_))))
                       (let ((_%$%tl431158431385%_ (##cdr _%$%e431156431380%_))
                             (_%$%hd431157431383%_
                              (##car _%$%e431156431380%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd431157431383%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd431157431383%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl431158431385%_))
                                     (let ((_%$%e431159431388%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl431158431385%_))))
                                       (let ((_%$%tl431161431393%_
                                              (##cdr _%$%e431159431388%_))
                                             (_%$%hd431160431391%_
                                              (##car _%$%e431159431388%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl431161431393%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl431155431377%_))
                                                 (_%__kont435043435044%_
                                                  _%$%hd431160431391%_
                                                  _%$%hd431151431367%_
                                                  _%$%hd431142431343%_)
                                                 (_%__kont435047435048%_))
                                             (_%__kont435047435048%_))))
                                     (_%__kont435047435048%_))
                                 (_%__kont435047435048%_))
                             (_%__kont435047435048%_))))
                     (_%__kont435047435048%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont435047435048%_))
                                                 (_%__kont435047435048%_))))
                                         (_%__kont435047435048%_))
                                     (_%__kont435047435048%_))))
                              (_%__match435288435289%_
                               (lambda (_%$%e431099431432%_
                                        _%$%hd431100431435%_
                                        _%$%tl431101431437%_
                                        _%$%e431102431440%_
                                        _%$%hd431103431443%_
                                        _%$%tl431104431445%_
                                        _%$%e431105431448%_
                                        _%$%hd431106431451%_
                                        _%$%tl431107431453%_
                                        _%$%e431108431456%_
                                        _%$%hd431109431459%_
                                        _%$%tl431110431461%_
                                        _%$%e431111431464%_
                                        _%$%hd431112431467%_
                                        _%$%tl431113431469%_
                                        _%$%e431114431472%_
                                        _%$%hd431115431475%_
                                        _%$%tl431116431477%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd431115431475%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl431116431477%_))
                                         (let ((_%$%e431117431480%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl431116431477%_))))
                                           (let ((_%$%tl431119431485%_
                                                  (##cdr _%$%e431117431480%_))
                                                 (_%$%hd431118431483%_
                                                  (##car _%$%e431117431480%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl431119431485%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl431113431469%_))
                                                     (let ((_%$%e431120431488%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl431113431469%_))))
                                                       (let ((_%$%tl431122431493%_
                                                              (##cdr _%$%e431120431488%_))
                                                             (_%$%hd431121431491%_
                                                              (##car _%$%e431120431488%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd431121431491%_))
                                                             (let ((_%$%e431123431496%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd431121431491%_))))
                       (let ((_%$%tl431125431501%_ (##cdr _%$%e431123431496%_))
                             (_%$%hd431124431499%_
                              (##car _%$%e431123431496%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd431124431499%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#quote-syntax
                                    _%$%hd431124431499%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl431125431501%_))
                                     (let ((_%$%e431126431504%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl431125431501%_))))
                                       (let ((_%$%tl431128431509%_
                                              (##cdr _%$%e431126431504%_))
                                             (_%$%hd431127431507%_
                                              (##car _%$%e431126431504%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl431128431509%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl431122431493%_))
                                                 (_%__kont435041435042%_
                                                  _%$%hd431127431507%_
                                                  _%$%hd431118431483%_
                                                  _%$%hd431109431459%_)
                                                 (_%__kont435047435048%_))
                                             (_%__kont435047435048%_))))
                                     (_%__kont435047435048%_))
                                 (_%__kont435047435048%_))
                             (_%__kont435047435048%_))))
                     (_%__kont435047435048%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont435047435048%_))
                                                 (_%__kont435047435048%_))))
                                         (_%__kont435047435048%_))
                                     (_%__match435372435373%_
                                      _%$%e431099431432%_
                                      _%$%hd431100431435%_
                                      _%$%tl431101431437%_
                                      _%$%e431102431440%_
                                      _%$%hd431103431443%_
                                      _%$%tl431104431445%_
                                      _%$%e431105431448%_
                                      _%$%hd431106431451%_
                                      _%$%tl431107431453%_
                                      _%$%e431108431456%_
                                      _%$%hd431109431459%_
                                      _%$%tl431110431461%_
                                      _%$%e431111431464%_
                                      _%$%hd431112431467%_
                                      _%$%tl431113431469%_
                                      _%$%e431114431472%_
                                      _%$%hd431115431475%_
                                      _%$%tl431116431477%_))))
                              (_%__match435214435215%_
                               (lambda (_%$%e431072431558%_
                                        _%$%hd431073431561%_
                                        _%$%tl431074431563%_
                                        _%$%e431075431566%_
                                        _%$%hd431076431569%_
                                        _%$%tl431077431571%_
                                        _%$%e431078431574%_
                                        _%$%hd431079431577%_
                                        _%$%tl431080431579%_
                                        _%$%e431081431582%_
                                        _%$%hd431082431585%_
                                        _%$%tl431083431587%_
                                        _%$%e431084431590%_
                                        _%$%hd431085431593%_
                                        _%$%tl431086431595%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd431085431593%_))
                                     (let ((_%$%e431087431598%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd431085431593%_))))
                                       (let ((_%$%tl431089431603%_
                                              (##cdr _%$%e431087431598%_))
                                             (_%$%hd431088431601%_
                                              (##car _%$%e431087431598%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd431088431601%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#quote
                                                    _%$%hd431088431601%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl431089431603%_))
                                                     (let ((_%$%e431090431606%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl431089431603%_))))
                                                       (let ((_%$%tl431092431611%_
                                                              (##cdr _%$%e431090431606%_))
                                                             (_%$%hd431091431609%_
                                                              (##car _%$%e431090431606%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl431092431611%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl431086431595%_))
                         (let ((_%$%e431093431614%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl431086431595%_))))
                           (let ((_%$%tl431095431619%_
                                  (##cdr _%$%e431093431614%_))
                                 (_%$%hd431094431617%_
                                  (##car _%$%e431093431614%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl431095431619%_))
                                 (_%__kont435039435040%_
                                  _%$%hd431094431617%_
                                  _%$%hd431091431609%_
                                  _%$%hd431082431585%_)
                                 (_%__kont435047435048%_))))
                         (_%__kont435047435048%_))
                     (_%__kont435047435048%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont435047435048%_))
                                                 (_%__match435288435289%_
                                                  _%$%e431072431558%_
                                                  _%$%hd431073431561%_
                                                  _%$%tl431074431563%_
                                                  _%$%e431075431566%_
                                                  _%$%hd431076431569%_
                                                  _%$%tl431077431571%_
                                                  _%$%e431078431574%_
                                                  _%$%hd431079431577%_
                                                  _%$%tl431080431579%_
                                                  _%$%e431081431582%_
                                                  _%$%hd431082431585%_
                                                  _%$%tl431083431587%_
                                                  _%$%e431084431590%_
                                                  _%$%hd431085431593%_
                                                  _%$%tl431086431595%_
                                                  _%$%e431087431598%_
                                                  _%$%hd431088431601%_
                                                  _%$%tl431089431603%_))
                                             (_%__kont435047435048%_))))
                                     (_%__kont435047435048%_))))
                              (_%__match435148435149%_
                               (lambda (_%$%e431045431654%_
                                        _%$%hd431046431657%_
                                        _%$%tl431047431659%_
                                        _%$%e431048431662%_
                                        _%$%hd431049431665%_
                                        _%$%tl431050431667%_
                                        _%$%e431051431670%_
                                        _%$%hd431052431673%_
                                        _%$%tl431053431675%_
                                        _%$%e431054431678%_
                                        _%$%hd431055431681%_
                                        _%$%tl431056431683%_
                                        _%$%e431057431686%_
                                        _%$%hd431058431689%_
                                        _%$%tl431059431691%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl431059431691%_))
                                     (let ((_%$%e431060431694%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl431059431691%_))))
                                       (let ((_%$%tl431062431699%_
                                              (##cdr _%$%e431060431694%_))
                                             (_%$%hd431061431697%_
                                              (##car _%$%e431060431694%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd431061431697%_))
                                             (let ((_%$%e431063431702%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd431061431697%_))))
                                               (let ((_%$%tl431065431707%_
                                                      (##cdr _%$%e431063431702%_))
                                                     (_%$%hd431064431705%_
                                                      (##car _%$%e431063431702%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd431064431705%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd431064431705%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl431065431707%_))
                                                             (let ((_%$%e431066431710%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl431065431707%_))))
                       (let ((_%$%tl431068431715%_ (##cdr _%$%e431066431710%_))
                             (_%$%hd431067431713%_
                              (##car _%$%e431066431710%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl431068431715%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl431062431699%_))
                                 (_%__kont435037435038%_
                                  _%$%hd431067431713%_
                                  _%$%hd431058431689%_
                                  _%$%hd431055431681%_)
                                 (_%__match435214435215%_
                                  _%$%e431045431654%_
                                  _%$%hd431046431657%_
                                  _%$%tl431047431659%_
                                  _%$%e431048431662%_
                                  _%$%hd431049431665%_
                                  _%$%tl431050431667%_
                                  _%$%e431051431670%_
                                  _%$%hd431052431673%_
                                  _%$%tl431053431675%_
                                  _%$%e431054431678%_
                                  _%$%hd431055431681%_
                                  _%$%tl431056431683%_
                                  _%$%e431057431686%_
                                  _%$%hd431058431689%_
                                  _%$%tl431059431691%_))
                             (_%__match435214435215%_
                              _%$%e431045431654%_
                              _%$%hd431046431657%_
                              _%$%tl431047431659%_
                              _%$%e431048431662%_
                              _%$%hd431049431665%_
                              _%$%tl431050431667%_
                              _%$%e431051431670%_
                              _%$%hd431052431673%_
                              _%$%tl431053431675%_
                              _%$%e431054431678%_
                              _%$%hd431055431681%_
                              _%$%tl431056431683%_
                              _%$%e431057431686%_
                              _%$%hd431058431689%_
                              _%$%tl431059431691%_))))
                     (_%__match435214435215%_
                      _%$%e431045431654%_
                      _%$%hd431046431657%_
                      _%$%tl431047431659%_
                      _%$%e431048431662%_
                      _%$%hd431049431665%_
                      _%$%tl431050431667%_
                      _%$%e431051431670%_
                      _%$%hd431052431673%_
                      _%$%tl431053431675%_
                      _%$%e431054431678%_
                      _%$%hd431055431681%_
                      _%$%tl431056431683%_
                      _%$%e431057431686%_
                      _%$%hd431058431689%_
                      _%$%tl431059431691%_))
                 (_%__match435214435215%_
                  _%$%e431045431654%_
                  _%$%hd431046431657%_
                  _%$%tl431047431659%_
                  _%$%e431048431662%_
                  _%$%hd431049431665%_
                  _%$%tl431050431667%_
                  _%$%e431051431670%_
                  _%$%hd431052431673%_
                  _%$%tl431053431675%_
                  _%$%e431054431678%_
                  _%$%hd431055431681%_
                  _%$%tl431056431683%_
                  _%$%e431057431686%_
                  _%$%hd431058431689%_
                  _%$%tl431059431691%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match435214435215%_
                                                      _%$%e431045431654%_
                                                      _%$%hd431046431657%_
                                                      _%$%tl431047431659%_
                                                      _%$%e431048431662%_
                                                      _%$%hd431049431665%_
                                                      _%$%tl431050431667%_
                                                      _%$%e431051431670%_
                                                      _%$%hd431052431673%_
                                                      _%$%tl431053431675%_
                                                      _%$%e431054431678%_
                                                      _%$%hd431055431681%_
                                                      _%$%tl431056431683%_
                                                      _%$%e431057431686%_
                                                      _%$%hd431058431689%_
                                                      _%$%tl431059431691%_))))
                                             (_%__match435214435215%_
                                              _%$%e431045431654%_
                                              _%$%hd431046431657%_
                                              _%$%tl431047431659%_
                                              _%$%e431048431662%_
                                              _%$%hd431049431665%_
                                              _%$%tl431050431667%_
                                              _%$%e431051431670%_
                                              _%$%hd431052431673%_
                                              _%$%tl431053431675%_
                                              _%$%e431054431678%_
                                              _%$%hd431055431681%_
                                              _%$%tl431056431683%_
                                              _%$%e431057431686%_
                                              _%$%hd431058431689%_
                                              _%$%tl431059431691%_))))
                                     (_%__match435214435215%_
                                      _%$%e431045431654%_
                                      _%$%hd431046431657%_
                                      _%$%tl431047431659%_
                                      _%$%e431048431662%_
                                      _%$%hd431049431665%_
                                      _%$%tl431050431667%_
                                      _%$%e431051431670%_
                                      _%$%hd431052431673%_
                                      _%$%tl431053431675%_
                                      _%$%e431054431678%_
                                      _%$%hd431055431681%_
                                      _%$%tl431056431683%_
                                      _%$%e431057431686%_
                                      _%$%hd431058431689%_
                                      _%$%tl431059431691%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx435033435034%_))
                             (let ((_%$%e431021431973%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx435033435034%_))))
                               (let ((_%$%tl431023431978%_
                                      (##cdr _%$%e431021431973%_))
                                     (_%$%hd431022431976%_
                                      (##car _%$%e431021431973%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd431022431976%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd431022431976%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl431023431978%_))
                                             (let ((_%$%e431024431981%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl431023431978%_))))
                                               (let ((_%$%tl431026431986%_
                                                      (##cdr _%$%e431024431981%_))
                                                     (_%$%hd431025431984%_
                                                      (##car _%$%e431024431981%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd431025431984%_))
                                                     (let ((_%$%e431027431989%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd431025431984%_))))
                                                       (let ((_%$%tl431029431994%_
                                                              (##cdr _%$%e431027431989%_))
                                                             (_%$%hd431028431992%_
                                                              (##car _%$%e431027431989%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd431028431992%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd431028431992%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl431029431994%_))
                             (let ((_%$%e431030431997%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl431029431994%_))))
                               (let ((_%$%tl431032432002%_
                                      (##cdr _%$%e431030431997%_))
                                     (_%$%hd431031432000%_
                                      (##car _%$%e431030431997%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl431032432002%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl431026431986%_))
                                         (let ((_%$%e431033432005%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl431026431986%_))))
                                           (let ((_%$%tl431035432010%_
                                                  (##cdr _%$%e431033432005%_))
                                                 (_%$%hd431034432008%_
                                                  (##car _%$%e431033432005%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd431034432008%_))
                                                 (let ((_%$%e431036432013%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd431034432008%_))))
                                                   (let ((_%$%tl431038432018%_
                                                          (##cdr _%$%e431036432013%_))
                                                         (_%$%hd431037432016%_
                                                          (##car _%$%e431036432013%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd431037432016%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd431037432016%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl431038432018%_))
                         (let ((_%$%e431039432021%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl431038432018%_))))
                           (let ((_%$%tl431041432026%_
                                  (##cdr _%$%e431039432021%_))
                                 (_%$%hd431040432024%_
                                  (##car _%$%e431039432021%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl431041432026%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl431035432010%_))
                                     (_%__kont435035435036%_
                                      _%$%hd431040432024%_
                                      _%$%hd431031432000%_)
                                     (_%__match435148435149%_
                                      _%$%e431021431973%_
                                      _%$%hd431022431976%_
                                      _%$%tl431023431978%_
                                      _%$%e431024431981%_
                                      _%$%hd431025431984%_
                                      _%$%tl431026431986%_
                                      _%$%e431027431989%_
                                      _%$%hd431028431992%_
                                      _%$%tl431029431994%_
                                      _%$%e431030431997%_
                                      _%$%hd431031432000%_
                                      _%$%tl431032432002%_
                                      _%$%e431033432005%_
                                      _%$%hd431034432008%_
                                      _%$%tl431035432010%_))
                                 (_%__match435148435149%_
                                  _%$%e431021431973%_
                                  _%$%hd431022431976%_
                                  _%$%tl431023431978%_
                                  _%$%e431024431981%_
                                  _%$%hd431025431984%_
                                  _%$%tl431026431986%_
                                  _%$%e431027431989%_
                                  _%$%hd431028431992%_
                                  _%$%tl431029431994%_
                                  _%$%e431030431997%_
                                  _%$%hd431031432000%_
                                  _%$%tl431032432002%_
                                  _%$%e431033432005%_
                                  _%$%hd431034432008%_
                                  _%$%tl431035432010%_))))
                         (_%__match435148435149%_
                          _%$%e431021431973%_
                          _%$%hd431022431976%_
                          _%$%tl431023431978%_
                          _%$%e431024431981%_
                          _%$%hd431025431984%_
                          _%$%tl431026431986%_
                          _%$%e431027431989%_
                          _%$%hd431028431992%_
                          _%$%tl431029431994%_
                          _%$%e431030431997%_
                          _%$%hd431031432000%_
                          _%$%tl431032432002%_
                          _%$%e431033432005%_
                          _%$%hd431034432008%_
                          _%$%tl431035432010%_))
                     (_%__match435148435149%_
                      _%$%e431021431973%_
                      _%$%hd431022431976%_
                      _%$%tl431023431978%_
                      _%$%e431024431981%_
                      _%$%hd431025431984%_
                      _%$%tl431026431986%_
                      _%$%e431027431989%_
                      _%$%hd431028431992%_
                      _%$%tl431029431994%_
                      _%$%e431030431997%_
                      _%$%hd431031432000%_
                      _%$%tl431032432002%_
                      _%$%e431033432005%_
                      _%$%hd431034432008%_
                      _%$%tl431035432010%_))
                 (_%__match435148435149%_
                  _%$%e431021431973%_
                  _%$%hd431022431976%_
                  _%$%tl431023431978%_
                  _%$%e431024431981%_
                  _%$%hd431025431984%_
                  _%$%tl431026431986%_
                  _%$%e431027431989%_
                  _%$%hd431028431992%_
                  _%$%tl431029431994%_
                  _%$%e431030431997%_
                  _%$%hd431031432000%_
                  _%$%tl431032432002%_
                  _%$%e431033432005%_
                  _%$%hd431034432008%_
                  _%$%tl431035432010%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match435148435149%_
                                                  _%$%e431021431973%_
                                                  _%$%hd431022431976%_
                                                  _%$%tl431023431978%_
                                                  _%$%e431024431981%_
                                                  _%$%hd431025431984%_
                                                  _%$%tl431026431986%_
                                                  _%$%e431027431989%_
                                                  _%$%hd431028431992%_
                                                  _%$%tl431029431994%_
                                                  _%$%e431030431997%_
                                                  _%$%hd431031432000%_
                                                  _%$%tl431032432002%_
                                                  _%$%e431033432005%_
                                                  _%$%hd431034432008%_
                                                  _%$%tl431035432010%_))))
                                         (_%__kont435047435048%_))
                                     (_%__kont435047435048%_))))
                             (_%__kont435047435048%_))
                         (_%__match435432435433%_
                          _%$%e431021431973%_
                          _%$%hd431022431976%_
                          _%$%tl431023431978%_
                          _%$%e431024431981%_
                          _%$%hd431025431984%_
                          _%$%tl431026431986%_
                          _%$%e431027431989%_
                          _%$%hd431028431992%_
                          _%$%tl431029431994%_))
                     (_%__kont435047435048%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont435047435048%_))))
                                             (_%__kont435047435048%_))
                                         (_%__kont435047435048%_))
                                     (_%__kont435047435048%_))))
                             (_%__kont435047435048%_)))))))
                (_%countf-symbol427005%_
                 (lambda (_%id430999%_)
                   (let ((_%$e431001%_
                          (let ()
                            (##fast-call gxc#identifier-symbol _%id430999%_))))
                     (if (or (eq? '##vector-length _%$e431001%_)
                             (eq? 'vector-length _%$e431001%_))
                         'vector-length
                         (if (eq? 'values-count _%$e431001%_)
                             'values-count
                             '#f)))))
                (_%eqf-symbol427006%_
                 (lambda (_%sym430985%_)
                   (let ((_%$e430987%_ _%sym430985%_))
                     (if (or (eq? '##eq? _%$e430987%_) (eq? 'eq? _%$e430987%_))
                         'eq?
                         (if (or (eq? '##eqv? _%$e430987%_)
                                 (eq? 'eqv? _%$e430987%_))
                             'eqv?
                             (if (or (eq? '##equal? _%$e430987%_)
                                     (eq? 'equal? _%$e430987%_))
                                 'equal?
                                 (if (eq? 'gx#free-identifier=? _%$e430987%_)
                                     'free-identifier=?
                                     (if (eq? 'gx#stx-eq? _%$e430987%_)
                                         'stx-eq?
                                         '#f))))))))
                (_%eqf-symbol?427007%_
                 (lambda (_%sym430968%_)
                   (let ((_%$e430970%_ _%sym430968%_))
                     (if (or (eq? 'eq? _%$e430970%_)
                             (eq? 'eqv? _%$e430970%_)
                             (eq? 'equal? _%$e430970%_)
                             (eq? 'free-identifier=? _%$e430970%_)
                             (eq? 'stx-eq? _%$e430970%_))
                         '#t
                         '#f))))
                (_%do-assert!427008%_
                 (lambda (_%assert430959%_ _%type430960%_ _%K430961%_)
                   (let ((_%unwind-assert430963%_ _%env-assert426996%_)
                         (_%unwind-type430964%_ _%env-type426997%_))
                     (set! _%env-assert426996%_ _%assert430959%_)
                     (set! _%env-type426997%_ _%type430960%_)
                     (let ((_%val430966%_ (_%K430961%_)))
                       (set! _%env-assert426996%_ _%unwind-assert430963%_)
                       (set! _%env-type426997%_ _%unwind-type430964%_)
                       _%val430966%_))))
                (_%do-bind427009%_
                 (lambda (_%bind430956%_ _%K430957%_)
                   (if (pair? _%bind430956%_)
                       (let ((__tmp437603
                              (let ()
                                (declare (not safe))
                                (_%fold-bind-env427010%_
                                 _%bind430956%_
                                 _%env-bind426998%_))))
                         (declare (not safe))
                         (_%do-bind!427011%_ __tmp437603 _%K430957%_))
                       (_%K430957%_))))
                (_%fold-bind-env427010%_
                 (lambda (_%bind430886%_ _%env430887%_)
                   (let _%lp430889%_ ((_%rest430891%_ _%bind430886%_)
                                      (_%env430892%_ _%env430887%_))
                     (let* ((_%$%rest430893430901%_ _%rest430891%_)
                            (_%$%else430895430909%_ (lambda () _%env430892%_))
                            (_%$%K430897430944%_
                             (lambda (_%rest430912%_ _%bind430913%_)
                               (let* ((_%$%bind430914430921%_ _%bind430913%_)
                                      (_%$%E430916430924%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind430914430921%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K430917430932%_
                                       (lambda (_%expr430927%_ _%id430928%_)
                                         (let* ((_%sexpr430930%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr430927%_))
                                                (__tmp437604
                                                 (cons (cons _%sexpr430930%_
                                                             _%id430928%_)
                                                       _%env430892%_)))
                                           (declare (not safe))
                                           (_%lp430889%_
                                            _%rest430912%_
                                            __tmp437604)))))
                                 (if (pair? _%$%bind430914430921%_)
                                     (let ((_%$%hd430918430935%_
                                            (##car _%$%bind430914430921%_))
                                           (_%$%tl430919430937%_
                                            (##cdr _%$%bind430914430921%_)))
                                       (let* ((_%id430940%_
                                               _%$%hd430918430935%_)
                                              (_%expr430942%_
                                               _%$%tl430919430937%_))
                                         (declare (not safe))
                                         (_%$%K430917430932%_
                                          _%expr430942%_
                                          _%id430940%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E430916430924%_)))))))
                       (if (pair? _%$%rest430893430901%_)
                           (let ((_%$%hd430898430947%_
                                  (##car _%$%rest430893430901%_))
                                 (_%$%tl430899430949%_
                                  (##cdr _%$%rest430893430901%_)))
                             (let* ((_%bind430952%_ _%$%hd430898430947%_)
                                    (_%rest430954%_ _%$%tl430899430949%_))
                               (declare (not safe))
                               (_%$%K430897430944%_
                                _%rest430954%_
                                _%bind430952%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else430895430909%_)))))))
                (_%do-bind!427011%_
                 (lambda (_%env430879%_ _%K430880%_)
                   (let ((_%unwind430882%_ _%env-bind426998%_))
                     (set! _%env-bind426998%_ _%env430879%_)
                     (let ((_%val430884%_ (_%K430880%_)))
                       (set! _%env-bind426998%_ _%unwind430882%_)
                       _%val430884%_))))
                (_%do-splice!427012%_
                 (lambda (_%K430873%_)
                   (let ((_%unwind430875%_ _%prefix-only?426999%_))
                     (set! _%prefix-only?426999%_ '#t)
                     (let ((_%val430877%_ (_%K430873%_)))
                       (set! _%prefix-only?426999%_ _%unwind430875%_)
                       _%val430877%_))))
                (_%optimize-e427013%_
                 (lambda (_%expr430083%_)
                   (let* ((_%__stx435485435486%_ _%expr430083%_)
                          (_%$%g430090430263%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx435485435486%_)))))
                     (let ((_%__kont435487435488%_
                            (lambda (_%$%g430092430845%_
                                     _%$%g430093430846%_
                                     _%$%g430094430847%_)
                              (let ((_%$e430864%_
                                     (let ()
                                       (declare (not safe))
                                       (_%assert-e427016%_
                                        _%$%g430094430847%_))))
                                (if (eq? '#t _%$e430864%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%optimize-e427013%_
                                       _%$%g430093430846%_))
                                    (if (eq? '#f _%$e430864%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%optimize-e427013%_
                                           _%$%g430092430845%_))
                                        (let ((_%K430867%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-t__0__434432434433%_
                                                  _%$%g430093430846%_
                                                  _%$%g430094430847%_)))
                                              (_%E430868%_
                                               (let ()
                                                 (declare (not safe))
                                                 (_%optimize-f__434434434435%_
                                                  _%$%g430092430845%_
                                                  _%$%g430094430847%_))))
                                          (if (equal? (gxc#apply-generate-runtime-repr
                                                       _%K430867%_)
                                                      (gxc#apply-generate-runtime-repr
                                                       _%E430868%_))
                                              _%K430867%_
                                              (cons '%#if
                                                    (cons _%$%g430094430847%_
                                                          (cons _%K430867%_
                                                                (cons _%E430868%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont435489435490%_
                            (lambda (_%$%g430107430774%_ _%$%g430108430775%_)
                              (let ((_%$e430795%_
                                     (let ()
                                       (declare (not safe))
                                       (_%lookup-block427021%_
                                        _%$%g430108430775%_))))
                                (if _%$e430795%_
                                    (let ((_%block430798%_ _%$e430795%_))
                                      (if (let ()
                                            (declare (not safe))
                                            (_%nonlinear-block?427023%_
                                             _%block430798%_))
                                          _%expr430083%_
                                          (let ((__tmp437605
                                                 (let ((__tmp437606
                                                        (let ((__tmp437607
                                                               (lambda (_%$%g430799430802%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%$%g430800430804%_)
                         (cons _%$%g430799430802%_ _%$%g430800430804%_))))
                  (##fast-call foldr__0 __tmp437607 '() _%$%g430107430774%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%inline-block427022%_
                                                    _%block430798%_
                                                    __tmp437606))))
                                            (declare (not safe))
                                            (_%optimize-e427013%_
                                             __tmp437605))))
                                    _%expr430083%_))))
                           (_%__kont435493435494%_
                            (lambda (_%$%g430136430666%_
                                     _%$%g430137430667%_
                                     _%$%g430138430668%_)
                              (let ((_%body430687%_
                                     (let ()
                                       (declare (not safe))
                                       (_%optimize-e427013%_
                                        _%$%g430136430666%_))))
                                (cons '%#let-values
                                      (cons (begin
                                              (let ()
                                                (declare (not safe))
                                                (gx#syntax-check-splice-targets
                                                 _%$%g430137430667%_
                                                 _%$%g430138430668%_))
                                              (let ((__tmp437608
                                                     (lambda (_%$%g430688430692%_
                                                              _%$%g430689430694%_
                                                              _%$%g430690430696%_)
                                                       (cons (cons (cons _%$%g430689430694%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons (cons (let ()
                                         (##fast-call
                                          gx#datum->syntax__0
                                          '#f
                                          '%#ref))
                                       (cons _%$%g430688430692%_ '()))
                                 '()))
                     _%$%g430690430696%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 foldr__1
                                                 __tmp437608
                                                 '()
                                                 _%$%g430137430667%_
                                                 _%$%g430138430668%_)))
                                            (cons _%body430687%_ '()))))))
                           (_%__kont435497435498%_
                            (lambda (_%$%g430174430538%_
                                     _%$%g430175430539%_
                                     _%$%g430176430540%_)
                              (let ((__tmp437609
                                     (map cons
                                          (let ((__tmp437610
                                                 (lambda (_%$%g430558430561%_
                                                          _%$%g430559430563%_)
                                                   (cons _%$%g430558430561%_
                                                         _%$%g430559430563%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp437610
                                             '()
                                             _%$%g430176430540%_))
                                          (let ((__tmp437611
                                                 (lambda (_%$%g430565430568%_
                                                          _%$%g430566430570%_)
                                                   (cons _%$%g430565430568%_
                                                         _%$%g430566430570%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp437611
                                             '()
                                             _%$%g430175430539%_)))))
                                (declare (not safe))
                                (_%bind-e__0__434440434441%_
                                 __tmp437609
                                 _%$%g430174430538%_))))
                           (_%__kont435501435502%_
                            (lambda (_%$%g430206430399%_
                                     _%$%g430207430400%_
                                     _%$%g430208430401%_
                                     _%$%g430209430402%_
                                     _%$%g430210430403%_)
                              (let ((__tmp437612
                                     (lambda ()
                                       (let ((_%expr430445%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-e427013%_
                                                 _%$%g430208430401%_))))
                                         (cons '%#letrec-values
                                               (cons (cons (cons (cons _%$%g430210430403%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               '())
                         (cons (cons '%#lambda
                                     (cons (let ((__tmp437613
                                                  (lambda (_%$%g430446430449%_
                                                           _%$%g430447430451%_)
                                                    (cons _%$%g430446430449%_
                                                          _%$%g430447430451%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp437613
                                              '()
                                              _%$%g430209430402%_))
                                           (cons _%expr430445%_ '())))
                               '()))
                   (let ((__tmp437614
                          (lambda (_%$%g430453430456%_ _%$%g430454430458%_)
                            (cons _%$%g430453430456%_ _%$%g430454430458%_))))
                     (##fast-call
                      foldr__0
                      __tmp437614
                      '()
                      _%$%g430207430400%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%$%g430206430399%_
                                                           '())))))))
                                (declare (not safe))
                                (_%do-splice!427012%_ __tmp437612))))
                           (_%__kont435507435508%_ (lambda () _%expr430083%_)))
                       (let* ((_%__match435694435695%_
                               (lambda (_%$%e430211430275%_
                                        _%$%hd430212430278%_
                                        _%$%tl430213430280%_
                                        _%$%e430214430283%_
                                        _%$%hd430215430286%_
                                        _%$%tl430216430288%_
                                        _%$%e430217430291%_
                                        _%$%hd430218430294%_
                                        _%$%tl430219430296%_
                                        _%$%e430220430299%_
                                        _%$%hd430221430302%_
                                        _%$%tl430222430304%_
                                        _%$%e430223430307%_
                                        _%$%hd430224430310%_
                                        _%$%tl430225430312%_
                                        _%$%e430226430315%_
                                        _%$%hd430227430318%_
                                        _%$%tl430228430320%_
                                        _%$%e430229430323%_
                                        _%$%hd430230430326%_
                                        _%$%tl430231430328%_
                                        _%$%e430232430331%_
                                        _%$%hd430233430334%_
                                        _%$%tl430234430336%_
                                        _%__splice435503435504%_
                                        _%$%target430235430339%_
                                        _%$%tl430237430341%_)
                                 (letrec ((_%$%loop430238430344%_
                                           (lambda (_%$%hd430236430347%_
                                                    _%$%id430242430349%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd430236430347%_))
                                                 (let ((_%$%e430239430351%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd430236430347%_))))
                                                   (let ((_%$%lp-tl430241430356%_
                                                          (##cdr _%$%e430239430351%_))
                                                         (_%$%lp-hd430240430354%_
                                                          (##car _%$%e430239430351%_)))
                                                     (let ((__tmp437615
                                                            (cons _%$%lp-hd430240430354%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%id430242430349%_)))
               (declare (not safe))
               (_%$%loop430238430344%_ _%$%lp-tl430241430356%_ __tmp437615))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id430243430359%_
                                                        (reverse _%$%id430242430349%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl430234430336%_))
                                                       (let ((_%$%e430244430361%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl430234430336%_))))
                 (let ((_%$%tl430246430366%_ (##cdr _%$%e430244430361%_))
                       (_%$%hd430245430364%_ (##car _%$%e430244430361%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl430246430366%_))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl430228430320%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl430219430296%_))
                               (let ((_%__splice435505435506%_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice->vector
                                         _%$%tl430219430296%_
                                         '0))))
                                 (let ((_%$%tl430249430371%_
                                        (##vector-ref
                                         _%__splice435505435506%_
                                         '1))
                                       (_%$%target430247430369%_
                                        (##vector-ref
                                         _%__splice435505435506%_
                                         '0)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl430249430371%_))
                                       (letrec ((_%$%loop430250430374%_
                                                 (lambda (_%$%hd430248430377%_
                                                          _%$%bind430254430379%_)
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd430248430377%_))
                                                       (let ((_%$%e430251430381%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd430248430377%_))))
                 (let ((_%$%lp-tl430253430386%_ (##cdr _%$%e430251430381%_))
                       (_%$%lp-hd430252430384%_ (##car _%$%e430251430381%_)))
                   (let ((__tmp437616
                          (cons _%$%lp-hd430252430384%_
                                _%$%bind430254430379%_)))
                     (declare (not safe))
                     (_%$%loop430250430374%_
                      _%$%lp-tl430253430386%_
                      __tmp437616))))
               (let ((_%$%bind430255430389%_ (reverse _%$%bind430254430379%_)))
                 (if (let () (##fast-call gx#stx-pair? _%$%tl430216430288%_))
                     (let ((_%$%e430256430391%_
                            (let ()
                              (##fast-call gx#stx-e _%$%tl430216430288%_))))
                       (let ((_%$%tl430258430396%_ (##cdr _%$%e430256430391%_))
                             (_%$%hd430257430394%_
                              (##car _%$%e430256430391%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl430258430396%_))
                             (_%__kont435501435502%_
                              _%$%hd430257430394%_
                              _%$%bind430255430389%_
                              _%$%hd430245430364%_
                              _%$%id430243430359%_
                              _%$%hd430224430310%_)
                             (_%__kont435507435508%_))))
                     (_%__kont435507435508%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (let ()
                                           (declare (not safe))
                                           (_%$%loop430250430374%_
                                            _%$%target430247430369%_
                                            '())))
                                       (_%__kont435507435508%_))))
                               (_%__kont435507435508%_))
                           (_%__kont435507435508%_))
                       (_%__kont435507435508%_))))
               (_%__kont435507435508%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop430238430344%_
                                      _%$%target430235430339%_
                                      '())))))
                              (_%__match435636435637%_
                               (lambda (_%$%e430211430275%_
                                        _%$%hd430212430278%_
                                        _%$%tl430213430280%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#letrec-values
                                        _%$%hd430212430278%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl430213430280%_))
                                         (let ((_%$%e430214430283%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl430213430280%_))))
                                           (let ((_%$%tl430216430288%_
                                                  (##cdr _%$%e430214430283%_))
                                                 (_%$%hd430215430286%_
                                                  (##car _%$%e430214430283%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd430215430286%_))
                                                 (let ((_%$%e430217430291%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd430215430286%_))))
                                                   (let ((_%$%tl430219430296%_
                                                          (##cdr _%$%e430217430291%_))
                                                         (_%$%hd430218430294%_
                                                          (##car _%$%e430217430291%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd430218430294%_))
                                                         (let ((_%$%e430220430299%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd430218430294%_))))
                   (let ((_%$%tl430222430304%_ (##cdr _%$%e430220430299%_))
                         (_%$%hd430221430302%_ (##car _%$%e430220430299%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd430221430302%_))
                         (let ((_%$%e430223430307%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd430221430302%_))))
                           (let ((_%$%tl430225430312%_
                                  (##cdr _%$%e430223430307%_))
                                 (_%$%hd430224430310%_
                                  (##car _%$%e430223430307%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl430225430312%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl430222430304%_))
                                     (let ((_%$%e430226430315%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl430222430304%_))))
                                       (let ((_%$%tl430228430320%_
                                              (##cdr _%$%e430226430315%_))
                                             (_%$%hd430227430318%_
                                              (##car _%$%e430226430315%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd430227430318%_))
                                             (let ((_%$%e430229430323%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd430227430318%_))))
                                               (let ((_%$%tl430231430328%_
                                                      (##cdr _%$%e430229430323%_))
                                                     (_%$%hd430230430326%_
                                                      (##car _%$%e430229430323%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd430230430326%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#lambda
                                                            _%$%hd430230430326%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl430231430328%_))
                                                             (let ((_%$%e430232430331%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl430231430328%_))))
                       (let ((_%$%tl430234430336%_ (##cdr _%$%e430232430331%_))
                             (_%$%hd430233430334%_
                              (##car _%$%e430232430331%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair/null?
                                _%$%hd430233430334%_))
                             (let ((_%__splice435503435504%_
                                    (let ()
                                      (##fast-call
                                       gx#syntax-split-splice->vector
                                       _%$%hd430233430334%_
                                       '0))))
                               (let ((_%$%tl430237430341%_
                                      (##vector-ref
                                       _%__splice435503435504%_
                                       '1))
                                     (_%$%target430235430339%_
                                      (##vector-ref
                                       _%__splice435503435504%_
                                       '0)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl430237430341%_))
                                     (_%__match435694435695%_
                                      _%$%e430211430275%_
                                      _%$%hd430212430278%_
                                      _%$%tl430213430280%_
                                      _%$%e430214430283%_
                                      _%$%hd430215430286%_
                                      _%$%tl430216430288%_
                                      _%$%e430217430291%_
                                      _%$%hd430218430294%_
                                      _%$%tl430219430296%_
                                      _%$%e430220430299%_
                                      _%$%hd430221430302%_
                                      _%$%tl430222430304%_
                                      _%$%e430223430307%_
                                      _%$%hd430224430310%_
                                      _%$%tl430225430312%_
                                      _%$%e430226430315%_
                                      _%$%hd430227430318%_
                                      _%$%tl430228430320%_
                                      _%$%e430229430323%_
                                      _%$%hd430230430326%_
                                      _%$%tl430231430328%_
                                      _%$%e430232430331%_
                                      _%$%hd430233430334%_
                                      _%$%tl430234430336%_
                                      _%__splice435503435504%_
                                      _%$%target430235430339%_
                                      _%$%tl430237430341%_)
                                     (_%__kont435507435508%_))))
                             (_%__kont435507435508%_))))
                     (_%__kont435507435508%_))
                 (_%__kont435507435508%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont435507435508%_))))
                                             (_%__kont435507435508%_))))
                                     (_%__kont435507435508%_))
                                 (_%__kont435507435508%_))))
                         (_%__kont435507435508%_))))
                 (_%__kont435507435508%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont435507435508%_))))
                                         (_%__kont435507435508%_))
                                     (_%__kont435507435508%_))))
                              (_%__match435628435629%_
                               (lambda (_%$%e430177430466%_
                                        _%$%hd430178430469%_
                                        _%$%tl430179430471%_
                                        _%$%e430180430474%_
                                        _%$%hd430181430477%_
                                        _%$%tl430182430479%_
                                        _%__splice435499435500%_
                                        _%$%target430183430482%_
                                        _%$%tl430185430484%_)
                                 (letrec ((_%$%loop430186430487%_
                                           (lambda (_%$%hd430184430490%_
                                                    _%$%expr430190430492%_
                                                    _%$%id430191430493%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd430184430490%_))
                                                 (let ((_%$%e430187430495%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd430184430490%_))))
                                                   (let ((_%$%lp-tl430189430500%_
                                                          (##cdr _%$%e430187430495%_))
                                                         (_%$%lp-hd430188430498%_
                                                          (##car _%$%e430187430495%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd430188430498%_))
                                                         (let ((_%$%e430194430503%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd430188430498%_))))
                   (let ((_%$%tl430196430508%_ (##cdr _%$%e430194430503%_))
                         (_%$%hd430195430506%_ (##car _%$%e430194430503%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd430195430506%_))
                         (let ((_%$%e430197430511%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd430195430506%_))))
                           (let ((_%$%tl430199430516%_
                                  (##cdr _%$%e430197430511%_))
                                 (_%$%hd430198430514%_
                                  (##car _%$%e430197430511%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl430199430516%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl430196430508%_))
                                     (let ((_%$%e430200430519%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl430196430508%_))))
                                       (let ((_%$%tl430202430524%_
                                              (##cdr _%$%e430200430519%_))
                                             (_%$%hd430201430522%_
                                              (##car _%$%e430200430519%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl430202430524%_))
                                             (let ((__tmp437618
                                                    (cons _%$%hd430201430522%_
                                                          _%$%expr430190430492%_))
                                                   (__tmp437617
                                                    (cons _%$%hd430198430514%_
                                                          _%$%id430191430493%_)))
                                               (declare (not safe))
                                               (_%$%loop430186430487%_
                                                _%$%lp-tl430189430500%_
                                                __tmp437618
                                                __tmp437617))
                                             (_%__kont435507435508%_))))
                                     (_%__kont435507435508%_))
                                 (_%__kont435507435508%_))))
                         (_%__kont435507435508%_))))
                 (_%__kont435507435508%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id430193430528%_
                                                        (reverse _%$%id430191430493%_))
                                                       (_%$%expr430192430527%_
                                                        (reverse _%$%expr430190430492%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl430182430479%_))
                                                       (let ((_%$%e430203430530%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl430182430479%_))))
                 (let ((_%$%tl430205430535%_ (##cdr _%$%e430203430530%_))
                       (_%$%hd430204430533%_ (##car _%$%e430203430530%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl430205430535%_))
                       (_%__kont435497435498%_
                        _%$%hd430204430533%_
                        _%$%expr430192430527%_
                        _%$%id430193430528%_)
                       (_%__kont435507435508%_))))
               (_%__kont435507435508%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop430186430487%_
                                      _%$%target430183430482%_
                                      '()
                                      '())))))
                              (_%__match435604435605%_
                               (lambda (_%$%e430139430578%_
                                        _%$%hd430140430581%_
                                        _%$%tl430141430583%_
                                        _%$%e430142430586%_
                                        _%$%hd430143430589%_
                                        _%$%tl430144430591%_
                                        _%__splice435495435496%_
                                        _%$%target430145430594%_
                                        _%$%tl430147430596%_)
                                 (letrec ((_%$%loop430148430599%_
                                           (lambda (_%$%hd430146430602%_
                                                    _%$%xid430152430604%_
                                                    _%$%id430153430605%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd430146430602%_))
                                                 (let ((_%$%e430149430607%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd430146430602%_))))
                                                   (let ((_%$%lp-tl430151430612%_
                                                          (##cdr _%$%e430149430607%_))
                                                         (_%$%lp-hd430150430610%_
                                                          (##car _%$%e430149430607%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd430150430610%_))
                                                         (let ((_%$%e430156430615%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd430150430610%_))))
                   (let ((_%$%tl430158430620%_ (##cdr _%$%e430156430615%_))
                         (_%$%hd430157430618%_ (##car _%$%e430156430615%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd430157430618%_))
                         (let ((_%$%e430159430623%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd430157430618%_))))
                           (let ((_%$%tl430161430628%_
                                  (##cdr _%$%e430159430623%_))
                                 (_%$%hd430160430626%_
                                  (##car _%$%e430159430623%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl430161430628%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl430158430620%_))
                                     (let ((_%$%e430162430631%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl430158430620%_))))
                                       (let ((_%$%tl430164430636%_
                                              (##cdr _%$%e430162430631%_))
                                             (_%$%hd430163430634%_
                                              (##car _%$%e430162430631%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd430163430634%_))
                                             (let ((_%$%e430165430639%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd430163430634%_))))
                                               (let ((_%$%tl430167430644%_
                                                      (##cdr _%$%e430165430639%_))
                                                     (_%$%hd430166430642%_
                                                      (##car _%$%e430165430639%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd430166430642%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#ref
                                                            _%$%hd430166430642%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl430167430644%_))
                                                             (let ((_%$%e430168430647%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl430167430644%_))))
                       (let ((_%$%tl430170430652%_ (##cdr _%$%e430168430647%_))
                             (_%$%hd430169430650%_
                              (##car _%$%e430168430647%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl430170430652%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl430164430636%_))
                                 (let ((__tmp437620
                                        (cons _%$%hd430169430650%_
                                              _%$%xid430152430604%_))
                                       (__tmp437619
                                        (cons _%$%hd430160430626%_
                                              _%$%id430153430605%_)))
                                   (declare (not safe))
                                   (_%$%loop430148430599%_
                                    _%$%lp-tl430151430612%_
                                    __tmp437620
                                    __tmp437619))
                                 (_%__match435628435629%_
                                  _%$%e430139430578%_
                                  _%$%hd430140430581%_
                                  _%$%tl430141430583%_
                                  _%$%e430142430586%_
                                  _%$%hd430143430589%_
                                  _%$%tl430144430591%_
                                  _%__splice435495435496%_
                                  _%$%target430145430594%_
                                  _%$%tl430147430596%_))
                             (_%__match435628435629%_
                              _%$%e430139430578%_
                              _%$%hd430140430581%_
                              _%$%tl430141430583%_
                              _%$%e430142430586%_
                              _%$%hd430143430589%_
                              _%$%tl430144430591%_
                              _%__splice435495435496%_
                              _%$%target430145430594%_
                              _%$%tl430147430596%_))))
                     (_%__match435628435629%_
                      _%$%e430139430578%_
                      _%$%hd430140430581%_
                      _%$%tl430141430583%_
                      _%$%e430142430586%_
                      _%$%hd430143430589%_
                      _%$%tl430144430591%_
                      _%__splice435495435496%_
                      _%$%target430145430594%_
                      _%$%tl430147430596%_))
                 (_%__match435628435629%_
                  _%$%e430139430578%_
                  _%$%hd430140430581%_
                  _%$%tl430141430583%_
                  _%$%e430142430586%_
                  _%$%hd430143430589%_
                  _%$%tl430144430591%_
                  _%__splice435495435496%_
                  _%$%target430145430594%_
                  _%$%tl430147430596%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match435628435629%_
                                                      _%$%e430139430578%_
                                                      _%$%hd430140430581%_
                                                      _%$%tl430141430583%_
                                                      _%$%e430142430586%_
                                                      _%$%hd430143430589%_
                                                      _%$%tl430144430591%_
                                                      _%__splice435495435496%_
                                                      _%$%target430145430594%_
                                                      _%$%tl430147430596%_))))
                                             (_%__match435628435629%_
                                              _%$%e430139430578%_
                                              _%$%hd430140430581%_
                                              _%$%tl430141430583%_
                                              _%$%e430142430586%_
                                              _%$%hd430143430589%_
                                              _%$%tl430144430591%_
                                              _%__splice435495435496%_
                                              _%$%target430145430594%_
                                              _%$%tl430147430596%_))))
                                     (_%__match435628435629%_
                                      _%$%e430139430578%_
                                      _%$%hd430140430581%_
                                      _%$%tl430141430583%_
                                      _%$%e430142430586%_
                                      _%$%hd430143430589%_
                                      _%$%tl430144430591%_
                                      _%__splice435495435496%_
                                      _%$%target430145430594%_
                                      _%$%tl430147430596%_))
                                 (_%__match435628435629%_
                                  _%$%e430139430578%_
                                  _%$%hd430140430581%_
                                  _%$%tl430141430583%_
                                  _%$%e430142430586%_
                                  _%$%hd430143430589%_
                                  _%$%tl430144430591%_
                                  _%__splice435495435496%_
                                  _%$%target430145430594%_
                                  _%$%tl430147430596%_))))
                         (_%__match435628435629%_
                          _%$%e430139430578%_
                          _%$%hd430140430581%_
                          _%$%tl430141430583%_
                          _%$%e430142430586%_
                          _%$%hd430143430589%_
                          _%$%tl430144430591%_
                          _%__splice435495435496%_
                          _%$%target430145430594%_
                          _%$%tl430147430596%_))))
                 (_%__match435628435629%_
                  _%$%e430139430578%_
                  _%$%hd430140430581%_
                  _%$%tl430141430583%_
                  _%$%e430142430586%_
                  _%$%hd430143430589%_
                  _%$%tl430144430591%_
                  _%__splice435495435496%_
                  _%$%target430145430594%_
                  _%$%tl430147430596%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id430155430656%_
                                                        (reverse _%$%id430153430605%_))
                                                       (_%$%xid430154430655%_
                                                        (reverse _%$%xid430152430604%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl430144430591%_))
                                                       (let ((_%$%e430171430658%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl430144430591%_))))
                 (let ((_%$%tl430173430663%_ (##cdr _%$%e430171430658%_))
                       (_%$%hd430172430661%_ (##car _%$%e430171430658%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl430173430663%_))
                       (_%__kont435493435494%_
                        _%$%hd430172430661%_
                        _%$%xid430154430655%_
                        _%$%id430155430656%_)
                       (_%__match435628435629%_
                        _%$%e430139430578%_
                        _%$%hd430140430581%_
                        _%$%tl430141430583%_
                        _%$%e430142430586%_
                        _%$%hd430143430589%_
                        _%$%tl430144430591%_
                        _%__splice435495435496%_
                        _%$%target430145430594%_
                        _%$%tl430147430596%_))))
               (_%__match435628435629%_
                _%$%e430139430578%_
                _%$%hd430140430581%_
                _%$%tl430141430583%_
                _%$%e430142430586%_
                _%$%hd430143430589%_
                _%$%tl430144430591%_
                _%__splice435495435496%_
                _%$%target430145430594%_
                _%$%tl430147430596%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop430148430599%_
                                      _%$%target430145430594%_
                                      '()
                                      '())))))
                              (_%__match435588435589%_
                               (lambda (_%$%e430139430578%_
                                        _%$%hd430140430581%_
                                        _%$%tl430141430583%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd430140430581%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl430141430583%_))
                                         (let ((_%$%e430142430586%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl430141430583%_))))
                                           (let ((_%$%tl430144430591%_
                                                  (##cdr _%$%e430142430586%_))
                                                 (_%$%hd430143430589%_
                                                  (##car _%$%e430142430586%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd430143430589%_))
                                                 (let ((_%__splice435495435496%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd430143430589%_
                                                           '0))))
                                                   (let ((_%$%tl430147430596%_
                                                          (##vector-ref
                                                           _%__splice435495435496%_
                                                           '1))
                                                         (_%$%target430145430594%_
                                                          (##vector-ref
                                                           _%__splice435495435496%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl430147430596%_))
                                                         (_%__match435604435605%_
                                                          _%$%e430139430578%_
                                                          _%$%hd430140430581%_
                                                          _%$%tl430141430583%_
                                                          _%$%e430142430586%_
                                                          _%$%hd430143430589%_
                                                          _%$%tl430144430591%_
                                                          _%__splice435495435496%_
                                                          _%$%target430145430594%_
                                                          _%$%tl430147430596%_)
                                                         (_%__kont435507435508%_))))
                                                 (_%__kont435507435508%_))))
                                         (_%__kont435507435508%_))
                                     (_%__match435636435637%_
                                      _%$%e430139430578%_
                                      _%$%hd430140430581%_
                                      _%$%tl430141430583%_))))
                              (_%__match435580435581%_
                               (lambda (_%$%e430109430704%_
                                        _%$%hd430110430707%_
                                        _%$%tl430111430709%_
                                        _%$%e430112430712%_
                                        _%$%hd430113430715%_
                                        _%$%tl430114430717%_
                                        _%$%e430115430720%_
                                        _%$%hd430116430723%_
                                        _%$%tl430117430725%_
                                        _%$%e430118430728%_
                                        _%$%hd430119430731%_
                                        _%$%tl430120430733%_
                                        _%__splice435491435492%_
                                        _%$%target430121430736%_
                                        _%$%tl430123430738%_)
                                 (letrec ((_%$%loop430124430741%_
                                           (lambda (_%$%hd430122430744%_
                                                    _%$%id430128430746%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd430122430744%_))
                                                 (let ((_%$%e430125430748%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd430122430744%_))))
                                                   (let ((_%$%lp-tl430127430753%_
                                                          (##cdr _%$%e430125430748%_))
                                                         (_%$%lp-hd430126430751%_
                                                          (##car _%$%e430125430748%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd430126430751%_))
                                                         (let ((_%$%e430130430756%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd430126430751%_))))
                   (let ((_%$%tl430132430761%_ (##cdr _%$%e430130430756%_))
                         (_%$%hd430131430759%_ (##car _%$%e430130430756%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd430131430759%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd430131430759%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl430132430761%_))
                                 (let ((_%$%e430133430764%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl430132430761%_))))
                                   (let ((_%$%tl430135430769%_
                                          (##cdr _%$%e430133430764%_))
                                         (_%$%hd430134430767%_
                                          (##car _%$%e430133430764%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl430135430769%_))
                                         (let ((__tmp437621
                                                (cons _%$%hd430134430767%_
                                                      _%$%id430128430746%_)))
                                           (declare (not safe))
                                           (_%$%loop430124430741%_
                                            _%$%lp-tl430127430753%_
                                            __tmp437621))
                                         (_%__kont435507435508%_))))
                                 (_%__kont435507435508%_))
                             (_%__kont435507435508%_))
                         (_%__kont435507435508%_))))
                 (_%__kont435507435508%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%id430129430772%_
                                                        (reverse _%$%id430128430746%_)))
                                                   (_%__kont435489435490%_
                                                    _%$%id430129430772%_
                                                    _%$%hd430119430731%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop430124430741%_
                                      _%$%target430121430736%_
                                      '())))))
                              (_%__match435546435547%_
                               (lambda (_%$%e430109430704%_
                                        _%$%hd430110430707%_
                                        _%$%tl430111430709%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd430110430707%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl430111430709%_))
                                         (let ((_%$%e430112430712%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl430111430709%_))))
                                           (let ((_%$%tl430114430717%_
                                                  (##cdr _%$%e430112430712%_))
                                                 (_%$%hd430113430715%_
                                                  (##car _%$%e430112430712%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd430113430715%_))
                                                 (let ((_%$%e430115430720%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd430113430715%_))))
                                                   (let ((_%$%tl430117430725%_
                                                          (##cdr _%$%e430115430720%_))
                                                         (_%$%hd430116430723%_
                                                          (##car _%$%e430115430720%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd430116430723%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd430116430723%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl430117430725%_))
                         (let ((_%$%e430118430728%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl430117430725%_))))
                           (let ((_%$%tl430120430733%_
                                  (##cdr _%$%e430118430728%_))
                                 (_%$%hd430119430731%_
                                  (##car _%$%e430118430728%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl430120430733%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair/null?
                                        _%$%tl430114430717%_))
                                     (let ((_%__splice435491435492%_
                                            (let ()
                                              (##fast-call
                                               gx#syntax-split-splice->vector
                                               _%$%tl430114430717%_
                                               '0))))
                                       (let ((_%$%tl430123430738%_
                                              (##vector-ref
                                               _%__splice435491435492%_
                                               '1))
                                             (_%$%target430121430736%_
                                              (##vector-ref
                                               _%__splice435491435492%_
                                               '0)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl430123430738%_))
                                             (_%__match435580435581%_
                                              _%$%e430109430704%_
                                              _%$%hd430110430707%_
                                              _%$%tl430111430709%_
                                              _%$%e430112430712%_
                                              _%$%hd430113430715%_
                                              _%$%tl430114430717%_
                                              _%$%e430115430720%_
                                              _%$%hd430116430723%_
                                              _%$%tl430117430725%_
                                              _%$%e430118430728%_
                                              _%$%hd430119430731%_
                                              _%$%tl430120430733%_
                                              _%__splice435491435492%_
                                              _%$%target430121430736%_
                                              _%$%tl430123430738%_)
                                             (_%__kont435507435508%_))))
                                     (_%__kont435507435508%_))
                                 (_%__kont435507435508%_))))
                         (_%__kont435507435508%_))
                     (_%__kont435507435508%_))
                 (_%__kont435507435508%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont435507435508%_))))
                                         (_%__kont435507435508%_))
                                     (_%__match435588435589%_
                                      _%$%e430109430704%_
                                      _%$%hd430110430707%_
                                      _%$%tl430111430709%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx435485435486%_))
                             (let ((_%$%e430095430813%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx435485435486%_))))
                               (let ((_%$%tl430097430818%_
                                      (##cdr _%$%e430095430813%_))
                                     (_%$%hd430096430816%_
                                      (##car _%$%e430095430813%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd430096430816%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#if
                                            _%$%hd430096430816%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl430097430818%_))
                                             (let ((_%$%e430098430821%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl430097430818%_))))
                                               (let ((_%$%tl430100430826%_
                                                      (##cdr _%$%e430098430821%_))
                                                     (_%$%hd430099430824%_
                                                      (##car _%$%e430098430821%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl430100430826%_))
                                                     (let ((_%$%e430101430829%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl430100430826%_))))
                                                       (let ((_%$%tl430103430834%_
                                                              (##cdr _%$%e430101430829%_))
                                                             (_%$%hd430102430832%_
                                                              (##car _%$%e430101430829%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl430103430834%_))
                                                             (let ((_%$%e430104430837%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl430103430834%_))))
                       (let ((_%$%tl430106430842%_ (##cdr _%$%e430104430837%_))
                             (_%$%hd430105430840%_
                              (##car _%$%e430104430837%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl430106430842%_))
                             (_%__kont435487435488%_
                              _%$%hd430105430840%_
                              _%$%hd430102430832%_
                              _%$%hd430099430824%_)
                             (_%__kont435507435508%_))))
                     (_%__kont435507435508%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont435507435508%_))))
                                             (_%__kont435507435508%_))
                                         (_%__match435546435547%_
                                          _%$%e430095430813%_
                                          _%$%hd430096430816%_
                                          _%$%tl430097430818%_))
                                     (_%__kont435507435508%_))))
                             (_%__kont435507435508%_)))))))
                (_%optimize-t__434430434431%_
                 (lambda (_%expr430066%_ _%test430067%_ _%continue430068%_)
                   (let ((__tmp437623 (cons (cons _%test430067%_ '#t) '()))
                         (__tmp437622
                          (lambda () (_%continue430068%_ _%expr430066%_))))
                     (declare (not safe))
                     (_%do-assert427002%_ __tmp437623 __tmp437622))))
                (_%optimize-t__0__434432434433%_
                 (lambda (_%expr430074%_ _%test430075%_)
                   (let ((_%continue430077%_ _%optimize-e427013%_))
                     (declare (not safe))
                     (_%optimize-t__434430434431%_
                      _%expr430074%_
                      _%test430075%_
                      _%continue430077%_))))
                (_%optimize-t427014%_
                 (lambda (_g437624_
                          _g437625_
                          #!optional
                          (_g437626_ '#!missing-argument))
                   (cond ((##eq? _g437626_ '#!missing-argument)
                          ((lambda (_%expr430074%_ _%test430075%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__0__434432434433%_
                                _%expr430074%_
                                _%test430075%_)))
                           _g437624_
                           _g437625_))
                         (else
                          ((lambda (_%expr430079%_
                                    _%test430080%_
                                    _%continue430081%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-t__434430434431%_
                                _%expr430079%_
                                _%test430080%_
                                _%continue430081%_)))
                           _g437624_
                           _g437625_
                           _g437626_)))))
                (_%optimize-f__434434434435%_
                 (lambda (_%expr429164%_ _%test429165%_)
                   (let ((__tmp437644
                          (if _%test429165%_
                              (cons (cons _%test429165%_ '#f) '())
                              '()))
                         (__tmp437627
                          (lambda ()
                            (let* ((_%__stx435735435736%_ _%expr429164%_)
                                   (_%$%g429173429346%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx435735435736%_)))))
                              (let ((_%__kont435737435738%_
                                     (lambda (_%$%g429175429920%_
                                              _%$%g429176429921%_)
                                       (let ((_%$e429941%_
                                              (let ()
                                                (declare (not safe))
                                                (_%lookup-block427021%_
                                                 _%$%g429176429921%_))))
                                         (if _%$e429941%_
                                             (let ((_%block429944%_
                                                    _%$e429941%_))
                                               (if (let ()
                                                     (declare (not safe))
                                                     (_%nonlinear-block?427023%_
                                                      _%block429944%_))
                                                   _%expr429164%_
                                                   (let* ((_%inline429953%_
                                                           (let ((__tmp437628
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ((__tmp437629
                                 (lambda (_%$%g429945429948%_
                                          _%$%g429946429950%_)
                                   (cons _%$%g429945429948%_
                                         _%$%g429946429950%_))))
                            (##fast-call
                             foldr__0
                             __tmp437629
                             '()
                             _%$%g429175429920%_))))
                     (declare (not safe))
                     (_%inline-block427022%_ _%block429944%_ __tmp437628)))
                  (_%__stx435697435698%_ _%inline429953%_)
                  (_%$%g429956429977%_
                   (lambda ()
                     (let ()
                       (declare (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%__stx435697435698%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ((_%__kont435699435700%_
                                                            (lambda (_%$%g429958430021%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g429959430022%_
                             _%$%g429960430023%_)
                      (let ((_%$e430045%_
                             (let ()
                               (declare (not safe))
                               (_%assert-e427016%_ _%$%g429960430023%_))))
                        (if (eq? '#t _%$e430045%_)
                            (if _%prefix-only?426999%_
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__434436434437%_
                                   _%$%g429959430022%_))
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-e427013%_ _%$%g429959430022%_)))
                            (if (eq? '#f _%$e430045%_)
                                (let ()
                                  (declare (not safe))
                                  (_%optimize-f__0__434436434437%_
                                   _%$%g429958430021%_))
                                _%expr429164%_)))))
                   (_%__kont435701435702%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (_%optimize-f__0__434436434437%_ _%inline429953%_)))))
               (if (let () (##fast-call gx#stx-pair? _%__stx435697435698%_))
                   (let ((_%$%e429961429989%_
                          (let ()
                            (##fast-call gx#stx-e _%__stx435697435698%_))))
                     (let ((_%$%tl429963429994%_ (##cdr _%$%e429961429989%_))
                           (_%$%hd429962429992%_ (##car _%$%e429961429989%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd429962429992%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#if
                                  _%$%hd429962429992%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl429963429994%_))
                                   (let ((_%$%e429964429997%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl429963429994%_))))
                                     (let ((_%$%tl429966430002%_
                                            (##cdr _%$%e429964429997%_))
                                           (_%$%hd429965430000%_
                                            (##car _%$%e429964429997%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl429966430002%_))
                                           (let ((_%$%e429967430005%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl429966430002%_))))
                                             (let ((_%$%tl429969430010%_
                                                    (##cdr _%$%e429967430005%_))
                                                   (_%$%hd429968430008%_
                                                    (##car _%$%e429967430005%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl429969430010%_))
                                                   (let ((_%$%e429970430013%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl429969430010%_))))
                                                     (let ((_%$%tl429972430018%_
                                                            (##cdr _%$%e429970430013%_))
                                                           (_%$%hd429971430016%_
                                                            (##car _%$%e429970430013%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl429972430018%_))
                                                           (_%__kont435699435700%_
                                                            _%$%hd429971430016%_
                                                            _%$%hd429968430008%_
                                                            _%$%hd429965430000%_)
                                                           (_%__kont435701435702%_))))
                                                   (_%__kont435701435702%_))))
                                           (_%__kont435701435702%_))))
                                   (_%__kont435701435702%_))
                               (_%__kont435701435702%_))
                           (_%__kont435701435702%_))))
                   (_%__kont435701435702%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             _%expr429164%_))))
                                    (_%__kont435741435742%_
                                     (lambda (_%$%g429204429820%_
                                              _%$%g429205429821%_
                                              _%$%g429206429822%_)
                                       (let ((_%$e429839%_
                                              (let ()
                                                (declare (not safe))
                                                (_%assert-e427016%_
                                                 _%$%g429206429822%_))))
                                         (if (eq? '#t _%$e429839%_)
                                             (if _%prefix-only?426999%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__434436434437%_
                                                    _%$%g429205429821%_))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-e427013%_
                                                    _%$%g429205429821%_)))
                                             (if (eq? '#f _%$e429839%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%optimize-f__0__434436434437%_
                                                    _%$%g429204429820%_))
                                                 (let ((_%K429842%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-t__434430434431%_
                                                           _%$%g429205429821%_
                                                           _%$%g429206429822%_
                                                           _%optimize-f427015%_)))
                                                       (_%E429843%_
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%optimize-f__434434434435%_
                                                           _%$%g429204429820%_
                                                           _%$%g429206429822%_))))
                                                   (if (equal? (gxc#apply-generate-runtime-repr
                                                                _%K429842%_)
                                                               (gxc#apply-generate-runtime-repr
                                                                _%E429843%_))
                                                       _%K429842%_
                                                       (cons '%#if
                                                             (cons _%$%g429206429822%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%K429842%_ (cons _%E429843%_ '())))))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                    (_%__kont435743435744%_
                                     (lambda (_%$%g429219429750%_
                                              _%$%g429220429751%_
                                              _%$%g429221429752%_)
                                       (let ((_%body429771%_
                                              (let ()
                                                (declare (not safe))
                                                (_%optimize-f__0__434436434437%_
                                                 _%$%g429219429750%_))))
                                         (cons '%#let-values
                                               (cons (begin
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#syntax-check-splice-targets
                                                          _%$%g429220429751%_
                                                          _%$%g429221429752%_))
                                                       (let ((__tmp437630
                                                              (lambda (_%$%g429772429776%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g429773429778%_
                               _%$%g429774429780%_)
                        (cons (cons (cons _%$%g429773429778%_ '())
                                    (cons (cons (let ()
                                                  (##fast-call
                                                   gx#datum->syntax__0
                                                   '#f
                                                   '%#ref))
                                                (cons _%$%g429772429776%_ '()))
                                          '()))
                              _%$%g429774429780%_))))
                 (##fast-call
                  foldr__1
                  __tmp437630
                  '()
                  _%$%g429220429751%_
                  _%$%g429221429752%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body429771%_
                                                           '()))))))
                                    (_%__kont435747435748%_
                                     (lambda (_%$%g429257429622%_
                                              _%$%g429258429623%_
                                              _%$%g429259429624%_)
                                       (let ((__tmp437631
                                              (map cons
                                                   (let ((__tmp437632
                                                          (lambda (_%$%g429642429645%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g429643429647%_)
                    (cons _%$%g429642429645%_ _%$%g429643429647%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp437632
                                                      '()
                                                      _%$%g429259429624%_))
                                                   (let ((__tmp437633
                                                          (lambda (_%$%g429649429652%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g429650429654%_)
                    (cons _%$%g429649429652%_ _%$%g429650429654%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      foldr__0
                                                      __tmp437633
                                                      '()
                                                      _%$%g429258429623%_)))))
                                         (declare (not safe))
                                         (_%bind-e__434438434439%_
                                          __tmp437631
                                          _%$%g429257429622%_
                                          _%optimize-f427015%_))))
                                    (_%__kont435751435752%_
                                     (lambda (_%$%g429289429482%_
                                              _%$%g429290429483%_
                                              _%$%g429291429484%_
                                              _%$%g429292429485%_
                                              _%$%g429293429486%_)
                                       (let ((__tmp437634
                                              (lambda ()
                                                (let ((_%expr429529%_
                                                       (let ()
                                                         (declare (not safe))
                                                         (_%optimize-f__0__434436434437%_
                                                          _%$%g429291429484%_))))
                                                  (cons '%#letrec-values
                                                        (cons (cons (cons (cons _%$%g429293429486%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                        '())
                                  (cons (cons '%#lambda
                                              (cons (let ((__tmp437635
                                                           (lambda (_%$%g429530429533%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%g429531429535%_)
                     (cons _%$%g429530429533%_ _%$%g429531429535%_))))
              (##fast-call foldr__0 __tmp437635 '() _%$%g429292429485%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%expr429529%_ '())))
                                        '()))
                            (let ((__tmp437636
                                   (lambda (_%$%g429537429540%_
                                            _%$%g429538429542%_)
                                     (cons _%$%g429537429540%_
                                           _%$%g429538429542%_))))
                              (##fast-call
                               foldr__0
                               __tmp437636
                               '()
                               _%$%g429290429483%_)))
                      (cons _%$%g429289429482%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                         (declare (not safe))
                                         (_%do-splice!427012%_ __tmp437634))))
                                    (_%__kont435757435758%_
                                     (lambda () _%expr429164%_)))
                                (let* ((_%__match435944435945%_
                                        (lambda (_%$%e429294429358%_
                                                 _%$%hd429295429361%_
                                                 _%$%tl429296429363%_
                                                 _%$%e429297429366%_
                                                 _%$%hd429298429369%_
                                                 _%$%tl429299429371%_
                                                 _%$%e429300429374%_
                                                 _%$%hd429301429377%_
                                                 _%$%tl429302429379%_
                                                 _%$%e429303429382%_
                                                 _%$%hd429304429385%_
                                                 _%$%tl429305429387%_
                                                 _%$%e429306429390%_
                                                 _%$%hd429307429393%_
                                                 _%$%tl429308429395%_
                                                 _%$%e429309429398%_
                                                 _%$%hd429310429401%_
                                                 _%$%tl429311429403%_
                                                 _%$%e429312429406%_
                                                 _%$%hd429313429409%_
                                                 _%$%tl429314429411%_
                                                 _%$%e429315429414%_
                                                 _%$%hd429316429417%_
                                                 _%$%tl429317429419%_
                                                 _%__splice435753435754%_
                                                 _%$%target429318429422%_
                                                 _%$%tl429320429424%_)
                                          (letrec ((_%$%loop429321429427%_
                                                    (lambda (_%$%hd429319429430%_
                                                             _%$%id429325429432%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd429319429430%_))
                                                          (let ((_%$%e429322429434%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd429319429430%_))))
                    (let ((_%$%lp-tl429324429439%_ (##cdr _%$%e429322429434%_))
                          (_%$%lp-hd429323429437%_
                           (##car _%$%e429322429434%_)))
                      (let ((__tmp437637
                             (cons _%$%lp-hd429323429437%_
                                   _%$%id429325429432%_)))
                        (declare (not safe))
                        (_%$%loop429321429427%_
                         _%$%lp-tl429324429439%_
                         __tmp437637))))
                  (let ((_%$%id429326429442%_ (reverse _%$%id429325429432%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl429317429419%_))
                        (let ((_%$%e429327429444%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl429317429419%_))))
                          (let ((_%$%tl429329429449%_
                                 (##cdr _%$%e429327429444%_))
                                (_%$%hd429328429447%_
                                 (##car _%$%e429327429444%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl429329429449%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl429311429403%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl429302429379%_))
                                        (let ((_%__splice435755435756%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl429302429379%_
                                                  '0))))
                                          (let ((_%$%tl429332429454%_
                                                 (##vector-ref
                                                  _%__splice435755435756%_
                                                  '1))
                                                (_%$%target429330429452%_
                                                 (##vector-ref
                                                  _%__splice435755435756%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl429332429454%_))
                                                (letrec ((_%$%loop429333429457%_
                                                          (lambda (_%$%hd429331429460%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%bind429337429462%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd429331429460%_))
                        (let ((_%$%e429334429464%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd429331429460%_))))
                          (let ((_%$%lp-tl429336429469%_
                                 (##cdr _%$%e429334429464%_))
                                (_%$%lp-hd429335429467%_
                                 (##car _%$%e429334429464%_)))
                            (let ((__tmp437638
                                   (cons _%$%lp-hd429335429467%_
                                         _%$%bind429337429462%_)))
                              (declare (not safe))
                              (_%$%loop429333429457%_
                               _%$%lp-tl429336429469%_
                               __tmp437638))))
                        (let ((_%$%bind429338429472%_
                               (reverse _%$%bind429337429462%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl429299429371%_))
                              (let ((_%$%e429339429474%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl429299429371%_))))
                                (let ((_%$%tl429341429479%_
                                       (##cdr _%$%e429339429474%_))
                                      (_%$%hd429340429477%_
                                       (##car _%$%e429339429474%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl429341429479%_))
                                      (_%__kont435751435752%_
                                       _%$%hd429340429477%_
                                       _%$%bind429338429472%_
                                       _%$%hd429328429447%_
                                       _%$%id429326429442%_
                                       _%$%hd429307429393%_)
                                      (_%__kont435757435758%_))))
                              (_%__kont435757435758%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop429333429457%_
                                                     _%$%target429330429452%_
                                                     '())))
                                                (_%__kont435757435758%_))))
                                        (_%__kont435757435758%_))
                                    (_%__kont435757435758%_))
                                (_%__kont435757435758%_))))
                        (_%__kont435757435758%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop429321429427%_
                                               _%$%target429318429422%_
                                               '())))))
                                       (_%__match435886435887%_
                                        (lambda (_%$%e429294429358%_
                                                 _%$%hd429295429361%_
                                                 _%$%tl429296429363%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#letrec-values
                                                 _%$%hd429295429361%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl429296429363%_))
                                                  (let ((_%$%e429297429366%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl429296429363%_))))
                                                    (let ((_%$%tl429299429371%_
                                                           (##cdr _%$%e429297429366%_))
                                                          (_%$%hd429298429369%_
                                                           (##car _%$%e429297429366%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd429298429369%_))
                                                          (let ((_%$%e429300429374%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd429298429369%_))))
                    (let ((_%$%tl429302429379%_ (##cdr _%$%e429300429374%_))
                          (_%$%hd429301429377%_ (##car _%$%e429300429374%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd429301429377%_))
                          (let ((_%$%e429303429382%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd429301429377%_))))
                            (let ((_%$%tl429305429387%_
                                   (##cdr _%$%e429303429382%_))
                                  (_%$%hd429304429385%_
                                   (##car _%$%e429303429382%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd429304429385%_))
                                  (let ((_%$%e429306429390%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd429304429385%_))))
                                    (let ((_%$%tl429308429395%_
                                           (##cdr _%$%e429306429390%_))
                                          (_%$%hd429307429393%_
                                           (##car _%$%e429306429390%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl429308429395%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl429305429387%_))
                                              (let ((_%$%e429309429398%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl429305429387%_))))
                                                (let ((_%$%tl429311429403%_
                                                       (##cdr _%$%e429309429398%_))
                                                      (_%$%hd429310429401%_
                                                       (##car _%$%e429309429398%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd429310429401%_))
                                                      (let ((_%$%e429312429406%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd429310429401%_))))
                                                        (let ((_%$%tl429314429411%_
                                                               (##cdr _%$%e429312429406%_))
                                                              (_%$%hd429313429409%_
                                                               (##car _%$%e429312429406%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd429313429409%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#lambda
                             _%$%hd429313429409%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl429314429411%_))
                              (let ((_%$%e429315429414%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl429314429411%_))))
                                (let ((_%$%tl429317429419%_
                                       (##cdr _%$%e429315429414%_))
                                      (_%$%hd429316429417%_
                                       (##car _%$%e429315429414%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd429316429417%_))
                                      (let ((_%__splice435753435754%_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice->vector
                                                _%$%hd429316429417%_
                                                '0))))
                                        (let ((_%$%tl429320429424%_
                                               (##vector-ref
                                                _%__splice435753435754%_
                                                '1))
                                              (_%$%target429318429422%_
                                               (##vector-ref
                                                _%__splice435753435754%_
                                                '0)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl429320429424%_))
                                              (_%__match435944435945%_
                                               _%$%e429294429358%_
                                               _%$%hd429295429361%_
                                               _%$%tl429296429363%_
                                               _%$%e429297429366%_
                                               _%$%hd429298429369%_
                                               _%$%tl429299429371%_
                                               _%$%e429300429374%_
                                               _%$%hd429301429377%_
                                               _%$%tl429302429379%_
                                               _%$%e429303429382%_
                                               _%$%hd429304429385%_
                                               _%$%tl429305429387%_
                                               _%$%e429306429390%_
                                               _%$%hd429307429393%_
                                               _%$%tl429308429395%_
                                               _%$%e429309429398%_
                                               _%$%hd429310429401%_
                                               _%$%tl429311429403%_
                                               _%$%e429312429406%_
                                               _%$%hd429313429409%_
                                               _%$%tl429314429411%_
                                               _%$%e429315429414%_
                                               _%$%hd429316429417%_
                                               _%$%tl429317429419%_
                                               _%__splice435753435754%_
                                               _%$%target429318429422%_
                                               _%$%tl429320429424%_)
                                              (_%__kont435757435758%_))))
                                      (_%__kont435757435758%_))))
                              (_%__kont435757435758%_))
                          (_%__kont435757435758%_))
                      (_%__kont435757435758%_))))
              (_%__kont435757435758%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont435757435758%_))
                                          (_%__kont435757435758%_))))
                                  (_%__kont435757435758%_))))
                          (_%__kont435757435758%_))))
                  (_%__kont435757435758%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont435757435758%_))
                                              (_%__kont435757435758%_))))
                                       (_%__match435878435879%_
                                        (lambda (_%$%e429260429550%_
                                                 _%$%hd429261429553%_
                                                 _%$%tl429262429555%_
                                                 _%$%e429263429558%_
                                                 _%$%hd429264429561%_
                                                 _%$%tl429265429563%_
                                                 _%__splice435749435750%_
                                                 _%$%target429266429566%_
                                                 _%$%tl429268429568%_)
                                          (letrec ((_%$%loop429269429571%_
                                                    (lambda (_%$%hd429267429574%_
                                                             _%$%expr429273429576%_
                                                             _%$%id429274429577%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd429267429574%_))
                                                          (let ((_%$%e429270429579%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd429267429574%_))))
                    (let ((_%$%lp-tl429272429584%_ (##cdr _%$%e429270429579%_))
                          (_%$%lp-hd429271429582%_
                           (##car _%$%e429270429579%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd429271429582%_))
                          (let ((_%$%e429277429587%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd429271429582%_))))
                            (let ((_%$%tl429279429592%_
                                   (##cdr _%$%e429277429587%_))
                                  (_%$%hd429278429590%_
                                   (##car _%$%e429277429587%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd429278429590%_))
                                  (let ((_%$%e429280429595%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd429278429590%_))))
                                    (let ((_%$%tl429282429600%_
                                           (##cdr _%$%e429280429595%_))
                                          (_%$%hd429281429598%_
                                           (##car _%$%e429280429595%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl429282429600%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl429279429592%_))
                                              (let ((_%$%e429283429603%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl429279429592%_))))
                                                (let ((_%$%tl429285429608%_
                                                       (##cdr _%$%e429283429603%_))
                                                      (_%$%hd429284429606%_
                                                       (##car _%$%e429283429603%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl429285429608%_))
                                                      (let ((__tmp437640
                                                             (cons _%$%hd429284429606%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr429273429576%_))
                    (__tmp437639
                     (cons _%$%hd429281429598%_ _%$%id429274429577%_)))
                (declare (not safe))
                (_%$%loop429269429571%_
                 _%$%lp-tl429272429584%_
                 __tmp437640
                 __tmp437639))
              (_%__kont435757435758%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont435757435758%_))
                                          (_%__kont435757435758%_))))
                                  (_%__kont435757435758%_))))
                          (_%__kont435757435758%_))))
                  (let ((_%$%id429276429612%_ (reverse _%$%id429274429577%_))
                        (_%$%expr429275429611%_
                         (reverse _%$%expr429273429576%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl429265429563%_))
                        (let ((_%$%e429286429614%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl429265429563%_))))
                          (let ((_%$%tl429288429619%_
                                 (##cdr _%$%e429286429614%_))
                                (_%$%hd429287429617%_
                                 (##car _%$%e429286429614%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl429288429619%_))
                                (_%__kont435747435748%_
                                 _%$%hd429287429617%_
                                 _%$%expr429275429611%_
                                 _%$%id429276429612%_)
                                (_%__kont435757435758%_))))
                        (_%__kont435757435758%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop429269429571%_
                                               _%$%target429266429566%_
                                               '()
                                               '())))))
                                       (_%__match435854435855%_
                                        (lambda (_%$%e429222429662%_
                                                 _%$%hd429223429665%_
                                                 _%$%tl429224429667%_
                                                 _%$%e429225429670%_
                                                 _%$%hd429226429673%_
                                                 _%$%tl429227429675%_
                                                 _%__splice435745435746%_
                                                 _%$%target429228429678%_
                                                 _%$%tl429230429680%_)
                                          (letrec ((_%$%loop429231429683%_
                                                    (lambda (_%$%hd429229429686%_
                                                             _%$%xid429235429688%_
                                                             _%$%id429236429689%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd429229429686%_))
                                                          (let ((_%$%e429232429691%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd429229429686%_))))
                    (let ((_%$%lp-tl429234429696%_ (##cdr _%$%e429232429691%_))
                          (_%$%lp-hd429233429694%_
                           (##car _%$%e429232429691%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd429233429694%_))
                          (let ((_%$%e429239429699%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd429233429694%_))))
                            (let ((_%$%tl429241429704%_
                                   (##cdr _%$%e429239429699%_))
                                  (_%$%hd429240429702%_
                                   (##car _%$%e429239429699%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd429240429702%_))
                                  (let ((_%$%e429242429707%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd429240429702%_))))
                                    (let ((_%$%tl429244429712%_
                                           (##cdr _%$%e429242429707%_))
                                          (_%$%hd429243429710%_
                                           (##car _%$%e429242429707%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl429244429712%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl429241429704%_))
                                              (let ((_%$%e429245429715%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl429241429704%_))))
                                                (let ((_%$%tl429247429720%_
                                                       (##cdr _%$%e429245429715%_))
                                                      (_%$%hd429246429718%_
                                                       (##car _%$%e429245429715%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd429246429718%_))
                                                      (let ((_%$%e429248429723%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd429246429718%_))))
                                                        (let ((_%$%tl429250429728%_
                                                               (##cdr _%$%e429248429723%_))
                                                              (_%$%hd429249429726%_
                                                               (##car _%$%e429248429723%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#identifier?
                         _%$%hd429249429726%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-eq?
                             '%#ref
                             _%$%hd429249429726%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl429250429728%_))
                              (let ((_%$%e429251429731%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl429250429728%_))))
                                (let ((_%$%tl429253429736%_
                                       (##cdr _%$%e429251429731%_))
                                      (_%$%hd429252429734%_
                                       (##car _%$%e429251429731%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl429253429736%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl429247429720%_))
                                          (let ((__tmp437642
                                                 (cons _%$%hd429252429734%_
                                                       _%$%xid429235429688%_))
                                                (__tmp437641
                                                 (cons _%$%hd429243429710%_
                                                       _%$%id429236429689%_)))
                                            (declare (not safe))
                                            (_%$%loop429231429683%_
                                             _%$%lp-tl429234429696%_
                                             __tmp437642
                                             __tmp437641))
                                          (_%__match435878435879%_
                                           _%$%e429222429662%_
                                           _%$%hd429223429665%_
                                           _%$%tl429224429667%_
                                           _%$%e429225429670%_
                                           _%$%hd429226429673%_
                                           _%$%tl429227429675%_
                                           _%__splice435745435746%_
                                           _%$%target429228429678%_
                                           _%$%tl429230429680%_))
                                      (_%__match435878435879%_
                                       _%$%e429222429662%_
                                       _%$%hd429223429665%_
                                       _%$%tl429224429667%_
                                       _%$%e429225429670%_
                                       _%$%hd429226429673%_
                                       _%$%tl429227429675%_
                                       _%__splice435745435746%_
                                       _%$%target429228429678%_
                                       _%$%tl429230429680%_))))
                              (_%__match435878435879%_
                               _%$%e429222429662%_
                               _%$%hd429223429665%_
                               _%$%tl429224429667%_
                               _%$%e429225429670%_
                               _%$%hd429226429673%_
                               _%$%tl429227429675%_
                               _%__splice435745435746%_
                               _%$%target429228429678%_
                               _%$%tl429230429680%_))
                          (_%__match435878435879%_
                           _%$%e429222429662%_
                           _%$%hd429223429665%_
                           _%$%tl429224429667%_
                           _%$%e429225429670%_
                           _%$%hd429226429673%_
                           _%$%tl429227429675%_
                           _%__splice435745435746%_
                           _%$%target429228429678%_
                           _%$%tl429230429680%_))
                      (_%__match435878435879%_
                       _%$%e429222429662%_
                       _%$%hd429223429665%_
                       _%$%tl429224429667%_
                       _%$%e429225429670%_
                       _%$%hd429226429673%_
                       _%$%tl429227429675%_
                       _%__splice435745435746%_
                       _%$%target429228429678%_
                       _%$%tl429230429680%_))))
              (_%__match435878435879%_
               _%$%e429222429662%_
               _%$%hd429223429665%_
               _%$%tl429224429667%_
               _%$%e429225429670%_
               _%$%hd429226429673%_
               _%$%tl429227429675%_
               _%__splice435745435746%_
               _%$%target429228429678%_
               _%$%tl429230429680%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__match435878435879%_
                                               _%$%e429222429662%_
                                               _%$%hd429223429665%_
                                               _%$%tl429224429667%_
                                               _%$%e429225429670%_
                                               _%$%hd429226429673%_
                                               _%$%tl429227429675%_
                                               _%__splice435745435746%_
                                               _%$%target429228429678%_
                                               _%$%tl429230429680%_))
                                          (_%__match435878435879%_
                                           _%$%e429222429662%_
                                           _%$%hd429223429665%_
                                           _%$%tl429224429667%_
                                           _%$%e429225429670%_
                                           _%$%hd429226429673%_
                                           _%$%tl429227429675%_
                                           _%__splice435745435746%_
                                           _%$%target429228429678%_
                                           _%$%tl429230429680%_))))
                                  (_%__match435878435879%_
                                   _%$%e429222429662%_
                                   _%$%hd429223429665%_
                                   _%$%tl429224429667%_
                                   _%$%e429225429670%_
                                   _%$%hd429226429673%_
                                   _%$%tl429227429675%_
                                   _%__splice435745435746%_
                                   _%$%target429228429678%_
                                   _%$%tl429230429680%_))))
                          (_%__match435878435879%_
                           _%$%e429222429662%_
                           _%$%hd429223429665%_
                           _%$%tl429224429667%_
                           _%$%e429225429670%_
                           _%$%hd429226429673%_
                           _%$%tl429227429675%_
                           _%__splice435745435746%_
                           _%$%target429228429678%_
                           _%$%tl429230429680%_))))
                  (let ((_%$%id429238429740%_ (reverse _%$%id429236429689%_))
                        (_%$%xid429237429739%_
                         (reverse _%$%xid429235429688%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl429227429675%_))
                        (let ((_%$%e429254429742%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl429227429675%_))))
                          (let ((_%$%tl429256429747%_
                                 (##cdr _%$%e429254429742%_))
                                (_%$%hd429255429745%_
                                 (##car _%$%e429254429742%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl429256429747%_))
                                (_%__kont435743435744%_
                                 _%$%hd429255429745%_
                                 _%$%xid429237429739%_
                                 _%$%id429238429740%_)
                                (_%__match435878435879%_
                                 _%$%e429222429662%_
                                 _%$%hd429223429665%_
                                 _%$%tl429224429667%_
                                 _%$%e429225429670%_
                                 _%$%hd429226429673%_
                                 _%$%tl429227429675%_
                                 _%__splice435745435746%_
                                 _%$%target429228429678%_
                                 _%$%tl429230429680%_))))
                        (_%__match435878435879%_
                         _%$%e429222429662%_
                         _%$%hd429223429665%_
                         _%$%tl429224429667%_
                         _%$%e429225429670%_
                         _%$%hd429226429673%_
                         _%$%tl429227429675%_
                         _%__splice435745435746%_
                         _%$%target429228429678%_
                         _%$%tl429230429680%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop429231429683%_
                                               _%$%target429228429678%_
                                               '()
                                               '())))))
                                       (_%__match435838435839%_
                                        (lambda (_%$%e429222429662%_
                                                 _%$%hd429223429665%_
                                                 _%$%tl429224429667%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#let-values
                                                 _%$%hd429223429665%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl429224429667%_))
                                                  (let ((_%$%e429225429670%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl429224429667%_))))
                                                    (let ((_%$%tl429227429675%_
                                                           (##cdr _%$%e429225429670%_))
                                                          (_%$%hd429226429673%_
                                                           (##car _%$%e429225429670%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair/null?
                                                             _%$%hd429226429673%_))
                                                          (let ((_%__splice435745435746%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ()
                           (##fast-call
                            gx#syntax-split-splice->vector
                            _%$%hd429226429673%_
                            '0))))
                    (let ((_%$%tl429230429680%_
                           (##vector-ref _%__splice435745435746%_ '1))
                          (_%$%target429228429678%_
                           (##vector-ref _%__splice435745435746%_ '0)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl429230429680%_))
                          (_%__match435854435855%_
                           _%$%e429222429662%_
                           _%$%hd429223429665%_
                           _%$%tl429224429667%_
                           _%$%e429225429670%_
                           _%$%hd429226429673%_
                           _%$%tl429227429675%_
                           _%__splice435745435746%_
                           _%$%target429228429678%_
                           _%$%tl429230429680%_)
                          (_%__kont435757435758%_))))
                  (_%__kont435757435758%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont435757435758%_))
                                              (_%__match435886435887%_
                                               _%$%e429222429662%_
                                               _%$%hd429223429665%_
                                               _%$%tl429224429667%_))))
                                       (_%__match435808435809%_
                                        (lambda (_%$%e429207429788%_
                                                 _%$%hd429208429791%_
                                                 _%$%tl429209429793%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd429208429791%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl429209429793%_))
                                                  (let ((_%$%e429210429796%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl429209429793%_))))
                                                    (let ((_%$%tl429212429801%_
                                                           (##cdr _%$%e429210429796%_))
                                                          (_%$%hd429211429799%_
                                                           (##car _%$%e429210429796%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl429212429801%_))
                                                          (let ((_%$%e429213429804%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl429212429801%_))))
                    (let ((_%$%tl429215429809%_ (##cdr _%$%e429213429804%_))
                          (_%$%hd429214429807%_ (##car _%$%e429213429804%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl429215429809%_))
                          (let ((_%$%e429216429812%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl429215429809%_))))
                            (let ((_%$%tl429218429817%_
                                   (##cdr _%$%e429216429812%_))
                                  (_%$%hd429217429815%_
                                   (##car _%$%e429216429812%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl429218429817%_))
                                  (_%__kont435741435742%_
                                   _%$%hd429217429815%_
                                   _%$%hd429214429807%_
                                   _%$%hd429211429799%_)
                                  (_%__kont435757435758%_))))
                          (_%__kont435757435758%_))))
                  (_%__kont435757435758%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont435757435758%_))
                                              (_%__match435838435839%_
                                               _%$%e429207429788%_
                                               _%$%hd429208429791%_
                                               _%$%tl429209429793%_))))
                                       (_%__match435800435801%_
                                        (lambda (_%$%e429177429850%_
                                                 _%$%hd429178429853%_
                                                 _%$%tl429179429855%_
                                                 _%$%e429180429858%_
                                                 _%$%hd429181429861%_
                                                 _%$%tl429182429863%_
                                                 _%$%e429183429866%_
                                                 _%$%hd429184429869%_
                                                 _%$%tl429185429871%_
                                                 _%$%e429186429874%_
                                                 _%$%hd429187429877%_
                                                 _%$%tl429188429879%_
                                                 _%__splice435739435740%_
                                                 _%$%target429189429882%_
                                                 _%$%tl429191429884%_)
                                          (letrec ((_%$%loop429192429887%_
                                                    (lambda (_%$%hd429190429890%_
                                                             _%$%id429196429892%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd429190429890%_))
                                                          (let ((_%$%e429193429894%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd429190429890%_))))
                    (let ((_%$%lp-tl429195429899%_ (##cdr _%$%e429193429894%_))
                          (_%$%lp-hd429194429897%_
                           (##car _%$%e429193429894%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%lp-hd429194429897%_))
                          (let ((_%$%e429198429902%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%lp-hd429194429897%_))))
                            (let ((_%$%tl429200429907%_
                                   (##cdr _%$%e429198429902%_))
                                  (_%$%hd429199429905%_
                                   (##car _%$%e429198429902%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd429199429905%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd429199429905%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl429200429907%_))
                                          (let ((_%$%e429201429910%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl429200429907%_))))
                                            (let ((_%$%tl429203429915%_
                                                   (##cdr _%$%e429201429910%_))
                                                  (_%$%hd429202429913%_
                                                   (##car _%$%e429201429910%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl429203429915%_))
                                                  (let ((__tmp437643
                                                         (cons _%$%hd429202429913%_
                                                               _%$%id429196429892%_)))
                                                    (declare (not safe))
                                                    (_%$%loop429192429887%_
                                                     _%$%lp-tl429195429899%_
                                                     __tmp437643))
                                                  (_%__kont435757435758%_))))
                                          (_%__kont435757435758%_))
                                      (_%__kont435757435758%_))
                                  (_%__kont435757435758%_))))
                          (_%__kont435757435758%_))))
                  (let ((_%$%id429197429918%_ (reverse _%$%id429196429892%_)))
                    (_%__kont435737435738%_
                     _%$%id429197429918%_
                     _%$%hd429187429877%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (let ()
                                              (declare (not safe))
                                              (_%$%loop429192429887%_
                                               _%$%target429189429882%_
                                               '()))))))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx435735435736%_))
                                      (let ((_%$%e429177429850%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx435735435736%_))))
                                        (let ((_%$%tl429179429855%_
                                               (##cdr _%$%e429177429850%_))
                                              (_%$%hd429178429853%_
                                               (##car _%$%e429177429850%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd429178429853%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd429178429853%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl429179429855%_))
                                                      (let ((_%$%e429180429858%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl429179429855%_))))
                                                        (let ((_%$%tl429182429863%_
                                                               (##cdr _%$%e429180429858%_))
                                                              (_%$%hd429181429861%_
                                                               (##car _%$%e429180429858%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd429181429861%_))
                      (let ((_%$%e429183429866%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd429181429861%_))))
                        (let ((_%$%tl429185429871%_
                               (##cdr _%$%e429183429866%_))
                              (_%$%hd429184429869%_
                               (##car _%$%e429183429866%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd429184429869%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd429184429869%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl429185429871%_))
                                      (let ((_%$%e429186429874%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl429185429871%_))))
                                        (let ((_%$%tl429188429879%_
                                               (##cdr _%$%e429186429874%_))
                                              (_%$%hd429187429877%_
                                               (##car _%$%e429186429874%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl429188429879%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%tl429182429863%_))
                                                  (let ((_%__splice435739435740%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl429182429863%_
                                                            '0))))
                                                    (let ((_%$%tl429191429884%_
                                                           (##vector-ref
                                                            _%__splice435739435740%_
                                                            '1))
                                                          (_%$%target429189429882%_
                                                           (##vector-ref
                                                            _%__splice435739435740%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl429191429884%_))
                                                          (_%__match435800435801%_
                                                           _%$%e429177429850%_
                                                           _%$%hd429178429853%_
                                                           _%$%tl429179429855%_
                                                           _%$%e429180429858%_
                                                           _%$%hd429181429861%_
                                                           _%$%tl429182429863%_
                                                           _%$%e429183429866%_
                                                           _%$%hd429184429869%_
                                                           _%$%tl429185429871%_
                                                           _%$%e429186429874%_
                                                           _%$%hd429187429877%_
                                                           _%$%tl429188429879%_
                                                           _%__splice435739435740%_
                                                           _%$%target429189429882%_
                                                           _%$%tl429191429884%_)
                                                          (_%__kont435757435758%_))))
                                                  (_%__kont435757435758%_))
                                              (_%__kont435757435758%_))))
                                      (_%__kont435757435758%_))
                                  (_%__kont435757435758%_))
                              (_%__kont435757435758%_))))
                      (_%__kont435757435758%_))))
              (_%__kont435757435758%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match435808435809%_
                                                   _%$%e429177429850%_
                                                   _%$%hd429178429853%_
                                                   _%$%tl429179429855%_))
                                              (_%__kont435757435758%_))))
                                      (_%__kont435757435758%_))))))))
                     (declare (not safe))
                     (_%do-assert427002%_ __tmp437644 __tmp437627))))
                (_%optimize-f__0__434436434437%_
                 (lambda (_%expr430058%_)
                   (let ((_%test430060%_ '#f))
                     (declare (not safe))
                     (_%optimize-f__434434434435%_
                      _%expr430058%_
                      _%test430060%_))))
                (_%optimize-f427015%_
                 (lambda (_g437645_ #!optional (_g437646_ '#!missing-argument))
                   (cond ((##eq? _g437646_ '#!missing-argument)
                          ((lambda (_%expr430058%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__0__434436434437%_
                                _%expr430058%_)))
                           _g437645_))
                         (else
                          ((lambda (_%expr430062%_ _%test430063%_)
                             (let ()
                               (declare (not safe))
                               (_%optimize-f__434434434435%_
                                _%expr430062%_
                                _%test430063%_)))
                           _g437645_
                           _g437646_)))))
                (_%assert-e427016%_
                 (lambda (_%expr428101%_)
                   (let* ((_%sexpr428103%_
                           (gxc#apply-generate-runtime-repr _%expr428101%_))
                          (_%$e428105%_
                           (assoc _%sexpr428103%_ _%env-assert426996%_)))
                     (if _%$e428105%_
                         (##cdr _%$e428105%_)
                         (let _%assert428109%_ ((_%expr428111%_
                                                 _%expr428101%_))
                           (let* ((_%__stx436041436042%_ _%expr428111%_)
                                  (_%$%g428119428298%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx436041436042%_)))))
                             (let ((_%__kont436043436044%_
                                    (lambda (_%$%g428121429131%_
                                             _%$%g428122429132%_)
                                      (let ((_%$e429154%_
                                             (let ()
                                               (declare (not safe))
                                               (_%predicate-type427003%_
                                                _%$%g428122429132%_))))
                                        (if _%$e429154%_
                                            (let ((_%t429157%_ _%$e429154%_))
                                              (declare (not safe))
                                              (_%assert-type427017%_
                                               _%$%g428121429131%_
                                               _%t429157%_))
                                            '#!void))))
                                   (_%__kont436045436046%_
                                    (lambda (_%$%g428144428823%_
                                             _%$%g428145428824%_
                                             _%$%g428146428825%_)
                                      (let ((_%$e428850%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g428146428825%_))))
                                        (if (or (eq? '##fx= _%$e428850%_)
                                                (eq? 'fx= _%$e428850%_))
                                            (let* ((_%__stx435947435948%_
                                                    _%$%g428145428824%_)
                                                   (_%$%g428857428886%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx435947435948%_)))))
                                              (let ((_%__kont435949435950%_
                                                     (lambda (_%$%g428859428954%_
                                                              _%$%g428860428955%_)
                                                       (let ((_%$e428980%_
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (_%countf-symbol427005%_ _%$%g428860428955%_))))
                 (if _%$e428980%_
                     (let* ((_%sym428983%_ _%$e428980%_)
                            (__tmp437647
                             (let ()
                               (##fast-call gx#stx-e _%$%g428144428823%_))))
                       (declare (not safe))
                       (_%assert-count427018%_
                        _%$%g428859428954%_
                        _%sym428983%_
                        __tmp437647))
                     '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont435951435952%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx435947435948%_))
                                                    (let ((_%$%e428861428898%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx435947435948%_))))
                                                      (let ((_%$%tl428863428903%_
                                                             (##cdr _%$%e428861428898%_))
                                                            (_%$%hd428862428901%_
                                                             (##car _%$%e428861428898%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd428862428901%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd428862428901%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl428863428903%_))
                            (let ((_%$%e428864428906%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl428863428903%_))))
                              (let ((_%$%tl428866428911%_
                                     (##cdr _%$%e428864428906%_))
                                    (_%$%hd428865428909%_
                                     (##car _%$%e428864428906%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd428865428909%_))
                                    (let ((_%$%e428867428914%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd428865428909%_))))
                                      (let ((_%$%tl428869428919%_
                                             (##cdr _%$%e428867428914%_))
                                            (_%$%hd428868428917%_
                                             (##car _%$%e428867428914%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd428868428917%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd428868428917%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl428869428919%_))
                                                    (let ((_%$%e428870428922%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl428869428919%_))))
                                                      (let ((_%$%tl428872428927%_
                                                             (##cdr _%$%e428870428922%_))
                                                            (_%$%hd428871428925%_
                                                             (##car _%$%e428870428922%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl428872428927%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl428866428911%_))
                        (let ((_%$%e428873428930%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl428866428911%_))))
                          (let ((_%$%tl428875428935%_
                                 (##cdr _%$%e428873428930%_))
                                (_%$%hd428874428933%_
                                 (##car _%$%e428873428930%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd428874428933%_))
                                (let ((_%$%e428876428938%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd428874428933%_))))
                                  (let ((_%$%tl428878428943%_
                                         (##cdr _%$%e428876428938%_))
                                        (_%$%hd428877428941%_
                                         (##car _%$%e428876428938%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd428877428941%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd428877428941%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl428878428943%_))
                                                (let ((_%$%e428879428946%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl428878428943%_))))
                                                  (let ((_%$%tl428881428951%_
                                                         (##cdr _%$%e428879428946%_))
                                                        (_%$%hd428880428949%_
                                                         (##car _%$%e428879428946%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl428881428951%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl428875428935%_))
                                                            (_%__kont435949435950%_
                                                             _%$%hd428880428949%_
                                                             _%$%hd428871428925%_)
                                                            (_%__kont435951435952%_))
                                                        (_%__kont435951435952%_))))
                                                (_%__kont435951435952%_))
                                            (_%__kont435951435952%_))
                                        (_%__kont435951435952%_))))
                                (_%__kont435951435952%_))))
                        (_%__kont435951435952%_))
                    (_%__kont435951435952%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont435951435952%_))
                                                (_%__kont435951435952%_))
                                            (_%__kont435951435952%_))))
                                    (_%__kont435951435952%_))))
                            (_%__kont435951435952%_))
                        (_%__kont435951435952%_))
                    (_%__kont435951435952%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont435951435952%_))))
                                            (if (or (eq? '##eq? _%$e428850%_)
                                                    (eq? 'eq? _%$e428850%_)
                                                    (eq? '##eqv? _%$e428850%_)
                                                    (eq? 'eqv? _%$e428850%_)
                                                    (eq? '##equal?
                                                         _%$e428850%_)
                                                    (eq? 'equal? _%$e428850%_)
                                                    (eq? 'gx#free-identifier=?
                                                         _%$e428850%_)
                                                    (eq? 'gx#stx-eq?
                                                         _%$e428850%_))
                                                (let* ((_%__stx436015436016%_
                                                        _%$%g428145428824%_)
                                                       (_%$%g429013429026%_
                                                        (lambda ()
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#raise-syntax-error
                                                             '#f
                                                             '"Bad syntax; invalid match target"
                                                             _%__stx436015436016%_)))))
                                                  (let ((_%__kont436017436018%_
                                                         (lambda (_%$%g429015429054%_)
                                                           (let ((__tmp437649
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (_%eqf-symbol427006%_ _%$e428850%_)))
                         (__tmp437648
                          (let () (##fast-call gx#stx-e _%$%g428144428823%_))))
                     (declare (not safe))
                     (_%assert-eqf427019%_
                      _%$%g429015429054%_
                      __tmp437649
                      __tmp437648))))
                (_%__kont436019436020%_ (lambda () '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%__stx436015436016%_))
                                                        (let ((_%$%e429016429038%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%__stx436015436016%_))))
                  (let ((_%$%tl429018429043%_ (##cdr _%$%e429016429038%_))
                        (_%$%hd429017429041%_ (##car _%$%e429016429038%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd429017429041%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd429017429041%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl429018429043%_))
                                (let ((_%$%e429019429046%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl429018429043%_))))
                                  (let ((_%$%tl429021429051%_
                                         (##cdr _%$%e429019429046%_))
                                        (_%$%hd429020429049%_
                                         (##car _%$%e429019429046%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl429021429051%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont436017436018%_
                                           _%$%hd429020429049%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont436019436020%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont436019436020%_)))
                            (let ()
                              (declare (not safe))
                              (_%__kont436019436020%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont436019436020%_)))))
                (let () (declare (not safe)) (_%__kont436019436020%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void)))))
                                   (_%__kont436047436048%_
                                    (lambda (_%$%g428171428727%_
                                             _%$%g428172428728%_
                                             _%$%g428173428729%_)
                                      (let ((__tmp437650
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g428173428729%_ '()))
                 (cons _%$%g428171428727%_
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote))
                                   (cons _%$%g428172428728%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert428109%_ __tmp437650))))
                                   (_%__kont436049436050%_
                                    (lambda (_%$%g428198428619%_
                                             _%$%g428199428620%_
                                             _%$%g428200428621%_)
                                      (let ((_%$e428650%_
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%$%g428200428621%_))))
                                        (if (or (eq? 'gx#free-identifier=?
                                                     _%$e428650%_)
                                                (eq? 'gx#stx-eq? _%$e428650%_))
                                            (let ((__tmp437651
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%eqf-symbol427006%_
                                                      _%$e428650%_))))
                                              (declare (not safe))
                                              (_%assert-eqf427019%_
                                               _%$%g428199428620%_
                                               __tmp437651
                                               _%$%g428198428619%_))
                                            '#!void))))
                                   (_%__kont436051436052%_
                                    (lambda (_%$%g428231428503%_
                                             _%$%g428232428504%_
                                             _%$%g428233428505%_)
                                      (let ((__tmp437652
                                             (cons (let ()
                                                     (##fast-call
                                                      gx#datum->syntax__0
                                                      '#f
                                                      '%#call))
                                                   (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#datum->syntax__0 '#f '%#ref))
                       (cons _%$%g428233428505%_ '()))
                 (cons (cons (let ()
                               (##fast-call gx#datum->syntax__0 '#f '%#ref))
                             (cons _%$%g428231428503%_ '()))
                       (cons (cons (let ()
                                     (##fast-call
                                      gx#datum->syntax__0
                                      '#f
                                      '%#quote-syntax))
                                   (cons _%$%g428232428504%_ '()))
                             '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (declare (not safe))
                                        (_%assert428109%_ __tmp437652))))
                                   (_%__kont436053436054%_
                                    (lambda (_%$%g428264428382%_
                                             _%$%g428265428383%_
                                             _%$%g428266428384%_)
                                      (let ((__tmp437653
                                             (let ()
                                               (##fast-call
                                                gxc#apply-expression-subst__%
                                                '#f
                                                _%$%g428266428384%_
                                                _%$%g428264428382%_
                                                _%$%g428265428383%_))))
                                        (declare (not safe))
                                        (_%assert428109%_ __tmp437653))))
                                   (_%__kont436055436056%_
                                    (lambda () '#!void)))
                               (let* ((_%__match436440436441%_
                                       (lambda (_%$%e428267428310%_
                                                _%$%hd428268428313%_
                                                _%$%tl428269428315%_
                                                _%$%e428270428318%_
                                                _%$%hd428271428321%_
                                                _%$%tl428272428323%_
                                                _%$%e428273428326%_
                                                _%$%hd428274428329%_
                                                _%$%tl428275428331%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd428274428329%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl428275428331%_))
                                                 (let ((_%$%e428276428334%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl428275428331%_))))
                                                   (let ((_%$%tl428278428339%_
                                                          (##cdr _%$%e428276428334%_))
                                                         (_%$%hd428277428337%_
                                                          (##car _%$%e428276428334%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd428277428337%_))
                                                         (let ((_%$%e428279428342%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd428277428337%_))))
                   (let ((_%$%tl428281428347%_ (##cdr _%$%e428279428342%_))
                         (_%$%hd428280428345%_ (##car _%$%e428279428342%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl428281428347%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl428278428339%_))
                             (let ((_%$%e428282428350%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl428278428339%_))))
                               (let ((_%$%tl428284428355%_
                                      (##cdr _%$%e428282428350%_))
                                     (_%$%hd428283428353%_
                                      (##car _%$%e428282428350%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl428284428355%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl428272428323%_))
                                         (let ((_%$%e428285428358%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl428272428323%_))))
                                           (let ((_%$%tl428287428363%_
                                                  (##cdr _%$%e428285428358%_))
                                                 (_%$%hd428286428361%_
                                                  (##car _%$%e428285428358%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd428286428361%_))
                                                 (let ((_%$%e428288428366%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd428286428361%_))))
                                                   (let ((_%$%tl428290428371%_
                                                          (##cdr _%$%e428288428366%_))
                                                         (_%$%hd428289428369%_
                                                          (##car _%$%e428288428366%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd428289428369%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd428289428369%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl428290428371%_))
                         (let ((_%$%e428291428374%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl428290428371%_))))
                           (let ((_%$%tl428293428379%_
                                  (##cdr _%$%e428291428374%_))
                                 (_%$%hd428292428377%_
                                  (##car _%$%e428291428374%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl428293428379%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl428287428363%_))
                                     (_%__kont436053436054%_
                                      _%$%hd428292428377%_
                                      _%$%hd428283428353%_
                                      _%$%hd428280428345%_)
                                     (_%__kont436055436056%_))
                                 (_%__kont436055436056%_))))
                         (_%__kont436055436056%_))
                     (_%__kont436055436056%_))
                 (_%__kont436055436056%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont436055436056%_))))
                                         (_%__kont436055436056%_))
                                     (_%__kont436055436056%_))))
                             (_%__kont436055436056%_))
                         (_%__kont436055436056%_))))
                 (_%__kont436055436056%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont436055436056%_))
                                             (_%__kont436055436056%_))))
                                      (_%__match436380436381%_
                                       (lambda (_%$%e428234428423%_
                                                _%$%hd428235428426%_
                                                _%$%tl428236428428%_
                                                _%$%e428237428431%_
                                                _%$%hd428238428434%_
                                                _%$%tl428239428436%_
                                                _%$%e428240428439%_
                                                _%$%hd428241428442%_
                                                _%$%tl428242428444%_
                                                _%$%e428243428447%_
                                                _%$%hd428244428450%_
                                                _%$%tl428245428452%_
                                                _%$%e428246428455%_
                                                _%$%hd428247428458%_
                                                _%$%tl428248428460%_
                                                _%$%e428249428463%_
                                                _%$%hd428250428466%_
                                                _%$%tl428251428468%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#quote-syntax
                                                _%$%hd428250428466%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl428251428468%_))
                                                 (let ((_%$%e428252428471%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl428251428468%_))))
                                                   (let ((_%$%tl428254428476%_
                                                          (##cdr _%$%e428252428471%_))
                                                         (_%$%hd428253428474%_
                                                          (##car _%$%e428252428471%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl428254428476%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl428248428460%_))
                                                             (let ((_%$%e428255428479%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl428248428460%_))))
                       (let ((_%$%tl428257428484%_ (##cdr _%$%e428255428479%_))
                             (_%$%hd428256428482%_
                              (##car _%$%e428255428479%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd428256428482%_))
                             (let ((_%$%e428258428487%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd428256428482%_))))
                               (let ((_%$%tl428260428492%_
                                      (##cdr _%$%e428258428487%_))
                                     (_%$%hd428259428490%_
                                      (##car _%$%e428258428487%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd428259428490%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd428259428490%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl428260428492%_))
                                             (let ((_%$%e428261428495%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl428260428492%_))))
                                               (let ((_%$%tl428263428500%_
                                                      (##cdr _%$%e428261428495%_))
                                                     (_%$%hd428262428498%_
                                                      (##car _%$%e428261428495%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl428263428500%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl428257428484%_))
                                                         (_%__kont436051436052%_
                                                          _%$%hd428262428498%_
                                                          _%$%hd428253428474%_
                                                          _%$%hd428244428450%_)
                                                         (_%__kont436055436056%_))
                                                     (_%__kont436055436056%_))))
                                             (_%__kont436055436056%_))
                                         (_%__kont436055436056%_))
                                     (_%__kont436055436056%_))))
                             (_%__kont436055436056%_))))
                     (_%__kont436055436056%_))
                 (_%__kont436055436056%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont436055436056%_))
                                             (_%__kont436055436056%_))))
                                      (_%__match436296436297%_
                                       (lambda (_%$%e428201428539%_
                                                _%$%hd428202428542%_
                                                _%$%tl428203428544%_
                                                _%$%e428204428547%_
                                                _%$%hd428205428550%_
                                                _%$%tl428206428552%_
                                                _%$%e428207428555%_
                                                _%$%hd428208428558%_
                                                _%$%tl428209428560%_
                                                _%$%e428210428563%_
                                                _%$%hd428211428566%_
                                                _%$%tl428212428568%_
                                                _%$%e428213428571%_
                                                _%$%hd428214428574%_
                                                _%$%tl428215428576%_
                                                _%$%e428216428579%_
                                                _%$%hd428217428582%_
                                                _%$%tl428218428584%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#ref
                                                _%$%hd428217428582%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl428218428584%_))
                                                 (let ((_%$%e428219428587%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl428218428584%_))))
                                                   (let ((_%$%tl428221428592%_
                                                          (##cdr _%$%e428219428587%_))
                                                         (_%$%hd428220428590%_
                                                          (##car _%$%e428219428587%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl428221428592%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl428215428576%_))
                                                             (let ((_%$%e428222428595%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl428215428576%_))))
                       (let ((_%$%tl428224428600%_ (##cdr _%$%e428222428595%_))
                             (_%$%hd428223428598%_
                              (##car _%$%e428222428595%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd428223428598%_))
                             (let ((_%$%e428225428603%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd428223428598%_))))
                               (let ((_%$%tl428227428608%_
                                      (##cdr _%$%e428225428603%_))
                                     (_%$%hd428226428606%_
                                      (##car _%$%e428225428603%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd428226428606%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#quote-syntax
                                            _%$%hd428226428606%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl428227428608%_))
                                             (let ((_%$%e428228428611%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl428227428608%_))))
                                               (let ((_%$%tl428230428616%_
                                                      (##cdr _%$%e428228428611%_))
                                                     (_%$%hd428229428614%_
                                                      (##car _%$%e428228428611%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl428230428616%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl428224428600%_))
                                                         (_%__kont436049436050%_
                                                          _%$%hd428229428614%_
                                                          _%$%hd428220428590%_
                                                          _%$%hd428211428566%_)
                                                         (_%__kont436055436056%_))
                                                     (_%__kont436055436056%_))))
                                             (_%__kont436055436056%_))
                                         (_%__kont436055436056%_))
                                     (_%__kont436055436056%_))))
                             (_%__kont436055436056%_))))
                     (_%__kont436055436056%_))
                 (_%__kont436055436056%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont436055436056%_))
                                             (_%__match436380436381%_
                                              _%$%e428201428539%_
                                              _%$%hd428202428542%_
                                              _%$%tl428203428544%_
                                              _%$%e428204428547%_
                                              _%$%hd428205428550%_
                                              _%$%tl428206428552%_
                                              _%$%e428207428555%_
                                              _%$%hd428208428558%_
                                              _%$%tl428209428560%_
                                              _%$%e428210428563%_
                                              _%$%hd428211428566%_
                                              _%$%tl428212428568%_
                                              _%$%e428213428571%_
                                              _%$%hd428214428574%_
                                              _%$%tl428215428576%_
                                              _%$%e428216428579%_
                                              _%$%hd428217428582%_
                                              _%$%tl428218428584%_))))
                                      (_%__match436222436223%_
                                       (lambda (_%$%e428174428663%_
                                                _%$%hd428175428666%_
                                                _%$%tl428176428668%_
                                                _%$%e428177428671%_
                                                _%$%hd428178428674%_
                                                _%$%tl428179428676%_
                                                _%$%e428180428679%_
                                                _%$%hd428181428682%_
                                                _%$%tl428182428684%_
                                                _%$%e428183428687%_
                                                _%$%hd428184428690%_
                                                _%$%tl428185428692%_
                                                _%$%e428186428695%_
                                                _%$%hd428187428698%_
                                                _%$%tl428188428700%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd428187428698%_))
                                             (let ((_%$%e428189428703%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd428187428698%_))))
                                               (let ((_%$%tl428191428708%_
                                                      (##cdr _%$%e428189428703%_))
                                                     (_%$%hd428190428706%_
                                                      (##car _%$%e428189428703%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd428190428706%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#quote
                                                            _%$%hd428190428706%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl428191428708%_))
                                                             (let ((_%$%e428192428711%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl428191428708%_))))
                       (let ((_%$%tl428194428716%_ (##cdr _%$%e428192428711%_))
                             (_%$%hd428193428714%_
                              (##car _%$%e428192428711%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl428194428716%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl428188428700%_))
                                 (let ((_%$%e428195428719%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl428188428700%_))))
                                   (let ((_%$%tl428197428724%_
                                          (##cdr _%$%e428195428719%_))
                                         (_%$%hd428196428722%_
                                          (##car _%$%e428195428719%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl428197428724%_))
                                         (_%__kont436047436048%_
                                          _%$%hd428196428722%_
                                          _%$%hd428193428714%_
                                          _%$%hd428184428690%_)
                                         (_%__kont436055436056%_))))
                                 (_%__kont436055436056%_))
                             (_%__kont436055436056%_))))
                     (_%__kont436055436056%_))
                 (_%__match436296436297%_
                  _%$%e428174428663%_
                  _%$%hd428175428666%_
                  _%$%tl428176428668%_
                  _%$%e428177428671%_
                  _%$%hd428178428674%_
                  _%$%tl428179428676%_
                  _%$%e428180428679%_
                  _%$%hd428181428682%_
                  _%$%tl428182428684%_
                  _%$%e428183428687%_
                  _%$%hd428184428690%_
                  _%$%tl428185428692%_
                  _%$%e428186428695%_
                  _%$%hd428187428698%_
                  _%$%tl428188428700%_
                  _%$%e428189428703%_
                  _%$%hd428190428706%_
                  _%$%tl428191428708%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont436055436056%_))))
                                             (_%__kont436055436056%_))))
                                      (_%__match436156436157%_
                                       (lambda (_%$%e428147428759%_
                                                _%$%hd428148428762%_
                                                _%$%tl428149428764%_
                                                _%$%e428150428767%_
                                                _%$%hd428151428770%_
                                                _%$%tl428152428772%_
                                                _%$%e428153428775%_
                                                _%$%hd428154428778%_
                                                _%$%tl428155428780%_
                                                _%$%e428156428783%_
                                                _%$%hd428157428786%_
                                                _%$%tl428158428788%_
                                                _%$%e428159428791%_
                                                _%$%hd428160428794%_
                                                _%$%tl428161428796%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl428161428796%_))
                                             (let ((_%$%e428162428799%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl428161428796%_))))
                                               (let ((_%$%tl428164428804%_
                                                      (##cdr _%$%e428162428799%_))
                                                     (_%$%hd428163428802%_
                                                      (##car _%$%e428162428799%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd428163428802%_))
                                                     (let ((_%$%e428165428807%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd428163428802%_))))
                                                       (let ((_%$%tl428167428812%_
                                                              (##cdr _%$%e428165428807%_))
                                                             (_%$%hd428166428810%_
                                                              (##car _%$%e428165428807%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd428166428810%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#quote
                            _%$%hd428166428810%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl428167428812%_))
                             (let ((_%$%e428168428815%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl428167428812%_))))
                               (let ((_%$%tl428170428820%_
                                      (##cdr _%$%e428168428815%_))
                                     (_%$%hd428169428818%_
                                      (##car _%$%e428168428815%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl428170428820%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl428164428804%_))
                                         (_%__kont436045436046%_
                                          _%$%hd428169428818%_
                                          _%$%hd428160428794%_
                                          _%$%hd428157428786%_)
                                         (_%__match436222436223%_
                                          _%$%e428147428759%_
                                          _%$%hd428148428762%_
                                          _%$%tl428149428764%_
                                          _%$%e428150428767%_
                                          _%$%hd428151428770%_
                                          _%$%tl428152428772%_
                                          _%$%e428153428775%_
                                          _%$%hd428154428778%_
                                          _%$%tl428155428780%_
                                          _%$%e428156428783%_
                                          _%$%hd428157428786%_
                                          _%$%tl428158428788%_
                                          _%$%e428159428791%_
                                          _%$%hd428160428794%_
                                          _%$%tl428161428796%_))
                                     (_%__match436222436223%_
                                      _%$%e428147428759%_
                                      _%$%hd428148428762%_
                                      _%$%tl428149428764%_
                                      _%$%e428150428767%_
                                      _%$%hd428151428770%_
                                      _%$%tl428152428772%_
                                      _%$%e428153428775%_
                                      _%$%hd428154428778%_
                                      _%$%tl428155428780%_
                                      _%$%e428156428783%_
                                      _%$%hd428157428786%_
                                      _%$%tl428158428788%_
                                      _%$%e428159428791%_
                                      _%$%hd428160428794%_
                                      _%$%tl428161428796%_))))
                             (_%__match436222436223%_
                              _%$%e428147428759%_
                              _%$%hd428148428762%_
                              _%$%tl428149428764%_
                              _%$%e428150428767%_
                              _%$%hd428151428770%_
                              _%$%tl428152428772%_
                              _%$%e428153428775%_
                              _%$%hd428154428778%_
                              _%$%tl428155428780%_
                              _%$%e428156428783%_
                              _%$%hd428157428786%_
                              _%$%tl428158428788%_
                              _%$%e428159428791%_
                              _%$%hd428160428794%_
                              _%$%tl428161428796%_))
                         (_%__match436222436223%_
                          _%$%e428147428759%_
                          _%$%hd428148428762%_
                          _%$%tl428149428764%_
                          _%$%e428150428767%_
                          _%$%hd428151428770%_
                          _%$%tl428152428772%_
                          _%$%e428153428775%_
                          _%$%hd428154428778%_
                          _%$%tl428155428780%_
                          _%$%e428156428783%_
                          _%$%hd428157428786%_
                          _%$%tl428158428788%_
                          _%$%e428159428791%_
                          _%$%hd428160428794%_
                          _%$%tl428161428796%_))
                     (_%__match436222436223%_
                      _%$%e428147428759%_
                      _%$%hd428148428762%_
                      _%$%tl428149428764%_
                      _%$%e428150428767%_
                      _%$%hd428151428770%_
                      _%$%tl428152428772%_
                      _%$%e428153428775%_
                      _%$%hd428154428778%_
                      _%$%tl428155428780%_
                      _%$%e428156428783%_
                      _%$%hd428157428786%_
                      _%$%tl428158428788%_
                      _%$%e428159428791%_
                      _%$%hd428160428794%_
                      _%$%tl428161428796%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__match436222436223%_
                                                      _%$%e428147428759%_
                                                      _%$%hd428148428762%_
                                                      _%$%tl428149428764%_
                                                      _%$%e428150428767%_
                                                      _%$%hd428151428770%_
                                                      _%$%tl428152428772%_
                                                      _%$%e428153428775%_
                                                      _%$%hd428154428778%_
                                                      _%$%tl428155428780%_
                                                      _%$%e428156428783%_
                                                      _%$%hd428157428786%_
                                                      _%$%tl428158428788%_
                                                      _%$%e428159428791%_
                                                      _%$%hd428160428794%_
                                                      _%$%tl428161428796%_))))
                                             (_%__match436222436223%_
                                              _%$%e428147428759%_
                                              _%$%hd428148428762%_
                                              _%$%tl428149428764%_
                                              _%$%e428150428767%_
                                              _%$%hd428151428770%_
                                              _%$%tl428152428772%_
                                              _%$%e428153428775%_
                                              _%$%hd428154428778%_
                                              _%$%tl428155428780%_
                                              _%$%e428156428783%_
                                              _%$%hd428157428786%_
                                              _%$%tl428158428788%_
                                              _%$%e428159428791%_
                                              _%$%hd428160428794%_
                                              _%$%tl428161428796%_)))))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%__stx436041436042%_))
                                     (let ((_%$%e428123429075%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%__stx436041436042%_))))
                                       (let ((_%$%tl428125429080%_
                                              (##cdr _%$%e428123429075%_))
                                             (_%$%hd428124429078%_
                                              (##car _%$%e428123429075%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#identifier?
                                                _%$%hd428124429078%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#call
                                                    _%$%hd428124429078%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl428125429080%_))
                                                     (let ((_%$%e428126429083%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl428125429080%_))))
                                                       (let ((_%$%tl428128429088%_
                                                              (##cdr _%$%e428126429083%_))
                                                             (_%$%hd428127429086%_
                                                              (##car _%$%e428126429083%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd428127429086%_))
                                                             (let ((_%$%e428129429091%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd428127429086%_))))
                       (let ((_%$%tl428131429096%_ (##cdr _%$%e428129429091%_))
                             (_%$%hd428130429094%_
                              (##car _%$%e428129429091%_)))
                         (if (let ()
                               (##fast-call
                                gx#identifier?
                                _%$%hd428130429094%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-eq?
                                    '%#ref
                                    _%$%hd428130429094%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl428131429096%_))
                                     (let ((_%$%e428132429099%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl428131429096%_))))
                                       (let ((_%$%tl428134429104%_
                                              (##cdr _%$%e428132429099%_))
                                             (_%$%hd428133429102%_
                                              (##car _%$%e428132429099%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl428134429104%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl428128429088%_))
                                                 (let ((_%$%e428135429107%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl428128429088%_))))
                                                   (let ((_%$%tl428137429112%_
                                                          (##cdr _%$%e428135429107%_))
                                                         (_%$%hd428136429110%_
                                                          (##car _%$%e428135429107%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd428136429110%_))
                                                         (let ((_%$%e428138429115%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd428136429110%_))))
                   (let ((_%$%tl428140429120%_ (##cdr _%$%e428138429115%_))
                         (_%$%hd428139429118%_ (##car _%$%e428138429115%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd428139429118%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd428139429118%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl428140429120%_))
                                 (let ((_%$%e428141429123%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl428140429120%_))))
                                   (let ((_%$%tl428143429128%_
                                          (##cdr _%$%e428141429123%_))
                                         (_%$%hd428142429126%_
                                          (##car _%$%e428141429123%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl428143429128%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl428137429112%_))
                                             (_%__kont436043436044%_
                                              _%$%hd428142429126%_
                                              _%$%hd428133429102%_)
                                             (_%__match436156436157%_
                                              _%$%e428123429075%_
                                              _%$%hd428124429078%_
                                              _%$%tl428125429080%_
                                              _%$%e428126429083%_
                                              _%$%hd428127429086%_
                                              _%$%tl428128429088%_
                                              _%$%e428129429091%_
                                              _%$%hd428130429094%_
                                              _%$%tl428131429096%_
                                              _%$%e428132429099%_
                                              _%$%hd428133429102%_
                                              _%$%tl428134429104%_
                                              _%$%e428135429107%_
                                              _%$%hd428136429110%_
                                              _%$%tl428137429112%_))
                                         (_%__match436156436157%_
                                          _%$%e428123429075%_
                                          _%$%hd428124429078%_
                                          _%$%tl428125429080%_
                                          _%$%e428126429083%_
                                          _%$%hd428127429086%_
                                          _%$%tl428128429088%_
                                          _%$%e428129429091%_
                                          _%$%hd428130429094%_
                                          _%$%tl428131429096%_
                                          _%$%e428132429099%_
                                          _%$%hd428133429102%_
                                          _%$%tl428134429104%_
                                          _%$%e428135429107%_
                                          _%$%hd428136429110%_
                                          _%$%tl428137429112%_))))
                                 (_%__match436156436157%_
                                  _%$%e428123429075%_
                                  _%$%hd428124429078%_
                                  _%$%tl428125429080%_
                                  _%$%e428126429083%_
                                  _%$%hd428127429086%_
                                  _%$%tl428128429088%_
                                  _%$%e428129429091%_
                                  _%$%hd428130429094%_
                                  _%$%tl428131429096%_
                                  _%$%e428132429099%_
                                  _%$%hd428133429102%_
                                  _%$%tl428134429104%_
                                  _%$%e428135429107%_
                                  _%$%hd428136429110%_
                                  _%$%tl428137429112%_))
                             (_%__match436156436157%_
                              _%$%e428123429075%_
                              _%$%hd428124429078%_
                              _%$%tl428125429080%_
                              _%$%e428126429083%_
                              _%$%hd428127429086%_
                              _%$%tl428128429088%_
                              _%$%e428129429091%_
                              _%$%hd428130429094%_
                              _%$%tl428131429096%_
                              _%$%e428132429099%_
                              _%$%hd428133429102%_
                              _%$%tl428134429104%_
                              _%$%e428135429107%_
                              _%$%hd428136429110%_
                              _%$%tl428137429112%_))
                         (_%__match436156436157%_
                          _%$%e428123429075%_
                          _%$%hd428124429078%_
                          _%$%tl428125429080%_
                          _%$%e428126429083%_
                          _%$%hd428127429086%_
                          _%$%tl428128429088%_
                          _%$%e428129429091%_
                          _%$%hd428130429094%_
                          _%$%tl428131429096%_
                          _%$%e428132429099%_
                          _%$%hd428133429102%_
                          _%$%tl428134429104%_
                          _%$%e428135429107%_
                          _%$%hd428136429110%_
                          _%$%tl428137429112%_))))
                 (_%__match436156436157%_
                  _%$%e428123429075%_
                  _%$%hd428124429078%_
                  _%$%tl428125429080%_
                  _%$%e428126429083%_
                  _%$%hd428127429086%_
                  _%$%tl428128429088%_
                  _%$%e428129429091%_
                  _%$%hd428130429094%_
                  _%$%tl428131429096%_
                  _%$%e428132429099%_
                  _%$%hd428133429102%_
                  _%$%tl428134429104%_
                  _%$%e428135429107%_
                  _%$%hd428136429110%_
                  _%$%tl428137429112%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont436055436056%_))
                                             (_%__kont436055436056%_))))
                                     (_%__kont436055436056%_))
                                 (_%__match436440436441%_
                                  _%$%e428123429075%_
                                  _%$%hd428124429078%_
                                  _%$%tl428125429080%_
                                  _%$%e428126429083%_
                                  _%$%hd428127429086%_
                                  _%$%tl428128429088%_
                                  _%$%e428129429091%_
                                  _%$%hd428130429094%_
                                  _%$%tl428131429096%_))
                             (_%__kont436055436056%_))))
                     (_%__kont436055436056%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont436055436056%_))
                                                 (_%__kont436055436056%_))
                                             (_%__kont436055436056%_))))
                                     (_%__kont436055436056%_))))))))))
                (_%assert-type427017%_
                 (lambda (_%id428001%_ _%t428002%_)
                   (let _%lp428004%_ ((_%rest428006%_ _%env-type426997%_))
                     (let* ((_%$%rest428007428015%_ _%rest428006%_)
                            (_%$%else428009428023%_ (lambda () '#!void))
                            (_%$%K428011428089%_
                             (lambda (_%rest428026%_ _%type-info428027%_)
                               (let* ((_%$%type-info428028428040%_
                                       _%type-info428027%_)
                                      (_%$%else428030428048%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp428004%_ _%rest428026%_))))
                                      (_%$%K428032428065%_
                                       (lambda (_%val428051%_
                                                _%xt428052%_
                                                _%xid428053%_)
                                         (if (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%id428001%_
                                                _%xid428053%_))
                                             (if (eq? _%t428002%_ _%xt428052%_)
                                                 _%val428051%_
                                                 (if _%val428051%_
                                                     (if (and (##structure-instance-of?
                                                               _%t428002%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt428052%_
                                                               'gxc#!class::t))
                                                         (if (let ()
                                                               (##fast-call
                                                                gxc#!class-subclass?
                                                                _%xt428052%_
                                                                _%t428002%_))
                                                             '#t
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gxc#!type-disjoint?
                            _%xt428052%_
                            _%t428002%_))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp428004%_ _%rest428026%_))))
                 (if (and (memq _%t428002%_ '(pair null vector box))
                          (memq _%xt428052%_ '(pair null vector box)))
                     '#f
                     (if (and (memq _%t428002%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box))
                              (memq _%xt428052%_
                                    '(identifier
                                      stx-pair
                                      stx-null
                                      stx-vector
                                      stx-box)))
                         '#f
                         (let ()
                           (declare (not safe))
                           (_%lp428004%_ _%rest428026%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (and (##structure-instance-of?
                                                               _%t428002%_
                                                               'gxc#!class::t)
                                                              (##structure-instance-of?
                                                               _%xt428052%_
                                                               'gxc#!class::t)
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#!class-subclass?
                         _%t428002%_
                         _%xt428052%_)))
                 '#f
                 (let () (declare (not safe)) (_%lp428004%_ _%rest428026%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%lp428004%_
                                                _%rest428026%_))))))
                                 (if (pair? _%$%type-info428028428040%_)
                                     (let ((_%$%hd428033428068%_
                                            (##car _%$%type-info428028428040%_))
                                           (_%$%tl428034428070%_
                                            (##cdr _%$%type-info428028428040%_)))
                                       (let ((_%xid428073%_
                                              _%$%hd428033428068%_))
                                         (if (pair? _%$%tl428034428070%_)
                                             (let ((_%$%hd428035428075%_
                                                    (##car _%$%tl428034428070%_))
                                                   (_%$%tl428036428077%_
                                                    (##cdr _%$%tl428034428070%_)))
                                               (let ((_%xt428080%_
                                                      _%$%hd428035428075%_))
                                                 (if (pair? _%$%tl428036428077%_)
                                                     (let ((_%$%hd428037428082%_
                                                            (##car _%$%tl428036428077%_))
                                                           (_%$%tl428038428084%_
                                                            (##cdr _%$%tl428036428077%_)))
                                                       (let ((_%val428087%_
                                                              _%$%hd428037428082%_))
                                                         (if (null? _%$%tl428038428084%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (_%$%K428032428065%_
                        _%val428087%_
                        _%xt428080%_
                        _%xid428073%_))
                     (let () (declare (not safe)) (_%$%else428030428048%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else428030428048%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else428030428048%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else428030428048%_)))))))
                       (if (pair? _%$%rest428007428015%_)
                           (let ((_%$%hd428012428092%_
                                  (##car _%$%rest428007428015%_))
                                 (_%$%tl428013428094%_
                                  (##cdr _%$%rest428007428015%_)))
                             (let* ((_%type-info428097%_ _%$%hd428012428092%_)
                                    (_%rest428099%_ _%$%tl428013428094%_))
                               (declare (not safe))
                               (_%$%K428011428089%_
                                _%rest428099%_
                                _%type-info428097%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else428009428023%_)))))))
                (_%assert-count427018%_
                 (lambda (_%id427897%_ _%sym427898%_ _%count427899%_)
                   (let _%lp427901%_ ((_%rest427903%_ _%env-type426997%_))
                     (let* ((_%$%rest427904427912%_ _%rest427903%_)
                            (_%$%else427906427920%_ (lambda () '#!void))
                            (_%$%K427908427989%_
                             (lambda (_%rest427923%_ _%type-info427924%_)
                               (let* ((_%$%type-info427925427939%_
                                       _%type-info427924%_)
                                      (_%$%else427927427947%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (_%lp427901%_ _%rest427923%_))))
                                      (_%$%K427929427958%_
                                       (lambda (_%val427950%_
                                                _%xcount427951%_
                                                _%xsym427952%_
                                                _%xid427953%_)
                                         (if (and (eq? _%sym427898%_
                                                       _%xsym427952%_)
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-free-identifier=?
                                                     _%id427897%_
                                                     _%xid427953%_)))
                                             (if _%val427950%_
                                                 (fx= _%count427899%_
                                                      _%xcount427951%_)
                                                 (if (fx= _%count427899%_
                                                          _%xcount427951%_)
                                                     '#f
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%lp427901%_
                                                        _%rest427923%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%lp427901%_
                                                _%rest427923%_))))))
                                 (if (pair? _%$%type-info427925427939%_)
                                     (let ((_%$%hd427930427961%_
                                            (##car _%$%type-info427925427939%_))
                                           (_%$%tl427931427963%_
                                            (##cdr _%$%type-info427925427939%_)))
                                       (let ((_%xid427966%_
                                              _%$%hd427930427961%_))
                                         (if (pair? _%$%tl427931427963%_)
                                             (let ((_%$%hd427932427968%_
                                                    (##car _%$%tl427931427963%_))
                                                   (_%$%tl427933427970%_
                                                    (##cdr _%$%tl427931427963%_)))
                                               (let ((_%xsym427973%_
                                                      _%$%hd427932427968%_))
                                                 (if (pair? _%$%tl427933427970%_)
                                                     (let ((_%$%hd427934427975%_
                                                            (##car _%$%tl427933427970%_))
                                                           (_%$%tl427935427977%_
                                                            (##cdr _%$%tl427933427970%_)))
                                                       (let ((_%xcount427980%_
                                                              _%$%hd427934427975%_))
                                                         (if (pair? _%$%tl427935427977%_)
                                                             (let ((_%$%hd427936427982%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##car _%$%tl427935427977%_))
                           (_%$%tl427937427984%_ (##cdr _%$%tl427935427977%_)))
                       (let ((_%val427987%_ _%$%hd427936427982%_))
                         (if (null? _%$%tl427937427984%_)
                             (let ()
                               (declare (not safe))
                               (_%$%K427929427958%_
                                _%val427987%_
                                _%xcount427980%_
                                _%xsym427973%_
                                _%xid427966%_))
                             (let ()
                               (declare (not safe))
                               (_%$%else427927427947%_)))))
                     (let () (declare (not safe)) (_%$%else427927427947%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else427927427947%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else427927427947%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else427927427947%_)))))))
                       (if (pair? _%$%rest427904427912%_)
                           (let ((_%$%hd427909427992%_
                                  (##car _%$%rest427904427912%_))
                                 (_%$%tl427910427994%_
                                  (##cdr _%$%rest427904427912%_)))
                             (let* ((_%type-info427997%_ _%$%hd427909427992%_)
                                    (_%rest427999%_ _%$%tl427910427994%_))
                               (declare (not safe))
                               (_%$%K427908427989%_
                                _%rest427999%_
                                _%type-info427997%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else427906427920%_)))))))
                (_%assert-eqf427019%_
                 (lambda (_%id427784%_ _%sym427785%_ _%datum427786%_)
                   (letrec ((_%eqf427788%_
                             (lambda (_%sym427892%_)
                               (let ((_%$e427894%_ _%sym427892%_))
                                 (if (eq? 'eq? _%$e427894%_)
                                     eq?
                                     (if (eq? 'eqv? _%$e427894%_)
                                         eqv?
                                         (if (eq? 'equal? _%$e427894%_)
                                             equal?
                                             (if (eq? 'free-identifier=?
                                                      _%$e427894%_)
                                                 gxc#compile-free-identifier=?
                                                 (if (eq? 'stx-eq?
                                                          _%$e427894%_)
                                                     gx#stx-eq?
                                                     (let ()
                                                       (declare (not safe))
                                                       (gxc#raise-compile-error
                                                        '"Unexpected eqf symbol"
                                                        _%body426758%_
                                                        _%sym427892%_)))))))))))
                     (let _%lp427790%_ ((_%rest427792%_ _%env-type426997%_))
                       (let* ((_%$%rest427793427801%_ _%rest427792%_)
                              (_%$%else427795427809%_ (lambda () '#!void))
                              (_%$%K427797427880%_
                               (lambda (_%rest427812%_ _%type-info427813%_)
                                 (let* ((_%$%type-info427814427828%_
                                         _%type-info427813%_)
                                        (_%$%else427816427836%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (_%lp427790%_ _%rest427812%_))))
                                        (_%$%K427818427849%_
                                         (lambda (_%val427839%_
                                                  _%xdatum427840%_
                                                  _%xsym427841%_
                                                  _%xid427842%_)
                                           (if (and (eq? _%sym427785%_
                                                         _%xsym427841%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%id427784%_
                                                       _%xid427842%_)))
                                               (let ((_%=?427844%_
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%eqf427788%_
                                                         _%sym427785%_))))
                                                 (if _%val427839%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%=?427844%_
                                                        _%datum427786%_
                                                        _%xdatum427840%_))
                                                     (if (let ()
                                                           (declare (not safe))
                                                           (_%=?427844%_
                                                            _%datum427786%_
                                                            _%xdatum427840%_))
                                                         '#f
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%lp427790%_
                                                            _%rest427812%_)))))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%lp427790%_
                                                  _%rest427812%_))))))
                                   (if (pair? _%$%type-info427814427828%_)
                                       (let ((_%$%hd427819427852%_
                                              (##car _%$%type-info427814427828%_))
                                             (_%$%tl427820427854%_
                                              (##cdr _%$%type-info427814427828%_)))
                                         (let ((_%xid427857%_
                                                _%$%hd427819427852%_))
                                           (if (pair? _%$%tl427820427854%_)
                                               (let ((_%$%hd427821427859%_
                                                      (##car _%$%tl427820427854%_))
                                                     (_%$%tl427822427861%_
                                                      (##cdr _%$%tl427820427854%_)))
                                                 (let ((_%xsym427864%_
                                                        _%$%hd427821427859%_))
                                                   (if (pair? _%$%tl427822427861%_)
                                                       (let ((_%$%hd427823427866%_
                                                              (##car _%$%tl427822427861%_))
                                                             (_%$%tl427824427868%_
                                                              (##cdr _%$%tl427822427861%_)))
                                                         (let ((_%xdatum427871%_
                                                                _%$%hd427823427866%_))
                                                           (if (pair? _%$%tl427824427868%_)
                                                               (let ((_%$%hd427825427873%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (##car _%$%tl427824427868%_))
                             (_%$%tl427826427875%_
                              (##cdr _%$%tl427824427868%_)))
                         (let ((_%val427878%_ _%$%hd427825427873%_))
                           (if (null? _%$%tl427826427875%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%K427818427849%_
                                  _%val427878%_
                                  _%xdatum427871%_
                                  _%xsym427864%_
                                  _%xid427857%_))
                               (let ()
                                 (declare (not safe))
                                 (_%$%else427816427836%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%else427816427836%_)))))
               (let () (declare (not safe)) (_%$%else427816427836%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%else427816427836%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%else427816427836%_)))))))
                         (if (pair? _%$%rest427793427801%_)
                             (let ((_%$%hd427798427883%_
                                    (##car _%$%rest427793427801%_))
                                   (_%$%tl427799427885%_
                                    (##cdr _%$%rest427793427801%_)))
                               (let* ((_%type-info427888%_
                                       _%$%hd427798427883%_)
                                      (_%rest427890%_ _%$%tl427799427885%_))
                                 (declare (not safe))
                                 (_%$%K427797427880%_
                                  _%rest427890%_
                                  _%type-info427888%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%else427795427809%_))))))))
                (_%bind-e__434438434439%_
                 (lambda (_%bind427687%_ _%body427688%_ _%continue427689%_)
                   (let _%lp427691%_ ((_%rest427693%_ _%bind427687%_)
                                      (_%subst427694%_ '())
                                      (_%locals427695%_ '())
                                      (_%env427696%_ _%env-bind426998%_))
                     (let* ((_%$%rest427697427705%_ _%rest427693%_)
                            (_%$%else427699427719%_
                             (lambda ()
                               (let* ((_%body427713%_
                                       (if (null? _%subst427694%_)
                                           _%body427688%_
                                           (let ()
                                             (##fast-call
                                              gxc#apply-expression-subst*__%
                                              '#f
                                              _%subst427694%_
                                              _%body427688%_))))
                                      (_%body427716%_
                                       (let ((__tmp437654
                                              (lambda ()
                                                (_%continue427689%_
                                                 _%body427713%_))))
                                         (declare (not safe))
                                         (_%do-bind!427011%_
                                          _%env427696%_
                                          __tmp437654))))
                                 (if (null? _%locals427695%_)
                                     _%body427716%_
                                     (cons '%#let-values
                                           (cons _%locals427695%_
                                                 (cons _%body427716%_
                                                       '())))))))
                            (_%$%K427701427760%_
                             (lambda (_%rest427722%_ _%bind427723%_)
                               (let* ((_%$%bind427724427731%_ _%bind427723%_)
                                      (_%$%E427726427734%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (error '"No clause matching"
                                                  _%$%bind427724427731%_
                                                  '([id . expr])))
                                         '#!void))
                                      (_%$%K427727427748%_
                                       (lambda (_%expr427737%_ _%id427738%_)
                                         (let* ((_%sexpr427740%_
                                                 (gxc#apply-generate-runtime-repr
                                                  _%expr427737%_))
                                                (_%$e427742%_
                                                 (let ()
                                                   (##fast-call
                                                    aget__0
                                                    _%sexpr427740%_
                                                    _%env-bind426998%_))))
                                           (if _%$e427742%_
                                               (let* ((_%xid427745%_
                                                       _%$e427742%_)
                                                      (__tmp437655
                                                       (cons (cons _%id427738%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%xid427745%_)
                     _%subst427694%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp427691%_
                                                  _%rest427722%_
                                                  __tmp437655
                                                  _%locals427695%_
                                                  _%env427696%_))
                                               (let ((__tmp437657
                                                      (cons (cons (cons _%id427738%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%expr427737%_ '()))
                    _%locals427695%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp437656
                                                      (cons (cons _%sexpr427740%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%id427738%_)
                    _%env427696%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (declare (not safe))
                                                 (_%lp427691%_
                                                  _%rest427722%_
                                                  _%subst427694%_
                                                  __tmp437657
                                                  __tmp437656)))))))
                                 (if (pair? _%$%bind427724427731%_)
                                     (let ((_%$%hd427728427751%_
                                            (##car _%$%bind427724427731%_))
                                           (_%$%tl427729427753%_
                                            (##cdr _%$%bind427724427731%_)))
                                       (let* ((_%id427756%_
                                               _%$%hd427728427751%_)
                                              (_%expr427758%_
                                               _%$%tl427729427753%_))
                                         (declare (not safe))
                                         (_%$%K427727427748%_
                                          _%expr427758%_
                                          _%id427756%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%E427726427734%_)))))))
                       (if (pair? _%$%rest427697427705%_)
                           (let ((_%$%hd427702427763%_
                                  (##car _%$%rest427697427705%_))
                                 (_%$%tl427703427765%_
                                  (##cdr _%$%rest427697427705%_)))
                             (let* ((_%bind427768%_ _%$%hd427702427763%_)
                                    (_%rest427770%_ _%$%tl427703427765%_))
                               (declare (not safe))
                               (_%$%K427701427760%_
                                _%rest427770%_
                                _%bind427768%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%else427699427719%_)))))))
                (_%bind-e__0__434440434441%_
                 (lambda (_%bind427775%_ _%body427776%_)
                   (let ((_%continue427778%_ _%optimize-e427013%_))
                     (declare (not safe))
                     (_%bind-e__434438434439%_
                      _%bind427775%_
                      _%body427776%_
                      _%continue427778%_))))
                (_%bind-e427020%_
                 (lambda (_g437658_
                          _g437659_
                          #!optional
                          (_g437660_ '#!missing-argument))
                   (cond ((##eq? _g437660_ '#!missing-argument)
                          ((lambda (_%bind427775%_ _%body427776%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__0__434440434441%_
                                _%bind427775%_
                                _%body427776%_)))
                           _g437658_
                           _g437659_))
                         (else
                          ((lambda (_%bind427780%_
                                    _%body427781%_
                                    _%continue427782%_)
                             (let ()
                               (declare (not safe))
                               (_%bind-e__434438434439%_
                                _%bind427780%_
                                _%body427781%_
                                _%continue427782%_)))
                           _g437658_
                           _g437659_
                           _g437660_)))))
                (_%lookup-block427021%_
                 (lambda (_%id427684%_)
                   (if (pair? _%block-index427000%_)
                       (let ((__tmp437661
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id427684%_))))
                         (##fast-call
                          agetq__0
                          __tmp437661
                          _%block-index427000%_))
                       '#f)))
                (_%inline-block427022%_
                 (lambda (_%block427476%_ _%args427477%_)
                   (let* ((_%kont427479%_ (caddr _%block427476%_))
                          (_%$%g427481427507%_
                           (lambda (_%$%g427482427504%_)
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%$%g427482427504%_))))
                          (_%$%g427480427681%_
                           (lambda (_%$%g427482427510%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%g427482427510%_))
                                 (let ((_%$%e427485427512%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g427482427510%_))))
                                   (let ((_%$%hd427486427515%_
                                          (##car _%$%e427485427512%_))
                                         (_%$%tl427487427517%_
                                          (##cdr _%$%e427485427512%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd427486427515%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#lambda
                                                _%$%hd427486427515%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl427487427517%_))
                                                 (let ((_%$%e427488427520%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl427487427517%_))))
                                                   (let ((_%$%hd427489427523%_
                                                          (##car _%$%e427488427520%_))
                                                         (_%$%tl427490427525%_
                                                          (##cdr _%$%e427488427520%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd427489427523%_))
                                                         (let ((_g437662_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd427489427523%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target427491427528%_
                            (##values-ref _g437662_ 0))
                           (_%$%tl427493427530%_ (##values-ref _g437662_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl427493427530%_))
                           (letrec ((_%$%loop427494427533%_
                                     (lambda (_%$%hd427492427536%_
                                              _%$%id427498427538%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd427492427536%_))
                                           (let ((_%$%e427495427540%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%hd427492427536%_))))
                                             (let ((_%$%lp-hd427496427543%_
                                                    (##car _%$%e427495427540%_))
                                                   (_%$%lp-tl427497427545%_
                                                    (##cdr _%$%e427495427540%_)))
                                               (let ((__tmp437663
                                                      (cons _%$%lp-hd427496427543%_
                                                            _%$%id427498427538%_)))
                                                 (declare (not safe))
                                                 (_%$%loop427494427533%_
                                                  _%$%lp-tl427497427545%_
                                                  __tmp437663))))
                                           (let ((_%$%id427499427548%_
                                                  (reverse _%$%id427498427538%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl427490427525%_))
                                                 (let ((_%$%e427500427550%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl427490427525%_))))
                                                   (let ((_%$%hd427501427553%_
                                                          (##car _%$%e427500427550%_))
                                                         (_%$%tl427502427555%_
                                                          (##cdr _%$%e427500427550%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl427502427555%_))
                                                         (if (null? (let ((__tmp437664
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (lambda (_%$%g427578427581%_
                                            _%$%g427579427583%_)
                                     (cons _%$%g427578427581%_
                                           _%$%g427579427583%_))))
                              (##fast-call
                               foldr__0
                               __tmp437664
                               '()
                               _%$%id427499427548%_)))
                     _%$%hd427501427553%_
                     (let ((_%cached427618%_
                            (let* ((_%h427592%_ _%inline-cache427001%_)
                                   (_%key427595%_ _%block427476%_)
                                   (_%key427616%_
                                    (let ((_%owner427608%_ _%h427592%_)
                                          (_%candidate427610%_ _%key427595%_))
                                      _%candidate427610%_)))
                              (##fast-call
                               __hash-get
                               _%h427592%_
                               _%key427616%_))))
                       (if (and _%cached427618%_
                                (let ((__tmp437665 (car _%cached427618%_)))
                                  (##fast-call
                                   andmap__1
                                   eq?
                                   __tmp437665
                                   _%args427477%_)))
                           (cdr _%cached427618%_)
                           (let* ((_%subst427627%_
                                   (map cons
                                        (let ((__tmp437666
                                               (lambda (_%$%g427619427622%_
                                                        _%$%g427620427624%_)
                                                 (cons _%$%g427619427622%_
                                                       _%$%g427620427624%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp437666
                                           '()
                                           _%$%id427499427548%_))
                                        _%args427477%_))
                                  (_%body427629%_
                                   (let ()
                                     (##fast-call
                                      gxc#apply-expression-subst*__%
                                      '#f
                                      _%subst427627%_
                                      _%$%hd427501427553%_))))
                             (let* ((_%h427641%_ _%inline-cache427001%_)
                                    (_%key427644%_ _%block427476%_)
                                    (_%value427647%_
                                     (cons _%args427477%_ _%body427629%_))
                                    (_%key427669%_
                                     (let ((_%owner427661%_ _%h427641%_)
                                           (_%candidate427663%_ _%key427644%_))
                                       _%candidate427663%_))
                                    (_%value427679%_
                                     (let ((_%owner427671%_ _%h427641%_)
                                           (_%candidate427673%_
                                            _%value427647%_))
                                       _%candidate427673%_)))
                               (##fast-call
                                __hash-put!
                                _%h427641%_
                                _%key427669%_
                                _%value427679%_))
                             _%body427629%_))))
                 (let ()
                   (declare (not safe))
                   (_%$%g427481427507%_ _%$%g427482427510%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g427481427507%_
                                                    _%$%g427482427510%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop427494427533%_
                                _%$%target427491427528%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g427481427507%_ _%$%g427482427510%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g427481427507%_ _%$%g427482427510%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g427481427507%_
                                                    _%$%g427482427510%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g427481427507%_
                                                _%$%g427482427510%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g427481427507%_
                                            _%$%g427482427510%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g427481427507%_
                                    _%$%g427482427510%_))))))
                     (declare (not safe))
                     (_%$%g427480427681%_ _%kont427479%_))))
                (_%nonlinear-block?427023%_
                 (lambda (_%block427027%_)
                   (letrec ((_%nonlinear-expr?427029%_
                             (lambda (_%expr427135%_)
                               (let* ((_%__stx436511436512%_ _%expr427135%_)
                                      (_%$%g427141427207%_
                                       (lambda ()
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%__stx436511436512%_)))))
                                 (let ((_%__kont436513436514%_ (lambda () '#t))
                                       (_%__kont436515436516%_
                                        (lambda (_%$%g427146427406%_)
                                          (let* ((_%__stx436493436494%_
                                                  _%$%g427146427406%_)
                                                 (_%$%g427424427433%_
                                                  (lambda ()
                                                    (let ()
                                                      (declare (not safe))
                                                      (gx#raise-syntax-error
                                                       '#f
                                                       '"Bad syntax; invalid match target"
                                                       _%__stx436493436494%_)))))
                                            (let ((_%__kont436495436496%_
                                                   (lambda () '#f))
                                                  (_%__kont436497436498%_
                                                   (lambda () '#t)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%__stx436493436494%_))
                                                  (let ((_%$%e427426427445%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%__stx436493436494%_))))
                                                    (let ((_%$%tl427428427450%_
                                                           (##cdr _%$%e427426427445%_))
                                                          (_%$%hd427427427448%_
                                                           (##car _%$%e427426427445%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd427427427448%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#call
                         _%$%hd427427427448%_))
                      (_%__kont436495436496%_)
                      (_%__kont436497436498%_))
                  (_%__kont436497436498%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont436497436498%_))))))
                                       (_%__kont436519436520%_
                                        (lambda (_%$%g427178427304%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%nonlinear-expr?427029%_
                                             _%$%g427178427304%_))))
                                       (_%__kont436521436522%_
                                        (lambda (_%$%g427188427251%_
                                                 _%$%g427189427252%_
                                                 _%$%g427190427253%_)
                                          (let ((_%$e427272%_
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%nonlinear-expr?427029%_
                                                    _%$%g427189427252%_))))
                                            (if _%$e427272%_
                                                _%$e427272%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%nonlinear-expr?427029%_
                                                   _%$%g427188427251%_))))))
                                       (_%__kont436523436524%_
                                        (lambda () '#f)))
                                   (let* ((_%__match436590436591%_
                                           (lambda (_%$%e427191427219%_
                                                    _%$%hd427192427222%_
                                                    _%$%tl427193427224%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#if
                                                    _%$%hd427192427222%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl427193427224%_))
                                                     (let ((_%$%e427194427227%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl427193427224%_))))
                                                       (let ((_%$%tl427196427232%_
                                                              (##cdr _%$%e427194427227%_))
                                                             (_%$%hd427195427230%_
                                                              (##car _%$%e427194427227%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl427196427232%_))
                                                             (let ((_%$%e427197427235%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl427196427232%_))))
                       (let ((_%$%tl427199427240%_ (##cdr _%$%e427197427235%_))
                             (_%$%hd427198427238%_
                              (##car _%$%e427197427235%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl427199427240%_))
                             (let ((_%$%e427200427243%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl427199427240%_))))
                               (let ((_%$%tl427202427248%_
                                      (##cdr _%$%e427200427243%_))
                                     (_%$%hd427201427246%_
                                      (##car _%$%e427200427243%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl427202427248%_))
                                     (_%__kont436521436522%_
                                      _%$%hd427201427246%_
                                      _%$%hd427198427238%_
                                      _%$%hd427195427230%_)
                                     (_%__kont436523436524%_))))
                             (_%__kont436523436524%_))))
                     (_%__kont436523436524%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont436523436524%_))
                                                 (_%__kont436523436524%_))))
                                          (_%__match436574436575%_
                                           (lambda (_%$%e427179427280%_
                                                    _%$%hd427180427283%_
                                                    _%$%tl427181427285%_
                                                    _%$%e427182427288%_
                                                    _%$%hd427183427291%_
                                                    _%$%tl427184427293%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl427184427293%_))
                                                 (let ((_%$%e427185427296%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl427184427293%_))))
                                                   (let ((_%$%tl427187427301%_
                                                          (##cdr _%$%e427185427296%_))
                                                         (_%$%hd427186427299%_
                                                          (##car _%$%e427185427296%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl427187427301%_))
                                                         (_%__kont436519436520%_
                                                          _%$%hd427186427299%_)
                                                         (_%__kont436523436524%_))))
                                                 (_%__kont436523436524%_))))
                                          (_%__match436558436559%_
                                           (lambda (_%$%e427147427322%_
                                                    _%$%hd427148427325%_
                                                    _%$%tl427149427327%_
                                                    _%$%e427150427330%_
                                                    _%$%hd427151427333%_
                                                    _%$%tl427152427335%_
                                                    _%__splice436517436518%_
                                                    _%$%target427153427338%_
                                                    _%$%tl427155427340%_)
                                             (letrec ((_%$%loop427156427343%_
                                                       (lambda (_%$%hd427154427346%_)
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%hd427154427346%_))
                                                             (let ((_%$%e427157427349%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%hd427154427346%_))))
                       (let ((_%$%lp-tl427159427354%_
                              (##cdr _%$%e427157427349%_))
                             (_%$%lp-hd427158427352%_
                              (##car _%$%e427157427349%_)))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%$%lp-hd427158427352%_))
                             (let ((_%$%e427160427357%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%lp-hd427158427352%_))))
                               (let ((_%$%tl427162427362%_
                                      (##cdr _%$%e427160427357%_))
                                     (_%$%hd427161427360%_
                                      (##car _%$%e427160427357%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd427161427360%_))
                                     (let ((_%$%e427163427365%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd427161427360%_))))
                                       (let ((_%$%tl427165427370%_
                                              (##cdr _%$%e427163427365%_))
                                             (_%$%hd427164427368%_
                                              (##car _%$%e427163427365%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl427165427370%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl427162427362%_))
                                                 (let ((_%$%e427166427373%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl427162427362%_))))
                                                   (let ((_%$%tl427168427378%_
                                                          (##cdr _%$%e427166427373%_))
                                                         (_%$%hd427167427376%_
                                                          (##car _%$%e427166427373%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd427167427376%_))
                                                         (let ((_%$%e427169427381%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd427167427376%_))))
                   (let ((_%$%tl427171427386%_ (##cdr _%$%e427169427381%_))
                         (_%$%hd427170427384%_ (##car _%$%e427169427381%_)))
                     (if (let ()
                           (##fast-call gx#identifier? _%$%hd427170427384%_))
                         (if (let ()
                               (##fast-call
                                gx#stx-eq?
                                '%#ref
                                _%$%hd427170427384%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl427171427386%_))
                                 (let ((_%$%e427172427389%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl427171427386%_))))
                                   (let ((_%$%tl427174427394%_
                                          (##cdr _%$%e427172427389%_))
                                         (_%$%hd427173427392%_
                                          (##car _%$%e427172427389%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl427174427394%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl427168427378%_))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop427156427343%_
                                                _%$%lp-tl427159427354%_))
                                             (_%__match436574436575%_
                                              _%$%e427147427322%_
                                              _%$%hd427148427325%_
                                              _%$%tl427149427327%_
                                              _%$%e427150427330%_
                                              _%$%hd427151427333%_
                                              _%$%tl427152427335%_))
                                         (_%__match436574436575%_
                                          _%$%e427147427322%_
                                          _%$%hd427148427325%_
                                          _%$%tl427149427327%_
                                          _%$%e427150427330%_
                                          _%$%hd427151427333%_
                                          _%$%tl427152427335%_))))
                                 (_%__match436574436575%_
                                  _%$%e427147427322%_
                                  _%$%hd427148427325%_
                                  _%$%tl427149427327%_
                                  _%$%e427150427330%_
                                  _%$%hd427151427333%_
                                  _%$%tl427152427335%_))
                             (_%__match436574436575%_
                              _%$%e427147427322%_
                              _%$%hd427148427325%_
                              _%$%tl427149427327%_
                              _%$%e427150427330%_
                              _%$%hd427151427333%_
                              _%$%tl427152427335%_))
                         (_%__match436574436575%_
                          _%$%e427147427322%_
                          _%$%hd427148427325%_
                          _%$%tl427149427327%_
                          _%$%e427150427330%_
                          _%$%hd427151427333%_
                          _%$%tl427152427335%_))))
                 (_%__match436574436575%_
                  _%$%e427147427322%_
                  _%$%hd427148427325%_
                  _%$%tl427149427327%_
                  _%$%e427150427330%_
                  _%$%hd427151427333%_
                  _%$%tl427152427335%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__match436574436575%_
                                                  _%$%e427147427322%_
                                                  _%$%hd427148427325%_
                                                  _%$%tl427149427327%_
                                                  _%$%e427150427330%_
                                                  _%$%hd427151427333%_
                                                  _%$%tl427152427335%_))
                                             (_%__match436574436575%_
                                              _%$%e427147427322%_
                                              _%$%hd427148427325%_
                                              _%$%tl427149427327%_
                                              _%$%e427150427330%_
                                              _%$%hd427151427333%_
                                              _%$%tl427152427335%_))))
                                     (_%__match436574436575%_
                                      _%$%e427147427322%_
                                      _%$%hd427148427325%_
                                      _%$%tl427149427327%_
                                      _%$%e427150427330%_
                                      _%$%hd427151427333%_
                                      _%$%tl427152427335%_))))
                             (_%__match436574436575%_
                              _%$%e427147427322%_
                              _%$%hd427148427325%_
                              _%$%tl427149427327%_
                              _%$%e427150427330%_
                              _%$%hd427151427333%_
                              _%$%tl427152427335%_))))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl427152427335%_))
                         (let ((_%$%e427175427398%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl427152427335%_))))
                           (let ((_%$%tl427177427403%_
                                  (##cdr _%$%e427175427398%_))
                                 (_%$%hd427176427401%_
                                  (##car _%$%e427175427398%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl427177427403%_))
                                 (_%__kont436515436516%_ _%$%hd427176427401%_)
                                 (_%__kont436523436524%_))))
                         (_%__kont436523436524%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%loop427156427343%_
                                                  _%$%target427153427338%_)))))
                                          (_%__match436542436543%_
                                           (lambda (_%$%e427147427322%_
                                                    _%$%hd427148427325%_
                                                    _%$%tl427149427327%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-eq?
                                                    '%#let-values
                                                    _%$%hd427148427325%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl427149427327%_))
                                                     (let ((_%$%e427150427330%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl427149427327%_))))
                                                       (let ((_%$%tl427152427335%_
                                                              (##cdr _%$%e427150427330%_))
                                                             (_%$%hd427151427333%_
                                                              (##car _%$%e427150427330%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%hd427151427333%_))
                                                             (let ((_%__splice436517436518%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%hd427151427333%_
                               '0))))
                       (let ((_%$%tl427155427340%_
                              (##vector-ref _%__splice436517436518%_ '1))
                             (_%$%target427153427338%_
                              (##vector-ref _%__splice436517436518%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl427155427340%_))
                             (_%__match436558436559%_
                              _%$%e427147427322%_
                              _%$%hd427148427325%_
                              _%$%tl427149427327%_
                              _%$%e427150427330%_
                              _%$%hd427151427333%_
                              _%$%tl427152427335%_
                              _%__splice436517436518%_
                              _%$%target427153427338%_
                              _%$%tl427155427340%_)
                             (_%__match436574436575%_
                              _%$%e427147427322%_
                              _%$%hd427148427325%_
                              _%$%tl427149427327%_
                              _%$%e427150427330%_
                              _%$%hd427151427333%_
                              _%$%tl427152427335%_))))
                     (_%__match436574436575%_
                      _%$%e427147427322%_
                      _%$%hd427148427325%_
                      _%$%tl427149427327%_
                      _%$%e427150427330%_
                      _%$%hd427151427333%_
                      _%$%tl427152427335%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont436523436524%_))
                                                 (_%__match436590436591%_
                                                  _%$%e427147427322%_
                                                  _%$%hd427148427325%_
                                                  _%$%tl427149427327%_)))))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%__stx436511436512%_))
                                         (let ((_%$%e427143427463%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%__stx436511436512%_))))
                                           (let ((_%$%tl427145427468%_
                                                  (##cdr _%$%e427143427463%_))
                                                 (_%$%hd427144427466%_
                                                  (##car _%$%e427143427463%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#identifier?
                                                    _%$%hd427144427466%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-eq?
                                                        '%#letrec-values
                                                        _%$%hd427144427466%_))
                                                     (_%__kont436513436514%_)
                                                     (_%__match436542436543%_
                                                      _%$%e427143427463%_
                                                      _%$%hd427144427466%_
                                                      _%$%tl427145427468%_))
                                                 (_%__kont436523436524%_))))
                                         (_%__kont436523436524%_))))))))
                     (let* ((_%kont427031%_ (caddr _%block427027%_))
                            (_%$%g427033427059%_
                             (lambda (_%$%g427034427056%_)
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%$%g427034427056%_))))
                            (_%$%g427032427132%_
                             (lambda (_%$%g427034427062%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%g427034427062%_))
                                   (let ((_%$%e427037427064%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%g427034427062%_))))
                                     (let ((_%$%hd427038427067%_
                                            (##car _%$%e427037427064%_))
                                           (_%$%tl427039427069%_
                                            (##cdr _%$%e427037427064%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd427038427067%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#lambda
                                                  _%$%hd427038427067%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl427039427069%_))
                                                   (let ((_%$%e427040427072%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl427039427069%_))))
                                                     (let ((_%$%hd427041427075%_
                                                            (##car _%$%e427040427072%_))
                                                           (_%$%tl427042427077%_
                                                            (##cdr _%$%e427040427072%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%hd427041427075%_))
                                                           (let ((_g437667_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%hd427041427075%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target427043427080%_
                              (##values-ref _g437667_ 0))
                             (_%$%tl427045427082%_ (##values-ref _g437667_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl427045427082%_))
                             (letrec ((_%$%loop427046427085%_
                                       (lambda (_%$%hd427044427088%_
                                                _%$%id427050427090%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd427044427088%_))
                                             (let ((_%$%e427047427092%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd427044427088%_))))
                                               (let ((_%$%lp-hd427048427095%_
                                                      (##car _%$%e427047427092%_))
                                                     (_%$%lp-tl427049427097%_
                                                      (##cdr _%$%e427047427092%_)))
                                                 (let ((__tmp437668
                                                        (cons _%$%lp-hd427048427095%_
                                                              _%$%id427050427090%_)))
                                                   (declare (not safe))
                                                   (_%$%loop427046427085%_
                                                    _%$%lp-tl427049427097%_
                                                    __tmp437668))))
                                             (let ((_%$%id427051427100%_
                                                    (reverse _%$%id427050427090%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl427042427077%_))
                                                   (let ((_%$%e427052427102%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl427042427077%_))))
                                                     (let ((_%$%hd427053427105%_
                                                            (##car _%$%e427052427102%_))
                                                           (_%$%tl427054427107%_
                                                            (##cdr _%$%e427052427102%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl427054427107%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%nonlinear-expr?427029%_
                                                              _%$%hd427053427105%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%g427033427059%_
                                                              _%$%g427034427062%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g427033427059%_
                                                      _%$%g427034427062%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop427046427085%_
                                  _%$%target427043427080%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g427033427059%_ _%$%g427034427062%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g427033427059%_ _%$%g427034427062%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g427033427059%_
                                                      _%$%g427034427062%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g427033427059%_
                                                  _%$%g427034427062%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g427033427059%_
                                              _%$%g427034427062%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g427033427059%_
                                      _%$%g427034427062%_))))))
                       (declare (not safe))
                       (_%$%g427032427132%_ _%kont427031%_))))))
        (let ((__tmp437669
               (lambda ()
                 (let ((__tmp437670
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (_%optimize-e427013%_ _%body426758%_)))))
                   (declare (not safe))
                   (_%do-bind427009%_ _%bind426760%_ __tmp437670)))))
          (declare (not safe))
          (_%do-assert427002%_ _%assert426759%_ __tmp437669)))))
  (define gxc#optimize-match-prune-blocks
    (lambda (_%blocks426599%_ _%konts426600%_)
      (letrec* ((_%rtab426602%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
        (for-each
         (lambda (_%block426606%_)
           (let* ((_%stx426608%_ (caddr _%block426606%_))
                  (_%table426611%_ _%rtab426602%_)
                  (_%table426615%_ _%table426611%_))
             (##fast-call
              gxc#__apply-collect-runtime-refs__%
              '#f
              _%table426615%_
              _%stx426608%_)))
         _%konts426600%_)
        (let _%lp426623%_ ((_%rest426625%_ _%blocks426599%_) (_%r426626%_ '()))
          (let* ((_%$%rest426627426635%_ _%rest426625%_)
                 (_%$%else426629426643%_ (lambda () (reverse _%r426626%_)))
                 (_%$%K426631426746%_
                  (lambda (_%rest426646%_ _%block426647%_)
                    (let* ((_%$%block426648426659%_ _%block426647%_)
                           (_%$%E426650426663%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%block426648426659%_
                                       '([name type kont . _])))
                              '#!void))
                           (_%$%K426651426724%_
                            (lambda (_%kont426666%_
                                     _%type426667%_
                                     _%name426668%_)
                              (if (let* ((_%h426684%_ _%rtab426602%_)
                                         (_%key426687%_
                                          (let ()
                                            (##fast-call
                                             gxc#identifier-symbol
                                             _%name426668%_)))
                                         (_%key426708%_
                                          (let ((_%owner426700%_ _%h426684%_)
                                                (_%candidate426702%_
                                                 _%key426687%_))
                                            _%candidate426702%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h426684%_
                                     _%key426708%_))
                                  (begin
                                    (let* ((_%stx426710%_ _%kont426666%_)
                                           (_%table426713%_ _%rtab426602%_)
                                           (_%table426717%_ _%table426713%_))
                                      (##fast-call
                                       gxc#__apply-collect-runtime-refs__%
                                       '#f
                                       _%table426717%_
                                       _%stx426710%_))
                                    (let ((__tmp437671
                                           (cons _%block426647%_ _%r426626%_)))
                                      (declare (not safe))
                                      (_%lp426623%_
                                       _%rest426646%_
                                       __tmp437671)))
                                  (let ()
                                    (declare (not safe))
                                    (_%lp426623%_
                                     _%rest426646%_
                                     _%r426626%_))))))
                      (if (pair? _%$%block426648426659%_)
                          (let ((_%$%hd426652426727%_
                                 (##car _%$%block426648426659%_))
                                (_%$%tl426653426729%_
                                 (##cdr _%$%block426648426659%_)))
                            (let ((_%name426732%_ _%$%hd426652426727%_))
                              (if (pair? _%$%tl426653426729%_)
                                  (let ((_%$%hd426654426734%_
                                         (##car _%$%tl426653426729%_))
                                        (_%$%tl426655426736%_
                                         (##cdr _%$%tl426653426729%_)))
                                    (let ((_%type426739%_
                                           _%$%hd426654426734%_))
                                      (if (pair? _%$%tl426655426736%_)
                                          (let* ((_%$%hd426656426741%_
                                                  (##car _%$%tl426655426736%_))
                                                 (_%kont426744%_
                                                  _%$%hd426656426741%_))
                                            (declare (not safe))
                                            (_%$%K426651426724%_
                                             _%kont426744%_
                                             _%type426739%_
                                             _%name426732%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E426650426663%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E426650426663%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E426650426663%_)))))))
            (if (pair? _%$%rest426627426635%_)
                (let ((_%$%hd426632426749%_ (##car _%$%rest426627426635%_))
                      (_%$%tl426633426751%_ (##cdr _%$%rest426627426635%_)))
                  (let* ((_%block426754%_ _%$%hd426632426749%_)
                         (_%rest426756%_ _%$%tl426633426751%_))
                    (declare (not safe))
                    (_%$%K426631426746%_ _%rest426756%_ _%block426754%_)))
                (let () (declare (not safe)) (_%$%else426629426643%_))))))))
  (define gxc#optimize-match-fuse-restart-blocks
    (lambda (_%blocks426469%_ _%konts426470%_)
      (let* ((_%$%blocks426471426487%_ _%blocks426469%_)
             (_%$%else426473426495%_ (lambda () _%blocks426469%_))
             (_%$%K426475426567%_
              (lambda (_%rest426498%_ _%kont426499%_ _%name426500%_)
                (letrec* ((_%rtab426502%_
                           (let () (declare (not safe)) (make-hash-table-eq))))
                  (for-each
                   (lambda (_%block426510%_)
                     (let* ((_%stx426512%_ (caddr _%block426510%_))
                            (_%table426515%_ _%rtab426502%_)
                            (_%table426519%_ _%table426515%_))
                       (##fast-call
                        gxc#__apply-collect-runtime-refs__%
                        '#f
                        _%table426519%_
                        _%stx426512%_)))
                   _%konts426470%_)
                  (if (fx= (let* ((_%h426534%_ _%rtab426502%_)
                                  (_%key426537%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%name426500%_)))
                                  (_%key426558%_
                                   (let ((_%owner426550%_ _%h426534%_)
                                         (_%candidate426552%_ _%key426537%_))
                                     _%candidate426552%_)))
                             (##fast-call
                              __hash-ref__case0
                              _%h426534%_
                              _%key426558%_))
                           '1)
                      (let* ((_%rblock426562%_
                              (let ((__tmp437672
                                     (lambda (_%block426560%_)
                                       (let ((__tmp437674
                                              (cons _%name426500%_ '()))
                                             (__tmp437673
                                              (caddr _%block426560%_)))
                                         (##fast-call
                                          gxc#apply-find-var-refs__%
                                          '#f
                                          __tmp437674
                                          __tmp437673)))))
                                (##fast-call
                                 find
                                 __tmp437672
                                 _%konts426470%_)))
                             (_%assert426564%_
                              (gxc#optimize-match-assert-restart
                               _%rblock426562%_
                               _%name426500%_)))
                        (cons (cons _%name426500%_
                                    (cons 'restart:
                                          (cons _%kont426499%_
                                                (cons _%assert426564%_ '()))))
                              _%rest426498%_))
                      _%blocks426469%_)))))
        (if (pair? _%$%blocks426471426487%_)
            (let ((_%$%hd426476426570%_ (##car _%$%blocks426471426487%_))
                  (_%$%tl426477426572%_ (##cdr _%$%blocks426471426487%_)))
              (if (pair? _%$%hd426476426570%_)
                  (let ((_%$%hd426478426575%_ (##car _%$%hd426476426570%_))
                        (_%$%tl426479426577%_ (##cdr _%$%hd426476426570%_)))
                    (let ((_%name426580%_ _%$%hd426478426575%_))
                      (if (pair? _%$%tl426479426577%_)
                          (let ((_%$%hd426480426582%_
                                 (##car _%$%tl426479426577%_))
                                (_%$%tl426481426584%_
                                 (##cdr _%$%tl426479426577%_)))
                            (if (##eq? _%$%hd426480426582%_ 'restart:)
                                (if (pair? _%$%tl426481426584%_)
                                    (let ((_%$%hd426482426587%_
                                           (##car _%$%tl426481426584%_))
                                          (_%$%tl426483426589%_
                                           (##cdr _%$%tl426481426584%_)))
                                      (let ((_%kont426592%_
                                             _%$%hd426482426587%_))
                                        (if (pair? _%$%tl426483426589%_)
                                            (let ((_%$%tl426485426594%_
                                                   (##cdr _%$%tl426483426589%_)))
                                              (if (null? _%$%tl426485426594%_)
                                                  (let ((_%rest426597%_
                                                         _%$%tl426477426572%_))
                                                    (declare (not safe))
                                                    (_%$%K426475426567%_
                                                     _%rest426597%_
                                                     _%kont426592%_
                                                     _%name426580%_))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else426473426495%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else426473426495%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else426473426495%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else426473426495%_))))
                          (let ()
                            (declare (not safe))
                            (_%$%else426473426495%_)))))
                  (let () (declare (not safe)) (_%$%else426473426495%_))))
            (let () (declare (not safe)) (_%$%else426473426495%_))))))
  (define gxc#optimize-match-assert-restart
    (lambda (_%block425871%_ _%name425872%_)
      (letrec ((_%assert-restart425874%_
                (lambda (_%expr426028%_ _%assert426029%_)
                  (let* ((_%__stx436615436616%_ _%expr426028%_)
                         (_%$%g426035426132%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx436615436616%_)))))
                    (let ((_%__kont436617436618%_
                           (lambda (_%$%g426037426444%_
                                    _%$%g426038426445%_
                                    _%$%g426039426446%_)
                             (let ((_%$e426463%_
                                    (let ((__tmp437675
                                           (cons (cons _%$%g426039426446%_ '#t)
                                                 _%assert426029%_)))
                                      (declare (not safe))
                                      (_%assert-restart425874%_
                                       _%$%g426038426445%_
                                       __tmp437675))))
                               (if _%$e426463%_
                                   _%$e426463%_
                                   (let ((__tmp437676
                                          (cons (cons _%$%g426039426446%_ '#f)
                                                _%assert426029%_)))
                                     (declare (not safe))
                                     (_%assert-restart425874%_
                                      _%$%g426037426444%_
                                      __tmp437676))))))
                          (_%__kont436619436620%_
                           (lambda (_%$%g426052426392%_)
                             (if (let ()
                                   (##fast-call
                                    gxc#compile-free-identifier=?
                                    _%$%g426052426392%_
                                    _%name425872%_))
                                 _%assert426029%_
                                 '#f)))
                          (_%__kont436621436622%_
                           (lambda (_%$%g426065426342%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart425874%_
                                _%$%g426065426342%_
                                _%assert426029%_))))
                          (_%__kont436623436624%_
                           (lambda (_%$%g426075426268%_
                                    _%$%g426076426269%_
                                    _%$%g426077426270%_
                                    _%$%g426078426271%_
                                    _%$%g426079426272%_)
                             (let ()
                               (declare (not safe))
                               (_%assert-restart425874%_
                                _%$%g426077426270%_
                                _%assert426029%_))))
                          (_%__kont436629436630%_ (lambda () '#f)))
                      (let* ((_%__match436784436785%_
                              (lambda (_%$%e426080426144%_
                                       _%$%hd426081426147%_
                                       _%$%tl426082426149%_
                                       _%$%e426083426152%_
                                       _%$%hd426084426155%_
                                       _%$%tl426085426157%_
                                       _%$%e426086426160%_
                                       _%$%hd426087426163%_
                                       _%$%tl426088426165%_
                                       _%$%e426089426168%_
                                       _%$%hd426090426171%_
                                       _%$%tl426091426173%_
                                       _%$%e426092426176%_
                                       _%$%hd426093426179%_
                                       _%$%tl426094426181%_
                                       _%$%e426095426184%_
                                       _%$%hd426096426187%_
                                       _%$%tl426097426189%_
                                       _%$%e426098426192%_
                                       _%$%hd426099426195%_
                                       _%$%tl426100426197%_
                                       _%$%e426101426200%_
                                       _%$%hd426102426203%_
                                       _%$%tl426103426205%_
                                       _%__splice436625436626%_
                                       _%$%target426104426208%_
                                       _%$%tl426106426210%_)
                                (letrec ((_%$%loop426107426213%_
                                          (lambda (_%$%hd426105426216%_
                                                   _%$%id426111426218%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426105426216%_))
                                                (let ((_%$%e426108426220%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426105426216%_))))
                                                  (let ((_%$%lp-tl426110426225%_
                                                         (##cdr _%$%e426108426220%_))
                                                        (_%$%lp-hd426109426223%_
                                                         (##car _%$%e426108426220%_)))
                                                    (let ((__tmp437677
                                                           (cons _%$%lp-hd426109426223%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id426111426218%_)))
              (declare (not safe))
              (_%$%loop426107426213%_ _%$%lp-tl426110426225%_ __tmp437677))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id426112426228%_
                                                       (reverse _%$%id426111426218%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl426103426205%_))
                                                      (let ((_%$%e426113426230%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl426103426205%_))))
                                                        (let ((_%$%tl426115426235%_
                                                               (##cdr _%$%e426113426230%_))
                                                              (_%$%hd426114426233%_
                                                               (##car _%$%e426113426230%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl426115426235%_))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl426097426189%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair/null?
                                 _%$%tl426088426165%_))
                              (let ((_%__splice436627436628%_
                                     (let ()
                                       (##fast-call
                                        gx#syntax-split-splice->vector
                                        _%$%tl426088426165%_
                                        '0))))
                                (let ((_%$%tl426118426240%_
                                       (##vector-ref
                                        _%__splice436627436628%_
                                        '1))
                                      (_%$%target426116426238%_
                                       (##vector-ref
                                        _%__splice436627436628%_
                                        '0)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl426118426240%_))
                                      (letrec ((_%$%loop426119426243%_
                                                (lambda (_%$%hd426117426246%_
                                                         _%$%bind426123426248%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd426117426246%_))
                                                      (let ((_%$%e426120426250%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd426117426246%_))))
                                                        (let ((_%$%lp-tl426122426255%_
                                                               (##cdr _%$%e426120426250%_))
                                                              (_%$%lp-hd426121426253%_
                                                               (##car _%$%e426120426250%_)))
                                                          (let ((__tmp437678
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd426121426253%_
                               _%$%bind426123426248%_)))
                    (declare (not safe))
                    (_%$%loop426119426243%_
                     _%$%lp-tl426122426255%_
                     __tmp437678))))
              (let ((_%$%bind426124426258%_ (reverse _%$%bind426123426248%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl426085426157%_))
                    (let ((_%$%e426125426260%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl426085426157%_))))
                      (let ((_%$%tl426127426265%_ (##cdr _%$%e426125426260%_))
                            (_%$%hd426126426263%_ (##car _%$%e426125426260%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl426127426265%_))
                            (_%__kont436623436624%_
                             _%$%hd426126426263%_
                             _%$%bind426124426258%_
                             _%$%hd426114426233%_
                             _%$%id426112426228%_
                             _%$%hd426093426179%_)
                            (_%__kont436629436630%_))))
                    (_%__kont436629436630%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop426119426243%_
                                           _%$%target426116426238%_
                                           '())))
                                      (_%__kont436629436630%_))))
                              (_%__kont436629436630%_))
                          (_%__kont436629436630%_))
                      (_%__kont436629436630%_))))
              (_%__kont436629436630%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop426107426213%_
                                     _%$%target426104426208%_
                                     '())))))
                             (_%__match436726436727%_
                              (lambda (_%$%e426080426144%_
                                       _%$%hd426081426147%_
                                       _%$%tl426082426149%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd426081426147%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426082426149%_))
                                        (let ((_%$%e426083426152%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426082426149%_))))
                                          (let ((_%$%tl426085426157%_
                                                 (##cdr _%$%e426083426152%_))
                                                (_%$%hd426084426155%_
                                                 (##car _%$%e426083426152%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426084426155%_))
                                                (let ((_%$%e426086426160%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426084426155%_))))
                                                  (let ((_%$%tl426088426165%_
                                                         (##cdr _%$%e426086426160%_))
                                                        (_%$%hd426087426163%_
                                                         (##car _%$%e426086426160%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd426087426163%_))
                                                        (let ((_%$%e426089426168%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd426087426163%_))))
                  (let ((_%$%tl426091426173%_ (##cdr _%$%e426089426168%_))
                        (_%$%hd426090426171%_ (##car _%$%e426089426168%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd426090426171%_))
                        (let ((_%$%e426092426176%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd426090426171%_))))
                          (let ((_%$%tl426094426181%_
                                 (##cdr _%$%e426092426176%_))
                                (_%$%hd426093426179%_
                                 (##car _%$%e426092426176%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl426094426181%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl426091426173%_))
                                    (let ((_%$%e426095426184%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl426091426173%_))))
                                      (let ((_%$%tl426097426189%_
                                             (##cdr _%$%e426095426184%_))
                                            (_%$%hd426096426187%_
                                             (##car _%$%e426095426184%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd426096426187%_))
                                            (let ((_%$%e426098426192%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd426096426187%_))))
                                              (let ((_%$%tl426100426197%_
                                                     (##cdr _%$%e426098426192%_))
                                                    (_%$%hd426099426195%_
                                                     (##car _%$%e426098426192%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#identifier?
                                                       _%$%hd426099426195%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-eq?
                                                           '%#lambda
                                                           _%$%hd426099426195%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl426100426197%_))
                                                            (let ((_%$%e426101426200%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl426100426197%_))))
                      (let ((_%$%tl426103426205%_ (##cdr _%$%e426101426200%_))
                            (_%$%hd426102426203%_ (##car _%$%e426101426200%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%hd426102426203%_))
                            (let ((_%__splice436625436626%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%hd426102426203%_
                                      '0))))
                              (let ((_%$%tl426106426210%_
                                     (##vector-ref
                                      _%__splice436625436626%_
                                      '1))
                                    (_%$%target426104426208%_
                                     (##vector-ref
                                      _%__splice436625436626%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl426106426210%_))
                                    (_%__match436784436785%_
                                     _%$%e426080426144%_
                                     _%$%hd426081426147%_
                                     _%$%tl426082426149%_
                                     _%$%e426083426152%_
                                     _%$%hd426084426155%_
                                     _%$%tl426085426157%_
                                     _%$%e426086426160%_
                                     _%$%hd426087426163%_
                                     _%$%tl426088426165%_
                                     _%$%e426089426168%_
                                     _%$%hd426090426171%_
                                     _%$%tl426091426173%_
                                     _%$%e426092426176%_
                                     _%$%hd426093426179%_
                                     _%$%tl426094426181%_
                                     _%$%e426095426184%_
                                     _%$%hd426096426187%_
                                     _%$%tl426097426189%_
                                     _%$%e426098426192%_
                                     _%$%hd426099426195%_
                                     _%$%tl426100426197%_
                                     _%$%e426101426200%_
                                     _%$%hd426102426203%_
                                     _%$%tl426103426205%_
                                     _%__splice436625436626%_
                                     _%$%target426104426208%_
                                     _%$%tl426106426210%_)
                                    (_%__kont436629436630%_))))
                            (_%__kont436629436630%_))))
                    (_%__kont436629436630%_))
                (_%__kont436629436630%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont436629436630%_))))
                                            (_%__kont436629436630%_))))
                                    (_%__kont436629436630%_))
                                (_%__kont436629436630%_))))
                        (_%__kont436629436630%_))))
                (_%__kont436629436630%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont436629436630%_))))
                                        (_%__kont436629436630%_))
                                    (_%__kont436629436630%_))))
                             (_%__match436702436703%_
                              (lambda (_%$%e426066426318%_
                                       _%$%hd426067426321%_
                                       _%$%tl426068426323%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd426067426321%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426068426323%_))
                                        (let ((_%$%e426069426326%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426068426323%_))))
                                          (let ((_%$%tl426071426331%_
                                                 (##cdr _%$%e426069426326%_))
                                                (_%$%hd426070426329%_
                                                 (##car _%$%e426069426326%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl426071426331%_))
                                                (let ((_%$%e426072426334%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl426071426331%_))))
                                                  (let ((_%$%tl426074426339%_
                                                         (##cdr _%$%e426072426334%_))
                                                        (_%$%hd426073426337%_
                                                         (##car _%$%e426072426334%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl426074426339%_))
                                                        (_%__kont436621436622%_
                                                         _%$%hd426073426337%_)
                                                        (_%__kont436629436630%_))))
                                                (_%__kont436629436630%_))))
                                        (_%__kont436629436630%_))
                                    (_%__match436726436727%_
                                     _%$%e426066426318%_
                                     _%$%hd426067426321%_
                                     _%$%tl426068426323%_))))
                             (_%__match436668436669%_
                              (lambda (_%$%e426053426360%_
                                       _%$%hd426054426363%_
                                       _%$%tl426055426365%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd426054426363%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl426055426365%_))
                                        (let ((_%$%e426056426368%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl426055426365%_))))
                                          (let ((_%$%tl426058426373%_
                                                 (##cdr _%$%e426056426368%_))
                                                (_%$%hd426057426371%_
                                                 (##car _%$%e426056426368%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd426057426371%_))
                                                (let ((_%$%e426059426376%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd426057426371%_))))
                                                  (let ((_%$%tl426061426381%_
                                                         (##cdr _%$%e426059426376%_))
                                                        (_%$%hd426060426379%_
                                                         (##car _%$%e426059426376%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd426060426379%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd426060426379%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl426061426381%_))
                        (let ((_%$%e426062426384%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl426061426381%_))))
                          (let ((_%$%tl426064426389%_
                                 (##cdr _%$%e426062426384%_))
                                (_%$%hd426063426387%_
                                 (##car _%$%e426062426384%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl426064426389%_))
                                (_%__kont436619436620%_ _%$%hd426063426387%_)
                                (_%__kont436629436630%_))))
                        (_%__kont436629436630%_))
                    (_%__kont436629436630%_))
                (_%__kont436629436630%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont436629436630%_))))
                                        (_%__kont436629436630%_))
                                    (_%__match436702436703%_
                                     _%$%e426053426360%_
                                     _%$%hd426054426363%_
                                     _%$%tl426055426365%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx436615436616%_))
                            (let ((_%$%e426040426412%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx436615436616%_))))
                              (let ((_%$%tl426042426417%_
                                     (##cdr _%$%e426040426412%_))
                                    (_%$%hd426041426415%_
                                     (##car _%$%e426040426412%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd426041426415%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd426041426415%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl426042426417%_))
                                            (let ((_%$%e426043426420%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl426042426417%_))))
                                              (let ((_%$%tl426045426425%_
                                                     (##cdr _%$%e426043426420%_))
                                                    (_%$%hd426044426423%_
                                                     (##car _%$%e426043426420%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl426045426425%_))
                                                    (let ((_%$%e426046426428%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl426045426425%_))))
                                                      (let ((_%$%tl426048426433%_
                                                             (##cdr _%$%e426046426428%_))
                                                            (_%$%hd426047426431%_
                                                             (##car _%$%e426046426428%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl426048426433%_))
                                                            (let ((_%$%e426049426436%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl426048426433%_))))
                      (let ((_%$%tl426051426441%_ (##cdr _%$%e426049426436%_))
                            (_%$%hd426050426439%_ (##car _%$%e426049426436%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl426051426441%_))
                            (_%__kont436617436618%_
                             _%$%hd426050426439%_
                             _%$%hd426047426431%_
                             _%$%hd426044426423%_)
                            (_%__kont436629436630%_))))
                    (_%__kont436629436630%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont436629436630%_))))
                                            (_%__kont436629436630%_))
                                        (_%__match436668436669%_
                                         _%$%e426040426412%_
                                         _%$%hd426041426415%_
                                         _%$%tl426042426417%_))
                                    (_%__kont436629436630%_))))
                            (_%__kont436629436630%_))))))))
        (let* ((_%$%block425875425888%_ _%block425871%_)
               (_%$%E425877425892%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%block425875425888%_
                           '([_ _ kont assert . maybe-bind])))
                  '#!void))
               (_%$%K425878426003%_
                (lambda (_%maybe-bind425895%_ _%assert425896%_ _%kont425897%_)
                  (let* ((_%$%g425899425925%_
                          (lambda (_%$%g425900425922%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g425900425922%_))))
                         (_%$%g425898426000%_
                          (lambda (_%$%g425900425928%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g425900425928%_))
                                (let ((_%$%e425903425930%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g425900425928%_))))
                                  (let ((_%$%hd425904425933%_
                                         (##car _%$%e425903425930%_))
                                        (_%$%tl425905425935%_
                                         (##cdr _%$%e425903425930%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd425904425933%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd425904425933%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425905425935%_))
                                                (let ((_%$%e425906425938%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425905425935%_))))
                                                  (let ((_%$%hd425907425941%_
                                                         (##car _%$%e425906425938%_))
                                                        (_%$%tl425908425943%_
                                                         (##cdr _%$%e425906425938%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd425907425941%_))
                                                        (let ((_g437679_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd425907425941%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target425909425946%_ (##values-ref _g437679_ 0))
                          (_%$%tl425911425948%_ (##values-ref _g437679_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl425911425948%_))
                          (letrec ((_%$%loop425912425951%_
                                    (lambda (_%$%hd425910425954%_
                                             _%$%id425916425956%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd425910425954%_))
                                          (let ((_%$%e425913425958%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd425910425954%_))))
                                            (let ((_%$%lp-hd425914425961%_
                                                   (##car _%$%e425913425958%_))
                                                  (_%$%lp-tl425915425963%_
                                                   (##cdr _%$%e425913425958%_)))
                                              (let ((__tmp437680
                                                     (cons _%$%lp-hd425914425961%_
                                                           _%$%id425916425956%_)))
                                                (declare (not safe))
                                                (_%$%loop425912425951%_
                                                 _%$%lp-tl425915425963%_
                                                 __tmp437680))))
                                          (let ((_%$%id425917425966%_
                                                 (reverse _%$%id425916425956%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425908425943%_))
                                                (let ((_%$%e425918425968%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425908425943%_))))
                                                  (let ((_%$%hd425919425971%_
                                                         (##car _%$%e425918425968%_))
                                                        (_%$%tl425920425973%_
                                                         (##cdr _%$%e425918425968%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl425920425973%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%assert-restart425874%_
                                                           _%$%hd425919425971%_
                                                           _%assert425896%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g425899425925%_
                                                           _%$%g425900425928%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425899425925%_
                                                   _%$%g425900425928%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop425912425951%_
                               _%$%target425909425946%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g425899425925%_ _%$%g425900425928%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g425899425925%_ _%$%g425900425928%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425899425925%_
                                                   _%$%g425900425928%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425899425925%_
                                               _%$%g425900425928%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425899425925%_
                                           _%$%g425900425928%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425899425925%_
                                   _%$%g425900425928%_))))))
                    (declare (not safe))
                    (_%$%g425898426000%_ _%kont425897%_)))))
          (if (pair? _%$%block425875425888%_)
              (let ((_%$%tl425880426006%_ (##cdr _%$%block425875425888%_)))
                (if (pair? _%$%tl425880426006%_)
                    (let ((_%$%tl425882426009%_ (##cdr _%$%tl425880426006%_)))
                      (if (pair? _%$%tl425882426009%_)
                          (let ((_%$%hd425883426012%_
                                 (##car _%$%tl425882426009%_))
                                (_%$%tl425884426014%_
                                 (##cdr _%$%tl425882426009%_)))
                            (let ((_%kont426017%_ _%$%hd425883426012%_))
                              (if (pair? _%$%tl425884426014%_)
                                  (let ((_%$%hd425885426019%_
                                         (##car _%$%tl425884426014%_))
                                        (_%$%tl425886426021%_
                                         (##cdr _%$%tl425884426014%_)))
                                    (let* ((_%assert426024%_
                                            _%$%hd425885426019%_)
                                           (_%maybe-bind426026%_
                                            _%$%tl425886426021%_))
                                      (declare (not safe))
                                      (_%$%K425878426003%_
                                       _%maybe-bind426026%_
                                       _%assert426024%_
                                       _%kont426017%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E425877425892%_)))))
                          (let () (declare (not safe)) (_%$%E425877425892%_))))
                    (let () (declare (not safe)) (_%$%E425877425892%_))))
              (let () (declare (not safe)) (_%$%E425877425892%_)))))))
  (define gxc#optimize-syntax-case
    (lambda (_%stx425503%_)
      (let* ((_%$%g425505425535%_
              (lambda (_%$%g425506425532%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g425506425532%_))))
             (_%$%g425504425868%_
              (lambda (_%$%g425506425538%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g425506425538%_))
                    (let ((_%$%e425510425540%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g425506425538%_))))
                      (let ((_%$%hd425511425543%_ (##car _%$%e425510425540%_))
                            (_%$%tl425512425545%_ (##cdr _%$%e425510425540%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd425511425543%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#let-values
                                   _%$%hd425511425543%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl425512425545%_))
                                    (let ((_%$%e425513425548%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl425512425545%_))))
                                      (let ((_%$%hd425514425551%_
                                             (##car _%$%e425513425548%_))
                                            (_%$%tl425515425553%_
                                             (##cdr _%$%e425513425548%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd425514425551%_))
                                            (let ((_%$%e425516425556%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd425514425551%_))))
                                              (let ((_%$%hd425517425559%_
                                                     (##car _%$%e425516425556%_))
                                                    (_%$%tl425518425561%_
                                                     (##cdr _%$%e425516425556%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd425517425559%_))
                                                    (let ((_%$%e425519425564%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd425517425559%_))))
                                                      (let ((_%$%hd425520425567%_
                                                             (##car _%$%e425519425564%_))
                                                            (_%$%tl425521425569%_
                                                             (##cdr _%$%e425519425564%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd425520425567%_))
                                                            (let ((_%$%e425522425572%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd425520425567%_))))
                      (let ((_%$%hd425523425575%_ (##car _%$%e425522425572%_))
                            (_%$%tl425524425577%_ (##cdr _%$%e425522425572%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl425524425577%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl425521425569%_))
                                (let ((_%$%e425525425580%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl425521425569%_))))
                                  (let ((_%$%hd425526425583%_
                                         (##car _%$%e425525425580%_))
                                        (_%$%tl425527425585%_
                                         (##cdr _%$%e425525425580%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl425527425585%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl425518425561%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl425515425553%_))
                                                (let ((_%$%e425528425588%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl425515425553%_))))
                                                  (let ((_%$%hd425529425591%_
                                                         (##car _%$%e425528425588%_))
                                                        (_%$%tl425530425593%_
                                                         (##cdr _%$%e425528425588%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl425530425593%_))
                                                        (let _%lp425622%_ ((_%body425624%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    _%$%hd425529425591%_)
                                   (_%clauses425625%_ '()))
                  (let* ((_%__stx436787436788%_ _%body425624%_)
                         (_%$%g425628425675%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx436787436788%_)))))
                    (let ((_%__kont436789436790%_
                           (lambda (_%$%g425630425840%_
                                    _%$%g425631425841%_
                                    _%$%g425632425842%_)
                             (let ((__tmp437681
                                    (cons (cons _%$%g425632425842%_
                                                (let ()
                                                  (##fast-call
                                                   gxc#compile-e__0
                                                   _%$%g425631425841%_)))
                                          _%clauses425625%_)))
                               (declare (not safe))
                               (_%lp425622%_
                                _%$%g425630425840%_
                                __tmp437681))))
                          (_%__kont436791436792%_
                           (lambda (_%$%g425654425720%_ _%$%g425655425721%_)
                             (let ((_%$e425742%_ (length _%clauses425625%_)))
                               (if (eq? '0 _%$e425742%_)
                                   (let ((__tmp437682
                                          (cons '%#let-values
                                                (cons (cons (cons (cons _%$%hd425523425575%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                '())
                          (cons _%$%hd425526425583%_ '()))
                    '())
              (cons (let () (##fast-call gxc#compile-e__0 _%body425624%_))
                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp437682
                                      _%stx425503%_))
                                   (if (eq? '1 _%$e425742%_)
                                       (let* ((_%$%clauses425744425753%_
                                               _%clauses425625%_)
                                              (_%$%E425746425756%_
                                               (lambda ()
                                                 (let ()
                                                   (declare (not safe))
                                                   (error '"No clause matching"
                                                          _%$%clauses425744425753%_
                                                          '([[clause
                                                              .
                                                              clause-lambda]])))
                                                 '#!void))
                                              (_%$%K425747425762%_
                                               (lambda (_%clause-lambda425759%_
                                                        _%clause425760%_)
                                                 (let ((__tmp437683
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd425523425575%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons _%$%hd425526425583%_ '()))
                                  '())
                            (cons (cons '%#let-values
                                        (cons (cons (cons (cons _%clause425760%_
                                                                '())
                                                          (cons _%clause-lambda425759%_
                                                                '()))
                                                    '())
                                              (cons (let ()
                                                      (##fast-call
                                                       gxc#compile-e__0
                                                       _%body425624%_))
                                                    '())))
                                  '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp437683
                                                    _%stx425503%_)))))
                                         (if (pair? _%$%clauses425744425753%_)
                                             (let ((_%$%hd425748425765%_
                                                    (##car _%$%clauses425744425753%_))
                                                   (_%$%tl425749425767%_
                                                    (##cdr _%$%clauses425744425753%_)))
                                               (if (pair? _%$%hd425748425765%_)
                                                   (let ((_%$%hd425750425770%_
                                                          (##car _%$%hd425748425765%_))
                                                         (_%$%tl425751425772%_
                                                          (##cdr _%$%hd425748425765%_)))
                                                     (let* ((_%clause425775%_
                                                             _%$%hd425750425770%_)
                                                            (_%clause-lambda425777%_
                                                             _%$%tl425751425772%_))
                                                       (if (null? _%$%tl425749425767%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%K425747425762%_
                                                              _%clause-lambda425777%_
                                                              _%clause425775%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%$%E425746425756%_)))))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%E425746425756%_))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%E425746425756%_))))
                                       (gxc#optimize-syntax-case-body
                                        _%stx425503%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-e__0
                                           _%$%g425654425720%_))
                                        (cons _%$%hd425523425575%_
                                              _%$%hd425526425583%_)
                                        _%clauses425625%_)))))))
                      (let ((_%__match436854436855%_
                             (lambda (_%$%e425656425680%_
                                      _%$%hd425657425683%_
                                      _%$%tl425658425685%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#call
                                      _%$%hd425657425683%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl425658425685%_))
                                       (let ((_%$%e425659425688%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl425658425685%_))))
                                         (let ((_%$%tl425661425693%_
                                                (##cdr _%$%e425659425688%_))
                                               (_%$%hd425660425691%_
                                                (##car _%$%e425659425688%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd425660425691%_))
                                               (let ((_%$%e425662425696%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd425660425691%_))))
                                                 (let ((_%$%tl425664425701%_
                                                        (##cdr _%$%e425662425696%_))
                                                       (_%$%hd425663425699%_
                                                        (##car _%$%e425662425696%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd425663425699%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#ref
                                                              _%$%hd425663425699%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl425664425701%_))
                       (let ((_%$%e425665425704%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl425664425701%_))))
                         (let ((_%$%tl425667425709%_
                                (##cdr _%$%e425665425704%_))
                               (_%$%hd425666425707%_
                                (##car _%$%e425665425704%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl425667425709%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl425661425693%_))
                                   (let ((_%$%e425668425712%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl425661425693%_))))
                                     (let ((_%$%tl425670425717%_
                                            (##cdr _%$%e425668425712%_))
                                           (_%$%hd425669425715%_
                                            (##car _%$%e425668425712%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl425670425717%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%__kont436791436792%_
                                              _%$%hd425669425715%_
                                              _%$%hd425666425707%_))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g425628425675%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425628425675%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g425628425675%_)))))
                       (let () (declare (not safe)) (_%$%g425628425675%_)))
                   (let () (declare (not safe)) (_%$%g425628425675%_)))
               (let () (declare (not safe)) (_%$%g425628425675%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g425628425675%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g425628425675%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g425628425675%_))))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx436787436788%_))
                            (let ((_%$%e425633425784%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx436787436788%_))))
                              (let ((_%$%tl425635425789%_
                                     (##cdr _%$%e425633425784%_))
                                    (_%$%hd425634425787%_
                                     (##car _%$%e425633425784%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd425634425787%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#let-values
                                           _%$%hd425634425787%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl425635425789%_))
                                            (let ((_%$%e425636425792%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl425635425789%_))))
                                              (let ((_%$%tl425638425797%_
                                                     (##cdr _%$%e425636425792%_))
                                                    (_%$%hd425637425795%_
                                                     (##car _%$%e425636425792%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd425637425795%_))
                                                    (let ((_%$%e425639425800%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd425637425795%_))))
                                                      (let ((_%$%tl425641425805%_
                                                             (##cdr _%$%e425639425800%_))
                                                            (_%$%hd425640425803%_
                                                             (##car _%$%e425639425800%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd425640425803%_))
                                                            (let ((_%$%e425642425808%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd425640425803%_))))
                      (let ((_%$%tl425644425813%_ (##cdr _%$%e425642425808%_))
                            (_%$%hd425643425811%_ (##car _%$%e425642425808%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd425643425811%_))
                            (let ((_%$%e425645425816%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd425643425811%_))))
                              (let ((_%$%tl425647425821%_
                                     (##cdr _%$%e425645425816%_))
                                    (_%$%hd425646425819%_
                                     (##car _%$%e425645425816%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl425647425821%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl425644425813%_))
                                        (let ((_%$%e425648425824%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl425644425813%_))))
                                          (let ((_%$%tl425650425829%_
                                                 (##cdr _%$%e425648425824%_))
                                                (_%$%hd425649425827%_
                                                 (##car _%$%e425648425824%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl425650425829%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl425641425805%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl425638425797%_))
                                                        (let ((_%$%e425651425832%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl425638425797%_))))
                  (let ((_%$%tl425653425837%_ (##cdr _%$%e425651425832%_))
                        (_%$%hd425652425835%_ (##car _%$%e425651425832%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl425653425837%_))
                        (let ()
                          (declare (not safe))
                          (_%__kont436789436790%_
                           _%$%hd425652425835%_
                           _%$%hd425649425827%_
                           _%$%hd425646425819%_))
                        (let () (declare (not safe)) (_%$%g425628425675%_)))))
                (let () (declare (not safe)) (_%$%g425628425675%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425628425675%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425628425675%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425628425675%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425628425675%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425628425675%_)))))
                    (let () (declare (not safe)) (_%$%g425628425675%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425628425675%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425628425675%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__match436854436855%_
                                           _%$%e425633425784%_
                                           _%$%hd425634425787%_
                                           _%$%tl425635425789%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425628425675%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g425628425675%_)))))))
                (let ()
                  (declare (not safe))
                  (_%$%g425505425535%_ _%$%g425506425538%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g425505425535%_
                                                   _%$%g425506425538%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425505425535%_
                                               _%$%g425506425538%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g425505425535%_
                                           _%$%g425506425538%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425505425535%_ _%$%g425506425538%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g425505425535%_ _%$%g425506425538%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425505425535%_ _%$%g425506425538%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g425505425535%_
                                                       _%$%g425506425538%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g425505425535%_
                                               _%$%g425506425538%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g425505425535%_
                                       _%$%g425506425538%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g425505425535%_ _%$%g425506425538%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g425505425535%_ _%$%g425506425538%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g425505425535%_ _%$%g425506425538%_))))))
        (declare (not safe))
        (_%$%g425504425868%_ _%stx425503%_))))
  (define gxc#optimize-syntax-case-body
    (lambda (_%stx425431%_ _%expr425432%_ _%negation425433%_ _%clauses425434%_)
      (letrec ((_%normalize425436%_
                (lambda (_%clauses425464%_)
                  (let* ((_%$%clauses425465425474%_ _%clauses425464%_)
                         (_%$%E425467425477%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (error '"No clause matching"
                                     _%$%clauses425465425474%_
                                     '([[id . kont] . rest])))
                            '#!void))
                         (_%$%K425468425484%_
                          (lambda (_%rest425480%_ _%kont425481%_ _%id425482%_)
                            (cons (cons '#f _%kont425481%_) _%rest425480%_))))
                    (if (pair? _%$%clauses425465425474%_)
                        (let ((_%$%hd425469425487%_
                               (##car _%$%clauses425465425474%_))
                              (_%$%tl425470425489%_
                               (##cdr _%$%clauses425465425474%_)))
                          (if (pair? _%$%hd425469425487%_)
                              (let ((_%$%hd425471425492%_
                                     (##car _%$%hd425469425487%_))
                                    (_%$%tl425472425494%_
                                     (##cdr _%$%hd425469425487%_)))
                                (let* ((_%id425497%_ _%$%hd425471425492%_)
                                       (_%kont425499%_ _%$%tl425472425494%_)
                                       (_%rest425501%_ _%$%tl425470425489%_))
                                  (declare (not safe))
                                  (_%$%K425468425484%_
                                   _%rest425501%_
                                   _%kont425499%_
                                   _%id425497%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%E425467425477%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%E425467425477%_)))))))
        (let ((__tmp437685
               (lambda ()
                 (let* ((_%id425439%_
                         (let ((__tmp437686 (##gensym '__stx)))
                           (##fast-call make-symbol__0 __tmp437686)))
                        (_%id425441%_
                         (let ()
                           (##fast-call gx#core-quote-syntax__0 _%id425439%_)))
                        (_%_425443%_
                         (let ()
                           (##fast-call
                            gxc#compile-bind-runtime!
                            _%id425441%_)))
                        (_g437687_
                         (gxc#optimize-syntax-case-clauses
                          _%clauses425434%_
                          (car _%negation425433%_))))
                   (begin
                     #!void
                     (let ((_%clauses425445%_ (##values-ref _g437687_ 0))
                           (_%konts425446%_ (##values-ref _g437687_ 1)))
                       (let* ((_%clauses425455%_
                               (map (lambda (_%$%g425447425450%_
                                             _%$%g425448425452%_)
                                      (gxc#optimize-syntax-case-closure
                                       _%$%g425447425450%_
                                       _%$%g425448425452%_
                                       _%id425441%_))
                                    _%clauses425445%_
                                    (append (map car (cdr _%clauses425445%_))
                                            (cons (car _%negation425433%_)
                                                  '()))))
                              (_%clauses425457%_
                               (let ()
                                 (declare (not safe))
                                 (_%normalize425436%_ _%clauses425455%_)))
                              (_%negation425459%_
                               (gxc#optimize-syntax-case-closure
                                _%negation425433%_
                                '#f
                                _%id425441%_))
                              (_%body425461%_
                               (gxc#optimize-match-body
                                _%stx425431%_
                                _%negation425459%_
                                _%clauses425457%_
                                _%konts425446%_))
                              (__tmp437688
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id425441%_ '())
                                                       (cons _%expr425432%_
                                                             '()))
                                                 '())
                                           (cons _%body425461%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp437688
                          _%stx425431%_)))))))
              (__tmp437684
               (let ((__obj437539
                      (##structure gx#local-context::t '#f '#f '#f '#f '#f)))
                 (let () (##fast-call gx#local-context:::init!__0 __obj437539))
                 __obj437539)))
          (##fast-call
           call-with-parameters__1
           __tmp437685
           gx#current-expander-context
           __tmp437684)))))
  (define gxc#optimize-syntax-case-clauses
    (lambda (_%clauses424194%_ _%negation-id424195%_)
      (letrec ((_%xform-e424197%_
                (lambda (_%expr424579%_
                         _%kont-id424580%_
                         _%kont-box424581%_
                         _%negation-id424582%_)
                  (let* ((_%__stx436989436990%_ _%expr424579%_)
                         (_%$%g424588424721%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx436989436990%_)))))
                    (let ((_%__kont436991436992%_
                           (lambda (_%$%g424590425407%_
                                    _%$%g424591425408%_
                                    _%$%g424592425409%_)
                             (let ((_%K425426%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e424197%_
                                       _%$%g424591425408%_
                                       _%kont-id424580%_
                                       _%kont-box424581%_
                                       _%negation-id424582%_))))
                               (cons '%#if
                                     (cons _%$%g424592425409%_
                                           (cons _%K425426%_
                                                 (cons _%$%g424590425407%_
                                                       '())))))))
                          (_%__kont436993436994%_
                           (lambda (_%$%g424605425322%_
                                    _%$%g424606425323%_
                                    _%$%g424607425324%_
                                    _%$%g424608425325%_
                                    _%$%g424609425326%_)
                             (let* ((_%id425361%_
                                     (let ((__tmp437689 (##gensym '__splice)))
                                       (##fast-call
                                        make-symbol__0
                                        __tmp437689)))
                                    (_%id425363%_
                                     (let ()
                                       (##fast-call
                                        gx#core-quote-syntax__0
                                        _%id425361%_)))
                                    (_%_425365%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-bind-runtime!
                                        _%id425363%_)))
                                    (_%body425367%_
                                     (let ()
                                       (declare (not safe))
                                       (_%xform-e424197%_
                                        _%$%g424605425322%_
                                        _%kont-id424580%_
                                        _%kont-box424581%_
                                        _%negation-id424582%_))))
                               (cons '%#let-values
                                     (cons (cons (cons (cons _%id425363%_ '())
                                                       (cons (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#call))
                           (cons (cons (let ()
                                         (##fast-call
                                          gx#datum->syntax__0
                                          '#f
                                          '%#ref))
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                'gx#syntax-split-splice->vector))
                                             '()))
                                 _%$%g424606425323%_))
                     '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '())
                                           (cons (cons '%#let-values
                                                       (cons (cons (cons (cons _%$%g424609425326%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                       '())
                                 (cons (cons '%#call
                                             (cons '(%#ref ##vector-ref)
                                                   (cons (cons '%#ref
                                                               (cons _%id425363%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '()))
                 (cons '(%#quote 0) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                       '()))
                           (cons (cons (cons _%$%g424608425325%_ '())
                                       (cons (cons '%#call
                                                   (cons '(%#ref ##vector-ref)
                                                         (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%id425363%_ '()))
                       (cons '(%#quote 1) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '()))
                                 '()))
                     (cons _%body425367%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '()))))))
                          (_%__kont436995436996%_
                           (lambda (_%$%g424646425204%_ _%$%g424647425205%_)
                             (let ((_%body425219%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-e424197%_
                                       _%$%g424646425204%_
                                       _%kont-id424580%_
                                       _%kont-box424581%_
                                       _%negation-id424582%_))))
                               (cons '%#let-values
                                     (cons _%$%g424647425205%_
                                           (cons _%body425219%_ '()))))))
                          (_%__kont436997436998%_
                           (lambda (_%$%g424657425148%_
                                    _%$%g424658425149%_
                                    _%$%g424659425150%_)
                             (let ((_%lambda-expr425173%_
                                    (let ()
                                      (declare (not safe))
                                      (_%xform-loop-e424198%_
                                       _%$%g424658425149%_
                                       _%kont-id424580%_
                                       _%kont-box424581%_
                                       _%negation-id424582%_))))
                               (cons '%#letrec-values
                                     (cons (cons (cons (cons _%$%g424659425150%_
                                                             '())
                                                       (cons _%lambda-expr425173%_
                                                             '()))
                                                 '())
                                           (cons _%$%g424657425148%_ '()))))))
                          (_%__kont436999437000%_
                           (lambda (_%$%g424681424810%_
                                    _%$%g424682424811%_
                                    _%$%g424683424812%_)
                             (let* ((_%__stx436891436892%_ _%$%g424682424811%_)
                                    (_%$%g424841424884%_
                                     (lambda ()
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%__stx436891436892%_)))))
                               (let ((_%__kont436893436894%_
                                      (lambda (_%$%g424843425000%_
                                               _%$%g424844425001%_
                                               _%$%g424845425002%_
                                               _%$%g424846425003%_)
                                        (let ((_%kont425044%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp437690
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g425036425039%_ _%$%g425037425041%_)
                            (cons _%$%g425036425039%_ _%$%g425037425041%_))))
                     (##fast-call
                      foldr__0
                      __tmp437690
                      '()
                      _%$%g424683424812%_))
                   (cons _%$%g424845425002%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box424581%_
                                           _%kont425044%_)
                                          (let* ((_%kont-args425055%_
                                                  (map (lambda (_%id425046%_)
                                                         (cons '%#ref
                                                               (cons _%id425046%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             '())))
               (let ((__tmp437691
                      (lambda (_%$%g425047425050%_ _%$%g425048425052%_)
                        (cons _%$%g425047425050%_ _%$%g425048425052%_))))
                 (##fast-call foldr__0 __tmp437691 '() _%$%g424683424812%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%body425057%_
                                                  (cons '%#if
                                                        (cons _%$%g424846425003%_
                                                              (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons '%#ref
                                              (cons _%kont-id424580%_ '()))
                                        _%kont-args425055%_))
                            (cons (cons (let ()
                                          (##fast-call
                                           gx#datum->syntax__0
                                           '#f
                                           '%#call))
                                        (cons (cons (let ()
                                                      (##fast-call
                                                       gx#datum->syntax__0
                                                       '#f
                                                       '%#ref))
                                                    (cons _%$%g424844425001%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g424843425000%_
                                                                '()))
                                                    '())))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            (if (null? (let ((__tmp437692
                                                              (lambda (_%$%g425059425062%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g425060425064%_)
                        (cons _%$%g425059425062%_ _%$%g425060425064%_))))
                 (##fast-call foldr__0 __tmp437692 '() _%$%g424683424812%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%body425057%_
                                                (cons '%#let-values
                                                      (cons (map (lambda (_%id425067%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  _%arg425068%_)
                           (cons (cons _%id425067%_ '())
                                 (cons _%arg425068%_ '())))
                         (let ((__tmp437693
                                (lambda (_%$%g425069425072%_
                                         _%$%g425070425074%_)
                                  (cons _%$%g425069425072%_
                                        _%$%g425070425074%_))))
                           (##fast-call
                            foldr__0
                            __tmp437693
                            '()
                            _%$%g424683424812%_))
                         (let ((__tmp437694
                                (lambda (_%$%g425076425079%_
                                         _%$%g425077425081%_)
                                  (cons _%$%g425076425079%_
                                        _%$%g425077425081%_))))
                           (##fast-call
                            foldr__0
                            __tmp437694
                            '()
                            _%$%g424681424810%_)))
                    (cons _%body425057%_ '()))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (_%__kont436895436896%_
                                      (lambda ()
                                        (let ((_%kont424898%_
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#lambda))
                                                     (cons (let ((__tmp437695
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (lambda (_%$%g424890424893%_ _%$%g424891424895%_)
                            (cons _%$%g424890424893%_ _%$%g424891424895%_))))
                     (##fast-call
                      foldr__0
                      __tmp437695
                      '()
                      _%$%g424683424812%_))
                   (cons _%$%g424682424811%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (set-box!
                                           _%kont-box424581%_
                                           _%kont424898%_)
                                          (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%kont-id424580%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              (let ((__tmp437696
                     (lambda (_%$%g424899424902%_ _%$%g424900424904%_)
                       (cons _%$%g424899424902%_ _%$%g424900424904%_))))
                (##fast-call
                 foldr__0
                 __tmp437696
                 '()
                 _%$%g424681424810%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ((_%__match436986436987%_
                                        (lambda (_%$%e424847424912%_
                                                 _%$%hd424848424915%_
                                                 _%$%tl424849424917%_
                                                 _%$%e424850424920%_
                                                 _%$%hd424851424923%_
                                                 _%$%tl424852424925%_
                                                 _%$%e424853424928%_
                                                 _%$%hd424854424931%_
                                                 _%$%tl424855424933%_
                                                 _%$%e424856424936%_
                                                 _%$%hd424857424939%_
                                                 _%$%tl424858424941%_
                                                 _%$%e424859424944%_
                                                 _%$%hd424860424947%_
                                                 _%$%tl424861424949%_
                                                 _%$%e424862424952%_
                                                 _%$%hd424863424955%_
                                                 _%$%tl424864424957%_
                                                 _%$%e424865424960%_
                                                 _%$%hd424866424963%_
                                                 _%$%tl424867424965%_
                                                 _%$%e424868424968%_
                                                 _%$%hd424869424971%_
                                                 _%$%tl424870424973%_
                                                 _%$%e424871424976%_
                                                 _%$%hd424872424979%_
                                                 _%$%tl424873424981%_
                                                 _%$%e424874424984%_
                                                 _%$%hd424875424987%_
                                                 _%$%tl424876424989%_
                                                 _%$%e424877424992%_
                                                 _%$%hd424878424995%_
                                                 _%$%tl424879424997%_)
                                          (let ((_%$%g424843425000%_
                                                 _%$%hd424878424995%_)
                                                (_%$%g424844425001%_
                                                 _%$%hd424869424971%_)
                                                (_%$%g424845425002%_
                                                 _%$%hd424854424931%_)
                                                (_%$%g424846425003%_
                                                 _%$%hd424851424923%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gxc#compile-free-identifier=?
                                                   _%$%g424844425001%_
                                                   _%negation-id424582%_))
                                                (_%__kont436893436894%_
                                                 _%$%g424843425000%_
                                                 _%$%g424844425001%_
                                                 _%$%g424845425002%_
                                                 _%$%g424846425003%_)
                                                (_%__kont436895436896%_))))))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%__stx436891436892%_))
                                       (let ((_%$%e424847424912%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%__stx436891436892%_))))
                                         (let ((_%$%tl424849424917%_
                                                (##cdr _%$%e424847424912%_))
                                               (_%$%hd424848424915%_
                                                (##car _%$%e424847424912%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd424848424915%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#if
                                                      _%$%hd424848424915%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl424849424917%_))
                                                       (let ((_%$%e424850424920%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl424849424917%_))))
                 (let ((_%$%tl424852424925%_ (##cdr _%$%e424850424920%_))
                       (_%$%hd424851424923%_ (##car _%$%e424850424920%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%tl424852424925%_))
                       (let ((_%$%e424853424928%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl424852424925%_))))
                         (let ((_%$%tl424855424933%_
                                (##cdr _%$%e424853424928%_))
                               (_%$%hd424854424931%_
                                (##car _%$%e424853424928%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl424855424933%_))
                               (let ((_%$%e424856424936%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl424855424933%_))))
                                 (let ((_%$%tl424858424941%_
                                        (##cdr _%$%e424856424936%_))
                                       (_%$%hd424857424939%_
                                        (##car _%$%e424856424936%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd424857424939%_))
                                       (let ((_%$%e424859424944%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd424857424939%_))))
                                         (let ((_%$%tl424861424949%_
                                                (##cdr _%$%e424859424944%_))
                                               (_%$%hd424860424947%_
                                                (##car _%$%e424859424944%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd424860424947%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#call
                                                      _%$%hd424860424947%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl424861424949%_))
                                                       (let ((_%$%e424862424952%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl424861424949%_))))
                 (let ((_%$%tl424864424957%_ (##cdr _%$%e424862424952%_))
                       (_%$%hd424863424955%_ (##car _%$%e424862424952%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd424863424955%_))
                       (let ((_%$%e424865424960%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd424863424955%_))))
                         (let ((_%$%tl424867424965%_
                                (##cdr _%$%e424865424960%_))
                               (_%$%hd424866424963%_
                                (##car _%$%e424865424960%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd424866424963%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#ref
                                      _%$%hd424866424963%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl424867424965%_))
                                       (let ((_%$%e424868424968%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl424867424965%_))))
                                         (let ((_%$%tl424870424973%_
                                                (##cdr _%$%e424868424968%_))
                                               (_%$%hd424869424971%_
                                                (##car _%$%e424868424968%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl424870424973%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl424864424957%_))
                                                   (let ((_%$%e424871424976%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl424864424957%_))))
                                                     (let ((_%$%tl424873424981%_
                                                            (##cdr _%$%e424871424976%_))
                                                           (_%$%hd424872424979%_
                                                            (##car _%$%e424871424976%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd424872424979%_))
                                                           (let ((_%$%e424874424984%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd424872424979%_))))
                     (let ((_%$%tl424876424989%_ (##cdr _%$%e424874424984%_))
                           (_%$%hd424875424987%_ (##car _%$%e424874424984%_)))
                       (if (let ()
                             (##fast-call gx#identifier? _%$%hd424875424987%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-eq?
                                  '%#ref
                                  _%$%hd424875424987%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%tl424876424989%_))
                                   (let ((_%$%e424877424992%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%tl424876424989%_))))
                                     (let ((_%$%tl424879424997%_
                                            (##cdr _%$%e424877424992%_))
                                           (_%$%hd424878424995%_
                                            (##car _%$%e424877424992%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl424879424997%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl424873424981%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl424858424941%_))
                                                   (_%__match436986436987%_
                                                    _%$%e424847424912%_
                                                    _%$%hd424848424915%_
                                                    _%$%tl424849424917%_
                                                    _%$%e424850424920%_
                                                    _%$%hd424851424923%_
                                                    _%$%tl424852424925%_
                                                    _%$%e424853424928%_
                                                    _%$%hd424854424931%_
                                                    _%$%tl424855424933%_
                                                    _%$%e424856424936%_
                                                    _%$%hd424857424939%_
                                                    _%$%tl424858424941%_
                                                    _%$%e424859424944%_
                                                    _%$%hd424860424947%_
                                                    _%$%tl424861424949%_
                                                    _%$%e424862424952%_
                                                    _%$%hd424863424955%_
                                                    _%$%tl424864424957%_
                                                    _%$%e424865424960%_
                                                    _%$%hd424866424963%_
                                                    _%$%tl424867424965%_
                                                    _%$%e424868424968%_
                                                    _%$%hd424869424971%_
                                                    _%$%tl424870424973%_
                                                    _%$%e424871424976%_
                                                    _%$%hd424872424979%_
                                                    _%$%tl424873424981%_
                                                    _%$%e424874424984%_
                                                    _%$%hd424875424987%_
                                                    _%$%tl424876424989%_
                                                    _%$%e424877424992%_
                                                    _%$%hd424878424995%_
                                                    _%$%tl424879424997%_)
                                                   (_%__kont436895436896%_))
                                               (_%__kont436895436896%_))
                                           (_%__kont436895436896%_))))
                                   (_%__kont436895436896%_))
                               (_%__kont436895436896%_))
                           (_%__kont436895436896%_))))
                   (_%__kont436895436896%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont436895436896%_))
                                               (_%__kont436895436896%_))))
                                       (_%__kont436895436896%_))
                                   (_%__kont436895436896%_))
                               (_%__kont436895436896%_))))
                       (_%__kont436895436896%_))))
               (_%__kont436895436896%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont436895436896%_))
                                               (_%__kont436895436896%_))))
                                       (_%__kont436895436896%_))))
                               (_%__kont436895436896%_))))
                       (_%__kont436895436896%_))))
               (_%__kont436895436896%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont436895436896%_))
                                               (_%__kont436895436896%_))))
                                       (_%__kont436895436896%_))))))))
                      (let* ((_%__match437246437247%_
                              (lambda (_%$%e424684424726%_
                                       _%$%hd424685424729%_
                                       _%$%tl424686424731%_
                                       _%$%e424687424734%_
                                       _%$%hd424688424737%_
                                       _%$%tl424689424739%_
                                       _%$%e424690424742%_
                                       _%$%hd424691424745%_
                                       _%$%tl424692424747%_
                                       _%$%e424693424750%_
                                       _%$%hd424694424753%_
                                       _%$%tl424695424755%_
                                       _%__splice437001437002%_
                                       _%$%target424696424758%_
                                       _%$%tl424698424760%_)
                                (letrec ((_%$%loop424699424763%_
                                          (lambda (_%$%hd424697424766%_
                                                   _%$%id424703424768%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd424697424766%_))
                                                (let ((_%$%e424700424770%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd424697424766%_))))
                                                  (let ((_%$%lp-tl424702424775%_
                                                         (##cdr _%$%e424700424770%_))
                                                        (_%$%lp-hd424701424773%_
                                                         (##car _%$%e424700424770%_)))
                                                    (let ((__tmp437697
                                                           (cons _%$%lp-hd424701424773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id424703424768%_)))
              (declare (not safe))
              (_%$%loop424699424763%_ _%$%lp-tl424702424775%_ __tmp437697))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id424704424778%_
                                                       (reverse _%$%id424703424768%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl424695424755%_))
                                                      (let ((_%$%e424705424780%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl424695424755%_))))
                                                        (let ((_%$%tl424707424785%_
                                                               (##cdr _%$%e424705424780%_))
                                                              (_%$%hd424706424783%_
                                                               (##car _%$%e424705424780%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl424707424785%_))
                      (if (let ()
                            (##fast-call
                             gx#stx-pair/null?
                             _%$%tl424689424739%_))
                          (let ((_%__splice437003437004%_
                                 (let ()
                                   (##fast-call
                                    gx#syntax-split-splice->vector
                                    _%$%tl424689424739%_
                                    '0))))
                            (let ((_%$%tl424710424790%_
                                   (##vector-ref _%__splice437003437004%_ '1))
                                  (_%$%target424708424788%_
                                   (##vector-ref _%__splice437003437004%_ '0)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl424710424790%_))
                                  (letrec ((_%$%loop424711424793%_
                                            (lambda (_%$%hd424709424796%_
                                                     _%$%arg424715424798%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd424709424796%_))
                                                  (let ((_%$%e424712424800%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd424709424796%_))))
                                                    (let ((_%$%lp-tl424714424805%_
                                                           (##cdr _%$%e424712424800%_))
                                                          (_%$%lp-hd424713424803%_
                                                           (##car _%$%e424712424800%_)))
                                                      (let ((__tmp437698
                                                             (cons _%$%lp-hd424713424803%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%arg424715424798%_)))
                (declare (not safe))
                (_%$%loop424711424793%_ _%$%lp-tl424714424805%_ __tmp437698))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((_%$%arg424716424808%_
                                                         (reverse _%$%arg424715424798%_)))
                                                    (_%__kont436999437000%_
                                                     _%$%arg424716424808%_
                                                     _%$%hd424706424783%_
                                                     _%$%id424704424778%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%loop424711424793%_
                                       _%$%target424708424788%_
                                       '())))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g424588424721%_)))))
                          (let () (declare (not safe)) (_%$%g424588424721%_)))
                      (let () (declare (not safe)) (_%$%g424588424721%_)))))
              (let () (declare (not safe)) (_%$%g424588424721%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop424699424763%_
                                     _%$%target424696424758%_
                                     '())))))
                             (_%__match437214437215%_
                              (lambda (_%$%e424684424726%_
                                       _%$%hd424685424729%_
                                       _%$%tl424686424731%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd424685424729%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl424686424731%_))
                                        (let ((_%$%e424687424734%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl424686424731%_))))
                                          (let ((_%$%tl424689424739%_
                                                 (##cdr _%$%e424687424734%_))
                                                (_%$%hd424688424737%_
                                                 (##car _%$%e424687424734%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd424688424737%_))
                                                (let ((_%$%e424690424742%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd424688424737%_))))
                                                  (let ((_%$%tl424692424747%_
                                                         (##cdr _%$%e424690424742%_))
                                                        (_%$%hd424691424745%_
                                                         (##car _%$%e424690424742%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd424691424745%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#lambda
                                                               _%$%hd424691424745%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl424692424747%_))
                        (let ((_%$%e424693424750%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl424692424747%_))))
                          (let ((_%$%tl424695424755%_
                                 (##cdr _%$%e424693424750%_))
                                (_%$%hd424694424753%_
                                 (##car _%$%e424693424750%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair/null?
                                   _%$%hd424694424753%_))
                                (let ((_%__splice437001437002%_
                                       (let ()
                                         (##fast-call
                                          gx#syntax-split-splice->vector
                                          _%$%hd424694424753%_
                                          '0))))
                                  (let ((_%$%tl424698424760%_
                                         (##vector-ref
                                          _%__splice437001437002%_
                                          '1))
                                        (_%$%target424696424758%_
                                         (##vector-ref
                                          _%__splice437001437002%_
                                          '0)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl424698424760%_))
                                        (_%__match437246437247%_
                                         _%$%e424684424726%_
                                         _%$%hd424685424729%_
                                         _%$%tl424686424731%_
                                         _%$%e424687424734%_
                                         _%$%hd424688424737%_
                                         _%$%tl424689424739%_
                                         _%$%e424690424742%_
                                         _%$%hd424691424745%_
                                         _%$%tl424692424747%_
                                         _%$%e424693424750%_
                                         _%$%hd424694424753%_
                                         _%$%tl424695424755%_
                                         _%__splice437001437002%_
                                         _%$%target424696424758%_
                                         _%$%tl424698424760%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424588424721%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g424588424721%_)))))
                        (let () (declare (not safe)) (_%$%g424588424721%_)))
                    (let () (declare (not safe)) (_%$%g424588424721%_)))
                (let () (declare (not safe)) (_%$%g424588424721%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g424588424721%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424588424721%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g424588424721%_)))))
                             (_%__match437160437161%_
                              (lambda (_%$%e424660425092%_
                                       _%$%hd424661425095%_
                                       _%$%tl424662425097%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd424661425095%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl424662425097%_))
                                        (let ((_%$%e424663425100%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl424662425097%_))))
                                          (let ((_%$%tl424665425105%_
                                                 (##cdr _%$%e424663425100%_))
                                                (_%$%hd424664425103%_
                                                 (##car _%$%e424663425100%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd424664425103%_))
                                                (let ((_%$%e424666425108%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd424664425103%_))))
                                                  (let ((_%$%tl424668425113%_
                                                         (##cdr _%$%e424666425108%_))
                                                        (_%$%hd424667425111%_
                                                         (##car _%$%e424666425108%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd424667425111%_))
                                                        (let ((_%$%e424669425116%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd424667425111%_))))
                  (let ((_%$%tl424671425121%_ (##cdr _%$%e424669425116%_))
                        (_%$%hd424670425119%_ (##car _%$%e424669425116%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd424670425119%_))
                        (let ((_%$%e424672425124%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd424670425119%_))))
                          (let ((_%$%tl424674425129%_
                                 (##cdr _%$%e424672425124%_))
                                (_%$%hd424673425127%_
                                 (##car _%$%e424672425124%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl424674425129%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl424671425121%_))
                                    (let ((_%$%e424675425132%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl424671425121%_))))
                                      (let ((_%$%tl424677425137%_
                                             (##cdr _%$%e424675425132%_))
                                            (_%$%hd424676425135%_
                                             (##car _%$%e424675425132%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl424677425137%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl424668425113%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl424665425105%_))
                                                    (let ((_%$%e424678425140%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl424665425105%_))))
                                                      (let ((_%$%tl424680425145%_
                                                             (##cdr _%$%e424678425140%_))
                                                            (_%$%hd424679425143%_
                                                             (##car _%$%e424678425140%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl424680425145%_))
                                                            (_%__kont436997436998%_
                                                             _%$%hd424679425143%_
                                                             _%$%hd424676425135%_
                                                             _%$%hd424673425127%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g424588424721%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g424588424721%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g424588424721%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g424588424721%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g424588424721%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g424588424721%_)))))
                        (let () (declare (not safe)) (_%$%g424588424721%_)))))
                (let () (declare (not safe)) (_%$%g424588424721%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g424588424721%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424588424721%_)))
                                    (_%__match437214437215%_
                                     _%$%e424660425092%_
                                     _%$%hd424661425095%_
                                     _%$%tl424662425097%_))))
                             (_%__match437144437145%_
                              (lambda (_%$%e424648425180%_
                                       _%$%hd424649425183%_
                                       _%$%tl424650425185%_
                                       _%$%e424651425188%_
                                       _%$%hd424652425191%_
                                       _%$%tl424653425193%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl424653425193%_))
                                    (let ((_%$%e424654425196%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl424653425193%_))))
                                      (let ((_%$%tl424656425201%_
                                             (##cdr _%$%e424654425196%_))
                                            (_%$%hd424655425199%_
                                             (##car _%$%e424654425196%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl424656425201%_))
                                            (_%__kont436995436996%_
                                             _%$%hd424655425199%_
                                             _%$%hd424652425191%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g424588424721%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g424588424721%_)))))
                             (_%__match437128437129%_
                              (lambda (_%$%e424610425226%_
                                       _%$%hd424611425229%_
                                       _%$%tl424612425231%_
                                       _%$%e424613425234%_
                                       _%$%hd424614425237%_
                                       _%$%tl424615425239%_
                                       _%$%e424616425242%_
                                       _%$%hd424617425245%_
                                       _%$%tl424618425247%_
                                       _%$%e424619425250%_
                                       _%$%hd424620425253%_
                                       _%$%tl424621425255%_
                                       _%$%e424622425258%_
                                       _%$%hd424623425261%_
                                       _%$%tl424624425263%_
                                       _%$%e424625425266%_
                                       _%$%hd424626425269%_
                                       _%$%tl424627425271%_
                                       _%$%e424628425274%_
                                       _%$%hd424629425277%_
                                       _%$%tl424630425279%_
                                       _%$%e424631425282%_
                                       _%$%hd424632425285%_
                                       _%$%tl424633425287%_
                                       _%$%e424634425290%_
                                       _%$%hd424635425293%_
                                       _%$%tl424636425295%_
                                       _%$%e424637425298%_
                                       _%$%hd424638425301%_
                                       _%$%tl424639425303%_
                                       _%$%e424640425306%_
                                       _%$%hd424641425309%_
                                       _%$%tl424642425311%_
                                       _%$%e424643425314%_
                                       _%$%hd424644425317%_
                                       _%$%tl424645425319%_)
                                (let ((_%$%g424605425322%_
                                       _%$%hd424644425317%_)
                                      (_%$%g424606425323%_
                                       _%$%tl424636425295%_)
                                      (_%$%g424607425324%_
                                       _%$%hd424641425309%_)
                                      (_%$%g424608425325%_
                                       _%$%hd424626425269%_)
                                      (_%$%g424609425326%_
                                       _%$%hd424623425261%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#runtime-identifier=?
                                         _%$%g424607425324%_
                                         'gx#syntax-split-splice))
                                      (_%__kont436993436994%_
                                       _%$%g424605425322%_
                                       _%$%g424606425323%_
                                       _%$%g424607425324%_
                                       _%$%g424608425325%_
                                       _%$%g424609425326%_)
                                      (_%__kont436995436996%_
                                       _%$%hd424644425317%_
                                       _%$%hd424614425237%_)))))
                             (_%__match437042437043%_
                              (lambda (_%$%e424610425226%_
                                       _%$%hd424611425229%_
                                       _%$%tl424612425231%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd424611425229%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl424612425231%_))
                                        (let ((_%$%e424613425234%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl424612425231%_))))
                                          (let ((_%$%tl424615425239%_
                                                 (##cdr _%$%e424613425234%_))
                                                (_%$%hd424614425237%_
                                                 (##car _%$%e424613425234%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd424614425237%_))
                                                (let ((_%$%e424616425242%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd424614425237%_))))
                                                  (let ((_%$%tl424618425247%_
                                                         (##cdr _%$%e424616425242%_))
                                                        (_%$%hd424617425245%_
                                                         (##car _%$%e424616425242%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd424617425245%_))
                                                        (let ((_%$%e424619425250%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd424617425245%_))))
                  (let ((_%$%tl424621425255%_ (##cdr _%$%e424619425250%_))
                        (_%$%hd424620425253%_ (##car _%$%e424619425250%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd424620425253%_))
                        (let ((_%$%e424622425258%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd424620425253%_))))
                          (let ((_%$%tl424624425263%_
                                 (##cdr _%$%e424622425258%_))
                                (_%$%hd424623425261%_
                                 (##car _%$%e424622425258%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl424624425263%_))
                                (let ((_%$%e424625425266%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl424624425263%_))))
                                  (let ((_%$%tl424627425271%_
                                         (##cdr _%$%e424625425266%_))
                                        (_%$%hd424626425269%_
                                         (##car _%$%e424625425266%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl424627425271%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl424621425255%_))
                                            (let ((_%$%e424628425274%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl424621425255%_))))
                                              (let ((_%$%tl424630425279%_
                                                     (##cdr _%$%e424628425274%_))
                                                    (_%$%hd424629425277%_
                                                     (##car _%$%e424628425274%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd424629425277%_))
                                                    (let ((_%$%e424631425282%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd424629425277%_))))
                                                      (let ((_%$%tl424633425287%_
                                                             (##cdr _%$%e424631425282%_))
                                                            (_%$%hd424632425285%_
                                                             (##car _%$%e424631425282%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd424632425285%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#call
                           _%$%hd424632425285%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl424633425287%_))
                            (let ((_%$%e424634425290%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl424633425287%_))))
                              (let ((_%$%tl424636425295%_
                                     (##cdr _%$%e424634425290%_))
                                    (_%$%hd424635425293%_
                                     (##car _%$%e424634425290%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd424635425293%_))
                                    (let ((_%$%e424637425298%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd424635425293%_))))
                                      (let ((_%$%tl424639425303%_
                                             (##cdr _%$%e424637425298%_))
                                            (_%$%hd424638425301%_
                                             (##car _%$%e424637425298%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd424638425301%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd424638425301%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl424639425303%_))
                                                    (let ((_%$%e424640425306%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl424639425303%_))))
                                                      (let ((_%$%tl424642425311%_
                                                             (##cdr _%$%e424640425306%_))
                                                            (_%$%hd424641425309%_
                                                             (##car _%$%e424640425306%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl424642425311%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl424630425279%_))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl424618425247%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl424615425239%_))
                                (let ((_%$%e424643425314%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl424615425239%_))))
                                  (let ((_%$%tl424645425319%_
                                         (##cdr _%$%e424643425314%_))
                                        (_%$%hd424644425317%_
                                         (##car _%$%e424643425314%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl424645425319%_))
                                        (_%__match437128437129%_
                                         _%$%e424610425226%_
                                         _%$%hd424611425229%_
                                         _%$%tl424612425231%_
                                         _%$%e424613425234%_
                                         _%$%hd424614425237%_
                                         _%$%tl424615425239%_
                                         _%$%e424616425242%_
                                         _%$%hd424617425245%_
                                         _%$%tl424618425247%_
                                         _%$%e424619425250%_
                                         _%$%hd424620425253%_
                                         _%$%tl424621425255%_
                                         _%$%e424622425258%_
                                         _%$%hd424623425261%_
                                         _%$%tl424624425263%_
                                         _%$%e424625425266%_
                                         _%$%hd424626425269%_
                                         _%$%tl424627425271%_
                                         _%$%e424628425274%_
                                         _%$%hd424629425277%_
                                         _%$%tl424630425279%_
                                         _%$%e424631425282%_
                                         _%$%hd424632425285%_
                                         _%$%tl424633425287%_
                                         _%$%e424634425290%_
                                         _%$%hd424635425293%_
                                         _%$%tl424636425295%_
                                         _%$%e424637425298%_
                                         _%$%hd424638425301%_
                                         _%$%tl424639425303%_
                                         _%$%e424640425306%_
                                         _%$%hd424641425309%_
                                         _%$%tl424642425311%_
                                         _%$%e424643425314%_
                                         _%$%hd424644425317%_
                                         _%$%tl424645425319%_)
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424588424721%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g424588424721%_)))
                            (_%__match437144437145%_
                             _%$%e424610425226%_
                             _%$%hd424611425229%_
                             _%$%tl424612425231%_
                             _%$%e424613425234%_
                             _%$%hd424614425237%_
                             _%$%tl424615425239%_))
                        (_%__match437144437145%_
                         _%$%e424610425226%_
                         _%$%hd424611425229%_
                         _%$%tl424612425231%_
                         _%$%e424613425234%_
                         _%$%hd424614425237%_
                         _%$%tl424615425239%_))
                    (_%__match437144437145%_
                     _%$%e424610425226%_
                     _%$%hd424611425229%_
                     _%$%tl424612425231%_
                     _%$%e424613425234%_
                     _%$%hd424614425237%_
                     _%$%tl424615425239%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match437144437145%_
                                                     _%$%e424610425226%_
                                                     _%$%hd424611425229%_
                                                     _%$%tl424612425231%_
                                                     _%$%e424613425234%_
                                                     _%$%hd424614425237%_
                                                     _%$%tl424615425239%_))
                                                (_%__match437144437145%_
                                                 _%$%e424610425226%_
                                                 _%$%hd424611425229%_
                                                 _%$%tl424612425231%_
                                                 _%$%e424613425234%_
                                                 _%$%hd424614425237%_
                                                 _%$%tl424615425239%_))
                                            (_%__match437144437145%_
                                             _%$%e424610425226%_
                                             _%$%hd424611425229%_
                                             _%$%tl424612425231%_
                                             _%$%e424613425234%_
                                             _%$%hd424614425237%_
                                             _%$%tl424615425239%_))))
                                    (_%__match437144437145%_
                                     _%$%e424610425226%_
                                     _%$%hd424611425229%_
                                     _%$%tl424612425231%_
                                     _%$%e424613425234%_
                                     _%$%hd424614425237%_
                                     _%$%tl424615425239%_))))
                            (_%__match437144437145%_
                             _%$%e424610425226%_
                             _%$%hd424611425229%_
                             _%$%tl424612425231%_
                             _%$%e424613425234%_
                             _%$%hd424614425237%_
                             _%$%tl424615425239%_))
                        (_%__match437144437145%_
                         _%$%e424610425226%_
                         _%$%hd424611425229%_
                         _%$%tl424612425231%_
                         _%$%e424613425234%_
                         _%$%hd424614425237%_
                         _%$%tl424615425239%_))
                    (_%__match437144437145%_
                     _%$%e424610425226%_
                     _%$%hd424611425229%_
                     _%$%tl424612425231%_
                     _%$%e424613425234%_
                     _%$%hd424614425237%_
                     _%$%tl424615425239%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match437144437145%_
                                                     _%$%e424610425226%_
                                                     _%$%hd424611425229%_
                                                     _%$%tl424612425231%_
                                                     _%$%e424613425234%_
                                                     _%$%hd424614425237%_
                                                     _%$%tl424615425239%_))))
                                            (_%__match437144437145%_
                                             _%$%e424610425226%_
                                             _%$%hd424611425229%_
                                             _%$%tl424612425231%_
                                             _%$%e424613425234%_
                                             _%$%hd424614425237%_
                                             _%$%tl424615425239%_))
                                        (_%__match437144437145%_
                                         _%$%e424610425226%_
                                         _%$%hd424611425229%_
                                         _%$%tl424612425231%_
                                         _%$%e424613425234%_
                                         _%$%hd424614425237%_
                                         _%$%tl424615425239%_))))
                                (_%__match437144437145%_
                                 _%$%e424610425226%_
                                 _%$%hd424611425229%_
                                 _%$%tl424612425231%_
                                 _%$%e424613425234%_
                                 _%$%hd424614425237%_
                                 _%$%tl424615425239%_))))
                        (_%__match437144437145%_
                         _%$%e424610425226%_
                         _%$%hd424611425229%_
                         _%$%tl424612425231%_
                         _%$%e424613425234%_
                         _%$%hd424614425237%_
                         _%$%tl424615425239%_))))
                (_%__match437144437145%_
                 _%$%e424610425226%_
                 _%$%hd424611425229%_
                 _%$%tl424612425231%_
                 _%$%e424613425234%_
                 _%$%hd424614425237%_
                 _%$%tl424615425239%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match437144437145%_
                                                 _%$%e424610425226%_
                                                 _%$%hd424611425229%_
                                                 _%$%tl424612425231%_
                                                 _%$%e424613425234%_
                                                 _%$%hd424614425237%_
                                                 _%$%tl424615425239%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424588424721%_)))
                                    (_%__match437160437161%_
                                     _%$%e424610425226%_
                                     _%$%hd424611425229%_
                                     _%$%tl424612425231%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx436989436990%_))
                            (let ((_%$%e424593425375%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx436989436990%_))))
                              (let ((_%$%tl424595425380%_
                                     (##cdr _%$%e424593425375%_))
                                    (_%$%hd424594425378%_
                                     (##car _%$%e424593425375%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd424594425378%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd424594425378%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl424595425380%_))
                                            (let ((_%$%e424596425383%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl424595425380%_))))
                                              (let ((_%$%tl424598425388%_
                                                     (##cdr _%$%e424596425383%_))
                                                    (_%$%hd424597425386%_
                                                     (##car _%$%e424596425383%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl424598425388%_))
                                                    (let ((_%$%e424599425391%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl424598425388%_))))
                                                      (let ((_%$%tl424601425396%_
                                                             (##cdr _%$%e424599425391%_))
                                                            (_%$%hd424600425394%_
                                                             (##car _%$%e424599425391%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl424601425396%_))
                                                            (let ((_%$%e424602425399%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl424601425396%_))))
                      (let ((_%$%tl424604425404%_ (##cdr _%$%e424602425399%_))
                            (_%$%hd424603425402%_ (##car _%$%e424602425399%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl424604425404%_))
                            (_%__kont436991436992%_
                             _%$%hd424603425402%_
                             _%$%hd424600425394%_
                             _%$%hd424597425386%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g424588424721%_)))))
                    (let () (declare (not safe)) (_%$%g424588424721%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g424588424721%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g424588424721%_)))
                                        (_%__match437042437043%_
                                         _%$%e424593425375%_
                                         _%$%hd424594425378%_
                                         _%$%tl424595425380%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g424588424721%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g424588424721%_))))))))
               (_%xform-loop-e424198%_
                (lambda (_%expr424407%_
                         _%kont-id424408%_
                         _%kont-box424409%_
                         _%negation-id424410%_)
                  (let* ((_%$%g424412424452%_
                          (lambda (_%$%g424413424449%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g424413424449%_))))
                         (_%$%g424411424576%_
                          (lambda (_%$%g424413424455%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g424413424455%_))
                                (let ((_%$%e424418424457%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g424413424455%_))))
                                  (let ((_%$%hd424419424460%_
                                         (##car _%$%e424418424457%_))
                                        (_%$%tl424420424462%_
                                         (##cdr _%$%e424418424457%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd424419424460%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd424419424460%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl424420424462%_))
                                                (let ((_%$%e424421424465%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl424420424462%_))))
                                                  (let ((_%$%hd424422424468%_
                                                         (##car _%$%e424421424465%_))
                                                        (_%$%tl424423424470%_
                                                         (##cdr _%$%e424421424465%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%hd424422424468%_))
                                                        (let ((_g437699_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice
                          _%$%hd424422424468%_
                          '0))))
                  (begin
                    #!void
                    (let ((_%$%target424424424473%_ (##values-ref _g437699_ 0))
                          (_%$%tl424426424475%_ (##values-ref _g437699_ 1)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl424426424475%_))
                          (letrec ((_%$%loop424427424478%_
                                    (lambda (_%$%hd424425424481%_
                                             _%$%id424431424483%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd424425424481%_))
                                          (let ((_%$%e424428424485%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd424425424481%_))))
                                            (let ((_%$%lp-hd424429424488%_
                                                   (##car _%$%e424428424485%_))
                                                  (_%$%lp-tl424430424490%_
                                                   (##cdr _%$%e424428424485%_)))
                                              (let ((__tmp437700
                                                     (cons _%$%lp-hd424429424488%_
                                                           _%$%id424431424483%_)))
                                                (declare (not safe))
                                                (_%$%loop424427424478%_
                                                 _%$%lp-tl424430424490%_
                                                 __tmp437700))))
                                          (let ((_%$%id424432424493%_
                                                 (reverse _%$%id424431424483%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl424423424470%_))
                                                (let ((_%$%e424433424495%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl424423424470%_))))
                                                  (let ((_%$%hd424434424498%_
                                                         (##car _%$%e424433424495%_))
                                                        (_%$%tl424435424500%_
                                                         (##cdr _%$%e424433424495%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd424434424498%_))
                                                        (let ((_%$%e424436424503%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd424434424498%_))))
                  (let ((_%$%hd424437424506%_ (##car _%$%e424436424503%_))
                        (_%$%tl424438424508%_ (##cdr _%$%e424436424503%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd424437424506%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#if
                               _%$%hd424437424506%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl424438424508%_))
                                (let ((_%$%e424439424511%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl424438424508%_))))
                                  (let ((_%$%hd424440424514%_
                                         (##car _%$%e424439424511%_))
                                        (_%$%tl424441424516%_
                                         (##cdr _%$%e424439424511%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl424441424516%_))
                                        (let ((_%$%e424442424519%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl424441424516%_))))
                                          (let ((_%$%hd424443424522%_
                                                 (##car _%$%e424442424519%_))
                                                (_%$%tl424444424524%_
                                                 (##cdr _%$%e424442424519%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl424444424524%_))
                                                (let ((_%$%e424445424527%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl424444424524%_))))
                                                  (let ((_%$%hd424446424530%_
                                                         (##car _%$%e424445424527%_))
                                                        (_%$%tl424447424532%_
                                                         (##cdr _%$%e424445424527%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl424447424532%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl424435424500%_))
                                                            (let ((_%E424567%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (declare (not safe))
                             (_%xform-e424197%_
                              _%$%hd424446424530%_
                              _%kont-id424408%_
                              _%kont-box424409%_
                              _%negation-id424410%_))))
                      (cons '%#lambda
                            (cons (let ((__tmp437701
                                         (lambda (_%$%g424568424571%_
                                                  _%$%g424569424573%_)
                                           (cons _%$%g424568424571%_
                                                 _%$%g424569424573%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp437701
                                     '()
                                     _%$%id424432424493%_))
                                  (cons (cons '%#if
                                              (cons _%$%hd424440424514%_
                                                    (cons _%$%hd424443424522%_
                                                          (cons _%E424567%_
                                                                '()))))
                                        '()))))
                    (let ()
                      (declare (not safe))
                      (_%$%g424412424452%_ _%$%g424413424455%_)))
                (let ()
                  (declare (not safe))
                  (_%$%g424412424452%_ _%$%g424413424455%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g424412424452%_
                                                   _%$%g424413424455%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424412424452%_
                                           _%$%g424413424455%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g424412424452%_ _%$%g424413424455%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g424412424452%_ _%$%g424413424455%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g424412424452%_ _%$%g424413424455%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g424412424452%_ _%$%g424413424455%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g424412424452%_
                                                   _%$%g424413424455%_))))))))
                            (let ()
                              (declare (not safe))
                              (_%$%loop424427424478%_
                               _%$%target424424424473%_
                               '())))
                          (let ()
                            (declare (not safe))
                            (_%$%g424412424452%_ _%$%g424413424455%_))))))
                (let ()
                  (declare (not safe))
                  (_%$%g424412424452%_ _%$%g424413424455%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g424412424452%_
                                                   _%$%g424413424455%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g424412424452%_
                                               _%$%g424413424455%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g424412424452%_
                                           _%$%g424413424455%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g424412424452%_
                                   _%$%g424413424455%_))))))
                    (declare (not safe))
                    (_%$%g424411424576%_ _%expr424407%_))))
               (_%clause-e424199%_
                (lambda (_%clause-lambda424277%_
                         _%kont-id424278%_
                         _%rest424279%_)
                  (letrec* ((_%kont-box424281%_ (box '#f)))
                    (let* ((_%negation-id424325%_
                            (let* ((_%$%rest424286424296%_ _%rest424279%_)
                                   (_%$%else424288424304%_
                                    (lambda () _%negation-id424195%_))
                                   (_%$%K424290424310%_
                                    (lambda (_%clause424307%_
                                             _%clause-id424308%_)
                                      _%clause-id424308%_)))
                              (if (pair? _%$%rest424286424296%_)
                                  (let ((_%$%hd424291424313%_
                                         (##car _%$%rest424286424296%_)))
                                    (if (pair? _%$%hd424291424313%_)
                                        (let ((_%$%hd424293424316%_
                                               (##car _%$%hd424291424313%_))
                                              (_%$%tl424294424318%_
                                               (##cdr _%$%hd424291424313%_)))
                                          (let* ((_%clause-id424321%_
                                                  _%$%hd424293424316%_)
                                                 (_%clause424323%_
                                                  _%$%tl424294424318%_))
                                            (declare (not safe))
                                            (_%$%K424290424310%_
                                             _%clause424323%_
                                             _%clause-id424321%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else424288424304%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else424288424304%_)))))
                           (_%$%g424327424347%_
                            (lambda (_%$%g424328424344%_)
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%$%g424328424344%_))))
                           (_%$%g424326424404%_
                            (lambda (_%$%g424328424350%_)
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%g424328424350%_))
                                  (let ((_%$%e424331424352%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%g424328424350%_))))
                                    (let ((_%$%hd424332424355%_
                                           (##car _%$%e424331424352%_))
                                          (_%$%tl424333424357%_
                                           (##cdr _%$%e424331424352%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd424332424355%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#lambda
                                                 _%$%hd424332424355%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl424333424357%_))
                                                  (let ((_%$%e424334424360%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl424333424357%_))))
                                                    (let ((_%$%hd424335424363%_
                                                           (##car _%$%e424334424360%_))
                                                          (_%$%tl424336424365%_
                                                           (##cdr _%$%e424334424360%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd424335424363%_))
                                                          (let ((_%$%e424337424368%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd424335424363%_))))
                    (let ((_%$%hd424338424371%_ (##car _%$%e424337424368%_))
                          (_%$%tl424339424373%_ (##cdr _%$%e424337424368%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl424339424373%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl424336424365%_))
                              (let ((_%$%e424340424376%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl424336424365%_))))
                                (let ((_%$%hd424341424379%_
                                       (##car _%$%e424340424376%_))
                                      (_%$%tl424342424381%_
                                       (##cdr _%$%e424340424376%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl424342424381%_))
                                      (let ((_%body424402%_
                                             (let ()
                                               (declare (not safe))
                                               (_%xform-e424197%_
                                                _%$%hd424341424379%_
                                                _%kont-id424278%_
                                                _%kont-box424281%_
                                                _%negation-id424325%_))))
                                        (values (cons '%#lambda
                                                      (cons (cons _%$%hd424338424371%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '())
                    (cons _%body424402%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (unbox _%kont-box424281%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g424327424347%_
                                         _%$%g424328424350%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g424327424347%_ _%$%g424328424350%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%g424327424347%_ _%$%g424328424350%_)))))
                  (let ()
                    (declare (not safe))
                    (_%$%g424327424347%_ _%$%g424328424350%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%g424327424347%_
                                                     _%$%g424328424350%_)))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g424327424347%_
                                                 _%$%g424328424350%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%g424327424347%_
                                             _%$%g424328424350%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g424327424347%_
                                     _%$%g424328424350%_))))))
                      (declare (not safe))
                      (_%$%g424326424404%_ _%clause-lambda424277%_))))))
        (let _%lp424201%_ ((_%rest424203%_ _%clauses424194%_)
                           (_%clauses424204%_ '())
                           (_%konts424205%_ '()))
          (let* ((_%$%rest424206424214%_ _%rest424203%_)
                 (_%$%else424208424222%_
                  (lambda ()
                    (values (reverse _%clauses424204%_)
                            (reverse _%konts424205%_))))
                 (_%$%K424210424265%_
                  (lambda (_%rest424225%_ _%clause424226%_)
                    (let* ((_%$%clause424227424234%_ _%clause424226%_)
                           (_%$%E424229424237%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (error '"No clause matching"
                                       _%$%clause424227424234%_
                                       '([clause-id . clause-lambda])))
                              '#!void))
                           (_%$%K424230424253%_
                            (lambda (_%clause-lambda424240%_
                                     _%clause-id424241%_)
                              (let* ((_%id424243%_
                                      (let ((__tmp437702 (##gensym '__kont)))
                                        (##fast-call
                                         make-symbol__0
                                         __tmp437702)))
                                     (_%id424245%_
                                      (let ()
                                        (##fast-call
                                         gx#core-quote-syntax__0
                                         _%id424243%_)))
                                     (_%_424247%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-bind-runtime!
                                         _%id424245%_)))
                                     (_g437703_
                                      (let ()
                                        (declare (not safe))
                                        (_%clause-e424199%_
                                         _%clause-lambda424240%_
                                         _%id424245%_
                                         _%rest424225%_))))
                                (begin
                                  #!void
                                  (let ((_%clause-lambda424249%_
                                         (##values-ref _g437703_ 0))
                                        (_%kont424250%_
                                         (##values-ref _g437703_ 1)))
                                    (let ((__tmp437705
                                           (cons (cons _%clause-id424241%_
                                                       _%clause-lambda424249%_)
                                                 _%clauses424204%_))
                                          (__tmp437704
                                           (cons (cons _%id424245%_
                                                       _%kont424250%_)
                                                 _%konts424205%_)))
                                      (declare (not safe))
                                      (_%lp424201%_
                                       _%rest424225%_
                                       __tmp437705
                                       __tmp437704))))))))
                      (if (pair? _%$%clause424227424234%_)
                          (let ((_%$%hd424231424256%_
                                 (##car _%$%clause424227424234%_))
                                (_%$%tl424232424258%_
                                 (##cdr _%$%clause424227424234%_)))
                            (let* ((_%clause-id424261%_ _%$%hd424231424256%_)
                                   (_%clause-lambda424263%_
                                    _%$%tl424232424258%_))
                              (declare (not safe))
                              (_%$%K424230424253%_
                               _%clause-lambda424263%_
                               _%clause-id424261%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E424229424237%_)))))))
            (if (pair? _%$%rest424206424214%_)
                (let ((_%$%hd424211424268%_ (##car _%$%rest424206424214%_))
                      (_%$%tl424212424270%_ (##cdr _%$%rest424206424214%_)))
                  (let* ((_%clause424273%_ _%$%hd424211424268%_)
                         (_%rest424275%_ _%$%tl424212424270%_))
                    (declare (not safe))
                    (_%$%K424210424265%_ _%rest424275%_ _%clause424273%_)))
                (let () (declare (not safe)) (_%$%else424208424222%_))))))))
  (define gxc#optimize-syntax-case-closure
    (lambda (_%clause423543%_ _%negation423544%_ _%target423545%_)
      (letrec ((_%closure-e423547%_
                (lambda (_%expr423663%_)
                  (let* ((_%__stx437249437250%_ _%expr423663%_)
                         (_%$%g423670423785%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx437249437250%_)))))
                    (let ((_%__kont437251437252%_
                           (lambda (_%$%g423672424172%_
                                    _%$%g423673424173%_
                                    _%$%g423674424174%_)
                             (cons '%#if
                                   (cons _%$%g423674424174%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e423547%_
                                                  _%$%g423673424173%_))
                                               (cons (let ()
                                                       (declare (not safe))
                                                       (_%closure-e423547%_
                                                        _%$%g423672424172%_))
                                                     '()))))))
                          (_%__kont437253437254%_
                           (lambda (_%$%g423687424120%_ _%$%g423688424121%_)
                             (cons '%#let-values
                                   (cons _%$%g423688424121%_
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e423547%_
                                                  _%$%g423687424120%_))
                                               '())))))
                          (_%__kont437255437256%_
                           (lambda (_%$%g423698424066%_
                                    _%$%g423699424067%_
                                    _%$%g423700424068%_)
                             (cons '%#letrec-values
                                   (cons (cons (cons (cons _%$%g423700424068%_
                                                           '())
                                                     (cons (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%closure-e423547%_
                                                              _%$%g423699424067%_))
                                                           '()))
                                               '())
                                         (cons _%$%g423698424066%_ '())))))
                          (_%__kont437257437258%_
                           (lambda (_%$%g423722423979%_ _%$%g423723423980%_)
                             (cons '%#lambda
                                   (cons (let ((__tmp437706
                                                (lambda (_%$%g423997424000%_
                                                         _%$%g423998424002%_)
                                                  (cons _%$%g423997424000%_
                                                        _%$%g423998424002%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp437706
                                            '()
                                            _%$%g423723423980%_))
                                         (cons (let ()
                                                 (declare (not safe))
                                                 (_%closure-e423547%_
                                                  _%$%g423722423979%_))
                                               '())))))
                          (_%__kont437261437262%_
                           (lambda (_%$%g423742423911%_)
                             (cons '%#call
                                   (cons (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g423742423911%_ '()))
                                         '()))))
                          (_%__kont437263437264%_
                           (lambda (_%$%g423758423844%_ _%$%g423759423845%_)
                             _%expr423663%_)))
                      (let* ((_%__match437482437483%_
                              (lambda (_%$%e423760423790%_
                                       _%$%hd423761423793%_
                                       _%$%tl423762423795%_
                                       _%$%e423763423798%_
                                       _%$%hd423764423801%_
                                       _%$%tl423765423803%_
                                       _%$%e423766423806%_
                                       _%$%hd423767423809%_
                                       _%$%tl423768423811%_
                                       _%$%e423769423814%_
                                       _%$%hd423770423817%_
                                       _%$%tl423771423819%_
                                       _%__splice437265437266%_
                                       _%$%target423772423822%_
                                       _%$%tl423774423824%_)
                                (letrec ((_%$%loop423775423827%_
                                          (lambda (_%$%hd423773423830%_
                                                   _%$%arg423779423832%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd423773423830%_))
                                                (let ((_%$%e423776423834%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd423773423830%_))))
                                                  (let ((_%$%lp-tl423778423839%_
                                                         (##cdr _%$%e423776423834%_))
                                                        (_%$%lp-hd423777423837%_
                                                         (##car _%$%e423776423834%_)))
                                                    (let ((__tmp437707
                                                           (cons _%$%lp-hd423777423837%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%arg423779423832%_)))
              (declare (not safe))
              (_%$%loop423775423827%_ _%$%lp-tl423778423839%_ __tmp437707))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%arg423780423842%_
                                                       (reverse _%$%arg423779423832%_)))
                                                  (_%__kont437263437264%_
                                                   _%$%arg423780423842%_
                                                   _%$%hd423770423817%_))))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop423775423827%_
                                     _%$%target423772423822%_
                                     '())))))
                             (_%__match437474437475%_
                              (lambda (_%$%e423760423790%_
                                       _%$%hd423761423793%_
                                       _%$%tl423762423795%_
                                       _%$%e423763423798%_
                                       _%$%hd423764423801%_
                                       _%$%tl423765423803%_
                                       _%$%e423766423806%_
                                       _%$%hd423767423809%_
                                       _%$%tl423768423811%_
                                       _%$%e423769423814%_
                                       _%$%hd423770423817%_
                                       _%$%tl423771423819%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl423765423803%_))
                                    (let ((_%__splice437265437266%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl423765423803%_
                                              '0))))
                                      (let ((_%$%tl423774423824%_
                                             (##vector-ref
                                              _%__splice437265437266%_
                                              '1))
                                            (_%$%target423772423822%_
                                             (##vector-ref
                                              _%__splice437265437266%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl423774423824%_))
                                            (_%__match437482437483%_
                                             _%$%e423760423790%_
                                             _%$%hd423761423793%_
                                             _%$%tl423762423795%_
                                             _%$%e423763423798%_
                                             _%$%hd423764423801%_
                                             _%$%tl423765423803%_
                                             _%$%e423766423806%_
                                             _%$%hd423767423809%_
                                             _%$%tl423768423811%_
                                             _%$%e423769423814%_
                                             _%$%hd423770423817%_
                                             _%$%tl423771423819%_
                                             _%__splice437265437266%_
                                             _%$%target423772423822%_
                                             _%$%tl423774423824%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g423670423785%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g423670423785%_)))))
                             (_%__match437440437441%_
                              (lambda (_%$%e423743423871%_
                                       _%$%hd423744423874%_
                                       _%$%tl423745423876%_
                                       _%$%e423746423879%_
                                       _%$%hd423747423882%_
                                       _%$%tl423748423884%_
                                       _%$%e423749423887%_
                                       _%$%hd423750423890%_
                                       _%$%tl423751423892%_
                                       _%$%e423752423895%_
                                       _%$%hd423753423898%_
                                       _%$%tl423754423900%_
                                       _%$%e423755423903%_
                                       _%$%hd423756423906%_
                                       _%$%tl423757423908%_)
                                (let ((_%$%g423742423911%_
                                       _%$%hd423753423898%_))
                                  (if (let ()
                                        (##fast-call
                                         gxc#compile-free-identifier=?
                                         _%$%g423742423911%_
                                         _%negation423544%_))
                                      (_%__kont437261437262%_
                                       _%$%g423742423911%_)
                                      (_%__match437474437475%_
                                       _%$%e423743423871%_
                                       _%$%hd423744423874%_
                                       _%$%tl423745423876%_
                                       _%$%e423746423879%_
                                       _%$%hd423747423882%_
                                       _%$%tl423748423884%_
                                       _%$%e423749423887%_
                                       _%$%hd423750423890%_
                                       _%$%tl423751423892%_
                                       _%$%e423752423895%_
                                       _%$%hd423753423898%_
                                       _%$%tl423754423900%_)))))
                             (_%__match437406437407%_
                              (lambda (_%$%e423743423871%_
                                       _%$%hd423744423874%_
                                       _%$%tl423745423876%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd423744423874%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl423745423876%_))
                                        (let ((_%$%e423746423879%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl423745423876%_))))
                                          (let ((_%$%tl423748423884%_
                                                 (##cdr _%$%e423746423879%_))
                                                (_%$%hd423747423882%_
                                                 (##car _%$%e423746423879%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd423747423882%_))
                                                (let ((_%$%e423749423887%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd423747423882%_))))
                                                  (let ((_%$%tl423751423892%_
                                                         (##cdr _%$%e423749423887%_))
                                                        (_%$%hd423750423890%_
                                                         (##car _%$%e423749423887%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd423750423890%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd423750423890%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl423751423892%_))
                        (let ((_%$%e423752423895%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl423751423892%_))))
                          (let ((_%$%tl423754423900%_
                                 (##cdr _%$%e423752423895%_))
                                (_%$%hd423753423898%_
                                 (##car _%$%e423752423895%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl423754423900%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl423748423884%_))
                                    (let ((_%$%e423755423903%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl423748423884%_))))
                                      (let ((_%$%tl423757423908%_
                                             (##cdr _%$%e423755423903%_))
                                            (_%$%hd423756423906%_
                                             (##car _%$%e423755423903%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl423757423908%_))
                                            (_%__match437440437441%_
                                             _%$%e423743423871%_
                                             _%$%hd423744423874%_
                                             _%$%tl423745423876%_
                                             _%$%e423746423879%_
                                             _%$%hd423747423882%_
                                             _%$%tl423748423884%_
                                             _%$%e423749423887%_
                                             _%$%hd423750423890%_
                                             _%$%tl423751423892%_
                                             _%$%e423752423895%_
                                             _%$%hd423753423898%_
                                             _%$%tl423754423900%_
                                             _%$%e423755423903%_
                                             _%$%hd423756423906%_
                                             _%$%tl423757423908%_)
                                            (_%__match437474437475%_
                                             _%$%e423743423871%_
                                             _%$%hd423744423874%_
                                             _%$%tl423745423876%_
                                             _%$%e423746423879%_
                                             _%$%hd423747423882%_
                                             _%$%tl423748423884%_
                                             _%$%e423749423887%_
                                             _%$%hd423750423890%_
                                             _%$%tl423751423892%_
                                             _%$%e423752423895%_
                                             _%$%hd423753423898%_
                                             _%$%tl423754423900%_))))
                                    (_%__match437474437475%_
                                     _%$%e423743423871%_
                                     _%$%hd423744423874%_
                                     _%$%tl423745423876%_
                                     _%$%e423746423879%_
                                     _%$%hd423747423882%_
                                     _%$%tl423748423884%_
                                     _%$%e423749423887%_
                                     _%$%hd423750423890%_
                                     _%$%tl423751423892%_
                                     _%$%e423752423895%_
                                     _%$%hd423753423898%_
                                     _%$%tl423754423900%_))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g423670423785%_)))))
                        (let () (declare (not safe)) (_%$%g423670423785%_)))
                    (let () (declare (not safe)) (_%$%g423670423785%_)))
                (let () (declare (not safe)) (_%$%g423670423785%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g423670423785%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g423670423785%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g423670423785%_)))))
                             (_%__match437398437399%_
                              (lambda (_%$%e423724423933%_
                                       _%$%hd423725423936%_
                                       _%$%tl423726423938%_
                                       _%$%e423727423941%_
                                       _%$%hd423728423944%_
                                       _%$%tl423729423946%_
                                       _%__splice437259437260%_
                                       _%$%target423730423949%_
                                       _%$%tl423732423951%_)
                                (letrec ((_%$%loop423733423954%_
                                          (lambda (_%$%hd423731423957%_
                                                   _%$%id423737423959%_)
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd423731423957%_))
                                                (let ((_%$%e423734423961%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd423731423957%_))))
                                                  (let ((_%$%lp-tl423736423966%_
                                                         (##cdr _%$%e423734423961%_))
                                                        (_%$%lp-hd423735423964%_
                                                         (##car _%$%e423734423961%_)))
                                                    (let ((__tmp437708
                                                           (cons _%$%lp-hd423735423964%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%id423737423959%_)))
              (declare (not safe))
              (_%$%loop423733423954%_ _%$%lp-tl423736423966%_ __tmp437708))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ((_%$%id423738423969%_
                                                       (reverse _%$%id423737423959%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl423729423946%_))
                                                      (let ((_%$%e423739423971%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl423729423946%_))))
                                                        (let ((_%$%tl423741423976%_
                                                               (##cdr _%$%e423739423971%_))
                                                              (_%$%hd423740423974%_
                                                               (##car _%$%e423739423971%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl423741423976%_))
                      (_%__kont437257437258%_
                       _%$%hd423740423974%_
                       _%$%id423738423969%_)
                      (let () (declare (not safe)) (_%$%g423670423785%_)))))
              (let () (declare (not safe)) (_%$%g423670423785%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  (let ()
                                    (declare (not safe))
                                    (_%$%loop423733423954%_
                                     _%$%target423730423949%_
                                     '())))))
                             (_%__match437382437383%_
                              (lambda (_%$%e423724423933%_
                                       _%$%hd423725423936%_
                                       _%$%tl423726423938%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#lambda
                                       _%$%hd423725423936%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl423726423938%_))
                                        (let ((_%$%e423727423941%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl423726423938%_))))
                                          (let ((_%$%tl423729423946%_
                                                 (##cdr _%$%e423727423941%_))
                                                (_%$%hd423728423944%_
                                                 (##car _%$%e423727423941%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair/null?
                                                   _%$%hd423728423944%_))
                                                (let ((_%__splice437259437260%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#syntax-split-splice->vector
                                                          _%$%hd423728423944%_
                                                          '0))))
                                                  (let ((_%$%tl423732423951%_
                                                         (##vector-ref
                                                          _%__splice437259437260%_
                                                          '1))
                                                        (_%$%target423730423949%_
                                                         (##vector-ref
                                                          _%__splice437259437260%_
                                                          '0)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl423732423951%_))
                                                        (_%__match437398437399%_
                                                         _%$%e423724423933%_
                                                         _%$%hd423725423936%_
                                                         _%$%tl423726423938%_
                                                         _%$%e423727423941%_
                                                         _%$%hd423728423944%_
                                                         _%$%tl423729423946%_
                                                         _%__splice437259437260%_
                                                         _%$%target423730423949%_
                                                         _%$%tl423732423951%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g423670423785%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g423670423785%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g423670423785%_)))
                                    (_%__match437406437407%_
                                     _%$%e423724423933%_
                                     _%$%hd423725423936%_
                                     _%$%tl423726423938%_))))
                             (_%__match437328437329%_
                              (lambda (_%$%e423701424010%_
                                       _%$%hd423702424013%_
                                       _%$%tl423703424015%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#letrec-values
                                       _%$%hd423702424013%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl423703424015%_))
                                        (let ((_%$%e423704424018%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl423703424015%_))))
                                          (let ((_%$%tl423706424023%_
                                                 (##cdr _%$%e423704424018%_))
                                                (_%$%hd423705424021%_
                                                 (##car _%$%e423704424018%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd423705424021%_))
                                                (let ((_%$%e423707424026%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd423705424021%_))))
                                                  (let ((_%$%tl423709424031%_
                                                         (##cdr _%$%e423707424026%_))
                                                        (_%$%hd423708424029%_
                                                         (##car _%$%e423707424026%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd423708424029%_))
                                                        (let ((_%$%e423710424034%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd423708424029%_))))
                  (let ((_%$%tl423712424039%_ (##cdr _%$%e423710424034%_))
                        (_%$%hd423711424037%_ (##car _%$%e423710424034%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd423711424037%_))
                        (let ((_%$%e423713424042%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd423711424037%_))))
                          (let ((_%$%tl423715424047%_
                                 (##cdr _%$%e423713424042%_))
                                (_%$%hd423714424045%_
                                 (##car _%$%e423713424042%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl423715424047%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl423712424039%_))
                                    (let ((_%$%e423716424050%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl423712424039%_))))
                                      (let ((_%$%tl423718424055%_
                                             (##cdr _%$%e423716424050%_))
                                            (_%$%hd423717424053%_
                                             (##car _%$%e423716424050%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl423718424055%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl423709424031%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl423706424023%_))
                                                    (let ((_%$%e423719424058%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl423706424023%_))))
                                                      (let ((_%$%tl423721424063%_
                                                             (##cdr _%$%e423719424058%_))
                                                            (_%$%hd423720424061%_
                                                             (##car _%$%e423719424058%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl423721424063%_))
                                                            (_%__kont437255437256%_
                                                             _%$%hd423720424061%_
                                                             _%$%hd423717424053%_
                                                             _%$%hd423714424045%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%$%g423670423785%_)))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g423670423785%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g423670423785%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g423670423785%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g423670423785%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g423670423785%_)))))
                        (let () (declare (not safe)) (_%$%g423670423785%_)))))
                (let () (declare (not safe)) (_%$%g423670423785%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g423670423785%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g423670423785%_)))
                                    (_%__match437382437383%_
                                     _%$%e423701424010%_
                                     _%$%hd423702424013%_
                                     _%$%tl423703424015%_))))
                             (_%__match437304437305%_
                              (lambda (_%$%e423689424096%_
                                       _%$%hd423690424099%_
                                       _%$%tl423691424101%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#let-values
                                       _%$%hd423690424099%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl423691424101%_))
                                        (let ((_%$%e423692424104%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl423691424101%_))))
                                          (let ((_%$%tl423694424109%_
                                                 (##cdr _%$%e423692424104%_))
                                                (_%$%hd423693424107%_
                                                 (##car _%$%e423692424104%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl423694424109%_))
                                                (let ((_%$%e423695424112%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl423694424109%_))))
                                                  (let ((_%$%tl423697424117%_
                                                         (##cdr _%$%e423695424112%_))
                                                        (_%$%hd423696424115%_
                                                         (##car _%$%e423695424112%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl423697424117%_))
                                                        (_%__kont437253437254%_
                                                         _%$%hd423696424115%_
                                                         _%$%hd423693424107%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%g423670423785%_)))))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g423670423785%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g423670423785%_)))
                                    (_%__match437328437329%_
                                     _%$%e423689424096%_
                                     _%$%hd423690424099%_
                                     _%$%tl423691424101%_)))))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx437249437250%_))
                            (let ((_%$%e423675424140%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx437249437250%_))))
                              (let ((_%$%tl423677424145%_
                                     (##cdr _%$%e423675424140%_))
                                    (_%$%hd423676424143%_
                                     (##car _%$%e423675424140%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd423676424143%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#if
                                           _%$%hd423676424143%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl423677424145%_))
                                            (let ((_%$%e423678424148%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl423677424145%_))))
                                              (let ((_%$%tl423680424153%_
                                                     (##cdr _%$%e423678424148%_))
                                                    (_%$%hd423679424151%_
                                                     (##car _%$%e423678424148%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl423680424153%_))
                                                    (let ((_%$%e423681424156%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl423680424153%_))))
                                                      (let ((_%$%tl423683424161%_
                                                             (##cdr _%$%e423681424156%_))
                                                            (_%$%hd423682424159%_
                                                             (##car _%$%e423681424156%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl423683424161%_))
                                                            (let ((_%$%e423684424164%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl423683424161%_))))
                      (let ((_%$%tl423686424169%_ (##cdr _%$%e423684424164%_))
                            (_%$%hd423685424167%_ (##car _%$%e423684424164%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl423686424169%_))
                            (_%__kont437251437252%_
                             _%$%hd423685424167%_
                             _%$%hd423682424159%_
                             _%$%hd423679424151%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g423670423785%_)))))
                    (let () (declare (not safe)) (_%$%g423670423785%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g423670423785%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g423670423785%_)))
                                        (_%__match437304437305%_
                                         _%$%e423675424140%_
                                         _%$%hd423676424143%_
                                         _%$%tl423677424145%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g423670423785%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g423670423785%_)))))))))
        (let* ((_%$%clause423548423555%_ _%clause423543%_)
               (_%$%E423550423558%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (error '"No clause matching"
                           _%$%clause423548423555%_
                           '([id . kont])))
                  '#!void))
               (_%$%K423551423651%_
                (lambda (_%kont423561%_ _%id423562%_)
                  (let* ((_%$%g423564423584%_
                          (lambda (_%$%g423565423581%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g423565423581%_))))
                         (_%$%g423563423648%_
                          (lambda (_%$%g423565423587%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g423565423587%_))
                                (let ((_%$%e423568423589%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g423565423587%_))))
                                  (let ((_%$%hd423569423592%_
                                         (##car _%$%e423568423589%_))
                                        (_%$%tl423570423594%_
                                         (##cdr _%$%e423568423589%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd423569423592%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#lambda
                                               _%$%hd423569423592%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl423570423594%_))
                                                (let ((_%$%e423571423597%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl423570423594%_))))
                                                  (let ((_%$%hd423572423600%_
                                                         (##car _%$%e423571423597%_))
                                                        (_%$%tl423573423602%_
                                                         (##cdr _%$%e423571423597%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd423572423600%_))
                                                        (let ((_%$%e423574423605%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd423572423600%_))))
                  (let ((_%$%hd423575423608%_ (##car _%$%e423574423605%_))
                        (_%$%tl423576423610%_ (##cdr _%$%e423574423605%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl423576423610%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl423573423602%_))
                            (let ((_%$%e423577423613%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl423573423602%_))))
                              (let ((_%$%hd423578423616%_
                                     (##car _%$%e423577423613%_))
                                    (_%$%tl423579423618%_
                                     (##cdr _%$%e423577423613%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl423579423618%_))
                                    (let* ((_%body423643%_
                                            (let ()
                                              (##fast-call
                                               gxc#apply-expression-subst__%
                                               '#f
                                               _%$%hd423575423608%_
                                               _%target423545%_
                                               _%$%hd423578423616%_)))
                                           (_%body423645%_
                                            (if _%negation423544%_
                                                (let ()
                                                  (declare (not safe))
                                                  (_%closure-e423547%_
                                                   _%body423643%_))
                                                _%body423643%_)))
                                      (let ((__tmp437710
                                             (let ()
                                               (##fast-call
                                                gxc#identifier-symbol
                                                _%id423562%_)))
                                            (__tmp437709
                                             (let ((__obj437540
                                                    (##structure
                                                     gxc#!lambda::t
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f
                                                     '#f)))
                                               (let ()
                                                 (##fast-call
                                                  gxc#!lambda:::init!__%
                                                  '#f
                                                  absent-value
                                                  __obj437540
                                                  '0
                                                  '#f))
                                               __obj437540)))
                                        (##fast-call
                                         gxc#optimizer-declare-type!__%
                                         __tmp437710
                                         __tmp437709
                                         '#t))
                                      (cons _%id423562%_
                                            (cons '%#lambda
                                                  (cons '()
                                                        (cons _%body423645%_
                                                              '())))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g423564423584%_
                                       _%$%g423565423587%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g423564423584%_ _%$%g423565423587%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%g423564423584%_ _%$%g423565423587%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g423564423584%_ _%$%g423565423587%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g423564423584%_
                                                   _%$%g423565423587%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g423564423584%_
                                               _%$%g423565423587%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g423564423584%_
                                           _%$%g423565423587%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g423564423584%_
                                   _%$%g423565423587%_))))))
                    (declare (not safe))
                    (_%$%g423563423648%_ _%kont423561%_)))))
          (if (pair? _%$%clause423548423555%_)
              (let ((_%$%hd423552423654%_ (##car _%$%clause423548423555%_))
                    (_%$%tl423553423656%_ (##cdr _%$%clause423548423555%_)))
                (let* ((_%id423659%_ _%$%hd423552423654%_)
                       (_%kont423661%_ _%$%tl423553423656%_))
                  (declare (not safe))
                  (_%$%K423551423651%_ _%kont423661%_ _%id423659%_)))
              (let () (declare (not safe)) (_%$%E423550423558%_)))))))
  (define gxc#__push-match-vars-let-values%
    (lambda (_%self423306%_ _%stx423307%_)
      (let* ((_%self423316%_ _%self423306%_)
             (_%$%g423328423345%_
              (lambda (_%$%g423329423342%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g423329423342%_))))
             (_%$%g423327423540%_
              (lambda (_%$%g423329423348%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g423329423348%_))
                    (let ((_%$%e423332423350%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g423329423348%_))))
                      (let ((_%$%hd423333423353%_ (##car _%$%e423332423350%_))
                            (_%$%tl423334423355%_ (##cdr _%$%e423332423350%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl423334423355%_))
                            (let ((_%$%e423335423358%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl423334423355%_))))
                              (let ((_%$%hd423336423361%_
                                     (##car _%$%e423335423358%_))
                                    (_%$%tl423337423363%_
                                     (##cdr _%$%e423335423358%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl423337423363%_))
                                    (let ((_%$%e423338423366%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl423337423363%_))))
                                      (let ((_%$%hd423339423369%_
                                             (##car _%$%e423338423366%_))
                                            (_%$%tl423340423371%_
                                             (##cdr _%$%e423338423366%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl423340423371%_))
                                            (let _%lp423390%_ ((_%rest423392%_
                                                                _%$%hd423336423361%_)
                                                               (_%rebind423393%_
                                                                '())
                                                               (_%vars423394%_
                                                                (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%self423316%_
                         '1
                         '#f
                         '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let* ((_%$%rest423395423403%_
                                                      _%rest423392%_)
                                                     (_%$%else423397423421%_
                                                      (lambda ()
                                                        (let ((_%sibling423411%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call __struct-copy _%self423316%_))))
                  (##unchecked-structure-set!
                   _%sibling423411%_
                   _%vars423394%_
                   '1
                   '#f
                   '#f)
                  (let ((__tmp437711
                         (lambda ()
                           (if (null? _%rebind423393%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%sibling423411%_
                                  _%$%hd423339423369%_))
                               (let ((__tmp437712
                                      (cons '%#let-values
                                            (cons (reverse _%rebind423393%_)
                                                  (cons (let ()
                                                          (##fast-call
                                                           gxc#compile-e__1
                                                           _%sibling423411%_
                                                           _%$%hd423339423369%_))
                                                        '())))))
                                 (##fast-call
                                  gxc#xform-wrap-source
                                  __tmp437712
                                  _%stx423307%_))))))
                    (##fast-call
                     call-with-parameters__1
                     __tmp437711
                     gxc#current-compile-method
                     _%sibling423411%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%$%K423399423528%_
                                                      (lambda (_%rest423424%_
                                                               _%bind423425%_)
                                                        (let* ((_%__stx437485437486%_
                                                                _%bind423425%_)
                                                               (_%$%g423428423451%_
                                                                (lambda ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx437485437486%_)))))
                  (let ((_%__kont437487437488%_
                         (lambda (_%$%g423430423503%_ _%$%g423431423504%_)
                           (let ((__tmp437713
                                  (cons _%bind423425%_ _%vars423394%_)))
                             (declare (not safe))
                             (_%lp423390%_
                              _%rest423424%_
                              _%rebind423393%_
                              __tmp437713))))
                        (_%__kont437489437490%_
                         (lambda ()
                           (let ((__tmp437714
                                  (cons _%bind423425%_ _%rebind423393%_)))
                             (declare (not safe))
                             (_%lp423390%_
                              _%rest423424%_
                              __tmp437714
                              _%vars423394%_)))))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%__stx437485437486%_))
                        (let ((_%$%e423432423463%_
                               (let ()
                                 (##fast-call
                                  gx#stx-e
                                  _%__stx437485437486%_))))
                          (let ((_%$%tl423434423468%_
                                 (##cdr _%$%e423432423463%_))
                                (_%$%hd423433423466%_
                                 (##car _%$%e423432423463%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd423433423466%_))
                                (let ((_%$%e423435423471%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd423433423466%_))))
                                  (let ((_%$%tl423437423476%_
                                         (##cdr _%$%e423435423471%_))
                                        (_%$%hd423436423474%_
                                         (##car _%$%e423435423471%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl423437423476%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl423434423468%_))
                                            (let ((_%$%e423438423479%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl423434423468%_))))
                                              (let ((_%$%tl423440423484%_
                                                     (##cdr _%$%e423438423479%_))
                                                    (_%$%hd423439423482%_
                                                     (##car _%$%e423438423479%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd423439423482%_))
                                                    (let ((_%$%e423441423487%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd423439423482%_))))
                                                      (let ((_%$%tl423443423492%_
                                                             (##cdr _%$%e423441423487%_))
                                                            (_%$%hd423442423490%_
                                                             (##car _%$%e423441423487%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd423442423490%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd423442423490%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl423443423492%_))
                            (let ((_%$%e423444423495%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl423443423492%_))))
                              (let ((_%$%tl423446423500%_
                                     (##cdr _%$%e423444423495%_))
                                    (_%$%hd423445423498%_
                                     (##car _%$%e423444423495%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl423446423500%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl423440423484%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont437487437488%_
                                           _%$%hd423445423498%_
                                           _%$%hd423436423474%_))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont437489437490%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont437489437490%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont437489437490%_)))
                        (let () (declare (not safe)) (_%__kont437489437490%_)))
                    (let () (declare (not safe)) (_%__kont437489437490%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%__kont437489437490%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%__kont437489437490%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont437489437490%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%__kont437489437490%_)))))
                        (let ()
                          (declare (not safe))
                          (_%__kont437489437490%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (if (pair? _%$%rest423395423403%_)
                                                    (let ((_%$%hd423400423531%_
                                                           (##car _%$%rest423395423403%_))
                                                          (_%$%tl423401423533%_
                                                           (##cdr _%$%rest423395423403%_)))
                                                      (let* ((_%bind423536%_
                                                              _%$%hd423400423531%_)
                                                             (_%rest423538%_
                                                              _%$%tl423401423533%_))
                                                        (declare (not safe))
                                                        (_%$%K423399423528%_
                                                         _%rest423538%_
                                                         _%bind423536%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else423397423421%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g423328423345%_
                                               _%$%g423329423348%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g423328423345%_
                                       _%$%g423329423348%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g423328423345%_ _%$%g423329423348%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g423328423345%_ _%$%g423329423348%_))))))
        (declare (not safe))
        (_%$%g423327423540%_ _%stx423307%_))))
  (define gxc#push-match-vars-let-values%
    (lambda (_%self423284%_ _%stx423285%_)
      (let ((_%self423294%_ _%self423284%_))
        (gxc#__push-match-vars-let-values% _%self423294%_ _%stx423285%_))))
  (define gxc#__push-match-vars-if%
    (lambda (_%self423166%_ _%stx423167%_)
      (let* ((_%self423176%_ _%self423166%_)
             (_%$%g423188423209%_
              (lambda (_%$%g423189423206%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g423189423206%_))))
             (_%$%g423187423281%_
              (lambda (_%$%g423189423212%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g423189423212%_))
                    (let ((_%$%e423193423214%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g423189423212%_))))
                      (let ((_%$%hd423194423217%_ (##car _%$%e423193423214%_))
                            (_%$%tl423195423219%_ (##cdr _%$%e423193423214%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl423195423219%_))
                            (let ((_%$%e423196423222%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl423195423219%_))))
                              (let ((_%$%hd423197423225%_
                                     (##car _%$%e423196423222%_))
                                    (_%$%tl423198423227%_
                                     (##cdr _%$%e423196423222%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl423198423227%_))
                                    (let ((_%$%e423199423230%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl423198423227%_))))
                                      (let ((_%$%hd423200423233%_
                                             (##car _%$%e423199423230%_))
                                            (_%$%tl423201423235%_
                                             (##cdr _%$%e423199423230%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl423201423235%_))
                                            (let ((_%$%e423202423238%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl423201423235%_))))
                                              (let ((_%$%hd423203423241%_
                                                     (##car _%$%e423202423238%_))
                                                    (_%$%tl423204423243%_
                                                     (##cdr _%$%e423202423238%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl423204423243%_))
                                                    (if (let ((__tmp437715
                                                               (map caar
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##unchecked-structure-ref
                             _%self423176%_
                             '1
                             '#f
                             '#f))))
                  (##fast-call
                   gxc#apply-find-var-refs__%
                   '#f
                   __tmp437715
                   _%$%hd423197423225%_))
                (let* ((_%self423266%_ _%self423176%_)
                       (_%stx423269%_ _%stx423167%_)
                       (_%self423273%_ _%self423266%_))
                  (gxc#__push-match-vars-stop _%self423273%_ _%stx423269%_))
                (let ((__tmp437716
                       (cons '%#if
                             (cons _%$%hd423197423225%_
                                   (cons (let ()
                                           (##fast-call
                                            gxc#compile-e__1
                                            _%self423176%_
                                            _%$%hd423200423233%_))
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#compile-e__1
                                                  _%self423176%_
                                                  _%$%hd423203423241%_))
                                               '()))))))
                  (##fast-call
                   gxc#xform-wrap-source
                   __tmp437716
                   _%stx423167%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g423188423209%_
                                                       _%$%g423189423212%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g423188423209%_
                                               _%$%g423189423212%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g423188423209%_
                                       _%$%g423189423212%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g423188423209%_ _%$%g423189423212%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g423188423209%_ _%$%g423189423212%_))))))
        (declare (not safe))
        (_%$%g423187423281%_ _%stx423167%_))))
  (define gxc#push-match-vars-if%
    (lambda (_%self423144%_ _%stx423145%_)
      (let ((_%self423154%_ _%self423144%_))
        (gxc#__push-match-vars-if% _%self423154%_ _%stx423145%_))))
  (define gxc#__push-match-vars-call%
    (lambda (_%self423047%_ _%stx423048%_)
      (let* ((_%self423057%_ _%self423047%_)
             (_%$%g423069423088%_
              (lambda (_%$%g423070423085%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g423070423085%_))))
             (_%$%g423068423141%_
              (lambda (_%$%g423070423091%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g423070423091%_))
                    (let ((_%$%e423072423093%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g423070423091%_))))
                      (let ((_%$%hd423073423096%_ (##car _%$%e423072423093%_))
                            (_%$%tl423074423098%_ (##cdr _%$%e423072423093%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl423074423098%_))
                            (let ((_%$%e423075423101%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl423074423098%_))))
                              (let ((_%$%hd423076423104%_
                                     (##car _%$%e423075423101%_))
                                    (_%$%tl423077423106%_
                                     (##cdr _%$%e423075423101%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd423076423104%_))
                                    (let ((_%$%e423078423109%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd423076423104%_))))
                                      (let ((_%$%hd423079423112%_
                                             (##car _%$%e423078423109%_))
                                            (_%$%tl423080423114%_
                                             (##cdr _%$%e423078423109%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd423079423112%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd423079423112%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl423080423114%_))
                                                    (let ((_%$%e423081423117%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl423080423114%_))))
                                                      (let ((_%$%hd423082423120%_
                                                             (##car _%$%e423081423117%_))
                                                            (_%$%tl423083423122%_
                                                             (##cdr _%$%e423081423117%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl423083423122%_))
                                                            (if (and (let ((__tmp437717
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (##unchecked-structure-ref
                                     _%self423057%_
                                     '2
                                     '#f
                                     '#f)))
                               (##fast-call
                                gxc#compile-free-identifier=?
                                _%$%hd423082423120%_
                                __tmp437717))
                             (pair? (##unchecked-structure-ref
                                     _%self423057%_
                                     '1
                                     '#f
                                     '#f)))
                        (let ((__tmp437718
                               (cons '%#let-values
                                     (cons (reverse (##unchecked-structure-ref
                                                     _%self423057%_
                                                     '1
                                                     '#f
                                                     '#f))
                                           (cons _%stx423048%_ '())))))
                          (##fast-call
                           gxc#xform-wrap-source
                           __tmp437718
                           _%stx423048%_))
                        _%stx423048%_)
                    (let ()
                      (declare (not safe))
                      (_%$%g423069423088%_ _%$%g423070423091%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g423069423088%_
                                                       _%$%g423070423091%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g423069423088%_
                                                   _%$%g423070423091%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g423069423088%_
                                               _%$%g423070423091%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g423069423088%_
                                       _%$%g423070423091%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g423069423088%_ _%$%g423070423091%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g423069423088%_ _%$%g423070423091%_))))))
        (declare (not safe))
        (_%$%g423068423141%_ _%stx423048%_))))
  (define gxc#push-match-vars-call%
    (lambda (_%self423025%_ _%stx423026%_)
      (let ((_%self423035%_ _%self423025%_))
        (gxc#__push-match-vars-call% _%self423035%_ _%stx423026%_))))
  (define gxc#__push-match-vars-stop
    (lambda (_%self423003%_ _%stx423004%_)
      (let ((_%self423013%_ _%self423003%_))
        (if (null? (##unchecked-structure-ref _%self423013%_ '1 '#f '#f))
            _%stx423004%_
            (let ((__tmp437719
                   (cons '%#let-values
                         (cons (reverse (##unchecked-structure-ref
                                         _%self423013%_
                                         '1
                                         '#f
                                         '#f))
                               (cons _%stx423004%_ '())))))
              (##fast-call
               gxc#xform-wrap-source
               __tmp437719
               _%stx423004%_))))))
  (define gxc#push-match-vars-stop
    (lambda (_%self422981%_ _%stx422982%_)
      (let ((_%self422991%_ _%self422981%_))
        (gxc#__push-match-vars-stop _%self422991%_ _%stx422982%_)))))
