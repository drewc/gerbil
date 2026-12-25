(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gerbil/interpreter#::interpreter-calls::t
    (let ((__tmp490297 (list gxc#::collect-proof-bindings::t))
          (__tmp490296 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-calls::t
       '::interpreter-calls
       __tmp490297
       '(record guards)
       __tmp490296
       '#f)))
  (define gerbil/interpreter#::interpreter-calls?
    (let ()
      (##fast-call
       __make-class-predicate
       gerbil/interpreter#::interpreter-calls::t)))
  (define gerbil/interpreter#::interpreter-calls-record
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#::interpreter-calls-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#::interpreter-calls-visit
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#::interpreter-calls-record-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#::interpreter-calls-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#::interpreter-calls-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#&::interpreter-calls-record
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#&::interpreter-calls-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-calls-visit
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#&::interpreter-calls-record-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'record)))
  (define gerbil/interpreter#&::interpreter-calls-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-calls-unchecked-visit-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-calls::t
       'visit)))
  (define gerbil/interpreter#__make-::interpreter-calls__%
    (lambda (_%@@keywords489883%_
             _%$%visit489878489884%_
             _%$%record489879489886%_
             _%$%guards489880489888%_)
      (let* ((_%visit489891%_
              (if (eq? _%$%visit489878489884%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit489878489884%_))
             (_%record489893%_
              (if (eq? _%$%record489879489886%_ absent-value)
                  '#f
                  _%$%record489879489886%_))
             (_%guards489895%_
              (if (eq? _%$%guards489880489888%_ absent-value)
                  '#f
                  _%$%guards489880489888%_))
             (_%visit489907%_ _%visit489891%_))
        (##structure
         gerbil/interpreter#::interpreter-calls::t
         _%visit489907%_
         _%record489893%_
         _%guards489895%_))))
  (define gerbil/interpreter#__make-::interpreter-calls__@
    (letrec ((_g490301_
              (lambda (_g490302_
                       #!optional
                       (_g490304_ '#!missing-argument)
                       #!rest
                       _g490303_)
                (if (##vector? _g490302_)
                    (let _g490305_ ((_g490307_ _g490304_) (_g490308_ #f))
                      (cond ((##not (##pair? _g490307_))
                             (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g490304_))
                            ((##keyword? (##car _g490307_))
                             (let _g490306_ ((_g490307_ _g490307_)
                                             (_g490298_ absent-value)
                                             (_g490299_ absent-value)
                                             (_g490300_ absent-value))
                               (if (##pair? _g490307_)
                                   (let ((_g490309_ (##car _g490307_))
                                         (_g490310_ (##cdr _g490307_)))
                                     (cond ((##not (##pair? _g490310_))
                                            (##apply keyword-dispatch
                                                     _g490302_
                                                     _g490301_
                                                     _g490304_))
                                           ((and (##eq? _g490309_ 'visit:)
                                                 (##eq? _g490298_
                                                        absent-value))
                                            (_g490306_
                                             (##cdr _g490310_)
                                             (##car _g490310_)
                                             _g490299_
                                             _g490300_))
                                           ((and (##eq? _g490309_ 'record:)
                                                 (##eq? _g490299_
                                                        absent-value))
                                            (_g490306_
                                             (##cdr _g490310_)
                                             _g490298_
                                             (##car _g490310_)
                                             _g490300_))
                                           ((and (##eq? _g490309_ 'guards:)
                                                 (##eq? _g490300_
                                                        absent-value))
                                            (_g490306_
                                             (##cdr _g490310_)
                                             _g490298_
                                             _g490299_
                                             (##car _g490310_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g490302_
                                                     _g490301_
                                                     _g490304_))))
                                   (if _g490308_
                                       (begin
                                         (##set-cdr! _g490308_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-calls__%
                                                  #f
                                                  _g490298_
                                                  _g490299_
                                                  _g490300_
                                                  _g490304_))
                                       (gerbil/interpreter#__make-::interpreter-calls__%
                                        #f
                                        _g490298_
                                        _g490299_
                                        _g490300_)))))
                            ((or (##eq? (##car _g490307_) '#!key)
                                 (##eq? (##car _g490307_) '#!rest))
                             (##apply keyword-dispatch
                                      _g490302_
                                      _g490301_
                                      _g490304_))
                            (else (_g490305_ (##cdr _g490307_) _g490307_))))
                    (##apply gerbil/interpreter#__make-::interpreter-calls__%
                             _g490302_
                             (symbolic-table-ref
                              _g490302_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g490302_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g490302_
                              'guards:
                              absent-value)
                             (if (##eq? _g490304_ '#!missing-argument)
                                 _g490303_
                                 (##cons _g490304_ _g490303_)))))))
      _g490301_))
  (define gerbil/interpreter#__make-::interpreter-calls
    (lambda _%$%args489881489929%_
      (gerbil/interpreter#__make-::interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args489881489929%_)))
  (define gerbil/interpreter#make-::interpreter-calls__%
    (lambda (_%@@keywords489823%_
             _%$%visit489818489824%_
             _%$%record489819489826%_
             _%$%guards489820489828%_)
      (let* ((_%visit489831%_
              (if (eq? _%$%visit489818489824%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit489818489824%_))
             (_%record489833%_
              (if (eq? _%$%record489819489826%_ absent-value)
                  '#f
                  _%$%record489819489826%_))
             (_%guards489836%_
              (if (eq? _%$%guards489820489828%_ absent-value)
                  '#f
                  _%$%guards489820489828%_))
             (_%visit489852%_
              (let ((_%val489849%_ _%visit489831%_))
                (if (procedure? _%val489849%_)
                    _%val489849%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val489849%_))
                      '#!void)))))
        (gerbil/interpreter#__make-::interpreter-calls__%
         '#f
         _%visit489852%_
         _%record489833%_
         _%guards489836%_))))
  (define gerbil/interpreter#make-::interpreter-calls__@
    (letrec ((_g490314_
              (lambda (_g490315_
                       #!optional
                       (_g490317_ '#!missing-argument)
                       #!rest
                       _g490316_)
                (if (##vector? _g490315_)
                    (let _g490318_ ((_g490320_ _g490317_) (_g490321_ #f))
                      (cond ((##not (##pair? _g490320_))
                             (##apply gerbil/interpreter#make-::interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g490317_))
                            ((##keyword? (##car _g490320_))
                             (let _g490319_ ((_g490320_ _g490320_)
                                             (_g490311_ absent-value)
                                             (_g490312_ absent-value)
                                             (_g490313_ absent-value))
                               (if (##pair? _g490320_)
                                   (let ((_g490322_ (##car _g490320_))
                                         (_g490323_ (##cdr _g490320_)))
                                     (cond ((##not (##pair? _g490323_))
                                            (##apply keyword-dispatch
                                                     _g490315_
                                                     _g490314_
                                                     _g490317_))
                                           ((and (##eq? _g490322_ 'visit:)
                                                 (##eq? _g490311_
                                                        absent-value))
                                            (_g490319_
                                             (##cdr _g490323_)
                                             (##car _g490323_)
                                             _g490312_
                                             _g490313_))
                                           ((and (##eq? _g490322_ 'record:)
                                                 (##eq? _g490312_
                                                        absent-value))
                                            (_g490319_
                                             (##cdr _g490323_)
                                             _g490311_
                                             (##car _g490323_)
                                             _g490313_))
                                           ((and (##eq? _g490322_ 'guards:)
                                                 (##eq? _g490313_
                                                        absent-value))
                                            (_g490319_
                                             (##cdr _g490323_)
                                             _g490311_
                                             _g490312_
                                             (##car _g490323_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g490315_
                                                     _g490314_
                                                     _g490317_))))
                                   (if _g490321_
                                       (begin
                                         (##set-cdr! _g490321_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-calls__%
                                                  #f
                                                  _g490311_
                                                  _g490312_
                                                  _g490313_
                                                  _g490317_))
                                       (gerbil/interpreter#make-::interpreter-calls__%
                                        #f
                                        _g490311_
                                        _g490312_
                                        _g490313_)))))
                            ((or (##eq? (##car _g490320_) '#!key)
                                 (##eq? (##car _g490320_) '#!rest))
                             (##apply keyword-dispatch
                                      _g490315_
                                      _g490314_
                                      _g490317_))
                            (else (_g490318_ (##cdr _g490320_) _g490320_))))
                    (##apply gerbil/interpreter#make-::interpreter-calls__%
                             _g490315_
                             (symbolic-table-ref
                              _g490315_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g490315_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g490315_
                              'guards:
                              absent-value)
                             (if (##eq? _g490317_ '#!missing-argument)
                                 _g490316_
                                 (##cons _g490317_ _g490316_)))))))
      _g490314_))
  (define gerbil/interpreter#make-::interpreter-calls
    (lambda _%$%args489821489874%_
      (gerbil/interpreter#make-::interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args489821489874%_)))
  (define gerbil/interpreter#__::interpreter-calls-visit-set!
    (lambda (_%$obj489792%_ _%visit489793%_)
      (let* ((_%$obj489802%_ _%$obj489792%_) (_%visit489807%_ _%visit489793%_))
        (##unchecked-structure-set!
         _%$obj489802%_
         _%visit489807%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-calls-visit-set!
    (lambda (_%$obj489759%_ _%visit489761%_)
      (let* ((_%$obj489774%_
              (let ((_%val489771%_ _%$obj489759%_))
                (if (##structure-direct-instance-of?
                     _%val489771%_
                     'gerbil/interpreter#::interpreter-calls::t)
                    _%val489771%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(::interpreter-calls? val)
                         'value:
                         _%val489771%_))
                      '#!void))))
             (_%visit489782%_
              (let ((_%val489779%_ _%visit489761%_))
                (if (procedure? _%val489779%_)
                    _%val489779%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val489779%_))
                      '#!void)))))
        (gerbil/interpreter#__::interpreter-calls-visit-set!
         _%$obj489774%_
         _%visit489782%_))))
  (define gerbil/interpreter#::interpreter-calls-bind-methods!
    (let ((__tmp490324
           (lambda ()
             (force gxc#::collect-proof-bindings-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#module
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#begin-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#define-syntax
                gxc#void-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#begin-annotation
                gerbil/interpreter#record-return%))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-calls::t
                '%#call
                gerbil/interpreter#record-call%))
             (let ()
               (##fast-call
                __seal-class!
                gerbil/interpreter#::interpreter-calls::t)))))
      (##fast-call make-atomic-promise __tmp490324)))
  (define gerbil/interpreter#__collect-interpreter-calls__%
    (lambda (_%@@keywords489684%_
             _%$%visit489679489685%_
             _%$%record489680489686%_
             _%$%guards489681489687%_
             _%stx489688%_)
      (let* ((_%visit489690%_
              (if (eq? _%$%visit489679489685%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit489679489685%_))
             (_%record489692%_
              (if (eq? _%$%record489680489686%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record489680489686%_))
             (_%guards489694%_
              (if (eq? _%$%guards489681489687%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards489681489687%_))
             (_%visit489706%_ _%visit489690%_))
        (force gerbil/interpreter#::interpreter-calls-bind-methods!)
        (let* ((_%self489740%_
                (let* ((_%visit489718%_ _%visit489706%_)
                       (_%record489721%_ _%record489692%_)
                       (_%guards489724%_ _%guards489694%_)
                       (_%visit489731%_
                        (let ((_%val489728%_ _%visit489718%_)) _%val489728%_)))
                  (gerbil/interpreter#__make-::interpreter-calls__%
                   '#f
                   _%visit489731%_
                   _%record489721%_
                   _%guards489724%_)))
               (__tmp490325
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self489740%_
                     _%stx489688%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp490325
           gxc#current-compile-method
           _%self489740%_)))))
  (define gerbil/interpreter#__collect-interpreter-calls__@
    (letrec ((_g490329_
              (lambda (_g490330_
                       #!optional
                       (_g490332_ '#!missing-argument)
                       #!rest
                       _g490331_)
                (if (##vector? _g490330_)
                    (let _g490333_ ((_g490335_ _g490332_) (_g490336_ #f))
                      (cond ((##not (##pair? _g490335_))
                             (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g490332_))
                            ((##keyword? (##car _g490335_))
                             (let _g490334_ ((_g490335_ _g490335_)
                                             (_g490326_ absent-value)
                                             (_g490327_ absent-value)
                                             (_g490328_ absent-value))
                               (if (##pair? _g490335_)
                                   (let ((_g490337_ (##car _g490335_))
                                         (_g490338_ (##cdr _g490335_)))
                                     (cond ((##not (##pair? _g490338_))
                                            (##apply keyword-dispatch
                                                     _g490330_
                                                     _g490329_
                                                     _g490332_))
                                           ((and (##eq? _g490337_ 'visit:)
                                                 (##eq? _g490326_
                                                        absent-value))
                                            (_g490334_
                                             (##cdr _g490338_)
                                             (##car _g490338_)
                                             _g490327_
                                             _g490328_))
                                           ((and (##eq? _g490337_ 'record:)
                                                 (##eq? _g490327_
                                                        absent-value))
                                            (_g490334_
                                             (##cdr _g490338_)
                                             _g490326_
                                             (##car _g490338_)
                                             _g490328_))
                                           ((and (##eq? _g490337_ 'guards:)
                                                 (##eq? _g490328_
                                                        absent-value))
                                            (_g490334_
                                             (##cdr _g490338_)
                                             _g490326_
                                             _g490327_
                                             (##car _g490338_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g490330_
                                                     _g490329_
                                                     _g490332_))))
                                   (if _g490336_
                                       (begin
                                         (##set-cdr! _g490336_ '())
                                         (##apply gerbil/interpreter#__collect-interpreter-calls__%
                                                  #f
                                                  _g490326_
                                                  _g490327_
                                                  _g490328_
                                                  _g490332_))
                                       (gerbil/interpreter#__collect-interpreter-calls__%
                                        #f
                                        _g490326_
                                        _g490327_
                                        _g490328_)))))
                            ((or (##eq? (##car _g490335_) '#!key)
                                 (##eq? (##car _g490335_) '#!rest))
                             (##apply keyword-dispatch
                                      _g490330_
                                      _g490329_
                                      _g490332_))
                            (else (_g490333_ (##cdr _g490335_) _g490335_))))
                    (##apply gerbil/interpreter#__collect-interpreter-calls__%
                             _g490330_
                             (symbolic-table-ref
                              _g490330_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g490330_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g490330_
                              'guards:
                              absent-value)
                             (if (##eq? _g490332_ '#!missing-argument)
                                 _g490331_
                                 (##cons _g490332_ _g490331_)))))))
      _g490329_))
  (define gerbil/interpreter#__collect-interpreter-calls
    (lambda _%$%args489682489755%_
      (gerbil/interpreter#__collect-interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args489682489755%_)))
  (define gerbil/interpreter#collect-interpreter-calls__%
    (lambda (_%@@keywords489627%_
             _%$%visit489622489628%_
             _%$%record489623489629%_
             _%$%guards489624489630%_
             _%stx489631%_)
      (let* ((_%visit489634%_
              (if (eq? _%$%visit489622489628%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'visit:))
                  _%$%visit489622489628%_))
             (_%record489636%_
              (if (eq? _%$%record489623489629%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'record:))
                  _%$%record489623489629%_))
             (_%guards489638%_
              (if (eq? _%$%guards489624489630%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards489624489630%_))
             (_%visit489653%_
              (let ((_%val489650%_ _%visit489634%_))
                (if (procedure? _%val489650%_)
                    _%val489650%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val489650%_))
                      '#!void)))))
        (gerbil/interpreter#__collect-interpreter-calls__%
         '#f
         _%visit489653%_
         _%record489636%_
         _%guards489638%_
         _%stx489631%_))))
  (define gerbil/interpreter#collect-interpreter-calls__@
    (letrec ((_g490342_
              (lambda (_g490343_
                       #!optional
                       (_g490345_ '#!missing-argument)
                       #!rest
                       _g490344_)
                (if (##vector? _g490343_)
                    (let _g490346_ ((_g490348_ _g490345_) (_g490349_ #f))
                      (cond ((##not (##pair? _g490348_))
                             (##apply gerbil/interpreter#collect-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g490345_))
                            ((##keyword? (##car _g490348_))
                             (let _g490347_ ((_g490348_ _g490348_)
                                             (_g490339_ absent-value)
                                             (_g490340_ absent-value)
                                             (_g490341_ absent-value))
                               (if (##pair? _g490348_)
                                   (let ((_g490350_ (##car _g490348_))
                                         (_g490351_ (##cdr _g490348_)))
                                     (cond ((##not (##pair? _g490351_))
                                            (##apply keyword-dispatch
                                                     _g490343_
                                                     _g490342_
                                                     _g490345_))
                                           ((and (##eq? _g490350_ 'visit:)
                                                 (##eq? _g490339_
                                                        absent-value))
                                            (_g490347_
                                             (##cdr _g490351_)
                                             (##car _g490351_)
                                             _g490340_
                                             _g490341_))
                                           ((and (##eq? _g490350_ 'record:)
                                                 (##eq? _g490340_
                                                        absent-value))
                                            (_g490347_
                                             (##cdr _g490351_)
                                             _g490339_
                                             (##car _g490351_)
                                             _g490341_))
                                           ((and (##eq? _g490350_ 'guards:)
                                                 (##eq? _g490341_
                                                        absent-value))
                                            (_g490347_
                                             (##cdr _g490351_)
                                             _g490339_
                                             _g490340_
                                             (##car _g490351_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g490343_
                                                     _g490342_
                                                     _g490345_))))
                                   (if _g490349_
                                       (begin
                                         (##set-cdr! _g490349_ '())
                                         (##apply gerbil/interpreter#collect-interpreter-calls__%
                                                  #f
                                                  _g490339_
                                                  _g490340_
                                                  _g490341_
                                                  _g490345_))
                                       (gerbil/interpreter#collect-interpreter-calls__%
                                        #f
                                        _g490339_
                                        _g490340_
                                        _g490341_)))))
                            ((or (##eq? (##car _g490348_) '#!key)
                                 (##eq? (##car _g490348_) '#!rest))
                             (##apply keyword-dispatch
                                      _g490343_
                                      _g490342_
                                      _g490345_))
                            (else (_g490346_ (##cdr _g490348_) _g490348_))))
                    (##apply gerbil/interpreter#collect-interpreter-calls__%
                             _g490343_
                             (symbolic-table-ref
                              _g490343_
                              'visit:
                              absent-value)
                             (symbolic-table-ref
                              _g490343_
                              'record:
                              absent-value)
                             (symbolic-table-ref
                              _g490343_
                              'guards:
                              absent-value)
                             (if (##eq? _g490345_ '#!missing-argument)
                                 _g490344_
                                 (##cons _g490345_ _g490344_)))))))
      _g490342_))
  (define gerbil/interpreter#collect-interpreter-calls
    (lambda _%$%args489625489675%_
      (gerbil/interpreter#collect-interpreter-calls__@
       '#(#f
          #f
          #f
          guards:
          #f
          record:
          #f
          #f
          #f
          #f
          #f
          #f
          #f
          visit:
          #f
          #f
          #f
          #f
          #f)
       _%$%args489625489675%_)))
  (define gerbil/interpreter#__record-call%
    (lambda (_%self489599%_ _%stx489600%_)
      (let ((_%self489609%_ _%self489599%_))
        ((##unchecked-structure-ref _%self489609%_ '2 '#f '#f) _%stx489600%_)
        (let ()
          (##fast-call gxc#apply-operands _%self489609%_ _%stx489600%_)))))
  (define gerbil/interpreter#record-call%
    (lambda (_%self489577%_ _%stx489578%_)
      (let ((_%self489587%_ _%self489577%_))
        (gerbil/interpreter#__record-call% _%self489587%_ _%stx489578%_))))
  (define gerbil/interpreter#__record-return%
    (lambda (_%self489437%_ _%stx489438%_)
      (let ((_%self489447%_ _%self489437%_))
        (let* ((_%__stx489934489935%_ _%stx489438%_)
               (_%$%g489460489482%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx489934489935%_)))))
          (let ((_%__kont489936489937%_
                 (lambda (_%$%g489462489534%_)
                   (let ((_%$%meta489552489554%_
                          (let () (##fast-call gx#stx-e _%$%g489462489534%_))))
                     (if _%$%meta489552489554%_
                         (let* ((_%meta489556%_ _%$%meta489552489554%_)
                                (_%$%_489557489559%_
                                 (let ()
                                   (##fast-call object? _%meta489556%_))))
                           (if _%$%_489557489559%_
                               (let* ((_%_489561%_ _%$%_489557489559%_)
                                      (_%$%contract489562489564%_
                                       (let ()
                                         (##fast-call
                                          method-ref
                                          _%meta489556%_
                                          ':return-contract))))
                                 (if _%$%contract489562489564%_
                                     (let* ((_%contract489566%_
                                             _%$%contract489562489564%_)
                                            (_%$%check489567489569%_
                                             (let ()
                                               (declare (not safe))
                                               (_%contract489566%_
                                                _%meta489556%_))))
                                       (if _%$%check489567489569%_
                                           (let ((_%check489571%_
                                                  _%$%check489567489569%_))
                                             (let ((__tmp490353
                                                    (##unchecked-structure-ref
                                                     _%self489447%_
                                                     '3
                                                     '#f
                                                     '#f))
                                                   (__tmp490352
                                                    (cons _%meta489556%_
                                                          _%check489571%_)))
                                               (##fast-call
                                                hash-put!
                                                __tmp490353
                                                _%stx489438%_
                                                __tmp490352)))
                                           '#f))
                                     '#f))
                               '#f))
                         '#f))))
                (_%__kont489938489939%_ (lambda () '#!void)))
            (if (let () (##fast-call gx#stx-pair? _%__stx489934489935%_))
                (let ((_%$%e489463489494%_
                       (let () (##fast-call gx#stx-e _%__stx489934489935%_))))
                  (let ((_%$%tl489465489499%_ (##cdr _%$%e489463489494%_))
                        (_%$%hd489464489497%_ (##car _%$%e489463489494%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl489465489499%_))
                        (let ((_%$%e489466489502%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl489465489499%_))))
                          (let ((_%$%tl489468489507%_
                                 (##cdr _%$%e489466489502%_))
                                (_%$%hd489467489505%_
                                 (##car _%$%e489466489502%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd489467489505%_))
                                (let ((_%$%e489469489510%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd489467489505%_))))
                                  (let ((_%$%tl489471489515%_
                                         (##cdr _%$%e489469489510%_))
                                        (_%$%hd489470489513%_
                                         (##car _%$%e489469489510%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd489470489513%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@return
                                               _%$%hd489470489513%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl489471489515%_))
                                                (let ((_%$%e489472489518%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl489471489515%_))))
                                                  (let ((_%$%tl489474489523%_
                                                         (##cdr _%$%e489472489518%_))
                                                        (_%$%hd489473489521%_
                                                         (##car _%$%e489472489518%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl489474489523%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl489468489507%_))
                                                            (let ((_%$%e489475489526%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl489468489507%_))))
                      (let ((_%$%tl489477489531%_ (##cdr _%$%e489475489526%_))
                            (_%$%hd489476489529%_ (##car _%$%e489475489526%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl489477489531%_))
                            (_%__kont489936489937%_ _%$%hd489473489521%_)
                            (_%__kont489938489939%_))))
                    (_%__kont489938489939%_))
                (_%__kont489938489939%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont489938489939%_))
                                            (_%__kont489938489939%_))
                                        (_%__kont489938489939%_))))
                                (_%__kont489938489939%_))))
                        (_%__kont489938489939%_))))
                (_%__kont489938489939%_))))
        (let ()
          (##fast-call
           gxc#apply-begin-annotation%
           _%self489447%_
           _%stx489438%_)))))
  (define gerbil/interpreter#record-return%
    (lambda (_%self489415%_ _%stx489416%_)
      (let ((_%self489425%_ _%self489415%_))
        (gerbil/interpreter#__record-return% _%self489425%_ _%stx489416%_))))
  (define gerbil/interpreter#::interpreter-guards::t
    (let ((__tmp490355 (list gxc#::component-guards::t))
          (__tmp490354 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gerbil/interpreter#::interpreter-guards::t
       '::interpreter-guards
       __tmp490355
       '(result)
       __tmp490354
       '#f)))
  (define gerbil/interpreter#::interpreter-guards?
    (let ()
      (##fast-call
       __make-class-predicate
       gerbil/interpreter#::interpreter-guards::t)))
  (define gerbil/interpreter#::interpreter-guards-result
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#::interpreter-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#::interpreter-guards-result-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#::interpreter-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-guards-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#&::interpreter-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#&::interpreter-guards-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-guards::t
       'result)))
  (define gerbil/interpreter#&::interpreter-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gerbil/interpreter#::interpreter-guards::t
       'guards)))
  (define gerbil/interpreter#__make-::interpreter-guards__%
    (lambda (_%@@keywords489371%_
             _%$%guards489367489372%_
             _%$%result489368489374%_)
      (let* ((_%guards489377%_
              (if (eq? _%$%guards489367489372%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards489367489372%_))
             (_%result489379%_
              (if (eq? _%$%result489368489374%_ absent-value)
                  '#f
                  _%$%result489368489374%_))
             (_%guards489390%_ _%guards489377%_))
        (##structure
         gerbil/interpreter#::interpreter-guards::t
         _%guards489390%_
         _%result489379%_))))
  (define gerbil/interpreter#__make-::interpreter-guards__@
    (letrec ((_g490358_
              (lambda (_g490359_
                       #!optional
                       (_g490361_ '#!missing-argument)
                       #!rest
                       _g490360_)
                (if (##vector? _g490359_)
                    (let _g490362_ ((_g490364_ _g490361_) (_g490365_ #f))
                      (cond ((##not (##pair? _g490364_))
                             (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g490361_))
                            ((##keyword? (##car _g490364_))
                             (let _g490363_ ((_g490364_ _g490364_)
                                             (_g490356_ absent-value)
                                             (_g490357_ absent-value))
                               (if (##pair? _g490364_)
                                   (let ((_g490366_ (##car _g490364_))
                                         (_g490367_ (##cdr _g490364_)))
                                     (cond ((##not (##pair? _g490367_))
                                            (##apply keyword-dispatch
                                                     _g490359_
                                                     _g490358_
                                                     _g490361_))
                                           ((and (##eq? _g490366_ 'guards:)
                                                 (##eq? _g490356_
                                                        absent-value))
                                            (_g490363_
                                             (##cdr _g490367_)
                                             (##car _g490367_)
                                             _g490357_))
                                           ((and (##eq? _g490366_ 'result:)
                                                 (##eq? _g490357_
                                                        absent-value))
                                            (_g490363_
                                             (##cdr _g490367_)
                                             _g490356_
                                             (##car _g490367_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g490359_
                                                     _g490358_
                                                     _g490361_))))
                                   (if _g490365_
                                       (begin
                                         (##set-cdr! _g490365_ '())
                                         (##apply gerbil/interpreter#__make-::interpreter-guards__%
                                                  #f
                                                  _g490356_
                                                  _g490357_
                                                  _g490361_))
                                       (gerbil/interpreter#__make-::interpreter-guards__%
                                        #f
                                        _g490356_
                                        _g490357_)))))
                            ((or (##eq? (##car _g490364_) '#!key)
                                 (##eq? (##car _g490364_) '#!rest))
                             (##apply keyword-dispatch
                                      _g490359_
                                      _g490358_
                                      _g490361_))
                            (else (_g490362_ (##cdr _g490364_) _g490364_))))
                    (##apply gerbil/interpreter#__make-::interpreter-guards__%
                             _g490359_
                             (symbolic-table-ref
                              _g490359_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g490359_
                              'result:
                              absent-value)
                             (if (##eq? _g490361_ '#!missing-argument)
                                 _g490360_
                                 (##cons _g490361_ _g490360_)))))))
      _g490358_))
  (define gerbil/interpreter#__make-::interpreter-guards
    (lambda _%$%args489369489412%_
      (gerbil/interpreter#__make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args489369489412%_)))
  (define gerbil/interpreter#make-::interpreter-guards__%
    (lambda (_%@@keywords489321%_
             _%$%guards489317489322%_
             _%$%result489318489324%_)
      (let* ((_%guards489327%_
              (if (eq? _%$%guards489317489322%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards489317489322%_))
             (_%result489329%_
              (if (eq? _%$%result489318489324%_ absent-value)
                  '#f
                  _%$%result489318489324%_))
             (_%guards489341%_
              (let ((_g490291_ _%guards489327%_))
                (if (##structure-direct-instance-of? _g490291_ 'HashTable::t)
                    _g490291_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g490291_))))))
        (gerbil/interpreter#__make-::interpreter-guards__%
         '#f
         _%guards489341%_
         _%result489329%_))))
  (define gerbil/interpreter#make-::interpreter-guards__@
    (letrec ((_g490370_
              (lambda (_g490371_
                       #!optional
                       (_g490373_ '#!missing-argument)
                       #!rest
                       _g490372_)
                (if (##vector? _g490371_)
                    (let _g490374_ ((_g490376_ _g490373_) (_g490377_ #f))
                      (cond ((##not (##pair? _g490376_))
                             (##apply gerbil/interpreter#make-::interpreter-guards__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g490373_))
                            ((##keyword? (##car _g490376_))
                             (let _g490375_ ((_g490376_ _g490376_)
                                             (_g490368_ absent-value)
                                             (_g490369_ absent-value))
                               (if (##pair? _g490376_)
                                   (let ((_g490378_ (##car _g490376_))
                                         (_g490379_ (##cdr _g490376_)))
                                     (cond ((##not (##pair? _g490379_))
                                            (##apply keyword-dispatch
                                                     _g490371_
                                                     _g490370_
                                                     _g490373_))
                                           ((and (##eq? _g490378_ 'guards:)
                                                 (##eq? _g490368_
                                                        absent-value))
                                            (_g490375_
                                             (##cdr _g490379_)
                                             (##car _g490379_)
                                             _g490369_))
                                           ((and (##eq? _g490378_ 'result:)
                                                 (##eq? _g490369_
                                                        absent-value))
                                            (_g490375_
                                             (##cdr _g490379_)
                                             _g490368_
                                             (##car _g490379_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g490371_
                                                     _g490370_
                                                     _g490373_))))
                                   (if _g490377_
                                       (begin
                                         (##set-cdr! _g490377_ '())
                                         (##apply gerbil/interpreter#make-::interpreter-guards__%
                                                  #f
                                                  _g490368_
                                                  _g490369_
                                                  _g490373_))
                                       (gerbil/interpreter#make-::interpreter-guards__%
                                        #f
                                        _g490368_
                                        _g490369_)))))
                            ((or (##eq? (##car _g490376_) '#!key)
                                 (##eq? (##car _g490376_) '#!rest))
                             (##apply keyword-dispatch
                                      _g490371_
                                      _g490370_
                                      _g490373_))
                            (else (_g490374_ (##cdr _g490376_) _g490376_))))
                    (##apply gerbil/interpreter#make-::interpreter-guards__%
                             _g490371_
                             (symbolic-table-ref
                              _g490371_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g490371_
                              'result:
                              absent-value)
                             (if (##eq? _g490373_ '#!missing-argument)
                                 _g490372_
                                 (##cons _g490373_ _g490372_)))))))
      _g490370_))
  (define gerbil/interpreter#make-::interpreter-guards
    (lambda _%$%args489319489363%_
      (gerbil/interpreter#make-::interpreter-guards__@
       '#(result: guards:)
       _%$%args489319489363%_)))
  (define gerbil/interpreter#__::interpreter-guards-guards-set!
    (lambda (_%$obj489291%_ _%guards489292%_)
      (let* ((_%$obj489301%_ _%$obj489291%_)
             (_%guards489306%_ _%guards489292%_))
        (##unchecked-structure-set!
         _%$obj489301%_
         _%guards489306%_
         '1
         '#f
         '#f))))
  (define gerbil/interpreter#::interpreter-guards-guards-set!
    (lambda (_%$obj489261%_ _%guards489263%_)
      (let* ((_%$obj489276%_
              (let ((_%val489273%_ _%$obj489261%_))
                (if (##structure-direct-instance-of?
                     _%val489273%_
                     'gerbil/interpreter#::interpreter-guards::t)
                    _%val489273%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/interpreter
                         'contract:
                         '(::interpreter-guards? val)
                         'value:
                         _%val489273%_))
                      '#!void))))
             (_%guards489281%_
              (let ((_g490292_ _%guards489263%_))
                (if (##structure-direct-instance-of? _g490292_ 'HashTable::t)
                    _g490292_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g490292_))))))
        (gerbil/interpreter#__::interpreter-guards-guards-set!
         _%$obj489276%_
         _%guards489281%_))))
  (define gerbil/interpreter#::interpreter-guards-bind-methods!
    (let ((__tmp490380
           (lambda ()
             (force gxc#::component-guards-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#module
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#begin-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#define-syntax
                gxc#identity-method))
             (let ()
               (##fast-call
                bind-method!__0
                gerbil/interpreter#::interpreter-guards::t
                '%#begin-annotation
                gerbil/interpreter#guard-return%))
             (let ()
               (##fast-call
                __seal-class!
                gerbil/interpreter#::interpreter-guards::t)))))
      (##fast-call make-atomic-promise __tmp490380)))
  (define gerbil/interpreter#__guard-interpreter-calls__%
    (lambda (_%@@keywords489197%_
             _%$%guards489193489198%_
             _%$%result489194489199%_
             _%stx489200%_)
      (let* ((_%guards489202%_
              (if (eq? _%$%guards489193489198%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards489193489198%_))
             (_%result489204%_
              (if (eq? _%$%result489194489199%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result489194489199%_))
             (_%guards489215%_ _%guards489202%_))
        (force gerbil/interpreter#::interpreter-guards-bind-methods!)
        (let* ((_%self489242%_
                (let* ((_%guards489227%_ _%guards489215%_)
                       (_%result489230%_ _%result489204%_)
                       (_%guards489234%_ _%guards489227%_))
                  (gerbil/interpreter#__make-::interpreter-guards__%
                   '#f
                   _%guards489234%_
                   _%result489230%_)))
               (__tmp490381
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self489242%_
                     _%stx489200%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp490381
           gxc#current-compile-method
           _%self489242%_)))))
  (define gerbil/interpreter#__guard-interpreter-calls__@
    (letrec ((_g490384_
              (lambda (_g490385_
                       #!optional
                       (_g490387_ '#!missing-argument)
                       #!rest
                       _g490386_)
                (if (##vector? _g490385_)
                    (let _g490388_ ((_g490390_ _g490387_) (_g490391_ #f))
                      (cond ((##not (##pair? _g490390_))
                             (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g490387_))
                            ((##keyword? (##car _g490390_))
                             (let _g490389_ ((_g490390_ _g490390_)
                                             (_g490382_ absent-value)
                                             (_g490383_ absent-value))
                               (if (##pair? _g490390_)
                                   (let ((_g490392_ (##car _g490390_))
                                         (_g490393_ (##cdr _g490390_)))
                                     (cond ((##not (##pair? _g490393_))
                                            (##apply keyword-dispatch
                                                     _g490385_
                                                     _g490384_
                                                     _g490387_))
                                           ((and (##eq? _g490392_ 'guards:)
                                                 (##eq? _g490382_
                                                        absent-value))
                                            (_g490389_
                                             (##cdr _g490393_)
                                             (##car _g490393_)
                                             _g490383_))
                                           ((and (##eq? _g490392_ 'result:)
                                                 (##eq? _g490383_
                                                        absent-value))
                                            (_g490389_
                                             (##cdr _g490393_)
                                             _g490382_
                                             (##car _g490393_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g490385_
                                                     _g490384_
                                                     _g490387_))))
                                   (if _g490391_
                                       (begin
                                         (##set-cdr! _g490391_ '())
                                         (##apply gerbil/interpreter#__guard-interpreter-calls__%
                                                  #f
                                                  _g490382_
                                                  _g490383_
                                                  _g490387_))
                                       (gerbil/interpreter#__guard-interpreter-calls__%
                                        #f
                                        _g490382_
                                        _g490383_)))))
                            ((or (##eq? (##car _g490390_) '#!key)
                                 (##eq? (##car _g490390_) '#!rest))
                             (##apply keyword-dispatch
                                      _g490385_
                                      _g490384_
                                      _g490387_))
                            (else (_g490388_ (##cdr _g490390_) _g490390_))))
                    (##apply gerbil/interpreter#__guard-interpreter-calls__%
                             _g490385_
                             (symbolic-table-ref
                              _g490385_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g490385_
                              'result:
                              absent-value)
                             (if (##eq? _g490387_ '#!missing-argument)
                                 _g490386_
                                 (##cons _g490387_ _g490386_)))))))
      _g490384_))
  (define gerbil/interpreter#__guard-interpreter-calls
    (lambda _%$%args489195489257%_
      (gerbil/interpreter#__guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args489195489257%_)))
  (define gerbil/interpreter#guard-interpreter-calls__%
    (lambda (_%@@keywords489148%_
             _%$%guards489144489149%_
             _%$%result489145489150%_
             _%stx489151%_)
      (let* ((_%guards489154%_
              (if (eq? _%$%guards489144489149%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards489144489149%_))
             (_%result489156%_
              (if (eq? _%$%result489145489150%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'result:))
                  _%$%result489145489150%_))
             (_%guards489167%_
              (let ((_g490293_ _%guards489154%_))
                (if (##structure-direct-instance-of? _g490293_ 'HashTable::t)
                    _g490293_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g490293_))))))
        (gerbil/interpreter#__guard-interpreter-calls__%
         '#f
         _%guards489167%_
         _%result489156%_
         _%stx489151%_))))
  (define gerbil/interpreter#guard-interpreter-calls__@
    (letrec ((_g490396_
              (lambda (_g490397_
                       #!optional
                       (_g490399_ '#!missing-argument)
                       #!rest
                       _g490398_)
                (if (##vector? _g490397_)
                    (let _g490400_ ((_g490402_ _g490399_) (_g490403_ #f))
                      (cond ((##not (##pair? _g490402_))
                             (##apply gerbil/interpreter#guard-interpreter-calls__%
                                      #f
                                      absent-value
                                      absent-value
                                      _g490399_))
                            ((##keyword? (##car _g490402_))
                             (let _g490401_ ((_g490402_ _g490402_)
                                             (_g490394_ absent-value)
                                             (_g490395_ absent-value))
                               (if (##pair? _g490402_)
                                   (let ((_g490404_ (##car _g490402_))
                                         (_g490405_ (##cdr _g490402_)))
                                     (cond ((##not (##pair? _g490405_))
                                            (##apply keyword-dispatch
                                                     _g490397_
                                                     _g490396_
                                                     _g490399_))
                                           ((and (##eq? _g490404_ 'guards:)
                                                 (##eq? _g490394_
                                                        absent-value))
                                            (_g490401_
                                             (##cdr _g490405_)
                                             (##car _g490405_)
                                             _g490395_))
                                           ((and (##eq? _g490404_ 'result:)
                                                 (##eq? _g490395_
                                                        absent-value))
                                            (_g490401_
                                             (##cdr _g490405_)
                                             _g490394_
                                             (##car _g490405_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g490397_
                                                     _g490396_
                                                     _g490399_))))
                                   (if _g490403_
                                       (begin
                                         (##set-cdr! _g490403_ '())
                                         (##apply gerbil/interpreter#guard-interpreter-calls__%
                                                  #f
                                                  _g490394_
                                                  _g490395_
                                                  _g490399_))
                                       (gerbil/interpreter#guard-interpreter-calls__%
                                        #f
                                        _g490394_
                                        _g490395_)))))
                            ((or (##eq? (##car _g490402_) '#!key)
                                 (##eq? (##car _g490402_) '#!rest))
                             (##apply keyword-dispatch
                                      _g490397_
                                      _g490396_
                                      _g490399_))
                            (else (_g490400_ (##cdr _g490402_) _g490402_))))
                    (##apply gerbil/interpreter#guard-interpreter-calls__%
                             _g490397_
                             (symbolic-table-ref
                              _g490397_
                              'guards:
                              absent-value)
                             (symbolic-table-ref
                              _g490397_
                              'result:
                              absent-value)
                             (if (##eq? _g490399_ '#!missing-argument)
                                 _g490398_
                                 (##cons _g490399_ _g490398_)))))))
      _g490396_))
  (define gerbil/interpreter#guard-interpreter-calls
    (lambda _%$%args489146489189%_
      (gerbil/interpreter#guard-interpreter-calls__@
       '#(result: guards:)
       _%$%args489146489189%_)))
  (define gerbil/interpreter#__guard-return%
    (lambda (_%self488486%_ _%stx488487%_)
      (let ((_%self488496%_ _%self488486%_))
        (letrec ((_%rewrite488508%_
                  (lambda (_%expr489141%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self488496%_
                       _%expr489141%_))))
                 (_%guard488509%_
                  (lambda (_%meta488582%_ _%check488583%_ _%body488584%_)
                    (letrec ((_%matches?488586%_
                              (lambda (_%other489136%_)
                                (if _%other489136%_
                                    (let ((_%$e489138%_
                                           (eq? _%meta488582%_
                                                _%other489136%_)))
                                      (if _%$e489138%_
                                          _%$e489138%_
                                          (let ((__method490294
                                                 (let ()
                                                   (##fast-call
                                                    method-ref
                                                    _%meta488582%_
                                                    ':same-type?))))
                                            (if __method490294
                                                (let ()
                                                  (declare (not safe))
                                                  (__method490294
                                                   _%meta488582%_
                                                   _%other489136%_))
                                                (begin
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"Missing method"
                                                           _%meta488582%_
                                                           ':same-type?))
                                                  '#!void)))))
                                    '#f))))
                      (let _%tail488588%_ ((_%expr488590%_ _%body488584%_))
                        (let* ((_%__stx489980489981%_ _%expr488590%_)
                               (_%$%g488597488693%_
                                (lambda ()
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%__stx489980489981%_)))))
                          (let ((_%__kont489982489983%_
                                 (lambda (_%$%g488599489114%_
                                          _%$%g488600489115%_
                                          _%$%g488601489116%_)
                                   (let ((__tmp490406
                                          (cons '%#if
                                                (cons (let ()
                                                        (declare (not safe))
                                                        (_%rewrite488508%_
                                                         _%$%g488601489116%_))
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail488588%_
                                                               _%$%g488600489115%_))
                                                            (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (declare (not safe))
                            (_%tail488588%_ _%$%g488599489114%_))
                          '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp490406
                                      _%expr488590%_))))
                                (_%__kont489984489985%_
                                 (lambda (_%$%g488614489053%_
                                          _%$%g488615489054%_)
                                   (let ((__tmp490407
                                          (cons '%#begin
                                                (append (map _%rewrite488508%_
                                                             (let ((__tmp490408
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (lambda (_%$%g489069489072%_ _%$%g489070489074%_)
                              (cons _%$%g489069489072%_ _%$%g489070489074%_))))
                       (##fast-call
                        foldr__0
                        __tmp490408
                        '()
                        _%$%g488615489054%_)))
                (cons (let ()
                        (declare (not safe))
                        (_%tail488588%_ _%$%g488614489053%_))
                      '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp490407
                                      _%expr488590%_))))
                                (_%__kont489988489989%_
                                 (lambda (_%$%g488631488882%_
                                          _%$%g488632488883%_
                                          _%$%g488633488884%_
                                          _%$%g488634488885%_)
                                   (let* ((_%$%g488905488928%_
                                           (lambda (_%$%g488906488925%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g488906488925%_))))
                                          (_%$%g488904489000%_
                                           (lambda (_%$%g488906488931%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g488906488931%_))
                                                 (let ((_%$%e488909488933%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%g488906488931%_))))
                                                   (let ((_%$%hd488910488936%_
                                                          (##car _%$%e488909488933%_))
                                                         (_%$%tl488911488938%_
                                                          (##cdr _%$%e488909488933%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair/null?
                                                            _%$%hd488910488936%_))
                                                         (let ((_g490409_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#syntax-split-splice
                           _%$%hd488910488936%_
                           '0))))
                   (begin
                     #!void
                     (let ((_%$%target488912488941%_
                            (##values-ref _g490409_ 0))
                           (_%$%tl488914488943%_ (##values-ref _g490409_ 1)))
                       (if (let ()
                             (##fast-call gx#stx-null? _%$%tl488914488943%_))
                           (letrec ((_%$%loop488915488946%_
                                     (lambda (_%$%hd488913488949%_
                                              _%$%rhs488919488951%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%hd488913488949%_))
                                           (let ((_%$%e488916488953%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#syntax-e
                                                     _%$%hd488913488949%_))))
                                             (let ((_%$%lp-hd488917488956%_
                                                    (##car _%$%e488916488953%_))
                                                   (_%$%lp-tl488918488958%_
                                                    (##cdr _%$%e488916488953%_)))
                                               (let ((__tmp490410
                                                      (cons _%$%lp-hd488917488956%_
                                                            _%$%rhs488919488951%_)))
                                                 (declare (not safe))
                                                 (_%$%loop488915488946%_
                                                  _%$%lp-tl488918488958%_
                                                  __tmp490410))))
                                           (let ((_%$%rhs488920488961%_
                                                  (reverse _%$%rhs488919488951%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl488911488938%_))
                                                 (let ((_%$%e488921488963%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#syntax-e
                                                           _%$%tl488911488938%_))))
                                                   (let ((_%$%hd488922488966%_
                                                          (##car _%$%e488921488963%_))
                                                         (_%$%tl488923488968%_
                                                          (##cdr _%$%e488921488963%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl488923488968%_))
                                                         (let ((__tmp490411
                                                                (cons _%$%g488634488885%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons (begin
                                      (let ()
                                        (declare (not safe))
                                        (gx#syntax-check-splice-targets
                                         _%$%rhs488920488961%_
                                         _%$%g488633488884%_))
                                      (let ((__tmp490412
                                             (lambda (_%$%g488989488993%_
                                                      _%$%g488990488995%_
                                                      _%$%g488991488997%_)
                                               (cons (cons _%$%g488990488995%_
                                                           (cons _%$%g488989488993%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%$%g488991488997%_))))
                                        (##fast-call
                                         foldr__1
                                         __tmp490412
                                         '()
                                         _%$%rhs488920488961%_
                                         _%$%g488633488884%_)))
                                    (cons _%$%hd488922488966%_ '())))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp490411
                    _%expr488590%_))
                 (let ()
                   (declare (not safe))
                   (_%$%g488905488928%_ _%$%g488906488931%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g488905488928%_
                                                    _%$%g488906488931%_))))))))
                             (let ()
                               (declare (not safe))
                               (_%$%loop488915488946%_
                                _%$%target488912488941%_
                                '())))
                           (let ()
                             (declare (not safe))
                             (_%$%g488905488928%_ _%$%g488906488931%_))))))
                 (let ()
                   (declare (not safe))
                   (_%$%g488905488928%_ _%$%g488906488931%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g488905488928%_
                                                    _%$%g488906488931%_)))))
                                          (__tmp490413
                                           (list (map _%rewrite488508%_
                                                      (let ((__tmp490414
                                                             (lambda (_%$%g489002489005%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%$%g489003489007%_)
                       (cons _%$%g489002489005%_ _%$%g489003489007%_))))
                (##fast-call foldr__0 __tmp490414 '() _%$%g488632488883%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%tail488588%_
                                                    _%$%g488631488882%_)))))
                                     (declare (not safe))
                                     (_%$%g488904489000%_ __tmp490413))))
                                (_%__kont489992489993%_
                                 (lambda (_%$%g488661488794%_
                                          _%$%g488662488795%_)
                                   (let ()
                                     (declare (not safe))
                                     (_%rewrite488508%_ _%expr488590%_))))
                                (_%__kont489994489995%_
                                 (lambda (_%$%g488678488729%_
                                          _%$%g488679488730%_)
                                   (let ((__tmp490415
                                          (cons '%#begin-annotation
                                                (cons _%$%g488679488730%_
                                                      (cons (let ()
                                                              (declare
                                                                (not safe))
                                                              (_%tail488588%_
                                                               _%$%g488678488729%_))
                                                            '())))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp490415
                                      _%expr488590%_))))
                                (_%__kont489996489997%_
                                 (lambda ()
                                   (if (let ((__tmp490416
                                              ((##unchecked-structure-ref
                                                _%self488496%_
                                                '2
                                                '#f
                                                '#f)
                                               _%expr488590%_)))
                                         (declare (not safe))
                                         (_%matches?488586%_ __tmp490416))
                                       (let ()
                                         (declare (not safe))
                                         (_%rewrite488508%_ _%expr488590%_))
                                       (let ((__tmp490417
                                              (let ((__tmp490418
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%rewrite488508%_
                                                        _%expr488590%_))))
                                                (##fast-call
                                                 gxc#apply-value-check
                                                 _%check488583%_
                                                 __tmp490418))))
                                         (##fast-call
                                          gxc#xform-wrap-source
                                          __tmp490417
                                          _%expr488590%_))))))
                            (let* ((_%__match490127490128%_
                                    (lambda (_%$%e488680488705%_
                                             _%$%hd488681488708%_
                                             _%$%tl488682488710%_
                                             _%$%e488683488713%_
                                             _%$%hd488684488716%_
                                             _%$%tl488685488718%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl488685488718%_))
                                          (let ((_%$%e488686488721%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl488685488718%_))))
                                            (let ((_%$%tl488688488726%_
                                                   (##cdr _%$%e488686488721%_))
                                                  (_%$%hd488687488724%_
                                                   (##car _%$%e488686488721%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl488688488726%_))
                                                  (_%__kont489994489995%_
                                                   _%$%hd488687488724%_
                                                   _%$%hd488684488716%_)
                                                  (_%__kont489996489997%_))))
                                          (_%__kont489996489997%_))))
                                   (_%__match490111490112%_
                                    (lambda (_%$%e488663488754%_
                                             _%$%hd488664488757%_
                                             _%$%tl488665488759%_
                                             _%$%e488666488762%_
                                             _%$%hd488667488765%_
                                             _%$%tl488668488767%_
                                             _%$%e488669488770%_
                                             _%$%hd488670488773%_
                                             _%$%tl488671488775%_
                                             _%$%e488672488778%_
                                             _%$%hd488673488781%_
                                             _%$%tl488674488783%_
                                             _%$%e488675488786%_
                                             _%$%hd488676488789%_
                                             _%$%tl488677488791%_)
                                      (let ((_%$%g488661488794%_
                                             _%$%hd488673488781%_)
                                            (_%$%g488662488795%_
                                             _%$%hd488670488773%_))
                                        (if (and (memq (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%g488662488795%_))
                                                       '(@type @return))
                                                 (let ((__tmp490419
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g488661488794%_))))
                                                   (declare (not safe))
                                                   (_%matches?488586%_
                                                    __tmp490419)))
                                            (_%__kont489992489993%_
                                             _%$%g488661488794%_
                                             _%$%g488662488795%_)
                                            (_%__kont489994489995%_
                                             _%$%hd488676488789%_
                                             _%$%hd488667488765%_)))))
                                   (_%__match490079490080%_
                                    (lambda (_%$%e488663488754%_
                                             _%$%hd488664488757%_
                                             _%$%tl488665488759%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd488664488757%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#begin-annotation
                                                 _%$%hd488664488757%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl488665488759%_))
                                                  (let ((_%$%e488666488762%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl488665488759%_))))
                                                    (let ((_%$%tl488668488767%_
                                                           (##cdr _%$%e488666488762%_))
                                                          (_%$%hd488667488765%_
                                                           (##car _%$%e488666488762%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%hd488667488765%_))
                                                          (let ((_%$%e488669488770%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%hd488667488765%_))))
                    (let ((_%$%tl488671488775%_ (##cdr _%$%e488669488770%_))
                          (_%$%hd488670488773%_ (##car _%$%e488669488770%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl488671488775%_))
                          (let ((_%$%e488672488778%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl488671488775%_))))
                            (let ((_%$%tl488674488783%_
                                   (##cdr _%$%e488672488778%_))
                                  (_%$%hd488673488781%_
                                   (##car _%$%e488672488778%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl488674488783%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl488668488767%_))
                                      (let ((_%$%e488675488786%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl488668488767%_))))
                                        (let ((_%$%tl488677488791%_
                                               (##cdr _%$%e488675488786%_))
                                              (_%$%hd488676488789%_
                                               (##car _%$%e488675488786%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl488677488791%_))
                                              (_%__match490111490112%_
                                               _%$%e488663488754%_
                                               _%$%hd488664488757%_
                                               _%$%tl488665488759%_
                                               _%$%e488666488762%_
                                               _%$%hd488667488765%_
                                               _%$%tl488668488767%_
                                               _%$%e488669488770%_
                                               _%$%hd488670488773%_
                                               _%$%tl488671488775%_
                                               _%$%e488672488778%_
                                               _%$%hd488673488781%_
                                               _%$%tl488674488783%_
                                               _%$%e488675488786%_
                                               _%$%hd488676488789%_
                                               _%$%tl488677488791%_)
                                              (_%__kont489996489997%_))))
                                      (_%__kont489996489997%_))
                                  (_%__match490127490128%_
                                   _%$%e488663488754%_
                                   _%$%hd488664488757%_
                                   _%$%tl488665488759%_
                                   _%$%e488666488762%_
                                   _%$%hd488667488765%_
                                   _%$%tl488668488767%_))))
                          (_%__match490127490128%_
                           _%$%e488663488754%_
                           _%$%hd488664488757%_
                           _%$%tl488665488759%_
                           _%$%e488666488762%_
                           _%$%hd488667488765%_
                           _%$%tl488668488767%_))))
                  (_%__match490127490128%_
                   _%$%e488663488754%_
                   _%$%hd488664488757%_
                   _%$%tl488665488759%_
                   _%$%e488666488762%_
                   _%$%hd488667488765%_
                   _%$%tl488668488767%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont489996489997%_))
                                              (_%__kont489996489997%_))
                                          (_%__kont489996489997%_))))
                                   (_%__match490073490074%_
                                    (lambda (_%$%e488635488818%_
                                             _%$%hd488636488821%_
                                             _%$%tl488637488823%_
                                             _%$%e488638488826%_
                                             _%$%hd488639488829%_
                                             _%$%tl488640488831%_
                                             _%__splice489990489991%_
                                             _%$%target488641488834%_
                                             _%$%tl488643488836%_)
                                      (letrec ((_%$%loop488644488839%_
                                                (lambda (_%$%hd488642488842%_
                                                         _%$%rhs488648488844%_
                                                         _%$%hd488649488845%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd488642488842%_))
                                                      (let ((_%$%e488645488847%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd488642488842%_))))
                                                        (let ((_%$%lp-tl488647488852%_
                                                               (##cdr _%$%e488645488847%_))
                                                              (_%$%lp-hd488646488850%_
                                                               (##car _%$%e488645488847%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%lp-hd488646488850%_))
                      (let ((_%$%e488652488855%_
                             (let ()
                               (##fast-call
                                gx#stx-e
                                _%$%lp-hd488646488850%_))))
                        (let ((_%$%tl488654488860%_
                               (##cdr _%$%e488652488855%_))
                              (_%$%hd488653488858%_
                               (##car _%$%e488652488855%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl488654488860%_))
                              (let ((_%$%e488655488863%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl488654488860%_))))
                                (let ((_%$%tl488657488868%_
                                       (##cdr _%$%e488655488863%_))
                                      (_%$%hd488656488866%_
                                       (##car _%$%e488655488863%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-null?
                                         _%$%tl488657488868%_))
                                      (let ((__tmp490421
                                             (cons _%$%hd488656488866%_
                                                   _%$%rhs488648488844%_))
                                            (__tmp490420
                                             (cons _%$%hd488653488858%_
                                                   _%$%hd488649488845%_)))
                                        (declare (not safe))
                                        (_%$%loop488644488839%_
                                         _%$%lp-tl488647488852%_
                                         __tmp490421
                                         __tmp490420))
                                      (_%__match490079490080%_
                                       _%$%e488635488818%_
                                       _%$%hd488636488821%_
                                       _%$%tl488637488823%_))))
                              (_%__match490079490080%_
                               _%$%e488635488818%_
                               _%$%hd488636488821%_
                               _%$%tl488637488823%_))))
                      (_%__match490079490080%_
                       _%$%e488635488818%_
                       _%$%hd488636488821%_
                       _%$%tl488637488823%_))))
              (let ((_%$%hd488651488872%_ (reverse _%$%hd488649488845%_))
                    (_%$%rhs488650488871%_ (reverse _%$%rhs488648488844%_)))
                (if (let () (##fast-call gx#stx-pair? _%$%tl488640488831%_))
                    (let ((_%$%e488658488874%_
                           (let ()
                             (##fast-call gx#stx-e _%$%tl488640488831%_))))
                      (let ((_%$%tl488660488879%_ (##cdr _%$%e488658488874%_))
                            (_%$%hd488659488877%_ (##car _%$%e488658488874%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl488660488879%_))
                            (let ((_%$%g488631488882%_ _%$%hd488659488877%_)
                                  (_%$%g488632488883%_ _%$%rhs488650488871%_)
                                  (_%$%g488633488884%_ _%$%hd488651488872%_)
                                  (_%$%g488634488885%_ _%$%hd488636488821%_))
                              (if (memq (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%g488634488885%_))
                                        '(%#let-values
                                          %#letrec-values
                                          %#letrec*-values))
                                  (_%__kont489988489989%_
                                   _%$%g488631488882%_
                                   _%$%g488632488883%_
                                   _%$%g488633488884%_
                                   _%$%g488634488885%_)
                                  (_%__match490079490080%_
                                   _%$%e488635488818%_
                                   _%$%hd488636488821%_
                                   _%$%tl488637488823%_)))
                            (_%__match490079490080%_
                             _%$%e488635488818%_
                             _%$%hd488636488821%_
                             _%$%tl488637488823%_))))
                    (_%__match490079490080%_
                     _%$%e488635488818%_
                     _%$%hd488636488821%_
                     _%$%tl488637488823%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop488644488839%_
                                           _%$%target488641488834%_
                                           '()
                                           '())))))
                                   (_%__match490065490066%_
                                    (lambda (_%$%e488635488818%_
                                             _%$%hd488636488821%_
                                             _%$%tl488637488823%_
                                             _%$%e488638488826%_
                                             _%$%hd488639488829%_
                                             _%$%tl488640488831%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair/null?
                                             _%$%hd488639488829%_))
                                          (let ((_%__splice489990489991%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#syntax-split-splice->vector
                                                    _%$%hd488639488829%_
                                                    '0))))
                                            (let ((_%$%tl488643488836%_
                                                   (##vector-ref
                                                    _%__splice489990489991%_
                                                    '1))
                                                  (_%$%target488641488834%_
                                                   (##vector-ref
                                                    _%__splice489990489991%_
                                                    '0)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl488643488836%_))
                                                  (_%__match490073490074%_
                                                   _%$%e488635488818%_
                                                   _%$%hd488636488821%_
                                                   _%$%tl488637488823%_
                                                   _%$%e488638488826%_
                                                   _%$%hd488639488829%_
                                                   _%$%tl488640488831%_
                                                   _%__splice489990489991%_
                                                   _%$%target488641488834%_
                                                   _%$%tl488643488836%_)
                                                  (_%__match490079490080%_
                                                   _%$%e488635488818%_
                                                   _%$%hd488636488821%_
                                                   _%$%tl488637488823%_))))
                                          (_%__match490079490080%_
                                           _%$%e488635488818%_
                                           _%$%hd488636488821%_
                                           _%$%tl488637488823%_))))
                                   (_%__match490059490060%_
                                    (lambda (_%$%e488635488818%_
                                             _%$%hd488636488821%_
                                             _%$%tl488637488823%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl488637488823%_))
                                          (let ((_%$%e488638488826%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl488637488823%_))))
                                            (let ((_%$%tl488640488831%_
                                                   (##cdr _%$%e488638488826%_))
                                                  (_%$%hd488639488829%_
                                                   (##car _%$%e488638488826%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair/null?
                                                     _%$%hd488639488829%_))
                                                  (let ((_%__splice489990489991%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%hd488639488829%_
                                                            '0))))
                                                    (let ((_%$%tl488643488836%_
                                                           (##vector-ref
                                                            _%__splice489990489991%_
                                                            '1))
                                                          (_%$%target488641488834%_
                                                           (##vector-ref
                                                            _%__splice489990489991%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl488643488836%_))
                                                          (_%__match490073490074%_
                                                           _%$%e488635488818%_
                                                           _%$%hd488636488821%_
                                                           _%$%tl488637488823%_
                                                           _%$%e488638488826%_
                                                           _%$%hd488639488829%_
                                                           _%$%tl488640488831%_
                                                           _%__splice489990489991%_
                                                           _%$%target488641488834%_
                                                           _%$%tl488643488836%_)
                                                          (_%__match490079490080%_
                                                           _%$%e488635488818%_
                                                           _%$%hd488636488821%_
                                                           _%$%tl488637488823%_))))
                                                  (_%__match490079490080%_
                                                   _%$%e488635488818%_
                                                   _%$%hd488636488821%_
                                                   _%$%tl488637488823%_))))
                                          (_%__match490079490080%_
                                           _%$%e488635488818%_
                                           _%$%hd488636488821%_
                                           _%$%tl488637488823%_))))
                                   (_%__match490053490054%_
                                    (lambda (_%$%e488616489015%_
                                             _%$%hd488617489018%_
                                             _%$%tl488618489020%_
                                             _%__splice489986489987%_
                                             _%$%target488619489023%_
                                             _%$%tl488621489025%_
                                             _%$%e488628489028%_
                                             _%$%hd488629489031%_
                                             _%$%tl488630489033%_)
                                      (letrec ((_%$%loop488622489036%_
                                                (lambda (_%$%hd488620489039%_
                                                         _%$%step488626489041%_)
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%hd488620489039%_))
                                                      (let ((_%$%e488623489043%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%hd488620489039%_))))
                                                        (let ((_%$%lp-tl488625489048%_
                                                               (##cdr _%$%e488623489043%_))
                                                              (_%$%lp-hd488624489046%_
                                                               (##car _%$%e488623489043%_)))
                                                          (let ((__tmp490422
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons _%$%lp-hd488624489046%_
                               _%$%step488626489041%_)))
                    (declare (not safe))
                    (_%$%loop488622489036%_
                     _%$%lp-tl488625489048%_
                     __tmp490422))))
              (let ((_%$%step488627489051%_ (reverse _%$%step488626489041%_)))
                (_%__kont489984489985%_
                 _%$%hd488629489031%_
                 _%$%step488627489051%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                        (let ()
                                          (declare (not safe))
                                          (_%$%loop488622489036%_
                                           _%$%target488619489023%_
                                           '())))))
                                   (_%__match490035490036%_
                                    (lambda (_%$%e488616489015%_
                                             _%$%hd488617489018%_
                                             _%$%tl488618489020%_)
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#begin
                                             _%$%hd488617489018%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair/null?
                                                 _%$%tl488618489020%_))
                                              (if (fx>= (let ()
                                                          (##fast-call
                                                           gx#stx-length
                                                           _%$%tl488618489020%_))
                                                        '1)
                                                  (let ((_%__splice489986489987%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#syntax-split-splice->vector
                                                            _%$%tl488618489020%_
                                                            '1))))
                                                    (let ((_%$%tl488621489025%_
                                                           (##vector-ref
                                                            _%__splice489986489987%_
                                                            '1))
                                                          (_%$%target488619489023%_
                                                           (##vector-ref
                                                            _%__splice489986489987%_
                                                            '0)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl488621489025%_))
                                                          (let ((_%$%e488628489028%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl488621489025%_))))
                    (let ((_%$%tl488630489033%_ (##cdr _%$%e488628489028%_))
                          (_%$%hd488629489031%_ (##car _%$%e488628489028%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl488630489033%_))
                          (_%__match490053490054%_
                           _%$%e488616489015%_
                           _%$%hd488617489018%_
                           _%$%tl488618489020%_
                           _%__splice489986489987%_
                           _%$%target488619489023%_
                           _%$%tl488621489025%_
                           _%$%e488628489028%_
                           _%$%hd488629489031%_
                           _%$%tl488630489033%_)
                          (_%__match490059490060%_
                           _%$%e488616489015%_
                           _%$%hd488617489018%_
                           _%$%tl488618489020%_))))
                  (_%__match490059490060%_
                   _%$%e488616489015%_
                   _%$%hd488617489018%_
                   _%$%tl488618489020%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__match490059490060%_
                                                   _%$%e488616489015%_
                                                   _%$%hd488617489018%_
                                                   _%$%tl488618489020%_))
                                              (_%__match490059490060%_
                                               _%$%e488616489015%_
                                               _%$%hd488617489018%_
                                               _%$%tl488618489020%_))
                                          (_%__match490059490060%_
                                           _%$%e488616489015%_
                                           _%$%hd488617489018%_
                                           _%$%tl488618489020%_)))))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%__stx489980489981%_))
                                  (let ((_%$%e488602489082%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%__stx489980489981%_))))
                                    (let ((_%$%tl488604489087%_
                                           (##cdr _%$%e488602489082%_))
                                          (_%$%hd488603489085%_
                                           (##car _%$%e488602489082%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#identifier?
                                             _%$%hd488603489085%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-eq?
                                                 '%#if
                                                 _%$%hd488603489085%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%tl488604489087%_))
                                                  (let ((_%$%e488605489090%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%tl488604489087%_))))
                                                    (let ((_%$%tl488607489095%_
                                                           (##cdr _%$%e488605489090%_))
                                                          (_%$%hd488606489093%_
                                                           (##car _%$%e488605489090%_)))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl488607489095%_))
                                                          (let ((_%$%e488608489098%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl488607489095%_))))
                    (let ((_%$%tl488610489103%_ (##cdr _%$%e488608489098%_))
                          (_%$%hd488609489101%_ (##car _%$%e488608489098%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl488610489103%_))
                          (let ((_%$%e488611489106%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl488610489103%_))))
                            (let ((_%$%tl488613489111%_
                                   (##cdr _%$%e488611489106%_))
                                  (_%$%hd488612489109%_
                                   (##car _%$%e488611489106%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-null?
                                     _%$%tl488613489111%_))
                                  (_%__kont489982489983%_
                                   _%$%hd488612489109%_
                                   _%$%hd488609489101%_
                                   _%$%hd488606489093%_)
                                  (_%__match490065490066%_
                                   _%$%e488602489082%_
                                   _%$%hd488603489085%_
                                   _%$%tl488604489087%_
                                   _%$%e488605489090%_
                                   _%$%hd488606489093%_
                                   _%$%tl488607489095%_))))
                          (_%__match490065490066%_
                           _%$%e488602489082%_
                           _%$%hd488603489085%_
                           _%$%tl488604489087%_
                           _%$%e488605489090%_
                           _%$%hd488606489093%_
                           _%$%tl488607489095%_))))
                  (_%__match490065490066%_
                   _%$%e488602489082%_
                   _%$%hd488603489085%_
                   _%$%tl488604489087%_
                   _%$%e488605489090%_
                   _%$%hd488606489093%_
                   _%$%tl488607489095%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont489996489997%_))
                                              (_%__match490035490036%_
                                               _%$%e488602489082%_
                                               _%$%hd488603489085%_
                                               _%$%tl488604489087%_))
                                          (_%__match490059490060%_
                                           _%$%e488602489082%_
                                           _%$%hd488603489085%_
                                           _%$%tl488604489087%_))))
                                  (_%__kont489996489997%_))))))))))
          (let ((_%$e488511%_
                 (let ((__tmp490423
                        (##unchecked-structure-ref _%self488496%_ '1 '#f '#f)))
                   (##fast-call hash-get __tmp490423 _%stx488487%_))))
            (if _%$e488511%_
                (let* ((_%entry488514%_ _%$e488511%_)
                       (_%$%g488516488532%_
                        (lambda (_%$%g488517488529%_)
                          (let ()
                            (declare (not safe))
                            (gx#raise-syntax-error
                             '#f
                             '"Bad syntax; invalid match target"
                             _%$%g488517488529%_))))
                       (_%$%g488515488578%_
                        (lambda (_%$%g488517488535%_)
                          (if (let ()
                                (##fast-call gx#stx-pair? _%$%g488517488535%_))
                              (let ((_%$%e488519488537%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g488517488535%_))))
                                (let ((_%$%hd488520488540%_
                                       (##car _%$%e488519488537%_))
                                      (_%$%tl488521488542%_
                                       (##cdr _%$%e488519488537%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl488521488542%_))
                                      (let ((_%$%e488522488545%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl488521488542%_))))
                                        (let ((_%$%hd488523488548%_
                                               (##car _%$%e488522488545%_))
                                              (_%$%tl488524488550%_
                                               (##cdr _%$%e488522488545%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl488524488550%_))
                                              (let ((_%$%e488525488553%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl488524488550%_))))
                                                (let ((_%$%hd488526488556%_
                                                       (##car _%$%e488525488553%_))
                                                      (_%$%tl488527488558%_
                                                       (##cdr _%$%e488525488553%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl488527488558%_))
                                                      (let ((__tmp490425
                                                             (car _%entry488514%_))
                                                            (__tmp490424
                                                             (cdr _%entry488514%_)))
                                                        (declare (not safe))
                                                        (_%guard488509%_
                                                         __tmp490425
                                                         __tmp490424
                                                         _%$%hd488526488556%_))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%$%g488516488532%_
                                                         _%$%g488517488535%_)))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g488516488532%_
                                                 _%$%g488517488535%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g488516488532%_
                                         _%$%g488517488535%_)))))
                              (let ()
                                (declare (not safe))
                                (_%$%g488516488532%_ _%$%g488517488535%_))))))
                  (declare (not safe))
                  (_%$%g488515488578%_ _%stx488487%_))
                (let ()
                  (##fast-call
                   gxc#xform-begin-annotation%
                   _%self488496%_
                   _%stx488487%_))))))))
  (define gerbil/interpreter#guard-return%
    (lambda (_%self488464%_ _%stx488465%_)
      (let ((_%self488474%_ _%self488464%_))
        (gerbil/interpreter#__guard-return% _%self488474%_ _%stx488465%_))))
  (define gerbil/interpreter#check-interpreted-source
    (lambda (_%stx487908%_)
      (letrec* ((_%sources487910%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%calls487913%_ '())
                (_%guards487914%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results487915%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%lookup-guard487916%_
                 (lambda (_%expr488349%_
                          _%id488350%_
                          _%args488351%_
                          _%sources488352%_
                          _%seen488353%_)
                   (letrec ((_%lookup488355%_
                             (lambda (_%meta488379%_
                                      _%project488380%_
                                      _%receiver488381%_)
                               (let ((__tmp490427
                                      (lambda (_%rule488383%_)
                                        (let* ((_%$%rule488384488403%_
                                                _%rule488383%_)
                                               (_%$%E488386488406%_
                                                (lambda ()
                                                  (let ()
                                                    (declare (not safe))
                                                    (error '"No clause matching"
                                                           _%$%rule488384488403%_
                                                           '([op
                                                              _
                                                              arity
                                                              'component
                                                              _
                                                              pos
                                                              field
                                                              .
                                                              value])))
                                                  '#!void))
                                               (_%$%K488387488420%_
                                                (lambda (_%value488409%_
                                                         _%field488410%_
                                                         _%pos488411%_
                                                         _%arity488412%_
                                                         _%op488413%_)
                                                  (if (= _%pos488411%_
                                                         _%receiver488381%_)
                                                      (if (= _%arity488412%_
                                                             (length _%args488351%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gxc#compile-free-identifier=?
                         _%id488350%_
                         _%op488413%_))
                      (let ((_%$%contract488414488416%_
                             (let ()
                               (##fast-call
                                method-ref
                                _%meta488379%_
                                ':component-contract))))
                        (if _%$%contract488414488416%_
                            (let ((_%contract488418%_
                                   _%$%contract488414488416%_))
                              (##fast-call
                               gxc#component-guard
                               _%contract488418%_
                               _%meta488379%_
                               _%receiver488381%_
                               _%field488410%_
                               _%value488409%_))
                            '#f))
                      '#f)
                  '#f)
              '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (if (pair? _%$%rule488384488403%_)
                                              (let ((_%$%hd488388488423%_
                                                     (##car _%$%rule488384488403%_))
                                                    (_%$%tl488389488425%_
                                                     (##cdr _%$%rule488384488403%_)))
                                                (let ((_%op488428%_
                                                       _%$%hd488388488423%_))
                                                  (if (pair? _%$%tl488389488425%_)
                                                      (let ((_%$%tl488391488430%_
                                                             (##cdr _%$%tl488389488425%_)))
                                                        (if (pair? _%$%tl488391488430%_)
                                                            (let ((_%$%hd488392488433%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##car _%$%tl488391488430%_))
                          (_%$%tl488393488435%_ (##cdr _%$%tl488391488430%_)))
                      (let ((_%arity488438%_ _%$%hd488392488433%_))
                        (if (pair? _%$%tl488393488435%_)
                            (let ((_%$%hd488394488440%_
                                   (##car _%$%tl488393488435%_))
                                  (_%$%tl488395488442%_
                                   (##cdr _%$%tl488393488435%_)))
                              (if (##eq? _%$%hd488394488440%_ 'component)
                                  (if (pair? _%$%tl488395488442%_)
                                      (let ((_%$%tl488397488445%_
                                             (##cdr _%$%tl488395488442%_)))
                                        (if (pair? _%$%tl488397488445%_)
                                            (let ((_%$%hd488398488448%_
                                                   (##car _%$%tl488397488445%_))
                                                  (_%$%tl488399488450%_
                                                   (##cdr _%$%tl488397488445%_)))
                                              (let ((_%pos488453%_
                                                     _%$%hd488398488448%_))
                                                (if (pair? _%$%tl488399488450%_)
                                                    (let ((_%$%hd488400488455%_
                                                           (##car _%$%tl488399488450%_))
                                                          (_%$%tl488401488457%_
                                                           (##cdr _%$%tl488399488450%_)))
                                                      (let* ((_%field488460%_
                                                              _%$%hd488400488455%_)
                                                             (_%value488462%_
                                                              _%$%tl488401488457%_))
                                                        (declare (not safe))
                                                        (_%$%K488387488420%_
                                                         _%value488462%_
                                                         _%field488460%_
                                                         _%pos488453%_
                                                         _%arity488438%_
                                                         _%op488428%_)))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%E488386488406%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%E488386488406%_))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%E488386488406%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E488386488406%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%E488386488406%_)))))
                    (let () (declare (not safe)) (_%$%E488386488406%_))))
              (let () (declare (not safe)) (_%$%E488386488406%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%E488386488406%_))))))
                                     (__tmp490426
                                      (_%project488380%_ _%meta488379%_)))
                                 (##fast-call
                                  ormap__0
                                  __tmp490427
                                  __tmp490426)))))
                     (let _%lp488357%_ ((_%rest488359%_ _%args488351%_)
                                        (_%i488360%_ '0))
                       (if (pair? _%rest488359%_)
                           (let ((_%$e488373%_
                                  (let ((_%$%meta488361488363%_
                                         (let ((__tmp490428
                                                (##car _%rest488359%_)))
                                           (declare (not safe))
                                           (_%query487917%_
                                            __tmp490428
                                            _%seen488353%_))))
                                    (if _%$%meta488361488363%_
                                        (let* ((_%meta488365%_
                                                _%$%meta488361488363%_)
                                               (_%$%project488366488368%_
                                                (let ()
                                                  (##fast-call
                                                   method-ref
                                                   _%meta488365%_
                                                   ':type-operation-rules))))
                                          (if _%$%project488366488368%_
                                              (let ((_%project488370%_
                                                     _%$%project488366488368%_))
                                                (declare (not safe))
                                                (_%lookup488355%_
                                                 _%meta488365%_
                                                 _%project488370%_
                                                 _%i488360%_))
                                              '#f))
                                        '#f))))
                             (if _%$e488373%_
                                 (let ((_%guard488376%_ _%$e488373%_))
                                   (let ()
                                     (##fast-call
                                      hash-put!
                                      _%guards487914%_
                                      _%expr488349%_
                                      _%guard488376%_))
                                   _%guard488376%_)
                                 (let ((__tmp490430 (##cdr _%rest488359%_))
                                       (__tmp490429 (fx+ _%i488360%_ '1)))
                                   (declare (not safe))
                                   (_%lp488357%_ __tmp490430 __tmp490429))))
                           '#f)))))
                (_%query487917%_
                 (lambda (_%expr488319%_ _%seen488320%_)
                   (let* ((_%stx488322%_ _%expr488319%_)
                          (_%sources488325%_ _%sources487910%_)
                          (_%seen488328%_ _%seen488320%_)
                          (_%lookup488331%_ _%lookup-guard487916%_)
                          (_%results488334%_ _%results487915%_)
                          (_%sources488338%_ _%sources488325%_))
                     (##fast-call
                      gxc#__query-declared-type__%
                      '#f
                      _%sources488338%_
                      _%seen488328%_
                      _%lookup488331%_
                      _%results488334%_
                      _%stx488322%_))))
                (_%result487918%_
                 (lambda (_%expr488018%_)
                   (letrec ((_%declared488020%_
                             (lambda (_%id488309%_)
                               (let ((_%$%binding488310488312%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-resolve-identifier
                                         _%id488309%_))))
                                 (if _%$%binding488310488312%_
                                     (let ((_%binding488316%_
                                            _%$%binding488310488312%_))
                                       (if (##structure-instance-of?
                                            _%binding488316%_
                                            'gx#runtime-binding::t)
                                           (##unchecked-structure-ref
                                            _%binding488316%_
                                            '5
                                            '#f
                                            '#f)
                                           '#f))
                                     '#f)))))
                     (let* ((_%__stx490212490213%_ _%expr488018%_)
                            (_%$%g488024488050%_
                             (lambda ()
                               (let ()
                                 (declare (not safe))
                                 (gx#raise-syntax-error
                                  '#f
                                  '"Bad syntax; invalid match target"
                                  _%__stx490212490213%_)))))
                       (let ((_%__kont490214490215%_
                              (lambda (_%$%g488026488129%_)
                                (let ((_%$e488287%_
                                       (let ((_%$%rhs488143488145%_
                                              (let ((__tmp490431
                                                     (let ()
                                                       (##fast-call
                                                        gxc#identifier-symbol
                                                        _%$%g488026488129%_))))
                                                (##fast-call
                                                 hash-get
                                                 _%sources487910%_
                                                 __tmp490431))))
                                         (if _%$%rhs488143488145%_
                                             (let* ((_%rhs488147%_
                                                     _%$%rhs488143488145%_)
                                                    (_%__stx490138490139%_
                                                     _%rhs488147%_)
                                                    (_%$%g488150488181%_
                                                     (lambda ()
                                                       (let ()
                                                         (declare (not safe))
                                                         (gx#raise-syntax-error
                                                          '#f
                                                          '"Bad syntax; invalid match target"
                                                          _%__stx490138490139%_)))))
                                               (let ((_%__kont490140490141%_
                                                      (lambda (_%$%g488152488257%_)
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g488152488257%_))))
                                                     (_%__kont490142490143%_
                                                      (lambda () '#f)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%__stx490138490139%_))
                                                     (let ((_%$%e488153488193%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%__stx490138490139%_))))
                                                       (let ((_%$%tl488155488198%_
                                                              (##cdr _%$%e488153488193%_))
                                                             (_%$%hd488154488196%_
                                                              (##car _%$%e488153488193%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd488154488196%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#lambda
                            _%$%hd488154488196%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl488155488198%_))
                             (let ((_%$%e488156488201%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl488155488198%_))))
                               (let ((_%$%tl488158488206%_
                                      (##cdr _%$%e488156488201%_))
                                     (_%$%hd488157488204%_
                                      (##car _%$%e488156488201%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%tl488158488206%_))
                                     (let ((_%$%e488159488209%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%tl488158488206%_))))
                                       (let ((_%$%tl488161488214%_
                                              (##cdr _%$%e488159488209%_))
                                             (_%$%hd488160488212%_
                                              (##car _%$%e488159488209%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd488160488212%_))
                                             (let ((_%$%e488162488217%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd488160488212%_))))
                                               (let ((_%$%tl488164488222%_
                                                      (##cdr _%$%e488162488217%_))
                                                     (_%$%hd488163488220%_
                                                      (##car _%$%e488162488217%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#identifier?
                                                        _%$%hd488163488220%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-eq?
                                                            '%#begin-annotation
                                                            _%$%hd488163488220%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl488164488222%_))
                                                             (let ((_%$%e488165488225%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl488164488222%_))))
                       (let ((_%$%tl488167488230%_ (##cdr _%$%e488165488225%_))
                             (_%$%hd488166488228%_
                              (##car _%$%e488165488225%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd488166488228%_))
                             (let ((_%$%e488168488233%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd488166488228%_))))
                               (let ((_%$%tl488170488238%_
                                      (##cdr _%$%e488168488233%_))
                                     (_%$%hd488169488236%_
                                      (##car _%$%e488168488233%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#identifier?
                                        _%$%hd488169488236%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-eq?
                                            '@return
                                            _%$%hd488169488236%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl488170488238%_))
                                             (let ((_%$%e488171488241%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl488170488238%_))))
                                               (let ((_%$%tl488173488246%_
                                                      (##cdr _%$%e488171488241%_))
                                                     (_%$%hd488172488244%_
                                                      (##car _%$%e488171488241%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl488173488246%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl488167488230%_))
                                                         (let ((_%$%e488174488249%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl488167488230%_))))
                   (let ((_%$%tl488176488254%_ (##cdr _%$%e488174488249%_))
                         (_%$%hd488175488252%_ (##car _%$%e488174488249%_)))
                     (if (let ()
                           (##fast-call gx#stx-null? _%$%tl488176488254%_))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl488161488214%_))
                             (_%__kont490140490141%_ _%$%hd488172488244%_)
                             (_%__kont490142490143%_))
                         (_%__kont490142490143%_))))
                 (_%__kont490142490143%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont490142490143%_))))
                                             (_%__kont490142490143%_))
                                         (_%__kont490142490143%_))
                                     (_%__kont490142490143%_))))
                             (_%__kont490142490143%_))))
                     (_%__kont490142490143%_))
                 (_%__kont490142490143%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont490142490143%_))))
                                             (_%__kont490142490143%_))))
                                     (_%__kont490142490143%_))))
                             (_%__kont490142490143%_))
                         (_%__kont490142490143%_))
                     (_%__kont490142490143%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (_%__kont490142490143%_))))
                                             '#f))))
                                  (if _%$e488287%_
                                      _%$e488287%_
                                      (let ((_%$%type488289488291%_
                                             (let ()
                                               (##fast-call
                                                hash-get
                                                _%results487915%_
                                                _%expr488018%_))))
                                        (if _%$%type488289488291%_
                                            (let* ((_%type488293%_
                                                    _%$%type488289488291%_)
                                                   (_%$%proc488294488296%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%declared488020%_
                                                       _%$%g488026488129%_))))
                                              (if _%$%proc488294488296%_
                                                  (let* ((_%proc488298%_
                                                          _%$%proc488294488296%_)
                                                         (_%$%returns488299488301%_
                                                          (let ()
                                                            (##fast-call
                                                             method-ref
                                                             _%proc488298%_
                                                             ':declared-results))))
                                                    (if _%$%returns488299488301%_
                                                        (let ((_%returns488303%_
                                                               _%$%returns488299488301%_))
                                                          (if (memq _%type488293%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (declare (not safe))
                              (_%returns488303%_ _%proc488298%_)))
                      _%type488293%_
                      '#f))
                '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            '#f))))))
                             (_%__kont490216490217%_
                              (lambda (_%$%g488039488078%_)
                                (let ()
                                  (declare (not safe))
                                  (_%declared488020%_ _%$%g488039488078%_))))
                             (_%__kont490218490219%_ (lambda () '#f)))
                         (let ((_%__match490261490262%_
                                (lambda (_%$%e488040488062%_
                                         _%$%hd488041488065%_
                                         _%$%tl488042488067%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#ref
                                         _%$%hd488041488065%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl488042488067%_))
                                          (let ((_%$%e488043488070%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl488042488067%_))))
                                            (let ((_%$%tl488045488075%_
                                                   (##cdr _%$%e488043488070%_))
                                                  (_%$%hd488044488073%_
                                                   (##car _%$%e488043488070%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl488045488075%_))
                                                  (_%__kont490216490217%_
                                                   _%$%hd488044488073%_)
                                                  (_%__kont490218490219%_))))
                                          (_%__kont490218490219%_))
                                      (_%__kont490218490219%_)))))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%__stx490212490213%_))
                               (let ((_%$%e488027488097%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%__stx490212490213%_))))
                                 (let ((_%$%tl488029488102%_
                                        (##cdr _%$%e488027488097%_))
                                       (_%$%hd488028488100%_
                                        (##car _%$%e488027488097%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd488028488100%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#call
                                              _%$%hd488028488100%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl488029488102%_))
                                               (let ((_%$%e488030488105%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl488029488102%_))))
                                                 (let ((_%$%tl488032488110%_
                                                        (##cdr _%$%e488030488105%_))
                                                       (_%$%hd488031488108%_
                                                        (##car _%$%e488030488105%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd488031488108%_))
                                                       (let ((_%$%e488033488113%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd488031488108%_))))
                 (let ((_%$%tl488035488118%_ (##cdr _%$%e488033488113%_))
                       (_%$%hd488034488116%_ (##car _%$%e488033488113%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd488034488116%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#ref
                              _%$%hd488034488116%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl488035488118%_))
                               (let ((_%$%e488036488121%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl488035488118%_))))
                                 (let ((_%$%tl488038488126%_
                                        (##cdr _%$%e488036488121%_))
                                       (_%$%hd488037488124%_
                                        (##car _%$%e488036488121%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl488038488126%_))
                                       (_%__kont490214490215%_
                                        _%$%hd488037488124%_)
                                       (_%__kont490218490219%_))))
                               (_%__kont490218490219%_))
                           (_%__kont490218490219%_))
                       (_%__kont490218490219%_))))
               (_%__kont490218490219%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont490218490219%_))
                                           (_%__match490261490262%_
                                            _%$%e488027488097%_
                                            _%$%hd488028488100%_
                                            _%$%tl488029488102%_))
                                       (_%__kont490218490219%_))))
                               (_%__kont490218490219%_))))))))
                (_%visit487919%_
                 (lambda (_%hd487970%_ _%rhs487971%_)
                   (let* ((_%__stx490274490275%_ _%hd487970%_)
                          (_%$%g487974487984%_
                           (lambda ()
                             (let ()
                               (declare (not safe))
                               (gx#raise-syntax-error
                                '#f
                                '"Bad syntax; invalid match target"
                                _%__stx490274490275%_)))))
                     (let ((_%__kont490276490277%_
                            (lambda (_%$%g487976488004%_)
                              (if (and (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%g487976488004%_))
                                       (not (let ()
                                              (##fast-call
                                               gxc#mutable-binding?
                                               _%$%g487976488004%_))))
                                  (let ((__tmp490432
                                         (let ()
                                           (##fast-call
                                            gxc#identifier-symbol
                                            _%$%g487976488004%_))))
                                    (##fast-call
                                     hash-put!
                                     _%sources487910%_
                                     __tmp490432
                                     _%rhs487971%_))
                                  '#!void)))
                           (_%__kont490278490279%_ (lambda () '#!void)))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%__stx490274490275%_))
                           (let ((_%$%e487977487996%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%__stx490274490275%_))))
                             (let ((_%$%tl487979488001%_
                                    (##cdr _%$%e487977487996%_))
                                   (_%$%hd487978487999%_
                                    (##car _%$%e487977487996%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl487979488001%_))
                                   (_%__kont490276490277%_
                                    _%$%hd487978487999%_)
                                   (_%__kont490278490279%_))))
                           (_%__kont490278490279%_)))))))
        (let* ((_%stx487921%_ _%stx487908%_)
               (_%visit487924%_ _%visit487919%_)
               (_%guards487927%_ _%guards487914%_)
               (_%record487932%_
                (lambda (_%expr487930%_)
                  (set! _%calls487913%_
                        (cons _%expr487930%_ _%calls487913%_))))
               (_%visit487939%_
                (let ((_%val487936%_ _%visit487924%_)) _%val487936%_)))
          (gerbil/interpreter#__collect-interpreter-calls__%
           '#f
           _%visit487939%_
           _%record487932%_
           _%guards487927%_
           _%stx487921%_))
        (for-each
         (lambda (_%$%g487947487949%_)
           (let ()
             (declare (not safe))
             (_%query487917%_ _%$%g487947487949%_ '())))
         _%calls487913%_)
        (if (##fxzero? (let () (##fast-call hash-length _%guards487914%_)))
            _%stx487908%_
            (let* ((_%stx487952%_ _%stx487908%_)
                   (_%guards487955%_ _%guards487914%_)
                   (_%result487958%_ _%result487918%_)
                   (_%guards487962%_ _%guards487955%_))
              (gerbil/interpreter#__guard-interpreter-calls__%
               '#f
               _%guards487962%_
               _%result487958%_
               _%stx487952%_))))))
  (define gerbil/interpreter#interpreter-compile
    (lambda (_%stx487905%_)
      (let ((__tmp490434
             (lambda ()
               (let ((__tmp490435
                      (gerbil/interpreter#check-interpreted-source
                       _%stx487905%_)))
                 (##fast-call bootstrap-compile __tmp490435))))
            (__tmp490433
             (let ((__obj490295
                    (##structure gxc#symbol-table::t '#f '#f '#f '#f)))
               (let () (##fast-call gxc#symbol-table:::init! __obj490295))
               __obj490295)))
        (##fast-call
         call-with-parameters__1
         __tmp490434
         gxc#current-compile-symbol-table
         __tmp490433)))))
