(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::expression-subst::t
    (let ((__tmp300054 (list gxc#::basic-xform-expression::t))
          (__tmp300053 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::expression-subst::t
       '::expression-subst
       __tmp300054
       '(id new-id)
       __tmp300053
       '#f)))
  (define gxc#::expression-subst?
    (let () (##fast-call __make-class-predicate gxc#::expression-subst::t)))
  (define gxc#make-::expression-subst
    (lambda _%$args300027%_
      (##apply make-instance gxc#::expression-subst::t _%$args300027%_)))
  (define gxc#::expression-subst-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::expression-subst::t 'id)))
  (define gxc#::expression-subst-new-id
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#::expression-subst-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::expression-subst::t 'id)))
  (define gxc#::expression-subst-new-id-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#&::expression-subst-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst::t
       'id)))
  (define gxc#&::expression-subst-new-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#&::expression-subst-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst::t
       'id)))
  (define gxc#&::expression-subst-new-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst::t
       'new-id)))
  (define gxc#::expression-subst-bind-methods!
    (let ((__tmp300055
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#ref
                gxc#expression-subst-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst::t
                '%#set!
                gxc#expression-subst-setq%))
             (let () (##fast-call __seal-class! gxc#::expression-subst::t)))))
      (##fast-call make-atomic-promise __tmp300055)))
  (define gxc#apply-expression-subst__%
    (lambda (_%@@keywords299995%_
             _%$%id299991299996%_
             _%$%new-id299992299997%_
             _%stx299998%_)
      (let* ((_%id300001%_
              (if (eq? _%$%id299991299996%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id299991299996%_))
             (_%new-id300003%_
              (if (eq? _%$%new-id299992299997%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'new-id:))
                  _%$%new-id299992299997%_)))
        (force gxc#::expression-subst-bind-methods!)
        (let* ((_%self300005%_
                (let ((__obj300037
                       (##structure gxc#::expression-subst::t '#f '#f)))
                  (##unchecked-structure-set!
                   __obj300037
                   _%id300001%_
                   '1
                   '#f
                   '#f)
                  (##unchecked-structure-set!
                   __obj300037
                   _%new-id300003%_
                   '2
                   '#f
                   '#f)
                  __obj300037))
               (__tmp300056
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self300005%_
                     _%stx299998%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp300056
           gxc#current-compile-method
           _%self300005%_)))))
  (define gxc#apply-expression-subst__@
    (letrec ((_g300059_
              (lambda (_g300060_
                       #!optional
                       (_g300062_ '#!missing-argument)
                       #!rest
                       _g300061_)
                (if (##vector? _g300060_)
                    (let _g300063_ ((_g300065_ _g300062_) (_g300066_ #f))
                      (cond ((##not (##pair? _g300065_))
                             (##apply gxc#apply-expression-subst__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g300062_))
                            ((##keyword? (##car _g300065_))
                             (let _g300064_ ((_g300065_ _g300065_)
                                             (_g300057_ absent-value)
                                             (_g300058_ absent-value))
                               (if (##pair? _g300065_)
                                   (let ((_g300067_ (##car _g300065_))
                                         (_g300068_ (##cdr _g300065_)))
                                     (cond ((##not (##pair? _g300068_))
                                            (##apply keyword-dispatch
                                                     _g300060_
                                                     _g300059_
                                                     _g300062_))
                                           ((and (##eq? _g300067_ 'id:)
                                                 (##eq? _g300057_
                                                        absent-value))
                                            (_g300064_
                                             (##cdr _g300068_)
                                             (##car _g300068_)
                                             _g300058_))
                                           ((and (##eq? _g300067_ 'new-id:)
                                                 (##eq? _g300058_
                                                        absent-value))
                                            (_g300064_
                                             (##cdr _g300068_)
                                             _g300057_
                                             (##car _g300068_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g300060_
                                                     _g300059_
                                                     _g300062_))))
                                   (if _g300066_
                                       (begin
                                         (##set-cdr! _g300066_ '())
                                         (##apply gxc#apply-expression-subst__%
                                                  #f
                                                  _g300057_
                                                  _g300058_
                                                  _g300062_))
                                       (gxc#apply-expression-subst__%
                                        #f
                                        _g300057_
                                        _g300058_)))))
                            ((or (##eq? (##car _g300065_) '#!key)
                                 (##eq? (##car _g300065_) '#!rest))
                             (##apply keyword-dispatch
                                      _g300060_
                                      _g300059_
                                      _g300062_))
                            (else (_g300063_ (##cdr _g300065_) _g300065_))))
                    (##apply gxc#apply-expression-subst__%
                             _g300060_
                             (symbolic-table-ref _g300060_ 'id: absent-value)
                             (symbolic-table-ref
                              _g300060_
                              'new-id:
                              absent-value)
                             (if (##eq? _g300062_ '#!missing-argument)
                                 _g300061_
                                 (##cons _g300062_ _g300061_)))))))
      _g300059_))
  (define gxc#apply-expression-subst
    (lambda _%$%args299993300023%_
      (gxc#apply-expression-subst__@ '#(id: new-id:) _%$%args299993300023%_)))
  (define gxc#::expression-subst*::t
    (let ((__tmp300070 (list gxc#::basic-xform-expression::t))
          (__tmp300069 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::expression-subst*::t
       '::expression-subst*
       __tmp300070
       '(subst)
       __tmp300069
       '#f)))
  (define gxc#::expression-subst*?
    (let () (##fast-call __make-class-predicate gxc#::expression-subst*::t)))
  (define gxc#make-::expression-subst*
    (lambda _%$args299987%_
      (##apply make-instance gxc#::expression-subst*::t _%$args299987%_)))
  (define gxc#::expression-subst*-subst
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#::expression-subst*-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#&::expression-subst*-subst
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#&::expression-subst*-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::expression-subst*::t
       'subst)))
  (define gxc#::expression-subst*-bind-methods!
    (let ((__tmp300071
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#ref
                gxc#expression-subst*-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::expression-subst*::t
                '%#set!
                gxc#expression-subst*-setq%))
             (let () (##fast-call __seal-class! gxc#::expression-subst*::t)))))
      (##fast-call make-atomic-promise __tmp300071)))
  (define gxc#apply-expression-subst*__%
    (lambda (_%@@keywords299959%_ _%$%subst299956299960%_ _%stx299961%_)
      (let ((_%subst299964%_
             (if (eq? _%$%subst299956299960%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'subst:))
                 _%$%subst299956299960%_)))
        (force gxc#::expression-subst*-bind-methods!)
        (let* ((_%self299966%_
                (let ((__obj300039
                       (##structure gxc#::expression-subst*::t '#f)))
                  (##unchecked-structure-set!
                   __obj300039
                   _%subst299964%_
                   '1
                   '#f
                   '#f)
                  __obj300039))
               (__tmp300072
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self299966%_
                     _%stx299961%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp300072
           gxc#current-compile-method
           _%self299966%_)))))
  (define gxc#apply-expression-subst*__@
    (letrec ((_g300074_
              (lambda (_g300075_
                       #!optional
                       (_g300077_ '#!missing-argument)
                       #!rest
                       _g300076_)
                (if (##vector? _g300075_)
                    (let _g300078_ ((_g300080_ _g300077_) (_g300081_ #f))
                      (cond ((##not (##pair? _g300080_))
                             (##apply gxc#apply-expression-subst*__%
                                      #f
                                      absent-value
                                      _g300077_))
                            ((##keyword? (##car _g300080_))
                             (let _g300079_ ((_g300080_ _g300080_)
                                             (_g300073_ absent-value))
                               (if (##pair? _g300080_)
                                   (let ((_g300082_ (##car _g300080_))
                                         (_g300083_ (##cdr _g300080_)))
                                     (cond ((##not (##pair? _g300083_))
                                            (##apply keyword-dispatch
                                                     _g300075_
                                                     _g300074_
                                                     _g300077_))
                                           ((and (##eq? _g300082_ 'subst:)
                                                 (##eq? _g300073_
                                                        absent-value))
                                            (_g300079_
                                             (##cdr _g300083_)
                                             (##car _g300083_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g300075_
                                                     _g300074_
                                                     _g300077_))))
                                   (if _g300081_
                                       (begin
                                         (##set-cdr! _g300081_ '())
                                         (##apply gxc#apply-expression-subst*__%
                                                  #f
                                                  _g300073_
                                                  _g300077_))
                                       (gxc#apply-expression-subst*__%
                                        #f
                                        _g300073_)))))
                            ((or (##eq? (##car _g300080_) '#!key)
                                 (##eq? (##car _g300080_) '#!rest))
                             (##apply keyword-dispatch
                                      _g300075_
                                      _g300074_
                                      _g300077_))
                            (else (_g300078_ (##cdr _g300080_) _g300080_))))
                    (##apply gxc#apply-expression-subst*__%
                             _g300075_
                             (symbolic-table-ref
                              _g300075_
                              'subst:
                              absent-value)
                             (if (##eq? _g300077_ '#!missing-argument)
                                 _g300076_
                                 (##cons _g300077_ _g300076_)))))))
      _g300074_))
  (define gxc#apply-expression-subst*
    (lambda _%$%args299957299983%_
      (gxc#apply-expression-subst*__@ '#(subst:) _%$%args299957299983%_)))
  (define gxc#::inline-subst::t
    (let ((__tmp300085 (list gxc#::basic-xform-expression::t))
          (__tmp300084 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::inline-subst::t
       '::inline-subst
       __tmp300085
       '(subst)
       __tmp300084
       '#f)))
  (define gxc#::inline-subst?
    (let () (##fast-call __make-class-predicate gxc#::inline-subst::t)))
  (define gxc#make-::inline-subst
    (lambda _%$args299952%_
      (##apply make-instance gxc#::inline-subst::t _%$args299952%_)))
  (define gxc#::inline-subst-subst
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::inline-subst::t 'subst)))
  (define gxc#::inline-subst-subst-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::inline-subst::t 'subst)))
  (define gxc#&::inline-subst-subst
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::inline-subst::t
       'subst)))
  (define gxc#&::inline-subst-subst-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::inline-subst::t
       'subst)))
  (define gxc#::inline-subst-bind-methods!
    (let ((__tmp300086
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#ref
                gxc#inline-subst-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::inline-subst::t
                '%#set!
                gxc#inline-subst-setq%))
             (let () (##fast-call __seal-class! gxc#::inline-subst::t)))))
      (##fast-call make-atomic-promise __tmp300086)))
  (define gxc#apply-inline-subst__%
    (lambda (_%@@keywords299924%_ _%$%subst299921299925%_ _%stx299926%_)
      (let ((_%subst299929%_
             (if (eq? _%$%subst299921299925%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'subst:))
                 _%$%subst299921299925%_)))
        (force gxc#::inline-subst-bind-methods!)
        (let* ((_%self299931%_
                (let ((__obj300041 (##structure gxc#::inline-subst::t '#f)))
                  (##unchecked-structure-set!
                   __obj300041
                   _%subst299929%_
                   '1
                   '#f
                   '#f)
                  __obj300041))
               (__tmp300087
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self299931%_
                     _%stx299926%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp300087
           gxc#current-compile-method
           _%self299931%_)))))
  (define gxc#apply-inline-subst__@
    (letrec ((_g300089_
              (lambda (_g300090_
                       #!optional
                       (_g300092_ '#!missing-argument)
                       #!rest
                       _g300091_)
                (if (##vector? _g300090_)
                    (let _g300093_ ((_g300095_ _g300092_) (_g300096_ #f))
                      (cond ((##not (##pair? _g300095_))
                             (##apply gxc#apply-inline-subst__%
                                      #f
                                      absent-value
                                      _g300092_))
                            ((##keyword? (##car _g300095_))
                             (let _g300094_ ((_g300095_ _g300095_)
                                             (_g300088_ absent-value))
                               (if (##pair? _g300095_)
                                   (let ((_g300097_ (##car _g300095_))
                                         (_g300098_ (##cdr _g300095_)))
                                     (cond ((##not (##pair? _g300098_))
                                            (##apply keyword-dispatch
                                                     _g300090_
                                                     _g300089_
                                                     _g300092_))
                                           ((and (##eq? _g300097_ 'subst:)
                                                 (##eq? _g300088_
                                                        absent-value))
                                            (_g300094_
                                             (##cdr _g300098_)
                                             (##car _g300098_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g300090_
                                                     _g300089_
                                                     _g300092_))))
                                   (if _g300096_
                                       (begin
                                         (##set-cdr! _g300096_ '())
                                         (##apply gxc#apply-inline-subst__%
                                                  #f
                                                  _g300088_
                                                  _g300092_))
                                       (gxc#apply-inline-subst__%
                                        #f
                                        _g300088_)))))
                            ((or (##eq? (##car _g300095_) '#!key)
                                 (##eq? (##car _g300095_) '#!rest))
                             (##apply keyword-dispatch
                                      _g300090_
                                      _g300089_
                                      _g300092_))
                            (else (_g300093_ (##cdr _g300095_) _g300095_))))
                    (##apply gxc#apply-inline-subst__%
                             _g300090_
                             (symbolic-table-ref
                              _g300090_
                              'subst:
                              absent-value)
                             (if (##eq? _g300092_ '#!missing-argument)
                                 _g300091_
                                 (##cons _g300092_ _g300091_)))))))
      _g300089_))
  (define gxc#apply-inline-subst
    (lambda _%$%args299922299948%_
      (gxc#apply-inline-subst__@ '#(subst:) _%$%args299922299948%_)))
  (define gxc#::find-expression::t
    (let ((__tmp300099 (list gxc#::false-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::find-expression::t
       '::find-expression
       __tmp300099
       '()
       '()
       '#f)))
  (define gxc#::find-expression?
    (let () (##fast-call __make-class-predicate gxc#::find-expression::t)))
  (define gxc#make-::find-expression
    (lambda _%$args299917%_
      (##apply make-instance gxc#::find-expression::t _%$args299917%_)))
  (define gxc#::find-expression-bind-methods!
    (let ((__tmp300100
           (lambda ()
             (force gxc#::false-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#begin
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#case-lambda
                gxc#find-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#let-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#letrec-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#letrec*-values
                gxc#find-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#call
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#call-unchecked
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#if
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-instance?
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-instance?
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-set!
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-direct-set!
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-unchecked-ref
                gxc#find-body%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-expression::t
                '%#struct-unchecked-set!
                gxc#find-body%))
             (let () (##fast-call __seal-class! gxc#::find-expression::t)))))
      (##fast-call make-atomic-promise __tmp300100)))
  (define gxc#::find-code::t
    (let ((__tmp300101
           (list gxc#::find-expression::t gxc#::false-special-form::t)))
      (##fast-call
       make-class-type
       'gxc#::find-code::t
       '::find-code
       __tmp300101
       '()
       '()
       '#f)))
  (define gxc#::find-code?
    (let () (##fast-call __make-class-predicate gxc#::find-code::t)))
  (define gxc#make-::find-code
    (lambda _%$args299913%_
      (##apply make-instance gxc#::find-code::t _%$args299913%_)))
  (define gxc#::find-code-bind-methods!
    (let ((__tmp300102
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (force gxc#::false-special-form-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#begin-syntax
                gxc#find-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#define-syntax
                gxc#apply-define-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-code::t
                '%#define-values
                gxc#apply-define-values%))
             (let () (##fast-call __seal-class! gxc#::find-code::t)))))
      (##fast-call make-atomic-promise __tmp300102)))
  (define gxc#::find-var-refs::t
    (let ((__tmp300104 (list gxc#::find-code::t))
          (__tmp300103 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::find-var-refs::t
       '::find-var-refs
       __tmp300104
       '(ids)
       __tmp300103
       '#f)))
  (define gxc#::find-var-refs?
    (let () (##fast-call __make-class-predicate gxc#::find-var-refs::t)))
  (define gxc#make-::find-var-refs
    (lambda _%$args299909%_
      (##apply make-instance gxc#::find-var-refs::t _%$args299909%_)))
  (define gxc#::find-var-refs-ids
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::find-var-refs::t 'ids)))
  (define gxc#::find-var-refs-ids-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::find-var-refs::t 'ids)))
  (define gxc#&::find-var-refs-ids
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::find-var-refs::t
       'ids)))
  (define gxc#&::find-var-refs-ids-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::find-var-refs::t
       'ids)))
  (define gxc#::find-var-refs-bind-methods!
    (let ((__tmp300105
           (lambda ()
             (force gxc#::find-code-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-var-refs::t
                '%#ref
                gxc#find-var-refs-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::find-var-refs::t
                '%#set!
                gxc#find-var-refs-setq%))
             (let () (##fast-call __seal-class! gxc#::find-var-refs::t)))))
      (##fast-call make-atomic-promise __tmp300105)))
  (define gxc#apply-find-var-refs__%
    (lambda (_%@@keywords299881%_ _%$%ids299878299882%_ _%stx299883%_)
      (let ((_%ids299886%_
             (if (eq? _%$%ids299878299882%_ absent-value)
                 (let ()
                   (declare (not safe))
                   (error '"Missing required keyword argument" 'ids:))
                 _%$%ids299878299882%_)))
        (force gxc#::find-var-refs-bind-methods!)
        (let* ((_%self299888%_
                (let ((__obj300045 (##structure gxc#::find-var-refs::t '#f)))
                  (##unchecked-structure-set!
                   __obj300045
                   _%ids299886%_
                   '1
                   '#f
                   '#f)
                  __obj300045))
               (__tmp300106
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self299888%_
                     _%stx299883%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp300106
           gxc#current-compile-method
           _%self299888%_)))))
  (define gxc#apply-find-var-refs__@
    (letrec ((_g300108_
              (lambda (_g300109_
                       #!optional
                       (_g300111_ '#!missing-argument)
                       #!rest
                       _g300110_)
                (if (##vector? _g300109_)
                    (let _g300112_ ((_g300114_ _g300111_) (_g300115_ #f))
                      (cond ((##not (##pair? _g300114_))
                             (##apply gxc#apply-find-var-refs__%
                                      #f
                                      absent-value
                                      _g300111_))
                            ((##keyword? (##car _g300114_))
                             (let _g300113_ ((_g300114_ _g300114_)
                                             (_g300107_ absent-value))
                               (if (##pair? _g300114_)
                                   (let ((_g300116_ (##car _g300114_))
                                         (_g300117_ (##cdr _g300114_)))
                                     (cond ((##not (##pair? _g300117_))
                                            (##apply keyword-dispatch
                                                     _g300109_
                                                     _g300108_
                                                     _g300111_))
                                           ((and (##eq? _g300116_ 'ids:)
                                                 (##eq? _g300107_
                                                        absent-value))
                                            (_g300113_
                                             (##cdr _g300117_)
                                             (##car _g300117_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g300109_
                                                     _g300108_
                                                     _g300111_))))
                                   (if _g300115_
                                       (begin
                                         (##set-cdr! _g300115_ '())
                                         (##apply gxc#apply-find-var-refs__%
                                                  #f
                                                  _g300107_
                                                  _g300111_))
                                       (gxc#apply-find-var-refs__%
                                        #f
                                        _g300107_)))))
                            ((or (##eq? (##car _g300114_) '#!key)
                                 (##eq? (##car _g300114_) '#!rest))
                             (##apply keyword-dispatch
                                      _g300109_
                                      _g300108_
                                      _g300111_))
                            (else (_g300112_ (##cdr _g300114_) _g300114_))))
                    (##apply gxc#apply-find-var-refs__%
                             _g300109_
                             (symbolic-table-ref _g300109_ 'ids: absent-value)
                             (if (##eq? _g300111_ '#!missing-argument)
                                 _g300110_
                                 (##cons _g300111_ _g300110_)))))))
      _g300108_))
  (define gxc#apply-find-var-refs
    (lambda _%$%args299879299905%_
      (gxc#apply-find-var-refs__@ '#(ids:) _%$%args299879299905%_)))
  (define gxc#::collect-runtime-refs::t
    (let ((__tmp300119 (list gxc#::collect-expression-refs::t))
          (__tmp300118 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-runtime-refs::t
       '::collect-runtime-refs
       __tmp300119
       '()
       __tmp300118
       '#f)))
  (define gxc#::collect-runtime-refs?
    (let ()
      (##fast-call __make-class-predicate gxc#::collect-runtime-refs::t)))
  (define gxc#::collect-runtime-refs-table
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#::collect-runtime-refs-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#&::collect-runtime-refs-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#&::collect-runtime-refs-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-runtime-refs::t
       'table)))
  (define gxc#__make-::collect-runtime-refs__%
    (lambda (_%@@keywords299838%_ _%$%table299835299839%_)
      (let* ((_%table299842%_
              (if (eq? _%$%table299835299839%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table299835299839%_))
             (_%table299852%_ _%table299842%_))
        (##structure gxc#::collect-runtime-refs::t _%table299852%_))))
  (define gxc#__make-::collect-runtime-refs__@
    (letrec ((_g300121_
              (lambda (_g300122_
                       #!optional
                       (_g300124_ '#!missing-argument)
                       #!rest
                       _g300123_)
                (if (##vector? _g300122_)
                    (let _g300125_ ((_g300127_ _g300124_) (_g300128_ #f))
                      (cond ((##not (##pair? _g300127_))
                             (##apply gxc#__make-::collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g300124_))
                            ((##keyword? (##car _g300127_))
                             (let _g300126_ ((_g300127_ _g300127_)
                                             (_g300120_ absent-value))
                               (if (##pair? _g300127_)
                                   (let ((_g300129_ (##car _g300127_))
                                         (_g300130_ (##cdr _g300127_)))
                                     (cond ((##not (##pair? _g300130_))
                                            (##apply keyword-dispatch
                                                     _g300122_
                                                     _g300121_
                                                     _g300124_))
                                           ((and (##eq? _g300129_ 'table:)
                                                 (##eq? _g300120_
                                                        absent-value))
                                            (_g300126_
                                             (##cdr _g300130_)
                                             (##car _g300130_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g300122_
                                                     _g300121_
                                                     _g300124_))))
                                   (if _g300128_
                                       (begin
                                         (##set-cdr! _g300128_ '())
                                         (##apply gxc#__make-::collect-runtime-refs__%
                                                  #f
                                                  _g300120_
                                                  _g300124_))
                                       (gxc#__make-::collect-runtime-refs__%
                                        #f
                                        _g300120_)))))
                            ((or (##eq? (##car _g300127_) '#!key)
                                 (##eq? (##car _g300127_) '#!rest))
                             (##apply keyword-dispatch
                                      _g300122_
                                      _g300121_
                                      _g300124_))
                            (else (_g300125_ (##cdr _g300127_) _g300127_))))
                    (##apply gxc#__make-::collect-runtime-refs__%
                             _g300122_
                             (symbolic-table-ref
                              _g300122_
                              'table:
                              absent-value)
                             (if (##eq? _g300124_ '#!missing-argument)
                                 _g300123_
                                 (##cons _g300124_ _g300123_)))))))
      _g300121_))
  (define gxc#__make-::collect-runtime-refs
    (lambda _%$%args299836299874%_
      (gxc#__make-::collect-runtime-refs__@
       '#(table:)
       _%$%args299836299874%_)))
  (define gxc#make-::collect-runtime-refs__%
    (lambda (_%@@keywords299795%_ _%$%table299792299796%_)
      (let* ((_%table299799%_
              (if (eq? _%$%table299792299796%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table299792299796%_))
             (_%table299809%_
              (let ((_g300047_ _%table299799%_))
                (if (##structure-direct-instance-of? _g300047_ 'HashTable::t)
                    _g300047_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g300047_))))))
        (gxc#__make-::collect-runtime-refs__% '#f _%table299809%_))))
  (define gxc#make-::collect-runtime-refs__@
    (letrec ((_g300132_
              (lambda (_g300133_
                       #!optional
                       (_g300135_ '#!missing-argument)
                       #!rest
                       _g300134_)
                (if (##vector? _g300133_)
                    (let _g300136_ ((_g300138_ _g300135_) (_g300139_ #f))
                      (cond ((##not (##pair? _g300138_))
                             (##apply gxc#make-::collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g300135_))
                            ((##keyword? (##car _g300138_))
                             (let _g300137_ ((_g300138_ _g300138_)
                                             (_g300131_ absent-value))
                               (if (##pair? _g300138_)
                                   (let ((_g300140_ (##car _g300138_))
                                         (_g300141_ (##cdr _g300138_)))
                                     (cond ((##not (##pair? _g300141_))
                                            (##apply keyword-dispatch
                                                     _g300133_
                                                     _g300132_
                                                     _g300135_))
                                           ((and (##eq? _g300140_ 'table:)
                                                 (##eq? _g300131_
                                                        absent-value))
                                            (_g300137_
                                             (##cdr _g300141_)
                                             (##car _g300141_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g300133_
                                                     _g300132_
                                                     _g300135_))))
                                   (if _g300139_
                                       (begin
                                         (##set-cdr! _g300139_ '())
                                         (##apply gxc#make-::collect-runtime-refs__%
                                                  #f
                                                  _g300131_
                                                  _g300135_))
                                       (gxc#make-::collect-runtime-refs__%
                                        #f
                                        _g300131_)))))
                            ((or (##eq? (##car _g300138_) '#!key)
                                 (##eq? (##car _g300138_) '#!rest))
                             (##apply keyword-dispatch
                                      _g300133_
                                      _g300132_
                                      _g300135_))
                            (else (_g300136_ (##cdr _g300138_) _g300138_))))
                    (##apply gxc#make-::collect-runtime-refs__%
                             _g300133_
                             (symbolic-table-ref
                              _g300133_
                              'table:
                              absent-value)
                             (if (##eq? _g300135_ '#!missing-argument)
                                 _g300134_
                                 (##cons _g300135_ _g300134_)))))))
      _g300132_))
  (define gxc#make-::collect-runtime-refs
    (lambda _%$%args299793299831%_
      (gxc#make-::collect-runtime-refs__@ '#(table:) _%$%args299793299831%_)))
  (define gxc#__::collect-runtime-refs-table-set!
    (lambda (_%$obj299766%_ _%table299767%_)
      (let* ((_%$obj299776%_ _%$obj299766%_) (_%table299781%_ _%table299767%_))
        (##unchecked-structure-set!
         _%$obj299776%_
         _%table299781%_
         '1
         '#f
         '#f))))
  (define gxc#::collect-runtime-refs-table-set!
    (lambda (_%$obj299736%_ _%table299738%_)
      (let* ((_%$obj299751%_
              (let ((_%val299748%_ _%$obj299736%_))
                (if (##structure-direct-instance-of?
                     _%val299748%_
                     'gxc#::collect-runtime-refs::t)
                    _%val299748%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-xform
                         'contract:
                         '(::collect-runtime-refs? val)
                         'value:
                         _%val299748%_))
                      '#!void))))
             (_%table299756%_
              (let ((_g300048_ _%table299738%_))
                (if (##structure-direct-instance-of? _g300048_ 'HashTable::t)
                    _g300048_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g300048_))))))
        (gxc#__::collect-runtime-refs-table-set!
         _%$obj299751%_
         _%table299756%_))))
  (define gxc#::collect-runtime-refs-bind-methods!
    (let ((__tmp300142
           (lambda ()
             (force gxc#::collect-expression-refs-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-runtime-refs::t
                '%#ref
                gxc#collect-runtime-refs-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-runtime-refs::t
                '%#set!
                gxc#collect-runtime-refs-setq%))
             (let ()
               (##fast-call __seal-class! gxc#::collect-runtime-refs::t)))))
      (##fast-call make-atomic-promise __tmp300142)))
  (define gxc#__apply-collect-runtime-refs__%
    (lambda (_%@@keywords299680%_ _%$%table299677299681%_ _%stx299682%_)
      (let* ((_%table299684%_
              (if (eq? _%$%table299677299681%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table299677299681%_))
             (_%table299694%_ _%table299684%_))
        (force gxc#::collect-runtime-refs-bind-methods!)
        (let* ((_%self299717%_
                (let* ((_%table299706%_ _%table299694%_)
                       (_%table299710%_ _%table299706%_))
                  (gxc#__make-::collect-runtime-refs__% '#f _%table299710%_)))
               (__tmp300143
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self299717%_
                     _%stx299682%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp300143
           gxc#current-compile-method
           _%self299717%_)))))
  (define gxc#__apply-collect-runtime-refs__@
    (letrec ((_g300145_
              (lambda (_g300146_
                       #!optional
                       (_g300148_ '#!missing-argument)
                       #!rest
                       _g300147_)
                (if (##vector? _g300146_)
                    (let _g300149_ ((_g300151_ _g300148_) (_g300152_ #f))
                      (cond ((##not (##pair? _g300151_))
                             (##apply gxc#__apply-collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g300148_))
                            ((##keyword? (##car _g300151_))
                             (let _g300150_ ((_g300151_ _g300151_)
                                             (_g300144_ absent-value))
                               (if (##pair? _g300151_)
                                   (let ((_g300153_ (##car _g300151_))
                                         (_g300154_ (##cdr _g300151_)))
                                     (cond ((##not (##pair? _g300154_))
                                            (##apply keyword-dispatch
                                                     _g300146_
                                                     _g300145_
                                                     _g300148_))
                                           ((and (##eq? _g300153_ 'table:)
                                                 (##eq? _g300144_
                                                        absent-value))
                                            (_g300150_
                                             (##cdr _g300154_)
                                             (##car _g300154_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g300146_
                                                     _g300145_
                                                     _g300148_))))
                                   (if _g300152_
                                       (begin
                                         (##set-cdr! _g300152_ '())
                                         (##apply gxc#__apply-collect-runtime-refs__%
                                                  #f
                                                  _g300144_
                                                  _g300148_))
                                       (gxc#__apply-collect-runtime-refs__%
                                        #f
                                        _g300144_)))))
                            ((or (##eq? (##car _g300151_) '#!key)
                                 (##eq? (##car _g300151_) '#!rest))
                             (##apply keyword-dispatch
                                      _g300146_
                                      _g300145_
                                      _g300148_))
                            (else (_g300149_ (##cdr _g300151_) _g300151_))))
                    (##apply gxc#__apply-collect-runtime-refs__%
                             _g300146_
                             (symbolic-table-ref
                              _g300146_
                              'table:
                              absent-value)
                             (if (##eq? _g300148_ '#!missing-argument)
                                 _g300147_
                                 (##cons _g300148_ _g300147_)))))))
      _g300145_))
  (define gxc#__apply-collect-runtime-refs
    (lambda _%$%args299678299732%_
      (gxc#__apply-collect-runtime-refs__@ '#(table:) _%$%args299678299732%_)))
  (define gxc#apply-collect-runtime-refs__%
    (lambda (_%@@keywords299636%_ _%$%table299633299637%_ _%stx299638%_)
      (let* ((_%table299641%_
              (if (eq? _%$%table299633299637%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table299633299637%_))
             (_%table299651%_
              (let ((_g300049_ _%table299641%_))
                (if (##structure-direct-instance-of? _g300049_ 'HashTable::t)
                    _g300049_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g300049_))))))
        (gxc#__apply-collect-runtime-refs__%
         '#f
         _%table299651%_
         _%stx299638%_))))
  (define gxc#apply-collect-runtime-refs__@
    (letrec ((_g300156_
              (lambda (_g300157_
                       #!optional
                       (_g300159_ '#!missing-argument)
                       #!rest
                       _g300158_)
                (if (##vector? _g300157_)
                    (let _g300160_ ((_g300162_ _g300159_) (_g300163_ #f))
                      (cond ((##not (##pair? _g300162_))
                             (##apply gxc#apply-collect-runtime-refs__%
                                      #f
                                      absent-value
                                      _g300159_))
                            ((##keyword? (##car _g300162_))
                             (let _g300161_ ((_g300162_ _g300162_)
                                             (_g300155_ absent-value))
                               (if (##pair? _g300162_)
                                   (let ((_g300164_ (##car _g300162_))
                                         (_g300165_ (##cdr _g300162_)))
                                     (cond ((##not (##pair? _g300165_))
                                            (##apply keyword-dispatch
                                                     _g300157_
                                                     _g300156_
                                                     _g300159_))
                                           ((and (##eq? _g300164_ 'table:)
                                                 (##eq? _g300155_
                                                        absent-value))
                                            (_g300161_
                                             (##cdr _g300165_)
                                             (##car _g300165_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g300157_
                                                     _g300156_
                                                     _g300159_))))
                                   (if _g300163_
                                       (begin
                                         (##set-cdr! _g300163_ '())
                                         (##apply gxc#apply-collect-runtime-refs__%
                                                  #f
                                                  _g300155_
                                                  _g300159_))
                                       (gxc#apply-collect-runtime-refs__%
                                        #f
                                        _g300155_)))))
                            ((or (##eq? (##car _g300162_) '#!key)
                                 (##eq? (##car _g300162_) '#!rest))
                             (##apply keyword-dispatch
                                      _g300157_
                                      _g300156_
                                      _g300159_))
                            (else (_g300160_ (##cdr _g300162_) _g300162_))))
                    (##apply gxc#apply-collect-runtime-refs__%
                             _g300157_
                             (symbolic-table-ref
                              _g300157_
                              'table:
                              absent-value)
                             (if (##eq? _g300159_ '#!missing-argument)
                                 _g300158_
                                 (##cons _g300159_ _g300158_)))))))
      _g300156_))
  (define gxc#apply-collect-runtime-refs
    (lambda _%$%args299634299673%_
      (gxc#apply-collect-runtime-refs__@ '#(table:) _%$%args299634299673%_)))
  (define gxc#collect-declared-type!
    (lambda (_%id299514%_ _%bind299515%_)
      (let ((_%$%_299516299518%_
             (##structure-instance-of? _%bind299515%_ 'gx#runtime-binding::t)))
        (if _%$%_299516299518%_
            (let* ((_%_299520%_ _%$%_299516299518%_)
                   (_%$%_299521299523%_
                    (not (if (##structure-ref
                              _%bind299515%_
                              '4
                              gx#binding::t
                              '#f)
                             (let ((__tmp300166
                                    (##structure-ref
                                     _%bind299515%_
                                     '4
                                     gx#binding::t
                                     '#f)))
                               (##fast-call pgetq__0 'formal: __tmp300166))
                             '#f))))
              (if _%$%_299521299523%_
                  (let* ((_%_299525%_ _%$%_299521299523%_)
                         (_%$%meta299526299528%_
                          (##structure-ref
                           _%bind299515%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%meta299526299528%_
                        (let* ((_%meta299530%_ _%$%meta299526299528%_)
                               (_%$%_299531299533%_
                                (let ()
                                  (##fast-call
                                   method-ref
                                   _%meta299530%_
                                   ':type))))
                          (if _%$%_299531299533%_
                              (let* ((_%_299535%_ _%$%_299531299533%_)
                                     (_%key299538%_
                                      (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id299514%_)))
                                     (_%table299540%_
                                      (let ()
                                        (declare (not safe))
                                        (gxc#current-compile-local-type))))
                                (if (let* ((_%h299561%_ _%table299540%_)
                                           (_%key299564%_ _%key299538%_))
                                      (if (##structure-instance-of?
                                           _%h299561%_
                                           'Table::template::t)
                                          (let ((_%key299585%_
                                                 (let ((_%owner299577%_
                                                        _%h299561%_)
                                                       (_%candidate299579%_
                                                        _%key299564%_))
                                                   ((let* ((_%obj299582%_
                                                            _%owner299577%_)
                                                           (__method300050
                                                            (let ()
                                                              (##fast-call
                                                               method-ref
                                                               _%obj299582%_
                                                               '|[:0:]#Table::check-argument-0|))))
                                                      (if __method300050
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (__method300050
                                                             _%obj299582%_))
                                                          (begin
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (error '"Missing method"
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%obj299582%_
                             '|[:0:]#Table::check-argument-0|))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%candidate299579%_))))
                                            (##fast-call
                                             __hash-get
                                             _%h299561%_
                                             _%key299585%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               'gerbil/compiler/optimize-xform
                                               'contract:
                                               '(Table::template? h)
                                               'value:
                                               _%h299561%_))
                                            '#!void)))
                                    '#!void
                                    (let* ((_%h299592%_ _%table299540%_)
                                           (_%key299595%_ _%key299538%_)
                                           (_%value299598%_
                                            (let ()
                                              (##fast-call
                                               gxc#optimizer-admit-type
                                               _%id299514%_
                                               _%meta299530%_))))
                                      (if (##structure-instance-of?
                                           _%h299592%_
                                           'Table::template::t)
                                          (let* ((_%key299620%_
                                                  (let ((_%owner299612%_
                                                         _%h299592%_)
                                                        (_%candidate299614%_
                                                         _%key299595%_))
                                                    ((let* ((_%obj299617%_
                                                             _%owner299612%_)
                                                            (__method300051
                                                             (let ()
                                                               (##fast-call
                                                                method-ref
                                                                _%obj299617%_
                                                                '|[:0:]#Table::check-argument-0|))))
                                                       (if __method300051
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__method300051
                                                              _%obj299617%_))
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (error '"Missing method"
                              _%obj299617%_
                              '|[:0:]#Table::check-argument-0|))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%candidate299614%_)))
                                                 (_%value299630%_
                                                  (let ((_%owner299622%_
                                                         _%h299592%_)
                                                        (_%candidate299624%_
                                                         _%value299598%_))
                                                    ((let* ((_%obj299627%_
                                                             _%owner299622%_)
                                                            (__method300052
                                                             (let ()
                                                               (##fast-call
                                                                method-ref
                                                                _%obj299627%_
                                                                '|[:0:]#Table::check-argument-1|))))
                                                       (if __method300052
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (__method300052
                                                              _%obj299627%_))
                                                           (begin
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (error '"Missing method"
                              _%obj299627%_
                              '|[:0:]#Table::check-argument-1|))
                     '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%candidate299624%_))))
                                            (##fast-call
                                             __hash-put!
                                             _%h299592%_
                                             _%key299620%_
                                             _%value299630%_))
                                          (begin
                                            (let ()
                                              (declare (not safe))
                                              (raise-contract-violation-error
                                               '"contract violation"
                                               'context:
                                               'gerbil/compiler/optimize-xform
                                               'contract:
                                               '(Table::template? h)
                                               'value:
                                               _%h299592%_))
                                            '#!void)))))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#collect-declared-reference%
    (lambda (_%self299462%_ _%stx299463%_)
      (let* ((_%$%g299465299478%_
              (lambda (_%$%g299466299475%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g299466299475%_))))
             (_%$%g299464299511%_
              (lambda (_%$%g299466299481%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g299466299481%_))
                    (let ((_%$%e299468299483%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g299466299481%_))))
                      (let ((_%$%hd299469299486%_ (##car _%$%e299468299483%_))
                            (_%$%tl299470299488%_ (##cdr _%$%e299468299483%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl299470299488%_))
                            (let ((_%$%e299471299491%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl299470299488%_))))
                              (let ((_%$%hd299472299494%_
                                     (##car _%$%e299471299491%_))
                                    (_%$%tl299473299496%_
                                     (##cdr _%$%e299471299491%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl299473299496%_))
                                    (gxc#collect-declared-type!
                                     _%$%hd299472299494%_
                                     (let ()
                                       (##fast-call
                                        gxc#compile-resolve-identifier
                                        _%$%hd299472299494%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g299465299478%_
                                       _%$%g299466299481%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g299465299478%_ _%$%g299466299481%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g299465299478%_ _%$%g299466299481%_))))))
        (declare (not safe))
        (_%$%g299464299511%_ _%stx299463%_))))
  (define gxc#__expression-subst-ref%
    (lambda (_%self299391%_ _%stx299392%_)
      (let* ((_%self299401%_ _%self299391%_)
             (_%$%g299413299426%_
              (lambda (_%$%g299414299423%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g299414299423%_))))
             (_%$%g299412299459%_
              (lambda (_%$%g299414299429%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g299414299429%_))
                    (let ((_%$%e299416299431%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g299414299429%_))))
                      (let ((_%$%hd299417299434%_ (##car _%$%e299416299431%_))
                            (_%$%tl299418299436%_ (##cdr _%$%e299416299431%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl299418299436%_))
                            (let ((_%$%e299419299439%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl299418299436%_))))
                              (let ((_%$%hd299420299442%_
                                     (##car _%$%e299419299439%_))
                                    (_%$%tl299421299444%_
                                     (##cdr _%$%e299419299439%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl299421299444%_))
                                    (if (let ((__tmp300167
                                               (##unchecked-structure-ref
                                                _%self299401%_
                                                '1
                                                '#f
                                                '#f)))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%hd299420299442%_
                                           __tmp300167))
                                        (let ((__tmp300168
                                               (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self299401%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))))
                                          (##fast-call
                                           gxc#xform-wrap-source
                                           __tmp300168
                                           _%stx299392%_))
                                        _%stx299392%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g299413299426%_
                                       _%$%g299414299429%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g299413299426%_ _%$%g299414299429%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g299413299426%_ _%$%g299414299429%_))))))
        (declare (not safe))
        (_%$%g299412299459%_ _%stx299392%_))))
  (define gxc#expression-subst-ref%
    (lambda (_%self299369%_ _%stx299370%_)
      (let ((_%self299379%_ _%self299369%_))
        (gxc#__expression-subst-ref% _%self299379%_ _%stx299370%_))))
  (define gxc#__expression-subst*-ref%
    (lambda (_%self299290%_ _%stx299291%_)
      (let* ((_%self299300%_ _%self299290%_)
             (_%$%g299312299325%_
              (lambda (_%$%g299313299322%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g299313299322%_))))
             (_%$%g299311299366%_
              (lambda (_%$%g299313299328%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g299313299328%_))
                    (let ((_%$%e299315299330%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g299313299328%_))))
                      (let ((_%$%hd299316299333%_ (##car _%$%e299315299330%_))
                            (_%$%tl299317299335%_ (##cdr _%$%e299315299330%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl299317299335%_))
                            (let ((_%$%e299318299338%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl299317299335%_))))
                              (let ((_%$%hd299319299341%_
                                     (##car _%$%e299318299338%_))
                                    (_%$%tl299320299343%_
                                     (##cdr _%$%e299318299338%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl299320299343%_))
                                    (let ((_%$e299360%_
                                           (let ((__tmp300170
                                                  (lambda (_%sub299358%_)
                                                    (let ((__tmp300171
                                                           (car _%sub299358%_)))
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%$%hd299319299341%_
                                                       __tmp300171))))
                                                 (__tmp300169
                                                  (##unchecked-structure-ref
                                                   _%self299300%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (##fast-call
                                              find
                                              __tmp300170
                                              __tmp300169))))
                                      (if _%$e299360%_
                                          (let* ((_%sub299363%_ _%$e299360%_)
                                                 (__tmp300172
                                                  (cons '%#ref
                                                        (cons (cdr _%sub299363%_)
                                                              '()))))
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp300172
                                             _%stx299291%_))
                                          _%stx299291%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g299312299325%_
                                       _%$%g299313299328%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g299312299325%_ _%$%g299313299328%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g299312299325%_ _%$%g299313299328%_))))))
        (declare (not safe))
        (_%$%g299311299366%_ _%stx299291%_))))
  (define gxc#expression-subst*-ref%
    (lambda (_%self299268%_ _%stx299269%_)
      (let ((_%self299278%_ _%self299268%_))
        (gxc#__expression-subst*-ref% _%self299278%_ _%stx299269%_))))
  (define gxc#__expression-subst-setq%
    (lambda (_%self299178%_ _%stx299179%_)
      (let* ((_%self299188%_ _%self299178%_)
             (_%$%g299200299217%_
              (lambda (_%$%g299201299214%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g299201299214%_))))
             (_%$%g299199299265%_
              (lambda (_%$%g299201299220%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g299201299220%_))
                    (let ((_%$%e299204299222%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g299201299220%_))))
                      (let ((_%$%hd299205299225%_ (##car _%$%e299204299222%_))
                            (_%$%tl299206299227%_ (##cdr _%$%e299204299222%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl299206299227%_))
                            (let ((_%$%e299207299230%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl299206299227%_))))
                              (let ((_%$%hd299208299233%_
                                     (##car _%$%e299207299230%_))
                                    (_%$%tl299209299235%_
                                     (##cdr _%$%e299207299230%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl299209299235%_))
                                    (let ((_%$%e299210299238%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl299209299235%_))))
                                      (let ((_%$%hd299211299241%_
                                             (##car _%$%e299210299238%_))
                                            (_%$%tl299212299243%_
                                             (##cdr _%$%e299210299238%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl299212299243%_))
                                            (let ((_%new-expr299262%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-e__1
                                                      _%self299188%_
                                                      _%$%hd299211299241%_)))
                                                  (_%new-xid299263%_
                                                   (if (let ((__tmp300173
                                                              (##unchecked-structure-ref
                                                               _%self299188%_
                                                               '1
                                                               '#f
                                                               '#f)))
                                                         (##fast-call
                                                          gxc#compile-free-identifier=?
                                                          _%$%hd299208299233%_
                                                          __tmp300173))
                                                       (##unchecked-structure-ref
                                                        _%self299188%_
                                                        '2
                                                        '#f
                                                        '#f)
                                                       _%$%hd299208299233%_)))
                                              (let ((__tmp300174
                                                     (cons '%#set!
                                                           (cons _%new-xid299263%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%new-expr299262%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 gxc#xform-wrap-source
                                                 __tmp300174
                                                 _%stx299179%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g299200299217%_
                                               _%$%g299201299220%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g299200299217%_
                                       _%$%g299201299220%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g299200299217%_ _%$%g299201299220%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g299200299217%_ _%$%g299201299220%_))))))
        (declare (not safe))
        (_%$%g299199299265%_ _%stx299179%_))))
  (define gxc#expression-subst-setq%
    (lambda (_%self299156%_ _%stx299157%_)
      (let ((_%self299166%_ _%self299156%_))
        (gxc#__expression-subst-setq% _%self299166%_ _%stx299157%_))))
  (define gxc#__expression-subst*-setq%
    (lambda (_%self299060%_ _%stx299061%_)
      (let* ((_%self299070%_ _%self299060%_)
             (_%$%g299082299099%_
              (lambda (_%$%g299083299096%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g299083299096%_))))
             (_%$%g299081299153%_
              (lambda (_%$%g299083299102%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g299083299102%_))
                    (let ((_%$%e299086299104%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g299083299102%_))))
                      (let ((_%$%hd299087299107%_ (##car _%$%e299086299104%_))
                            (_%$%tl299088299109%_ (##cdr _%$%e299086299104%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl299088299109%_))
                            (let ((_%$%e299089299112%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl299088299109%_))))
                              (let ((_%$%hd299090299115%_
                                     (##car _%$%e299089299112%_))
                                    (_%$%tl299091299117%_
                                     (##cdr _%$%e299089299112%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl299091299117%_))
                                    (let ((_%$%e299092299120%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl299091299117%_))))
                                      (let ((_%$%hd299093299123%_
                                             (##car _%$%e299092299120%_))
                                            (_%$%tl299094299125%_
                                             (##cdr _%$%e299092299120%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl299094299125%_))
                                            (let ((_%new-expr299150%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-e__1
                                                      _%self299070%_
                                                      _%$%hd299093299123%_)))
                                                  (_%new-xid299151%_
                                                   (let ((_%$e299146%_
                                                          (let ((__tmp300176
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%sub299144%_)
                           (let ((__tmp300177 (car _%sub299144%_)))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%hd299090299115%_
                              __tmp300177))))
                        (__tmp300175
                         (##unchecked-structure-ref
                          _%self299070%_
                          '1
                          '#f
                          '#f)))
                    (##fast-call find __tmp300176 __tmp300175))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$e299146%_
                                                         (cdr _%$e299146%_)
                                                         _%$%hd299090299115%_))))
                                              (let ((__tmp300178
                                                     (cons '%#set!
                                                           (cons _%new-xid299151%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%new-expr299150%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (##fast-call
                                                 gxc#xform-wrap-source
                                                 __tmp300178
                                                 _%stx299061%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g299082299099%_
                                               _%$%g299083299102%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g299082299099%_
                                       _%$%g299083299102%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g299082299099%_ _%$%g299083299102%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g299082299099%_ _%$%g299083299102%_))))))
        (declare (not safe))
        (_%$%g299081299153%_ _%stx299061%_))))
  (define gxc#expression-subst*-setq%
    (lambda (_%self299038%_ _%stx299039%_)
      (let ((_%self299048%_ _%self299038%_))
        (gxc#__expression-subst*-setq% _%self299048%_ _%stx299039%_))))
  (define gxc#__inline-subst-ref%
    (lambda (_%self298959%_ _%stx298960%_)
      (let* ((_%self298969%_ _%self298959%_)
             (_%$%g298981298994%_
              (lambda (_%$%g298982298991%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g298982298991%_))))
             (_%$%g298980299035%_
              (lambda (_%$%g298982298997%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g298982298997%_))
                    (let ((_%$%e298984298999%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g298982298997%_))))
                      (let ((_%$%hd298985299002%_ (##car _%$%e298984298999%_))
                            (_%$%tl298986299004%_ (##cdr _%$%e298984298999%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl298986299004%_))
                            (let ((_%$%e298987299007%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl298986299004%_))))
                              (let ((_%$%hd298988299010%_
                                     (##car _%$%e298987299007%_))
                                    (_%$%tl298989299012%_
                                     (##cdr _%$%e298987299007%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl298989299012%_))
                                    (let ((_%$e299029%_
                                           (let ((__tmp300180
                                                  (lambda (_%sub299027%_)
                                                    (let ((__tmp300181
                                                           (car _%sub299027%_)))
                                                      (##fast-call
                                                       gxc#compile-free-identifier=?
                                                       _%$%hd298988299010%_
                                                       __tmp300181))))
                                                 (__tmp300179
                                                  (##unchecked-structure-ref
                                                   _%self298969%_
                                                   '1
                                                   '#f
                                                   '#f)))
                                             (##fast-call
                                              find
                                              __tmp300180
                                              __tmp300179))))
                                      (if _%$e299029%_
                                          (let* ((_%sub299032%_ _%$e299029%_)
                                                 (__tmp300182
                                                  (cdr _%sub299032%_)))
                                            (##fast-call
                                             gxc#xform-wrap-source
                                             __tmp300182
                                             _%stx298960%_))
                                          _%stx298960%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g298981298994%_
                                       _%$%g298982298997%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298981298994%_ _%$%g298982298997%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g298981298994%_ _%$%g298982298997%_))))))
        (declare (not safe))
        (_%$%g298980299035%_ _%stx298960%_))))
  (define gxc#inline-subst-ref%
    (lambda (_%self298937%_ _%stx298938%_)
      (let ((_%self298947%_ _%self298937%_))
        (gxc#__inline-subst-ref% _%self298947%_ _%stx298938%_))))
  (define gxc#__inline-subst-setq%
    (lambda (_%self298848%_ _%stx298849%_)
      (let* ((_%self298858%_ _%self298848%_)
             (_%$%g298870298887%_
              (lambda (_%$%g298871298884%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g298871298884%_))))
             (_%$%g298869298934%_
              (lambda (_%$%g298871298890%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g298871298890%_))
                    (let ((_%$%e298874298892%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g298871298890%_))))
                      (let ((_%$%hd298875298895%_ (##car _%$%e298874298892%_))
                            (_%$%tl298876298897%_ (##cdr _%$%e298874298892%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl298876298897%_))
                            (let ((_%$%e298877298900%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl298876298897%_))))
                              (let ((_%$%hd298878298903%_
                                     (##car _%$%e298877298900%_))
                                    (_%$%tl298879298905%_
                                     (##cdr _%$%e298877298900%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl298879298905%_))
                                    (let ((_%$%e298880298908%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl298879298905%_))))
                                      (let ((_%$%hd298881298911%_
                                             (##car _%$%e298880298908%_))
                                            (_%$%tl298882298913%_
                                             (##cdr _%$%e298880298908%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl298882298913%_))
                                            (if (let ((__tmp300184
                                                       (lambda (_%sub298932%_)
                                                         (let ((__tmp300185
                                                                (car _%sub298932%_)))
                                                           (##fast-call
                                                            gxc#compile-free-identifier=?
                                                            _%$%hd298878298903%_
                                                            __tmp300185))))
                                                      (__tmp300183
                                                       (##unchecked-structure-ref
                                                        _%self298858%_
                                                        '1
                                                        '#f
                                                        '#f)))
                                                  (##fast-call
                                                   find
                                                   __tmp300184
                                                   __tmp300183))
                                                (let ()
                                                  (declare (not safe))
                                                  (gxc#raise-compile-error
                                                   '"mutating inline substitution"
                                                   _%stx298849%_
                                                   _%$%hd298878298903%_))
                                                (let ((__tmp300186
                                                       (cons '%#set!
                                                             (cons _%$%hd298878298903%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self298858%_
                                    _%$%hd298881298911%_))
                                 '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#xform-wrap-source
                                                   __tmp300186
                                                   _%stx298849%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g298870298887%_
                                               _%$%g298871298890%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g298870298887%_
                                       _%$%g298871298890%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298870298887%_ _%$%g298871298890%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g298870298887%_ _%$%g298871298890%_))))))
        (declare (not safe))
        (_%$%g298869298934%_ _%stx298849%_))))
  (define gxc#inline-subst-setq%
    (lambda (_%self298826%_ _%stx298827%_)
      (let ((_%self298836%_ _%self298826%_))
        (gxc#__inline-subst-setq% _%self298836%_ _%stx298827%_))))
  (define gxc#__collect-runtime-refs-ref%
    (lambda (_%self298692%_ _%stx298693%_)
      (let* ((_%self298702%_ _%self298692%_)
             (_%$%g298714298727%_
              (lambda (_%$%g298715298724%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g298715298724%_))))
             (_%$%g298713298823%_
              (lambda (_%$%g298715298730%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g298715298730%_))
                    (let ((_%$%e298717298732%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g298715298730%_))))
                      (let ((_%$%hd298718298735%_ (##car _%$%e298717298732%_))
                            (_%$%tl298719298737%_ (##cdr _%$%e298717298732%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl298719298737%_))
                            (let ((_%$%e298720298740%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl298719298737%_))))
                              (let ((_%$%hd298721298743%_
                                     (##car _%$%e298720298740%_))
                                    (_%$%tl298722298745%_
                                     (##cdr _%$%e298720298740%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl298722298745%_))
                                    (let* ((_%eid298760%_
                                            (let ()
                                              (##fast-call
                                               gxc#identifier-symbol
                                               _%$%hd298721298743%_)))
                                           (_%h298771%_
                                            (##unchecked-structure-ref
                                             _%self298702%_
                                             '1
                                             '#f
                                             '#f))
                                           (_%key298774%_ _%eid298760%_)
                                           (_%update298777%_ 1+)
                                           (_%default298780%_ '0)
                                           (_%key298805%_
                                            (let ((_%owner298797%_ _%h298771%_)
                                                  (_%candidate298799%_
                                                   _%key298774%_))
                                              _%candidate298799%_))
                                           (_%update298821%_
                                            (let ((_%owner298807%_ _%h298771%_)
                                                  (_%candidate298809%_
                                                   _%update298777%_))
                                              _%candidate298809%_)))
                                      (##fast-call
                                       __hash-update!__case1
                                       _%h298771%_
                                       _%key298805%_
                                       _%update298821%_
                                       _%default298780%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g298714298727%_
                                       _%$%g298715298730%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298714298727%_ _%$%g298715298730%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g298714298727%_ _%$%g298715298730%_))))))
        (declare (not safe))
        (_%$%g298713298823%_ _%stx298693%_))))
  (define gxc#collect-runtime-refs-ref%
    (lambda (_%self298670%_ _%stx298671%_)
      (let ((_%self298680%_ _%self298670%_))
        (gxc#__collect-runtime-refs-ref% _%self298680%_ _%stx298671%_))))
  (define gxc#__collect-runtime-refs-setq%
    (lambda (_%self298520%_ _%stx298521%_)
      (let* ((_%self298530%_ _%self298520%_)
             (_%$%g298542298559%_
              (lambda (_%$%g298543298556%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g298543298556%_))))
             (_%$%g298541298667%_
              (lambda (_%$%g298543298562%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g298543298562%_))
                    (let ((_%$%e298546298564%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g298543298562%_))))
                      (let ((_%$%hd298547298567%_ (##car _%$%e298546298564%_))
                            (_%$%tl298548298569%_ (##cdr _%$%e298546298564%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl298548298569%_))
                            (let ((_%$%e298549298572%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl298548298569%_))))
                              (let ((_%$%hd298550298575%_
                                     (##car _%$%e298549298572%_))
                                    (_%$%tl298551298577%_
                                     (##cdr _%$%e298549298572%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl298551298577%_))
                                    (let ((_%$%e298552298580%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl298551298577%_))))
                                      (let ((_%$%hd298553298583%_
                                             (##car _%$%e298552298580%_))
                                            (_%$%tl298554298585%_
                                             (##cdr _%$%e298552298580%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl298554298585%_))
                                            (let ((_%eid298604%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#identifier-symbol
                                                      _%$%hd298550298575%_))))
                                              (let* ((_%h298615%_
                                                      (##unchecked-structure-ref
                                                       _%self298530%_
                                                       '1
                                                       '#f
                                                       '#f))
                                                     (_%key298618%_
                                                      _%eid298604%_)
                                                     (_%update298621%_ 1+)
                                                     (_%default298624%_ '0)
                                                     (_%key298649%_
                                                      (let ((_%owner298641%_
                                                             _%h298615%_)
                                                            (_%candidate298643%_
                                                             _%key298618%_))
                                                        _%candidate298643%_))
                                                     (_%update298665%_
                                                      (let ((_%owner298651%_
                                                             _%h298615%_)
                                                            (_%candidate298653%_
                                                             _%update298621%_))
                                                        _%candidate298653%_)))
                                                (##fast-call
                                                 __hash-update!__case1
                                                 _%h298615%_
                                                 _%key298649%_
                                                 _%update298665%_
                                                 _%default298624%_))
                                              (let ()
                                                (##fast-call
                                                 gxc#compile-e__1
                                                 _%self298530%_
                                                 _%$%hd298553298583%_)))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g298542298559%_
                                               _%$%g298543298562%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g298542298559%_
                                       _%$%g298543298562%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298542298559%_ _%$%g298543298562%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g298542298559%_ _%$%g298543298562%_))))))
        (declare (not safe))
        (_%$%g298541298667%_ _%stx298521%_))))
  (define gxc#collect-runtime-refs-setq%
    (lambda (_%self298498%_ _%stx298499%_)
      (let ((_%self298508%_ _%self298498%_))
        (gxc#__collect-runtime-refs-setq% _%self298508%_ _%stx298499%_))))
  (define gxc#find-body%
    (lambda (_%self298413%_ _%stx298414%_)
      (let* ((_%$%g298416298435%_
              (lambda (_%$%g298417298432%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g298417298432%_))))
             (_%$%g298415298495%_
              (lambda (_%$%g298417298438%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g298417298438%_))
                    (let ((_%$%e298419298440%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g298417298438%_))))
                      (let ((_%$%hd298420298443%_ (##car _%$%e298419298440%_))
                            (_%$%tl298421298445%_ (##cdr _%$%e298419298440%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl298421298445%_))
                            (let ((_g300187_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl298421298445%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target298422298448%_
                                       (##values-ref _g300187_ 0))
                                      (_%$%tl298424298450%_
                                       (##values-ref _g300187_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl298424298450%_))
                                      (letrec ((_%$%loop298425298453%_
                                                (lambda (_%$%hd298423298456%_
                                                         _%$%expr298429298458%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd298423298456%_))
                                                      (let ((_%$%e298426298460%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd298423298456%_))))
                                                        (let ((_%$%lp-hd298427298463%_
                                                               (##car _%$%e298426298460%_))
                                                              (_%$%lp-tl298428298465%_
                                                               (##cdr _%$%e298426298460%_)))
                                                          (let ((__tmp300188
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd298427298463%_
                               _%$%expr298429298458%_)))
                    (declare (not safe))
                    (_%$%loop298425298453%_
                     _%$%lp-tl298428298465%_
                     __tmp300188))))
              (let ((_%$%expr298430298468%_ (reverse _%$%expr298429298458%_)))
                (let ((__tmp300191
                       (lambda (_%$%g298483298485%_)
                         (let ()
                           (##fast-call
                            gxc#compile-e__1
                            _%self298413%_
                            _%$%g298483298485%_))))
                      (__tmp300189
                       (let ((__tmp300190
                              (lambda (_%$%g298487298490%_ _%$%g298488298492%_)
                                (cons _%$%g298487298490%_
                                      _%$%g298488298492%_))))
                         (##fast-call
                          foldr__0
                          __tmp300190
                          '()
                          _%$%expr298430298468%_))))
                  (##fast-call ormap__0 __tmp300191 __tmp300189)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop298425298453%_
                                           _%$%target298422298448%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g298416298435%_
                                         _%$%g298417298438%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298416298435%_ _%$%g298417298438%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g298416298435%_ _%$%g298417298438%_))))))
        (declare (not safe))
        (_%$%g298415298495%_ _%stx298414%_))))
  (define gxc#find-begin-syntax%
    (lambda (_%self298409%_ _%stx298410%_)
      (let ((__tmp300193
             (lambda () (gxc#find-body% _%self298409%_ _%stx298410%_)))
            (__tmp300192
             (fx+ (let () (declare (not safe)) (gx#current-expander-phi)) '1)))
        (##fast-call
         call-with-parameters__1
         __tmp300193
         gx#current-expander-phi
         __tmp300192))))
  (define gxc#find-case-lambda%
    (lambda (_%self298302%_ _%stx298303%_)
      (let* ((_%$%g298305298330%_
              (lambda (_%$%g298306298327%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g298306298327%_))))
             (_%$%g298304298406%_
              (lambda (_%$%g298306298333%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g298306298333%_))
                    (let ((_%$%e298308298335%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g298306298333%_))))
                      (let ((_%$%hd298309298338%_ (##car _%$%e298308298335%_))
                            (_%$%tl298310298340%_ (##cdr _%$%e298308298335%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl298310298340%_))
                            (let ((_g300194_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl298310298340%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target298311298343%_
                                       (##values-ref _g300194_ 0))
                                      (_%$%tl298313298345%_
                                       (##values-ref _g300194_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl298313298345%_))
                                      (letrec ((_%$%loop298314298348%_
                                                (lambda (_%$%hd298312298351%_
                                                         _%$%body298318298353%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd298312298351%_))
                                                      (let ((_%$%e298315298355%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd298312298351%_))))
                                                        (let ((_%$%lp-hd298316298358%_
                                                               (##car _%$%e298315298355%_))
                                                              (_%$%lp-tl298317298360%_
                                                               (##cdr _%$%e298315298355%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd298316298358%_))
                      (let ((_%$%e298320298363%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd298316298358%_))))
                        (let ((_%$%hd298321298366%_
                               (##car _%$%e298320298363%_))
                              (_%$%tl298322298368%_
                               (##cdr _%$%e298320298363%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl298322298368%_))
                              (let ((_%$%e298323298371%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl298322298368%_))))
                                (let ((_%$%hd298324298374%_
                                       (##car _%$%e298323298371%_))
                                      (_%$%tl298325298376%_
                                       (##cdr _%$%e298323298371%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl298325298376%_))
                                      (let ((__tmp300195
                                             (cons _%$%hd298324298374%_
                                                   _%$%body298318298353%_)))
                                        (declare (not safe))
                                        (_%$%loop298314298348%_
                                         _%$%lp-tl298317298360%_
                                         __tmp300195))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g298305298330%_
                                         _%$%g298306298333%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g298305298330%_ _%$%g298306298333%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g298305298330%_ _%$%g298306298333%_)))))
              (let ((_%$%body298319298379%_ (reverse _%$%body298318298353%_)))
                (let ((__tmp300198
                       (lambda (_%$%g298394298396%_)
                         (let ()
                           (##fast-call
                            gxc#compile-e__1
                            _%self298302%_
                            _%$%g298394298396%_))))
                      (__tmp300196
                       (let ((__tmp300197
                              (lambda (_%$%g298398298401%_ _%$%g298399298403%_)
                                (cons _%$%g298398298401%_
                                      _%$%g298399298403%_))))
                         (##fast-call
                          foldr__0
                          __tmp300197
                          '()
                          _%$%body298319298379%_))))
                  (##fast-call ormap__0 __tmp300198 __tmp300196)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop298314298348%_
                                           _%$%target298311298343%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g298305298330%_
                                         _%$%g298306298333%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298305298330%_ _%$%g298306298333%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g298305298330%_ _%$%g298306298333%_))))))
        (declare (not safe))
        (_%$%g298304298406%_ _%stx298303%_))))
  (define gxc#find-let-values%
    (lambda (_%self298156%_ _%stx298157%_)
      (let* ((_%$%g298159298194%_
              (lambda (_%$%g298160298191%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g298160298191%_))))
             (_%$%g298158298299%_
              (lambda (_%$%g298160298197%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g298160298197%_))
                    (let ((_%$%e298164298199%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g298160298197%_))))
                      (let ((_%$%hd298165298202%_ (##car _%$%e298164298199%_))
                            (_%$%tl298166298204%_ (##cdr _%$%e298164298199%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl298166298204%_))
                            (let ((_%$%e298167298207%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl298166298204%_))))
                              (let ((_%$%hd298168298210%_
                                     (##car _%$%e298167298207%_))
                                    (_%$%tl298169298212%_
                                     (##cdr _%$%e298167298207%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd298168298210%_))
                                    (let ((_g300199_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd298168298210%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target298170298215%_
                                               (##values-ref _g300199_ 0))
                                              (_%$%tl298172298217%_
                                               (##values-ref _g300199_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl298172298217%_))
                                              (letrec ((_%$%loop298173298220%_
                                                        (lambda (_%$%hd298171298223%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr298177298225%_
                         _%$%bind298178298226%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd298171298223%_))
                      (let ((_%$%e298174298228%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd298171298223%_))))
                        (let ((_%$%lp-hd298175298231%_
                               (##car _%$%e298174298228%_))
                              (_%$%lp-tl298176298233%_
                               (##cdr _%$%e298174298228%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd298175298231%_))
                              (let ((_%$%e298181298236%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd298175298231%_))))
                                (let ((_%$%hd298182298239%_
                                       (##car _%$%e298181298236%_))
                                      (_%$%tl298183298241%_
                                       (##cdr _%$%e298181298236%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl298183298241%_))
                                      (let ((_%$%e298184298244%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl298183298241%_))))
                                        (let ((_%$%hd298185298247%_
                                               (##car _%$%e298184298244%_))
                                              (_%$%tl298186298249%_
                                               (##cdr _%$%e298184298244%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl298186298249%_))
                                              (let ((__tmp300201
                                                     (cons _%$%hd298185298247%_
                                                           _%$%expr298177298225%_))
                                                    (__tmp300200
                                                     (cons _%$%hd298182298239%_
                                                           _%$%bind298178298226%_)))
                                                (declare (not safe))
                                                (_%$%loop298173298220%_
                                                 _%$%lp-tl298176298233%_
                                                 __tmp300201
                                                 __tmp300200))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g298159298194%_
                                                 _%$%g298160298197%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g298159298194%_
                                         _%$%g298160298197%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g298159298194%_ _%$%g298160298197%_)))))
                      (let ((_%$%expr298179298252%_
                             (reverse _%$%expr298177298225%_))
                            (_%$%bind298180298253%_
                             (reverse _%$%bind298178298226%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl298169298212%_))
                            (let ((_%$%e298187298255%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl298169298212%_))))
                              (let ((_%$%hd298188298258%_
                                     (##car _%$%e298187298255%_))
                                    (_%$%tl298189298260%_
                                     (##cdr _%$%e298187298255%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl298189298260%_))
                                    (let ((_%$e298296%_
                                           (let ((__tmp300204
                                                  (lambda (_%$%g298284298286%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self298156%_
                                                       _%$%g298284298286%_))))
                                                 (__tmp300202
                                                  (let ((__tmp300203
                                                         (lambda (_%$%g298288298291%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g298289298293%_)
                   (cons _%$%g298288298291%_ _%$%g298289298293%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp300203
                                                     '()
                                                     _%$%expr298179298252%_))))
                                             (##fast-call
                                              ormap__0
                                              __tmp300204
                                              __tmp300202))))
                                      (if _%$e298296%_
                                          _%$e298296%_
                                          (let ()
                                            (##fast-call
                                             gxc#compile-e__1
                                             _%self298156%_
                                             _%$%hd298188298258%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g298159298194%_
                                       _%$%g298160298197%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298159298194%_ _%$%g298160298197%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop298173298220%_
                                                   _%$%target298170298215%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g298159298194%_
                                                 _%$%g298160298197%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g298159298194%_
                                       _%$%g298160298197%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298159298194%_ _%$%g298160298197%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g298159298194%_ _%$%g298160298197%_))))))
        (declare (not safe))
        (_%$%g298158298299%_ _%stx298157%_))))
  (define gxc#__find-var-refs-ref%
    (lambda (_%self298081%_ _%stx298082%_)
      (let* ((_%self298091%_ _%self298081%_)
             (_%$%g298103298116%_
              (lambda (_%$%g298104298113%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g298104298113%_))))
             (_%$%g298102298153%_
              (lambda (_%$%g298104298119%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g298104298119%_))
                    (let ((_%$%e298106298121%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g298104298119%_))))
                      (let ((_%$%hd298107298124%_ (##car _%$%e298106298121%_))
                            (_%$%tl298108298126%_ (##cdr _%$%e298106298121%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl298108298126%_))
                            (let ((_%$%e298109298129%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl298108298126%_))))
                              (let ((_%$%hd298110298132%_
                                     (##car _%$%e298109298129%_))
                                    (_%$%tl298111298134%_
                                     (##cdr _%$%e298109298129%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl298111298134%_))
                                    (let ((__tmp300206
                                           (lambda (_%$%g298148298150%_)
                                             (let ()
                                               (##fast-call
                                                gxc#compile-free-identifier=?
                                                _%$%hd298110298132%_
                                                _%$%g298148298150%_))))
                                          (__tmp300205
                                           (##unchecked-structure-ref
                                            _%self298091%_
                                            '1
                                            '#f
                                            '#f)))
                                      (##fast-call
                                       find
                                       __tmp300206
                                       __tmp300205))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g298103298116%_
                                       _%$%g298104298119%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g298103298116%_ _%$%g298104298119%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g298103298116%_ _%$%g298104298119%_))))))
        (declare (not safe))
        (_%$%g298102298153%_ _%stx298082%_))))
  (define gxc#find-var-refs-ref%
    (lambda (_%self298059%_ _%stx298060%_)
      (let ((_%self298069%_ _%self298059%_))
        (gxc#__find-var-refs-ref% _%self298069%_ _%stx298060%_))))
  (define gxc#__find-var-refs-setq%
    (lambda (_%self297965%_ _%stx297966%_)
      (let* ((_%self297975%_ _%self297965%_)
             (_%$%g297987298004%_
              (lambda (_%$%g297988298001%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g297988298001%_))))
             (_%$%g297986298056%_
              (lambda (_%$%g297988298007%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g297988298007%_))
                    (let ((_%$%e297991298009%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g297988298007%_))))
                      (let ((_%$%hd297992298012%_ (##car _%$%e297991298009%_))
                            (_%$%tl297993298014%_ (##cdr _%$%e297991298009%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl297993298014%_))
                            (let ((_%$%e297994298017%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl297993298014%_))))
                              (let ((_%$%hd297995298020%_
                                     (##car _%$%e297994298017%_))
                                    (_%$%tl297996298022%_
                                     (##cdr _%$%e297994298017%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl297996298022%_))
                                    (let ((_%$%e297997298025%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl297996298022%_))))
                                      (let ((_%$%hd297998298028%_
                                             (##car _%$%e297997298025%_))
                                            (_%$%tl297999298030%_
                                             (##cdr _%$%e297997298025%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl297999298030%_))
                                            (let ((_%$e298053%_
                                                   (let ((__tmp300208
                                                          (lambda (_%$%g298048298050%_)
                                                            (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%hd297995298020%_
                                                               _%$%g298048298050%_))))
                                                         (__tmp300207
                                                          (##unchecked-structure-ref
                                                           _%self297975%_
                                                           '1
                                                           '#f
                                                           '#f)))
                                                     (##fast-call
                                                      find
                                                      __tmp300208
                                                      __tmp300207))))
                                              (if _%$e298053%_
                                                  _%$e298053%_
                                                  (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%self297975%_
                                                     _%$%hd297998298028%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g297987298004%_
                                               _%$%g297988298007%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g297987298004%_
                                       _%$%g297988298007%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g297987298004%_ _%$%g297988298007%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g297987298004%_ _%$%g297988298007%_))))))
        (declare (not safe))
        (_%$%g297986298056%_ _%stx297966%_))))
  (define gxc#find-var-refs-setq%
    (lambda (_%self297943%_ _%stx297944%_)
      (let ((_%self297953%_ _%self297943%_))
        (gxc#__find-var-refs-setq% _%self297953%_ _%stx297944%_)))))
