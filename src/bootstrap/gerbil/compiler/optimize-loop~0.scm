(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::loop-uses::t
    (let ((__tmp360215 (list gxc#::find-expression::t)))
      (##fast-call
       make-class-type
       'gxc#::loop-uses::t
       '::loop-uses
       __tmp360215
       '(id record tests)
       '()
       '#f)))
  (define gxc#::loop-uses?
    (let () (##fast-call __make-class-predicate gxc#::loop-uses::t)))
  (define gxc#::loop-uses-id
    (let () (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'id)))
  (define gxc#::loop-uses-record
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'record)))
  (define gxc#::loop-uses-tests
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::loop-uses::t 'tests)))
  (define gxc#::loop-uses-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'id)))
  (define gxc#::loop-uses-unchecked-record-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'record)))
  (define gxc#::loop-uses-tests-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::loop-uses::t 'tests)))
  (define gxc#&::loop-uses-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'id)))
  (define gxc#&::loop-uses-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'record)))
  (define gxc#&::loop-uses-tests
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-uses::t
       'tests)))
  (define gxc#&::loop-uses-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'id)))
  (define gxc#&::loop-uses-unchecked-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'record)))
  (define gxc#&::loop-uses-tests-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-uses::t
       'tests)))
  (define gxc#__make-::loop-uses__%
    (lambda (_%@@keywords358973%_
             _%$%id358968358974%_
             _%$%record358969358976%_
             _%$%tests358970358978%_)
      (let* ((_%id358981%_
              (if (eq? _%$%id358968358974%_ absent-value)
                  '#f
                  _%$%id358968358974%_))
             (_%record358983%_
              (if (eq? _%$%record358969358976%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record358969358976%_))
             (_%tests358985%_
              (if (eq? _%$%tests358970358978%_ absent-value)
                  '()
                  _%$%tests358970358978%_))
             (_%record358997%_ _%record358983%_))
        (##structure
         gxc#::loop-uses::t
         _%id358981%_
         _%record358997%_
         _%tests358985%_))))
  (define gxc#__make-::loop-uses__@
    (letrec ((_g360219_
              (lambda (_g360220_
                       #!optional
                       (_g360222_ '#!missing-argument)
                       #!rest
                       _g360221_)
                (if (##vector? _g360220_)
                    (let _g360223_ ((_g360225_ _g360222_) (_g360226_ #f))
                      (cond ((##not (##pair? _g360225_))
                             (##apply gxc#__make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g360222_))
                            ((##keyword? (##car _g360225_))
                             (let _g360224_ ((_g360225_ _g360225_)
                                             (_g360216_ absent-value)
                                             (_g360217_ absent-value)
                                             (_g360218_ absent-value))
                               (if (##pair? _g360225_)
                                   (let ((_g360227_ (##car _g360225_))
                                         (_g360228_ (##cdr _g360225_)))
                                     (cond ((##not (##pair? _g360228_))
                                            (##apply keyword-dispatch
                                                     _g360220_
                                                     _g360219_
                                                     _g360222_))
                                           ((and (##eq? _g360227_ 'id:)
                                                 (##eq? _g360216_
                                                        absent-value))
                                            (_g360224_
                                             (##cdr _g360228_)
                                             (##car _g360228_)
                                             _g360217_
                                             _g360218_))
                                           ((and (##eq? _g360227_ 'record:)
                                                 (##eq? _g360217_
                                                        absent-value))
                                            (_g360224_
                                             (##cdr _g360228_)
                                             _g360216_
                                             (##car _g360228_)
                                             _g360218_))
                                           ((and (##eq? _g360227_ 'tests:)
                                                 (##eq? _g360218_
                                                        absent-value))
                                            (_g360224_
                                             (##cdr _g360228_)
                                             _g360216_
                                             _g360217_
                                             (##car _g360228_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360220_
                                                     _g360219_
                                                     _g360222_))))
                                   (if _g360226_
                                       (begin
                                         (##set-cdr! _g360226_ '())
                                         (##apply gxc#__make-::loop-uses__%
                                                  #f
                                                  _g360216_
                                                  _g360217_
                                                  _g360218_
                                                  _g360222_))
                                       (gxc#__make-::loop-uses__%
                                        #f
                                        _g360216_
                                        _g360217_
                                        _g360218_)))))
                            ((or (##eq? (##car _g360225_) '#!key)
                                 (##eq? (##car _g360225_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360220_
                                      _g360219_
                                      _g360222_))
                            (else (_g360223_ (##cdr _g360225_) _g360225_))))
                    (##apply gxc#__make-::loop-uses__%
                             _g360220_
                             (symbolic-table-ref _g360220_ 'id: absent-value)
                             (symbolic-table-ref
                              _g360220_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g360220_
                              'tests:
                              absent-value)
                             (if (##eq? _g360222_ '#!missing-argument)
                                 _g360221_
                                 (##cons _g360222_ _g360221_)))))))
      _g360219_))
  (define gxc#__make-::loop-uses
    (lambda _%$%args358971359019%_
      (gxc#__make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args358971359019%_)))
  (define gxc#make-::loop-uses__%
    (lambda (_%@@keywords358913%_
             _%$%id358908358914%_
             _%$%record358909358916%_
             _%$%tests358910358918%_)
      (let* ((_%id358921%_
              (if (eq? _%$%id358908358914%_ absent-value)
                  '#f
                  _%$%id358908358914%_))
             (_%record358924%_
              (if (eq? _%$%record358909358916%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record358909358916%_))
             (_%tests358926%_
              (if (eq? _%$%tests358910358918%_ absent-value)
                  '()
                  _%$%tests358910358918%_))
             (_%record358942%_
              (let ((_%val358939%_ _%record358924%_))
                (if (procedure? _%val358939%_)
                    _%val358939%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val358939%_))
                      '#!void)))))
        (gxc#__make-::loop-uses__%
         '#f
         _%id358921%_
         _%record358942%_
         _%tests358926%_))))
  (define gxc#make-::loop-uses__@
    (letrec ((_g360232_
              (lambda (_g360233_
                       #!optional
                       (_g360235_ '#!missing-argument)
                       #!rest
                       _g360234_)
                (if (##vector? _g360233_)
                    (let _g360236_ ((_g360238_ _g360235_) (_g360239_ #f))
                      (cond ((##not (##pair? _g360238_))
                             (##apply gxc#make-::loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g360235_))
                            ((##keyword? (##car _g360238_))
                             (let _g360237_ ((_g360238_ _g360238_)
                                             (_g360229_ absent-value)
                                             (_g360230_ absent-value)
                                             (_g360231_ absent-value))
                               (if (##pair? _g360238_)
                                   (let ((_g360240_ (##car _g360238_))
                                         (_g360241_ (##cdr _g360238_)))
                                     (cond ((##not (##pair? _g360241_))
                                            (##apply keyword-dispatch
                                                     _g360233_
                                                     _g360232_
                                                     _g360235_))
                                           ((and (##eq? _g360240_ 'id:)
                                                 (##eq? _g360229_
                                                        absent-value))
                                            (_g360237_
                                             (##cdr _g360241_)
                                             (##car _g360241_)
                                             _g360230_
                                             _g360231_))
                                           ((and (##eq? _g360240_ 'record:)
                                                 (##eq? _g360230_
                                                        absent-value))
                                            (_g360237_
                                             (##cdr _g360241_)
                                             _g360229_
                                             (##car _g360241_)
                                             _g360231_))
                                           ((and (##eq? _g360240_ 'tests:)
                                                 (##eq? _g360231_
                                                        absent-value))
                                            (_g360237_
                                             (##cdr _g360241_)
                                             _g360229_
                                             _g360230_
                                             (##car _g360241_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360233_
                                                     _g360232_
                                                     _g360235_))))
                                   (if _g360239_
                                       (begin
                                         (##set-cdr! _g360239_ '())
                                         (##apply gxc#make-::loop-uses__%
                                                  #f
                                                  _g360229_
                                                  _g360230_
                                                  _g360231_
                                                  _g360235_))
                                       (gxc#make-::loop-uses__%
                                        #f
                                        _g360229_
                                        _g360230_
                                        _g360231_)))))
                            ((or (##eq? (##car _g360238_) '#!key)
                                 (##eq? (##car _g360238_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360233_
                                      _g360232_
                                      _g360235_))
                            (else (_g360236_ (##cdr _g360238_) _g360238_))))
                    (##apply gxc#make-::loop-uses__%
                             _g360233_
                             (symbolic-table-ref _g360233_ 'id: absent-value)
                             (symbolic-table-ref
                              _g360233_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g360233_
                              'tests:
                              absent-value)
                             (if (##eq? _g360235_ '#!missing-argument)
                                 _g360234_
                                 (##cons _g360235_ _g360234_)))))))
      _g360232_))
  (define gxc#make-::loop-uses
    (lambda _%$%args358911358964%_
      (gxc#make-::loop-uses__@
       '#(#f id: tests: #f #f #f #f #f record:)
       _%$%args358911358964%_)))
  (define gxc#__::loop-uses-record-set!
    (lambda (_%$obj358882%_ _%record358883%_)
      (let* ((_%$obj358892%_ _%$obj358882%_)
             (_%record358897%_ _%record358883%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj358892%_
         'record
         _%record358897%_))))
  (define gxc#::loop-uses-record-set!
    (lambda (_%$obj358849%_ _%record358851%_)
      (let* ((_%$obj358864%_
              (let ((_%val358861%_ _%$obj358849%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::loop-uses::t
                       _%val358861%_))
                    _%val358861%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::loop-uses? val)
                         'value:
                         _%val358861%_))
                      '#!void))))
             (_%record358872%_
              (let ((_%val358869%_ _%record358851%_))
                (if (procedure? _%val358869%_)
                    _%val358869%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val358869%_))
                      '#!void)))))
        (gxc#__::loop-uses-record-set! _%$obj358864%_ _%record358872%_))))
  (define gxc#::loop-uses-bind-methods!
    (let ((__tmp360242
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#ref
                gxc#loop-use-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#call
                gxc#loop-use-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-uses::t
                '%#if
                gxc#loop-use-if%))
             (let () (##fast-call __seal-class! gxc#::loop-uses::t)))))
      (##fast-call make-atomic-promise __tmp360242)))
  (define gxc#__find-loop-uses__%
    (lambda (_%@@keywords358778%_
             _%$%id358774358779%_
             _%$%record358775358780%_
             _%stx358781%_)
      (let* ((_%id358783%_
              (if (eq? _%$%id358774358779%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id358774358779%_))
             (_%record358785%_
              (if (eq? _%$%record358775358780%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record358775358780%_))
             (_%record358796%_ _%record358785%_))
        (force gxc#::loop-uses-bind-methods!)
        (let* ((_%self358830%_
                (let* ((_%id358808%_ _%id358783%_)
                       (_%record358811%_ _%record358796%_)
                       (_%tests358814%_ '())
                       (_%record358821%_
                        (let ((_%val358818%_ _%record358811%_))
                          _%val358818%_)))
                  (gxc#__make-::loop-uses__%
                   '#f
                   _%id358808%_
                   _%record358821%_
                   _%tests358814%_)))
               (__tmp360243
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self358830%_
                     _%stx358781%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp360243
           gxc#current-compile-method
           _%self358830%_)))))
  (define gxc#__find-loop-uses__@
    (letrec ((_g360246_
              (lambda (_g360247_
                       #!optional
                       (_g360249_ '#!missing-argument)
                       #!rest
                       _g360248_)
                (if (##vector? _g360247_)
                    (let _g360250_ ((_g360252_ _g360249_) (_g360253_ #f))
                      (cond ((##not (##pair? _g360252_))
                             (##apply gxc#__find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g360249_))
                            ((##keyword? (##car _g360252_))
                             (let _g360251_ ((_g360252_ _g360252_)
                                             (_g360244_ absent-value)
                                             (_g360245_ absent-value))
                               (if (##pair? _g360252_)
                                   (let ((_g360254_ (##car _g360252_))
                                         (_g360255_ (##cdr _g360252_)))
                                     (cond ((##not (##pair? _g360255_))
                                            (##apply keyword-dispatch
                                                     _g360247_
                                                     _g360246_
                                                     _g360249_))
                                           ((and (##eq? _g360254_ 'id:)
                                                 (##eq? _g360244_
                                                        absent-value))
                                            (_g360251_
                                             (##cdr _g360255_)
                                             (##car _g360255_)
                                             _g360245_))
                                           ((and (##eq? _g360254_ 'record:)
                                                 (##eq? _g360245_
                                                        absent-value))
                                            (_g360251_
                                             (##cdr _g360255_)
                                             _g360244_
                                             (##car _g360255_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360247_
                                                     _g360246_
                                                     _g360249_))))
                                   (if _g360253_
                                       (begin
                                         (##set-cdr! _g360253_ '())
                                         (##apply gxc#__find-loop-uses__%
                                                  #f
                                                  _g360244_
                                                  _g360245_
                                                  _g360249_))
                                       (gxc#__find-loop-uses__%
                                        #f
                                        _g360244_
                                        _g360245_)))))
                            ((or (##eq? (##car _g360252_) '#!key)
                                 (##eq? (##car _g360252_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360247_
                                      _g360246_
                                      _g360249_))
                            (else (_g360250_ (##cdr _g360252_) _g360252_))))
                    (##apply gxc#__find-loop-uses__%
                             _g360247_
                             (symbolic-table-ref _g360247_ 'id: absent-value)
                             (symbolic-table-ref
                              _g360247_
                              'record:
                              absent-value)
                             (if (##eq? _g360249_ '#!missing-argument)
                                 _g360248_
                                 (##cons _g360249_ _g360248_)))))))
      _g360246_))
  (define gxc#__find-loop-uses
    (lambda _%$%args358776358845%_
      (gxc#__find-loop-uses__@ '#(#f id: record:) _%$%args358776358845%_)))
  (define gxc#find-loop-uses__%
    (lambda (_%@@keywords358726%_
             _%$%id358722358727%_
             _%$%record358723358728%_
             _%stx358729%_)
      (let* ((_%id358732%_
              (if (eq? _%$%id358722358727%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id358722358727%_))
             (_%record358734%_
              (if (eq? _%$%record358723358728%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record358723358728%_))
             (_%record358748%_
              (let ((_%val358745%_ _%record358734%_))
                (if (procedure? _%val358745%_)
                    _%val358745%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-loop.ss\"@13.51-13.57"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val358745%_))
                      '#!void)))))
        (gxc#__find-loop-uses__%
         '#f
         _%id358732%_
         _%record358748%_
         _%stx358729%_))))
  (define gxc#find-loop-uses__@
    (letrec ((_g360258_
              (lambda (_g360259_
                       #!optional
                       (_g360261_ '#!missing-argument)
                       #!rest
                       _g360260_)
                (if (##vector? _g360259_)
                    (let _g360262_ ((_g360264_ _g360261_) (_g360265_ #f))
                      (cond ((##not (##pair? _g360264_))
                             (##apply gxc#find-loop-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g360261_))
                            ((##keyword? (##car _g360264_))
                             (let _g360263_ ((_g360264_ _g360264_)
                                             (_g360256_ absent-value)
                                             (_g360257_ absent-value))
                               (if (##pair? _g360264_)
                                   (let ((_g360266_ (##car _g360264_))
                                         (_g360267_ (##cdr _g360264_)))
                                     (cond ((##not (##pair? _g360267_))
                                            (##apply keyword-dispatch
                                                     _g360259_
                                                     _g360258_
                                                     _g360261_))
                                           ((and (##eq? _g360266_ 'id:)
                                                 (##eq? _g360256_
                                                        absent-value))
                                            (_g360263_
                                             (##cdr _g360267_)
                                             (##car _g360267_)
                                             _g360257_))
                                           ((and (##eq? _g360266_ 'record:)
                                                 (##eq? _g360257_
                                                        absent-value))
                                            (_g360263_
                                             (##cdr _g360267_)
                                             _g360256_
                                             (##car _g360267_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360259_
                                                     _g360258_
                                                     _g360261_))))
                                   (if _g360265_
                                       (begin
                                         (##set-cdr! _g360265_ '())
                                         (##apply gxc#find-loop-uses__%
                                                  #f
                                                  _g360256_
                                                  _g360257_
                                                  _g360261_))
                                       (gxc#find-loop-uses__%
                                        #f
                                        _g360256_
                                        _g360257_)))))
                            ((or (##eq? (##car _g360264_) '#!key)
                                 (##eq? (##car _g360264_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360259_
                                      _g360258_
                                      _g360261_))
                            (else (_g360262_ (##cdr _g360264_) _g360264_))))
                    (##apply gxc#find-loop-uses__%
                             _g360259_
                             (symbolic-table-ref _g360259_ 'id: absent-value)
                             (symbolic-table-ref
                              _g360259_
                              'record:
                              absent-value)
                             (if (##eq? _g360261_ '#!missing-argument)
                                 _g360260_
                                 (##cons _g360261_ _g360260_)))))))
      _g360258_))
  (define gxc#find-loop-uses
    (lambda _%$%args358724358770%_
      (gxc#find-loop-uses__@ '#(#f id: record:) _%$%args358724358770%_)))
  (define gxc#__loop-use-ref%
    (lambda (_%self358650%_ _%stx358651%_)
      (let* ((_%self358660%_ _%self358650%_)
             (_%$%g358672358685%_
              (lambda (_%$%g358673358682%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g358673358682%_))))
             (_%$%g358671358718%_
              (lambda (_%$%g358673358688%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g358673358688%_))
                    (let ((_%$%e358675358690%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g358673358688%_))))
                      (let ((_%$%hd358676358693%_ (##car _%$%e358675358690%_))
                            (_%$%tl358677358695%_ (##cdr _%$%e358675358690%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl358677358695%_))
                            (let ((_%$%e358678358698%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl358677358695%_))))
                              (let ((_%$%hd358679358701%_
                                     (##car _%$%e358678358698%_))
                                    (_%$%tl358680358703%_
                                     (##cdr _%$%e358678358698%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl358680358703%_))
                                    (let ((__tmp360268
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self358660%_
                                              'id))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       __tmp360268
                                       _%$%hd358679358701%_))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g358672358685%_
                                       _%$%g358673358688%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g358672358685%_ _%$%g358673358688%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g358672358685%_ _%$%g358673358688%_))))))
        (declare (not safe))
        (_%$%g358671358718%_ _%stx358651%_))))
  (define gxc#loop-use-ref%
    (lambda (_%self358628%_ _%stx358629%_)
      (let ((_%self358638%_ _%self358628%_))
        (gxc#__loop-use-ref% _%self358638%_ _%stx358629%_))))
  (define gxc#__loop-use-call%
    (lambda (_%self358515%_ _%stx358516%_)
      (let* ((_%self358525%_ _%self358515%_)
             (_%__stx359041359042%_ _%stx358516%_)
             (_%$%g358538358558%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx359041359042%_)))))
        (let ((_%__kont359043359044%_
               (lambda (_%$%g358540358602%_ _%$%g358541358603%_)
                 (let ((__tmp360270
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self358525%_
                           'record)))
                       (__tmp360269
                        (let ()
                          (##fast-call
                           unchecked-slot-ref
                           _%self358525%_
                           'tests))))
                   (declare (not safe))
                   (__tmp360270 _%$%g358540358602%_ __tmp360269))
                 (let ((__tmp360271
                        (lambda (_%$%g358620358622%_)
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self358525%_
                             _%$%g358620358622%_)))))
                   (##fast-call ormap__0 __tmp360271 _%$%g358540358602%_))))
              (_%__kont359045359046%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#find-body%
                    _%self358525%_
                    _%stx358516%_)))))
          (let ((_%__match359076359077%_
                 (lambda (_%$%e358542358570%_
                          _%$%hd358543358573%_
                          _%$%tl358544358575%_
                          _%$%e358545358578%_
                          _%$%hd358546358581%_
                          _%$%tl358547358583%_
                          _%$%e358548358586%_
                          _%$%hd358549358589%_
                          _%$%tl358550358591%_
                          _%$%e358551358594%_
                          _%$%hd358552358597%_
                          _%$%tl358553358599%_)
                   (let ((_%$%g358540358602%_ _%$%tl358547358583%_)
                         (_%$%g358541358603%_ _%$%hd358552358597%_))
                     (if (let ((__tmp360272
                                (let ()
                                  (##fast-call
                                   unchecked-slot-ref
                                   _%self358525%_
                                   'id))))
                           (##fast-call
                            gxc#compile-free-identifier=?
                            __tmp360272
                            _%$%g358541358603%_))
                         (_%__kont359043359044%_
                          _%$%g358540358602%_
                          _%$%g358541358603%_)
                         (_%__kont359045359046%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx359041359042%_))
                (let ((_%$%e358542358570%_
                       (let () (##fast-call gx#stx-e _%__stx359041359042%_))))
                  (let ((_%$%tl358544358575%_ (##cdr _%$%e358542358570%_))
                        (_%$%hd358543358573%_ (##car _%$%e358542358570%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl358544358575%_))
                        (let ((_%$%e358545358578%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl358544358575%_))))
                          (let ((_%$%tl358547358583%_
                                 (##cdr _%$%e358545358578%_))
                                (_%$%hd358546358581%_
                                 (##car _%$%e358545358578%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd358546358581%_))
                                (let ((_%$%e358548358586%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd358546358581%_))))
                                  (let ((_%$%tl358550358591%_
                                         (##cdr _%$%e358548358586%_))
                                        (_%$%hd358549358589%_
                                         (##car _%$%e358548358586%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd358549358589%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd358549358589%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl358550358591%_))
                                                (let ((_%$%e358551358594%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl358550358591%_))))
                                                  (let ((_%$%tl358553358599%_
                                                         (##cdr _%$%e358551358594%_))
                                                        (_%$%hd358552358597%_
                                                         (##car _%$%e358551358594%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl358553358599%_))
                                                        (_%__match359076359077%_
                                                         _%$%e358542358570%_
                                                         _%$%hd358543358573%_
                                                         _%$%tl358544358575%_
                                                         _%$%e358545358578%_
                                                         _%$%hd358546358581%_
                                                         _%$%tl358547358583%_
                                                         _%$%e358548358586%_
                                                         _%$%hd358549358589%_
                                                         _%$%tl358550358591%_
                                                         _%$%e358551358594%_
                                                         _%$%hd358552358597%_
                                                         _%$%tl358553358599%_)
                                                        (_%__kont359045359046%_))))
                                                (_%__kont359045359046%_))
                                            (_%__kont359045359046%_))
                                        (_%__kont359045359046%_))))
                                (_%__kont359045359046%_))))
                        (_%__kont359045359046%_))))
                (_%__kont359045359046%_)))))))
  (define gxc#loop-use-call%
    (lambda (_%self358493%_ _%stx358494%_)
      (let ((_%self358503%_ _%self358493%_))
        (gxc#__loop-use-call% _%self358503%_ _%stx358494%_))))
  (define gxc#__loop-use-if%
    (lambda (_%self358378%_ _%stx358379%_)
      (let* ((_%self358388%_ _%self358378%_)
             (_%$%g358400358421%_
              (lambda (_%$%g358401358418%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g358401358418%_))))
             (_%$%g358399358490%_
              (lambda (_%$%g358401358424%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g358401358424%_))
                    (let ((_%$%e358405358426%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g358401358424%_))))
                      (let ((_%$%hd358406358429%_ (##car _%$%e358405358426%_))
                            (_%$%tl358407358431%_ (##cdr _%$%e358405358426%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl358407358431%_))
                            (let ((_%$%e358408358434%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl358407358431%_))))
                              (let ((_%$%hd358409358437%_
                                     (##car _%$%e358408358434%_))
                                    (_%$%tl358410358439%_
                                     (##cdr _%$%e358408358434%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl358410358439%_))
                                    (let ((_%$%e358411358442%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl358410358439%_))))
                                      (let ((_%$%hd358412358445%_
                                             (##car _%$%e358411358442%_))
                                            (_%$%tl358413358447%_
                                             (##cdr _%$%e358411358442%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl358413358447%_))
                                            (let ((_%$%e358414358450%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl358413358447%_))))
                                              (let ((_%$%hd358415358453%_
                                                     (##car _%$%e358414358450%_))
                                                    (_%$%tl358416358455%_
                                                     (##cdr _%$%e358414358450%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl358416358455%_))
                                                    (let ((_%$e358478%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self358388%_
                                                              _%$%hd358409358437%_))))
                                                      (if _%$e358478%_
                                                          _%$e358478%_
                                                          (let ((_%then358481%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call __struct-copy _%self358388%_)))
                        (_%else358485%_
                         (let () (##fast-call __struct-copy _%self358388%_))))
                    (let ((__tmp360273
                           (cons (cons '#t _%$%hd358409358437%_)
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self358388%_
                                    'tests)))))
                      (##fast-call
                       unchecked-slot-set!
                       _%then358481%_
                       'tests
                       __tmp360273))
                    (let ((__tmp360274
                           (cons (cons '#f _%$%hd358409358437%_)
                                 (let ()
                                   (##fast-call
                                    unchecked-slot-ref
                                    _%self358388%_
                                    'tests)))))
                      (##fast-call
                       unchecked-slot-set!
                       _%else358485%_
                       'tests
                       __tmp360274))
                    (let ((_%$e358487%_
                           (let ()
                             (##fast-call
                              gxc#compile-e__1
                              _%then358481%_
                              _%$%hd358412358445%_))))
                      (if _%$e358487%_
                          _%$e358487%_
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%else358485%_
                             _%$%hd358415358453%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g358400358421%_
                                                       _%$%g358401358424%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g358400358421%_
                                               _%$%g358401358424%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g358400358421%_
                                       _%$%g358401358424%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g358400358421%_ _%$%g358401358424%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g358400358421%_ _%$%g358401358424%_))))))
        (declare (not safe))
        (_%$%g358399358490%_ _%stx358379%_))))
  (define gxc#loop-use-if%
    (lambda (_%self358356%_ _%stx358357%_)
      (let ((_%self358366%_ _%self358356%_))
        (gxc#__loop-use-if% _%self358366%_ _%stx358357%_))))
  (define gxc#::spine-uses::t
    (let ((__tmp360276 (list gxc#::loop-uses::t))
          (__tmp360275 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::spine-uses::t
       '::spine-uses
       __tmp360276
       '(locals links)
       __tmp360275
       '#f)))
  (define gxc#::spine-uses?
    (let () (##fast-call __make-class-predicate gxc#::spine-uses::t)))
  (define gxc#::spine-uses-locals
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'locals)))
  (define gxc#::spine-uses-links
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'links)))
  (define gxc#::spine-uses-id
    (let () (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'id)))
  (define gxc#::spine-uses-record
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'record)))
  (define gxc#::spine-uses-tests
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-uses::t 'tests)))
  (define gxc#::spine-uses-unchecked-locals-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'locals)))
  (define gxc#::spine-uses-unchecked-links-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'links)))
  (define gxc#::spine-uses-id-set!
    (let () (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'id)))
  (define gxc#::spine-uses-unchecked-record-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'record)))
  (define gxc#::spine-uses-tests-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-uses::t 'tests)))
  (define gxc#&::spine-uses-locals
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'locals)))
  (define gxc#&::spine-uses-links
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'links)))
  (define gxc#&::spine-uses-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'id)))
  (define gxc#&::spine-uses-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'record)))
  (define gxc#&::spine-uses-tests
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-uses::t
       'tests)))
  (define gxc#&::spine-uses-unchecked-locals-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'locals)))
  (define gxc#&::spine-uses-unchecked-links-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'links)))
  (define gxc#&::spine-uses-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'id)))
  (define gxc#&::spine-uses-unchecked-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'record)))
  (define gxc#&::spine-uses-tests-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-uses::t
       'tests)))
  (define gxc#__make-::spine-uses__%
    (lambda (_%@@keywords358291%_
             _%$%id358284358292%_
             _%$%record358285358294%_
             _%$%tests358286358296%_
             _%$%locals358287358298%_
             _%$%links358288358300%_)
      (let* ((_%id358303%_
              (if (eq? _%$%id358284358292%_ absent-value)
                  '#f
                  _%$%id358284358292%_))
             (_%record358305%_
              (if (eq? _%$%record358285358294%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record358285358294%_))
             (_%tests358307%_
              (if (eq? _%$%tests358286358296%_ absent-value)
                  '()
                  _%$%tests358286358296%_))
             (_%locals358309%_
              (if (eq? _%$%locals358287358298%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals358287358298%_))
             (_%links358311%_
              (if (eq? _%$%links358288358300%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links358288358300%_))
             (_%record358325%_ _%record358305%_)
             (_%locals358330%_ _%locals358309%_)
             (_%links358333%_ _%links358311%_))
        (##structure
         gxc#::spine-uses::t
         _%id358303%_
         _%record358325%_
         _%tests358307%_
         _%locals358330%_
         _%links358333%_))))
  (define gxc#__make-::spine-uses__@
    (letrec ((_g360282_
              (lambda (_g360283_
                       #!optional
                       (_g360285_ '#!missing-argument)
                       #!rest
                       _g360284_)
                (if (##vector? _g360283_)
                    (let _g360286_ ((_g360288_ _g360285_) (_g360289_ #f))
                      (cond ((##not (##pair? _g360288_))
                             (##apply gxc#__make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g360285_))
                            ((##keyword? (##car _g360288_))
                             (let _g360287_ ((_g360288_ _g360288_)
                                             (_g360277_ absent-value)
                                             (_g360278_ absent-value)
                                             (_g360279_ absent-value)
                                             (_g360280_ absent-value)
                                             (_g360281_ absent-value))
                               (if (##pair? _g360288_)
                                   (let ((_g360290_ (##car _g360288_))
                                         (_g360291_ (##cdr _g360288_)))
                                     (cond ((##not (##pair? _g360291_))
                                            (##apply keyword-dispatch
                                                     _g360283_
                                                     _g360282_
                                                     _g360285_))
                                           ((and (##eq? _g360290_ 'id:)
                                                 (##eq? _g360277_
                                                        absent-value))
                                            (_g360287_
                                             (##cdr _g360291_)
                                             (##car _g360291_)
                                             _g360278_
                                             _g360279_
                                             _g360280_
                                             _g360281_))
                                           ((and (##eq? _g360290_ 'record:)
                                                 (##eq? _g360278_
                                                        absent-value))
                                            (_g360287_
                                             (##cdr _g360291_)
                                             _g360277_
                                             (##car _g360291_)
                                             _g360279_
                                             _g360280_
                                             _g360281_))
                                           ((and (##eq? _g360290_ 'tests:)
                                                 (##eq? _g360279_
                                                        absent-value))
                                            (_g360287_
                                             (##cdr _g360291_)
                                             _g360277_
                                             _g360278_
                                             (##car _g360291_)
                                             _g360280_
                                             _g360281_))
                                           ((and (##eq? _g360290_ 'locals:)
                                                 (##eq? _g360280_
                                                        absent-value))
                                            (_g360287_
                                             (##cdr _g360291_)
                                             _g360277_
                                             _g360278_
                                             _g360279_
                                             (##car _g360291_)
                                             _g360281_))
                                           ((and (##eq? _g360290_ 'links:)
                                                 (##eq? _g360281_
                                                        absent-value))
                                            (_g360287_
                                             (##cdr _g360291_)
                                             _g360277_
                                             _g360278_
                                             _g360279_
                                             _g360280_
                                             (##car _g360291_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360283_
                                                     _g360282_
                                                     _g360285_))))
                                   (if _g360289_
                                       (begin
                                         (##set-cdr! _g360289_ '())
                                         (##apply gxc#__make-::spine-uses__%
                                                  #f
                                                  _g360277_
                                                  _g360278_
                                                  _g360279_
                                                  _g360280_
                                                  _g360281_
                                                  _g360285_))
                                       (gxc#__make-::spine-uses__%
                                        #f
                                        _g360277_
                                        _g360278_
                                        _g360279_
                                        _g360280_
                                        _g360281_)))))
                            ((or (##eq? (##car _g360288_) '#!key)
                                 (##eq? (##car _g360288_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360283_
                                      _g360282_
                                      _g360285_))
                            (else (_g360286_ (##cdr _g360288_) _g360288_))))
                    (##apply gxc#__make-::spine-uses__%
                             _g360283_
                             (symbolic-table-ref _g360283_ 'id: absent-value)
                             (symbolic-table-ref
                              _g360283_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g360283_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g360283_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g360283_
                              'links:
                              absent-value)
                             (if (##eq? _g360285_ '#!missing-argument)
                                 _g360284_
                                 (##cons _g360285_ _g360284_)))))))
      _g360282_))
  (define gxc#__make-::spine-uses
    (lambda _%$%args358289358353%_
      (gxc#__make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args358289358353%_)))
  (define gxc#make-::spine-uses__%
    (lambda (_%@@keywords358213%_
             _%$%id358206358214%_
             _%$%record358207358216%_
             _%$%tests358208358218%_
             _%$%locals358209358220%_
             _%$%links358210358222%_)
      (let* ((_%id358225%_
              (if (eq? _%$%id358206358214%_ absent-value)
                  '#f
                  _%$%id358206358214%_))
             (_%record358228%_
              (if (eq? _%$%record358207358216%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record358207358216%_))
             (_%tests358230%_
              (if (eq? _%$%tests358208358218%_ absent-value)
                  '()
                  _%$%tests358208358218%_))
             (_%locals358233%_
              (if (eq? _%$%locals358209358220%_ absent-value)
                  (let () (declare (not safe)) (make-hash-table-eq))
                  _%$%locals358209358220%_))
             (_%links358235%_
              (if (eq? _%$%links358210358222%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links358210358222%_))
             (_%record358252%_
              (let ((_%val358249%_ _%record358228%_))
                (if (procedure? _%val358249%_)
                    _%val358249%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val358249%_))
                      '#!void))))
             (_%locals358257%_
              (let ((_g360198_ _%locals358233%_))
                (if (##structure-direct-instance-of? _g360198_ 'HashTable::t)
                    _g360198_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g360198_)))))
             (_%links358260%_
              (let ((_g360199_ _%links358235%_))
                (if (##structure-direct-instance-of? _g360199_ 'HashTable::t)
                    _g360199_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g360199_))))))
        (gxc#__make-::spine-uses__%
         '#f
         _%id358225%_
         _%record358252%_
         _%tests358230%_
         _%locals358257%_
         _%links358260%_))))
  (define gxc#make-::spine-uses__@
    (letrec ((_g360297_
              (lambda (_g360298_
                       #!optional
                       (_g360300_ '#!missing-argument)
                       #!rest
                       _g360299_)
                (if (##vector? _g360298_)
                    (let _g360301_ ((_g360303_ _g360300_) (_g360304_ #f))
                      (cond ((##not (##pair? _g360303_))
                             (##apply gxc#make-::spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g360300_))
                            ((##keyword? (##car _g360303_))
                             (let _g360302_ ((_g360303_ _g360303_)
                                             (_g360292_ absent-value)
                                             (_g360293_ absent-value)
                                             (_g360294_ absent-value)
                                             (_g360295_ absent-value)
                                             (_g360296_ absent-value))
                               (if (##pair? _g360303_)
                                   (let ((_g360305_ (##car _g360303_))
                                         (_g360306_ (##cdr _g360303_)))
                                     (cond ((##not (##pair? _g360306_))
                                            (##apply keyword-dispatch
                                                     _g360298_
                                                     _g360297_
                                                     _g360300_))
                                           ((and (##eq? _g360305_ 'id:)
                                                 (##eq? _g360292_
                                                        absent-value))
                                            (_g360302_
                                             (##cdr _g360306_)
                                             (##car _g360306_)
                                             _g360293_
                                             _g360294_
                                             _g360295_
                                             _g360296_))
                                           ((and (##eq? _g360305_ 'record:)
                                                 (##eq? _g360293_
                                                        absent-value))
                                            (_g360302_
                                             (##cdr _g360306_)
                                             _g360292_
                                             (##car _g360306_)
                                             _g360294_
                                             _g360295_
                                             _g360296_))
                                           ((and (##eq? _g360305_ 'tests:)
                                                 (##eq? _g360294_
                                                        absent-value))
                                            (_g360302_
                                             (##cdr _g360306_)
                                             _g360292_
                                             _g360293_
                                             (##car _g360306_)
                                             _g360295_
                                             _g360296_))
                                           ((and (##eq? _g360305_ 'locals:)
                                                 (##eq? _g360295_
                                                        absent-value))
                                            (_g360302_
                                             (##cdr _g360306_)
                                             _g360292_
                                             _g360293_
                                             _g360294_
                                             (##car _g360306_)
                                             _g360296_))
                                           ((and (##eq? _g360305_ 'links:)
                                                 (##eq? _g360296_
                                                        absent-value))
                                            (_g360302_
                                             (##cdr _g360306_)
                                             _g360292_
                                             _g360293_
                                             _g360294_
                                             _g360295_
                                             (##car _g360306_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360298_
                                                     _g360297_
                                                     _g360300_))))
                                   (if _g360304_
                                       (begin
                                         (##set-cdr! _g360304_ '())
                                         (##apply gxc#make-::spine-uses__%
                                                  #f
                                                  _g360292_
                                                  _g360293_
                                                  _g360294_
                                                  _g360295_
                                                  _g360296_
                                                  _g360300_))
                                       (gxc#make-::spine-uses__%
                                        #f
                                        _g360292_
                                        _g360293_
                                        _g360294_
                                        _g360295_
                                        _g360296_)))))
                            ((or (##eq? (##car _g360303_) '#!key)
                                 (##eq? (##car _g360303_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360298_
                                      _g360297_
                                      _g360300_))
                            (else (_g360301_ (##cdr _g360303_) _g360303_))))
                    (##apply gxc#make-::spine-uses__%
                             _g360298_
                             (symbolic-table-ref _g360298_ 'id: absent-value)
                             (symbolic-table-ref
                              _g360298_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g360298_
                              'tests:
                              absent-value)
                             (symbolic-table-ref
                              _g360298_
                              'locals:
                              absent-value)
                             (symbolic-table-ref
                              _g360298_
                              'links:
                              absent-value)
                             (if (##eq? _g360300_ '#!missing-argument)
                                 _g360299_
                                 (##cons _g360300_ _g360299_)))))))
      _g360297_))
  (define gxc#make-::spine-uses
    (lambda _%$%args358211358280%_
      (gxc#make-::spine-uses__@
       '#(record: #f tests: locals: id: #f #f #f links: #f)
       _%$%args358211358280%_)))
  (define gxc#__::spine-uses-locals-set!
    (lambda (_%$obj358180%_ _%locals358181%_)
      (let* ((_%$obj358190%_ _%$obj358180%_)
             (_%locals358195%_ _%locals358181%_))
        (##unchecked-structure-set!
         _%$obj358190%_
         _%locals358195%_
         '4
         '#f
         '#f))))
  (define gxc#::spine-uses-locals-set!
    (lambda (_%$obj358151%_ _%locals358152%_)
      (let* ((_%$obj358165%_
              (let ((_%val358162%_ _%$obj358151%_))
                (if (##structure-direct-instance-of?
                     _%val358162%_
                     'gxc#::spine-uses::t)
                    _%val358162%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::spine-uses? val)
                         'value:
                         _%val358162%_))
                      '#!void))))
             (_%locals358170%_
              (let ((_g360200_ _%locals358152%_))
                (if (##structure-direct-instance-of? _g360200_ 'HashTable::t)
                    _g360200_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g360200_))))))
        (gxc#__::spine-uses-locals-set! _%$obj358165%_ _%locals358170%_))))
  (define gxc#__::spine-uses-links-set!
    (lambda (_%$obj358126%_ _%links358127%_)
      (let* ((_%$obj358136%_ _%$obj358126%_) (_%links358141%_ _%links358127%_))
        (##unchecked-structure-set!
         _%$obj358136%_
         _%links358141%_
         '5
         '#f
         '#f))))
  (define gxc#::spine-uses-links-set!
    (lambda (_%$obj358097%_ _%links358098%_)
      (let* ((_%$obj358111%_
              (let ((_%val358108%_ _%$obj358097%_))
                (if (##structure-direct-instance-of?
                     _%val358108%_
                     'gxc#::spine-uses::t)
                    _%val358108%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::spine-uses? val)
                         'value:
                         _%val358108%_))
                      '#!void))))
             (_%links358116%_
              (let ((_g360201_ _%links358098%_))
                (if (##structure-direct-instance-of? _g360201_ 'HashTable::t)
                    _g360201_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g360201_))))))
        (gxc#__::spine-uses-links-set! _%$obj358111%_ _%links358116%_))))
  (define gxc#__::spine-uses-record-set!
    (lambda (_%$obj358072%_ _%record358073%_)
      (let* ((_%$obj358082%_ _%$obj358072%_)
             (_%record358087%_ _%record358073%_))
        (##unchecked-structure-set!
         _%$obj358082%_
         _%record358087%_
         '2
         '#f
         '#f))))
  (define gxc#::spine-uses-record-set!
    (lambda (_%$obj358039%_ _%record358041%_)
      (let* ((_%$obj358054%_
              (let ((_%val358051%_ _%$obj358039%_))
                (if (##structure-direct-instance-of?
                     _%val358051%_
                     'gxc#::spine-uses::t)
                    _%val358051%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::spine-uses? val)
                         'value:
                         _%val358051%_))
                      '#!void))))
             (_%record358062%_
              (let ((_%val358059%_ _%record358041%_))
                (if (procedure? _%val358059%_)
                    _%val358059%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val358059%_))
                      '#!void)))))
        (gxc#__::spine-uses-record-set! _%$obj358054%_ _%record358062%_))))
  (define gxc#::spine-uses-bind-methods!
    (let ((__tmp360307
           (lambda ()
             (force gxc#::loop-uses-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#let-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#letrec-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#letrec*-values
                gxc#spine-use-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#ref
                gxc#spine-use-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-uses::t
                '%#call
                gxc#spine-use-call%))
             (let () (##fast-call __seal-class! gxc#::spine-uses::t)))))
      (##fast-call make-atomic-promise __tmp360307)))
  (define gxc#__find-spine-uses__%
    (lambda (_%@@keywords357947%_
             _%$%id357942357948%_
             _%$%record357943357949%_
             _%$%links357944357950%_
             _%stx357951%_)
      (let* ((_%id357953%_
              (if (eq? _%$%id357942357948%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id357942357948%_))
             (_%record357955%_
              (if (eq? _%$%record357943357949%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record357943357949%_))
             (_%links357957%_
              (if (eq? _%$%links357944357950%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links357944357950%_))
             (_%record357969%_ _%record357955%_)
             (_%links357974%_ _%links357957%_))
        (force gxc#::spine-uses-bind-methods!)
        (let* ((_%self358020%_
                (let* ((_%id357984%_ _%id357953%_)
                       (_%record357987%_ _%record357969%_)
                       (_%links357990%_ _%links357974%_)
                       (_%tests357993%_ '())
                       (_%locals357996%_
                        (let () (declare (not safe)) (make-hash-table-eq)))
                       (_%record358003%_
                        (let ((_%val358000%_ _%record357987%_)) _%val358000%_))
                       (_%locals358013%_ _%locals357996%_)
                       (_%links358016%_ _%links357990%_))
                  (gxc#__make-::spine-uses__%
                   '#f
                   _%id357984%_
                   _%record358003%_
                   _%tests357993%_
                   _%locals358013%_
                   _%links358016%_)))
               (__tmp360308
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self358020%_
                     _%stx357951%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp360308
           gxc#current-compile-method
           _%self358020%_)))))
  (define gxc#__find-spine-uses__@
    (letrec ((_g360312_
              (lambda (_g360313_
                       #!optional
                       (_g360315_ '#!missing-argument)
                       #!rest
                       _g360314_)
                (if (##vector? _g360313_)
                    (let _g360316_ ((_g360318_ _g360315_) (_g360319_ #f))
                      (cond ((##not (##pair? _g360318_))
                             (##apply gxc#__find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g360315_))
                            ((##keyword? (##car _g360318_))
                             (let _g360317_ ((_g360318_ _g360318_)
                                             (_g360309_ absent-value)
                                             (_g360310_ absent-value)
                                             (_g360311_ absent-value))
                               (if (##pair? _g360318_)
                                   (let ((_g360320_ (##car _g360318_))
                                         (_g360321_ (##cdr _g360318_)))
                                     (cond ((##not (##pair? _g360321_))
                                            (##apply keyword-dispatch
                                                     _g360313_
                                                     _g360312_
                                                     _g360315_))
                                           ((and (##eq? _g360320_ 'id:)
                                                 (##eq? _g360309_
                                                        absent-value))
                                            (_g360317_
                                             (##cdr _g360321_)
                                             (##car _g360321_)
                                             _g360310_
                                             _g360311_))
                                           ((and (##eq? _g360320_ 'record:)
                                                 (##eq? _g360310_
                                                        absent-value))
                                            (_g360317_
                                             (##cdr _g360321_)
                                             _g360309_
                                             (##car _g360321_)
                                             _g360311_))
                                           ((and (##eq? _g360320_ 'links:)
                                                 (##eq? _g360311_
                                                        absent-value))
                                            (_g360317_
                                             (##cdr _g360321_)
                                             _g360309_
                                             _g360310_
                                             (##car _g360321_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360313_
                                                     _g360312_
                                                     _g360315_))))
                                   (if _g360319_
                                       (begin
                                         (##set-cdr! _g360319_ '())
                                         (##apply gxc#__find-spine-uses__%
                                                  #f
                                                  _g360309_
                                                  _g360310_
                                                  _g360311_
                                                  _g360315_))
                                       (gxc#__find-spine-uses__%
                                        #f
                                        _g360309_
                                        _g360310_
                                        _g360311_)))))
                            ((or (##eq? (##car _g360318_) '#!key)
                                 (##eq? (##car _g360318_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360313_
                                      _g360312_
                                      _g360315_))
                            (else (_g360316_ (##cdr _g360318_) _g360318_))))
                    (##apply gxc#__find-spine-uses__%
                             _g360313_
                             (symbolic-table-ref _g360313_ 'id: absent-value)
                             (symbolic-table-ref
                              _g360313_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g360313_
                              'links:
                              absent-value)
                             (if (##eq? _g360315_ '#!missing-argument)
                                 _g360314_
                                 (##cons _g360315_ _g360314_)))))))
      _g360312_))
  (define gxc#__find-spine-uses
    (lambda _%$%args357945358035%_
      (gxc#__find-spine-uses__@
       '#(links: id: record:)
       _%$%args357945358035%_)))
  (define gxc#find-spine-uses__%
    (lambda (_%@@keywords357887%_
             _%$%id357882357888%_
             _%$%record357883357889%_
             _%$%links357884357890%_
             _%stx357891%_)
      (let* ((_%id357894%_
              (if (eq? _%$%id357882357888%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'id:))
                  _%$%id357882357888%_))
             (_%record357896%_
              (if (eq? _%$%record357883357889%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record357883357889%_))
             (_%links357898%_
              (if (eq? _%$%links357884357890%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'links:))
                  _%$%links357884357890%_))
             (_%record357913%_
              (let ((_%val357910%_ _%record357896%_))
                (if (procedure? _%val357910%_)
                    _%val357910%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-loop.ss\"@52.52-52.58"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val357910%_))
                      '#!void))))
             (_%links357918%_
              (let ((_g360202_ _%links357898%_))
                (if (##structure-direct-instance-of? _g360202_ 'HashTable::t)
                    _g360202_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g360202_))))))
        (gxc#__find-spine-uses__%
         '#f
         _%id357894%_
         _%record357913%_
         _%links357918%_
         _%stx357891%_))))
  (define gxc#find-spine-uses__@
    (letrec ((_g360325_
              (lambda (_g360326_
                       #!optional
                       (_g360328_ '#!missing-argument)
                       #!rest
                       _g360327_)
                (if (##vector? _g360326_)
                    (let _g360329_ ((_g360331_ _g360328_) (_g360332_ #f))
                      (cond ((##not (##pair? _g360331_))
                             (##apply gxc#find-spine-uses__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g360328_))
                            ((##keyword? (##car _g360331_))
                             (let _g360330_ ((_g360331_ _g360331_)
                                             (_g360322_ absent-value)
                                             (_g360323_ absent-value)
                                             (_g360324_ absent-value))
                               (if (##pair? _g360331_)
                                   (let ((_g360333_ (##car _g360331_))
                                         (_g360334_ (##cdr _g360331_)))
                                     (cond ((##not (##pair? _g360334_))
                                            (##apply keyword-dispatch
                                                     _g360326_
                                                     _g360325_
                                                     _g360328_))
                                           ((and (##eq? _g360333_ 'id:)
                                                 (##eq? _g360322_
                                                        absent-value))
                                            (_g360330_
                                             (##cdr _g360334_)
                                             (##car _g360334_)
                                             _g360323_
                                             _g360324_))
                                           ((and (##eq? _g360333_ 'record:)
                                                 (##eq? _g360323_
                                                        absent-value))
                                            (_g360330_
                                             (##cdr _g360334_)
                                             _g360322_
                                             (##car _g360334_)
                                             _g360324_))
                                           ((and (##eq? _g360333_ 'links:)
                                                 (##eq? _g360324_
                                                        absent-value))
                                            (_g360330_
                                             (##cdr _g360334_)
                                             _g360322_
                                             _g360323_
                                             (##car _g360334_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360326_
                                                     _g360325_
                                                     _g360328_))))
                                   (if _g360332_
                                       (begin
                                         (##set-cdr! _g360332_ '())
                                         (##apply gxc#find-spine-uses__%
                                                  #f
                                                  _g360322_
                                                  _g360323_
                                                  _g360324_
                                                  _g360328_))
                                       (gxc#find-spine-uses__%
                                        #f
                                        _g360322_
                                        _g360323_
                                        _g360324_)))))
                            ((or (##eq? (##car _g360331_) '#!key)
                                 (##eq? (##car _g360331_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360326_
                                      _g360325_
                                      _g360328_))
                            (else (_g360329_ (##cdr _g360331_) _g360331_))))
                    (##apply gxc#find-spine-uses__%
                             _g360326_
                             (symbolic-table-ref _g360326_ 'id: absent-value)
                             (symbolic-table-ref
                              _g360326_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g360326_
                              'links:
                              absent-value)
                             (if (##eq? _g360328_ '#!missing-argument)
                                 _g360327_
                                 (##cons _g360328_ _g360327_)))))))
      _g360325_))
  (define gxc#find-spine-uses
    (lambda _%$%args357885357938%_
      (gxc#find-spine-uses__@ '#(links: id: record:) _%$%args357885357938%_)))
  (define gxc#__spine-use-let%
    (lambda (_%self357314%_ _%expr357315%_)
      (let ((_%self357324%_ _%self357314%_))
        (let* ((_%$%g357336357370%_
                (lambda (_%$%g357337357367%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g357337357367%_))))
               (_%$%g357335357878%_
                (lambda (_%$%g357337357373%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g357337357373%_))
                      (let ((_%$%e357340357375%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g357337357373%_))))
                        (let ((_%$%hd357341357378%_
                               (##car _%$%e357340357375%_))
                              (_%$%tl357342357380%_
                               (##cdr _%$%e357340357375%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl357342357380%_))
                              (let ((_%$%e357343357383%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl357342357380%_))))
                                (let ((_%$%hd357344357386%_
                                       (##car _%$%e357343357383%_))
                                      (_%$%tl357345357388%_
                                       (##cdr _%$%e357343357383%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair/null?
                                         _%$%hd357344357386%_))
                                      (let ((_g360335_
                                             (let ()
                                               (##fast-call
                                                gx#syntax-split-splice
                                                _%$%hd357344357386%_
                                                '0))))
                                        (begin
                                          #!void
                                          (let ((_%$%target357346357391%_
                                                 (##values-ref _g360335_ 0))
                                                (_%$%tl357348357393%_
                                                 (##values-ref _g360335_ 1)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl357348357393%_))
                                                (letrec ((_%$%loop357349357396%_
                                                          (lambda (_%$%hd357347357399%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%rhs357353357401%_
                           _%$%hd357354357402%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd357347357399%_))
                        (let ((_%$%e357350357404%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd357347357399%_))))
                          (let ((_%$%lp-hd357351357407%_
                                 (##car _%$%e357350357404%_))
                                (_%$%lp-tl357352357409%_
                                 (##cdr _%$%e357350357404%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%lp-hd357351357407%_))
                                (let ((_%$%e357357357412%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%lp-hd357351357407%_))))
                                  (let ((_%$%hd357358357415%_
                                         (##car _%$%e357357357412%_))
                                        (_%$%tl357359357417%_
                                         (##cdr _%$%e357357357412%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl357359357417%_))
                                        (let ((_%$%e357360357420%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl357359357417%_))))
                                          (let ((_%$%hd357361357423%_
                                                 (##car _%$%e357360357420%_))
                                                (_%$%tl357362357425%_
                                                 (##cdr _%$%e357360357420%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl357362357425%_))
                                                (let ((__tmp360337
                                                       (cons _%$%hd357361357423%_
                                                             _%$%rhs357353357401%_))
                                                      (__tmp360336
                                                       (cons _%$%hd357358357415%_
                                                             _%$%hd357354357402%_)))
                                                  (declare (not safe))
                                                  (_%$%loop357349357396%_
                                                   _%$%lp-tl357352357409%_
                                                   __tmp360337
                                                   __tmp360336))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g357336357370%_
                                                   _%$%g357337357373%_)))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%g357336357370%_
                                           _%$%g357337357373%_)))))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g357336357370%_ _%$%g357337357373%_)))))
                        (let ((_%$%rhs357355357428%_
                               (reverse _%$%rhs357353357401%_))
                              (_%$%hd357356357429%_
                               (reverse _%$%hd357354357402%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl357345357388%_))
                              (let ((_%$%e357363357431%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl357345357388%_))))
                                (let ((_%$%hd357364357434%_
                                       (##car _%$%e357363357431%_))
                                      (_%$%tl357365357436%_
                                       (##cdr _%$%e357363357431%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl357365357436%_))
                                      (for-each
                                       (lambda (_%hd357459%_ _%rhs357460%_)
                                         (let* ((_%__stx359113359114%_
                                                 _%hd357459%_)
                                                (_%$%g357464357482%_
                                                 (lambda ()
                                                   (let ()
                                                     (declare (not safe))
                                                     (gx#raise-syntax-error
                                                      '#f
                                                      '"Bad syntax; invalid match target"
                                                      _%__stx359113359114%_)))))
                                           (let ((_%__kont359115359116%_
                                                  (lambda (_%$%g357466357638%_)
                                                    (if (and (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%g357466357638%_))
                                                             (not (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call
                             gxc#mutable-binding?
                             _%$%g357466357638%_))))
                (let* ((_%__stx359079359080%_ _%rhs357460%_)
                       (_%$%g357648357673%_
                        (lambda ()
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%__stx359079359080%_)))))
                  (let ((_%__kont359081359082%_
                         (lambda (_%$%g357650357781%_)
                           (let* ((_%h357811%_
                                   (##unchecked-structure-ref
                                    _%self357324%_
                                    '4
                                    '#f
                                    '#f))
                                  (_%key357814%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g357466357638%_)))
                                  (_%value357824%_
                                   (map gxc#compile-resolve-identifier
                                        (let ((__tmp360338
                                               (lambda (_%$%g357816357819%_
                                                        _%$%g357817357821%_)
                                                 (cons _%$%g357816357819%_
                                                       _%$%g357817357821%_))))
                                          (##fast-call
                                           foldr__0
                                           __tmp360338
                                           '()
                                           _%$%g357650357781%_))))
                                  (_%key357846%_
                                   (let ((_%owner357838%_ _%h357811%_)
                                         (_%candidate357840%_ _%key357814%_))
                                     _%candidate357840%_))
                                  (_%value357856%_
                                   (let ((_%owner357848%_ _%h357811%_)
                                         (_%candidate357850%_ _%value357824%_))
                                     _%candidate357850%_)))
                             (##fast-call
                              __hash-put!
                              _%h357811%_
                              _%key357846%_
                              _%value357856%_))))
                        (_%__kont359085359086%_
                         (lambda ()
                           (let* ((_%h357690%_
                                   (##unchecked-structure-ref
                                    _%self357324%_
                                    '5
                                    '#f
                                    '#f))
                                  (_%key357693%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%$%g357466357638%_)))
                                  (_%value357696%_ (cons _%rhs357460%_ '()))
                                  (_%key357718%_
                                   (let ((_%owner357710%_ _%h357690%_)
                                         (_%candidate357712%_ _%key357693%_))
                                     _%candidate357712%_))
                                  (_%value357728%_
                                   (let ((_%owner357720%_ _%h357690%_)
                                         (_%candidate357722%_ _%value357696%_))
                                     _%candidate357722%_)))
                             (##fast-call
                              __hash-put!
                              _%h357690%_
                              _%key357718%_
                              _%value357728%_)))))
                    (let ((_%__match359110359111%_
                           (lambda (_%$%e357651357735%_
                                    _%$%hd357652357738%_
                                    _%$%tl357653357740%_
                                    _%$%e357654357743%_
                                    _%$%hd357655357746%_
                                    _%$%tl357656357748%_
                                    _%__splice359083359084%_
                                    _%$%target357657357751%_
                                    _%$%tl357659357753%_)
                             (letrec ((_%$%loop357660357756%_
                                       (lambda (_%$%hd357658357759%_
                                                _%$%formal357664357761%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd357658357759%_))
                                             (let ((_%$%e357661357763%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd357658357759%_))))
                                               (let ((_%$%lp-tl357663357768%_
                                                      (##cdr _%$%e357661357763%_))
                                                     (_%$%lp-hd357662357766%_
                                                      (##car _%$%e357661357763%_)))
                                                 (let ((__tmp360339
                                                        (cons _%$%lp-hd357662357766%_
                                                              _%$%formal357664357761%_)))
                                                   (declare (not safe))
                                                   (_%$%loop357660357756%_
                                                    _%$%lp-tl357663357768%_
                                                    __tmp360339))))
                                             (let ((_%$%formal357665357771%_
                                                    (reverse _%$%formal357664357761%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl357656357748%_))
                                                   (let ((_%$%e357666357773%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl357656357748%_))))
                                                     (let ((_%$%tl357668357778%_
                                                            (##cdr _%$%e357666357773%_))
                                                           (_%$%hd357667357776%_
                                                            (##car _%$%e357666357773%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl357668357778%_))
                                                           (let ((_%$%g357650357781%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%formal357665357771%_))
                     (if (let ((__tmp360340
                                (let ((__tmp360341
                                       (lambda (_%$%g357797357800%_
                                                _%$%g357798357802%_)
                                         (cons _%$%g357797357800%_
                                               _%$%g357798357802%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp360341
                                   '()
                                   _%$%g357650357781%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp360340))
                         (let ()
                           (declare (not safe))
                           (_%__kont359081359082%_ _%$%g357650357781%_))
                         (let ()
                           (declare (not safe))
                           (_%__kont359085359086%_))))
                   (let () (declare (not safe)) (_%__kont359085359086%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%__kont359085359086%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop357660357756%_
                                  _%$%target357657357751%_
                                  '()))))))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx359079359080%_))
                          (let ((_%$%e357651357735%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx359079359080%_))))
                            (let ((_%$%tl357653357740%_
                                   (##cdr _%$%e357651357735%_))
                                  (_%$%hd357652357738%_
                                   (##car _%$%e357651357735%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd357652357738%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#lambda
                                         _%$%hd357652357738%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl357653357740%_))
                                          (let ((_%$%e357654357743%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl357653357740%_))))
                                            (let ((_%$%tl357656357748%_
                                                   (##cdr _%$%e357654357743%_))
                                                  (_%$%hd357655357746%_
                                                   (##car _%$%e357654357743%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd357655357746%_))
                                                  (let ((_%__splice359083359084%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd357655357746%_
                                                            '0))))
                                                    (let ((_%$%tl357659357753%_
                                                           (##vector-ref
                                                            _%__splice359083359084%_
                                                            '1))
                                                          (_%$%target357657357751%_
                                                           (##vector-ref
                                                            _%__splice359083359084%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl357659357753%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__match359110359111%_
                                                             _%$%e357651357735%_
                                                             _%$%hd357652357738%_
                                                             _%$%tl357653357740%_
                                                             _%$%e357654357743%_
                                                             _%$%hd357655357746%_
                                                             _%$%tl357656357748%_
                                                             _%__splice359083359084%_
                                                             _%$%target357657357751%_
                                                             _%$%tl357659357753%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%__kont359085359086%_)))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont359085359086%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont359085359086%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%__kont359085359086%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%__kont359085359086%_)))))
                          (let ()
                            (declare (not safe))
                            (_%__kont359085359086%_))))))
                '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont359117359118%_
                                                  (lambda (_%$%g357470357510%_
                                                           _%$%g357471357511%_)
                                                    (let ((__tmp360343
                                                           (lambda (_%id357526%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg357527%_)
                     (let* ((_%h357536%_
                             (##unchecked-structure-ref
                              _%self357324%_
                              '5
                              '#f
                              '#f))
                            (_%key357539%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id357526%_)))
                            (_%value357542%_ (cons _%arg357527%_ '()))
                            (_%key357564%_
                             (let ((_%owner357556%_ _%h357536%_)
                                   (_%candidate357558%_ _%key357539%_))
                               _%candidate357558%_))
                            (_%value357574%_
                             (let ((_%owner357566%_ _%h357536%_)
                                   (_%candidate357568%_ _%value357542%_))
                               _%candidate357568%_)))
                       (##fast-call
                        __hash-put!
                        _%h357536%_
                        _%key357564%_
                        _%value357574%_))))
                  (__tmp360342
                   (lambda (_%id357576%_ _%type357577%_)
                     (let* ((_%h357585%_
                             (##unchecked-structure-ref
                              _%self357324%_
                              '5
                              '#f
                              '#f))
                            (_%key357588%_
                             (let ()
                               (##fast-call
                                gxc#compile-resolve-identifier
                                _%id357576%_)))
                            (_%value357591%_ _%type357577%_)
                            (_%key357613%_
                             (let ((_%owner357605%_ _%h357585%_)
                                   (_%candidate357607%_ _%key357588%_))
                               _%candidate357607%_))
                            (_%value357623%_
                             (let ((_%owner357615%_ _%h357585%_)
                                   (_%candidate357617%_ _%value357591%_))
                               _%candidate357617%_)))
                       (##fast-call
                        __hash-put!
                        _%h357585%_
                        _%key357613%_
                        _%value357623%_)))))
              (##fast-call
               gxc#for-each-values-input
               _%hd357459%_
               _%rhs357460%_
               __tmp360343
               __tmp360342))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont359119359120%_
                                                  (lambda () '#!void)))
                                             (let ((_%__match359134359135%_
                                                    (lambda (_%$%e357472357494%_
                                                             _%$%hd357473357497%_
                                                             _%$%tl357474357499%_)
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl357474357499%_))
                                                          (let ((_%$%e357475357502%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl357474357499%_))))
                    (let ((_%$%tl357477357507%_ (##cdr _%$%e357475357502%_))
                          (_%$%hd357476357505%_ (##car _%$%e357475357502%_)))
                      (let ()
                        (declare (not safe))
                        (_%__kont359117359118%_
                         _%$%hd357476357505%_
                         _%$%hd357473357497%_))))
                  '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%__stx359113359114%_))
                                                   (let ((_%$%e357467357630%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%__stx359113359114%_))))
                                                     (let ((_%$%tl357469357635%_
                                                            (##cdr _%$%e357467357630%_))
                                                           (_%$%hd357468357633%_
                                                            (##car _%$%e357467357630%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl357469357635%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__kont359115359116%_
                                                              _%$%hd357468357633%_))
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (_%__match359134359135%_
                                                              _%$%e357467357630%_
                                                              _%$%hd357468357633%_
                                                              _%$%tl357469357635%_)))))
                                                   '#!void)))))
                                       (let ((__tmp360344
                                              (lambda (_%$%g357863357866%_
                                                       _%$%g357864357868%_)
                                                (cons _%$%g357863357866%_
                                                      _%$%g357864357868%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp360344
                                          '()
                                          _%$%hd357356357429%_))
                                       (let ((__tmp360345
                                              (lambda (_%$%g357870357873%_
                                                       _%$%g357871357875%_)
                                                (cons _%$%g357870357873%_
                                                      _%$%g357871357875%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp360345
                                          '()
                                          _%$%rhs357355357428%_)))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g357336357370%_
                                         _%$%g357337357373%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g357336357370%_
                                 _%$%g357337357373%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%loop357349357396%_
                                                     _%$%target357346357391%_
                                                     '()
                                                     '())))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%g357336357370%_
                                                   _%$%g357337357373%_))))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g357336357370%_
                                         _%$%g357337357373%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g357336357370%_ _%$%g357337357373%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g357336357370%_ _%$%g357337357373%_))))))
          (declare (not safe))
          (_%$%g357335357878%_ _%expr357315%_))
        (let ()
          (##fast-call gxc#find-let-values% _%self357324%_ _%expr357315%_)))))
  (define gxc#spine-use-let%
    (lambda (_%self357292%_ _%expr357293%_)
      (let ((_%self357302%_ _%self357292%_))
        (gxc#__spine-use-let% _%self357302%_ _%expr357293%_))))
  (define gxc#__spine-use-ref%
    (lambda (_%self357118%_ _%expr357119%_)
      (let ((_%self357128%_ _%self357118%_))
        (let* ((_%$%g357140357153%_
                (lambda (_%$%g357141357150%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g357141357150%_))))
               (_%$%g357139357275%_
                (lambda (_%$%g357141357156%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g357141357156%_))
                      (let ((_%$%e357143357158%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g357141357156%_))))
                        (let ((_%$%hd357144357161%_
                               (##car _%$%e357143357158%_))
                              (_%$%tl357145357163%_
                               (##cdr _%$%e357143357158%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl357145357163%_))
                              (let ((_%$%e357146357166%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl357145357163%_))))
                                (let ((_%$%hd357147357169%_
                                       (##car _%$%e357146357166%_))
                                      (_%$%tl357148357171%_
                                       (##cdr _%$%e357146357166%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl357148357171%_))
                                      (let ((_%$%formals357185357219%_
                                             (let* ((_%h357193%_
                                                     (##unchecked-structure-ref
                                                      _%self357128%_
                                                      '4
                                                      '#f
                                                      '#f))
                                                    (_%key357196%_
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-resolve-identifier
                                                        _%$%hd357147357169%_)))
                                                    (_%key357217%_
                                                     (let ((_%owner357209%_
                                                            _%h357193%_)
                                                           (_%candidate357211%_
                                                            _%key357196%_))
                                                       _%candidate357211%_)))
                                               (##fast-call
                                                __hash-get
                                                _%h357193%_
                                                _%key357217%_))))
                                        (if _%$%formals357185357219%_
                                            (let ((_%formals357222%_
                                                   _%$%formals357185357219%_))
                                              (for-each
                                               (lambda (_%$%g357224357226%_)
                                                 (let* ((_%h357235%_
                                                         (##unchecked-structure-ref
                                                          _%self357128%_
                                                          '5
                                                          '#f
                                                          '#f))
                                                        (_%key357238%_
                                                         _%$%g357224357226%_)
                                                        (_%value357241%_
                                                         (cons '#f '()))
                                                        (_%key357263%_
                                                         (let ((_%owner357255%_
                                                                _%h357235%_)
                                                               (_%candidate357257%_
                                                                _%key357238%_))
                                                           _%candidate357257%_))
                                                        (_%value357273%_
                                                         (let ((_%owner357265%_
                                                                _%h357235%_)
                                                               (_%candidate357267%_
                                                                _%value357241%_))
                                                           _%candidate357267%_)))
                                                   (##fast-call
                                                    __hash-put!
                                                    _%h357235%_
                                                    _%key357263%_
                                                    _%value357273%_)))
                                               _%formals357222%_))
                                            '#f))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g357140357153%_
                                         _%$%g357141357156%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g357140357153%_ _%$%g357141357156%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g357140357153%_ _%$%g357141357156%_))))))
          (declare (not safe))
          (_%$%g357139357275%_ _%expr357119%_))
        (let* ((_%self357278%_ _%self357128%_)
               (_%stx357281%_ _%expr357119%_)
               (_%self357285%_ _%self357278%_))
          (gxc#__loop-use-ref% _%self357285%_ _%stx357281%_)))))
  (define gxc#spine-use-ref%
    (lambda (_%self357096%_ _%expr357097%_)
      (let ((_%self357106%_ _%self357096%_))
        (gxc#__spine-use-ref% _%self357106%_ _%expr357097%_))))
  (define gxc#__spine-use-call%
    (lambda (_%self356850%_ _%expr356851%_)
      (let* ((_%self356860%_ _%self356850%_)
             (_%__stx359143359144%_ _%expr356851%_)
             (_%$%g356873356893%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx359143359144%_)))))
        (let ((_%__kont359145359146%_
               (lambda (_%$%g356875356956%_ _%$%g356876356957%_)
                 (let ((_%formals357005%_
                        (let* ((_%h356979%_
                                (##unchecked-structure-ref
                                 _%self356860%_
                                 '4
                                 '#f
                                 '#f))
                               (_%key356982%_
                                (let ()
                                  (##fast-call
                                   gxc#compile-resolve-identifier
                                   _%$%g356876356957%_)))
                               (_%key357003%_
                                (let ((_%owner356995%_ _%h356979%_)
                                      (_%candidate356997%_ _%key356982%_))
                                  _%candidate356997%_)))
                          (##fast-call __hash-get _%h356979%_ _%key357003%_))))
                   (if (and _%formals357005%_
                            (##fx= (length _%formals357005%_)
                                   (length _%$%g356875356956%_)))
                       (begin
                         (for-each
                          (lambda (_%formal357008%_ _%arg357009%_)
                            (let* ((_%h357019%_
                                    (##unchecked-structure-ref
                                     _%self356860%_
                                     '5
                                     '#f
                                     '#f))
                                   (_%key357022%_ _%formal357008%_)
                                   (_%update357029%_
                                    (lambda (_%$%g357024357026%_)
                                      (cons _%arg357009%_
                                            _%$%g357024357026%_)))
                                   (_%default357032%_ '())
                                   (_%key357057%_
                                    (let ((_%owner357049%_ _%h357019%_)
                                          (_%candidate357051%_ _%key357022%_))
                                      _%candidate357051%_))
                                   (_%update357073%_
                                    (let ((_%owner357059%_ _%h357019%_)
                                          (_%candidate357061%_
                                           _%update357029%_))
                                      _%candidate357061%_)))
                              (##fast-call
                               __hash-update!__case1
                               _%h357019%_
                               _%key357057%_
                               _%update357073%_
                               _%default357032%_)))
                          _%formals357005%_
                          _%$%g356875356956%_)
                         (let ((__tmp360346
                                (lambda (_%$%g357074357076%_)
                                  (let ()
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self356860%_
                                     _%$%g357074357076%_)))))
                           (##fast-call
                            ormap__0
                            __tmp360346
                            _%$%g356875356956%_)))
                       (let* ((_%self357079%_ _%self356860%_)
                              (_%stx357082%_ _%expr356851%_)
                              (_%self357086%_ _%self357079%_))
                         (gxc#__loop-use-call%
                          _%self357086%_
                          _%stx357082%_))))))
              (_%__kont359147359148%_
               (lambda ()
                 (let* ((_%self356900%_ _%self356860%_)
                        (_%stx356903%_ _%expr356851%_)
                        (_%self356907%_ _%self356900%_))
                   (gxc#__loop-use-call% _%self356907%_ _%stx356903%_)))))
          (if (let () (##fast-call gx#stx-pair? _%__stx359143359144%_))
              (let ((_%$%e356877356924%_
                     (let () (##fast-call gx#stx-e _%__stx359143359144%_))))
                (let ((_%$%tl356879356929%_ (##cdr _%$%e356877356924%_))
                      (_%$%hd356878356927%_ (##car _%$%e356877356924%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl356879356929%_))
                      (let ((_%$%e356880356932%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl356879356929%_))))
                        (let ((_%$%tl356882356937%_
                               (##cdr _%$%e356880356932%_))
                              (_%$%hd356881356935%_
                               (##car _%$%e356880356932%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd356881356935%_))
                              (let ((_%$%e356883356940%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd356881356935%_))))
                                (let ((_%$%tl356885356945%_
                                       (##cdr _%$%e356883356940%_))
                                      (_%$%hd356884356943%_
                                       (##car _%$%e356883356940%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd356884356943%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd356884356943%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl356885356945%_))
                                              (let ((_%$%e356886356948%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl356885356945%_))))
                                                (let ((_%$%tl356888356953%_
                                                       (##cdr _%$%e356886356948%_))
                                                      (_%$%hd356887356951%_
                                                       (##car _%$%e356886356948%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl356888356953%_))
                                                      (_%__kont359145359146%_
                                                       _%$%tl356882356937%_
                                                       _%$%hd356887356951%_)
                                                      (_%__kont359147359148%_))))
                                              (_%__kont359147359148%_))
                                          (_%__kont359147359148%_))
                                      (_%__kont359147359148%_))))
                              (_%__kont359147359148%_))))
                      (_%__kont359147359148%_))))
              (_%__kont359147359148%_))))))
  (define gxc#spine-use-call%
    (lambda (_%self356828%_ _%expr356829%_)
      (let ((_%self356838%_ _%self356828%_))
        (gxc#__spine-use-call% _%self356838%_ _%expr356829%_))))
  (define gxc#loop-spine-inputs
    (lambda (_%expr355912%_
             _%seed-type355913%_
             _%operator355914%_
             _%matches?355915%_)
      (letrec* ((_%edges355917%_ '())
                (_%record355920%_
                 (lambda (_%args356825%_ _%_356826%_)
                   (set! _%edges355917%_
                         (cons _%args356825%_ _%edges355917%_))))
                (_%operand-type355921%_
                 (lambda (_%arg356823%_)
                   (let ((__tmp360347
                          (let ()
                            (##fast-call
                             gxc#apply-basic-expression-type
                             _%arg356823%_))))
                     (##fast-call gxc#without-structure __tmp360347))))
                (_%producer-result355922%_
                 (lambda (_%expr356681%_)
                   (let* ((_%__stx359181359182%_ _%expr356681%_)
                          (_%$%g356685356715%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx359181359182%_)))))
                     (let ((_%__kont359183359184%_
                            (lambda (_%$%g356687356807%_)
                              (let ()
                                (declare (not safe))
                                (_%producer-result355922%_
                                 _%$%g356687356807%_))))
                           (_%__kont359185359186%_
                            (lambda (_%$%g356697356759%_ _%$%g356698356760%_)
                              (if (_%operator355914%_ _%$%g356698356760%_)
                                  (let ()
                                    (##fast-call
                                     gxc#declared-call-result__%
                                     _%$%g356698356760%_
                                     _%$%g356697356759%_
                                     _%operand-type355921%_))
                                  '#f)))
                           (_%__kont359187359188%_ (lambda () '#f)))
                       (let ((_%__match359220359221%_
                              (lambda (_%$%e356699356727%_
                                       _%$%hd356700356730%_
                                       _%$%tl356701356732%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#call
                                       _%$%hd356700356730%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl356701356732%_))
                                        (let ((_%$%e356702356735%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl356701356732%_))))
                                          (let ((_%$%tl356704356740%_
                                                 (##cdr _%$%e356702356735%_))
                                                (_%$%hd356703356738%_
                                                 (##car _%$%e356702356735%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd356703356738%_))
                                                (let ((_%$%e356705356743%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd356703356738%_))))
                                                  (let ((_%$%tl356707356748%_
                                                         (##cdr _%$%e356705356743%_))
                                                        (_%$%hd356706356746%_
                                                         (##car _%$%e356705356743%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd356706356746%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#ref
                                                               _%$%hd356706356746%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl356707356748%_))
                        (let ((_%$%e356708356751%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl356707356748%_))))
                          (let ((_%$%tl356710356756%_
                                 (##cdr _%$%e356708356751%_))
                                (_%$%hd356709356754%_
                                 (##car _%$%e356708356751%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl356710356756%_))
                                (_%__kont359185359186%_
                                 _%$%tl356704356740%_
                                 _%$%hd356709356754%_)
                                (_%__kont359187359188%_))))
                        (_%__kont359187359188%_))
                    (_%__kont359187359188%_))
                (_%__kont359187359188%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont359187359188%_))))
                                        (_%__kont359187359188%_))
                                    (_%__kont359187359188%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx359181359182%_))
                             (let ((_%$%e356688356783%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx359181359182%_))))
                               (let ((_%$%tl356690356788%_
                                      (##cdr _%$%e356688356783%_))
                                     (_%$%hd356689356786%_
                                      (##car _%$%e356688356783%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd356689356786%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#let-values
                                            _%$%hd356689356786%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl356690356788%_))
                                             (let ((_%$%e356691356791%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl356690356788%_))))
                                               (let ((_%$%tl356693356796%_
                                                      (##cdr _%$%e356691356791%_))
                                                     (_%$%hd356692356794%_
                                                      (##car _%$%e356691356791%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl356693356796%_))
                                                     (let ((_%$%e356694356799%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl356693356796%_))))
                                                       (let ((_%$%tl356696356804%_
                                                              (##cdr _%$%e356694356799%_))
                                                             (_%$%hd356695356802%_
                                                              (##car _%$%e356694356799%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl356696356804%_))
                                                             (_%__kont359183359184%_
                                                              _%$%hd356695356802%_)
                                                             (_%__kont359187359188%_))))
                                                     (_%__kont359187359188%_))))
                                             (_%__kont359187359188%_))
                                         (_%__match359220359221%_
                                          _%$%e356688356783%_
                                          _%$%hd356689356786%_
                                          _%$%tl356690356788%_))
                                     (_%__kont359187359188%_))))
                             (_%__kont359187359188%_)))))))
                (_%origin355923%_
                 (lambda (_%links356330%_
                          _%expr356331%_
                          _%binding356332%_
                          _%type356333%_
                          _%seen356334%_)
                   (let* ((_%__stx359249359250%_ _%expr356331%_)
                          (_%$%g356340356394%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx359249359250%_)))))
                     (let ((_%__kont359251359252%_
                            (lambda (_%$%g356342356665%_)
                              (let ()
                                (declare (not safe))
                                (_%producer-result355922%_
                                 _%$%g356342356665%_))))
                           (_%__kont359253359254%_
                            (lambda (_%$%g356352356572%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#mutable-binding?
                                     _%$%g356352356572%_))
                                  '#f
                                  (let ((_%source356583%_
                                         (let ()
                                           (##fast-call
                                            gxc#compile-resolve-identifier
                                            _%$%g356352356572%_))))
                                    (if (eq? _%source356583%_
                                             _%binding356332%_)
                                        _%type356333%_
                                        (if (memq _%source356583%_
                                                  _%seen356334%_)
                                            '#f
                                            (if (and _%source356583%_
                                                     (let ((__tmp360348
                                                            (or (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%source356583%_
                         '4
                         '#f
                         '#f)
                        '())))
               (##fast-call pgetq__0 'volatile: __tmp360348)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f
                                                (let ((_%$e356624%_
                                                       (let* ((_%h356598%_
                                                               _%links356330%_)
                                                              (_%key356601%_
                                                               _%source356583%_))
                                                         (if (##structure-instance-of?
                                                              _%h356598%_
                                                              'Table::template::t)
                                                             (let ((_%key356622%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((_%owner356614%_ _%h356598%_)
                                  (_%candidate356616%_ _%key356601%_))
                              ((let* ((_%obj356619%_ _%owner356614%_)
                                      (__method360203
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%obj356619%_
                                          '|[:0:]#Table::check-argument-0|))))
                                 (if __method360203
                                     (let ()
                                       (declare (not safe))
                                       (__method360203 _%obj356619%_))
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (error '"Missing method"
                                                _%obj356619%_
                                                '|[:0:]#Table::check-argument-0|))
                                       '#!void)))
                               _%candidate356616%_))))
                       (##fast-call __hash-get _%h356598%_ _%key356622%_))
                     (begin
                       (let ()
                         (declare (not safe))
                         (raise-contract-violation-error
                          '"contract violation"
                          'context:
                          'gerbil/compiler/optimize-loop
                          'contract:
                          '(Table::template? h)
                          'value:
                          _%h356598%_))
                       '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (if _%$e356624%_
                                                      (let ((_%inputs356627%_
                                                             _%$e356624%_))
                                                        (if (##structure-instance-of?
                                                             _%inputs356627%_
                                                             'gxc#!application::t)
                                                            _%inputs356627%_
                                                            (if (null? (cdr _%inputs356627%_))
                                                                (if (car _%inputs356627%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ((__tmp360350 (car _%inputs356627%_))
                                  (__tmp360349
                                   (cons _%source356583%_ _%seen356334%_)))
                              (declare (not safe))
                              (_%origin355923%_
                               _%links356330%_
                               __tmp360350
                               _%binding356332%_
                               _%type356333%_
                               __tmp360349))
                            '#f)
                        (if (let ((__tmp360351
                                   (lambda (_%arg356631%_)
                                     (and _%arg356631%_
                                          (_%matches?355915%_
                                           _%arg356631%_
                                           (let ((__tmp360352
                                                  (cons _%source356583%_
                                                        _%seen356334%_)))
                                             (declare (not safe))
                                             (_%origin355923%_
                                              _%links356330%_
                                              _%arg356631%_
                                              _%binding356332%_
                                              _%type356333%_
                                              __tmp360352))
                                           _%type356333%_)))))
                              (##fast-call
                               andmap__0
                               __tmp360351
                               _%inputs356627%_))
                            _%type356333%_
                            '#f))))
              '#f)))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                           (_%__kont359255359256%_
                            (lambda (_%$%g356359356510%_ _%$%g356360356511%_)
                              (let ((_%$e356548%_
                                     (let ((_%$%name356528356530%_
                                            (_%operator355914%_
                                             _%$%g356360356511%_)))
                                       (if _%$%name356528356530%_
                                           (let* ((_%name356532%_
                                                   _%$%name356528356530%_)
                                                  (_%$%decl356533356535%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-rule
                                                      _%name356532%_
                                                      'project-path))))
                                             (if _%$%decl356533356535%_
                                                 (let* ((_%decl356537%_
                                                         _%$%decl356533356535%_)
                                                        (_%$%source356538356540%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%origin355923%_
                                                            _%links356330%_
                                                            _%$%g356359356510%_
                                                            _%binding356332%_
                                                            _%type356333%_
                                                            _%seen356334%_))))
                                                   (if _%$%source356538356540%_
                                                       (let* ((_%source356542%_
                                                               _%$%source356538356540%_)
                                                              (__tmp360353
                                                               (lambda (_%result356545%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                _%_356546%_)
                         _%result356545%_)))
                 (##fast-call
                  gxc#project-path
                  _%$%g356360356511%_
                  _%decl356537%_
                  _%source356542%_
                  __tmp360353))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))))
                                (if _%$e356548%_
                                    _%$e356548%_
                                    (let ()
                                      (declare (not safe))
                                      (_%producer-result355922%_
                                       _%expr356331%_))))))
                           (_%__kont359257359258%_
                            (lambda (_%$%g356376356438%_ _%$%g356377356439%_)
                              (let ((_%$e356462%_
                                     (let ((__tmp360354
                                            (lambda (_%field356457%_)
                                              (let ((_%$e356459%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%origin355923%_
                                                        _%links356330%_
                                                        _%field356457%_
                                                        _%binding356332%_
                                                        _%type356333%_
                                                        _%seen356334%_))))
                                                (if _%$e356459%_
                                                    _%$e356459%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%operand-type355921%_
                                                       _%field356457%_)))))))
                                       (##fast-call
                                        gxc#fresh-product-type__%
                                        _%$%g356377356439%_
                                        _%$%g356376356438%_
                                        __tmp360354))))
                                (if _%$e356462%_
                                    _%$e356462%_
                                    (let ()
                                      (declare (not safe))
                                      (_%producer-result355922%_
                                       _%expr356331%_))))))
                           (_%__kont359259359260%_ (lambda () '#f)))
                       (let* ((_%__match359310359311%_
                               (lambda (_%$%e356361356470%_
                                        _%$%hd356362356473%_
                                        _%$%tl356363356475%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd356362356473%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl356363356475%_))
                                         (let ((_%$%e356364356478%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl356363356475%_))))
                                           (let ((_%$%tl356366356483%_
                                                  (##cdr _%$%e356364356478%_))
                                                 (_%$%hd356365356481%_
                                                  (##car _%$%e356364356478%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd356365356481%_))
                                                 (let ((_%$%e356367356486%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd356365356481%_))))
                                                   (let ((_%$%tl356369356491%_
                                                          (##cdr _%$%e356367356486%_))
                                                         (_%$%hd356368356489%_
                                                          (##car _%$%e356367356486%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd356368356489%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd356368356489%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl356369356491%_))
                         (let ((_%$%e356370356494%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl356369356491%_))))
                           (let ((_%$%tl356372356499%_
                                  (##cdr _%$%e356370356494%_))
                                 (_%$%hd356371356497%_
                                  (##car _%$%e356370356494%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl356372356499%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl356366356483%_))
                                     (let ((_%$%e356373356502%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl356366356483%_))))
                                       (let ((_%$%tl356375356507%_
                                              (##cdr _%$%e356373356502%_))
                                             (_%$%hd356374356505%_
                                              (##car _%$%e356373356502%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-null?
                                                _%$%tl356375356507%_))
                                             (_%__kont359255359256%_
                                              _%$%hd356374356505%_
                                              _%$%hd356371356497%_)
                                             (_%__kont359257359258%_
                                              _%$%tl356366356483%_
                                              _%$%hd356371356497%_))))
                                     (_%__kont359257359258%_
                                      _%$%tl356366356483%_
                                      _%$%hd356371356497%_))
                                 (_%__kont359259359260%_))))
                         (_%__kont359259359260%_))
                     (_%__kont359259359260%_))
                 (_%__kont359259359260%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont359259359260%_))))
                                         (_%__kont359259359260%_))
                                     (_%__kont359259359260%_))))
                              (_%__match359292359293%_
                               (lambda (_%$%e356353356556%_
                                        _%$%hd356354356559%_
                                        _%$%tl356355356561%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd356354356559%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl356355356561%_))
                                         (let ((_%$%e356356356564%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl356355356561%_))))
                                           (let ((_%$%tl356358356569%_
                                                  (##cdr _%$%e356356356564%_))
                                                 (_%$%hd356357356567%_
                                                  (##car _%$%e356356356564%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl356358356569%_))
                                                 (_%__kont359253359254%_
                                                  _%$%hd356357356567%_)
                                                 (_%__kont359259359260%_))))
                                         (_%__kont359259359260%_))
                                     (_%__match359310359311%_
                                      _%$%e356353356556%_
                                      _%$%hd356354356559%_
                                      _%$%tl356355356561%_)))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx359249359250%_))
                             (let ((_%$%e356343356641%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx359249359250%_))))
                               (let ((_%$%tl356345356646%_
                                      (##cdr _%$%e356343356641%_))
                                     (_%$%hd356344356644%_
                                      (##car _%$%e356343356641%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd356344356644%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#let-values
                                            _%$%hd356344356644%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl356345356646%_))
                                             (let ((_%$%e356346356649%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl356345356646%_))))
                                               (let ((_%$%tl356348356654%_
                                                      (##cdr _%$%e356346356649%_))
                                                     (_%$%hd356347356652%_
                                                      (##car _%$%e356346356649%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl356348356654%_))
                                                     (let ((_%$%e356349356657%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl356348356654%_))))
                                                       (let ((_%$%tl356351356662%_
                                                              (##cdr _%$%e356349356657%_))
                                                             (_%$%hd356350356660%_
                                                              (##car _%$%e356349356657%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl356351356662%_))
                                                             (_%__kont359251359252%_
                                                              _%$%hd356350356660%_)
                                                             (_%__kont359259359260%_))))
                                                     (_%__kont359259359260%_))))
                                             (_%__kont359259359260%_))
                                         (_%__match359292359293%_
                                          _%$%e356343356641%_
                                          _%$%hd356344356644%_
                                          _%$%tl356345356646%_))
                                     (_%__kont359259359260%_))))
                             (_%__kont359259359260%_))))))))
        (let* ((_%__stx359381359382%_ _%expr355912%_)
               (_%$%g355926355997%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx359381359382%_)))))
          (let ((_%__kont359383359384%_
                 (lambda (_%$%g355928356165%_
                          _%$%g355929356166%_
                          _%$%g355930356167%_
                          _%$%g355931356168%_
                          _%$%g355932356169%_)
                   (let ((_%arity356245%_
                          (length (let ((__tmp360355
                                         (lambda (_%$%g356230356233%_
                                                  _%$%g356231356235%_)
                                           (cons _%$%g356230356233%_
                                                 _%$%g356231356235%_))))
                                    (##fast-call
                                     foldr__0
                                     __tmp360355
                                     '()
                                     _%$%g355931356168%_))))
                         (_%types356246%_
                          (map _%seed-type355913%_
                               (let ((__tmp360356
                                      (lambda (_%$%g356237356240%_
                                               _%$%g356238356242%_)
                                        (cons _%$%g356237356240%_
                                              _%$%g356238356242%_))))
                                 (##fast-call
                                  foldr__0
                                  __tmp360356
                                  '()
                                  _%$%g355928356165%_)))))
                     (let ((_%$%_356247356249%_
                            (let ()
                              (##fast-call
                               ormap__0
                               identity
                               _%types356246%_))))
                       (if _%$%_356247356249%_
                           (let* ((_%_356251%_ _%$%_356247356249%_)
                                  (_%$%links356252356254%_
                                   (let ()
                                     (declare (not safe))
                                     (make-hash-table-eq))))
                             (if _%$%links356252356254%_
                                 (let* ((_%links356256%_
                                         _%$%links356252356254%_)
                                        (_%$%_356257356293%_
                                         (not (let* ((_%stx356259%_
                                                      _%$%g355930356167%_)
                                                     (_%id356262%_
                                                      _%$%g355932356169%_)
                                                     (_%record356265%_
                                                      _%record355920%_)
                                                     (_%links356268%_
                                                      _%links356256%_)
                                                     (_%record356275%_
                                                      (let ((_%val356272%_
                                                             _%record356265%_))
                                                        _%val356272%_))
                                                     (_%links356289%_
                                                      _%links356268%_))
                                                (gxc#__find-spine-uses__%
                                                 '#f
                                                 _%id356262%_
                                                 _%record356275%_
                                                 _%links356289%_
                                                 _%stx356259%_)))))
                                   (if _%$%_356257356293%_
                                       (let* ((_%_356295%_ _%$%_356257356293%_)
                                              (_%$%_356296356300%_
                                               (let ((__tmp360357
                                                      (lambda (_%args356298%_)
                                                        (##fx= _%arity356245%_
                                                               (length _%args356298%_)))))
                                                 (##fast-call
                                                  andmap__0
                                                  __tmp360357
                                                  _%edges355917%_))))
                                         (if _%$%_356296356300%_
                                             (let ((_%_356302%_
                                                    _%$%_356296356300%_))
                                               (let ((__tmp360361
                                                      (lambda (_%formal356305%_
                                                               _%type356306%_
                                                               _%i356307%_)
                                                        (if _%type356306%_
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#identifier? _%formal356305%_))
                        (if (let ()
                              (##fast-call
                               gxc#mutable-binding?
                               _%formal356305%_))
                            '#f
                            (let ((_%binding356309%_
                                   (let ()
                                     (##fast-call
                                      gxc#compile-resolve-identifier
                                      _%formal356305%_))))
                              (if (let ((__tmp360362
                                         (lambda (_%args356318%_)
                                           (_%matches?355915%_
                                            _%expr355912%_
                                            (let ((__tmp360363
                                                   (list-ref
                                                    _%args356318%_
                                                    _%i356307%_)))
                                              (declare (not safe))
                                              (_%origin355923%_
                                               _%links356256%_
                                               __tmp360363
                                               _%binding356309%_
                                               _%type356306%_
                                               '()))
                                            _%type356306%_))))
                                    (##fast-call
                                     andmap__0
                                     __tmp360362
                                     _%edges355917%_))
                                  (##structure
                                   gxc#inference-proof::t
                                   (cons 'product-shape
                                         (cons (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal356305%_))
                                               (cons _%type356306%_ '())))
                                   _%expr355912%_
                                   '())
                                  '#f)))
                        '#f)
                    '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp360359
                                                      (let ((__tmp360360
                                                             (lambda (_%$%g356319356322%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g356320356324%_)
                       (cons _%$%g356319356322%_ _%$%g356320356324%_))))
                (##fast-call foldr__0 __tmp360360 '() _%$%g355931356168%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (__tmp360358
                                                      (##iota _%arity356245%_)))
                                                 (declare (not safe))
                                                 (filter-map__2
                                                  __tmp360361
                                                  __tmp360359
                                                  _%types356246%_
                                                  __tmp360358)))
                                             '#f))
                                       '#f))
                                 '#f))
                           '#f)))))
                (_%__kont359389359390%_ (lambda () '#f)))
            (let ((_%__match359472359473%_
                   (lambda (_%$%e355933356009%_
                            _%$%hd355934356012%_
                            _%$%tl355935356014%_
                            _%$%e355936356017%_
                            _%$%hd355937356020%_
                            _%$%tl355938356022%_
                            _%$%e355939356025%_
                            _%$%hd355940356028%_
                            _%$%tl355941356030%_
                            _%$%e355942356033%_
                            _%$%hd355943356036%_
                            _%$%tl355944356038%_
                            _%$%e355945356041%_
                            _%$%hd355946356044%_
                            _%$%tl355947356046%_
                            _%$%e355948356049%_
                            _%$%hd355949356052%_
                            _%$%tl355950356054%_
                            _%$%e355951356057%_
                            _%$%hd355952356060%_
                            _%$%tl355953356062%_
                            _%$%e355954356065%_
                            _%$%hd355955356068%_
                            _%$%tl355956356070%_
                            _%$%e355957356073%_
                            _%$%hd355958356076%_
                            _%$%tl355959356078%_
                            _%$%e355960356081%_
                            _%$%hd355961356084%_
                            _%$%tl355962356086%_
                            _%__splice359385359386%_
                            _%$%target355963356089%_
                            _%$%tl355965356091%_)
                     (letrec ((_%$%loop355966356094%_
                               (lambda (_%$%hd355964356097%_
                                        _%$%formal355970356099%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd355964356097%_))
                                     (let ((_%$%e355967356101%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd355964356097%_))))
                                       (let ((_%$%lp-tl355969356106%_
                                              (##cdr _%$%e355967356101%_))
                                             (_%$%lp-hd355968356104%_
                                              (##car _%$%e355967356101%_)))
                                         (let ((__tmp360364
                                                (cons _%$%lp-hd355968356104%_
                                                      _%$%formal355970356099%_)))
                                           (declare (not safe))
                                           (_%$%loop355966356094%_
                                            _%$%lp-tl355969356106%_
                                            __tmp360364))))
                                     (let ((_%$%formal355971356109%_
                                            (reverse _%$%formal355970356099%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl355962356086%_))
                                           (let ((_%$%e355972356111%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl355962356086%_))))
                                             (let ((_%$%tl355974356116%_
                                                    (##cdr _%$%e355972356111%_))
                                                   (_%$%hd355973356114%_
                                                    (##car _%$%e355972356111%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-null?
                                                      _%$%tl355974356116%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl355956356070%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl355947356046%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl355944356038%_))
                       (let ((_%$%e355975356119%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl355944356038%_))))
                         (let ((_%$%tl355977356124%_
                                (##cdr _%$%e355975356119%_))
                               (_%$%hd355976356122%_
                                (##car _%$%e355975356119%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd355976356122%_))
                               (let ((_%$%e355978356127%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd355976356122%_))))
                                 (let ((_%$%tl355980356132%_
                                        (##cdr _%$%e355978356127%_))
                                       (_%$%hd355979356130%_
                                        (##car _%$%e355978356127%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd355979356130%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd355979356130%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl355980356132%_))
                                               (let ((_%$%e355981356135%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl355980356132%_))))
                                                 (let ((_%$%tl355983356140%_
                                                        (##cdr _%$%e355981356135%_))
                                                       (_%$%hd355982356138%_
                                                        (##car _%$%e355981356135%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl355983356140%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl355977356124%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair/null? _%$%tl355938356022%_))
                       (let ((_%__splice359387359388%_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice->vector
                                 _%$%tl355938356022%_
                                 '0))))
                         (let ((_%$%tl355986356145%_
                                (##vector-ref _%__splice359387359388%_ '1))
                               (_%$%target355984356143%_
                                (##vector-ref _%__splice359387359388%_ '0)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl355986356145%_))
                               (letrec ((_%$%loop355987356148%_
                                         (lambda (_%$%hd355985356151%_
                                                  _%$%init355991356153%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd355985356151%_))
                                               (let ((_%$%e355988356155%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd355985356151%_))))
                                                 (let ((_%$%lp-tl355990356160%_
                                                        (##cdr _%$%e355988356155%_))
                                                       (_%$%lp-hd355989356158%_
                                                        (##car _%$%e355988356155%_)))
                                                   (let ((__tmp360365
                                                          (cons _%$%lp-hd355989356158%_
                                                                _%$%init355991356153%_)))
                                                     (declare (not safe))
                                                     (_%$%loop355987356148%_
                                                      _%$%lp-tl355990356160%_
                                                      __tmp360365))))
                                               (let ((_%$%init355992356163%_
                                                      (reverse _%$%init355991356153%_)))
                                                 (let ((_%$%g355928356165%_
                                                        _%$%init355992356163%_)
                                                       (_%$%g355929356166%_
                                                        _%$%hd355982356138%_)
                                                       (_%$%g355930356167%_
                                                        _%$%hd355973356114%_)
                                                       (_%$%g355931356168%_
                                                        _%$%formal355971356109%_)
                                                       (_%$%g355932356169%_
                                                        _%$%hd355952356060%_))
                                                   (if (and (let ()
                                                              (##fast-call
                                                               gxc#compile-free-identifier=?
                                                               _%$%g355932356169%_
                                                               _%$%g355929356166%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gxc#mutable-binding?
                           _%$%g355932356169%_))
                        '#f
                        (##fx= (length (let ((__tmp360366
                                              (lambda (_%$%g356216356219%_
                                                       _%$%g356217356221%_)
                                                (cons _%$%g356216356219%_
                                                      _%$%g356217356221%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp360366
                                          '()
                                          _%$%g355931356168%_)))
                               (length (let ((__tmp360367
                                              (lambda (_%$%g356223356226%_
                                                       _%$%g356224356228%_)
                                                (cons _%$%g356223356226%_
                                                      _%$%g356224356228%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp360367
                                          '()
                                          _%$%g355928356165%_))))))
               (_%__kont359383359384%_
                _%$%g355928356165%_
                _%$%g355929356166%_
                _%$%g355930356167%_
                _%$%g355931356168%_
                _%$%g355932356169%_)
               (_%__kont359389359390%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop355987356148%_
                                    _%$%target355984356143%_
                                    '())))
                               (_%__kont359389359390%_))))
                       (_%__kont359389359390%_))
                   (_%__kont359389359390%_))
               (_%__kont359389359390%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont359389359390%_))
                                           (_%__kont359389359390%_))
                                       (_%__kont359389359390%_))))
                               (_%__kont359389359390%_))))
                       (_%__kont359389359390%_))
                   (_%__kont359389359390%_))
               (_%__kont359389359390%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont359389359390%_))))
                                           (_%__kont359389359390%_)))))))
                       (let ()
                         (declare (not safe))
                         (_%$%loop355966356094%_
                          _%$%target355963356089%_
                          '()))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx359381359382%_))
                  (let ((_%$%e355933356009%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx359381359382%_))))
                    (let ((_%$%tl355935356014%_ (##cdr _%$%e355933356009%_))
                          (_%$%hd355934356012%_ (##car _%$%e355933356009%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd355934356012%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd355934356012%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl355935356014%_))
                                  (let ((_%$%e355936356017%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl355935356014%_))))
                                    (let ((_%$%tl355938356022%_
                                           (##cdr _%$%e355936356017%_))
                                          (_%$%hd355937356020%_
                                           (##car _%$%e355936356017%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd355937356020%_))
                                          (let ((_%$%e355939356025%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd355937356020%_))))
                                            (let ((_%$%tl355941356030%_
                                                   (##cdr _%$%e355939356025%_))
                                                  (_%$%hd355940356028%_
                                                   (##car _%$%e355939356025%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd355940356028%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#letrec-values
                                                         _%$%hd355940356028%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl355941356030%_))
                                                          (let ((_%$%e355942356033%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl355941356030%_))))
                    (let ((_%$%tl355944356038%_ (##cdr _%$%e355942356033%_))
                          (_%$%hd355943356036%_ (##car _%$%e355942356033%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%hd355943356036%_))
                          (let ((_%$%e355945356041%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%hd355943356036%_))))
                            (let ((_%$%tl355947356046%_
                                   (##cdr _%$%e355945356041%_))
                                  (_%$%hd355946356044%_
                                   (##car _%$%e355945356041%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd355946356044%_))
                                  (let ((_%$%e355948356049%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd355946356044%_))))
                                    (let ((_%$%tl355950356054%_
                                           (##cdr _%$%e355948356049%_))
                                          (_%$%hd355949356052%_
                                           (##car _%$%e355948356049%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd355949356052%_))
                                          (let ((_%$%e355951356057%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd355949356052%_))))
                                            (let ((_%$%tl355953356062%_
                                                   (##cdr _%$%e355951356057%_))
                                                  (_%$%hd355952356060%_
                                                   (##car _%$%e355951356057%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl355953356062%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl355950356054%_))
                                                      (let ((_%$%e355954356065%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl355950356054%_))))
                                                        (let ((_%$%tl355956356070%_
                                                               (##cdr _%$%e355954356065%_))
                                                              (_%$%hd355955356068%_
                                                               (##car _%$%e355954356065%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd355955356068%_))
                      (let ((_%$%e355957356073%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd355955356068%_))))
                        (let ((_%$%tl355959356078%_
                               (##cdr _%$%e355957356073%_))
                              (_%$%hd355958356076%_
                               (##car _%$%e355957356073%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd355958356076%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#lambda
                                     _%$%hd355958356076%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl355959356078%_))
                                      (let ((_%$%e355960356081%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl355959356078%_))))
                                        (let ((_%$%tl355962356086%_
                                               (##cdr _%$%e355960356081%_))
                                              (_%$%hd355961356084%_
                                               (##car _%$%e355960356081%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%hd355961356084%_))
                                              (let ((_%__splice359385359386%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#syntax-split-splice->vector
                                                        _%$%hd355961356084%_
                                                        '0))))
                                                (let ((_%$%tl355965356091%_
                                                       (##vector-ref
                                                        _%__splice359385359386%_
                                                        '1))
                                                      (_%$%target355963356089%_
                                                       (##vector-ref
                                                        _%__splice359385359386%_
                                                        '0)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl355965356091%_))
                                                      (_%__match359472359473%_
                                                       _%$%e355933356009%_
                                                       _%$%hd355934356012%_
                                                       _%$%tl355935356014%_
                                                       _%$%e355936356017%_
                                                       _%$%hd355937356020%_
                                                       _%$%tl355938356022%_
                                                       _%$%e355939356025%_
                                                       _%$%hd355940356028%_
                                                       _%$%tl355941356030%_
                                                       _%$%e355942356033%_
                                                       _%$%hd355943356036%_
                                                       _%$%tl355944356038%_
                                                       _%$%e355945356041%_
                                                       _%$%hd355946356044%_
                                                       _%$%tl355947356046%_
                                                       _%$%e355948356049%_
                                                       _%$%hd355949356052%_
                                                       _%$%tl355950356054%_
                                                       _%$%e355951356057%_
                                                       _%$%hd355952356060%_
                                                       _%$%tl355953356062%_
                                                       _%$%e355954356065%_
                                                       _%$%hd355955356068%_
                                                       _%$%tl355956356070%_
                                                       _%$%e355957356073%_
                                                       _%$%hd355958356076%_
                                                       _%$%tl355959356078%_
                                                       _%$%e355960356081%_
                                                       _%$%hd355961356084%_
                                                       _%$%tl355962356086%_
                                                       _%__splice359385359386%_
                                                       _%$%target355963356089%_
                                                       _%$%tl355965356091%_)
                                                      (_%__kont359389359390%_))))
                                              (_%__kont359389359390%_))))
                                      (_%__kont359389359390%_))
                                  (_%__kont359389359390%_))
                              (_%__kont359389359390%_))))
                      (_%__kont359389359390%_))))
              (_%__kont359389359390%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont359389359390%_))))
                                          (_%__kont359389359390%_))))
                                  (_%__kont359389359390%_))))
                          (_%__kont359389359390%_))))
                  (_%__kont359389359390%_))
              (_%__kont359389359390%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont359389359390%_))))
                                          (_%__kont359389359390%_))))
                                  (_%__kont359389359390%_))
                              (_%__kont359389359390%_))
                          (_%__kont359389359390%_))))
                  (_%__kont359389359390%_))))))))
  (define gxc#__loop-index-sums
    (lambda (_%rules355788%_)
      (let ((_%rules355797%_ _%rules355788%_))
        (let ((__tmp360369
               (lambda (_%rule355809%_)
                 (let* ((_%$%rule355810355828%_ _%rule355809%_)
                        (_%$%else355812355836%_ (lambda () '#f))
                        (_%$%K355814355841%_
                         (lambda (_%op355839%_) _%op355839%_)))
                   (if (pair? _%$%rule355810355828%_)
                       (let ((_%$%tl355816355844%_
                              (##cdr _%$%rule355810355828%_)))
                         (if (pair? _%$%tl355816355844%_)
                             (let ((_%$%hd355817355847%_
                                    (##car _%$%tl355816355844%_))
                                   (_%$%tl355818355849%_
                                    (##cdr _%$%tl355816355844%_)))
                               (if (pair? _%$%hd355817355847%_)
                                   (let ((_%$%hd355821355852%_
                                          (##car _%$%hd355817355847%_))
                                         (_%$%tl355822355854%_
                                          (##cdr _%$%hd355817355847%_)))
                                     (if (##eq? _%$%hd355821355852%_
                                                'result-operation)
                                         (if (pair? _%$%tl355822355854%_)
                                             (let ((_%$%hd355823355857%_
                                                    (##car _%$%tl355822355854%_))
                                                   (_%$%tl355824355859%_
                                                    (##cdr _%$%tl355822355854%_)))
                                               (let ((_%op355862%_
                                                      _%$%hd355823355857%_))
                                                 (if (pair? _%$%tl355824355859%_)
                                                     (let ((_%$%hd355825355864%_
                                                            (##car _%$%tl355824355859%_))
                                                           (_%$%tl355826355866%_
                                                            (##cdr _%$%tl355824355859%_)))
                                                       (if (##eq? _%$%hd355825355864%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          'index-sum)
                   (if (null? _%$%tl355826355866%_)
                       (if (pair? _%$%tl355818355849%_)
                           (let ((_%$%hd355819355869%_
                                  (##car _%$%tl355818355849%_))
                                 (_%$%tl355820355871%_
                                  (##cdr _%$%tl355818355849%_)))
                             (if (null? _%$%hd355819355869%_)
                                 (if (null? _%$%tl355820355871%_)
                                     (let ()
                                       (declare (not safe))
                                       (_%$%K355814355841%_ _%op355862%_))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%else355812355836%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%else355812355836%_))))
                           (let ()
                             (declare (not safe))
                             (_%$%else355812355836%_)))
                       (let () (declare (not safe)) (_%$%else355812355836%_)))
                   (let () (declare (not safe)) (_%$%else355812355836%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%else355812355836%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%else355812355836%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%else355812355836%_))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else355812355836%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%else355812355836%_))))
                       (let ()
                         (declare (not safe))
                         (_%$%else355812355836%_))))))
              (__tmp360368
               (let* ((_%h355882%_ _%rules355797%_)
                      (_%key355885%_ 'result-operation)
                      (_%default355888%_ '())
                      (_%key355910%_
                       (let ((_%owner355902%_ _%h355882%_)
                             (_%candidate355904%_ _%key355885%_))
                         _%candidate355904%_)))
                 (##fast-call
                  __hash-ref__case1
                  _%h355882%_
                  _%key355910%_
                  _%default355888%_))))
          (##fast-call filter-map__0 __tmp360369 __tmp360368)))))
  (define gxc#loop-index-sums
    (lambda (_%rules355767%_)
      (let ((_%rules355776%_
             (let ((_g360204_ _%rules355767%_))
               (if (##structure-direct-instance-of? _g360204_ 'HashTable::t)
                   _g360204_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g360204_))))))
        (gxc#__loop-index-sums _%rules355776%_))))
  (define gxc#loop-index-relations
    (lambda (_%formals355650%_
             _%init355651%_
             _%edges355652%_
             _%additions355653%_
             _%operand355654%_
             _%call355655%_)
      (letrec ((_%stride355657%_
                (lambda (_%i355714%_ _%arg355715%_)
                  (if (eq? (_%operand355654%_ _%arg355715%_) _%i355714%_)
                      '0
                      (let* ((_%$%g355716355728%_
                              (_%call355655%_ _%arg355715%_))
                             (_%$%else355718355736%_ (lambda () '#f))
                             (_%$%K355720355743%_
                              (lambda (_%d355739%_ _%x355740%_ _%op355741%_)
                                (if (eq? _%x355740%_ _%i355714%_)
                                    (if (>= _%d355739%_ '0)
                                        (if (memq _%op355741%_
                                                  _%additions355653%_)
                                            _%d355739%_
                                            '#f)
                                        '#f)
                                    '#f))))
                        (if (pair? _%$%g355716355728%_)
                            (let ((_%$%hd355721355746%_
                                   (##car _%$%g355716355728%_))
                                  (_%$%tl355722355748%_
                                   (##cdr _%$%g355716355728%_)))
                              (let ((_%op355751%_ _%$%hd355721355746%_))
                                (if (pair? _%$%tl355722355748%_)
                                    (let ((_%$%hd355723355753%_
                                           (##car _%$%tl355722355748%_))
                                          (_%$%tl355724355755%_
                                           (##cdr _%$%tl355722355748%_)))
                                      (let ((_%x355758%_ _%$%hd355723355753%_))
                                        (if (pair? _%$%tl355724355755%_)
                                            (let ((_%$%hd355725355760%_
                                                   (##car _%$%tl355724355755%_))
                                                  (_%$%tl355726355762%_
                                                   (##cdr _%$%tl355724355755%_)))
                                              (if (exact-integer?
                                                   _%$%hd355725355760%_)
                                                  (let ((_%d355765%_
                                                         _%$%hd355725355760%_))
                                                    (if (null? _%$%tl355726355762%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%K355720355743%_
                                                           _%d355765%_
                                                           _%x355758%_
                                                           _%op355751%_))
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%$%else355718355736%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%$%else355718355736%_))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else355718355736%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else355718355736%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else355718355736%_)))))))
               (_%progression355658%_
                (lambda (_%formal355675%_ _%seed355676%_ . _%args355677%_)
                  (let ((_%$%start355678355680%_
                         (_%operand355654%_ _%seed355676%_)))
                    (if _%$%start355678355680%_
                        (let* ((_%start355682%_ _%$%start355678355680%_)
                               (_%$%_355683355685%_
                                (exact-integer? _%start355682%_)))
                          (if _%$%_355683355685%_
                              (let* ((_%_355687%_ _%$%_355683355685%_)
                                     (_%$%_355688355690%_
                                      (>= _%start355682%_ '0)))
                                (if _%$%_355688355690%_
                                    (let* ((_%_355692%_ _%$%_355688355690%_)
                                           (_%$%i355693355695%_
                                            (let ()
                                              (##fast-call
                                               gxc#identifier-symbol
                                               _%formal355675%_))))
                                      (if _%$%i355693355695%_
                                          (let* ((_%i355697%_
                                                  _%$%i355693355695%_)
                                                 (_%$%steps355698355704%_
                                                  (map (lambda (_%$%g355699355701%_)
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%stride355657%_
                                                            _%i355697%_
                                                            _%$%g355699355701%_)))
                                                       _%args355677%_)))
                                            (if _%$%steps355698355704%_
                                                (let* ((_%steps355706%_
                                                        _%$%steps355698355704%_)
                                                       (_%$%_355707355709%_
                                                        (let ()
                                                          (##fast-call
                                                           andmap__0
                                                           identity
                                                           _%steps355706%_))))
                                                  (if _%$%_355707355709%_
                                                      (let ((_%_355711%_
                                                             _%$%_355707355709%_))
                                                        (cons _%i355697%_
                                                              (cons _%start355682%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%steps355706%_)))
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f))
                                          '#f))
                                    '#f))
                              '#f))
                        '#f)))))
        (if (pair? _%additions355653%_)
            (if (pair? _%edges355652%_)
                (if (let ((__tmp360370
                           (lambda (_%args355662%_)
                             (##fx= (length _%args355662%_)
                                    (length _%formals355650%_)))))
                      (##fast-call andmap__0 __tmp360370 _%edges355652%_))
                    (let ((_%indices355664%_
                           (let ((_g360205_ filter-map)
                                 (_g360206_ _%progression355658%_)
                                 (_g360207_ _%formals355650%_)
                                 (_g360208_ _%init355651%_)
                                 (_g360209_ _%edges355652%_))
                             (if (list? _g360209_)
                                 (##apply _g360205_
                                          _g360206_
                                          _g360207_
                                          _g360208_
                                          _g360209_)
                                 (apply _g360205_
                                        _g360206_
                                        _g360207_
                                        _g360208_
                                        _g360209_))))
                          (_%facts355665%_ '()))
                      (letrec ((_%record!355667%_
                                (lambda (_%goal355673%_)
                                  (set! _%facts355665%_
                                        (cons (##structure
                                               gxc#inference-proof::t
                                               _%goal355673%_
                                               'induction
                                               '())
                                              _%facts355665%_)))))
                        (if (and (pair? _%indices355664%_)
                                 (pair? (##cdr _%indices355664%_)))
                            (for-each
                             (lambda (_%a355669%_)
                               (let ((__tmp360371
                                      (cons 'index-natural
                                            (cons (car _%a355669%_) '()))))
                                 (declare (not safe))
                                 (_%record!355667%_ __tmp360371))
                               (for-each
                                (lambda (_%b355671%_)
                                  (if (if (eq? _%a355669%_ _%b355671%_)
                                          '#f
                                          (let ((__tmp360373 (cdr _%a355669%_))
                                                (__tmp360372
                                                 (cdr _%b355671%_)))
                                            (##fast-call
                                             andmap__1
                                             <=
                                             __tmp360373
                                             __tmp360372)))
                                      (let ((__tmp360374
                                             (cons 'index-ordered
                                                   (cons (car _%a355669%_)
                                                         (cons (car _%b355671%_)
                                                               '())))))
                                        (declare (not safe))
                                        (_%record!355667%_ __tmp360374))
                                      '#!void))
                                _%indices355664%_))
                             _%indices355664%_)
                            '#!void)
                        (if (pair? _%facts355665%_) _%facts355665%_ '#f)))
                    '#f)
                '#f)
            '#f))))
  (define gxc#::loop-copy-barrier::t
    (let ((__tmp360376 (list gxc#::find-expression::t))
          (__tmp360375 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::loop-copy-barrier::t
       '::loop-copy-barrier
       __tmp360376
       '(calls)
       __tmp360375
       '#f)))
  (define gxc#::loop-copy-barrier?
    (let () (##fast-call __make-class-predicate gxc#::loop-copy-barrier::t)))
  (define gxc#::loop-copy-barrier-calls
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#::loop-copy-barrier-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#&::loop-copy-barrier-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#&::loop-copy-barrier-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::loop-copy-barrier::t
       'calls)))
  (define gxc#make-::loop-copy-barrier__%
    (lambda (_%@@keywords355629%_ _%$%calls355626355630%_)
      (let ((_%calls355633%_
             (if (eq? _%$%calls355626355630%_ absent-value)
                 '0
                 _%$%calls355626355630%_)))
        (##structure gxc#::loop-copy-barrier::t _%calls355633%_))))
  (define gxc#make-::loop-copy-barrier__@
    (letrec ((_g360378_
              (lambda (_g360379_
                       #!optional
                       (_g360381_ '#!missing-argument)
                       #!rest
                       _g360380_)
                (if (##vector? _g360379_)
                    (let _g360382_ ((_g360384_ _g360381_) (_g360385_ #f))
                      (cond ((##not (##pair? _g360384_))
                             (##apply gxc#make-::loop-copy-barrier__%
                                      #f
                                      absent-value
                                      _g360381_))
                            ((##keyword? (##car _g360384_))
                             (let _g360383_ ((_g360384_ _g360384_)
                                             (_g360377_ absent-value))
                               (if (##pair? _g360384_)
                                   (let ((_g360386_ (##car _g360384_))
                                         (_g360387_ (##cdr _g360384_)))
                                     (cond ((##not (##pair? _g360387_))
                                            (##apply keyword-dispatch
                                                     _g360379_
                                                     _g360378_
                                                     _g360381_))
                                           ((and (##eq? _g360386_ 'calls:)
                                                 (##eq? _g360377_
                                                        absent-value))
                                            (_g360383_
                                             (##cdr _g360387_)
                                             (##car _g360387_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360379_
                                                     _g360378_
                                                     _g360381_))))
                                   (if _g360385_
                                       (begin
                                         (##set-cdr! _g360385_ '())
                                         (##apply gxc#make-::loop-copy-barrier__%
                                                  #f
                                                  _g360377_
                                                  _g360381_))
                                       (gxc#make-::loop-copy-barrier__%
                                        #f
                                        _g360377_)))))
                            ((or (##eq? (##car _g360384_) '#!key)
                                 (##eq? (##car _g360384_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360379_
                                      _g360378_
                                      _g360381_))
                            (else (_g360382_ (##cdr _g360384_) _g360384_))))
                    (##apply gxc#make-::loop-copy-barrier__%
                             _g360379_
                             (symbolic-table-ref
                              _g360379_
                              'calls:
                              absent-value)
                             (if (##eq? _g360381_ '#!missing-argument)
                                 _g360380_
                                 (##cons _g360381_ _g360380_)))))))
      _g360378_))
  (define gxc#make-::loop-copy-barrier
    (lambda _%$%args355627355647%_
      (gxc#make-::loop-copy-barrier__@ '#(calls:) _%$%args355627355647%_)))
  (define gxc#::loop-copy-barrier-bind-methods!
    (let ((__tmp360388
           (lambda ()
             (force gxc#::find-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#begin-annotation
                gxc#loop-copy-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#lambda
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#case-lambda
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#let-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#letrec-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#letrec*-values
                gxc#true-method))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::loop-copy-barrier::t
                '%#call
                gxc#loop-copy-call%))
             (let () (##fast-call __seal-class! gxc#::loop-copy-barrier::t)))))
      (##fast-call make-atomic-promise __tmp360388)))
  (define gxc#apply-loop-copy-barrier
    (lambda (_%stx355615%_)
      (force gxc#::loop-copy-barrier-bind-methods!)
      (let* ((_%self355618%_
              (gxc#make-::loop-copy-barrier__% '#f absent-value))
             (__tmp360389
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self355618%_
                   _%stx355615%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp360389
         gxc#current-compile-method
         _%self355618%_))))
  (define gxc#loop-copy-annotation%
    (lambda (_%self355462%_ _%expr355463%_)
      (let* ((_%__stx359475359476%_ _%expr355463%_)
             (_%$%g355467355499%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx359475359476%_)))))
        (let ((_%__kont359477359478%_
               (lambda (_%$%g355469355597%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self355462%_
                    _%$%g355469355597%_))))
              (_%__kont359479359480%_
               (lambda (_%$%g355482355543%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self355462%_
                    _%$%g355482355543%_))))
              (_%__kont359481359482%_ (lambda () '#t)))
          (let ((_%__match359534359535%_
                 (lambda (_%$%e355483355511%_
                          _%$%hd355484355514%_
                          _%$%tl355485355516%_
                          _%$%e355486355519%_
                          _%$%hd355487355522%_
                          _%$%tl355488355524%_
                          _%$%e355489355527%_
                          _%$%hd355490355530%_
                          _%$%tl355491355532%_)
                   (if (let ()
                         (##fast-call
                          gx#stx-eq?
                          '@effect
                          _%$%hd355490355530%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl355488355524%_))
                           (let ((_%$%e355492355535%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl355488355524%_))))
                             (let ((_%$%tl355494355540%_
                                    (##cdr _%$%e355492355535%_))
                                   (_%$%hd355493355538%_
                                    (##car _%$%e355492355535%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl355494355540%_))
                                   (_%__kont359479359480%_
                                    _%$%hd355493355538%_)
                                   (_%__kont359481359482%_))))
                           (_%__kont359481359482%_))
                       (_%__kont359481359482%_)))))
            (if (let () (##fast-call gx#stx-pair? _%__stx359475359476%_))
                (let ((_%$%e355470355565%_
                       (let () (##fast-call gx#stx-e _%__stx359475359476%_))))
                  (let ((_%$%tl355472355570%_ (##cdr _%$%e355470355565%_))
                        (_%$%hd355471355568%_ (##car _%$%e355470355565%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl355472355570%_))
                        (let ((_%$%e355473355573%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl355472355570%_))))
                          (let ((_%$%tl355475355578%_
                                 (##cdr _%$%e355473355573%_))
                                (_%$%hd355474355576%_
                                 (##car _%$%e355473355573%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd355474355576%_))
                                (let ((_%$%e355476355581%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd355474355576%_))))
                                  (let ((_%$%tl355478355586%_
                                         (##cdr _%$%e355476355581%_))
                                        (_%$%hd355477355584%_
                                         (##car _%$%e355476355581%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd355477355584%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@abort
                                               _%$%hd355477355584%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl355478355586%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl355475355578%_))
                                                    (let ((_%$%e355479355589%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl355475355578%_))))
                                                      (let ((_%$%tl355481355594%_
                                                             (##cdr _%$%e355479355589%_))
                                                            (_%$%hd355480355592%_
                                                             (##car _%$%e355479355589%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl355481355594%_))
                                                            (_%__kont359477359478%_
                                                             _%$%hd355480355592%_)
                                                            (_%__kont359481359482%_))))
                                                    (_%__kont359481359482%_))
                                                (_%__kont359481359482%_))
                                            (_%__match359534359535%_
                                             _%$%e355470355565%_
                                             _%$%hd355471355568%_
                                             _%$%tl355472355570%_
                                             _%$%e355473355573%_
                                             _%$%hd355474355576%_
                                             _%$%tl355475355578%_
                                             _%$%e355476355581%_
                                             _%$%hd355477355584%_
                                             _%$%tl355478355586%_))
                                        (_%__kont359481359482%_))))
                                (_%__kont359481359482%_))))
                        (_%__kont359481359482%_))))
                (_%__kont359481359482%_)))))))
  (define gxc#__loop-copy-call%
    (lambda (_%self355437%_ _%expr355438%_)
      (let ((_%self355447%_ _%self355437%_))
        (##unchecked-structure-set!
         _%self355447%_
         (+ (##unchecked-structure-ref _%self355447%_ '1 '#f '#f) '1)
         '1
         '#f
         '#f)
        (let ((_%$e355459%_
               (> (##unchecked-structure-ref _%self355447%_ '1 '#f '#f) '24)))
          (if _%$e355459%_
              _%$e355459%_
              (let ()
                (##fast-call
                 gxc#find-body%
                 _%self355447%_
                 _%expr355438%_)))))))
  (define gxc#loop-copy-call%
    (lambda (_%self355415%_ _%expr355416%_)
      (let ((_%self355425%_ _%self355415%_))
        (gxc#__loop-copy-call% _%self355425%_ _%expr355416%_))))
  (define gxc#loop-back-edge
    (lambda (_%graph355028%_ _%id355029%_ _%formals355030%_)
      (letrec* ((_%edge355032%_ '#f)
                (_%mentions-id?355033%_
                 (lambda (_%expr355413%_)
                   (let ((__tmp360390 (cons _%id355029%_ '())))
                     (##fast-call
                      gxc#apply-find-var-refs__%
                      '#f
                      __tmp360390
                      _%expr355413%_))))
                (_%tail-call355034%_
                 (lambda (_%expr355070%_)
                   (let* ((_%__stx359547359548%_ _%expr355070%_)
                          (_%$%g355075355147%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx359547359548%_)))))
                     (let ((_%__kont359549359550%_
                            (lambda (_%$%g355077355375%_ _%$%g355078355376%_)
                              (if (let ()
                                    (##fast-call
                                     gxc#compile-free-identifier=?
                                     _%$%g355078355376%_
                                     _%id355029%_))
                                  (if (##fx= (length (let ((__tmp360391
                                                            (lambda (_%$%g355395355398%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g355396355400%_)
                      (cons _%$%g355395355398%_ _%$%g355396355400%_))))
               (##fast-call foldr__0 __tmp360391 '() _%$%g355077355375%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (length _%formals355030%_))
                                      (if (let ((__tmp360392
                                                 (let ((__tmp360393
                                                        (lambda (_%$%g355402355405%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g355403355407%_)
                  (cons _%$%g355402355405%_ _%$%g355403355407%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp360393
                                                    '()
                                                    _%$%g355077355375%_))))
                                            (##fast-call
                                             ormap__0
                                             _%mentions-id?355033%_
                                             __tmp360392))
                                          '#f
                                          _%expr355070%_)
                                      '#f)
                                  '#f)))
                           (_%__kont359553359554%_
                            (lambda (_%$%g355100355290%_ _%$%g355101355291%_)
                              (if (let ((__tmp360394
                                         (let ((__tmp360395
                                                (lambda (_%$%g355308355311%_
                                                         _%$%g355309355313%_)
                                                  (cons _%$%g355308355311%_
                                                        _%$%g355309355313%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp360395
                                            '()
                                            _%$%g355101355291%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?355033%_
                                     __tmp360394))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call355034%_
                                     _%$%g355100355290%_)))))
                           (_%__kont359557359558%_
                            (lambda (_%$%g355126355197%_ _%$%g355127355198%_)
                              (if (let ((__tmp360396
                                         (let ((__tmp360397
                                                (lambda (_%$%g355215355218%_
                                                         _%$%g355216355220%_)
                                                  (cons _%$%g355215355218%_
                                                        _%$%g355216355220%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp360397
                                            '()
                                            _%$%g355127355198%_))))
                                    (##fast-call
                                     ormap__0
                                     _%mentions-id?355033%_
                                     __tmp360396))
                                  '#f
                                  (let ()
                                    (declare (not safe))
                                    (_%tail-call355034%_
                                     _%$%g355126355197%_)))))
                           (_%__kont359561359562%_ (lambda () '#f)))
                       (let* ((_%__match359654359655%_
                               (lambda (_%$%e355128355159%_
                                        _%$%hd355129355162%_
                                        _%$%tl355130355164%_
                                        _%__splice359559359560%_
                                        _%$%target355131355167%_
                                        _%$%tl355133355169%_
                                        _%$%e355140355172%_
                                        _%$%hd355141355175%_
                                        _%$%tl355142355177%_)
                                 (letrec ((_%$%loop355134355180%_
                                           (lambda (_%$%hd355132355183%_
                                                    _%$%item355138355185%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd355132355183%_))
                                                 (let ((_%$%e355135355187%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd355132355183%_))))
                                                   (let ((_%$%lp-tl355137355192%_
                                                          (##cdr _%$%e355135355187%_))
                                                         (_%$%lp-hd355136355190%_
                                                          (##car _%$%e355135355187%_)))
                                                     (let ((__tmp360398
                                                            (cons _%$%lp-hd355136355190%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%item355138355185%_)))
               (declare (not safe))
               (_%$%loop355134355180%_ _%$%lp-tl355137355192%_ __tmp360398))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%item355139355195%_
                                                        (reverse _%$%item355138355185%_)))
                                                   (_%__kont359557359558%_
                                                    _%$%hd355141355175%_
                                                    _%$%item355139355195%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop355134355180%_
                                      _%$%target355131355167%_
                                      '())))))
                              (_%__match359636359637%_
                               (lambda (_%$%e355128355159%_
                                        _%$%hd355129355162%_
                                        _%$%tl355130355164%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#begin
                                        _%$%hd355129355162%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl355130355164%_))
                                         (if (fx>= (let ()
                                                     (##fast-call
                                                      gx#stx-length
                                                      _%$%tl355130355164%_))
                                                   '1)
                                             (let ((_%__splice359559359560%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#syntax-split-splice->vector
                                                       _%$%tl355130355164%_
                                                       '1))))
                                               (let ((_%$%tl355133355169%_
                                                      (##vector-ref
                                                       _%__splice359559359560%_
                                                       '1))
                                                     (_%$%target355131355167%_
                                                      (##vector-ref
                                                       _%__splice359559359560%_
                                                       '0)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl355133355169%_))
                                                     (let ((_%$%e355140355172%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl355133355169%_))))
                                                       (let ((_%$%tl355142355177%_
                                                              (##cdr _%$%e355140355172%_))
                                                             (_%$%hd355141355175%_
                                                              (##car _%$%e355140355172%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl355142355177%_))
                                                             (_%__match359654359655%_
                                                              _%$%e355128355159%_
                                                              _%$%hd355129355162%_
                                                              _%$%tl355130355164%_
                                                              _%__splice359559359560%_
                                                              _%$%target355131355167%_
                                                              _%$%tl355133355169%_
                                                              _%$%e355140355172%_
                                                              _%$%hd355141355175%_
                                                              _%$%tl355142355177%_)
                                                             (_%__kont359561359562%_))))
                                                     (_%__kont359561359562%_))))
                                             (_%__kont359561359562%_))
                                         (_%__kont359561359562%_))
                                     (_%__kont359561359562%_))))
                              (_%__match359628359629%_
                               (lambda (_%$%e355102355228%_
                                        _%$%hd355103355231%_
                                        _%$%tl355104355233%_
                                        _%$%e355105355236%_
                                        _%$%hd355106355239%_
                                        _%$%tl355107355241%_
                                        _%__splice359555359556%_
                                        _%$%target355108355244%_
                                        _%$%tl355110355246%_)
                                 (letrec ((_%$%loop355111355249%_
                                           (lambda (_%$%hd355109355252%_
                                                    _%$%rhs355115355254%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd355109355252%_))
                                                 (let ((_%$%e355112355256%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd355109355252%_))))
                                                   (let ((_%$%lp-tl355114355261%_
                                                          (##cdr _%$%e355112355256%_))
                                                         (_%$%lp-hd355113355259%_
                                                          (##car _%$%e355112355256%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%lp-hd355113355259%_))
                                                         (let ((_%$%e355117355264%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%lp-hd355113355259%_))))
                   (let ((_%$%tl355119355269%_ (##cdr _%$%e355117355264%_))
                         (_%$%hd355118355267%_ (##car _%$%e355117355264%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%tl355119355269%_))
                         (let ((_%$%e355120355272%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl355119355269%_))))
                           (let ((_%$%tl355122355277%_
                                  (##cdr _%$%e355120355272%_))
                                 (_%$%hd355121355275%_
                                  (##car _%$%e355120355272%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl355122355277%_))
                                 (let ((__tmp360399
                                        (cons _%$%hd355121355275%_
                                              _%$%rhs355115355254%_)))
                                   (declare (not safe))
                                   (_%$%loop355111355249%_
                                    _%$%lp-tl355114355261%_
                                    __tmp360399))
                                 (_%__kont359561359562%_))))
                         (_%__kont359561359562%_))))
                 (_%__kont359561359562%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%rhs355116355280%_
                                                        (reverse _%$%rhs355115355254%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl355107355241%_))
                                                       (let ((_%$%e355123355282%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl355107355241%_))))
                 (let ((_%$%tl355125355287%_ (##cdr _%$%e355123355282%_))
                       (_%$%hd355124355285%_ (##car _%$%e355123355282%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl355125355287%_))
                       (_%__kont359553359554%_
                        _%$%hd355124355285%_
                        _%$%rhs355116355280%_)
                       (_%__kont359561359562%_))))
               (_%__kont359561359562%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop355111355249%_
                                      _%$%target355108355244%_
                                      '())))))
                              (_%__match359612359613%_
                               (lambda (_%$%e355102355228%_
                                        _%$%hd355103355231%_
                                        _%$%tl355104355233%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#let-values
                                        _%$%hd355103355231%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl355104355233%_))
                                         (let ((_%$%e355105355236%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl355104355233%_))))
                                           (let ((_%$%tl355107355241%_
                                                  (##cdr _%$%e355105355236%_))
                                                 (_%$%hd355106355239%_
                                                  (##car _%$%e355105355236%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair/null?
                                                    _%$%hd355106355239%_))
                                                 (let ((_%__splice359555359556%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-split-splice->vector
                                                           _%$%hd355106355239%_
                                                           '0))))
                                                   (let ((_%$%tl355110355246%_
                                                          (##vector-ref
                                                           _%__splice359555359556%_
                                                           '1))
                                                         (_%$%target355108355244%_
                                                          (##vector-ref
                                                           _%__splice359555359556%_
                                                           '0)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl355110355246%_))
                                                         (_%__match359628359629%_
                                                          _%$%e355102355228%_
                                                          _%$%hd355103355231%_
                                                          _%$%tl355104355233%_
                                                          _%$%e355105355236%_
                                                          _%$%hd355106355239%_
                                                          _%$%tl355107355241%_
                                                          _%__splice359555359556%_
                                                          _%$%target355108355244%_
                                                          _%$%tl355110355246%_)
                                                         (_%__kont359561359562%_))))
                                                 (_%__kont359561359562%_))))
                                         (_%__kont359561359562%_))
                                     (_%__match359636359637%_
                                      _%$%e355102355228%_
                                      _%$%hd355103355231%_
                                      _%$%tl355104355233%_))))
                              (_%__match359604359605%_
                               (lambda (_%$%e355079355321%_
                                        _%$%hd355080355324%_
                                        _%$%tl355081355326%_
                                        _%$%e355082355329%_
                                        _%$%hd355083355332%_
                                        _%$%tl355084355334%_
                                        _%$%e355085355337%_
                                        _%$%hd355086355340%_
                                        _%$%tl355087355342%_
                                        _%$%e355088355345%_
                                        _%$%hd355089355348%_
                                        _%$%tl355090355350%_
                                        _%__splice359551359552%_
                                        _%$%target355091355353%_
                                        _%$%tl355093355355%_)
                                 (letrec ((_%$%loop355094355358%_
                                           (lambda (_%$%hd355092355361%_
                                                    _%$%arg355098355363%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd355092355361%_))
                                                 (let ((_%$%e355095355365%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd355092355361%_))))
                                                   (let ((_%$%lp-tl355097355370%_
                                                          (##cdr _%$%e355095355365%_))
                                                         (_%$%lp-hd355096355368%_
                                                          (##car _%$%e355095355365%_)))
                                                     (let ((__tmp360400
                                                            (cons _%$%lp-hd355096355368%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%arg355098355363%_)))
               (declare (not safe))
               (_%$%loop355094355358%_ _%$%lp-tl355097355370%_ __tmp360400))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((_%$%arg355099355373%_
                                                        (reverse _%$%arg355098355363%_)))
                                                   (_%__kont359549359550%_
                                                    _%$%arg355099355373%_
                                                    _%$%hd355089355348%_))))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%loop355094355358%_
                                      _%$%target355091355353%_
                                      '()))))))
                         (if (let ()
                               (##fast-call
                                gx#stx-pair?
                                _%__stx359547359548%_))
                             (let ((_%$%e355079355321%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%__stx359547359548%_))))
                               (let ((_%$%tl355081355326%_
                                      (##cdr _%$%e355079355321%_))
                                     (_%$%hd355080355324%_
                                      (##car _%$%e355079355321%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd355080355324%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#call
                                            _%$%hd355080355324%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl355081355326%_))
                                             (let ((_%$%e355082355329%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl355081355326%_))))
                                               (let ((_%$%tl355084355334%_
                                                      (##cdr _%$%e355082355329%_))
                                                     (_%$%hd355083355332%_
                                                      (##car _%$%e355082355329%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd355083355332%_))
                                                     (let ((_%$%e355085355337%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd355083355332%_))))
                                                       (let ((_%$%tl355087355342%_
                                                              (##cdr _%$%e355085355337%_))
                                                             (_%$%hd355086355340%_
                                                              (##car _%$%e355085355337%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd355086355340%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#ref
                            _%$%hd355086355340%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl355087355342%_))
                             (let ((_%$%e355088355345%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl355087355342%_))))
                               (let ((_%$%tl355090355350%_
                                      (##cdr _%$%e355088355345%_))
                                     (_%$%hd355089355348%_
                                      (##car _%$%e355088355345%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl355090355350%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair/null?
                                            _%$%tl355084355334%_))
                                         (let ((_%__splice359551359552%_
                                                (let ()
                                                  (##fast-call
                                                   gx#syntax-split-splice->vector
                                                   _%$%tl355084355334%_
                                                   '0))))
                                           (let ((_%$%tl355093355355%_
                                                  (##vector-ref
                                                   _%__splice359551359552%_
                                                   '1))
                                                 (_%$%target355091355353%_
                                                  (##vector-ref
                                                   _%__splice359551359552%_
                                                   '0)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl355093355355%_))
                                                 (_%__match359604359605%_
                                                  _%$%e355079355321%_
                                                  _%$%hd355080355324%_
                                                  _%$%tl355081355326%_
                                                  _%$%e355082355329%_
                                                  _%$%hd355083355332%_
                                                  _%$%tl355084355334%_
                                                  _%$%e355085355337%_
                                                  _%$%hd355086355340%_
                                                  _%$%tl355087355342%_
                                                  _%$%e355088355345%_
                                                  _%$%hd355089355348%_
                                                  _%$%tl355090355350%_
                                                  _%__splice359551359552%_
                                                  _%$%target355091355353%_
                                                  _%$%tl355093355355%_)
                                                 (_%__kont359561359562%_))))
                                         (_%__kont359561359562%_))
                                     (_%__kont359561359562%_))))
                             (_%__kont359561359562%_))
                         (_%__kont359561359562%_))
                     (_%__kont359561359562%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont359561359562%_))))
                                             (_%__kont359561359562%_))
                                         (_%__match359612359613%_
                                          _%$%e355079355321%_
                                          _%$%hd355080355324%_
                                          _%$%tl355081355326%_))
                                     (_%__kont359561359562%_))))
                             (_%__kont359561359562%_))))))))
        (if (let ((__tmp360402
                   (lambda (_%block355036%_)
                     (let* ((_%block355047%_ _%block355036%_)
                            (_%exit355059%_
                             (##unchecked-structure-ref
                              _%block355047%_
                              '3
                              '#f
                              '#f))
                            (_%expr355061%_
                             (if (##structure-direct-instance-of?
                                  _%exit355059%_
                                  'gxc#flow-branch::t)
                                 (##unchecked-structure-ref
                                  _%exit355059%_
                                  '1
                                  '#f
                                  '#f)
                                 (##unchecked-structure-ref
                                  _%block355047%_
                                  '2
                                  '#f
                                  '#f)))
                            (_%$e355064%_
                             (if _%edge355032%_
                                 '#f
                                 (and (##structure-direct-instance-of?
                                       _%exit355059%_
                                       'gxc#flow-return::t)
                                      (let ()
                                        (declare (not safe))
                                        (_%tail-call355034%_
                                         _%expr355061%_))))))
                       (if _%$e355064%_
                           (let ((_%call355067%_ _%$e355064%_))
                             (set! _%edge355032%_
                                   (cons _%block355047%_ _%call355067%_))
                             '#t)
                           (not (let ()
                                  (declare (not safe))
                                  (_%mentions-id?355033%_ _%expr355061%_)))))))
                  (__tmp360401
                   (##direct-structure-ref
                    _%graph355028%_
                    '2
                    gxc#flow-graph::t
                    '#f)))
              (##fast-call andmap__0 __tmp360402 __tmp360401))
            _%edge355032%_
            '#f))))
  (define gxc#loop-carried-facts
    (lambda (_%facts354951%_ _%formals354952%_ _%args354953%_)
      (letrec* ((_%varying354955%_
                 (let ((__tmp360403
                        (lambda (_%id354967%_ _%arg354968%_)
                          (if (let* ((_%__stx359657359658%_ _%arg354968%_)
                                     (_%$%g354971354984%_
                                      (lambda ()
                                        (let ()
                                          (declare (not safe))
                                          (gx#raise-syntax-error
                                           '#f
                                           '"Bad syntax; invalid match target"
                                           _%__stx359657359658%_)))))
                                (let ((_%__kont359659359660%_
                                       (lambda (_%$%g354973355012%_)
                                         (let ()
                                           (##fast-call
                                            gxc#compile-free-identifier=?
                                            _%id354967%_
                                            _%$%g354973355012%_))))
                                      (_%__kont359661359662%_ (lambda () '#f)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%__stx359657359658%_))
                                      (let ((_%$%e354974354996%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%__stx359657359658%_))))
                                        (let ((_%$%tl354976355001%_
                                               (##cdr _%$%e354974354996%_))
                                              (_%$%hd354975354999%_
                                               (##car _%$%e354974354996%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#identifier?
                                                 _%$%hd354975354999%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#ref
                                                     _%$%hd354975354999%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl354976355001%_))
                                                      (let ((_%$%e354977355004%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl354976355001%_))))
                                                        (let ((_%$%tl354979355009%_
                                                               (##cdr _%$%e354977355004%_))
                                                              (_%$%hd354978355007%_
                                                               (##car _%$%e354977355004%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl354979355009%_))
                      (_%__kont359659359660%_ _%$%hd354978355007%_)
                      (_%__kont359661359662%_))))
              (_%__kont359661359662%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont359661359662%_))
                                              (_%__kont359661359662%_))))
                                      (_%__kont359661359662%_))))
                              '#f
                              (let ()
                                (##fast-call
                                 gxc#identifier-symbol
                                 _%id354967%_))))))
                   (##fast-call
                    filter-map__1
                    __tmp360403
                    _%formals354952%_
                    _%args354953%_)))
                (_%varies?354958%_
                 (lambda (_%term354962%_)
                   (if (pair? _%term354962%_)
                       (let ((_%$e354964%_
                              (let ((__tmp360404 (##car _%term354962%_)))
                                (declare (not safe))
                                (_%varies?354958%_ __tmp360404))))
                         (if _%$e354964%_
                             _%$e354964%_
                             (let ((__tmp360405 (##cdr _%term354962%_)))
                               (declare (not safe))
                               (_%varies?354958%_ __tmp360405))))
                       (memq _%term354962%_ _%varying354955%_)))))
        (filter (lambda (_%proof354960%_)
                  (not (let ((__tmp360406
                              (##direct-structure-ref
                               _%proof354960%_
                               '1
                               gxc#inference-proof::t
                               '#f)))
                         (declare (not safe))
                         (_%varies?354958%_ __tmp360406))))
                _%facts354951%_))))
  (define gxc#rewrite-loop-checks!__%
    (lambda (_%graph354772%_
             _%baseline354773%_
             _%analysis354774%_
             _%improve354775%_
             _%first354776%_)
      (letrec* ((_%changed?354778%_ '#f))
        (for-each
         (lambda (_%block354780%_)
           (let* ((_%block354791%_ _%block354780%_)
                  (_%exit354803%_
                   (##unchecked-structure-ref _%block354791%_ '3 '#f '#f))
                  (_%test?354805%_
                   (##structure-direct-instance-of?
                    _%exit354803%_
                    'gxc#flow-branch::t))
                  (_%site354810%_
                   (if _%test?354805%_
                       (##direct-structure-ref
                        _%exit354803%_
                        '1
                        gxc#flow-branch::t
                        '#f)
                       (##unchecked-structure-ref _%block354791%_ '2 '#f '#f)))
                  (_%$%before354812354847%_
                   (let* ((_%h354821%_
                           (##direct-structure-ref
                            _%baseline354773%_
                            '1
                            gxc#flow-analysis::t
                            '#f))
                          (_%key354824%_
                           (##unchecked-structure-ref
                            _%block354791%_
                            '1
                            '#f
                            '#f))
                          (_%key354845%_
                           (let ((_%owner354837%_ _%h354821%_)
                                 (_%candidate354839%_ _%key354824%_))
                             _%candidate354839%_)))
                     (##fast-call __hash-get _%h354821%_ _%key354845%_))))
             (if _%$%before354812354847%_
                 (let* ((_%before354850%_ _%$%before354812354847%_)
                        (_%$%after354852354885%_
                         (let* ((_%h354859%_
                                 (##direct-structure-ref
                                  _%analysis354774%_
                                  '1
                                  gxc#flow-analysis::t
                                  '#f))
                                (_%key354862%_
                                 (##unchecked-structure-ref
                                  _%block354791%_
                                  '1
                                  '#f
                                  '#f))
                                (_%key354883%_
                                 (let ((_%owner354875%_ _%h354859%_)
                                       (_%candidate354877%_ _%key354862%_))
                                   _%candidate354877%_)))
                           (##fast-call
                            __hash-get
                            _%h354859%_
                            _%key354883%_))))
                   (if _%$%after354852354885%_
                       (let* ((_%after354888%_ _%$%after354852354885%_)
                              (_%$%replacement354890354892%_
                               (_%improve354775%_
                                _%site354810%_
                                _%test?354805%_
                                _%before354850%_
                                _%after354888%_)))
                         (if _%$%replacement354890354892%_
                             (let ((_%replacement354894%_
                                    _%$%replacement354890354892%_))
                               (if (or (eq? _%first354776%_ _%baseline354773%_)
                                       (_%improve354775%_
                                        _%site354810%_
                                        _%test?354805%_
                                        (let* ((_%h354909%_
                                                (##direct-structure-ref
                                                 _%first354776%_
                                                 '1
                                                 gxc#flow-analysis::t
                                                 '#f))
                                               (_%key354912%_
                                                (##unchecked-structure-ref
                                                 _%block354791%_
                                                 '1
                                                 '#f
                                                 '#f))
                                               (_%key354933%_
                                                (let ((_%owner354925%_
                                                       _%h354909%_)
                                                      (_%candidate354927%_
                                                       _%key354912%_))
                                                  _%candidate354927%_)))
                                          (##fast-call
                                           __hash-get
                                           _%h354909%_
                                           _%key354933%_))
                                        _%after354888%_))
                                   (set! _%changed?354778%_ '#t)
                                   '#!void)
                               (if _%test?354805%_
                                   (##direct-structure-set!
                                    _%exit354803%_
                                    _%replacement354894%_
                                    '1
                                    gxc#flow-branch::t
                                    '#f)
                                   (##unchecked-structure-set!
                                    _%block354791%_
                                    _%replacement354894%_
                                    '2
                                    '#f
                                    '#f)))
                             '#f))
                       '#f))
                 '#f)))
         (##direct-structure-ref _%graph354772%_ '2 gxc#flow-graph::t '#f))
        _%changed?354778%_)))
  (define gxc#rewrite-loop-checks!__0
    (lambda (_%graph354938%_
             _%baseline354939%_
             _%analysis354940%_
             _%improve354941%_)
      (let ((_%first354943%_ _%baseline354939%_))
        (gxc#rewrite-loop-checks!__%
         _%graph354938%_
         _%baseline354939%_
         _%analysis354940%_
         _%improve354941%_
         _%first354943%_))))
  (define gxc#rewrite-loop-checks!
    (lambda (_g360407_
             _g360408_
             _g360409_
             _g360410_
             #!optional
             (_g360411_ '#!missing-argument))
      (cond ((##eq? _g360411_ '#!missing-argument)
             (gxc#rewrite-loop-checks!__0
              _g360407_
              _g360408_
              _g360409_
              _g360410_))
            (else
             (gxc#rewrite-loop-checks!__%
              _g360407_
              _g360408_
              _g360409_
              _g360410_
              _g360411_)))))
  (define gxc#improve-loop-region
    (lambda (_%expr354676%_
             _%before354677%_
             _%after354678%_
             _%transfer354679%_
             _%split354680%_
             _%join354681%_
             _%improve354682%_)
      (let ((_%graph354684%_
             (let () (##fast-call gxc#lower-flow-graph _%expr354676%_))))
        (letrec ((_%analyze354688%_
                  (lambda (_%facts354704%_)
                    (let* ((_%graph354706%_ _%graph354684%_)
                           (_%incoming354709%_ _%facts354704%_)
                           (_%transfer354712%_ _%transfer354679%_)
                           (_%split354715%_ _%split354680%_)
                           (_%join354718%_ _%join354681%_)
                           (_%visit354721%_ '#f)
                           (_%graph354728%_
                            (let ((_%val354725%_ _%graph354706%_))
                              _%val354725%_))
                           (_%incoming354749%_
                            (let ((_%val354739%_ _%incoming354709%_))
                              (if (or (not _%val354739%_)
                                      (let ()
                                        (##fast-call
                                         list-of?__1
                                         true
                                         _%val354739%_)))
                                  _%val354739%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/compiler/optimize-loop
                                       'contract:
                                       '((lambda (val)
                                           (or (not val)
                                               ((lambda (val)
                                                  (and (true val)
                                                       (list-of? true val)))
                                                val)))
                                         val)
                                       'value:
                                       _%val354739%_))
                                    '#!void))))
                           (_%transfer354755%_
                            (let ((_%val354752%_ _%transfer354712%_))
                              (if (procedure? _%val354752%_)
                                  _%val354752%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/compiler/optimize-loop
                                       'contract:
                                       '(procedure? val)
                                       'value:
                                       _%val354752%_))
                                    '#!void))))
                           (_%split354761%_
                            (let ((_%val354758%_ _%split354715%_))
                              (if (procedure? _%val354758%_)
                                  _%val354758%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/compiler/optimize-loop
                                       'contract:
                                       '(procedure? val)
                                       'value:
                                       _%val354758%_))
                                    '#!void))))
                           (_%join354767%_
                            (let ((_%val354764%_ _%join354718%_))
                              (if (procedure? _%val354764%_)
                                  _%val354764%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/compiler/optimize-loop
                                       'contract:
                                       '(procedure? val)
                                       'value:
                                       _%val354764%_))
                                    '#!void)))))
                      (##fast-call
                       gxc#__analyze-flow-graph__%
                       _%graph354728%_
                       _%incoming354749%_
                       _%transfer354755%_
                       _%split354761%_
                       _%join354767%_
                       _%visit354721%_)))))
          (if (gxc#rewrite-loop-checks!__0
               _%graph354684%_
               (let ()
                 (declare (not safe))
                 (_%analyze354688%_ _%before354677%_))
               (let ()
                 (declare (not safe))
                 (_%analyze354688%_ _%after354678%_))
               _%improve354682%_)
              (let* ((_%graph354690%_ _%graph354684%_)
                     (_%graph354697%_
                      (let ((_%val354694%_ _%graph354690%_)) _%val354694%_)))
                (##fast-call gxc#__flow-graph->syntax _%graph354697%_))
              '#f)))))
  (define gxc#loop-operator
    (lambda (_%id354672%_ _%formals354673%_ _%body354674%_)
      (cons '%#letrec-values
            (cons (cons (cons (cons _%id354672%_ '())
                              (cons (cons '%#lambda
                                          (cons _%formals354673%_
                                                (cons _%body354674%_ '())))
                                    '()))
                        '())
                  (cons (cons '%#ref (cons _%id354672%_ '())) '())))))
  (define gxc#install-peeled-worker!
    (lambda (_%edge354642%_
             _%hot354643%_
             _%id354644%_
             _%formals354645%_
             _%args354646%_)
      (let* ((_%fresh354650%_
              (map (lambda (_%_354648%_)
                     (let () (##fast-call gxc#generate-runtime-temporary__0)))
                   (cons _%id354644%_ _%formals354645%_)))
             (_%body354667%_
              (let ((__tmp360413
                     (map cons
                          (cons _%id354644%_ _%formals354645%_)
                          _%fresh354650%_))
                    (__tmp360412
                     (let* ((_%graph354652%_ _%hot354643%_)
                            (_%graph354659%_
                             (let ((_%val354656%_ _%graph354652%_))
                               (if (##structure-direct-instance-of?
                                    _%val354656%_
                                    'gxc#flow-graph::t)
                                   _%val354656%_
                                   (begin
                                     (let ()
                                       (declare (not safe))
                                       (raise-contract-violation-error
                                        '"contract violation"
                                        'context:
                                        'gerbil/compiler/optimize-loop
                                        'contract:
                                        '(flow-graph? val)
                                        'value:
                                        _%val354656%_))
                                     '#!void)))))
                       (##fast-call
                        gxc#__flow-graph->syntax
                        _%graph354659%_))))
                (##fast-call
                 gxc#apply-expression-subst*__%
                 '#f
                 __tmp360413
                 __tmp360412)))
             (_%worker354669%_
              (gxc#loop-operator
               (car _%fresh354650%_)
               (cdr _%fresh354650%_)
               _%body354667%_)))
        (##direct-structure-set!
         _%edge354642%_
         (let ((__tmp360415
                (cons '%#call (cons _%worker354669%_ _%args354646%_)))
               (__tmp360414
                (##direct-structure-ref
                 _%edge354642%_
                 '2
                 gxc#flow-block::t
                 '#f)))
           (##fast-call gxc#xform-wrap-source __tmp360415 __tmp360414))
         '2
         gxc#flow-block::t
         '#f))))
  (define gxc#has-loop-extent?
    (lambda (_%facts354638%_)
      (if _%facts354638%_
          (let ((__tmp360416
                 (lambda (_%p354640%_)
                   (eq? (car (##direct-structure-ref
                              _%p354640%_
                              '1
                              gxc#inference-proof::t
                              '#f))
                        'extent))))
            (##fast-call ormap__0 __tmp360416 _%facts354638%_))
          '#f)))
  (define gxc#loop-index-base
    (lambda (_%i354614%_
             _%init354615%_
             _%stable354616%_
             _%operand354617%_
             _%call354618%_)
      (letrec ((_%record354620%_
                (lambda (_%goal354635%_ _%facts354636%_)
                  (cons (##structure
                         gxc#inference-proof::t
                         _%goal354635%_
                         _%init354615%_
                         '())
                        _%facts354636%_))))
        (let ((_%$e354622%_
               (_%operand354617%_ _%init354615%_ _%stable354616%_)))
          (if _%$e354622%_
              (let* ((_%seed354625%_ _%$e354622%_)
                     (_%base354627%_
                      (let ((__tmp360417
                             (cons 'index-start
                                   (cons _%i354614%_
                                         (cons _%seed354625%_ '())))))
                        (declare (not safe))
                        (_%record354620%_ __tmp360417 _%stable354616%_))))
                (if (let ()
                      (##fast-call gxc#compile-target-fixnum? _%seed354625%_))
                    (let ((__tmp360420
                           (cons (if (< _%seed354625%_ '0)
                                     'negative
                                     'nonnegative)
                                 (cons _%seed354625%_ '())))
                          (__tmp360418
                           (let ((__tmp360419
                                  (cons 'fixnum (cons _%seed354625%_ '()))))
                             (declare (not safe))
                             (_%record354620%_ __tmp360419 _%base354627%_))))
                      (declare (not safe))
                      (_%record354620%_ __tmp360420 __tmp360418))
                    _%base354627%_))
              (let ((_%$e354629%_
                     (_%call354618%_ _%init354615%_ _%stable354616%_)))
                (if _%$e354629%_
                    (let* ((_%term354632%_ _%$e354629%_)
                           (__tmp360421
                            (cons 'index-start-call
                                  (cons _%i354614%_ _%term354632%_))))
                      (declare (not safe))
                      (_%record354620%_ __tmp360421 _%stable354616%_))
                    '())))))))
  (define gxc#__loop-index-invariants
    (lambda (_%formals354466%_
             _%init354467%_
             _%args354468%_
             _%stable354469%_
             _%edge354470%_
             _%rules354471%_
             _%operand354472%_
             _%call354473%_)
      (let ((_%rules354482%_ _%rules354471%_))
        (letrec* ((_%facts354494%_ _%stable354469%_)
                  (_%extents354497%_
                   (let ((__tmp360422
                          (lambda (_%p354570%_)
                            (let* ((_%$%g354571354583%_
                                    (##direct-structure-ref
                                     _%p354570%_
                                     '1
                                     gxc#inference-proof::t
                                     '#f))
                                   (_%$%else354573354591%_ (lambda () '#f))
                                   (_%$%K354575354596%_
                                    (lambda (_%container354594%_)
                                      _%container354594%_)))
                              (if (pair? _%$%g354571354583%_)
                                  (let ((_%$%hd354576354599%_
                                         (##car _%$%g354571354583%_))
                                        (_%$%tl354577354601%_
                                         (##cdr _%$%g354571354583%_)))
                                    (if (##eq? _%$%hd354576354599%_ 'extent)
                                        (if (pair? _%$%tl354577354601%_)
                                            (let ((_%$%hd354578354604%_
                                                   (##car _%$%tl354577354601%_))
                                                  (_%$%tl354579354606%_
                                                   (##cdr _%$%tl354577354601%_)))
                                              (let ((_%container354609%_
                                                     _%$%hd354578354604%_))
                                                (if (pair? _%$%tl354579354606%_)
                                                    (let ((_%$%tl354581354611%_
                                                           (##cdr _%$%tl354579354606%_)))
                                                      (if (null? _%$%tl354581354611%_)
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%K354575354596%_
                                                             _%container354609%_))
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%$%else354573354591%_))))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else354573354591%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else354573354591%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else354573354591%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else354573354591%_)))))))
                     (##fast-call filter-map__0 __tmp360422 _%stable354469%_)))
                  (_%proven?354498%_
                   (lambda (_%in354567%_ _%goal354568%_)
                     (eq? (##direct-structure-ref
                           (let ()
                             (##fast-call
                              gxc#inference-query__0
                              _%rules354482%_
                              _%in354567%_
                              _%goal354568%_))
                           '1
                           gxc#inference-answer::t
                           '#f)
                          'proven)))
                  (_%fact354499%_
                   (lambda (_%goal354564%_ _%site354565%_)
                     (##structure
                      gxc#inference-proof::t
                      _%goal354564%_
                      _%site354565%_
                      '()))))
          (if (gxc#has-loop-extent? _%edge354470%_)
              (for-each
               (lambda (_%formal354501%_ _%init354502%_ _%arg354503%_)
                 (let* ((_%i354505%_
                         (let ()
                           (##fast-call
                            gxc#identifier-symbol
                            _%formal354501%_)))
                        (_%$%g354506354518%_ (_%call354473%_ _%arg354503%_))
                        (_%$%else354508354526%_ (lambda () '#!void))
                        (_%$%K354510354540%_
                         (lambda (_%delta354529%_ _%index354530%_ _%op354531%_)
                           (if (eq? _%index354530%_ _%i354505%_)
                               (let ((_%base354533%_
                                      (gxc#loop-index-base
                                       _%i354505%_
                                       _%init354502%_
                                       _%stable354469%_
                                       _%operand354472%_
                                       _%call354473%_))
                                     (_%step354534%_
                                      (cons (let ((__tmp360423
                                                   (cons 'index-update
                                                         (cons _%i354505%_
                                                               (cons _%op354531%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (cons _%delta354529%_ '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (declare (not safe))
                                              (_%fact354499%_
                                               __tmp360423
                                               _%arg354503%_))
                                            _%edge354470%_)))
                                 (if (and (let ((__tmp360424
                                                 (cons 'index-floor-base
                                                       (cons _%i354505%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?354498%_
                                             _%base354533%_
                                             __tmp360424))
                                          (let ((__tmp360425
                                                 (cons 'index-floor-step
                                                       (cons _%i354505%_
                                                             '()))))
                                            (declare (not safe))
                                            (_%proven?354498%_
                                             _%step354534%_
                                             __tmp360425)))
                                     (set! _%facts354494%_
                                           (cons (let ((__tmp360426
                                                        (cons 'fixnum
                                                              (cons _%i354505%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%fact354499%_
                                                    __tmp360426
                                                    _%formal354501%_))
                                                 (cons (let ((__tmp360427
                                                              (cons 'index-natural
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%i354505%_ '()))))
                 (declare (not safe))
                 (_%fact354499%_ __tmp360427 _%formal354501%_))
               _%facts354494%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (if (let ((__tmp360428
                                                (cons 'index-ceiling-step
                                                      (cons _%i354505%_ '()))))
                                           (declare (not safe))
                                           (_%proven?354498%_
                                            _%step354534%_
                                            __tmp360428))
                                         (for-each
                                          (lambda (_%v354538%_)
                                            (if (let ((__tmp360429
                                                       (cons 'index-ceiling-base
                                                             (cons _%i354505%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons _%v354538%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (declare (not safe))
                                                  (_%proven?354498%_
                                                   _%base354533%_
                                                   __tmp360429))
                                                (set! _%facts354494%_
                                                      (cons (let ((__tmp360430
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons 'fixnum (cons _%i354505%_ '()))))
                      (declare (not safe))
                      (_%fact354499%_ __tmp360430 _%formal354501%_))
                    (cons (let ((__tmp360431
                                 (cons 'before-end
                                       (cons _%v354538%_
                                             (cons _%i354505%_ '())))))
                            (declare (not safe))
                            (_%fact354499%_ __tmp360431 _%formal354501%_))
                          _%facts354494%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#!void))
                                          _%extents354497%_)
                                         '#!void)))
                               '#!void))))
                   (if (pair? _%$%g354506354518%_)
                       (let ((_%$%hd354511354543%_ (##car _%$%g354506354518%_))
                             (_%$%tl354512354545%_
                              (##cdr _%$%g354506354518%_)))
                         (let ((_%op354548%_ _%$%hd354511354543%_))
                           (if (pair? _%$%tl354512354545%_)
                               (let ((_%$%hd354513354550%_
                                      (##car _%$%tl354512354545%_))
                                     (_%$%tl354514354552%_
                                      (##cdr _%$%tl354512354545%_)))
                                 (let ((_%index354555%_ _%$%hd354513354550%_))
                                   (if (pair? _%$%tl354514354552%_)
                                       (let ((_%$%hd354515354557%_
                                              (##car _%$%tl354514354552%_))
                                             (_%$%tl354516354559%_
                                              (##cdr _%$%tl354514354552%_)))
                                         (if (exact-integer?
                                              _%$%hd354515354557%_)
                                             (let ((_%delta354562%_
                                                    _%$%hd354515354557%_))
                                               (if (null? _%$%tl354516354559%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K354510354540%_
                                                      _%delta354562%_
                                                      _%index354555%_
                                                      _%op354548%_))
                                                   '#!void))
                                             '#!void))
                                       '#!void)))
                               '#!void)))
                       '#!void)))
               _%formals354466%_
               _%init354467%_
               _%args354468%_)
              '#!void)
          _%facts354494%_))))
  (define gxc#loop-index-invariants
    (lambda (_%formals354438%_
             _%init354439%_
             _%args354440%_
             _%stable354441%_
             _%edge354442%_
             _%rules354443%_
             _%operand354444%_
             _%call354445%_)
      (let ((_%rules354454%_
             (let ((_g360211_ _%rules354443%_))
               (if (##structure-direct-instance-of? _g360211_ 'HashTable::t)
                   _g360211_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g360211_))))))
        (gxc#__loop-index-invariants
         _%formals354438%_
         _%init354439%_
         _%args354440%_
         _%stable354441%_
         _%edge354442%_
         _%rules354454%_
         _%operand354444%_
         _%call354445%_))))
  (define gxc#specialize-loop-body
    (lambda (_%expr354213%_
             _%id354214%_
             _%formals354215%_
             _%body354216%_
             _%init354217%_
             _%stable354218%_
             _%transfer354219%_
             _%split354220%_
             _%join354221%_
             _%after-args354222%_
             _%improve354223%_
             _%induct354224%_
             _%copy?354225%_
             _%lower354226%_)
      (letrec* ((_%graph354228%_
                 (let () (##fast-call gxc#lower-flow-graph _%body354216%_)))
                (_%analyze354231%_
                 (lambda (_%graph354370%_ _%facts354371%_)
                   (let* ((_%graph354373%_ _%graph354370%_)
                          (_%incoming354376%_ _%facts354371%_)
                          (_%transfer354379%_ _%transfer354219%_)
                          (_%split354382%_ _%split354220%_)
                          (_%join354385%_ _%join354221%_)
                          (_%visit354388%_ '#f)
                          (_%graph354395%_
                           (let ((_%val354392%_ _%graph354373%_))
                             (if (##structure-direct-instance-of?
                                  _%val354392%_
                                  'gxc#flow-graph::t)
                                 _%val354392%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '(flow-graph? val)
                                      'value:
                                      _%val354392%_))
                                   '#!void))))
                          (_%incoming354416%_
                           (let ((_%val354406%_ _%incoming354376%_))
                             (if (or (not _%val354406%_)
                                     (let ()
                                       (##fast-call
                                        list-of?__1
                                        true
                                        _%val354406%_)))
                                 _%val354406%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '((lambda (val)
                                          (or (not val)
                                              ((lambda (val)
                                                 (and (true val)
                                                      (list-of? true val)))
                                               val)))
                                        val)
                                      'value:
                                      _%val354406%_))
                                   '#!void))))
                          (_%transfer354422%_
                           (let ((_%val354419%_ _%transfer354379%_))
                             (if (procedure? _%val354419%_)
                                 _%val354419%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '(procedure? val)
                                      'value:
                                      _%val354419%_))
                                   '#!void))))
                          (_%split354428%_
                           (let ((_%val354425%_ _%split354382%_))
                             (if (procedure? _%val354425%_)
                                 _%val354425%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '(procedure? val)
                                      'value:
                                      _%val354425%_))
                                   '#!void))))
                          (_%join354434%_
                           (let ((_%val354431%_ _%join354385%_))
                             (if (procedure? _%val354431%_)
                                 _%val354431%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/compiler/optimize-loop
                                      'contract:
                                      '(procedure? val)
                                      'value:
                                      _%val354431%_))
                                   '#!void)))))
                     (##fast-call
                      gxc#__analyze-flow-graph__%
                      _%graph354395%_
                      _%incoming354416%_
                      _%transfer354422%_
                      _%split354428%_
                      _%join354434%_
                      _%visit354388%_)))))
        (let ((_%$%_354232354234%_
               (##fx<= (##length
                        (##unchecked-structure-ref _%graph354228%_ '2 '#f '#f))
                       '24)))
          (if _%$%_354232354234%_
              (let* ((_%_354236%_ _%$%_354232354234%_)
                     (_%$%back354237354239%_
                      (gxc#loop-back-edge
                       _%graph354228%_
                       _%id354214%_
                       _%formals354215%_)))
                (if _%$%back354237354239%_
                    (let* ((_%back354241%_ _%$%back354237354239%_)
                           (_%edge354244%_ (##car _%back354241%_))
                           (_%args354246%_
                            (let ((__tmp360432
                                   (let ((__tmp360433 (##cdr _%back354241%_)))
                                     (##fast-call gx#stx-cdr __tmp360433))))
                              (##fast-call gx#stx-cdr __tmp360432)))
                           (_%baseline354248%_
                            (if _%copy?354225%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze354231%_ _%graph354228%_ '()))
                                '#f))
                           (_%initial354250%_
                            (if (and _%baseline354248%_
                                     (null? _%stable354218%_))
                                _%baseline354248%_
                                (let ()
                                  (declare (not safe))
                                  (_%analyze354231%_
                                   _%graph354228%_
                                   _%stable354218%_))))
                           (_%edge-in354292%_
                            (if _%initial354250%_
                                (let* ((_%h354266%_
                                        (##unchecked-structure-ref
                                         _%initial354250%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%key354269%_
                                        (##direct-structure-ref
                                         _%edge354244%_
                                         '1
                                         gxc#flow-block::t
                                         '#f))
                                       (_%key354290%_
                                        (let ((_%owner354282%_ _%h354266%_)
                                              (_%candidate354284%_
                                               _%key354269%_))
                                          _%candidate354284%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h354266%_
                                   _%key354290%_))
                                '#f))
                           (_%edge-facts354294%_
                            (if _%edge-in354292%_
                                (_%after-args354222%_
                                 _%edge-in354292%_
                                 (if _%copy?354225%_
                                     _%args354246%_
                                     (cons (##direct-structure-ref
                                            _%edge354244%_
                                            '2
                                            gxc#flow-block::t
                                            '#f)
                                           '())))
                                '#f))
                           (_%invariants354296%_
                            (_%induct354224%_
                             _%formals354215%_
                             _%init354217%_
                             _%args354246%_
                             _%stable354218%_
                             _%edge-facts354294%_)))
                      (if _%copy?354225%_
                          (let* ((_%first354299%_
                                  (if (eq? _%stable354218%_
                                           _%invariants354296%_)
                                      _%initial354250%_
                                      (let ()
                                        (declare (not safe))
                                        (_%analyze354231%_
                                         _%graph354228%_
                                         _%invariants354296%_))))
                                 (_%in354337%_
                                  (let* ((_%h354311%_
                                          (##unchecked-structure-ref
                                           _%first354299%_
                                           '1
                                           '#f
                                           '#f))
                                         (_%key354314%_
                                          (##direct-structure-ref
                                           _%edge354244%_
                                           '1
                                           gxc#flow-block::t
                                           '#f))
                                         (_%key354335%_
                                          (let ((_%owner354327%_ _%h354311%_)
                                                (_%candidate354329%_
                                                 _%key354314%_))
                                            _%candidate354329%_)))
                                    (##fast-call
                                     __hash-get
                                     _%h354311%_
                                     _%key354335%_)))
                                 (_%facts354340%_
                                  (if _%in354337%_
                                      (gxc#loop-carried-facts
                                       (_%after-args354222%_
                                        _%in354337%_
                                        _%args354246%_)
                                       _%formals354215%_
                                       _%args354246%_)
                                      '#f))
                                 (_%hot354342%_
                                  (if (pair? _%facts354340%_)
                                      (let ()
                                        (##fast-call
                                         gxc#lower-flow-graph
                                         _%body354216%_))
                                      '#f))
                                 (_%peel?354344%_
                                  (if _%hot354342%_
                                      (gxc#rewrite-loop-checks!__%
                                       _%hot354342%_
                                       _%baseline354248%_
                                       (let ()
                                         (declare (not safe))
                                         (_%analyze354231%_
                                          _%hot354342%_
                                          _%facts354340%_))
                                       _%improve354223%_
                                       _%first354299%_)
                                      '#f))
                                 (_%entry-changed?354346%_
                                  (if (pair? _%invariants354296%_)
                                      (gxc#rewrite-loop-checks!__0
                                       _%graph354228%_
                                       _%baseline354248%_
                                       _%first354299%_
                                       _%improve354223%_)
                                      '#f)))
                            (if _%peel?354344%_
                                (gxc#install-peeled-worker!
                                 _%edge354244%_
                                 _%hot354342%_
                                 _%id354214%_
                                 _%formals354215%_
                                 _%args354246%_)
                                '#!void)
                            (if (or _%peel?354344%_ _%entry-changed?354346%_)
                                (_%lower354226%_
                                 (let ((__tmp360434
                                        (cons '%#call
                                              (cons (gxc#loop-operator
                                                     _%id354214%_
                                                     _%formals354215%_
                                                     (let* ((_%graph354352%_
                                                             _%graph354228%_)
                                                            (_%graph354359%_
                                                             (let ((_%val354356%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%graph354352%_))
                       _%val354356%_)))
               (##fast-call gxc#__flow-graph->syntax _%graph354359%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%init354217%_))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp360434
                                    _%expr354213%_))
                                 '#f)
                                '#f))
                          (if (eq? _%stable354218%_ _%invariants354296%_)
                              '#f
                              (_%lower354226%_
                               _%expr354213%_
                               _%invariants354296%_))))
                    '#f))
              '#f)))))
  (define gxc#__peel-proof-loop
    (lambda (_%expr353714%_
             _%entry-facts353715%_
             _%transfer353716%_
             _%split353717%_
             _%join353718%_
             _%after-args353719%_
             _%improve353720%_
             _%rules353721%_
             _%operand353722%_
             _%call353723%_
             _%lower353724%_)
      (let* ((_%rules353733%_ _%rules353721%_)
             (_%__stx359683359684%_ _%expr353714%_)
             (_%$%g353746353817%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx359683359684%_)))))
        (let ((_%__kont359685359686%_
               (lambda (_%$%g353748353985%_
                        _%$%g353749353986%_
                        _%$%g353750353987%_
                        _%$%g353751353988%_
                        _%$%g353752353989%_)
                 (let* ((_%formals354066%_
                         (let ((__tmp360435
                                (lambda (_%$%g354058354061%_
                                         _%$%g354059354063%_)
                                  (cons _%$%g354058354061%_
                                        _%$%g354059354063%_))))
                           (##fast-call
                            foldr__0
                            __tmp360435
                            '()
                            _%$%g353751353988%_)))
                        (_%init354075%_
                         (let ((__tmp360436
                                (lambda (_%$%g354067354070%_
                                         _%$%g354068354072%_)
                                  (cons _%$%g354067354070%_
                                        _%$%g354068354072%_))))
                           (##fast-call
                            foldr__0
                            __tmp360436
                            '()
                            _%$%g353748353985%_)))
                        (_%copy?354077%_
                         (not (gxc#apply-loop-copy-barrier
                               _%$%g353750353987%_)))
                        (_%indexed?354079%_
                         (gxc#has-loop-extent? _%entry-facts353715%_)))
                   (if (or _%copy?354077%_
                           _%indexed?354079%_
                           (eq? (let ()
                                  (##fast-call
                                   gxc#stx-car-e
                                   _%$%g353750353987%_))
                                '%#if))
                       (let* ((_%stable354088%_
                               (if (pair? _%entry-facts353715%_)
                                   (_%after-args353719%_
                                    _%entry-facts353715%_
                                    (cons _%$%g353750353987%_ _%init354075%_))
                                   '()))
                              (_%related354141%_
                               (if _%indexed?354079%_
                                   (if (pair? _%formals354066%_)
                                       (if (pair? (##cdr _%formals354066%_))
                                           (let ((_%edges354090%_ '()))
                                             (letrec ((_%record354092%_
                                                       (lambda (_%args354138%_
                                                                _%_354139%_)
                                                         (set! _%edges354090%_
                                                               (cons _%args354138%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%edges354090%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (if (let* ((_%stx354094%_
                                                           _%$%g353750353987%_)
                                                          (_%id354097%_
                                                           _%$%g353752353989%_)
                                                          (_%record354100%_
                                                           _%record354092%_)
                                                          (_%record354107%_
                                                           (let ((_%val354104%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%record354100%_))
                     _%val354104%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (gxc#__find-loop-uses__%
                                                      '#f
                                                      _%id354097%_
                                                      _%record354107%_
                                                      _%stx354094%_))
                                                   '#f
                                                   (gxc#loop-index-relations
                                                    _%formals354066%_
                                                    _%init354075%_
                                                    _%edges354090%_
                                                    (let* ((_%rules354124%_
                                                            _%rules353733%_)
                                                           (_%rules354128%_
                                                            _%rules354124%_))
                                                      (gxc#__loop-index-sums
                                                       _%rules354128%_))
                                                    (lambda (_%$%g354133354135%_)
                                                      (_%operand353722%_
                                                       _%$%g354133354135%_
                                                       _%stable354088%_))
                                                    _%call353723%_))))
                                           '#f)
                                       '#f)
                                   '#f))
                              (_%facts354143%_
                               (if _%related354141%_
                                   (append _%related354141%_ _%stable354088%_)
                                   _%stable354088%_))
                              (_%$e354207%_
                               (if (or _%copy?354077%_ (not _%related354141%_))
                                   (gxc#specialize-loop-body
                                    _%expr353714%_
                                    _%$%g353752353989%_
                                    _%formals354066%_
                                    _%$%g353750353987%_
                                    _%init354075%_
                                    _%facts354143%_
                                    _%transfer353716%_
                                    _%split353717%_
                                    _%join353718%_
                                    _%after-args353719%_
                                    _%improve353720%_
                                    (lambda (_%$%g354148354154%_
                                             _%$%g354149354156%_
                                             _%$%g354150354158%_
                                             _%$%g354151354160%_
                                             _%$%g354152354162%_)
                                      (let* ((_%formals354165%_
                                              _%$%g354148354154%_)
                                             (_%init354168%_
                                              _%$%g354149354156%_)
                                             (_%args354171%_
                                              _%$%g354150354158%_)
                                             (_%stable354174%_
                                              _%$%g354151354160%_)
                                             (_%edge354177%_
                                              _%$%g354152354162%_)
                                             (_%rules354180%_ _%rules353733%_)
                                             (_%operand354183%_
                                              _%operand353722%_)
                                             (_%call354186%_ _%call353723%_)
                                             (_%rules354190%_ _%rules354180%_))
                                        (gxc#__loop-index-invariants
                                         _%formals354165%_
                                         _%init354168%_
                                         _%args354171%_
                                         _%stable354174%_
                                         _%edge354177%_
                                         _%rules354190%_
                                         _%operand354183%_
                                         _%call354186%_)))
                                    _%copy?354077%_
                                    _%lower353724%_)
                                   '#f)))
                         (if _%$e354207%_
                             _%$e354207%_
                             (if _%related354141%_
                                 (_%lower353724%_
                                  _%expr353714%_
                                  _%facts354143%_)
                                 '#f)))
                       '#f))))
              (_%__kont359691359692%_ (lambda () '#f)))
          (let ((_%__match359774359775%_
                 (lambda (_%$%e353753353829%_
                          _%$%hd353754353832%_
                          _%$%tl353755353834%_
                          _%$%e353756353837%_
                          _%$%hd353757353840%_
                          _%$%tl353758353842%_
                          _%$%e353759353845%_
                          _%$%hd353760353848%_
                          _%$%tl353761353850%_
                          _%$%e353762353853%_
                          _%$%hd353763353856%_
                          _%$%tl353764353858%_
                          _%$%e353765353861%_
                          _%$%hd353766353864%_
                          _%$%tl353767353866%_
                          _%$%e353768353869%_
                          _%$%hd353769353872%_
                          _%$%tl353770353874%_
                          _%$%e353771353877%_
                          _%$%hd353772353880%_
                          _%$%tl353773353882%_
                          _%$%e353774353885%_
                          _%$%hd353775353888%_
                          _%$%tl353776353890%_
                          _%$%e353777353893%_
                          _%$%hd353778353896%_
                          _%$%tl353779353898%_
                          _%$%e353780353901%_
                          _%$%hd353781353904%_
                          _%$%tl353782353906%_
                          _%__splice359687359688%_
                          _%$%target353783353909%_
                          _%$%tl353785353911%_)
                   (letrec ((_%$%loop353786353914%_
                             (lambda (_%$%hd353784353917%_
                                      _%$%formal353790353919%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd353784353917%_))
                                   (let ((_%$%e353787353921%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd353784353917%_))))
                                     (let ((_%$%lp-tl353789353926%_
                                            (##cdr _%$%e353787353921%_))
                                           (_%$%lp-hd353788353924%_
                                            (##car _%$%e353787353921%_)))
                                       (let ((__tmp360437
                                              (cons _%$%lp-hd353788353924%_
                                                    _%$%formal353790353919%_)))
                                         (declare (not safe))
                                         (_%$%loop353786353914%_
                                          _%$%lp-tl353789353926%_
                                          __tmp360437))))
                                   (let ((_%$%formal353791353929%_
                                          (reverse _%$%formal353790353919%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl353782353906%_))
                                         (let ((_%$%e353792353931%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl353782353906%_))))
                                           (let ((_%$%tl353794353936%_
                                                  (##cdr _%$%e353792353931%_))
                                                 (_%$%hd353793353934%_
                                                  (##car _%$%e353792353931%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl353794353936%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl353776353890%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl353767353866%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl353764353858%_))
                                                             (let ((_%$%e353795353939%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl353764353858%_))))
                       (let ((_%$%tl353797353944%_ (##cdr _%$%e353795353939%_))
                             (_%$%hd353796353942%_
                              (##car _%$%e353795353939%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd353796353942%_))
                             (let ((_%$%e353798353947%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd353796353942%_))))
                               (let ((_%$%tl353800353952%_
                                      (##cdr _%$%e353798353947%_))
                                     (_%$%hd353799353950%_
                                      (##car _%$%e353798353947%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd353799353950%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd353799353950%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl353800353952%_))
                                             (let ((_%$%e353801353955%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl353800353952%_))))
                                               (let ((_%$%tl353803353960%_
                                                      (##cdr _%$%e353801353955%_))
                                                     (_%$%hd353802353958%_
                                                      (##car _%$%e353801353955%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl353803353960%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl353797353944%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl353758353842%_))
                                                             (let ((_%__splice359689359690%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl353758353842%_
                               '0))))
                       (let ((_%$%tl353806353965%_
                              (##vector-ref _%__splice359689359690%_ '1))
                             (_%$%target353804353963%_
                              (##vector-ref _%__splice359689359690%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl353806353965%_))
                             (letrec ((_%$%loop353807353968%_
                                       (lambda (_%$%hd353805353971%_
                                                _%$%init353811353973%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd353805353971%_))
                                             (let ((_%$%e353808353975%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd353805353971%_))))
                                               (let ((_%$%lp-tl353810353980%_
                                                      (##cdr _%$%e353808353975%_))
                                                     (_%$%lp-hd353809353978%_
                                                      (##car _%$%e353808353975%_)))
                                                 (let ((__tmp360438
                                                        (cons _%$%lp-hd353809353978%_
                                                              _%$%init353811353973%_)))
                                                   (declare (not safe))
                                                   (_%$%loop353807353968%_
                                                    _%$%lp-tl353810353980%_
                                                    __tmp360438))))
                                             (let ((_%$%init353812353983%_
                                                    (reverse _%$%init353811353973%_)))
                                               (let ((_%$%g353748353985%_
                                                      _%$%init353812353983%_)
                                                     (_%$%g353749353986%_
                                                      _%$%hd353802353958%_)
                                                     (_%$%g353750353987%_
                                                      _%$%hd353793353934%_)
                                                     (_%$%g353751353988%_
                                                      _%$%formal353791353929%_)
                                                     (_%$%g353752353989%_
                                                      _%$%hd353772353880%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g353752353989%_
                                                             _%$%g353749353986%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g353752353989%_))
                      '#f
                      (and (##fx= (length (let ((__tmp360439
                                                 (lambda (_%$%g354037354040%_
                                                          _%$%g354038354042%_)
                                                   (cons _%$%g354037354040%_
                                                         _%$%g354038354042%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp360439
                                             '()
                                             _%$%g353751353988%_)))
                                  (length (let ((__tmp360440
                                                 (lambda (_%$%g354044354047%_
                                                          _%$%g354045354049%_)
                                                   (cons _%$%g354044354047%_
                                                         _%$%g354045354049%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp360440
                                             '()
                                             _%$%g353748353985%_))))
                           (not (let ((__tmp360441
                                       (let ((__tmp360442
                                              (lambda (_%$%g354051354054%_
                                                       _%$%g354052354056%_)
                                                (cons _%$%g354051354054%_
                                                      _%$%g354052354056%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp360442
                                          '()
                                          _%$%g353751353988%_))))
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   __tmp360441))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont359685359686%_
                                                      _%$%g353748353985%_
                                                      _%$%g353749353986%_
                                                      _%$%g353750353987%_
                                                      _%$%g353751353988%_
                                                      _%$%g353752353989%_)
                                                     (_%__kont359691359692%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop353807353968%_
                                  _%$%target353804353963%_
                                  '())))
                             (_%__kont359691359692%_))))
                     (_%__kont359691359692%_))
                 (_%__kont359691359692%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont359691359692%_))))
                                             (_%__kont359691359692%_))
                                         (_%__kont359691359692%_))
                                     (_%__kont359691359692%_))))
                             (_%__kont359691359692%_))))
                     (_%__kont359691359692%_))
                 (_%__kont359691359692%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont359691359692%_))
                                                 (_%__kont359691359692%_))))
                                         (_%__kont359691359692%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop353786353914%_
                        _%$%target353783353909%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx359683359684%_))
                (let ((_%$%e353753353829%_
                       (let () (##fast-call gx#stx-e _%__stx359683359684%_))))
                  (let ((_%$%tl353755353834%_ (##cdr _%$%e353753353829%_))
                        (_%$%hd353754353832%_ (##car _%$%e353753353829%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd353754353832%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd353754353832%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl353755353834%_))
                                (let ((_%$%e353756353837%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl353755353834%_))))
                                  (let ((_%$%tl353758353842%_
                                         (##cdr _%$%e353756353837%_))
                                        (_%$%hd353757353840%_
                                         (##car _%$%e353756353837%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd353757353840%_))
                                        (let ((_%$%e353759353845%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd353757353840%_))))
                                          (let ((_%$%tl353761353850%_
                                                 (##cdr _%$%e353759353845%_))
                                                (_%$%hd353760353848%_
                                                 (##car _%$%e353759353845%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd353760353848%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd353760353848%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl353761353850%_))
                                                        (let ((_%$%e353762353853%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl353761353850%_))))
                  (let ((_%$%tl353764353858%_ (##cdr _%$%e353762353853%_))
                        (_%$%hd353763353856%_ (##car _%$%e353762353853%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd353763353856%_))
                        (let ((_%$%e353765353861%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd353763353856%_))))
                          (let ((_%$%tl353767353866%_
                                 (##cdr _%$%e353765353861%_))
                                (_%$%hd353766353864%_
                                 (##car _%$%e353765353861%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd353766353864%_))
                                (let ((_%$%e353768353869%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd353766353864%_))))
                                  (let ((_%$%tl353770353874%_
                                         (##cdr _%$%e353768353869%_))
                                        (_%$%hd353769353872%_
                                         (##car _%$%e353768353869%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd353769353872%_))
                                        (let ((_%$%e353771353877%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd353769353872%_))))
                                          (let ((_%$%tl353773353882%_
                                                 (##cdr _%$%e353771353877%_))
                                                (_%$%hd353772353880%_
                                                 (##car _%$%e353771353877%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl353773353882%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl353770353874%_))
                                                    (let ((_%$%e353774353885%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl353770353874%_))))
                                                      (let ((_%$%tl353776353890%_
                                                             (##cdr _%$%e353774353885%_))
                                                            (_%$%hd353775353888%_
                                                             (##car _%$%e353774353885%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd353775353888%_))
                                                            (let ((_%$%e353777353893%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd353775353888%_))))
                      (let ((_%$%tl353779353898%_ (##cdr _%$%e353777353893%_))
                            (_%$%hd353778353896%_ (##car _%$%e353777353893%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd353778353896%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd353778353896%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl353779353898%_))
                                    (let ((_%$%e353780353901%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl353779353898%_))))
                                      (let ((_%$%tl353782353906%_
                                             (##cdr _%$%e353780353901%_))
                                            (_%$%hd353781353904%_
                                             (##car _%$%e353780353901%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd353781353904%_))
                                            (let ((_%__splice359687359688%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd353781353904%_
                                                      '0))))
                                              (let ((_%$%tl353785353911%_
                                                     (##vector-ref
                                                      _%__splice359687359688%_
                                                      '1))
                                                    (_%$%target353783353909%_
                                                     (##vector-ref
                                                      _%__splice359687359688%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl353785353911%_))
                                                    (_%__match359774359775%_
                                                     _%$%e353753353829%_
                                                     _%$%hd353754353832%_
                                                     _%$%tl353755353834%_
                                                     _%$%e353756353837%_
                                                     _%$%hd353757353840%_
                                                     _%$%tl353758353842%_
                                                     _%$%e353759353845%_
                                                     _%$%hd353760353848%_
                                                     _%$%tl353761353850%_
                                                     _%$%e353762353853%_
                                                     _%$%hd353763353856%_
                                                     _%$%tl353764353858%_
                                                     _%$%e353765353861%_
                                                     _%$%hd353766353864%_
                                                     _%$%tl353767353866%_
                                                     _%$%e353768353869%_
                                                     _%$%hd353769353872%_
                                                     _%$%tl353770353874%_
                                                     _%$%e353771353877%_
                                                     _%$%hd353772353880%_
                                                     _%$%tl353773353882%_
                                                     _%$%e353774353885%_
                                                     _%$%hd353775353888%_
                                                     _%$%tl353776353890%_
                                                     _%$%e353777353893%_
                                                     _%$%hd353778353896%_
                                                     _%$%tl353779353898%_
                                                     _%$%e353780353901%_
                                                     _%$%hd353781353904%_
                                                     _%$%tl353782353906%_
                                                     _%__splice359687359688%_
                                                     _%$%target353783353909%_
                                                     _%$%tl353785353911%_)
                                                    (_%__kont359691359692%_))))
                                            (_%__kont359691359692%_))))
                                    (_%__kont359691359692%_))
                                (_%__kont359691359692%_))
                            (_%__kont359691359692%_))))
                    (_%__kont359691359692%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont359691359692%_))
                                                (_%__kont359691359692%_))))
                                        (_%__kont359691359692%_))))
                                (_%__kont359691359692%_))))
                        (_%__kont359691359692%_))))
                (_%__kont359691359692%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont359691359692%_))
                                                (_%__kont359691359692%_))))
                                        (_%__kont359691359692%_))))
                                (_%__kont359691359692%_))
                            (_%__kont359691359692%_))
                        (_%__kont359691359692%_))))
                (_%__kont359691359692%_)))))))
  (define gxc#peel-proof-loop
    (lambda (_%expr353683%_
             _%entry-facts353684%_
             _%transfer353685%_
             _%split353686%_
             _%join353687%_
             _%after-args353688%_
             _%improve353689%_
             _%rules353690%_
             _%operand353691%_
             _%call353692%_
             _%lower353693%_)
      (let ((_%rules353702%_
             (let ((_g360212_ _%rules353690%_))
               (if (##structure-direct-instance-of? _g360212_ 'HashTable::t)
                   _g360212_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g360212_))))))
        (gxc#__peel-proof-loop
         _%expr353683%_
         _%entry-facts353684%_
         _%transfer353685%_
         _%split353686%_
         _%join353687%_
         _%after-args353688%_
         _%improve353689%_
         _%rules353702%_
         _%operand353691%_
         _%call353692%_
         _%lower353693%_))))
  (define gxc#::spine-builder::t
    (let ((__tmp360443 (list gxc#::false::t)))
      (##fast-call
       make-class-type
       'gxc#::spine-builder::t
       '::spine-builder
       __tmp360443
       '(loop acc
              position
              arity
              seed
              family
              element-type
              helpers
              protected
              result)
       '()
       '#f)))
  (define gxc#::spine-builder?
    (let () (##fast-call __make-class-predicate gxc#::spine-builder::t)))
  (define gxc#::spine-builder-loop
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'loop)))
  (define gxc#::spine-builder-acc
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'acc)))
  (define gxc#::spine-builder-position
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'position)))
  (define gxc#::spine-builder-arity
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'arity)))
  (define gxc#::spine-builder-seed
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'seed)))
  (define gxc#::spine-builder-family
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'family)))
  (define gxc#::spine-builder-element-type
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#::spine-builder-helpers
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#::spine-builder-protected
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::spine-builder::t
       'protected)))
  (define gxc#::spine-builder-result
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::spine-builder::t 'result)))
  (define gxc#::spine-builder-loop-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'loop)))
  (define gxc#::spine-builder-acc-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'acc)))
  (define gxc#::spine-builder-position-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'position)))
  (define gxc#::spine-builder-arity-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'arity)))
  (define gxc#::spine-builder-seed-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'seed)))
  (define gxc#::spine-builder-family-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'family)))
  (define gxc#::spine-builder-unchecked-element-type-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#::spine-builder-helpers-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'helpers)))
  (define gxc#::spine-builder-protected-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::spine-builder::t
       'protected)))
  (define gxc#::spine-builder-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::spine-builder::t 'result)))
  (define gxc#&::spine-builder-loop
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'loop)))
  (define gxc#&::spine-builder-acc
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'acc)))
  (define gxc#&::spine-builder-position
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'position)))
  (define gxc#&::spine-builder-arity
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'arity)))
  (define gxc#&::spine-builder-seed
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'seed)))
  (define gxc#&::spine-builder-family
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'family)))
  (define gxc#&::spine-builder-element-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#&::spine-builder-helpers
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#&::spine-builder-protected
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'protected)))
  (define gxc#&::spine-builder-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::spine-builder::t
       'result)))
  (define gxc#&::spine-builder-loop-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'loop)))
  (define gxc#&::spine-builder-acc-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'acc)))
  (define gxc#&::spine-builder-position-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'position)))
  (define gxc#&::spine-builder-arity-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'arity)))
  (define gxc#&::spine-builder-seed-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'seed)))
  (define gxc#&::spine-builder-family-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'family)))
  (define gxc#&::spine-builder-unchecked-element-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'element-type)))
  (define gxc#&::spine-builder-helpers-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'helpers)))
  (define gxc#&::spine-builder-protected-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'protected)))
  (define gxc#&::spine-builder-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::spine-builder::t
       'result)))
  (define gxc#__make-::spine-builder__%
    (lambda (_%@@keywords353599%_
             _%$%loop353587353600%_
             _%$%acc353588353602%_
             _%$%position353589353604%_
             _%$%arity353590353606%_
             _%$%seed353591353608%_
             _%$%family353592353610%_
             _%$%element-type353593353612%_
             _%$%helpers353594353614%_
             _%$%protected353595353616%_
             _%$%result353596353618%_)
      (let* ((_%loop353621%_
              (if (eq? _%$%loop353587353600%_ absent-value)
                  '#f
                  _%$%loop353587353600%_))
             (_%acc353623%_
              (if (eq? _%$%acc353588353602%_ absent-value)
                  '#f
                  _%$%acc353588353602%_))
             (_%position353625%_
              (if (eq? _%$%position353589353604%_ absent-value)
                  '#f
                  _%$%position353589353604%_))
             (_%arity353627%_
              (if (eq? _%$%arity353590353606%_ absent-value)
                  '#f
                  _%$%arity353590353606%_))
             (_%seed353629%_
              (if (eq? _%$%seed353591353608%_ absent-value)
                  '#f
                  _%$%seed353591353608%_))
             (_%family353631%_
              (if (eq? _%$%family353592353610%_ absent-value)
                  '#f
                  _%$%family353592353610%_))
             (_%element-type353633%_
              (if (eq? _%$%element-type353593353612%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type353593353612%_))
             (_%helpers353635%_
              (if (eq? _%$%helpers353594353614%_ absent-value)
                  '()
                  _%$%helpers353594353614%_))
             (_%protected353637%_
              (if (eq? _%$%protected353595353616%_ absent-value)
                  '()
                  _%$%protected353595353616%_))
             (_%result353639%_
              (if (eq? _%$%result353596353618%_ absent-value)
                  '#f
                  _%$%result353596353618%_))
             (_%element-type353658%_ _%element-type353633%_))
        (##structure
         gxc#::spine-builder::t
         _%loop353621%_
         _%acc353623%_
         _%position353625%_
         _%arity353627%_
         _%seed353629%_
         _%family353631%_
         _%element-type353658%_
         _%helpers353635%_
         _%protected353637%_
         _%result353639%_))))
  (define gxc#__make-::spine-builder__@
    (letrec ((_g360454_
              (lambda (_g360455_
                       #!optional
                       (_g360457_ '#!missing-argument)
                       #!rest
                       _g360456_)
                (if (##vector? _g360455_)
                    (let _g360458_ ((_g360460_ _g360457_) (_g360461_ #f))
                      (cond ((##not (##pair? _g360460_))
                             (##apply gxc#__make-::spine-builder__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g360457_))
                            ((##keyword? (##car _g360460_))
                             (let _g360459_ ((_g360460_ _g360460_)
                                             (_g360444_ absent-value)
                                             (_g360445_ absent-value)
                                             (_g360446_ absent-value)
                                             (_g360447_ absent-value)
                                             (_g360448_ absent-value)
                                             (_g360449_ absent-value)
                                             (_g360450_ absent-value)
                                             (_g360451_ absent-value)
                                             (_g360452_ absent-value)
                                             (_g360453_ absent-value))
                               (if (##pair? _g360460_)
                                   (let ((_g360462_ (##car _g360460_))
                                         (_g360463_ (##cdr _g360460_)))
                                     (cond ((##not (##pair? _g360463_))
                                            (##apply keyword-dispatch
                                                     _g360455_
                                                     _g360454_
                                                     _g360457_))
                                           ((and (##eq? _g360462_ 'loop:)
                                                 (##eq? _g360444_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             (##car _g360463_)
                                             _g360445_
                                             _g360446_
                                             _g360447_
                                             _g360448_
                                             _g360449_
                                             _g360450_
                                             _g360451_
                                             _g360452_
                                             _g360453_))
                                           ((and (##eq? _g360462_ 'acc:)
                                                 (##eq? _g360445_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             (##car _g360463_)
                                             _g360446_
                                             _g360447_
                                             _g360448_
                                             _g360449_
                                             _g360450_
                                             _g360451_
                                             _g360452_
                                             _g360453_))
                                           ((and (##eq? _g360462_ 'position:)
                                                 (##eq? _g360446_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             _g360445_
                                             (##car _g360463_)
                                             _g360447_
                                             _g360448_
                                             _g360449_
                                             _g360450_
                                             _g360451_
                                             _g360452_
                                             _g360453_))
                                           ((and (##eq? _g360462_ 'arity:)
                                                 (##eq? _g360447_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             _g360445_
                                             _g360446_
                                             (##car _g360463_)
                                             _g360448_
                                             _g360449_
                                             _g360450_
                                             _g360451_
                                             _g360452_
                                             _g360453_))
                                           ((and (##eq? _g360462_ 'seed:)
                                                 (##eq? _g360448_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             _g360445_
                                             _g360446_
                                             _g360447_
                                             (##car _g360463_)
                                             _g360449_
                                             _g360450_
                                             _g360451_
                                             _g360452_
                                             _g360453_))
                                           ((and (##eq? _g360462_ 'family:)
                                                 (##eq? _g360449_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             _g360445_
                                             _g360446_
                                             _g360447_
                                             _g360448_
                                             (##car _g360463_)
                                             _g360450_
                                             _g360451_
                                             _g360452_
                                             _g360453_))
                                           ((and (##eq? _g360462_
                                                        'element-type:)
                                                 (##eq? _g360450_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             _g360445_
                                             _g360446_
                                             _g360447_
                                             _g360448_
                                             _g360449_
                                             (##car _g360463_)
                                             _g360451_
                                             _g360452_
                                             _g360453_))
                                           ((and (##eq? _g360462_ 'helpers:)
                                                 (##eq? _g360451_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             _g360445_
                                             _g360446_
                                             _g360447_
                                             _g360448_
                                             _g360449_
                                             _g360450_
                                             (##car _g360463_)
                                             _g360452_
                                             _g360453_))
                                           ((and (##eq? _g360462_ 'protected:)
                                                 (##eq? _g360452_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             _g360445_
                                             _g360446_
                                             _g360447_
                                             _g360448_
                                             _g360449_
                                             _g360450_
                                             _g360451_
                                             (##car _g360463_)
                                             _g360453_))
                                           ((and (##eq? _g360462_ 'result:)
                                                 (##eq? _g360453_
                                                        absent-value))
                                            (_g360459_
                                             (##cdr _g360463_)
                                             _g360444_
                                             _g360445_
                                             _g360446_
                                             _g360447_
                                             _g360448_
                                             _g360449_
                                             _g360450_
                                             _g360451_
                                             _g360452_
                                             (##car _g360463_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360455_
                                                     _g360454_
                                                     _g360457_))))
                                   (if _g360461_
                                       (begin
                                         (##set-cdr! _g360461_ '())
                                         (##apply gxc#__make-::spine-builder__%
                                                  #f
                                                  _g360444_
                                                  _g360445_
                                                  _g360446_
                                                  _g360447_
                                                  _g360448_
                                                  _g360449_
                                                  _g360450_
                                                  _g360451_
                                                  _g360452_
                                                  _g360453_
                                                  _g360457_))
                                       (gxc#__make-::spine-builder__%
                                        #f
                                        _g360444_
                                        _g360445_
                                        _g360446_
                                        _g360447_
                                        _g360448_
                                        _g360449_
                                        _g360450_
                                        _g360451_
                                        _g360452_
                                        _g360453_)))))
                            ((or (##eq? (##car _g360460_) '#!key)
                                 (##eq? (##car _g360460_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360455_
                                      _g360454_
                                      _g360457_))
                            (else (_g360458_ (##cdr _g360460_) _g360460_))))
                    (##apply gxc#__make-::spine-builder__%
                             _g360455_
                             (symbolic-table-ref _g360455_ 'loop: absent-value)
                             (symbolic-table-ref _g360455_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g360455_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g360455_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g360455_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g360455_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g360455_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g360455_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g360455_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g360455_
                              'result:
                              absent-value)
                             (if (##eq? _g360457_ '#!missing-argument)
                                 _g360456_
                                 (##cons _g360457_ _g360456_)))))))
      _g360454_))
  (define gxc#__make-::spine-builder
    (lambda _%$%args353597353680%_
      (gxc#__make-::spine-builder__@
       '#(#f
          #f
          #f
          #f
          #f
          #f
          protected:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          family:
          #f
          #f
          #f
          #f
          #f
          #f
          acc:
          #f
          helpers:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          loop:
          #f
          #f
          #f
          result:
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
          seed:
          #f
          #f
          #f
          #f
          #f
          #f
          element-type:
          #f
          arity:
          #f
          #f
          #f
          #f
          position:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f)
       _%$%args353597353680%_)))
  (define gxc#make-::spine-builder__%
    (lambda (_%@@keywords353490%_
             _%$%loop353478353491%_
             _%$%acc353479353493%_
             _%$%position353480353495%_
             _%$%arity353481353497%_
             _%$%seed353482353499%_
             _%$%family353483353501%_
             _%$%element-type353484353503%_
             _%$%helpers353485353505%_
             _%$%protected353486353507%_
             _%$%result353487353509%_)
      (let* ((_%loop353512%_
              (if (eq? _%$%loop353478353491%_ absent-value)
                  '#f
                  _%$%loop353478353491%_))
             (_%acc353515%_
              (if (eq? _%$%acc353479353493%_ absent-value)
                  '#f
                  _%$%acc353479353493%_))
             (_%position353518%_
              (if (eq? _%$%position353480353495%_ absent-value)
                  '#f
                  _%$%position353480353495%_))
             (_%arity353521%_
              (if (eq? _%$%arity353481353497%_ absent-value)
                  '#f
                  _%$%arity353481353497%_))
             (_%seed353524%_
              (if (eq? _%$%seed353482353499%_ absent-value)
                  '#f
                  _%$%seed353482353499%_))
             (_%family353527%_
              (if (eq? _%$%family353483353501%_ absent-value)
                  '#f
                  _%$%family353483353501%_))
             (_%element-type353530%_
              (if (eq? _%$%element-type353484353503%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument"
                           'element-type:))
                  _%$%element-type353484353503%_))
             (_%helpers353532%_
              (if (eq? _%$%helpers353485353505%_ absent-value)
                  '()
                  _%$%helpers353485353505%_))
             (_%protected353535%_
              (if (eq? _%$%protected353486353507%_ absent-value)
                  '()
                  _%$%protected353486353507%_))
             (_%result353538%_
              (if (eq? _%$%result353487353509%_ absent-value)
                  '#f
                  _%$%result353487353509%_))
             (_%element-type353561%_
              (let ((_%val353558%_ _%element-type353530%_))
                (if (procedure? _%val353558%_)
                    _%val353558%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val353558%_))
                      '#!void)))))
        (gxc#__make-::spine-builder__%
         '#f
         _%loop353512%_
         _%acc353515%_
         _%position353518%_
         _%arity353521%_
         _%seed353524%_
         _%family353527%_
         _%element-type353561%_
         _%helpers353532%_
         _%protected353535%_
         _%result353538%_))))
  (define gxc#make-::spine-builder__@
    (letrec ((_g360474_
              (lambda (_g360475_
                       #!optional
                       (_g360477_ '#!missing-argument)
                       #!rest
                       _g360476_)
                (if (##vector? _g360475_)
                    (let _g360478_ ((_g360480_ _g360477_) (_g360481_ #f))
                      (cond ((##not (##pair? _g360480_))
                             (##apply gxc#make-::spine-builder__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g360477_))
                            ((##keyword? (##car _g360480_))
                             (let _g360479_ ((_g360480_ _g360480_)
                                             (_g360464_ absent-value)
                                             (_g360465_ absent-value)
                                             (_g360466_ absent-value)
                                             (_g360467_ absent-value)
                                             (_g360468_ absent-value)
                                             (_g360469_ absent-value)
                                             (_g360470_ absent-value)
                                             (_g360471_ absent-value)
                                             (_g360472_ absent-value)
                                             (_g360473_ absent-value))
                               (if (##pair? _g360480_)
                                   (let ((_g360482_ (##car _g360480_))
                                         (_g360483_ (##cdr _g360480_)))
                                     (cond ((##not (##pair? _g360483_))
                                            (##apply keyword-dispatch
                                                     _g360475_
                                                     _g360474_
                                                     _g360477_))
                                           ((and (##eq? _g360482_ 'loop:)
                                                 (##eq? _g360464_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             (##car _g360483_)
                                             _g360465_
                                             _g360466_
                                             _g360467_
                                             _g360468_
                                             _g360469_
                                             _g360470_
                                             _g360471_
                                             _g360472_
                                             _g360473_))
                                           ((and (##eq? _g360482_ 'acc:)
                                                 (##eq? _g360465_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             (##car _g360483_)
                                             _g360466_
                                             _g360467_
                                             _g360468_
                                             _g360469_
                                             _g360470_
                                             _g360471_
                                             _g360472_
                                             _g360473_))
                                           ((and (##eq? _g360482_ 'position:)
                                                 (##eq? _g360466_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             _g360465_
                                             (##car _g360483_)
                                             _g360467_
                                             _g360468_
                                             _g360469_
                                             _g360470_
                                             _g360471_
                                             _g360472_
                                             _g360473_))
                                           ((and (##eq? _g360482_ 'arity:)
                                                 (##eq? _g360467_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             _g360465_
                                             _g360466_
                                             (##car _g360483_)
                                             _g360468_
                                             _g360469_
                                             _g360470_
                                             _g360471_
                                             _g360472_
                                             _g360473_))
                                           ((and (##eq? _g360482_ 'seed:)
                                                 (##eq? _g360468_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             _g360465_
                                             _g360466_
                                             _g360467_
                                             (##car _g360483_)
                                             _g360469_
                                             _g360470_
                                             _g360471_
                                             _g360472_
                                             _g360473_))
                                           ((and (##eq? _g360482_ 'family:)
                                                 (##eq? _g360469_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             _g360465_
                                             _g360466_
                                             _g360467_
                                             _g360468_
                                             (##car _g360483_)
                                             _g360470_
                                             _g360471_
                                             _g360472_
                                             _g360473_))
                                           ((and (##eq? _g360482_
                                                        'element-type:)
                                                 (##eq? _g360470_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             _g360465_
                                             _g360466_
                                             _g360467_
                                             _g360468_
                                             _g360469_
                                             (##car _g360483_)
                                             _g360471_
                                             _g360472_
                                             _g360473_))
                                           ((and (##eq? _g360482_ 'helpers:)
                                                 (##eq? _g360471_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             _g360465_
                                             _g360466_
                                             _g360467_
                                             _g360468_
                                             _g360469_
                                             _g360470_
                                             (##car _g360483_)
                                             _g360472_
                                             _g360473_))
                                           ((and (##eq? _g360482_ 'protected:)
                                                 (##eq? _g360472_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             _g360465_
                                             _g360466_
                                             _g360467_
                                             _g360468_
                                             _g360469_
                                             _g360470_
                                             _g360471_
                                             (##car _g360483_)
                                             _g360473_))
                                           ((and (##eq? _g360482_ 'result:)
                                                 (##eq? _g360473_
                                                        absent-value))
                                            (_g360479_
                                             (##cdr _g360483_)
                                             _g360464_
                                             _g360465_
                                             _g360466_
                                             _g360467_
                                             _g360468_
                                             _g360469_
                                             _g360470_
                                             _g360471_
                                             _g360472_
                                             (##car _g360483_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g360475_
                                                     _g360474_
                                                     _g360477_))))
                                   (if _g360481_
                                       (begin
                                         (##set-cdr! _g360481_ '())
                                         (##apply gxc#make-::spine-builder__%
                                                  #f
                                                  _g360464_
                                                  _g360465_
                                                  _g360466_
                                                  _g360467_
                                                  _g360468_
                                                  _g360469_
                                                  _g360470_
                                                  _g360471_
                                                  _g360472_
                                                  _g360473_
                                                  _g360477_))
                                       (gxc#make-::spine-builder__%
                                        #f
                                        _g360464_
                                        _g360465_
                                        _g360466_
                                        _g360467_
                                        _g360468_
                                        _g360469_
                                        _g360470_
                                        _g360471_
                                        _g360472_
                                        _g360473_)))))
                            ((or (##eq? (##car _g360480_) '#!key)
                                 (##eq? (##car _g360480_) '#!rest))
                             (##apply keyword-dispatch
                                      _g360475_
                                      _g360474_
                                      _g360477_))
                            (else (_g360478_ (##cdr _g360480_) _g360480_))))
                    (##apply gxc#make-::spine-builder__%
                             _g360475_
                             (symbolic-table-ref _g360475_ 'loop: absent-value)
                             (symbolic-table-ref _g360475_ 'acc: absent-value)
                             (symbolic-table-ref
                              _g360475_
                              'position:
                              absent-value)
                             (symbolic-table-ref
                              _g360475_
                              'arity:
                              absent-value)
                             (symbolic-table-ref _g360475_ 'seed: absent-value)
                             (symbolic-table-ref
                              _g360475_
                              'family:
                              absent-value)
                             (symbolic-table-ref
                              _g360475_
                              'element-type:
                              absent-value)
                             (symbolic-table-ref
                              _g360475_
                              'helpers:
                              absent-value)
                             (symbolic-table-ref
                              _g360475_
                              'protected:
                              absent-value)
                             (symbolic-table-ref
                              _g360475_
                              'result:
                              absent-value)
                             (if (##eq? _g360477_ '#!missing-argument)
                                 _g360476_
                                 (##cons _g360477_ _g360476_)))))))
      _g360474_))
  (define gxc#make-::spine-builder
    (lambda _%$%args353488353583%_
      (gxc#make-::spine-builder__@
       '#(#f
          #f
          #f
          #f
          #f
          #f
          protected:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          family:
          #f
          #f
          #f
          #f
          #f
          #f
          acc:
          #f
          helpers:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          loop:
          #f
          #f
          #f
          result:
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
          seed:
          #f
          #f
          #f
          #f
          #f
          #f
          element-type:
          #f
          arity:
          #f
          #f
          #f
          #f
          position:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          #f)
       _%$%args353488353583%_)))
  (define gxc#__::spine-builder-element-type-set!
    (lambda (_%$obj353452%_ _%element-type353453%_)
      (let* ((_%$obj353462%_ _%$obj353452%_)
             (_%element-type353467%_ _%element-type353453%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj353462%_
         'element-type
         _%element-type353467%_))))
  (define gxc#::spine-builder-element-type-set!
    (lambda (_%$obj353419%_ _%element-type353421%_)
      (let* ((_%$obj353434%_
              (let ((_%val353431%_ _%$obj353419%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::spine-builder::t
                       _%val353431%_))
                    _%val353431%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(::spine-builder? val)
                         'value:
                         _%val353431%_))
                      '#!void))))
             (_%element-type353442%_
              (let ((_%val353439%_ _%element-type353421%_))
                (if (procedure? _%val353439%_)
                    _%val353439%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-loop
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val353439%_))
                      '#!void)))))
        (gxc#__::spine-builder-element-type-set!
         _%$obj353434%_
         _%element-type353442%_))))
  (define gxc#::spine-builder-bind-methods!
    (let ((__tmp360484
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#let-values
                gxc#spine-builder-let%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#if
                gxc#spine-builder-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#ref
                gxc#spine-builder-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::spine-builder::t
                '%#call
                gxc#spine-builder-call%))
             (let () (##fast-call __seal-class! gxc#::spine-builder::t)))))
      (##fast-call make-atomic-promise __tmp360484)))
  (define gxc#__spine-independent?
    (lambda (_%self353396%_ _%expr353397%_)
      (let ((_%self353406%_ _%self353396%_))
        (not (let ((__tmp360485
                    (let ()
                      (##fast-call
                       unchecked-slot-ref
                       _%self353406%_
                       'protected))))
               (##fast-call
                gxc#apply-find-var-refs__%
                '#f
                __tmp360485
                _%expr353397%_))))))
  (define gxc#spine-independent?
    (lambda (_%self353374%_ _%expr353375%_)
      (let ((_%self353384%_ _%self353374%_))
        (gxc#__spine-independent? _%self353384%_ _%expr353375%_))))
  (define gxc#__spine-builder-let%
    (lambda (_%self353028%_ _%stx353029%_)
      (let ((_%self353038%_ _%self353028%_))
        (letrec ((_%register!353050%_
                  (lambda (_%id353223%_ _%expr353224%_)
                    (let* ((_%__stx359777359778%_ _%expr353224%_)
                           (_%$%g353228353254%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx359777359778%_)))))
                      (let ((_%__kont359779359780%_
                             (lambda (_%$%g353230353358%_)
                               (let ()
                                 (declare (not safe))
                                 (_%register!353050%_
                                  _%id353223%_
                                  _%$%g353230353358%_))))
                            (_%__kont359781359782%_
                             (lambda (_%$%g353240353309%_)
                               (if (let ()
                                     (##fast-call
                                      gxc#mutable-binding?
                                      _%id353223%_))
                                   '#f
                                   (let* ((_%path353322%_
                                           (let ()
                                             (declare (not safe))
                                             (gxc#current-compile-path-type)))
                                          (_%result353326%_
                                           (let ((__tmp360486
                                                  (lambda ()
                                                    (let ((__tmp360487
                                                           (lambda ()
                                                             (let ()
                                                               (##fast-call
                                                                gxc#compile-e__1
                                                                _%self353038%_
                                                                _%$%g353240353309%_)))))
                                                      (##fast-call
                                                       call-with-parameters__1
                                                       __tmp360487
                                                       gxc#current-compile-path-type
                                                       _%path353322%_)))))
                                             (##fast-call
                                              make-promise
                                              __tmp360486))))
                                     (let ((__tmp360488
                                            (cons (cons (let ()
                                                          (##fast-call
                                                           gxc#identifier-symbol
                                                           _%id353223%_))
                                                        _%result353326%_)
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self353038%_
                                                     'helpers)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self353038%_
                                        'helpers
                                        __tmp360488))
                                     (let ((__tmp360489
                                            (cons _%id353223%_
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self353038%_
                                                     'protected)))))
                                       (##fast-call
                                        unchecked-slot-set!
                                        _%self353038%_
                                        'protected
                                        __tmp360489))
                                     '#t))))
                            (_%__kont359783359784%_
                             (lambda ()
                               (let* ((_%self353261%_ _%self353038%_)
                                      (_%expr353264%_ _%expr353224%_)
                                      (_%self353268%_ _%self353261%_))
                                 (gxc#__spine-independent?
                                  _%self353268%_
                                  _%expr353264%_)))))
                        (let ((_%__match359816359817%_
                               (lambda (_%$%e353241353285%_
                                        _%$%hd353242353288%_
                                        _%$%tl353243353290%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#lambda
                                        _%$%hd353242353288%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl353243353290%_))
                                         (let ((_%$%e353244353293%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl353243353290%_))))
                                           (let ((_%$%tl353246353298%_
                                                  (##cdr _%$%e353244353293%_))
                                                 (_%$%hd353245353296%_
                                                  (##car _%$%e353244353293%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl353246353298%_))
                                                 (let ((_%$%e353247353301%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl353246353298%_))))
                                                   (let ((_%$%tl353249353306%_
                                                          (##cdr _%$%e353247353301%_))
                                                         (_%$%hd353248353304%_
                                                          (##car _%$%e353247353301%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl353249353306%_))
                                                         (_%__kont359781359782%_
                                                          _%$%hd353248353304%_)
                                                         (_%__kont359783359784%_))))
                                                 (_%__kont359783359784%_))))
                                         (_%__kont359783359784%_))
                                     (_%__kont359783359784%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx359777359778%_))
                              (let ((_%$%e353231353334%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx359777359778%_))))
                                (let ((_%$%tl353233353339%_
                                       (##cdr _%$%e353231353334%_))
                                      (_%$%hd353232353337%_
                                       (##car _%$%e353231353334%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd353232353337%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin-annotation
                                             _%$%hd353232353337%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl353233353339%_))
                                              (let ((_%$%e353234353342%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl353233353339%_))))
                                                (let ((_%$%tl353236353347%_
                                                       (##cdr _%$%e353234353342%_))
                                                      (_%$%hd353235353345%_
                                                       (##car _%$%e353234353342%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl353236353347%_))
                                                      (let ((_%$%e353237353350%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl353236353347%_))))
                                                        (let ((_%$%tl353239353355%_
                                                               (##cdr _%$%e353237353350%_))
                                                              (_%$%hd353238353353%_
                                                               (##car _%$%e353237353350%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-null?
                         _%$%tl353239353355%_))
                      (_%__kont359779359780%_ _%$%hd353238353353%_)
                      (_%__kont359783359784%_))))
              (_%__kont359783359784%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont359783359784%_))
                                          (_%__match359816359817%_
                                           _%$%e353231353334%_
                                           _%$%hd353232353337%_
                                           _%$%tl353233353339%_))
                                      (_%__kont359783359784%_))))
                              (_%__kont359783359784%_))))))))
          (let* ((_%__stx359835359836%_ _%stx353029%_)
                 (_%$%g353053353091%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx359835359836%_)))))
            (let ((_%__kont359837359838%_
                   (lambda (_%$%g353055353175%_
                            _%$%g353056353176%_
                            _%$%g353057353177%_)
                     (if (let ((__tmp360490
                                (let ((__tmp360491
                                       (lambda (_%$%g353198353201%_
                                                _%$%g353199353203%_)
                                         (cons _%$%g353198353201%_
                                               _%$%g353199353203%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp360491
                                   '()
                                   _%$%g353057353177%_))))
                           (##fast-call andmap__0 gx#identifier? __tmp360490))
                         (if (let ((__tmp360494
                                    (let ((__tmp360495
                                           (lambda (_%$%g353205353208%_
                                                    _%$%g353206353210%_)
                                             (cons _%$%g353205353208%_
                                                   _%$%g353206353210%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp360495
                                       '()
                                       _%$%g353057353177%_)))
                                   (__tmp360492
                                    (let ((__tmp360493
                                           (lambda (_%$%g353212353215%_
                                                    _%$%g353213353217%_)
                                             (cons _%$%g353212353215%_
                                                   _%$%g353213353217%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp360493
                                       '()
                                       _%$%g353056353176%_))))
                               (##fast-call
                                andmap__1
                                _%register!353050%_
                                __tmp360494
                                __tmp360492))
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self353038%_
                                _%$%g353055353175%_))
                             '#f)
                         '#f)))
                  (_%__kont359841359842%_ (lambda () '#f)))
              (let ((_%__match359862359863%_
                     (lambda (_%$%e353058353103%_
                              _%$%hd353059353106%_
                              _%$%tl353060353108%_
                              _%$%e353061353111%_
                              _%$%hd353062353114%_
                              _%$%tl353063353116%_
                              _%__splice359839359840%_
                              _%$%target353064353119%_
                              _%$%tl353066353121%_)
                       (letrec ((_%$%loop353067353124%_
                                 (lambda (_%$%hd353065353127%_
                                          _%$%value353071353129%_
                                          _%$%id353072353130%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd353065353127%_))
                                       (let ((_%$%e353068353132%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd353065353127%_))))
                                         (let ((_%$%lp-tl353070353137%_
                                                (##cdr _%$%e353068353132%_))
                                               (_%$%lp-hd353069353135%_
                                                (##car _%$%e353068353132%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%lp-hd353069353135%_))
                                               (let ((_%$%e353075353140%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%lp-hd353069353135%_))))
                                                 (let ((_%$%tl353077353145%_
                                                        (##cdr _%$%e353075353140%_))
                                                       (_%$%hd353076353143%_
                                                        (##car _%$%e353075353140%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd353076353143%_))
                                                       (let ((_%$%e353078353148%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd353076353143%_))))
                 (let ((_%$%tl353080353153%_ (##cdr _%$%e353078353148%_))
                       (_%$%hd353079353151%_ (##car _%$%e353078353148%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl353080353153%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl353077353145%_))
                           (let ((_%$%e353081353156%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl353077353145%_))))
                             (let ((_%$%tl353083353161%_
                                    (##cdr _%$%e353081353156%_))
                                   (_%$%hd353082353159%_
                                    (##car _%$%e353081353156%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl353083353161%_))
                                   (let ((__tmp360497
                                          (cons _%$%hd353082353159%_
                                                _%$%value353071353129%_))
                                         (__tmp360496
                                          (cons _%$%hd353079353151%_
                                                _%$%id353072353130%_)))
                                     (declare (not safe))
                                     (_%$%loop353067353124%_
                                      _%$%lp-tl353070353137%_
                                      __tmp360497
                                      __tmp360496))
                                   (_%__kont359841359842%_))))
                           (_%__kont359841359842%_))
                       (_%__kont359841359842%_))))
               (_%__kont359841359842%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont359841359842%_))))
                                       (let ((_%$%id353074353165%_
                                              (reverse _%$%id353072353130%_))
                                             (_%$%value353073353164%_
                                              (reverse _%$%value353071353129%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl353063353116%_))
                                             (let ((_%$%e353084353167%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl353063353116%_))))
                                               (let ((_%$%tl353086353172%_
                                                      (##cdr _%$%e353084353167%_))
                                                     (_%$%hd353085353170%_
                                                      (##car _%$%e353084353167%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl353086353172%_))
                                                     (_%__kont359837359838%_
                                                      _%$%hd353085353170%_
                                                      _%$%value353073353164%_
                                                      _%$%id353074353165%_)
                                                     (_%__kont359841359842%_))))
                                             (_%__kont359841359842%_)))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop353067353124%_
                            _%$%target353064353119%_
                            '()
                            '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx359835359836%_))
                    (let ((_%$%e353058353103%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx359835359836%_))))
                      (let ((_%$%tl353060353108%_ (##cdr _%$%e353058353103%_))
                            (_%$%hd353059353106%_ (##car _%$%e353058353103%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl353060353108%_))
                            (let ((_%$%e353061353111%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl353060353108%_))))
                              (let ((_%$%tl353063353116%_
                                     (##cdr _%$%e353061353111%_))
                                    (_%$%hd353062353114%_
                                     (##car _%$%e353061353111%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd353062353114%_))
                                    (let ((_%__splice359839359840%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd353062353114%_
                                              '0))))
                                      (let ((_%$%tl353066353121%_
                                             (##vector-ref
                                              _%__splice359839359840%_
                                              '1))
                                            (_%$%target353064353119%_
                                             (##vector-ref
                                              _%__splice359839359840%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl353066353121%_))
                                            (_%__match359862359863%_
                                             _%$%e353058353103%_
                                             _%$%hd353059353106%_
                                             _%$%tl353060353108%_
                                             _%$%e353061353111%_
                                             _%$%hd353062353114%_
                                             _%$%tl353063353116%_
                                             _%__splice359839359840%_
                                             _%$%target353064353119%_
                                             _%$%tl353066353121%_)
                                            (_%__kont359841359842%_))))
                                    (_%__kont359841359842%_))))
                            (_%__kont359841359842%_))))
                    (_%__kont359841359842%_)))))))))
  (define gxc#spine-builder-let%
    (lambda (_%self353006%_ _%stx353007%_)
      (let ((_%self353016%_ _%self353006%_))
        (gxc#__spine-builder-let% _%self353016%_ _%stx353007%_))))
  (define gxc#spine-builder-if%
    (lambda (_%self352870%_ _%stx352871%_)
      (letrec ((_%check352873%_
                (lambda (_%arm352999%_ _%path353000%_)
                  (let ((_%$e353002%_ (not _%path353000%_)))
                    (if _%$e353002%_
                        _%$e353002%_
                        (let ((__tmp360498
                               (lambda ()
                                 (let ()
                                   (##fast-call
                                    gxc#compile-e__1
                                    _%self352870%_
                                    _%arm352999%_)))))
                          (##fast-call
                           call-with-parameters__1
                           __tmp360498
                           gxc#current-compile-path-type
                           _%path353000%_)))))))
        (let* ((_%$%g352875352896%_
                (lambda (_%$%g352876352893%_)
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%$%g352876352893%_))))
               (_%$%g352874352996%_
                (lambda (_%$%g352876352899%_)
                  (if (let () (##fast-call gx#stx-pair? _%$%g352876352899%_))
                      (let ((_%$%e352880352901%_
                             (let ()
                               (##fast-call gx#stx-e _%$%g352876352899%_))))
                        (let ((_%$%hd352881352904%_
                               (##car _%$%e352880352901%_))
                              (_%$%tl352882352906%_
                               (##cdr _%$%e352880352901%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl352882352906%_))
                              (let ((_%$%e352883352909%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl352882352906%_))))
                                (let ((_%$%hd352884352912%_
                                       (##car _%$%e352883352909%_))
                                      (_%$%tl352885352914%_
                                       (##cdr _%$%e352883352909%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl352885352914%_))
                                      (let ((_%$%e352886352917%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl352885352914%_))))
                                        (let ((_%$%hd352887352920%_
                                               (##car _%$%e352886352917%_))
                                              (_%$%tl352888352922%_
                                               (##cdr _%$%e352886352917%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl352888352922%_))
                                              (let ((_%$%e352889352925%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl352888352922%_))))
                                                (let ((_%$%hd352890352928%_
                                                       (##car _%$%e352889352925%_))
                                                      (_%$%tl352891352930%_
                                                       (##cdr _%$%e352889352925%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl352891352930%_))
                                                      (if (let* ((_%self352954%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self352870%_)
                         (_%expr352957%_ _%$%hd352884352912%_)
                         (_%self352961%_ _%self352954%_))
                    (gxc#__spine-independent? _%self352961%_ _%expr352957%_))
                  (let ((_g360499_
                         (let* ((_%test352969%_ _%$%hd352884352912%_)
                                (_%path352972%_
                                 (let ()
                                   (declare (not safe))
                                   (gxc#current-compile-path-type)))
                                (_%path352986%_
                                 (let ((_%val352976%_ _%path352972%_))
                                   (if (or (not _%val352976%_)
                                           (let ()
                                             (##fast-call
                                              list-of?__1
                                              true
                                              _%val352976%_)))
                                       _%val352976%_
                                       (begin
                                         (let ()
                                           (declare (not safe))
                                           (raise-contract-violation-error
                                            '"contract violation"
                                            'context:
                                            'gerbil/compiler/optimize-loop
                                            'contract:
                                            '((lambda (val)
                                                (or (not val)
                                                    ((lambda (val)
                                                       (and (true val)
                                                            (list-of?
                                                             true
                                                             val)))
                                                     val)))
                                              val)
                                            'value:
                                            _%val352976%_))
                                         '#!void)))))
                           (##fast-call
                            gxc#__expression-flow-split
                            _%test352969%_
                            _%path352986%_))))
                    (begin
                      #!void
                      (let ((_%then352993%_ (##values-ref _g360499_ 0))
                            (_%else352994%_ (##values-ref _g360499_ 1)))
                        (if (let ()
                              (declare (not safe))
                              (_%check352873%_
                               _%$%hd352887352920%_
                               _%then352993%_))
                            (let ()
                              (declare (not safe))
                              (_%check352873%_
                               _%$%hd352890352928%_
                               _%else352994%_))
                            '#f))))
                  '#f)
              (let ()
                (declare (not safe))
                (_%$%g352875352896%_ _%$%g352876352899%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g352875352896%_
                                                 _%$%g352876352899%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g352875352896%_
                                         _%$%g352876352899%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g352875352896%_ _%$%g352876352899%_)))))
                      (let ()
                        (declare (not safe))
                        (_%$%g352875352896%_ _%$%g352876352899%_))))))
          (declare (not safe))
          (_%$%g352874352996%_ _%stx352871%_)))))
  (define gxc#__spine-builder-ref%
    (lambda (_%self352799%_ _%stx352800%_)
      (let* ((_%self352809%_ _%self352799%_)
             (_%$%g352821352834%_
              (lambda (_%$%g352822352831%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g352822352831%_))))
             (_%$%g352820352867%_
              (lambda (_%$%g352822352837%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g352822352837%_))
                    (let ((_%$%e352824352839%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g352822352837%_))))
                      (let ((_%$%hd352825352842%_ (##car _%$%e352824352839%_))
                            (_%$%tl352826352844%_ (##cdr _%$%e352824352839%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl352826352844%_))
                            (let ((_%$%e352827352847%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl352826352844%_))))
                              (let ((_%$%hd352828352850%_
                                     (##car _%$%e352827352847%_))
                                    (_%$%tl352829352852%_
                                     (##cdr _%$%e352827352847%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl352829352852%_))
                                    (let ((__tmp360500
                                           (let ()
                                             (##fast-call
                                              unchecked-slot-ref
                                              _%self352809%_
                                              'acc))))
                                      (##fast-call
                                       gxc#compile-free-identifier=?
                                       _%$%hd352828352850%_
                                       __tmp360500))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g352821352834%_
                                       _%$%g352822352837%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g352821352834%_ _%$%g352822352837%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g352821352834%_ _%$%g352822352837%_))))))
        (declare (not safe))
        (_%$%g352820352867%_ _%stx352800%_))))
  (define gxc#spine-builder-ref%
    (lambda (_%self352777%_ _%stx352778%_)
      (let ((_%self352787%_ _%self352777%_))
        (gxc#__spine-builder-ref% _%self352787%_ _%stx352778%_))))
  (define gxc#__spine-include!
    (lambda (_%self352750%_ _%type352751%_)
      (let* ((_%self352760%_ _%self352750%_)
             (_%prior352772%_
              (let ()
                (##fast-call unchecked-slot-ref _%self352760%_ 'result))))
        (if (##structure-instance-of? _%type352751%_ 'gxc#!application::t)
            (if (or (not _%prior352772%_)
                    (eq? (##structure-ref
                          _%prior352772%_
                          '2
                          gxc#!application::t
                          '#f)
                         (##unchecked-structure-ref
                          _%type352751%_
                          '2
                          '#f
                          '#f)))
                (begin
                  (let ((__tmp360501
                         (if _%prior352772%_
                             (let ((__tmp360504
                                    (##unchecked-structure-ref
                                     _%type352751%_
                                     '2
                                     '#f
                                     '#f))
                                   (__tmp360503
                                    (##unchecked-structure-ref
                                     _%type352751%_
                                     '3
                                     '#f
                                     '#f))
                                   (__tmp360502
                                    (map gxc#join-element-types
                                         (##structure-ref
                                          _%prior352772%_
                                          '4
                                          gxc#!application::t
                                          '#f)
                                         (##unchecked-structure-ref
                                          _%type352751%_
                                          '4
                                          '#f
                                          '#f))))
                               (##fast-call
                                gxc#application-type
                                __tmp360504
                                __tmp360503
                                __tmp360502))
                             _%type352751%_)))
                    (##fast-call
                     unchecked-slot-set!
                     _%self352760%_
                     'result
                     __tmp360501))
                  '#t)
                '#f)
            '#f))))
  (define gxc#spine-include!
    (lambda (_%self352728%_ _%type352729%_)
      (let ((_%self352738%_ _%self352728%_))
        (gxc#__spine-include! _%self352738%_ _%type352729%_))))
  (define gxc#__spine-builder-call%
    (lambda (_%self352048%_ _%stx352049%_)
      (let ((_%self352058%_ _%self352048%_))
        (letrec ((_%extension352070%_
                  (lambda (_%expr352530%_)
                    (let* ((_%__stx359865359866%_ _%expr352530%_)
                           (_%$%g352534352568%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx359865359866%_)))))
                      (let ((_%__kont359867359868%_
                             (lambda (_%$%g352536352714%_)
                               (if (let ((__tmp360505
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self352058%_
                                             'acc))))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g352536352714%_
                                      __tmp360505))
                                   (let ((__tmp360506
                                          (let ()
                                            (##fast-call
                                             unchecked-slot-ref
                                             _%self352058%_
                                             'seed))))
                                     (##fast-call
                                      gxc#apply-basic-expression-type
                                      __tmp360506))
                                   '#f)))
                            (_%__kont359869359870%_
                             (lambda (_%$%g352543352628%_
                                      _%$%g352544352629%_
                                      _%$%g352545352630%_)
                               (let ((_%$%_352652352654%_
                                      (not (let ((__tmp360507
                                                  (let ()
                                                    (##fast-call
                                                     unchecked-slot-ref
                                                     _%self352058%_
                                                     'loop))))
                                             (##fast-call
                                              gxc#compile-free-identifier=?
                                              _%$%g352545352630%_
                                              __tmp360507)))))
                                 (if _%$%_352652352654%_
                                     (let* ((_%_352656%_ _%$%_352652352654%_)
                                            (_%$%_352657352676%_
                                             (let* ((_%self352659%_
                                                     _%self352058%_)
                                                    (_%expr352662%_
                                                     _%$%g352544352629%_)
                                                    (_%self352666%_
                                                     _%self352659%_))
                                               (gxc#__spine-independent?
                                                _%self352666%_
                                                _%expr352662%_))))
                                       (if _%$%_352657352676%_
                                           (let* ((_%_352678%_
                                                   _%$%_352657352676%_)
                                                  (_%$%tail352679352681%_
                                                   _%$%g352543352628%_))
                                             (if _%$%tail352679352681%_
                                                 (let* ((_%tail352683%_
                                                         _%$%tail352679352681%_)
                                                        (_%$%rest352684352686%_
                                                         (let ()
                                                           (declare (not safe))
                                                           (_%extension352070%_
                                                            _%tail352683%_))))
                                                   (if _%$%rest352684352686%_
                                                       (let ((_%rest352688%_
                                                              _%$%rest352684352686%_))
                                                         (let ((__tmp360510
                                                                (cons _%$%g352544352629%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%tail352683%_ '())))
                       (__tmp360508
                        (lambda (_%field352691%_)
                          (if (eq? _%field352691%_ _%tail352683%_)
                              _%rest352688%_
                              (let ((__tmp360509
                                     (let ()
                                       (##fast-call
                                        unchecked-slot-ref
                                        _%self352058%_
                                        'element-type))))
                                (declare (not safe))
                                (__tmp360509 _%field352691%_))))))
                   (##fast-call
                    gxc#fresh-product-type__%
                    _%$%g352545352630%_
                    __tmp360510
                    __tmp360508)))
               '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 '#f))
                                           '#f))
                                     '#f))))
                            (_%__kont359871359872%_ (lambda () '#f)))
                        (let ((_%__match359898359899%_
                               (lambda (_%$%e352546352580%_
                                        _%$%hd352547352583%_
                                        _%$%tl352548352585%_)
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#call
                                        _%$%hd352547352583%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl352548352585%_))
                                         (let ((_%$%e352549352588%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl352548352585%_))))
                                           (let ((_%$%tl352551352593%_
                                                  (##cdr _%$%e352549352588%_))
                                                 (_%$%hd352550352591%_
                                                  (##car _%$%e352549352588%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%hd352550352591%_))
                                                 (let ((_%$%e352552352596%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%hd352550352591%_))))
                                                   (let ((_%$%tl352554352601%_
                                                          (##cdr _%$%e352552352596%_))
                                                         (_%$%hd352553352599%_
                                                          (##car _%$%e352552352596%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#identifier?
                                                            _%$%hd352553352599%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-eq?
                                                                '%#ref
                                                                _%$%hd352553352599%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl352554352601%_))
                         (let ((_%$%e352555352604%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl352554352601%_))))
                           (let ((_%$%tl352557352609%_
                                  (##cdr _%$%e352555352604%_))
                                 (_%$%hd352556352607%_
                                  (##car _%$%e352555352604%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl352557352609%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl352551352593%_))
                                     (let ((_%$%e352558352612%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl352551352593%_))))
                                       (let ((_%$%tl352560352617%_
                                              (##cdr _%$%e352558352612%_))
                                             (_%$%hd352559352615%_
                                              (##car _%$%e352558352612%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl352560352617%_))
                                             (let ((_%$%e352561352620%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl352560352617%_))))
                                               (let ((_%$%tl352563352625%_
                                                      (##cdr _%$%e352561352620%_))
                                                     (_%$%hd352562352623%_
                                                      (##car _%$%e352561352620%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl352563352625%_))
                                                     (_%__kont359869359870%_
                                                      _%$%hd352562352623%_
                                                      _%$%hd352559352615%_
                                                      _%$%hd352556352607%_)
                                                     (_%__kont359871359872%_))))
                                             (_%__kont359871359872%_))))
                                     (_%__kont359871359872%_))
                                 (_%__kont359871359872%_))))
                         (_%__kont359871359872%_))
                     (_%__kont359871359872%_))
                 (_%__kont359871359872%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (_%__kont359871359872%_))))
                                         (_%__kont359871359872%_))
                                     (_%__kont359871359872%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx359865359866%_))
                              (let ((_%$%e352537352698%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx359865359866%_))))
                                (let ((_%$%tl352539352703%_
                                       (##cdr _%$%e352537352698%_))
                                      (_%$%hd352538352701%_
                                       (##car _%$%e352537352698%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd352538352701%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd352538352701%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl352539352703%_))
                                              (let ((_%$%e352540352706%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl352539352703%_))))
                                                (let ((_%$%tl352542352711%_
                                                       (##cdr _%$%e352540352706%_))
                                                      (_%$%hd352541352709%_
                                                       (##car _%$%e352540352706%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl352542352711%_))
                                                      (_%__kont359867359868%_
                                                       _%$%hd352541352709%_)
                                                      (_%__kont359871359872%_))))
                                              (_%__kont359871359872%_))
                                          (_%__match359898359899%_
                                           _%$%e352537352698%_
                                           _%$%hd352538352701%_
                                           _%$%tl352539352703%_))
                                      (_%__kont359871359872%_))))
                              (_%__kont359871359872%_)))))))
                 (_%step?352071%_
                  (lambda (_%arg352373%_)
                    (let* ((_%__stx359941359942%_ _%arg352373%_)
                           (_%$%g352377352402%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx359941359942%_)))))
                      (let ((_%__kont359943359944%_
                             (lambda ()
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self352058%_
                                  _%arg352373%_))))
                            (_%__kont359945359946%_
                             (lambda (_%$%g352385352489%_)
                               (let ()
                                 (##fast-call
                                  gxc#compile-e__1
                                  _%self352058%_
                                  _%arg352373%_))))
                            (_%__kont359947359948%_
                             (lambda ()
                               (let ((_%$%product352408352410%_
                                      (let ()
                                        (declare (not safe))
                                        (_%extension352070%_ _%arg352373%_))))
                                 (if _%$%product352408352410%_
                                     (let* ((_%product352412%_
                                             _%$%product352408352410%_)
                                            (_%$%family352413352423%_
                                             (let ((_%$e352415%_
                                                    (let ()
                                                      (##fast-call
                                                       unchecked-slot-ref
                                                       _%self352058%_
                                                       'family))))
                                               (if _%$e352415%_
                                                   _%$e352415%_
                                                   (let ((_%$%rule352417352419%_
                                                          (let ((__tmp360511
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##structure-ref
                          _%product352412%_
                          '2
                          gxc#!application::t
                          '#f)))
                    (##fast-call
                     gxc#structural-rule
                     __tmp360511
                     'spine-extension))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if _%$%rule352417352419%_
                                                         (let ((_%rule352421%_
                                                                _%$%rule352417352419%_))
                                                           (car _%rule352421%_))
                                                         '#f))))))
                                       (if _%$%family352413352423%_
                                           (let* ((_%family352425%_
                                                   _%$%family352413352423%_)
                                                  (_%self352428%_
                                                   _%self352058%_)
                                                  (_%type352431%_
                                                   (let ()
                                                     (##fast-call
                                                      gxc#structural-view
                                                      _%arg352373%_
                                                      _%product352412%_
                                                      _%family352425%_)))
                                                  (_%self352435%_
                                                   _%self352428%_))
                                             (gxc#__spine-include!
                                              _%self352435%_
                                              _%type352431%_))
                                           '#f))
                                     '#f)))))
                        (let* ((_%__match360000360001%_
                                (lambda (_%$%e352386352457%_
                                         _%$%hd352387352460%_
                                         _%$%tl352388352462%_
                                         _%$%e352389352465%_
                                         _%$%hd352390352468%_
                                         _%$%tl352391352470%_
                                         _%$%e352392352473%_
                                         _%$%hd352393352476%_
                                         _%$%tl352394352478%_
                                         _%$%e352395352481%_
                                         _%$%hd352396352484%_
                                         _%$%tl352397352486%_)
                                  (let ((_%$%g352385352489%_
                                         _%$%hd352396352484%_))
                                    (if (let ((__tmp360512
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self352058%_
                                                  'loop))))
                                          (##fast-call
                                           gxc#compile-free-identifier=?
                                           _%$%g352385352489%_
                                           __tmp360512))
                                        (_%__kont359945359946%_
                                         _%$%g352385352489%_)
                                        (_%__kont359947359948%_)))))
                               (_%__match359974359975%_
                                (lambda (_%$%e352386352457%_
                                         _%$%hd352387352460%_
                                         _%$%tl352388352462%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#call
                                         _%$%hd352387352460%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl352388352462%_))
                                          (let ((_%$%e352389352465%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl352388352462%_))))
                                            (let ((_%$%tl352391352470%_
                                                   (##cdr _%$%e352389352465%_))
                                                  (_%$%hd352390352468%_
                                                   (##car _%$%e352389352465%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd352390352468%_))
                                                  (let ((_%$%e352392352473%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd352390352468%_))))
                                                    (let ((_%$%tl352394352478%_
                                                           (##cdr _%$%e352392352473%_))
                                                          (_%$%hd352393352476%_
                                                           (##car _%$%e352392352473%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#identifier?
                                                             _%$%hd352393352476%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-eq?
                         '%#ref
                         _%$%hd352393352476%_))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl352394352478%_))
                          (let ((_%$%e352395352481%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl352394352478%_))))
                            (let ((_%$%tl352397352486%_
                                   (##cdr _%$%e352395352481%_))
                                  (_%$%hd352396352484%_
                                   (##car _%$%e352395352481%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl352397352486%_))
                                  (_%__match360000360001%_
                                   _%$%e352386352457%_
                                   _%$%hd352387352460%_
                                   _%$%tl352388352462%_
                                   _%$%e352389352465%_
                                   _%$%hd352390352468%_
                                   _%$%tl352391352470%_
                                   _%$%e352392352473%_
                                   _%$%hd352393352476%_
                                   _%$%tl352394352478%_
                                   _%$%e352395352481%_
                                   _%$%hd352396352484%_
                                   _%$%tl352397352486%_)
                                  (_%__kont359947359948%_))))
                          (_%__kont359947359948%_))
                      (_%__kont359947359948%_))
                  (_%__kont359947359948%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont359947359948%_))))
                                          (_%__kont359947359948%_))
                                      (_%__kont359947359948%_)))))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx359941359942%_))
                              (let ((_%$%e352379352509%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx359941359942%_))))
                                (let ((_%$%tl352381352514%_
                                       (##cdr _%$%e352379352509%_))
                                      (_%$%hd352380352512%_
                                       (##car _%$%e352379352509%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd352380352512%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd352380352512%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl352381352514%_))
                                              (let ((_%$%e352382352517%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl352381352514%_))))
                                                (let ((_%$%tl352384352522%_
                                                       (##cdr _%$%e352382352517%_))
                                                      (_%$%hd352383352520%_
                                                       (##car _%$%e352382352517%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl352384352522%_))
                                                      (_%__kont359943359944%_)
                                                      (_%__kont359947359948%_))))
                                              (_%__kont359947359948%_))
                                          (_%__match359974359975%_
                                           _%$%e352379352509%_
                                           _%$%hd352380352512%_
                                           _%$%tl352381352514%_))
                                      (_%__kont359947359948%_))))
                              (_%__kont359947359948%_))))))))
          (let* ((_%__stx360037360038%_ _%stx352049%_)
                 (_%$%g352074352094%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx360037360038%_)))))
            (let ((_%__kont360039360040%_
                   (lambda (_%$%g352076352138%_ _%$%g352077352139%_)
                     (let ((_%args352158%_ _%$%g352076352138%_))
                       (if (let ((__tmp360513
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self352058%_
                                     'loop))))
                             (##fast-call
                              gxc#compile-free-identifier=?
                              _%$%g352077352139%_
                              __tmp360513))
                           (if (= (length _%args352158%_)
                                  (let ()
                                    (##fast-call
                                     unchecked-slot-ref
                                     _%self352058%_
                                     'arity)))
                               (let ((__tmp360515
                                      (lambda (_%arg352161%_ _%i352162%_)
                                        (if (= _%i352162%_
                                               (let ()
                                                 (##fast-call
                                                  unchecked-slot-ref
                                                  _%self352058%_
                                                  'position)))
                                            (let ()
                                              (declare (not safe))
                                              (_%step?352071%_ _%arg352161%_))
                                            (let* ((_%self352164%_
                                                    _%self352058%_)
                                                   (_%expr352167%_
                                                    _%arg352161%_)
                                                   (_%self352171%_
                                                    _%self352164%_))
                                              (gxc#__spine-independent?
                                               _%self352171%_
                                               _%expr352167%_)))))
                                     (__tmp360514
                                      (iota (let ()
                                              (##fast-call
                                               unchecked-slot-ref
                                               _%self352058%_
                                               'arity)))))
                                 (##fast-call
                                  andmap__1
                                  __tmp360515
                                  _%args352158%_
                                  __tmp360514))
                               '#f)
                           (let ((_%$e352182%_
                                  (let ((__tmp360517
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g352077352139%_)))
                                        (__tmp360516
                                         (let ()
                                           (##fast-call
                                            unchecked-slot-ref
                                            _%self352058%_
                                            'helpers))))
                                    (##fast-call
                                     agetq__0
                                     __tmp360517
                                     __tmp360516))))
                             (if _%$e352182%_
                                 (let ((_%result352185%_ _%$e352182%_))
                                   (if (let ((__tmp360518
                                              (lambda (_%$%g352186352188%_)
                                                (let* ((_%self352191%_
                                                        _%self352058%_)
                                                       (_%expr352194%_
                                                        _%$%g352186352188%_)
                                                       (_%self352198%_
                                                        _%self352191%_))
                                                  (gxc#__spine-independent?
                                                   _%self352198%_
                                                   _%expr352194%_)))))
                                         (##fast-call
                                          andmap__0
                                          __tmp360518
                                          _%args352158%_))
                                       (force _%result352185%_)
                                       '#f))
                                 (if (##structure-instance-of?
                                      (let ()
                                        (##fast-call
                                         gxc#apply-basic-expression-type
                                         _%stx352049%_))
                                      'gxc#!abort::t)
                                     (let* ((_%self352209%_ _%self352058%_)
                                            (_%expr352212%_ _%stx352049%_)
                                            (_%self352216%_ _%self352209%_))
                                       (gxc#__spine-independent?
                                        _%self352216%_
                                        _%expr352212%_))
                                     (if (let ()
                                           (##fast-call
                                            gxc#mutable-binding?
                                            _%$%g352077352139%_))
                                         '#f
                                         (if (##fx= (length _%args352158%_) '1)
                                             (if (let* ((_%__stx360003360004%_
                                                         _%args352158%_)
                                                        (_%$%g352226352242%_
                                                         (lambda ()
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%__stx360003360004%_)))))
                                                   (let ((_%__kont360005360006%_
                                                          (lambda (_%$%g352228352278%_)
                                                            (let ((__tmp360519
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              unchecked-slot-ref
                              _%self352058%_
                              'acc))))
                      (##fast-call
                       gxc#compile-free-identifier=?
                       _%$%g352228352278%_
                       __tmp360519))))
                 (_%__kont360007360008%_ (lambda () '#f)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%__stx360003360004%_))
                                                         (let ((_%$%e352229352254%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%__stx360003360004%_))))
                   (let ((_%$%tl352231352259%_ (##cdr _%$%e352229352254%_))
                         (_%$%hd352230352257%_ (##car _%$%e352229352254%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd352230352257%_))
                         (let ((_%$%e352232352262%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd352230352257%_))))
                           (let ((_%$%tl352234352267%_
                                  (##cdr _%$%e352232352262%_))
                                 (_%$%hd352233352265%_
                                  (##car _%$%e352232352262%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#identifier?
                                    _%$%hd352233352265%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-eq?
                                        '%#ref
                                        _%$%hd352233352265%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl352234352267%_))
                                         (let ((_%$%e352235352270%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl352234352267%_))))
                                           (let ((_%$%tl352237352275%_
                                                  (##cdr _%$%e352235352270%_))
                                                 (_%$%hd352236352273%_
                                                  (##car _%$%e352235352270%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl352237352275%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl352231352259%_))
                                                     (_%__kont360005360006%_
                                                      _%$%hd352236352273%_)
                                                     (_%__kont360007360008%_))
                                                 (_%__kont360007360008%_))))
                                         (_%__kont360007360008%_))
                                     (_%__kont360007360008%_))
                                 (_%__kont360007360008%_))))
                         (_%__kont360007360008%_))))
                 (_%__kont360007360008%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ((__tmp360520
                                                        (lambda (_%$%e352295352297%_)
                                                          (let* ((_%$%$%e352295352299352311%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%e352295352297%_)
                         (_%$%else352301352319%_ (lambda () '#f))
                         (_%$%K352303352350%_
                          (lambda (_%family352322%_)
                            (let ((_%$%shape352323352325%_
                                   (let ()
                                     (##fast-call
                                      gxc#structural-rule
                                      _%family352322%_
                                      'spine-shape))))
                              (if _%$%shape352323352325%_
                                  (let* ((_%shape352327%_
                                          _%$%shape352323352325%_)
                                         (_%self352329%_ _%self352058%_)
                                         (_%type352332%_
                                          (let ((__tmp360522
                                                 (let ((__tmp360523
                                                        (cadddr _%shape352327%_)))
                                                   (##fast-call
                                                    gxc#optimizer-resolve-class
                                                    _%stx352049%_
                                                    __tmp360523)))
                                                (__tmp360521
                                                 (cons (let ((__obj360214
                                                              (##structure
                                                               gxc#!abort::t
                                                               '#f)))
                                                         (let ()
                                                           (##fast-call
                                                            gxc#!abort:::init!
                                                            __obj360214))
                                                         __obj360214)
                                                       '())))
                                            (##fast-call
                                             gxc#application-type
                                             _%family352322%_
                                             __tmp360522
                                             __tmp360521)))
                                         (_%self352336%_ _%self352329%_))
                                    (gxc#__spine-include!
                                     _%self352336%_
                                     _%type352332%_))
                                  '#f)))))
                    (if (pair? _%$%$%e352295352299352311%_)
                        (let ((_%$%hd352304352353%_
                               (##car _%$%$%e352295352299352311%_))
                              (_%$%tl352305352355%_
                               (##cdr _%$%$%e352295352299352311%_)))
                          (if (##eq? _%$%hd352304352353%_ 'element-union)
                              (if (pair? _%$%tl352305352355%_)
                                  (let ((_%$%hd352306352358%_
                                         (##car _%$%tl352305352355%_))
                                        (_%$%tl352307352360%_
                                         (##cdr _%$%tl352305352355%_)))
                                    (let ((_%family352363%_
                                           _%$%hd352306352358%_))
                                      (if (pair? _%$%tl352307352360%_)
                                          (let ((_%$%hd352308352365%_
                                                 (##car _%$%tl352307352360%_))
                                                (_%$%tl352309352367%_
                                                 (##cdr _%$%tl352307352360%_)))
                                            (if (##eq? _%$%hd352308352365%_ '0)
                                                (if (null? _%$%tl352309352367%_)
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%K352303352350%_
                                                       _%family352363%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else352301352319%_)))
                                                (let ()
                                                  (declare (not safe))
                                                  (_%$%else352301352319%_))))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else352301352319%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else352301352319%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else352301352319%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%else352301352319%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#apply-call-rule
                                                    _%$%g352077352139%_
                                                    'call-result
                                                    _%args352158%_
                                                    gxc#soft-operand-type
                                                    __tmp360520))
                                                 '#f)
                                             '#f)))))))))
                  (_%__kont360041360042%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx360037360038%_))
                  (let ((_%$%e352078352106%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx360037360038%_))))
                    (let ((_%$%tl352080352111%_ (##cdr _%$%e352078352106%_))
                          (_%$%hd352079352109%_ (##car _%$%e352078352106%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl352080352111%_))
                          (let ((_%$%e352081352114%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl352080352111%_))))
                            (let ((_%$%tl352083352119%_
                                   (##cdr _%$%e352081352114%_))
                                  (_%$%hd352082352117%_
                                   (##car _%$%e352081352114%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd352082352117%_))
                                  (let ((_%$%e352084352122%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd352082352117%_))))
                                    (let ((_%$%tl352086352127%_
                                           (##cdr _%$%e352084352122%_))
                                          (_%$%hd352085352125%_
                                           (##car _%$%e352084352122%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd352085352125%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#ref
                                                 _%$%hd352085352125%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl352086352127%_))
                                                  (let ((_%$%e352087352130%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl352086352127%_))))
                                                    (let ((_%$%tl352089352135%_
                                                           (##cdr _%$%e352087352130%_))
                                                          (_%$%hd352088352133%_
                                                           (##car _%$%e352087352130%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl352089352135%_))
                                                          (_%__kont360039360040%_
                                                           _%$%tl352083352119%_
                                                           _%$%hd352088352133%_)
                                                          (_%__kont360041360042%_))))
                                                  (_%__kont360041360042%_))
                                              (_%__kont360041360042%_))
                                          (_%__kont360041360042%_))))
                                  (_%__kont360041360042%_))))
                          (_%__kont360041360042%_))))
                  (_%__kont360041360042%_))))))))
  (define gxc#spine-builder-call%
    (lambda (_%self352026%_ _%stx352027%_)
      (let ((_%self352036%_ _%self352026%_))
        (gxc#__spine-builder-call% _%self352036%_ _%stx352027%_))))
  (define gxc#loop-spine-result
    (lambda (_%expr351575%_ _%family351576%_ _%element-type351577%_)
      (let* ((_%__stx360103360104%_ _%expr351575%_)
             (_%$%g351580351651%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx360103360104%_)))))
        (let ((_%__kont360105360106%_
               (lambda (_%$%g351582351819%_
                        _%$%g351583351820%_
                        _%$%g351584351821%_
                        _%$%g351585351822%_
                        _%$%g351586351823%_)
                 (let ((_%arity351893%_
                        (length (let ((__tmp360524
                                       (lambda (_%$%g351885351888%_
                                                _%$%g351886351890%_)
                                         (cons _%$%g351885351888%_
                                               _%$%g351886351890%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp360524
                                   '()
                                   _%$%g351585351822%_)))))
                   (let ((__tmp360530
                          (lambda (_%acc351895%_ _%seed351896%_ _%i351897%_)
                            (let* ((_%__stx360075360076%_ _%seed351896%_)
                                   (_%$%g351900351912%_
                                    (lambda ()
                                      (let ()
                                        (declare (not safe))
                                        (gx#raise-syntax-error
                                         '#f
                                         '"Bad syntax; invalid match target"
                                         _%__stx360075360076%_)))))
                              (let ((_%__kont360077360078%_
                                     (lambda ()
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%acc351895%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gxc#mutable-binding?
                                                  _%acc351895%_))
                                               '#f
                                               (begin
                                                 (force gxc#::spine-builder-bind-methods!)
                                                 (let ((_%pass352003%_
                                                        (let* ((_%loop351942%_
                                                                _%$%g351586351823%_)
                                                               (_%acc351945%_
                                                                _%acc351895%_)
                                                               (_%seed351948%_
                                                                _%seed351896%_)
                                                               (_%family351951%_
                                                                _%family351576%_)
                                                               (_%position351954%_
                                                                _%i351897%_)
                                                               (_%arity351957%_
                                                                _%arity351893%_)
                                                               (_%element-type351960%_
                                                                _%element-type351577%_)
                                                               (_%protected351963%_
                                                                (cons _%$%g351586351823%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%acc351895%_ '())))
                       (_%helpers351966%_ '())
                       (_%result351969%_ '#f)
                       (_%element-type351976%_
                        (let ((_%val351973%_ _%element-type351960%_))
                          (if (procedure? _%val351973%_)
                              _%val351973%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/compiler/optimize-loop
                                   'contract:
                                   '(procedure? val)
                                   'value:
                                   _%val351973%_))
                                '#!void)))))
                  (gxc#__make-::spine-builder__%
                   '#f
                   _%loop351942%_
                   _%acc351945%_
                   _%position351954%_
                   _%arity351957%_
                   _%seed351948%_
                   _%family351951%_
                   _%element-type351976%_
                   _%helpers351966%_
                   _%protected351963%_
                   _%result351969%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (if (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%pass352003%_
                                                          _%$%g351584351821%_))
                                                       (let ()
                                                         (##fast-call
                                                          unchecked-slot-ref
                                                          _%pass352003%_
                                                          'result))
                                                       '#f))))
                                           '#f)))
                                    (_%__kont360079360080%_ (lambda () '#f)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%__stx360075360076%_))
                                    (let ((_%$%e351902351924%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%__stx360075360076%_))))
                                      (let ((_%$%tl351904351929%_
                                             (##cdr _%$%e351902351924%_))
                                            (_%$%hd351903351927%_
                                             (##car _%$%e351902351924%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd351903351927%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#quote
                                                   _%$%hd351903351927%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl351904351929%_))
                                                    (let ((_%$%e351905351932%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl351904351929%_))))
                                                      (let ((_%$%tl351907351937%_
                                                             (##cdr _%$%e351905351932%_))
                                                            (_%$%hd351906351935%_
                                                             (##car _%$%e351905351932%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%hd351906351935%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-null? _%$%tl351907351937%_))
                        (_%__kont360077360078%_)
                        (_%__kont360079360080%_))
                    (_%__kont360079360080%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont360079360080%_))
                                                (_%__kont360079360080%_))
                                            (_%__kont360079360080%_))))
                                    (_%__kont360079360080%_))))))
                         (__tmp360528
                          (let ((__tmp360529
                                 (lambda (_%$%g352008352011%_
                                          _%$%g352009352013%_)
                                   (cons _%$%g352008352011%_
                                         _%$%g352009352013%_))))
                            (##fast-call
                             foldr__0
                             __tmp360529
                             '()
                             _%$%g351585351822%_)))
                         (__tmp360526
                          (let ((__tmp360527
                                 (lambda (_%$%g352015352018%_
                                          _%$%g352016352020%_)
                                   (cons _%$%g352015352018%_
                                         _%$%g352016352020%_))))
                            (##fast-call
                             foldr__0
                             __tmp360527
                             '()
                             _%$%g351582351819%_)))
                         (__tmp360525 (##iota _%arity351893%_)))
                     (declare (not safe))
                     (ormap__2
                      __tmp360530
                      __tmp360528
                      __tmp360526
                      __tmp360525)))))
              (_%__kont360111360112%_ (lambda () '#f)))
          (let ((_%__match360194360195%_
                 (lambda (_%$%e351587351663%_
                          _%$%hd351588351666%_
                          _%$%tl351589351668%_
                          _%$%e351590351671%_
                          _%$%hd351591351674%_
                          _%$%tl351592351676%_
                          _%$%e351593351679%_
                          _%$%hd351594351682%_
                          _%$%tl351595351684%_
                          _%$%e351596351687%_
                          _%$%hd351597351690%_
                          _%$%tl351598351692%_
                          _%$%e351599351695%_
                          _%$%hd351600351698%_
                          _%$%tl351601351700%_
                          _%$%e351602351703%_
                          _%$%hd351603351706%_
                          _%$%tl351604351708%_
                          _%$%e351605351711%_
                          _%$%hd351606351714%_
                          _%$%tl351607351716%_
                          _%$%e351608351719%_
                          _%$%hd351609351722%_
                          _%$%tl351610351724%_
                          _%$%e351611351727%_
                          _%$%hd351612351730%_
                          _%$%tl351613351732%_
                          _%$%e351614351735%_
                          _%$%hd351615351738%_
                          _%$%tl351616351740%_
                          _%__splice360107360108%_
                          _%$%target351617351743%_
                          _%$%tl351619351745%_)
                   (letrec ((_%$%loop351620351748%_
                             (lambda (_%$%hd351618351751%_
                                      _%$%formal351624351753%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd351618351751%_))
                                   (let ((_%$%e351621351755%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd351618351751%_))))
                                     (let ((_%$%lp-tl351623351760%_
                                            (##cdr _%$%e351621351755%_))
                                           (_%$%lp-hd351622351758%_
                                            (##car _%$%e351621351755%_)))
                                       (let ((__tmp360531
                                              (cons _%$%lp-hd351622351758%_
                                                    _%$%formal351624351753%_)))
                                         (declare (not safe))
                                         (_%$%loop351620351748%_
                                          _%$%lp-tl351623351760%_
                                          __tmp360531))))
                                   (let ((_%$%formal351625351763%_
                                          (reverse _%$%formal351624351753%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl351616351740%_))
                                         (let ((_%$%e351626351765%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl351616351740%_))))
                                           (let ((_%$%tl351628351770%_
                                                  (##cdr _%$%e351626351765%_))
                                                 (_%$%hd351627351768%_
                                                  (##car _%$%e351626351765%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl351628351770%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl351610351724%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl351601351700%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl351598351692%_))
                                                             (let ((_%$%e351629351773%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl351598351692%_))))
                       (let ((_%$%tl351631351778%_ (##cdr _%$%e351629351773%_))
                             (_%$%hd351630351776%_
                              (##car _%$%e351629351773%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd351630351776%_))
                             (let ((_%$%e351632351781%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd351630351776%_))))
                               (let ((_%$%tl351634351786%_
                                      (##cdr _%$%e351632351781%_))
                                     (_%$%hd351633351784%_
                                      (##car _%$%e351632351781%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd351633351784%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '%#ref
                                            _%$%hd351633351784%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl351634351786%_))
                                             (let ((_%$%e351635351789%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl351634351786%_))))
                                               (let ((_%$%tl351637351794%_
                                                      (##cdr _%$%e351635351789%_))
                                                     (_%$%hd351636351792%_
                                                      (##car _%$%e351635351789%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl351637351794%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl351631351778%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl351592351676%_))
                                                             (let ((_%__splice360109360110%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice->vector
                               _%$%tl351592351676%_
                               '0))))
                       (let ((_%$%tl351640351799%_
                              (##vector-ref _%__splice360109360110%_ '1))
                             (_%$%target351638351797%_
                              (##vector-ref _%__splice360109360110%_ '0)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl351640351799%_))
                             (letrec ((_%$%loop351641351802%_
                                       (lambda (_%$%hd351639351805%_
                                                _%$%init351645351807%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd351639351805%_))
                                             (let ((_%$%e351642351809%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd351639351805%_))))
                                               (let ((_%$%lp-tl351644351814%_
                                                      (##cdr _%$%e351642351809%_))
                                                     (_%$%lp-hd351643351812%_
                                                      (##car _%$%e351642351809%_)))
                                                 (let ((__tmp360532
                                                        (cons _%$%lp-hd351643351812%_
                                                              _%$%init351645351807%_)))
                                                   (declare (not safe))
                                                   (_%$%loop351641351802%_
                                                    _%$%lp-tl351644351814%_
                                                    __tmp360532))))
                                             (let ((_%$%init351646351817%_
                                                    (reverse _%$%init351645351807%_)))
                                               (let ((_%$%g351582351819%_
                                                      _%$%init351646351817%_)
                                                     (_%$%g351583351820%_
                                                      _%$%hd351636351792%_)
                                                     (_%$%g351584351821%_
                                                      _%$%hd351627351768%_)
                                                     (_%$%g351585351822%_
                                                      _%$%formal351625351763%_)
                                                     (_%$%g351586351823%_
                                                      _%$%hd351606351714%_))
                                                 (if (and (let ()
                                                            (##fast-call
                                                             gxc#compile-free-identifier=?
                                                             _%$%g351586351823%_
                                                             _%$%g351583351820%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#mutable-binding?
                         _%$%g351586351823%_))
                      '#f
                      (##fx= (length (let ((__tmp360533
                                            (lambda (_%$%g351871351874%_
                                                     _%$%g351872351876%_)
                                              (cons _%$%g351871351874%_
                                                    _%$%g351872351876%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp360533
                                        '()
                                        _%$%g351585351822%_)))
                             (length (let ((__tmp360534
                                            (lambda (_%$%g351878351881%_
                                                     _%$%g351879351883%_)
                                              (cons _%$%g351878351881%_
                                                    _%$%g351879351883%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp360534
                                        '()
                                        _%$%g351582351819%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont360105360106%_
                                                      _%$%g351582351819%_
                                                      _%$%g351583351820%_
                                                      _%$%g351584351821%_
                                                      _%$%g351585351822%_
                                                      _%$%g351586351823%_)
                                                     (_%__kont360111360112%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop351641351802%_
                                  _%$%target351638351797%_
                                  '())))
                             (_%__kont360111360112%_))))
                     (_%__kont360111360112%_))
                 (_%__kont360111360112%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont360111360112%_))))
                                             (_%__kont360111360112%_))
                                         (_%__kont360111360112%_))
                                     (_%__kont360111360112%_))))
                             (_%__kont360111360112%_))))
                     (_%__kont360111360112%_))
                 (_%__kont360111360112%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont360111360112%_))
                                                 (_%__kont360111360112%_))))
                                         (_%__kont360111360112%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop351620351748%_
                        _%$%target351617351743%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx360103360104%_))
                (let ((_%$%e351587351663%_
                       (let () (##fast-call gx#stx-e _%__stx360103360104%_))))
                  (let ((_%$%tl351589351668%_ (##cdr _%$%e351587351663%_))
                        (_%$%hd351588351666%_ (##car _%$%e351587351663%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd351588351666%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd351588351666%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl351589351668%_))
                                (let ((_%$%e351590351671%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl351589351668%_))))
                                  (let ((_%$%tl351592351676%_
                                         (##cdr _%$%e351590351671%_))
                                        (_%$%hd351591351674%_
                                         (##car _%$%e351590351671%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd351591351674%_))
                                        (let ((_%$%e351593351679%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd351591351674%_))))
                                          (let ((_%$%tl351595351684%_
                                                 (##cdr _%$%e351593351679%_))
                                                (_%$%hd351594351682%_
                                                 (##car _%$%e351593351679%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd351594351682%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#letrec-values
                                                       _%$%hd351594351682%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl351595351684%_))
                                                        (let ((_%$%e351596351687%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl351595351684%_))))
                  (let ((_%$%tl351598351692%_ (##cdr _%$%e351596351687%_))
                        (_%$%hd351597351690%_ (##car _%$%e351596351687%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd351597351690%_))
                        (let ((_%$%e351599351695%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd351597351690%_))))
                          (let ((_%$%tl351601351700%_
                                 (##cdr _%$%e351599351695%_))
                                (_%$%hd351600351698%_
                                 (##car _%$%e351599351695%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd351600351698%_))
                                (let ((_%$%e351602351703%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd351600351698%_))))
                                  (let ((_%$%tl351604351708%_
                                         (##cdr _%$%e351602351703%_))
                                        (_%$%hd351603351706%_
                                         (##car _%$%e351602351703%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd351603351706%_))
                                        (let ((_%$%e351605351711%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd351603351706%_))))
                                          (let ((_%$%tl351607351716%_
                                                 (##cdr _%$%e351605351711%_))
                                                (_%$%hd351606351714%_
                                                 (##car _%$%e351605351711%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl351607351716%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl351604351708%_))
                                                    (let ((_%$%e351608351719%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl351604351708%_))))
                                                      (let ((_%$%tl351610351724%_
                                                             (##cdr _%$%e351608351719%_))
                                                            (_%$%hd351609351722%_
                                                             (##car _%$%e351608351719%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd351609351722%_))
                                                            (let ((_%$%e351611351727%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd351609351722%_))))
                      (let ((_%$%tl351613351732%_ (##cdr _%$%e351611351727%_))
                            (_%$%hd351612351730%_ (##car _%$%e351611351727%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd351612351730%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd351612351730%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl351613351732%_))
                                    (let ((_%$%e351614351735%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl351613351732%_))))
                                      (let ((_%$%tl351616351740%_
                                             (##cdr _%$%e351614351735%_))
                                            (_%$%hd351615351738%_
                                             (##car _%$%e351614351735%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair/null?
                                               _%$%hd351615351738%_))
                                            (let ((_%__splice360107360108%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#syntax-split-splice->vector
                                                      _%$%hd351615351738%_
                                                      '0))))
                                              (let ((_%$%tl351619351745%_
                                                     (##vector-ref
                                                      _%__splice360107360108%_
                                                      '1))
                                                    (_%$%target351617351743%_
                                                     (##vector-ref
                                                      _%__splice360107360108%_
                                                      '0)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl351619351745%_))
                                                    (_%__match360194360195%_
                                                     _%$%e351587351663%_
                                                     _%$%hd351588351666%_
                                                     _%$%tl351589351668%_
                                                     _%$%e351590351671%_
                                                     _%$%hd351591351674%_
                                                     _%$%tl351592351676%_
                                                     _%$%e351593351679%_
                                                     _%$%hd351594351682%_
                                                     _%$%tl351595351684%_
                                                     _%$%e351596351687%_
                                                     _%$%hd351597351690%_
                                                     _%$%tl351598351692%_
                                                     _%$%e351599351695%_
                                                     _%$%hd351600351698%_
                                                     _%$%tl351601351700%_
                                                     _%$%e351602351703%_
                                                     _%$%hd351603351706%_
                                                     _%$%tl351604351708%_
                                                     _%$%e351605351711%_
                                                     _%$%hd351606351714%_
                                                     _%$%tl351607351716%_
                                                     _%$%e351608351719%_
                                                     _%$%hd351609351722%_
                                                     _%$%tl351610351724%_
                                                     _%$%e351611351727%_
                                                     _%$%hd351612351730%_
                                                     _%$%tl351613351732%_
                                                     _%$%e351614351735%_
                                                     _%$%hd351615351738%_
                                                     _%$%tl351616351740%_
                                                     _%__splice360107360108%_
                                                     _%$%target351617351743%_
                                                     _%$%tl351619351745%_)
                                                    (_%__kont360111360112%_))))
                                            (_%__kont360111360112%_))))
                                    (_%__kont360111360112%_))
                                (_%__kont360111360112%_))
                            (_%__kont360111360112%_))))
                    (_%__kont360111360112%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont360111360112%_))
                                                (_%__kont360111360112%_))))
                                        (_%__kont360111360112%_))))
                                (_%__kont360111360112%_))))
                        (_%__kont360111360112%_))))
                (_%__kont360111360112%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont360111360112%_))
                                                (_%__kont360111360112%_))))
                                        (_%__kont360111360112%_))))
                                (_%__kont360111360112%_))
                            (_%__kont360111360112%_))
                        (_%__kont360111360112%_))))
                (_%__kont360111360112%_))))))))
