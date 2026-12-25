(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#current-compile-method (make-parameter '#f))
  (define gxc#compile-e__0
    (lambda (_%stx266129%_)
      (if gxc#__DEBUG-COMPILE
          (let ((__tmp266380
                 (let () (##fast-call gx#syntax->datum _%stx266129%_))))
            (declare (not safe))
            (displayln '"@compile " __tmp266380))
          '#!void)
      (let* ((_%self266131%_
              (let () (declare (not safe)) (gxc#current-compile-method)))
             (_%$e266133%_
              (let ((__tmp266381 (gxc#stx-car-e _%stx266129%_)))
                (##fast-call method-ref _%self266131%_ __tmp266381))))
        (if _%$e266133%_
            (let ((_%method266136%_ _%$e266133%_))
              (declare (not safe))
              (let ((_%$e266139%_ (##fast-call gx#stx-source _%stx266129%_)))
                (if _%$e266139%_
                    (let ((_%source266142%_ _%$e266139%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (_%method266136%_ _%self266131%_ _%stx266129%_))
                       gxc#current-compile-context
                       (cons (list '@ _%source266142%_)
                             (let ((_%$e266146%_
                                    (gxc#current-compile-context)))
                               (if _%$e266146%_ _%$e266146%_ '())))))
                    (_%method266136%_ _%self266131%_ _%stx266129%_))))
            (let ((__tmp266383 (gxc#stx-car-e _%stx266129%_))
                  (__tmp266382
                   (let () (##fast-call gx#syntax->datum _%stx266129%_))))
              (declare (not safe))
              (error '"missing method"
                     _%self266131%_
                     __tmp266383
                     __tmp266382))))))
  (define gxc#compile-e__1
    (lambda (_%self266151%_ _%stx266152%_)
      (if gxc#__DEBUG-COMPILE
          (let ((__tmp266384
                 (let () (##fast-call gx#syntax->datum _%stx266152%_))))
            (declare (not safe))
            (displayln '"@compile " __tmp266384))
          '#!void)
      (let ((_%$e266154%_
             (let ((__tmp266385 (gxc#stx-car-e _%stx266152%_)))
               (##fast-call method-ref _%self266151%_ __tmp266385))))
        (if _%$e266154%_
            (let ((_%method266157%_ _%$e266154%_))
              (declare (not safe))
              (let ((_%$e266160%_ (##fast-call gx#stx-source _%stx266152%_)))
                (if _%$e266160%_
                    (let ((_%source266163%_ _%$e266160%_))
                      (##fast-call
                       call-with-parameters__1
                       (lambda ()
                         (_%method266157%_ _%self266151%_ _%stx266152%_))
                       gxc#current-compile-context
                       (cons (list '@ _%source266163%_)
                             (let ((_%$e266167%_
                                    (gxc#current-compile-context)))
                               (if _%$e266167%_ _%$e266167%_ '())))))
                    (_%method266157%_ _%self266151%_ _%stx266152%_))))
            (let ((__tmp266387 (gxc#stx-car-e _%stx266152%_))
                  (__tmp266386
                   (let () (##fast-call gx#syntax->datum _%stx266152%_))))
              (declare (not safe))
              (error '"missing method"
                     _%self266151%_
                     __tmp266387
                     __tmp266386))))))
  (define gxc#compile-e
    (lambda (_g266388_ #!optional (_g266389_ '#!missing-argument))
      (cond ((##eq? _g266389_ '#!missing-argument)
             (gxc#compile-e__0 _g266388_))
            (else (gxc#compile-e__1 _g266388_ _g266389_)))))
  (define gxc#stx-car-e
    (lambda (_%stx266127%_)
      (let ((__tmp266390
             (##car (let () (##fast-call gx#stx-e _%stx266127%_)))))
        (##fast-call gx#stx-e __tmp266390))))
  (define gxc#void-method (lambda (_%self266124%_ _%stx266125%_) '#!void))
  (define gxc#false-method (lambda (_%self266121%_ _%stx266122%_) '#f))
  (define gxc#true-method (lambda (_%self266118%_ _%stx266119%_) '#t))
  (define gxc#identity-method
    (lambda (_%self266115%_ _%stx266116%_) _%stx266116%_))
  (define gxc#::void-expression::t
    (let ((__tmp266391 (list)))
      (##fast-call
       make-class-type
       'gxc#::void-expression::t
       '::void-expression
       __tmp266391
       '()
       '()
       '#f)))
  (define gxc#::void-expression?
    (let () (##fast-call __make-class-predicate gxc#::void-expression::t)))
  (define gxc#make-::void-expression
    (lambda _%$args266112%_
      (##apply make-instance gxc#::void-expression::t _%$args266112%_)))
  (define gxc#::void-expression-bind-methods!
    (let ((__tmp266392
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#begin-annotation
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#lambda
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#case-lambda
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#let-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#letrec-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#letrec*-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#quote
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#quote-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#call
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#call-unchecked
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#if
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-instance?
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-instance?
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-direct-set!
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-unchecked-ref
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-expression::t
                '%#struct-unchecked-set!
                gxc#void-method))
             (let () (##fast-call __seal-class! gxc#::void-expression::t)))))
      (##fast-call make-atomic-promise __tmp266392)))
  (define gxc#::void-special-form::t
    (let ((__tmp266393 (list)))
      (##fast-call
       make-class-type
       'gxc#::void-special-form::t
       '::void-special-form
       __tmp266393
       '()
       '()
       '#f)))
  (define gxc#::void-special-form?
    (let () (##fast-call __make-class-predicate gxc#::void-special-form::t)))
  (define gxc#make-::void-special-form
    (lambda _%$args266108%_
      (##apply make-instance gxc#::void-special-form::t _%$args266108%_)))
  (define gxc#::void-special-form-bind-methods!
    (let ((__tmp266394
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#begin-foreign
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#module
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#import
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#export
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#provide
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#extern
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-values
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-alias
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#define-runtime
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::void-special-form::t
                '%#declare
                gxc#void-method))
             (let () (##fast-call __seal-class! gxc#::void-special-form::t)))))
      (##fast-call make-atomic-promise __tmp266394)))
  (define gxc#::void::t
    (let ((__tmp266395
           (list gxc#::void-special-form::t gxc#::void-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::void::t
       '::void
       __tmp266395
       '()
       '()
       '#f)))
  (define gxc#::void?
    (let () (##fast-call __make-class-predicate gxc#::void::t)))
  (define gxc#make-::void
    (lambda _%$args266104%_
      (##apply make-instance gxc#::void::t _%$args266104%_)))
  (define gxc#::void-bind-methods!
    (let ((__tmp266396
           (lambda ()
             (force gxc#::void-special-form-bind-methods!)
             (force gxc#::void-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::void::t)))))
      (##fast-call make-atomic-promise __tmp266396)))
  (define gxc#::walk-expression::t
    (let ((__tmp266397 (list gxc#::void-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::walk-expression::t
       '::walk-expression
       __tmp266397
       '()
       '()
       '#f)))
  (define gxc#::walk-expression?
    (let () (##fast-call __make-class-predicate gxc#::walk-expression::t)))
  (define gxc#make-::walk-expression
    (lambda _%$args266100%_
      (##apply make-instance gxc#::walk-expression::t _%$args266100%_)))
  (define gxc#::walk-expression-bind-methods!
    (let ((__tmp266398
           (lambda ()
             (force gxc#::void-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#case-lambda
                gxc#apply-body-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#let-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#letrec-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#letrec*-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#call
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#call-unchecked
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#if
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-instance?
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-instance?
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-direct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-unchecked-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::walk-expression::t
                '%#struct-unchecked-set!
                gxc#apply-operands))
             (let () (##fast-call __seal-class! gxc#::walk-expression::t)))))
      (##fast-call make-atomic-promise __tmp266398)))
  (define gxc#::false-expression::t
    (let ((__tmp266399 (list)))
      (##fast-call
       make-class-type
       'gxc#::false-expression::t
       '::false-expression
       __tmp266399
       '()
       '()
       '#f)))
  (define gxc#::false-expression?
    (let () (##fast-call __make-class-predicate gxc#::false-expression::t)))
  (define gxc#make-::false-expression
    (lambda _%$args266096%_
      (##apply make-instance gxc#::false-expression::t _%$args266096%_)))
  (define gxc#::false-expression-bind-methods!
    (let ((__tmp266400
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#begin-annotation
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#lambda
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#case-lambda
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#let-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#letrec-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#letrec*-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#quote
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#quote-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#call
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#call-unchecked
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#if
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-instance?
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-instance?
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-direct-set!
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-unchecked-ref
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-expression::t
                '%#struct-unchecked-set!
                gxc#false-method))
             (let () (##fast-call __seal-class! gxc#::false-expression::t)))))
      (##fast-call make-atomic-promise __tmp266400)))
  (define gxc#::false-special-form::t
    (let ((__tmp266401 (list)))
      (##fast-call
       make-class-type
       'gxc#::false-special-form::t
       '::false-special-form
       __tmp266401
       '()
       '()
       '#f)))
  (define gxc#::false-special-form?
    (let () (##fast-call __make-class-predicate gxc#::false-special-form::t)))
  (define gxc#make-::false-special-form
    (lambda _%$args266092%_
      (##apply make-instance gxc#::false-special-form::t _%$args266092%_)))
  (define gxc#::false-special-form-bind-methods!
    (let ((__tmp266402
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#begin-foreign
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#module
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#import
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#export
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#provide
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#extern
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-values
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-syntax
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-alias
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#define-runtime
                gxc#false-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::false-special-form::t
                '%#declare
                gxc#false-method))
             (let ()
               (##fast-call __seal-class! gxc#::false-special-form::t)))))
      (##fast-call make-atomic-promise __tmp266402)))
  (define gxc#::false::t
    (let ((__tmp266403
           (list gxc#::false-special-form::t gxc#::false-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::false::t
       '::false
       __tmp266403
       '()
       '()
       '#f)))
  (define gxc#::false?
    (let () (##fast-call __make-class-predicate gxc#::false::t)))
  (define gxc#make-::false
    (lambda _%$args266088%_
      (##apply make-instance gxc#::false::t _%$args266088%_)))
  (define gxc#::false-bind-methods!
    (let ((__tmp266404
           (lambda ()
             (force gxc#::false-special-form-bind-methods!)
             (force gxc#::false-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::false::t)))))
      (##fast-call make-atomic-promise __tmp266404)))
  (define gxc#::identity-expression::t
    (let ((__tmp266405 (list)))
      (##fast-call
       make-class-type
       'gxc#::identity-expression::t
       '::identity-expression
       __tmp266405
       '()
       '()
       '#f)))
  (define gxc#::identity-expression?
    (let () (##fast-call __make-class-predicate gxc#::identity-expression::t)))
  (define gxc#make-::identity-expression
    (lambda _%$args266084%_
      (##apply make-instance gxc#::identity-expression::t _%$args266084%_)))
  (define gxc#::identity-expression-bind-methods!
    (let ((__tmp266406
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#begin-annotation
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#lambda
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#case-lambda
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#let-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#letrec-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#letrec*-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#quote
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#call
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#call-unchecked
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#if
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-instance?
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-instance?
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-direct-set!
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-unchecked-ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-expression::t
                '%#struct-unchecked-set!
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::identity-expression::t)))))
      (##fast-call make-atomic-promise __tmp266406)))
  (define gxc#::identity-special-form::t
    (let ((__tmp266407 (list)))
      (##fast-call
       make-class-type
       'gxc#::identity-special-form::t
       '::identity-special-form
       __tmp266407
       '()
       '()
       '#f)))
  (define gxc#::identity-special-form?
    (let ()
      (##fast-call __make-class-predicate gxc#::identity-special-form::t)))
  (define gxc#make-::identity-special-form
    (lambda _%$args266080%_
      (##apply make-instance gxc#::identity-special-form::t _%$args266080%_)))
  (define gxc#::identity-special-form-bind-methods!
    (let ((__tmp266408
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#begin-foreign
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#module
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#import
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#export
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#provide
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#extern
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-values
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-alias
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#define-runtime
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::identity-special-form::t
                '%#declare
                gxc#identity-method))
             (let ()
               (##fast-call __seal-class! gxc#::identity-special-form::t)))))
      (##fast-call make-atomic-promise __tmp266408)))
  (define gxc#::identity::t
    (let ((__tmp266409
           (list gxc#::identity-special-form::t gxc#::identity-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::identity::t
       '::identity
       __tmp266409
       '()
       '()
       '#f)))
  (define gxc#::identity?
    (let () (##fast-call __make-class-predicate gxc#::identity::t)))
  (define gxc#make-::identity
    (lambda _%$args266076%_
      (##apply make-instance gxc#::identity::t _%$args266076%_)))
  (define gxc#::identity-bind-methods!
    (let ((__tmp266410
           (lambda ()
             (force gxc#::identity-special-form-bind-methods!)
             (force gxc#::identity-expression-bind-methods!)
             (let () (##fast-call __seal-class! gxc#::identity::t)))))
      (##fast-call make-atomic-promise __tmp266410)))
  (define gxc#::module-proof-definitions::t
    (let ((__tmp266411 (list gxc#::void::t)))
      (##fast-call
       make-class-type
       'gxc#::module-proof-definitions::t
       '::module-proof-definitions
       __tmp266411
       '(visit)
       '()
       '#f)))
  (define gxc#::module-proof-definitions?
    (let ()
      (##fast-call __make-class-predicate gxc#::module-proof-definitions::t)))
  (define gxc#::module-proof-definitions-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#::module-proof-definitions-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#&::module-proof-definitions-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#&::module-proof-definitions-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::module-proof-definitions::t
       'visit)))
  (define gxc#__make-::module-proof-definitions__%
    (lambda (_%@@keywords266036%_ _%$%visit266033266037%_)
      (let* ((_%visit266040%_
              (if (eq? _%$%visit266033266037%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit266033266037%_))
             (_%visit266050%_ _%visit266040%_))
        (##structure gxc#::module-proof-definitions::t _%visit266050%_))))
  (define gxc#__make-::module-proof-definitions__@
    (letrec ((_g266413_
              (lambda (_g266414_
                       #!optional
                       (_g266416_ '#!missing-argument)
                       #!rest
                       _g266415_)
                (if (##vector? _g266414_)
                    (let _g266417_ ((_g266419_ _g266416_) (_g266420_ #f))
                      (cond ((##not (##pair? _g266419_))
                             (##apply gxc#__make-::module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g266416_))
                            ((##keyword? (##car _g266419_))
                             (let _g266418_ ((_g266419_ _g266419_)
                                             (_g266412_ absent-value))
                               (if (##pair? _g266419_)
                                   (let ((_g266421_ (##car _g266419_))
                                         (_g266422_ (##cdr _g266419_)))
                                     (cond ((##not (##pair? _g266422_))
                                            (##apply keyword-dispatch
                                                     _g266414_
                                                     _g266413_
                                                     _g266416_))
                                           ((and (##eq? _g266421_ 'visit:)
                                                 (##eq? _g266412_
                                                        absent-value))
                                            (_g266418_
                                             (##cdr _g266422_)
                                             (##car _g266422_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266414_
                                                     _g266413_
                                                     _g266416_))))
                                   (if _g266420_
                                       (begin
                                         (##set-cdr! _g266420_ '())
                                         (##apply gxc#__make-::module-proof-definitions__%
                                                  #f
                                                  _g266412_
                                                  _g266416_))
                                       (gxc#__make-::module-proof-definitions__%
                                        #f
                                        _g266412_)))))
                            ((or (##eq? (##car _g266419_) '#!key)
                                 (##eq? (##car _g266419_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266414_
                                      _g266413_
                                      _g266416_))
                            (else (_g266417_ (##cdr _g266419_) _g266419_))))
                    (##apply gxc#__make-::module-proof-definitions__%
                             _g266414_
                             (symbolic-table-ref
                              _g266414_
                              'visit:
                              absent-value)
                             (if (##eq? _g266416_ '#!missing-argument)
                                 _g266415_
                                 (##cons _g266416_ _g266415_)))))))
      _g266413_))
  (define gxc#__make-::module-proof-definitions
    (lambda _%$%args266034266072%_
      (gxc#__make-::module-proof-definitions__@
       '#(visit:)
       _%$%args266034266072%_)))
  (define gxc#make-::module-proof-definitions__%
    (lambda (_%@@keywords265990%_ _%$%visit265987265991%_)
      (let* ((_%visit265994%_
              (if (eq? _%$%visit265987265991%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265987265991%_))
             (_%visit266007%_
              (let ((_%val266004%_ _%visit265994%_))
                (if (procedure? _%val266004%_)
                    _%val266004%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val266004%_))
                      '#!void)))))
        (gxc#__make-::module-proof-definitions__% '#f _%visit266007%_))))
  (define gxc#make-::module-proof-definitions__@
    (letrec ((_g266424_
              (lambda (_g266425_
                       #!optional
                       (_g266427_ '#!missing-argument)
                       #!rest
                       _g266426_)
                (if (##vector? _g266425_)
                    (let _g266428_ ((_g266430_ _g266427_) (_g266431_ #f))
                      (cond ((##not (##pair? _g266430_))
                             (##apply gxc#make-::module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g266427_))
                            ((##keyword? (##car _g266430_))
                             (let _g266429_ ((_g266430_ _g266430_)
                                             (_g266423_ absent-value))
                               (if (##pair? _g266430_)
                                   (let ((_g266432_ (##car _g266430_))
                                         (_g266433_ (##cdr _g266430_)))
                                     (cond ((##not (##pair? _g266433_))
                                            (##apply keyword-dispatch
                                                     _g266425_
                                                     _g266424_
                                                     _g266427_))
                                           ((and (##eq? _g266432_ 'visit:)
                                                 (##eq? _g266423_
                                                        absent-value))
                                            (_g266429_
                                             (##cdr _g266433_)
                                             (##car _g266433_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266425_
                                                     _g266424_
                                                     _g266427_))))
                                   (if _g266431_
                                       (begin
                                         (##set-cdr! _g266431_ '())
                                         (##apply gxc#make-::module-proof-definitions__%
                                                  #f
                                                  _g266423_
                                                  _g266427_))
                                       (gxc#make-::module-proof-definitions__%
                                        #f
                                        _g266423_)))))
                            ((or (##eq? (##car _g266430_) '#!key)
                                 (##eq? (##car _g266430_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266425_
                                      _g266424_
                                      _g266427_))
                            (else (_g266428_ (##cdr _g266430_) _g266430_))))
                    (##apply gxc#make-::module-proof-definitions__%
                             _g266425_
                             (symbolic-table-ref
                              _g266425_
                              'visit:
                              absent-value)
                             (if (##eq? _g266427_ '#!missing-argument)
                                 _g266426_
                                 (##cons _g266427_ _g266426_)))))))
      _g266424_))
  (define gxc#make-::module-proof-definitions
    (lambda _%$%args265988266029%_
      (gxc#make-::module-proof-definitions__@
       '#(visit:)
       _%$%args265988266029%_)))
  (define gxc#__::module-proof-definitions-visit-set!
    (lambda (_%$obj265961%_ _%visit265962%_)
      (let* ((_%$obj265971%_ _%$obj265961%_) (_%visit265976%_ _%visit265962%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj265971%_
         'visit
         _%visit265976%_))))
  (define gxc#::module-proof-definitions-visit-set!
    (lambda (_%$obj265928%_ _%visit265930%_)
      (let* ((_%$obj265943%_
              (let ((_%val265940%_ _%$obj265928%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::module-proof-definitions::t
                       _%val265940%_))
                    _%val265940%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(::module-proof-definitions? val)
                         'value:
                         _%val265940%_))
                      '#!void))))
             (_%visit265951%_
              (let ((_%val265948%_ _%visit265930%_))
                (if (procedure? _%val265948%_)
                    _%val265948%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val265948%_))
                      '#!void)))))
        (gxc#__::module-proof-definitions-visit-set!
         _%$obj265943%_
         _%visit265951%_))))
  (define gxc#::module-proof-definitions-bind-methods!
    (let ((__tmp266434
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#module
                gxc#apply-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin-syntax
                gxc#apply-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#define-values
                gxc#visit-proof-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::module-proof-definitions::t
                '%#set!
                gxc#visit-proof-setq%))
             (let ()
               (##fast-call
                __seal-class!
                gxc#::module-proof-definitions::t)))))
      (##fast-call make-atomic-promise __tmp266434)))
  (define gxc#__apply-module-proof-definitions__%
    (lambda (_%@@keywords265869%_ _%$%visit265866265870%_ _%stx265871%_)
      (let* ((_%visit265873%_
              (if (eq? _%$%visit265866265870%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265866265870%_))
             (_%visit265883%_ _%visit265873%_))
        (force gxc#::module-proof-definitions-bind-methods!)
        (let* ((_%self265909%_
                (let* ((_%visit265895%_ _%visit265883%_)
                       (_%visit265902%_
                        (let ((_%val265899%_ _%visit265895%_)) _%val265899%_)))
                  (gxc#__make-::module-proof-definitions__%
                   '#f
                   _%visit265902%_)))
               (__tmp266435
                (lambda () (gxc#compile-e__1 _%self265909%_ _%stx265871%_))))
          (##fast-call
           call-with-parameters__1
           __tmp266435
           gxc#current-compile-method
           _%self265909%_)))))
  (define gxc#__apply-module-proof-definitions__@
    (letrec ((_g266437_
              (lambda (_g266438_
                       #!optional
                       (_g266440_ '#!missing-argument)
                       #!rest
                       _g266439_)
                (if (##vector? _g266438_)
                    (let _g266441_ ((_g266443_ _g266440_) (_g266444_ #f))
                      (cond ((##not (##pair? _g266443_))
                             (##apply gxc#__apply-module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g266440_))
                            ((##keyword? (##car _g266443_))
                             (let _g266442_ ((_g266443_ _g266443_)
                                             (_g266436_ absent-value))
                               (if (##pair? _g266443_)
                                   (let ((_g266445_ (##car _g266443_))
                                         (_g266446_ (##cdr _g266443_)))
                                     (cond ((##not (##pair? _g266446_))
                                            (##apply keyword-dispatch
                                                     _g266438_
                                                     _g266437_
                                                     _g266440_))
                                           ((and (##eq? _g266445_ 'visit:)
                                                 (##eq? _g266436_
                                                        absent-value))
                                            (_g266442_
                                             (##cdr _g266446_)
                                             (##car _g266446_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266438_
                                                     _g266437_
                                                     _g266440_))))
                                   (if _g266444_
                                       (begin
                                         (##set-cdr! _g266444_ '())
                                         (##apply gxc#__apply-module-proof-definitions__%
                                                  #f
                                                  _g266436_
                                                  _g266440_))
                                       (gxc#__apply-module-proof-definitions__%
                                        #f
                                        _g266436_)))))
                            ((or (##eq? (##car _g266443_) '#!key)
                                 (##eq? (##car _g266443_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266438_
                                      _g266437_
                                      _g266440_))
                            (else (_g266441_ (##cdr _g266443_) _g266443_))))
                    (##apply gxc#__apply-module-proof-definitions__%
                             _g266438_
                             (symbolic-table-ref
                              _g266438_
                              'visit:
                              absent-value)
                             (if (##eq? _g266440_ '#!missing-argument)
                                 _g266439_
                                 (##cons _g266440_ _g266439_)))))))
      _g266437_))
  (define gxc#__apply-module-proof-definitions
    (lambda _%$%args265867265924%_
      (gxc#__apply-module-proof-definitions__@
       '#(visit:)
       _%$%args265867265924%_)))
  (define gxc#apply-module-proof-definitions__%
    (lambda (_%@@keywords265822%_ _%$%visit265819265823%_ _%stx265824%_)
      (let* ((_%visit265827%_
              (if (eq? _%$%visit265819265823%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265819265823%_))
             (_%visit265840%_
              (let ((_%val265837%_ _%visit265827%_))
                (if (procedure? _%val265837%_)
                    _%val265837%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val265837%_))
                      '#!void)))))
        (gxc#__apply-module-proof-definitions__%
         '#f
         _%visit265840%_
         _%stx265824%_))))
  (define gxc#apply-module-proof-definitions__@
    (letrec ((_g266448_
              (lambda (_g266449_
                       #!optional
                       (_g266451_ '#!missing-argument)
                       #!rest
                       _g266450_)
                (if (##vector? _g266449_)
                    (let _g266452_ ((_g266454_ _g266451_) (_g266455_ #f))
                      (cond ((##not (##pair? _g266454_))
                             (##apply gxc#apply-module-proof-definitions__%
                                      #f
                                      absent-value
                                      _g266451_))
                            ((##keyword? (##car _g266454_))
                             (let _g266453_ ((_g266454_ _g266454_)
                                             (_g266447_ absent-value))
                               (if (##pair? _g266454_)
                                   (let ((_g266456_ (##car _g266454_))
                                         (_g266457_ (##cdr _g266454_)))
                                     (cond ((##not (##pair? _g266457_))
                                            (##apply keyword-dispatch
                                                     _g266449_
                                                     _g266448_
                                                     _g266451_))
                                           ((and (##eq? _g266456_ 'visit:)
                                                 (##eq? _g266447_
                                                        absent-value))
                                            (_g266453_
                                             (##cdr _g266457_)
                                             (##car _g266457_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266449_
                                                     _g266448_
                                                     _g266451_))))
                                   (if _g266455_
                                       (begin
                                         (##set-cdr! _g266455_ '())
                                         (##apply gxc#apply-module-proof-definitions__%
                                                  #f
                                                  _g266447_
                                                  _g266451_))
                                       (gxc#apply-module-proof-definitions__%
                                        #f
                                        _g266447_)))))
                            ((or (##eq? (##car _g266454_) '#!key)
                                 (##eq? (##car _g266454_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266449_
                                      _g266448_
                                      _g266451_))
                            (else (_g266452_ (##cdr _g266454_) _g266454_))))
                    (##apply gxc#apply-module-proof-definitions__%
                             _g266449_
                             (symbolic-table-ref
                              _g266449_
                              'visit:
                              absent-value)
                             (if (##eq? _g266451_ '#!missing-argument)
                                 _g266450_
                                 (##cons _g266451_ _g266450_)))))))
      _g266448_))
  (define gxc#apply-module-proof-definitions
    (lambda _%$%args265820265862%_
      (gxc#apply-module-proof-definitions__@
       '#(visit:)
       _%$%args265820265862%_)))
  (define gxc#__visit-proof-define-values%
    (lambda (_%self265729%_ _%stx265730%_)
      (let* ((_%self265739%_ _%self265729%_)
             (_%$%g265751265768%_
              (lambda (_%$%g265752265765%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265752265765%_))))
             (_%$%g265750265815%_
              (lambda (_%$%g265752265771%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265752265771%_))
                    (let ((_%$%e265755265773%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265752265771%_))))
                      (let ((_%$%hd265756265776%_ (##car _%$%e265755265773%_))
                            (_%$%tl265757265778%_ (##cdr _%$%e265755265773%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265757265778%_))
                            (let ((_%$%e265758265781%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265757265778%_))))
                              (let ((_%$%hd265759265784%_
                                     (##car _%$%e265758265781%_))
                                    (_%$%tl265760265786%_
                                     (##cdr _%$%e265758265781%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl265760265786%_))
                                    (let ((_%$%e265761265789%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl265760265786%_))))
                                      (let ((_%$%hd265762265792%_
                                             (##car _%$%e265761265789%_))
                                            (_%$%tl265763265794%_
                                             (##cdr _%$%e265761265789%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl265763265794%_))
                                            (let ((__tmp266458
                                                   (let ()
                                                     (##fast-call
                                                      unchecked-slot-ref
                                                      _%self265739%_
                                                      'visit))))
                                              (declare (not safe))
                                              (__tmp266458
                                               _%$%hd265759265784%_
                                               _%$%hd265762265792%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g265751265768%_
                                               _%$%g265752265771%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265751265768%_
                                       _%$%g265752265771%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265751265768%_ _%$%g265752265771%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265751265768%_ _%$%g265752265771%_))))))
        (declare (not safe))
        (_%$%g265750265815%_ _%stx265730%_))))
  (define gxc#visit-proof-define-values%
    (lambda (_%self265707%_ _%stx265708%_)
      (let ((_%self265717%_ _%self265707%_))
        (gxc#__visit-proof-define-values% _%self265717%_ _%stx265708%_))))
  (define gxc#__visit-proof-setq%
    (lambda (_%self265618%_ _%stx265619%_)
      (let* ((_%self265628%_ _%self265618%_)
             (_%$%g265640265657%_
              (lambda (_%$%g265641265654%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265641265654%_))))
             (_%$%g265639265704%_
              (lambda (_%$%g265641265660%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265641265660%_))
                    (let ((_%$%e265644265662%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265641265660%_))))
                      (let ((_%$%hd265645265665%_ (##car _%$%e265644265662%_))
                            (_%$%tl265646265667%_ (##cdr _%$%e265644265662%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265646265667%_))
                            (let ((_%$%e265647265670%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265646265667%_))))
                              (let ((_%$%hd265648265673%_
                                     (##car _%$%e265647265670%_))
                                    (_%$%tl265649265675%_
                                     (##cdr _%$%e265647265670%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl265649265675%_))
                                    (let ((_%$%e265650265678%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl265649265675%_))))
                                      (let ((_%$%hd265651265681%_
                                             (##car _%$%e265650265678%_))
                                            (_%$%tl265652265683%_
                                             (##cdr _%$%e265650265678%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl265652265683%_))
                                            (let ((__tmp266460
                                                   (let ()
                                                     (##fast-call
                                                      unchecked-slot-ref
                                                      _%self265628%_
                                                      'visit)))
                                                  (__tmp266459
                                                   (cons _%$%hd265648265673%_
                                                         '())))
                                              (declare (not safe))
                                              (__tmp266460
                                               __tmp266459
                                               _%$%hd265651265681%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g265640265657%_
                                               _%$%g265641265660%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265640265657%_
                                       _%$%g265641265660%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265640265657%_ _%$%g265641265660%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265640265657%_ _%$%g265641265660%_))))))
        (declare (not safe))
        (_%$%g265639265704%_ _%stx265619%_))))
  (define gxc#visit-proof-setq%
    (lambda (_%self265596%_ _%stx265597%_)
      (let ((_%self265606%_ _%self265596%_))
        (gxc#__visit-proof-setq% _%self265606%_ _%stx265597%_))))
  (define gxc#visit-proof-bindings
    (lambda (_%visit265590%_ _%hd265591%_ _%rhs265592%_)
      (let ((__tmp266461
             (lambda (_%id265594%_)
               (if (let () (##fast-call gx#identifier? _%id265594%_))
                   (_%visit265590%_
                    (let () (##fast-call gxc#identifier-symbol _%id265594%_))
                    _%rhs265592%_)
                   '#!void))))
        (##fast-call gx#stx-for-each1 __tmp266461 _%hd265591%_))))
  (define gxc#::collect-proof-bindings::t
    (let ((__tmp266462
           (list gxc#::walk-expression::t gxc#::module-proof-definitions::t)))
      (##fast-call
       make-class-type
       'gxc#::collect-proof-bindings::t
       '::collect-proof-bindings
       __tmp266462
       '()
       '()
       '#f)))
  (define gxc#::collect-proof-bindings?
    (let ()
      (##fast-call __make-class-predicate gxc#::collect-proof-bindings::t)))
  (define gxc#::collect-proof-bindings-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#::collect-proof-bindings-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#&::collect-proof-bindings-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#&::collect-proof-bindings-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-proof-bindings::t
       'visit)))
  (define gxc#__make-::collect-proof-bindings__%
    (lambda (_%@@keywords265551%_ _%$%visit265548265552%_)
      (let* ((_%visit265555%_
              (if (eq? _%$%visit265548265552%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265548265552%_))
             (_%visit265565%_ _%visit265555%_))
        (##structure gxc#::collect-proof-bindings::t _%visit265565%_))))
  (define gxc#__make-::collect-proof-bindings__@
    (letrec ((_g266464_
              (lambda (_g266465_
                       #!optional
                       (_g266467_ '#!missing-argument)
                       #!rest
                       _g266466_)
                (if (##vector? _g266465_)
                    (let _g266468_ ((_g266470_ _g266467_) (_g266471_ #f))
                      (cond ((##not (##pair? _g266470_))
                             (##apply gxc#__make-::collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g266467_))
                            ((##keyword? (##car _g266470_))
                             (let _g266469_ ((_g266470_ _g266470_)
                                             (_g266463_ absent-value))
                               (if (##pair? _g266470_)
                                   (let ((_g266472_ (##car _g266470_))
                                         (_g266473_ (##cdr _g266470_)))
                                     (cond ((##not (##pair? _g266473_))
                                            (##apply keyword-dispatch
                                                     _g266465_
                                                     _g266464_
                                                     _g266467_))
                                           ((and (##eq? _g266472_ 'visit:)
                                                 (##eq? _g266463_
                                                        absent-value))
                                            (_g266469_
                                             (##cdr _g266473_)
                                             (##car _g266473_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266465_
                                                     _g266464_
                                                     _g266467_))))
                                   (if _g266471_
                                       (begin
                                         (##set-cdr! _g266471_ '())
                                         (##apply gxc#__make-::collect-proof-bindings__%
                                                  #f
                                                  _g266463_
                                                  _g266467_))
                                       (gxc#__make-::collect-proof-bindings__%
                                        #f
                                        _g266463_)))))
                            ((or (##eq? (##car _g266470_) '#!key)
                                 (##eq? (##car _g266470_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266465_
                                      _g266464_
                                      _g266467_))
                            (else (_g266468_ (##cdr _g266470_) _g266470_))))
                    (##apply gxc#__make-::collect-proof-bindings__%
                             _g266465_
                             (symbolic-table-ref
                              _g266465_
                              'visit:
                              absent-value)
                             (if (##eq? _g266467_ '#!missing-argument)
                                 _g266466_
                                 (##cons _g266467_ _g266466_)))))))
      _g266464_))
  (define gxc#__make-::collect-proof-bindings
    (lambda _%$%args265549265587%_
      (gxc#__make-::collect-proof-bindings__@
       '#(visit:)
       _%$%args265549265587%_)))
  (define gxc#make-::collect-proof-bindings__%
    (lambda (_%@@keywords265505%_ _%$%visit265502265506%_)
      (let* ((_%visit265509%_
              (if (eq? _%$%visit265502265506%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265502265506%_))
             (_%visit265522%_
              (let ((_%val265519%_ _%visit265509%_))
                (if (procedure? _%val265519%_)
                    _%val265519%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val265519%_))
                      '#!void)))))
        (gxc#__make-::collect-proof-bindings__% '#f _%visit265522%_))))
  (define gxc#make-::collect-proof-bindings__@
    (letrec ((_g266475_
              (lambda (_g266476_
                       #!optional
                       (_g266478_ '#!missing-argument)
                       #!rest
                       _g266477_)
                (if (##vector? _g266476_)
                    (let _g266479_ ((_g266481_ _g266478_) (_g266482_ #f))
                      (cond ((##not (##pair? _g266481_))
                             (##apply gxc#make-::collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g266478_))
                            ((##keyword? (##car _g266481_))
                             (let _g266480_ ((_g266481_ _g266481_)
                                             (_g266474_ absent-value))
                               (if (##pair? _g266481_)
                                   (let ((_g266483_ (##car _g266481_))
                                         (_g266484_ (##cdr _g266481_)))
                                     (cond ((##not (##pair? _g266484_))
                                            (##apply keyword-dispatch
                                                     _g266476_
                                                     _g266475_
                                                     _g266478_))
                                           ((and (##eq? _g266483_ 'visit:)
                                                 (##eq? _g266474_
                                                        absent-value))
                                            (_g266480_
                                             (##cdr _g266484_)
                                             (##car _g266484_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266476_
                                                     _g266475_
                                                     _g266478_))))
                                   (if _g266482_
                                       (begin
                                         (##set-cdr! _g266482_ '())
                                         (##apply gxc#make-::collect-proof-bindings__%
                                                  #f
                                                  _g266474_
                                                  _g266478_))
                                       (gxc#make-::collect-proof-bindings__%
                                        #f
                                        _g266474_)))))
                            ((or (##eq? (##car _g266481_) '#!key)
                                 (##eq? (##car _g266481_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266476_
                                      _g266475_
                                      _g266478_))
                            (else (_g266479_ (##cdr _g266481_) _g266481_))))
                    (##apply gxc#make-::collect-proof-bindings__%
                             _g266476_
                             (symbolic-table-ref
                              _g266476_
                              'visit:
                              absent-value)
                             (if (##eq? _g266478_ '#!missing-argument)
                                 _g266477_
                                 (##cons _g266478_ _g266477_)))))))
      _g266475_))
  (define gxc#make-::collect-proof-bindings
    (lambda _%$%args265503265544%_
      (gxc#make-::collect-proof-bindings__@
       '#(visit:)
       _%$%args265503265544%_)))
  (define gxc#__::collect-proof-bindings-visit-set!
    (lambda (_%$obj265476%_ _%visit265477%_)
      (let* ((_%$obj265486%_ _%$obj265476%_) (_%visit265491%_ _%visit265477%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj265486%_
         'visit
         _%visit265491%_))))
  (define gxc#::collect-proof-bindings-visit-set!
    (lambda (_%$obj265443%_ _%visit265445%_)
      (let* ((_%$obj265458%_
              (let ((_%val265455%_ _%$obj265443%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::collect-proof-bindings::t
                       _%val265455%_))
                    _%val265455%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(::collect-proof-bindings? val)
                         'value:
                         _%val265455%_))
                      '#!void))))
             (_%visit265466%_
              (let ((_%val265463%_ _%visit265445%_))
                (if (procedure? _%val265463%_)
                    _%val265463%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val265463%_))
                      '#!void)))))
        (gxc#__::collect-proof-bindings-visit-set!
         _%$obj265458%_
         _%visit265466%_))))
  (define gxc#::collect-proof-bindings-bind-methods!
    (let ((__tmp266485
           (lambda ()
             (force gxc#::walk-expression-bind-methods!)
             (force gxc#::module-proof-definitions-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#define-syntax
                gxc#apply-define-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#define-values
                gxc#collect-proof-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#set!
                gxc#collect-proof-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#let-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#letrec-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-proof-bindings::t
                '%#letrec*-values
                gxc#collect-proof-let-values%))
             (let ()
               (##fast-call __seal-class! gxc#::collect-proof-bindings::t)))))
      (##fast-call make-atomic-promise __tmp266485)))
  (define gxc#__apply-collect-proof-bindings__%
    (lambda (_%@@keywords265384%_ _%$%visit265381265385%_ _%stx265386%_)
      (let* ((_%visit265388%_
              (if (eq? _%$%visit265381265385%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265381265385%_))
             (_%visit265398%_ _%visit265388%_))
        (force gxc#::collect-proof-bindings-bind-methods!)
        (let* ((_%self265424%_
                (let* ((_%visit265410%_ _%visit265398%_)
                       (_%visit265417%_
                        (let ((_%val265414%_ _%visit265410%_)) _%val265414%_)))
                  (gxc#__make-::collect-proof-bindings__%
                   '#f
                   _%visit265417%_)))
               (__tmp266486
                (lambda () (gxc#compile-e__1 _%self265424%_ _%stx265386%_))))
          (##fast-call
           call-with-parameters__1
           __tmp266486
           gxc#current-compile-method
           _%self265424%_)))))
  (define gxc#__apply-collect-proof-bindings__@
    (letrec ((_g266488_
              (lambda (_g266489_
                       #!optional
                       (_g266491_ '#!missing-argument)
                       #!rest
                       _g266490_)
                (if (##vector? _g266489_)
                    (let _g266492_ ((_g266494_ _g266491_) (_g266495_ #f))
                      (cond ((##not (##pair? _g266494_))
                             (##apply gxc#__apply-collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g266491_))
                            ((##keyword? (##car _g266494_))
                             (let _g266493_ ((_g266494_ _g266494_)
                                             (_g266487_ absent-value))
                               (if (##pair? _g266494_)
                                   (let ((_g266496_ (##car _g266494_))
                                         (_g266497_ (##cdr _g266494_)))
                                     (cond ((##not (##pair? _g266497_))
                                            (##apply keyword-dispatch
                                                     _g266489_
                                                     _g266488_
                                                     _g266491_))
                                           ((and (##eq? _g266496_ 'visit:)
                                                 (##eq? _g266487_
                                                        absent-value))
                                            (_g266493_
                                             (##cdr _g266497_)
                                             (##car _g266497_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266489_
                                                     _g266488_
                                                     _g266491_))))
                                   (if _g266495_
                                       (begin
                                         (##set-cdr! _g266495_ '())
                                         (##apply gxc#__apply-collect-proof-bindings__%
                                                  #f
                                                  _g266487_
                                                  _g266491_))
                                       (gxc#__apply-collect-proof-bindings__%
                                        #f
                                        _g266487_)))))
                            ((or (##eq? (##car _g266494_) '#!key)
                                 (##eq? (##car _g266494_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266489_
                                      _g266488_
                                      _g266491_))
                            (else (_g266492_ (##cdr _g266494_) _g266494_))))
                    (##apply gxc#__apply-collect-proof-bindings__%
                             _g266489_
                             (symbolic-table-ref
                              _g266489_
                              'visit:
                              absent-value)
                             (if (##eq? _g266491_ '#!missing-argument)
                                 _g266490_
                                 (##cons _g266491_ _g266490_)))))))
      _g266488_))
  (define gxc#__apply-collect-proof-bindings
    (lambda _%$%args265382265439%_
      (gxc#__apply-collect-proof-bindings__@
       '#(visit:)
       _%$%args265382265439%_)))
  (define gxc#apply-collect-proof-bindings__%
    (lambda (_%@@keywords265337%_ _%$%visit265334265338%_ _%stx265339%_)
      (let* ((_%visit265342%_
              (if (eq? _%$%visit265334265338%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit265334265338%_))
             (_%visit265355%_
              (let ((_%val265352%_ _%visit265342%_))
                (if (procedure? _%val265352%_)
                    _%val265352%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/method
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val265352%_))
                      '#!void)))))
        (gxc#__apply-collect-proof-bindings__%
         '#f
         _%visit265355%_
         _%stx265339%_))))
  (define gxc#apply-collect-proof-bindings__@
    (letrec ((_g266499_
              (lambda (_g266500_
                       #!optional
                       (_g266502_ '#!missing-argument)
                       #!rest
                       _g266501_)
                (if (##vector? _g266500_)
                    (let _g266503_ ((_g266505_ _g266502_) (_g266506_ #f))
                      (cond ((##not (##pair? _g266505_))
                             (##apply gxc#apply-collect-proof-bindings__%
                                      #f
                                      absent-value
                                      _g266502_))
                            ((##keyword? (##car _g266505_))
                             (let _g266504_ ((_g266505_ _g266505_)
                                             (_g266498_ absent-value))
                               (if (##pair? _g266505_)
                                   (let ((_g266507_ (##car _g266505_))
                                         (_g266508_ (##cdr _g266505_)))
                                     (cond ((##not (##pair? _g266508_))
                                            (##apply keyword-dispatch
                                                     _g266500_
                                                     _g266499_
                                                     _g266502_))
                                           ((and (##eq? _g266507_ 'visit:)
                                                 (##eq? _g266498_
                                                        absent-value))
                                            (_g266504_
                                             (##cdr _g266508_)
                                             (##car _g266508_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g266500_
                                                     _g266499_
                                                     _g266502_))))
                                   (if _g266506_
                                       (begin
                                         (##set-cdr! _g266506_ '())
                                         (##apply gxc#apply-collect-proof-bindings__%
                                                  #f
                                                  _g266498_
                                                  _g266502_))
                                       (gxc#apply-collect-proof-bindings__%
                                        #f
                                        _g266498_)))))
                            ((or (##eq? (##car _g266505_) '#!key)
                                 (##eq? (##car _g266505_) '#!rest))
                             (##apply keyword-dispatch
                                      _g266500_
                                      _g266499_
                                      _g266502_))
                            (else (_g266503_ (##cdr _g266505_) _g266505_))))
                    (##apply gxc#apply-collect-proof-bindings__%
                             _g266500_
                             (symbolic-table-ref
                              _g266500_
                              'visit:
                              absent-value)
                             (if (##eq? _g266502_ '#!missing-argument)
                                 _g266501_
                                 (##cons _g266502_ _g266501_)))))))
      _g266499_))
  (define gxc#apply-collect-proof-bindings
    (lambda _%$%args265335265377%_
      (gxc#apply-collect-proof-bindings__@ '#(visit:) _%$%args265335265377%_)))
  (define gxc#collect-proof-define-values%
    (lambda (_%self265315%_ _%stx265316%_)
      (let* ((_%self265318%_ _%self265315%_)
             (_%stx265321%_ _%stx265316%_)
             (_%self265325%_ _%self265318%_))
        (gxc#__visit-proof-define-values% _%self265325%_ _%stx265321%_))
      (gxc#apply-define-values% _%self265315%_ _%stx265316%_)))
  (define gxc#collect-proof-setq%
    (lambda (_%self265297%_ _%stx265298%_)
      (let* ((_%self265300%_ _%self265297%_)
             (_%stx265303%_ _%stx265298%_)
             (_%self265307%_ _%self265300%_))
        (gxc#__visit-proof-setq% _%self265307%_ _%stx265303%_))
      (gxc#apply-body-setq% _%self265297%_ _%stx265298%_)))
  (define gxc#__collect-proof-let-values%
    (lambda (_%self265132%_ _%stx265133%_)
      (let* ((_%self265142%_ _%self265132%_)
             (_%$%g265154265189%_
              (lambda (_%$%g265155265186%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265155265186%_))))
             (_%$%g265153265294%_
              (lambda (_%$%g265155265192%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265155265192%_))
                    (let ((_%$%e265159265194%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265155265192%_))))
                      (let ((_%$%hd265160265197%_ (##car _%$%e265159265194%_))
                            (_%$%tl265161265199%_ (##cdr _%$%e265159265194%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265161265199%_))
                            (let ((_%$%e265162265202%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265161265199%_))))
                              (let ((_%$%hd265163265205%_
                                     (##car _%$%e265162265202%_))
                                    (_%$%tl265164265207%_
                                     (##cdr _%$%e265162265202%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd265163265205%_))
                                    (let ((_g266509_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd265163265205%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target265165265210%_
                                               (##values-ref _g266509_ 0))
                                              (_%$%tl265167265212%_
                                               (##values-ref _g266509_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl265167265212%_))
                                              (letrec ((_%$%loop265168265215%_
                                                        (lambda (_%$%hd265166265218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%rhs265172265220%_
                         _%$%hd265173265221%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd265166265218%_))
                      (let ((_%$%e265169265223%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd265166265218%_))))
                        (let ((_%$%lp-hd265170265226%_
                               (##car _%$%e265169265223%_))
                              (_%$%lp-tl265171265228%_
                               (##cdr _%$%e265169265223%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd265170265226%_))
                              (let ((_%$%e265176265231%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd265170265226%_))))
                                (let ((_%$%hd265177265234%_
                                       (##car _%$%e265176265231%_))
                                      (_%$%tl265178265236%_
                                       (##cdr _%$%e265176265231%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl265178265236%_))
                                      (let ((_%$%e265179265239%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl265178265236%_))))
                                        (let ((_%$%hd265180265242%_
                                               (##car _%$%e265179265239%_))
                                              (_%$%tl265181265244%_
                                               (##cdr _%$%e265179265239%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl265181265244%_))
                                              (let ((__tmp266511
                                                     (cons _%$%hd265180265242%_
                                                           _%$%rhs265172265220%_))
                                                    (__tmp266510
                                                     (cons _%$%hd265177265234%_
                                                           _%$%hd265173265221%_)))
                                                (declare (not safe))
                                                (_%$%loop265168265215%_
                                                 _%$%lp-tl265171265228%_
                                                 __tmp266511
                                                 __tmp266510))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g265154265189%_
                                                 _%$%g265155265192%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g265154265189%_
                                         _%$%g265155265192%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g265154265189%_ _%$%g265155265192%_)))))
                      (let ((_%$%rhs265174265247%_
                             (reverse _%$%rhs265172265220%_))
                            (_%$%hd265175265248%_
                             (reverse _%$%hd265173265221%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl265164265207%_))
                            (let ((_%$%e265182265250%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl265164265207%_))))
                              (let ((_%$%hd265183265253%_
                                     (##car _%$%e265182265250%_))
                                    (_%$%tl265184265255%_
                                     (##cdr _%$%e265182265250%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl265184265255%_))
                                    (let ()
                                      (for-each
                                       (let ()
                                         (##fast-call
                                          unchecked-slot-ref
                                          _%self265142%_
                                          'visit))
                                       (let ((__tmp266512
                                              (lambda (_%$%g265279265282%_
                                                       _%$%g265280265284%_)
                                                (cons _%$%g265279265282%_
                                                      _%$%g265280265284%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp266512
                                          '()
                                          _%$%hd265175265248%_))
                                       (let ((__tmp266513
                                              (lambda (_%$%g265286265289%_
                                                       _%$%g265287265291%_)
                                                (cons _%$%g265286265289%_
                                                      _%$%g265287265291%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp266513
                                          '()
                                          _%$%rhs265174265247%_)))
                                      (gxc#apply-body-let-values%
                                       _%self265142%_
                                       _%stx265133%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265154265189%_
                                       _%$%g265155265192%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265154265189%_ _%$%g265155265192%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop265168265215%_
                                                   _%$%target265165265210%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g265154265189%_
                                                 _%$%g265155265192%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g265154265189%_
                                       _%$%g265155265192%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g265154265189%_ _%$%g265155265192%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265154265189%_ _%$%g265155265192%_))))))
        (declare (not safe))
        (_%$%g265153265294%_ _%stx265133%_))))
  (define gxc#collect-proof-let-values%
    (lambda (_%self265110%_ _%stx265111%_)
      (let ((_%self265120%_ _%self265110%_))
        (gxc#__collect-proof-let-values% _%self265120%_ _%stx265111%_))))
  (define gxc#::basic-xform-expression::t
    (let ((__tmp266514 (list)))
      (##fast-call
       make-class-type
       'gxc#::basic-xform-expression::t
       '::basic-xform-expression
       __tmp266514
       '()
       '()
       '#f)))
  (define gxc#::basic-xform-expression?
    (let ()
      (##fast-call __make-class-predicate gxc#::basic-xform-expression::t)))
  (define gxc#make-::basic-xform-expression
    (lambda _%$args265107%_
      (##apply make-instance gxc#::basic-xform-expression::t _%$args265107%_)))
  (define gxc#::basic-xform-expression-bind-methods!
    (let ((__tmp266515
           (lambda ()
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#begin-annotation
                gxc#xform-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#lambda
                gxc#xform-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#case-lambda
                gxc#xform-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#let-values
                gxc#xform-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#letrec-values
                gxc#xform-letrec-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#letrec*-values
                gxc#xform-letrec-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#quote
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#quote-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#call
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#call-unchecked
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#if
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#ref
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#set!
                gxc#xform-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-instance?
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-instance?
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-set!
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-direct-set!
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-unchecked-ref
                gxc#xform-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform-expression::t
                '%#struct-unchecked-set!
                gxc#xform-operands))
             (let ()
               (##fast-call __seal-class! gxc#::basic-xform-expression::t)))))
      (##fast-call make-atomic-promise __tmp266515)))
  (define gxc#::basic-xform::t
    (let ((__tmp266516
           (list gxc#::basic-xform-expression::t gxc#::identity::t)))
      (##fast-call
       make-class-type
       'gxc#::basic-xform::t
       '::basic-xform
       __tmp266516
       '()
       '()
       '#f)))
  (define gxc#::basic-xform?
    (let () (##fast-call __make-class-predicate gxc#::basic-xform::t)))
  (define gxc#make-::basic-xform
    (lambda _%$args265103%_
      (##apply make-instance gxc#::basic-xform::t _%$args265103%_)))
  (define gxc#::basic-xform-bind-methods!
    (let ((__tmp266517
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (force gxc#::identity-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#begin-syntax
                gxc#xform-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#module
                gxc#xform-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#define-values
                gxc#xform-define-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::basic-xform::t
                '%#define-syntax
                gxc#xform-define-syntax%))
             (let () (##fast-call __seal-class! gxc#::basic-xform::t)))))
      (##fast-call make-atomic-promise __tmp266517)))
  (define gxc#apply-begin%
    (lambda (_%self265059%_ _%stx265060%_)
      (let* ((_%$%g265062265072%_
              (lambda (_%$%g265063265069%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265063265069%_))))
             (_%$%g265061265099%_
              (lambda (_%$%g265063265075%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265063265075%_))
                    (let ((_%$%e265065265077%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265063265075%_))))
                      (let ((_%$%hd265066265080%_ (##car _%$%e265065265077%_))
                            (_%$%tl265067265082%_ (##cdr _%$%e265065265077%_)))
                        (for-each
                         (lambda (_%$%g265094265096%_)
                           (gxc#compile-e__1
                            _%self265059%_
                            _%$%g265094265096%_))
                         (let ()
                           (##fast-call gx#stx-e _%$%tl265067265082%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265062265072%_ _%$%g265063265075%_))))))
        (declare (not safe))
        (_%$%g265061265099%_ _%stx265060%_))))
  (define gxc#apply-last-begin%
    (lambda (_%self265020%_ _%stx265021%_)
      (let* ((_%$%g265023265033%_
              (lambda (_%$%g265024265030%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g265024265030%_))))
             (_%$%g265022265056%_
              (lambda (_%$%g265024265036%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g265024265036%_))
                    (let ((_%$%e265026265038%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g265024265036%_))))
                      (let ((_%$%hd265027265041%_ (##car _%$%e265026265038%_))
                            (_%$%tl265028265043%_ (##cdr _%$%e265026265038%_)))
                        (gxc#compile-e__1
                         _%self265020%_
                         (last _%$%tl265028265043%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g265023265033%_ _%$%g265024265036%_))))))
        (declare (not safe))
        (_%$%g265022265056%_ _%stx265021%_))))
  (define gxc#apply-begin-syntax%
    (lambda (_%self265016%_ _%stx265017%_)
      (let ((__tmp266519
             (lambda () (gxc#apply-begin% _%self265016%_ _%stx265017%_)))
            (__tmp266518
             (fx+ (let () (declare (not safe)) (gx#current-expander-phi)) '1)))
        (##fast-call
         call-with-parameters__1
         __tmp266519
         gx#current-expander-phi
         __tmp266518))))
  (define gxc#apply-module%
    (lambda (_%self264955%_ _%stx264956%_)
      (let* ((_%$%g264958264972%_
              (lambda (_%$%g264959264969%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264959264969%_))))
             (_%$%g264957265013%_
              (lambda (_%$%g264959264975%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264959264975%_))
                    (let ((_%$%e264962264977%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264959264975%_))))
                      (let ((_%$%hd264963264980%_ (##car _%$%e264962264977%_))
                            (_%$%tl264964264982%_ (##cdr _%$%e264962264977%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264964264982%_))
                            (let ((_%$%e264965264985%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264964264982%_))))
                              (let ((_%$%hd264966264988%_
                                     (##car _%$%e264965264985%_))
                                    (_%$%tl264967264990%_
                                     (##cdr _%$%e264965264985%_)))
                                (let* ((_%ctx265007%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd264966264988%_)))
                                       (_%ctx-stx265009%_
                                        (##structure-ref
                                         _%ctx265007%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (__tmp266520
                                        (lambda ()
                                          (gxc#compile-e__1
                                           _%self264955%_
                                           _%ctx-stx265009%_))))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp266520
                                   gx#current-expander-context
                                   _%ctx265007%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264958264972%_ _%$%g264959264975%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264958264972%_ _%$%g264959264975%_))))))
        (declare (not safe))
        (_%$%g264957265013%_ _%stx264956%_))))
  (define gxc#apply-begin-annotation%
    (lambda (_%self264887%_ _%stx264888%_)
      (let* ((_%$%g264890264907%_
              (lambda (_%$%g264891264904%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264891264904%_))))
             (_%$%g264889264952%_
              (lambda (_%$%g264891264910%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264891264910%_))
                    (let ((_%$%e264894264912%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264891264910%_))))
                      (let ((_%$%hd264895264915%_ (##car _%$%e264894264912%_))
                            (_%$%tl264896264917%_ (##cdr _%$%e264894264912%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264896264917%_))
                            (let ((_%$%e264897264920%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264896264917%_))))
                              (let ((_%$%hd264898264923%_
                                     (##car _%$%e264897264920%_))
                                    (_%$%tl264899264925%_
                                     (##cdr _%$%e264897264920%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264899264925%_))
                                    (let ((_%$%e264900264928%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264899264925%_))))
                                      (let ((_%$%hd264901264931%_
                                             (##car _%$%e264900264928%_))
                                            (_%$%tl264902264933%_
                                             (##cdr _%$%e264900264928%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264902264933%_))
                                            (gxc#compile-e__1
                                             _%self264887%_
                                             _%$%hd264901264931%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264890264907%_
                                               _%$%g264891264910%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264890264907%_
                                       _%$%g264891264910%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264890264907%_ _%$%g264891264910%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264890264907%_ _%$%g264891264910%_))))))
        (declare (not safe))
        (_%$%g264889264952%_ _%stx264888%_))))
  (define gxc#apply-define-values%
    (lambda (_%self264819%_ _%stx264820%_)
      (let* ((_%$%g264822264839%_
              (lambda (_%$%g264823264836%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264823264836%_))))
             (_%$%g264821264884%_
              (lambda (_%$%g264823264842%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264823264842%_))
                    (let ((_%$%e264826264844%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264823264842%_))))
                      (let ((_%$%hd264827264847%_ (##car _%$%e264826264844%_))
                            (_%$%tl264828264849%_ (##cdr _%$%e264826264844%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264828264849%_))
                            (let ((_%$%e264829264852%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264828264849%_))))
                              (let ((_%$%hd264830264855%_
                                     (##car _%$%e264829264852%_))
                                    (_%$%tl264831264857%_
                                     (##cdr _%$%e264829264852%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264831264857%_))
                                    (let ((_%$%e264832264860%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264831264857%_))))
                                      (let ((_%$%hd264833264863%_
                                             (##car _%$%e264832264860%_))
                                            (_%$%tl264834264865%_
                                             (##cdr _%$%e264832264860%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264834264865%_))
                                            (gxc#compile-e__1
                                             _%self264819%_
                                             _%$%hd264833264863%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264822264839%_
                                               _%$%g264823264842%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264822264839%_
                                       _%$%g264823264842%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264822264839%_ _%$%g264823264842%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264822264839%_ _%$%g264823264842%_))))))
        (declare (not safe))
        (_%$%g264821264884%_ _%stx264820%_))))
  (define gxc#apply-define-syntax%
    (lambda (_%self264750%_ _%stx264751%_)
      (let* ((_%$%g264753264770%_
              (lambda (_%$%g264754264767%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264754264767%_))))
             (_%$%g264752264816%_
              (lambda (_%$%g264754264773%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264754264773%_))
                    (let ((_%$%e264757264775%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264754264773%_))))
                      (let ((_%$%hd264758264778%_ (##car _%$%e264757264775%_))
                            (_%$%tl264759264780%_ (##cdr _%$%e264757264775%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264759264780%_))
                            (let ((_%$%e264760264783%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264759264780%_))))
                              (let ((_%$%hd264761264786%_
                                     (##car _%$%e264760264783%_))
                                    (_%$%tl264762264788%_
                                     (##cdr _%$%e264760264783%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264762264788%_))
                                    (let ((_%$%e264763264791%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264762264788%_))))
                                      (let ((_%$%hd264764264794%_
                                             (##car _%$%e264763264791%_))
                                            (_%$%tl264765264796%_
                                             (##cdr _%$%e264763264791%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264765264796%_))
                                            (let ((__tmp266522
                                                   (lambda ()
                                                     (gxc#compile-e__1
                                                      _%self264750%_
                                                      _%$%hd264764264794%_)))
                                                  (__tmp266521
                                                   (fx+ (let ()
                                                          (declare (not safe))
                                                          (gx#current-expander-phi))
                                                        '1)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp266522
                                               gx#current-expander-phi
                                               __tmp266521))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264753264770%_
                                               _%$%g264754264773%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264753264770%_
                                       _%$%g264754264773%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264753264770%_ _%$%g264754264773%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264753264770%_ _%$%g264754264773%_))))))
        (declare (not safe))
        (_%$%g264752264816%_ _%stx264751%_))))
  (define gxc#apply-body-lambda%
    (lambda (_%self264682%_ _%stx264683%_)
      (let* ((_%$%g264685264702%_
              (lambda (_%$%g264686264699%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264686264699%_))))
             (_%$%g264684264747%_
              (lambda (_%$%g264686264705%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264686264705%_))
                    (let ((_%$%e264689264707%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264686264705%_))))
                      (let ((_%$%hd264690264710%_ (##car _%$%e264689264707%_))
                            (_%$%tl264691264712%_ (##cdr _%$%e264689264707%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264691264712%_))
                            (let ((_%$%e264692264715%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264691264712%_))))
                              (let ((_%$%hd264693264718%_
                                     (##car _%$%e264692264715%_))
                                    (_%$%tl264694264720%_
                                     (##cdr _%$%e264692264715%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264694264720%_))
                                    (let ((_%$%e264695264723%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264694264720%_))))
                                      (let ((_%$%hd264696264726%_
                                             (##car _%$%e264695264723%_))
                                            (_%$%tl264697264728%_
                                             (##cdr _%$%e264695264723%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264697264728%_))
                                            (gxc#compile-e__1
                                             _%self264682%_
                                             _%$%hd264696264726%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264685264702%_
                                               _%$%g264686264705%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264685264702%_
                                       _%$%g264686264705%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264685264702%_ _%$%g264686264705%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264685264702%_ _%$%g264686264705%_))))))
        (declare (not safe))
        (_%$%g264684264747%_ _%stx264683%_))))
  (define gxc#apply-body-case-lambda%
    (lambda (_%self264568%_ _%stx264569%_)
      (let* ((_%$%g264571264599%_
              (lambda (_%$%g264572264596%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264572264596%_))))
             (_%$%g264570264679%_
              (lambda (_%$%g264572264602%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264572264602%_))
                    (let ((_%$%e264575264604%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264572264602%_))))
                      (let ((_%$%hd264576264607%_ (##car _%$%e264575264604%_))
                            (_%$%tl264577264609%_ (##cdr _%$%e264575264604%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl264577264609%_))
                            (let ((_g266523_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl264577264609%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target264578264612%_
                                       (##values-ref _g266523_ 0))
                                      (_%$%tl264580264614%_
                                       (##values-ref _g266523_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl264580264614%_))
                                      (letrec ((_%$%loop264581264617%_
                                                (lambda (_%$%hd264579264620%_
                                                         _%$%body264585264622%_
                                                         _%$%hd264586264623%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd264579264620%_))
                                                      (let ((_%$%e264582264625%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd264579264620%_))))
                                                        (let ((_%$%lp-hd264583264628%_
                                                               (##car _%$%e264582264625%_))
                                                              (_%$%lp-tl264584264630%_
                                                               (##cdr _%$%e264582264625%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd264583264628%_))
                      (let ((_%$%e264589264633%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd264583264628%_))))
                        (let ((_%$%hd264590264636%_
                               (##car _%$%e264589264633%_))
                              (_%$%tl264591264638%_
                               (##cdr _%$%e264589264633%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl264591264638%_))
                              (let ((_%$%e264592264641%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl264591264638%_))))
                                (let ((_%$%hd264593264644%_
                                       (##car _%$%e264592264641%_))
                                      (_%$%tl264594264646%_
                                       (##cdr _%$%e264592264641%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl264594264646%_))
                                      (let ((__tmp266525
                                             (cons _%$%hd264593264644%_
                                                   _%$%body264585264622%_))
                                            (__tmp266524
                                             (cons _%$%hd264590264636%_
                                                   _%$%hd264586264623%_)))
                                        (declare (not safe))
                                        (_%$%loop264581264617%_
                                         _%$%lp-tl264584264630%_
                                         __tmp266525
                                         __tmp266524))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g264571264599%_
                                         _%$%g264572264602%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g264571264599%_ _%$%g264572264602%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g264571264599%_ _%$%g264572264602%_)))))
              (let ((_%$%body264587264649%_ (reverse _%$%body264585264622%_))
                    (_%$%hd264588264650%_ (reverse _%$%hd264586264623%_)))
                (for-each
                 (lambda (_%$%g264667264669%_)
                   (gxc#compile-e__1 _%self264568%_ _%$%g264667264669%_))
                 (let ((__tmp266526
                        (lambda (_%$%g264671264674%_ _%$%g264672264676%_)
                          (cons _%$%g264671264674%_ _%$%g264672264676%_))))
                   (##fast-call
                    foldr__0
                    __tmp266526
                    '()
                    _%$%body264587264649%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop264581264617%_
                                           _%$%target264578264612%_
                                           '()
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g264571264599%_
                                         _%$%g264572264602%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264571264599%_ _%$%g264572264602%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264571264599%_ _%$%g264572264602%_))))))
        (declare (not safe))
        (_%$%g264570264679%_ _%stx264569%_))))
  (define gxc#apply-body-let-values%
    (lambda (_%self264425%_ _%stx264426%_)
      (let* ((_%$%g264428264463%_
              (lambda (_%$%g264429264460%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264429264460%_))))
             (_%$%g264427264565%_
              (lambda (_%$%g264429264466%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264429264466%_))
                    (let ((_%$%e264433264468%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264429264466%_))))
                      (let ((_%$%hd264434264471%_ (##car _%$%e264433264468%_))
                            (_%$%tl264435264473%_ (##cdr _%$%e264433264468%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264435264473%_))
                            (let ((_%$%e264436264476%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264435264473%_))))
                              (let ((_%$%hd264437264479%_
                                     (##car _%$%e264436264476%_))
                                    (_%$%tl264438264481%_
                                     (##cdr _%$%e264436264476%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd264437264479%_))
                                    (let ((_g266527_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd264437264479%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target264439264484%_
                                               (##values-ref _g266527_ 0))
                                              (_%$%tl264441264486%_
                                               (##values-ref _g266527_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl264441264486%_))
                                              (letrec ((_%$%loop264442264489%_
                                                        (lambda (_%$%hd264440264492%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr264446264494%_
                         _%$%hd264447264495%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd264440264492%_))
                      (let ((_%$%e264443264497%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd264440264492%_))))
                        (let ((_%$%lp-hd264444264500%_
                               (##car _%$%e264443264497%_))
                              (_%$%lp-tl264445264502%_
                               (##cdr _%$%e264443264497%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd264444264500%_))
                              (let ((_%$%e264450264505%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd264444264500%_))))
                                (let ((_%$%hd264451264508%_
                                       (##car _%$%e264450264505%_))
                                      (_%$%tl264452264510%_
                                       (##cdr _%$%e264450264505%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl264452264510%_))
                                      (let ((_%$%e264453264513%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl264452264510%_))))
                                        (let ((_%$%hd264454264516%_
                                               (##car _%$%e264453264513%_))
                                              (_%$%tl264455264518%_
                                               (##cdr _%$%e264453264513%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl264455264518%_))
                                              (let ((__tmp266529
                                                     (cons _%$%hd264454264516%_
                                                           _%$%expr264446264494%_))
                                                    (__tmp266528
                                                     (cons _%$%hd264451264508%_
                                                           _%$%hd264447264495%_)))
                                                (declare (not safe))
                                                (_%$%loop264442264489%_
                                                 _%$%lp-tl264445264502%_
                                                 __tmp266529
                                                 __tmp266528))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g264428264463%_
                                                 _%$%g264429264466%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g264428264463%_
                                         _%$%g264429264466%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g264428264463%_ _%$%g264429264466%_)))))
                      (let ((_%$%expr264448264521%_
                             (reverse _%$%expr264446264494%_))
                            (_%$%hd264449264522%_
                             (reverse _%$%hd264447264495%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264438264481%_))
                            (let ((_%$%e264456264524%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264438264481%_))))
                              (let ((_%$%hd264457264527%_
                                     (##car _%$%e264456264524%_))
                                    (_%$%tl264458264529%_
                                     (##cdr _%$%e264456264524%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl264458264529%_))
                                    (for-each
                                     (lambda (_%$%g264553264555%_)
                                       (gxc#compile-e__1
                                        _%self264425%_
                                        _%$%g264553264555%_))
                                     (let ((__tmp266531
                                            (lambda (_%$%g264557264560%_
                                                     _%$%g264558264562%_)
                                              (cons _%$%g264557264560%_
                                                    _%$%g264558264562%_)))
                                           (__tmp266530
                                            (cons _%$%hd264457264527%_ '())))
                                       (##fast-call
                                        foldr__0
                                        __tmp266531
                                        __tmp266530
                                        _%$%expr264448264521%_)))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264428264463%_
                                       _%$%g264429264466%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264428264463%_ _%$%g264429264466%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop264442264489%_
                                                   _%$%target264439264484%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g264428264463%_
                                                 _%$%g264429264466%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264428264463%_
                                       _%$%g264429264466%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264428264463%_ _%$%g264429264466%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264428264463%_ _%$%g264429264466%_))))))
        (declare (not safe))
        (_%$%g264427264565%_ _%stx264426%_))))
  (define gxc#apply-body-last-let-values%
    (lambda (_%self264370%_ _%stx264371%_)
      (let* ((_%$%g264373264387%_
              (lambda (_%$%g264374264384%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264374264384%_))))
             (_%$%g264372264422%_
              (lambda (_%$%g264374264390%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264374264390%_))
                    (let ((_%$%e264377264392%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264374264390%_))))
                      (let ((_%$%hd264378264395%_ (##car _%$%e264377264392%_))
                            (_%$%tl264379264397%_ (##cdr _%$%e264377264392%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264379264397%_))
                            (let ((_%$%e264380264400%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264379264397%_))))
                              (let ((_%$%hd264381264403%_
                                     (##car _%$%e264380264400%_))
                                    (_%$%tl264382264405%_
                                     (##cdr _%$%e264380264400%_)))
                                (gxc#compile-e__1
                                 _%self264370%_
                                 (last _%$%tl264382264405%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264373264387%_ _%$%g264374264390%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264373264387%_ _%$%g264374264390%_))))))
        (declare (not safe))
        (_%$%g264372264422%_ _%stx264371%_))))
  (define gxc#apply-body-setq%
    (lambda (_%self264302%_ _%stx264303%_)
      (let* ((_%$%g264305264322%_
              (lambda (_%$%g264306264319%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264306264319%_))))
             (_%$%g264304264367%_
              (lambda (_%$%g264306264325%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264306264325%_))
                    (let ((_%$%e264309264327%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264306264325%_))))
                      (let ((_%$%hd264310264330%_ (##car _%$%e264309264327%_))
                            (_%$%tl264311264332%_ (##cdr _%$%e264309264327%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264311264332%_))
                            (let ((_%$%e264312264335%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264311264332%_))))
                              (let ((_%$%hd264313264338%_
                                     (##car _%$%e264312264335%_))
                                    (_%$%tl264314264340%_
                                     (##cdr _%$%e264312264335%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl264314264340%_))
                                    (let ((_%$%e264315264343%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl264314264340%_))))
                                      (let ((_%$%hd264316264346%_
                                             (##car _%$%e264315264343%_))
                                            (_%$%tl264317264348%_
                                             (##cdr _%$%e264315264343%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264317264348%_))
                                            (gxc#compile-e__1
                                             _%self264302%_
                                             _%$%hd264316264346%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g264305264322%_
                                               _%$%g264306264325%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g264305264322%_
                                       _%$%g264306264325%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264305264322%_ _%$%g264306264325%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264305264322%_ _%$%g264306264325%_))))))
        (declare (not safe))
        (_%$%g264304264367%_ _%stx264303%_))))
  (define gxc#apply-operands
    (lambda (_%self264217%_ _%stx264218%_)
      (let* ((_%$%g264220264239%_
              (lambda (_%$%g264221264236%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264221264236%_))))
             (_%$%g264219264299%_
              (lambda (_%$%g264221264242%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264221264242%_))
                    (let ((_%$%e264223264244%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264221264242%_))))
                      (let ((_%$%hd264224264247%_ (##car _%$%e264223264244%_))
                            (_%$%tl264225264249%_ (##cdr _%$%e264223264244%_)))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl264225264249%_))
                            (let ((_g266532_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice
                                      _%$%tl264225264249%_
                                      '0))))
                              (begin
                                #!void
                                (let ((_%$%target264226264252%_
                                       (##values-ref _g266532_ 0))
                                      (_%$%tl264228264254%_
                                       (##values-ref _g266532_ 1)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl264228264254%_))
                                      (letrec ((_%$%loop264229264257%_
                                                (lambda (_%$%hd264227264260%_
                                                         _%$%rands264233264262%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd264227264260%_))
                                                      (let ((_%$%e264230264264%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd264227264260%_))))
                                                        (let ((_%$%lp-hd264231264267%_
                                                               (##car _%$%e264230264264%_))
                                                              (_%$%lp-tl264232264269%_
                                                               (##cdr _%$%e264230264264%_)))
                                                          (let ((__tmp266533
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd264231264267%_
                               _%$%rands264233264262%_)))
                    (declare (not safe))
                    (_%$%loop264229264257%_
                     _%$%lp-tl264232264269%_
                     __tmp266533))))
              (let ((_%$%rands264234264272%_
                     (reverse _%$%rands264233264262%_)))
                (for-each
                 (lambda (_%$%g264287264289%_)
                   (gxc#compile-e__1 _%self264217%_ _%$%g264287264289%_))
                 (let ((__tmp266534
                        (lambda (_%$%g264291264294%_ _%$%g264292264296%_)
                          (cons _%$%g264291264294%_ _%$%g264292264296%_))))
                   (##fast-call
                    foldr__0
                    __tmp266534
                    '()
                    _%$%rands264234264272%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop264229264257%_
                                           _%$%target264226264252%_
                                           '())))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g264220264239%_
                                         _%$%g264221264242%_))))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264220264239%_ _%$%g264221264242%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264220264239%_ _%$%g264221264242%_))))))
        (declare (not safe))
        (_%$%g264219264299%_ _%stx264218%_))))
  (define gxc#xform-wrap-source
    (lambda (_%stx264214%_ _%src-stx264215%_)
      (let ((__tmp266535
             (let () (##fast-call gx#stx-source _%src-stx264215%_))))
        (##fast-call gx#stx-wrap-source _%stx264214%_ __tmp266535))))
  (define gxc#xform-wrap-apply
    (lambda (_%stx264210%_ _%src-stx264211%_ _%ctx264212%_)
      (gxc#compile-e__1
       _%ctx264212%_
       (gxc#xform-wrap-source _%stx264210%_ _%src-stx264211%_))))
  (define gxc#xform-begin%
    (lambda (_%self264165%_ _%stx264166%_)
      (let* ((_%$%g264168264178%_
              (lambda (_%$%g264169264175%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264169264175%_))))
             (_%$%g264167264207%_
              (lambda (_%$%g264169264181%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264169264181%_))
                    (let ((_%$%e264171264183%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264169264181%_))))
                      (let ((_%$%hd264172264186%_ (##car _%$%e264171264183%_))
                            (_%$%tl264173264188%_ (##cdr _%$%e264171264183%_)))
                        (let ((_%forms264205%_
                               (map (lambda (_%$%g264200264202%_)
                                      (gxc#compile-e__1
                                       _%self264165%_
                                       _%$%g264200264202%_))
                                    _%$%tl264173264188%_)))
                          (gxc#xform-wrap-source
                           (cons '%#begin _%forms264205%_)
                           _%stx264166%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264168264178%_ _%$%g264169264181%_))))))
        (declare (not safe))
        (_%$%g264167264207%_ _%stx264166%_))))
  (define gxc#xform-begin-syntax%
    (lambda (_%self264119%_ _%stx264120%_)
      (let* ((_%$%g264122264132%_
              (lambda (_%$%g264123264129%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264123264129%_))))
             (_%$%g264121264162%_
              (lambda (_%$%g264123264135%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264123264135%_))
                    (let ((_%$%e264125264137%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264123264135%_))))
                      (let ((_%$%hd264126264140%_ (##car _%$%e264125264137%_))
                            (_%$%tl264127264142%_ (##cdr _%$%e264125264137%_)))
                        (let ((__tmp266537
                               (lambda ()
                                 (let ((_%forms264160%_
                                        (map (lambda (_%$%g264155264157%_)
                                               (gxc#compile-e__1
                                                _%self264119%_
                                                _%$%g264155264157%_))
                                             _%$%tl264127264142%_)))
                                   (gxc#xform-wrap-source
                                    (cons '%#begin-syntax _%forms264160%_)
                                    _%stx264120%_))))
                              (__tmp266536
                               (fx+ (let ()
                                      (declare (not safe))
                                      (gx#current-expander-phi))
                                    '1)))
                          (##fast-call
                           call-with-parameters__1
                           __tmp266537
                           gx#current-expander-phi
                           __tmp266536))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264122264132%_ _%$%g264123264135%_))))))
        (declare (not safe))
        (_%$%g264121264162%_ _%stx264120%_))))
  (define gxc#xform-module%
    (lambda (_%self264056%_ _%stx264057%_)
      (let* ((_%$%g264059264073%_
              (lambda (_%$%g264060264070%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g264060264070%_))))
             (_%$%g264058264116%_
              (lambda (_%$%g264060264076%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g264060264076%_))
                    (let ((_%$%e264063264078%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g264060264076%_))))
                      (let ((_%$%hd264064264081%_ (##car _%$%e264063264078%_))
                            (_%$%tl264065264083%_ (##cdr _%$%e264063264078%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl264065264083%_))
                            (let ((_%$%e264066264086%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl264065264083%_))))
                              (let ((_%$%hd264067264089%_
                                     (##car _%$%e264066264086%_))
                                    (_%$%tl264068264091%_
                                     (##cdr _%$%e264066264086%_)))
                                (let* ((_%ctx264108%_
                                        (let ()
                                          (##fast-call
                                           gxc#compile-syntax-local-e__0
                                           _%$%hd264067264089%_)))
                                       (_%code264110%_
                                        (##structure-ref
                                         _%ctx264108%_
                                         '11
                                         gx#module-context::t
                                         '#f))
                                       (_%code264113%_
                                        (let ((__tmp266538
                                               (lambda ()
                                                 (gxc#compile-e__1
                                                  _%self264056%_
                                                  _%code264110%_))))
                                          (##fast-call
                                           call-with-parameters__1
                                           __tmp266538
                                           gx#current-expander-context
                                           _%ctx264108%_))))
                                  (##structure-set!
                                   _%ctx264108%_
                                   _%code264113%_
                                   '11
                                   gx#module-context::t
                                   '#f)
                                  (gxc#xform-wrap-source
                                   (cons '%#module
                                         (cons _%$%hd264067264089%_
                                               (cons _%code264113%_ '())))
                                   _%stx264057%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%g264059264073%_ _%$%g264060264076%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g264059264073%_ _%$%g264060264076%_))))))
        (declare (not safe))
        (_%$%g264058264116%_ _%stx264057%_))))
  (define gxc#xform-define-values%
    (lambda (_%self263986%_ _%stx263987%_)
      (let* ((_%$%g263989264006%_
              (lambda (_%$%g263990264003%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263990264003%_))))
             (_%$%g263988264053%_
              (lambda (_%$%g263990264009%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263990264009%_))
                    (let ((_%$%e263993264011%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263990264009%_))))
                      (let ((_%$%hd263994264014%_ (##car _%$%e263993264011%_))
                            (_%$%tl263995264016%_ (##cdr _%$%e263993264011%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263995264016%_))
                            (let ((_%$%e263996264019%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263995264016%_))))
                              (let ((_%$%hd263997264022%_
                                     (##car _%$%e263996264019%_))
                                    (_%$%tl263998264024%_
                                     (##cdr _%$%e263996264019%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl263998264024%_))
                                    (let ((_%$%e263999264027%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl263998264024%_))))
                                      (let ((_%$%hd264000264030%_
                                             (##car _%$%e263999264027%_))
                                            (_%$%tl264001264032%_
                                             (##cdr _%$%e263999264027%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl264001264032%_))
                                            (let ((_%expr264051%_
                                                   (gxc#compile-e__1
                                                    _%self263986%_
                                                    _%$%hd264000264030%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#define-values
                                                     (cons _%$%hd263997264022%_
                                                           (cons _%expr264051%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx263987%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g263989264006%_
                                               _%$%g263990264009%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263989264006%_
                                       _%$%g263990264009%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263989264006%_ _%$%g263990264009%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263989264006%_ _%$%g263990264009%_))))))
        (declare (not safe))
        (_%$%g263988264053%_ _%stx263987%_))))
  (define gxc#xform-define-syntax%
    (lambda (_%self263915%_ _%stx263916%_)
      (let* ((_%$%g263918263935%_
              (lambda (_%$%g263919263932%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263919263932%_))))
             (_%$%g263917263983%_
              (lambda (_%$%g263919263938%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263919263938%_))
                    (let ((_%$%e263922263940%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263919263938%_))))
                      (let ((_%$%hd263923263943%_ (##car _%$%e263922263940%_))
                            (_%$%tl263924263945%_ (##cdr _%$%e263922263940%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263924263945%_))
                            (let ((_%$%e263925263948%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263924263945%_))))
                              (let ((_%$%hd263926263951%_
                                     (##car _%$%e263925263948%_))
                                    (_%$%tl263927263953%_
                                     (##cdr _%$%e263925263948%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl263927263953%_))
                                    (let ((_%$%e263928263956%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl263927263953%_))))
                                      (let ((_%$%hd263929263959%_
                                             (##car _%$%e263928263956%_))
                                            (_%$%tl263930263961%_
                                             (##cdr _%$%e263928263956%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl263930263961%_))
                                            (let ((__tmp266540
                                                   (lambda ()
                                                     (let ((_%expr263981%_
                                                            (gxc#compile-e__1
                                                             _%self263915%_
                                                             _%$%hd263929263959%_)))
                                                       (gxc#xform-wrap-source
                                                        (cons '%#define-syntax
                                                              (cons _%$%hd263926263951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%expr263981%_ '())))
                _%stx263916%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (__tmp266539
                                                   (fx+ (let ()
                                                          (declare (not safe))
                                                          (gx#current-expander-phi))
                                                        '1)))
                                              (##fast-call
                                               call-with-parameters__1
                                               __tmp266540
                                               gx#current-expander-phi
                                               __tmp266539))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g263918263935%_
                                               _%$%g263919263938%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263918263935%_
                                       _%$%g263919263938%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263918263935%_ _%$%g263919263938%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263918263935%_ _%$%g263919263938%_))))))
        (declare (not safe))
        (_%$%g263917263983%_ _%stx263916%_))))
  (define gxc#xform-begin-annotation%
    (lambda (_%self263845%_ _%stx263846%_)
      (let* ((_%$%g263848263865%_
              (lambda (_%$%g263849263862%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263849263862%_))))
             (_%$%g263847263912%_
              (lambda (_%$%g263849263868%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263849263868%_))
                    (let ((_%$%e263852263870%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263849263868%_))))
                      (let ((_%$%hd263853263873%_ (##car _%$%e263852263870%_))
                            (_%$%tl263854263875%_ (##cdr _%$%e263852263870%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263854263875%_))
                            (let ((_%$%e263855263878%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263854263875%_))))
                              (let ((_%$%hd263856263881%_
                                     (##car _%$%e263855263878%_))
                                    (_%$%tl263857263883%_
                                     (##cdr _%$%e263855263878%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl263857263883%_))
                                    (let ((_%$%e263858263886%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl263857263883%_))))
                                      (let ((_%$%hd263859263889%_
                                             (##car _%$%e263858263886%_))
                                            (_%$%tl263860263891%_
                                             (##cdr _%$%e263858263886%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl263860263891%_))
                                            (let ((_%expr263910%_
                                                   (gxc#compile-e__1
                                                    _%self263845%_
                                                    _%$%hd263859263889%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#begin-annotation
                                                     (cons _%$%hd263856263881%_
                                                           (cons _%expr263910%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx263846%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g263848263865%_
                                               _%$%g263849263868%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263848263865%_
                                       _%$%g263849263868%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263848263865%_ _%$%g263849263868%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263848263865%_ _%$%g263849263868%_))))))
        (declare (not safe))
        (_%$%g263847263912%_ _%stx263846%_))))
  (define gxc#xform-lambda%
    (lambda (_%self263783%_ _%stx263784%_)
      (let* ((_%$%g263786263800%_
              (lambda (_%$%g263787263797%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263787263797%_))))
             (_%$%g263785263842%_
              (lambda (_%$%g263787263803%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263787263803%_))
                    (let ((_%$%e263790263805%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263787263803%_))))
                      (let ((_%$%hd263791263808%_ (##car _%$%e263790263805%_))
                            (_%$%tl263792263810%_ (##cdr _%$%e263790263805%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263792263810%_))
                            (let ((_%$%e263793263813%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263792263810%_))))
                              (let ((_%$%hd263794263816%_
                                     (##car _%$%e263793263813%_))
                                    (_%$%tl263795263818%_
                                     (##cdr _%$%e263793263813%_)))
                                (let ((__tmp266542
                                       (lambda ()
                                         (let ((_%body263840%_
                                                (map (lambda (_%$%g263835263837%_)
                                                       (gxc#compile-e__1
                                                        _%self263783%_
                                                        _%$%g263835263837%_))
                                                     _%$%tl263795263818%_)))
                                           (gxc#xform-wrap-source
                                            (cons '%#lambda
                                                  (cons _%$%hd263794263816%_
                                                        _%body263840%_))
                                            _%stx263784%_))))
                                      (__tmp266541
                                       (gxc#xform-let-locals
                                        _%$%hd263794263816%_)))
                                  (##fast-call
                                   call-with-parameters__1
                                   __tmp266542
                                   gxc#current-compile-local-env
                                   __tmp266541))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263786263800%_ _%$%g263787263803%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263786263800%_ _%$%g263787263803%_))))))
        (declare (not safe))
        (_%$%g263785263842%_ _%stx263784%_))))
  (define gxc#xform-case-lambda%
    (lambda (_%self263691%_ _%stx263692%_)
      (letrec ((_%clause-e263694%_
                (lambda (_%clause263735%_)
                  (let* ((_%$%g263737263748%_
                          (lambda (_%$%g263738263745%_)
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%$%g263738263745%_))))
                         (_%$%g263736263780%_
                          (lambda (_%$%g263738263751%_)
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%g263738263751%_))
                                (let ((_%$%e263741263753%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%g263738263751%_))))
                                  (let ((_%$%hd263742263756%_
                                         (##car _%$%e263741263753%_))
                                        (_%$%tl263743263758%_
                                         (##cdr _%$%e263741263753%_)))
                                    (let ((__tmp266544
                                           (lambda ()
                                             (let ((_%body263778%_
                                                    (map (lambda (_%$%g263773263775%_)
                                                           (gxc#compile-e__1
                                                            _%self263691%_
                                                            _%$%g263773263775%_))
                                                         _%$%tl263743263758%_)))
                                               (cons _%$%hd263742263756%_
                                                     _%body263778%_))))
                                          (__tmp266543
                                           (gxc#xform-let-locals
                                            _%$%hd263742263756%_)))
                                      (##fast-call
                                       call-with-parameters__1
                                       __tmp266544
                                       gxc#current-compile-local-env
                                       __tmp266543))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g263737263748%_
                                   _%$%g263738263751%_))))))
                    (declare (not safe))
                    (_%$%g263736263780%_ _%clause263735%_)))))
        (let* ((_%$%g263696263706%_
                (lambda (_%$%g263697263703%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g263697263703%_))))
               (_%$%g263695263732%_
                (lambda (_%$%g263697263709%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g263697263709%_))
                      (let ((_%$%e263699263711%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g263697263709%_))))
                        (let ((_%$%hd263700263714%_
                               (##car _%$%e263699263711%_))
                              (_%$%tl263701263716%_
                               (##cdr _%$%e263699263711%_)))
                          (let ((_%clauses263730%_
                                 (map _%clause-e263694%_
                                      _%$%tl263701263716%_)))
                            (gxc#xform-wrap-source
                             (cons '%#case-lambda _%clauses263730%_)
                             _%stx263692%_))))
                      (let ()
                        (declare (not safe))
                        (_%$%g263696263706%_ _%$%g263697263709%_))))))
          (declare (not safe))
          (_%$%g263695263732%_ _%stx263692%_)))))
  (define gxc#xform-let-values%__%
    (lambda (_%self263438%_ _%stx263439%_ _%inner263440%_)
      (let* ((_%$%g263442263475%_
              (lambda (_%$%g263443263472%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263443263472%_))))
             (_%$%g263441263676%_
              (lambda (_%$%g263443263478%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263443263478%_))
                    (let ((_%$%e263448263480%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263443263478%_))))
                      (let ((_%$%hd263449263483%_ (##car _%$%e263448263480%_))
                            (_%$%tl263450263485%_ (##cdr _%$%e263448263480%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263450263485%_))
                            (let ((_%$%e263451263488%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263450263485%_))))
                              (let ((_%$%hd263452263491%_
                                     (##car _%$%e263451263488%_))
                                    (_%$%tl263453263493%_
                                     (##cdr _%$%e263451263488%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd263452263491%_))
                                    (let ((_g266545_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd263452263491%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target263454263496%_
                                               (##values-ref _g266545_ 0))
                                              (_%$%tl263456263498%_
                                               (##values-ref _g266545_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl263456263498%_))
                                              (letrec ((_%$%loop263457263501%_
                                                        (lambda (_%$%hd263455263504%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr263461263506%_
                         _%$%hd263462263507%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd263455263504%_))
                      (let ((_%$%e263458263509%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd263455263504%_))))
                        (let ((_%$%lp-hd263459263512%_
                               (##car _%$%e263458263509%_))
                              (_%$%lp-tl263460263514%_
                               (##cdr _%$%e263458263509%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd263459263512%_))
                              (let ((_%$%e263465263517%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd263459263512%_))))
                                (let ((_%$%hd263466263520%_
                                       (##car _%$%e263465263517%_))
                                      (_%$%tl263467263522%_
                                       (##cdr _%$%e263465263517%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl263467263522%_))
                                      (let ((_%$%e263468263525%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl263467263522%_))))
                                        (let ((_%$%hd263469263528%_
                                               (##car _%$%e263468263525%_))
                                              (_%$%tl263470263530%_
                                               (##cdr _%$%e263468263525%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl263470263530%_))
                                              (let ((__tmp266547
                                                     (cons _%$%hd263469263528%_
                                                           _%$%expr263461263506%_))
                                                    (__tmp266546
                                                     (cons _%$%hd263466263520%_
                                                           _%$%hd263462263507%_)))
                                                (declare (not safe))
                                                (_%$%loop263457263501%_
                                                 _%$%lp-tl263460263514%_
                                                 __tmp266547
                                                 __tmp266546))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263442263475%_
                                                 _%$%g263443263478%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g263442263475%_
                                         _%$%g263443263478%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g263442263475%_ _%$%g263443263478%_)))))
                      (let ((_%$%expr263463263533%_
                             (reverse _%$%expr263461263506%_))
                            (_%$%hd263464263534%_
                             (reverse _%$%hd263462263507%_)))
                        (let* ((_%$%g263558263574%_
                                (lambda (_%$%g263559263571%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g263559263571%_))))
                               (_%$%g263557263662%_
                                (lambda (_%$%g263559263577%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%g263559263577%_))
                                      (let ((_g266548_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%g263559263577%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target263561263579%_
                                                 (##values-ref _g266548_ 0))
                                                (_%$%tl263563263581%_
                                                 (##values-ref _g266548_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl263563263581%_))
                                                (letrec ((_%$%loop263564263584%_
                                                          (lambda (_%$%hd263562263587%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%expr263568263589%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd263562263587%_))
                        (let ((_%$%e263565263591%_
                               (let ()
                                 (##fast-call
                                  gx#syntax-e
                                  _%$%hd263562263587%_))))
                          (let ((_%$%lp-hd263566263594%_
                                 (##car _%$%e263565263591%_))
                                (_%$%lp-tl263567263596%_
                                 (##cdr _%$%e263565263591%_)))
                            (let ((__tmp266549
                                   (cons _%$%lp-hd263566263594%_
                                         _%$%expr263568263589%_)))
                              (declare (not safe))
                              (_%$%loop263564263584%_
                               _%$%lp-tl263567263596%_
                               __tmp266549))))
                        (let ((_%$%expr263569263599%_
                               (reverse _%$%expr263568263589%_)))
                          (let ((__tmp266552
                                 (lambda ()
                                   (let* ((_%$%g263615263622%_
                                           (lambda (_%$%g263616263619%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g263616263619%_))))
                                          (_%$%g263614263648%_
                                           (lambda (_%$%g263616263625%_)
                                             (gxc#xform-wrap-source
                                              (cons _%$%hd263449263483%_
                                                    (cons (begin
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#syntax-check-splice-targets
                                                               _%$%expr263569263599%_
                                                               _%$%hd263464263534%_))
                                                            (let ((__tmp266553
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%g263637263641%_
                                    _%$%g263638263643%_
                                    _%$%g263639263645%_)
                             (cons (cons _%$%g263638263643%_
                                         (cons _%$%g263637263641%_ '()))
                                   _%$%g263639263645%_))))
                      (##fast-call
                       foldr__1
                       __tmp266553
                       '()
                       _%$%expr263569263599%_
                       _%$%hd263464263534%_)))
                  _%$%g263616263625%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              _%stx263439%_)))
                                          (__tmp266554
                                           (map (lambda (_%$%g263650263652%_)
                                                  (gxc#compile-e__1
                                                   _%inner263440%_
                                                   _%$%g263650263652%_))
                                                _%$%tl263453263493%_)))
                                     (declare (not safe))
                                     (_%$%g263614263648%_ __tmp266554))))
                                (__tmp266550
                                 (gxc#xform-let-locals
                                  (let ((__tmp266551
                                         (lambda (_%$%g263654263657%_
                                                  _%$%g263655263659%_)
                                           (cons _%$%g263654263657%_
                                                 _%$%g263655263659%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp266551
                                     '()
                                     _%$%hd263464263534%_)))))
                            (##fast-call
                             call-with-parameters__1
                             __tmp266552
                             gxc#current-compile-local-env
                             __tmp266550)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop263564263584%_
                                                     _%$%target263561263579%_
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g263558263574%_
                                                   _%$%g263559263577%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g263558263574%_
                                         _%$%g263559263577%_)))))
                               (__tmp266555
                                (map (lambda (_%$%g263664263666%_)
                                       (gxc#compile-e__1
                                        _%self263438%_
                                        _%$%g263664263666%_))
                                     (let ((__tmp266556
                                            (lambda (_%$%g263668263671%_
                                                     _%$%g263669263673%_)
                                              (cons _%$%g263668263671%_
                                                    _%$%g263669263673%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp266556
                                        '()
                                        _%$%expr263463263533%_)))))
                          (declare (not safe))
                          (_%$%g263557263662%_ __tmp266555)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop263457263501%_
                                                   _%$%target263454263496%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263442263475%_
                                                 _%$%g263443263478%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263442263475%_
                                       _%$%g263443263478%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263442263475%_ _%$%g263443263478%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263442263475%_ _%$%g263443263478%_))))))
        (declare (not safe))
        (_%$%g263441263676%_ _%stx263439%_))))
  (define gxc#xform-let-values%__0
    (lambda (_%self263682%_ _%stx263683%_)
      (let ((_%inner263685%_ _%self263682%_))
        (gxc#xform-let-values%__%
         _%self263682%_
         _%stx263683%_
         _%inner263685%_))))
  (define gxc#xform-let-values%
    (lambda (_g266557_ _g266558_ #!optional (_g266559_ '#!missing-argument))
      (cond ((##eq? _g266559_ '#!missing-argument)
             (gxc#xform-let-values%__0 _g266557_ _g266558_))
            (else (gxc#xform-let-values%__% _g266557_ _g266558_ _g266559_)))))
  (define gxc#xform-letrec-values%
    (lambda (_%self263197%_ _%stx263198%_)
      (let* ((_%$%g263200263233%_
              (lambda (_%$%g263201263230%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263201263230%_))))
             (_%$%g263199263434%_
              (lambda (_%$%g263201263236%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263201263236%_))
                    (let ((_%$%e263206263238%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263201263236%_))))
                      (let ((_%$%hd263207263241%_ (##car _%$%e263206263238%_))
                            (_%$%tl263208263243%_ (##cdr _%$%e263206263238%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl263208263243%_))
                            (let ((_%$%e263209263246%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl263208263243%_))))
                              (let ((_%$%hd263210263249%_
                                     (##car _%$%e263209263246%_))
                                    (_%$%tl263211263251%_
                                     (##cdr _%$%e263209263246%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd263210263249%_))
                                    (let ((_g266560_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice
                                              _%$%hd263210263249%_
                                              '0))))
                                      (begin
                                        #!void
                                        (let ((_%$%target263212263254%_
                                               (##values-ref _g266560_ 0))
                                              (_%$%tl263214263256%_
                                               (##values-ref _g266560_ 1)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl263214263256%_))
                                              (letrec ((_%$%loop263215263259%_
                                                        (lambda (_%$%hd263213263262%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%expr263219263264%_
                         _%$%hd263220263265%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%hd263213263262%_))
                      (let ((_%$%e263216263267%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd263213263262%_))))
                        (let ((_%$%lp-hd263217263270%_
                               (##car _%$%e263216263267%_))
                              (_%$%lp-tl263218263272%_
                               (##cdr _%$%e263216263267%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%lp-hd263217263270%_))
                              (let ((_%$%e263223263275%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%lp-hd263217263270%_))))
                                (let ((_%$%hd263224263278%_
                                       (##car _%$%e263223263275%_))
                                      (_%$%tl263225263280%_
                                       (##cdr _%$%e263223263275%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl263225263280%_))
                                      (let ((_%$%e263226263283%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl263225263280%_))))
                                        (let ((_%$%hd263227263286%_
                                               (##car _%$%e263226263283%_))
                                              (_%$%tl263228263288%_
                                               (##cdr _%$%e263226263283%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl263228263288%_))
                                              (let ((__tmp266562
                                                     (cons _%$%hd263227263286%_
                                                           _%$%expr263219263264%_))
                                                    (__tmp266561
                                                     (cons _%$%hd263224263278%_
                                                           _%$%hd263220263265%_)))
                                                (declare (not safe))
                                                (_%$%loop263215263259%_
                                                 _%$%lp-tl263218263272%_
                                                 __tmp266562
                                                 __tmp266561))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263200263233%_
                                                 _%$%g263201263236%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g263200263233%_
                                         _%$%g263201263236%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g263200263233%_ _%$%g263201263236%_)))))
                      (let ((_%$%expr263221263291%_
                             (reverse _%$%expr263219263264%_))
                            (_%$%hd263222263292%_
                             (reverse _%$%hd263220263265%_)))
                        (let ((__tmp266565
                               (lambda ()
                                 (let* ((_%$%g263317263333%_
                                         (lambda (_%$%g263318263330%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g263318263330%_))))
                                        (_%$%g263316263413%_
                                         (lambda (_%$%g263318263336%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair/null?
                                                  _%$%g263318263336%_))
                                               (let ((_g266566_
                                                      (let ()
                                                        (##fast-call
                                                         gx#syntax-split-splice
                                                         _%$%g263318263336%_
                                                         '0))))
                                                 (begin
                                                   #!void
                                                   (let ((_%$%target263320263338%_
                                                          (##values-ref
                                                           _g266566_
                                                           0))
                                                         (_%$%tl263322263340%_
                                                          (##values-ref
                                                           _g266566_
                                                           1)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl263322263340%_))
                                                         (letrec ((_%$%loop263323263343%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (lambda (_%$%hd263321263346%_
                                    _%$%expr263327263348%_)
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd263321263346%_))
                                 (let ((_%$%e263324263350%_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-e
                                           _%$%hd263321263346%_))))
                                   (let ((_%$%lp-hd263325263353%_
                                          (##car _%$%e263324263350%_))
                                         (_%$%lp-tl263326263355%_
                                          (##cdr _%$%e263324263350%_)))
                                     (let ((__tmp266567
                                            (cons _%$%lp-hd263325263353%_
                                                  _%$%expr263327263348%_)))
                                       (declare (not safe))
                                       (_%$%loop263323263343%_
                                        _%$%lp-tl263326263355%_
                                        __tmp266567))))
                                 (let* ((_%$%expr263328263358%_
                                         (reverse _%$%expr263327263348%_))
                                        (_%$%g263374263381%_
                                         (lambda (_%$%g263375263378%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g263375263378%_))))
                                        (_%$%g263373263406%_
                                         (lambda (_%$%g263375263384%_)
                                           (gxc#xform-wrap-source
                                            (cons _%$%hd263207263241%_
                                                  (cons (begin
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (gx#syntax-check-splice-targets
                                                             _%$%expr263328263358%_
                                                             _%$%hd263222263292%_))
                                                          (let ((__tmp266568
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (lambda (_%$%g263395263399%_
                                  _%$%g263396263401%_
                                  _%$%g263397263403%_)
                           (cons (cons _%$%g263396263401%_
                                       (cons _%$%g263395263399%_ '()))
                                 _%$%g263397263403%_))))
                    (##fast-call
                     foldr__1
                     __tmp266568
                     '()
                     _%$%expr263328263358%_
                     _%$%hd263222263292%_)))
                _%$%g263375263384%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                            _%stx263198%_)))
                                        (__tmp266569
                                         (map (lambda (_%$%g263408263410%_)
                                                (gxc#compile-e__1
                                                 _%self263197%_
                                                 _%$%g263408263410%_))
                                              _%$%tl263211263251%_)))
                                   (declare (not safe))
                                   (_%$%g263373263406%_ __tmp266569))))))
                   (let ()
                     (declare (not safe))
                     (_%$%loop263323263343%_ _%$%target263320263338%_ '())))
                 (let ()
                   (declare (not safe))
                   (_%$%g263317263333%_ _%$%g263318263336%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g263317263333%_
                                                  _%$%g263318263336%_)))))
                                        (__tmp266570
                                         (map (lambda (_%$%g263415263417%_)
                                                (gxc#compile-e__1
                                                 _%self263197%_
                                                 _%$%g263415263417%_))
                                              (let ((__tmp266571
                                                     (lambda (_%$%g263419263422%_
                                                              _%$%g263420263424%_)
                                                       (cons _%$%g263419263422%_
                                                             _%$%g263420263424%_))))
                                                (##fast-call
                                                 foldr__0
                                                 __tmp266571
                                                 '()
                                                 _%$%expr263221263291%_)))))
                                   (declare (not safe))
                                   (_%$%g263316263413%_ __tmp266570))))
                              (__tmp266563
                               (gxc#xform-let-locals
                                (let ((__tmp266564
                                       (lambda (_%$%g263426263429%_
                                                _%$%g263427263431%_)
                                         (cons _%$%g263426263429%_
                                               _%$%g263427263431%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp266564
                                   '()
                                   _%$%hd263222263292%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp266565
                           gxc#current-compile-local-env
                           __tmp266563)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%loop263215263259%_
                                                   _%$%target263212263254%_
                                                   '()
                                                   '())))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g263200263233%_
                                                 _%$%g263201263236%_))))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g263200263233%_
                                       _%$%g263201263236%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g263200263233%_ _%$%g263201263236%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263200263233%_ _%$%g263201263236%_))))))
        (declare (not safe))
        (_%$%g263199263434%_ _%stx263198%_))))
  (define gxc#xform-let-locals
    (lambda (_%bindings263064%_)
      (letrec ((_%flatten263066%_
                (lambda (_%maybe-lst263124%_)
                  (if (let () (##fast-call gx#identifier? _%maybe-lst263124%_))
                      (cons _%maybe-lst263124%_ '())
                      (let _%loop263126%_ ((_%rest263128%_ _%maybe-lst263124%_)
                                           (_%result263129%_ '()))
                        (let* ((_%__stx266342266343%_ _%rest263128%_)
                               (_%$%g263133263145%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx266342266343%_)))))
                          (let ((_%__kont266344266345%_
                                 (lambda (_%$%g263135263183%_
                                          _%$%g263136263184%_)
                                   (let ((__tmp266572
                                          (let ((__tmp266573
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%flatten263066%_
                                                    _%$%g263136263184%_))))
                                            (##fast-call
                                             foldl__0
                                             cons
                                             _%result263129%_
                                             __tmp266573))))
                                     (declare (not safe))
                                     (_%loop263126%_
                                      _%$%g263135263183%_
                                      __tmp266572))))
                                (_%__kont266346266347%_
                                 (lambda (_%$%g263140263157%_)
                                   (cons _%$%g263140263157%_
                                         _%result263129%_)))
                                (_%__kont266348266349%_
                                 (lambda () _%result263129%_)))
                            (let ((_%$%g263131263170%_
                                   (lambda ()
                                     (let ((_%$%g263140263157%_
                                            _%__stx266342266343%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%g263140263157%_))
                                           (_%__kont266346266347%_
                                            _%$%g263140263157%_)
                                           (_%__kont266348266349%_))))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx266342266343%_))
                                  (let ((_%$%e263137263175%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx266342266343%_))))
                                    (let ((_%$%tl263139263180%_
                                           (##cdr _%$%e263137263175%_))
                                          (_%$%hd263138263178%_
                                           (##car _%$%e263137263175%_)))
                                      (_%__kont266344266345%_
                                       _%$%tl263139263180%_
                                       _%$%hd263138263178%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g263131263170%_)))))))))))
        (let _%loop263068%_ ((_%rest263070%_
                              (let ()
                                (declare (not safe))
                                (_%flatten263066%_ _%bindings263064%_)))
                             (_%locals263071%_
                              (let ()
                                (declare (not safe))
                                (gxc#current-compile-local-env))))
          (let* ((_%$%rest263072263083%_ _%rest263070%_)
                 (_%$%E263076263087%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (error '"No clause matching"
                             _%$%rest263072263083%_
                             '([(? identifier? id) . rest])
                             '((? identifier? id))
                             '(_)))
                    '#!void)))
            (let ((_%$%K263079263112%_
                   (lambda (_%rest263109%_ _%id263110%_)
                     (let ((__tmp266574
                            (cons (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%id263110%_))
                                  _%locals263071%_)))
                       (declare (not safe))
                       (_%loop263068%_ _%rest263109%_ __tmp266574))))
                  (_%$%K263078263101%_
                   (lambda (_%id263099%_)
                     (cons (let ()
                             (##fast-call gxc#identifier-symbol _%id263099%_))
                           _%locals263071%_)))
                  (_%$%K263077263092%_ (lambda () _%locals263071%_)))
              (let ((_%$%try-match263074263106%_
                     (lambda ()
                       (if (let ()
                             (##fast-call
                              gx#identifier?
                              _%$%rest263072263083%_))
                           (let ((_%id263104%_ _%$%rest263072263083%_))
                             (declare (not safe))
                             (_%$%K263078263101%_ _%id263104%_))
                           (let ()
                             (declare (not safe))
                             (_%$%K263077263092%_))))))
                (if (pair? _%$%rest263072263083%_)
                    (let ((_%$%tl263081263117%_ (##cdr _%$%rest263072263083%_))
                          (_%$%hd263080263115%_
                           (##car _%$%rest263072263083%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd263080263115%_))
                          (let ((_%id263120%_ _%$%hd263080263115%_)
                                (_%rest263122%_ _%$%tl263081263117%_))
                            (let ()
                              (declare (not safe))
                              (_%$%K263079263112%_
                               _%rest263122%_
                               _%id263120%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%try-match263074263106%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%try-match263074263106%_))))))))))
  (define gxc#xform-operands
    (lambda (_%self263016%_ _%stx263017%_)
      (let* ((_%$%g263019263030%_
              (lambda (_%$%g263020263027%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g263020263027%_))))
             (_%$%g263018263061%_
              (lambda (_%$%g263020263033%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g263020263033%_))
                    (let ((_%$%e263023263035%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g263020263033%_))))
                      (let ((_%$%hd263024263038%_ (##car _%$%e263023263035%_))
                            (_%$%tl263025263040%_ (##cdr _%$%e263023263035%_)))
                        (let ((_%rands263059%_
                               (map (lambda (_%$%g263054263056%_)
                                      (gxc#compile-e__1
                                       _%self263016%_
                                       _%$%g263054263056%_))
                                    _%$%tl263025263040%_)))
                          (gxc#xform-wrap-source
                           (cons _%$%hd263024263038%_ _%rands263059%_)
                           _%stx263017%_))))
                    (let ()
                      (declare (not safe))
                      (_%$%g263019263030%_ _%$%g263020263033%_))))))
        (declare (not safe))
        (_%$%g263018263061%_ _%stx263017%_))))
  (define gxc#xform-call% gxc#xform-operands)
  (define gxc#xform-setq%
    (lambda (_%self262946%_ _%stx262947%_)
      (let* ((_%$%g262949262966%_
              (lambda (_%$%g262950262963%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g262950262963%_))))
             (_%$%g262948263013%_
              (lambda (_%$%g262950262969%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g262950262969%_))
                    (let ((_%$%e262953262971%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g262950262969%_))))
                      (let ((_%$%hd262954262974%_ (##car _%$%e262953262971%_))
                            (_%$%tl262955262976%_ (##cdr _%$%e262953262971%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl262955262976%_))
                            (let ((_%$%e262956262979%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl262955262976%_))))
                              (let ((_%$%hd262957262982%_
                                     (##car _%$%e262956262979%_))
                                    (_%$%tl262958262984%_
                                     (##cdr _%$%e262956262979%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl262958262984%_))
                                    (let ((_%$%e262959262987%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl262958262984%_))))
                                      (let ((_%$%hd262960262990%_
                                             (##car _%$%e262959262987%_))
                                            (_%$%tl262961262992%_
                                             (##cdr _%$%e262959262987%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl262961262992%_))
                                            (let ((_%expr263011%_
                                                   (gxc#compile-e__1
                                                    _%self262946%_
                                                    _%$%hd262960262990%_)))
                                              (gxc#xform-wrap-source
                                               (cons '%#set!
                                                     (cons _%$%hd262957262982%_
                                                           (cons _%expr263011%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               _%stx262947%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g262949262966%_
                                               _%$%g262950262969%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g262949262966%_
                                       _%$%g262950262969%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g262949262966%_ _%$%g262950262969%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g262949262966%_ _%$%g262950262969%_))))))
        (declare (not safe))
        (_%$%g262948263013%_ _%stx262947%_)))))
