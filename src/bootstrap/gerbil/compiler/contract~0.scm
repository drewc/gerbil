(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::declared-value-type::t
    (let ((__tmp268769 (list gxc#::false::t))
          (__tmp268768 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::declared-value-type::t
       '::declared-value-type
       __tmp268769
       '(sources seen lookup results)
       __tmp268768
       '#f)))
  (define gxc#::declared-value-type?
    (let () (##fast-call __make-class-predicate gxc#::declared-value-type::t)))
  (define gxc#::declared-value-type-sources
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#::declared-value-type-seen
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#::declared-value-type-lookup
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#::declared-value-type-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::declared-value-type::t
       'results)))
  (define gxc#::declared-value-type-unchecked-sources-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#::declared-value-type-seen-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#::declared-value-type-lookup-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#::declared-value-type-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::declared-value-type::t
       'results)))
  (define gxc#&::declared-value-type-sources
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#&::declared-value-type-seen
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#&::declared-value-type-lookup
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#&::declared-value-type-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::declared-value-type::t
       'results)))
  (define gxc#&::declared-value-type-unchecked-sources-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'sources)))
  (define gxc#&::declared-value-type-seen-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'seen)))
  (define gxc#&::declared-value-type-lookup-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'lookup)))
  (define gxc#&::declared-value-type-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::declared-value-type::t
       'results)))
  (define gxc#__make-::declared-value-type__%
    (lambda (_%@@keywords268557%_
             _%$%sources268551268558%_
             _%$%seen268552268560%_
             _%$%lookup268553268562%_
             _%$%results268554268564%_)
      (let* ((_%sources268567%_
              (if (eq? _%$%sources268551268558%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources268551268558%_))
             (_%seen268569%_
              (if (eq? _%$%seen268552268560%_ absent-value)
                  '#f
                  _%$%seen268552268560%_))
             (_%lookup268571%_
              (if (eq? _%$%lookup268553268562%_ absent-value)
                  '#f
                  _%$%lookup268553268562%_))
             (_%results268573%_
              (if (eq? _%$%results268554268564%_ absent-value)
                  '#f
                  _%$%results268554268564%_))
             (_%sources268586%_ _%sources268567%_))
        (##structure
         gxc#::declared-value-type::t
         _%sources268586%_
         _%seen268569%_
         _%lookup268571%_
         _%results268573%_))))
  (define gxc#__make-::declared-value-type__@
    (letrec ((_g268774_
              (lambda (_g268775_
                       #!optional
                       (_g268777_ '#!missing-argument)
                       #!rest
                       _g268776_)
                (if (##vector? _g268775_)
                    (let _g268778_ ((_g268780_ _g268777_) (_g268781_ #f))
                      (cond ((##not (##pair? _g268780_))
                             (##apply gxc#__make-::declared-value-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g268777_))
                            ((##keyword? (##car _g268780_))
                             (let _g268779_ ((_g268780_ _g268780_)
                                             (_g268770_ absent-value)
                                             (_g268771_ absent-value)
                                             (_g268772_ absent-value)
                                             (_g268773_ absent-value))
                               (if (##pair? _g268780_)
                                   (let ((_g268782_ (##car _g268780_))
                                         (_g268783_ (##cdr _g268780_)))
                                     (cond ((##not (##pair? _g268783_))
                                            (##apply keyword-dispatch
                                                     _g268775_
                                                     _g268774_
                                                     _g268777_))
                                           ((and (##eq? _g268782_ 'sources:)
                                                 (##eq? _g268770_
                                                        absent-value))
                                            (_g268779_
                                             (##cdr _g268783_)
                                             (##car _g268783_)
                                             _g268771_
                                             _g268772_
                                             _g268773_))
                                           ((and (##eq? _g268782_ 'seen:)
                                                 (##eq? _g268771_
                                                        absent-value))
                                            (_g268779_
                                             (##cdr _g268783_)
                                             _g268770_
                                             (##car _g268783_)
                                             _g268772_
                                             _g268773_))
                                           ((and (##eq? _g268782_ 'lookup:)
                                                 (##eq? _g268772_
                                                        absent-value))
                                            (_g268779_
                                             (##cdr _g268783_)
                                             _g268770_
                                             _g268771_
                                             (##car _g268783_)
                                             _g268773_))
                                           ((and (##eq? _g268782_ 'results:)
                                                 (##eq? _g268773_
                                                        absent-value))
                                            (_g268779_
                                             (##cdr _g268783_)
                                             _g268770_
                                             _g268771_
                                             _g268772_
                                             (##car _g268783_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g268775_
                                                     _g268774_
                                                     _g268777_))))
                                   (if _g268781_
                                       (begin
                                         (##set-cdr! _g268781_ '())
                                         (##apply gxc#__make-::declared-value-type__%
                                                  #f
                                                  _g268770_
                                                  _g268771_
                                                  _g268772_
                                                  _g268773_
                                                  _g268777_))
                                       (gxc#__make-::declared-value-type__%
                                        #f
                                        _g268770_
                                        _g268771_
                                        _g268772_
                                        _g268773_)))))
                            ((or (##eq? (##car _g268780_) '#!key)
                                 (##eq? (##car _g268780_) '#!rest))
                             (##apply keyword-dispatch
                                      _g268775_
                                      _g268774_
                                      _g268777_))
                            (else (_g268778_ (##cdr _g268780_) _g268780_))))
                    (##apply gxc#__make-::declared-value-type__%
                             _g268775_
                             (symbolic-table-ref
                              _g268775_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g268775_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g268775_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g268775_
                              'results:
                              absent-value)
                             (if (##eq? _g268777_ '#!missing-argument)
                                 _g268776_
                                 (##cons _g268777_ _g268776_)))))))
      _g268774_))
  (define gxc#__make-::declared-value-type
    (lambda _%$%args268555268608%_
      (gxc#__make-::declared-value-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args268555268608%_)))
  (define gxc#make-::declared-value-type__%
    (lambda (_%@@keywords268493%_
             _%$%sources268487268494%_
             _%$%seen268488268496%_
             _%$%lookup268489268498%_
             _%$%results268490268500%_)
      (let* ((_%sources268503%_
              (if (eq? _%$%sources268487268494%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources268487268494%_))
             (_%seen268505%_
              (if (eq? _%$%seen268488268496%_ absent-value)
                  '#f
                  _%$%seen268488268496%_))
             (_%lookup268508%_
              (if (eq? _%$%lookup268489268498%_ absent-value)
                  '#f
                  _%$%lookup268489268498%_))
             (_%results268511%_
              (if (eq? _%$%results268490268500%_ absent-value)
                  '#f
                  _%$%results268490268500%_))
             (_%sources268525%_
              (let ((_g268757_ _%sources268503%_))
                (if (##structure-direct-instance-of? _g268757_ 'HashTable::t)
                    _g268757_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g268757_))))))
        (gxc#__make-::declared-value-type__%
         '#f
         _%sources268525%_
         _%seen268505%_
         _%lookup268508%_
         _%results268511%_))))
  (define gxc#make-::declared-value-type__@
    (letrec ((_g268788_
              (lambda (_g268789_
                       #!optional
                       (_g268791_ '#!missing-argument)
                       #!rest
                       _g268790_)
                (if (##vector? _g268789_)
                    (let _g268792_ ((_g268794_ _g268791_) (_g268795_ #f))
                      (cond ((##not (##pair? _g268794_))
                             (##apply gxc#make-::declared-value-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g268791_))
                            ((##keyword? (##car _g268794_))
                             (let _g268793_ ((_g268794_ _g268794_)
                                             (_g268784_ absent-value)
                                             (_g268785_ absent-value)
                                             (_g268786_ absent-value)
                                             (_g268787_ absent-value))
                               (if (##pair? _g268794_)
                                   (let ((_g268796_ (##car _g268794_))
                                         (_g268797_ (##cdr _g268794_)))
                                     (cond ((##not (##pair? _g268797_))
                                            (##apply keyword-dispatch
                                                     _g268789_
                                                     _g268788_
                                                     _g268791_))
                                           ((and (##eq? _g268796_ 'sources:)
                                                 (##eq? _g268784_
                                                        absent-value))
                                            (_g268793_
                                             (##cdr _g268797_)
                                             (##car _g268797_)
                                             _g268785_
                                             _g268786_
                                             _g268787_))
                                           ((and (##eq? _g268796_ 'seen:)
                                                 (##eq? _g268785_
                                                        absent-value))
                                            (_g268793_
                                             (##cdr _g268797_)
                                             _g268784_
                                             (##car _g268797_)
                                             _g268786_
                                             _g268787_))
                                           ((and (##eq? _g268796_ 'lookup:)
                                                 (##eq? _g268786_
                                                        absent-value))
                                            (_g268793_
                                             (##cdr _g268797_)
                                             _g268784_
                                             _g268785_
                                             (##car _g268797_)
                                             _g268787_))
                                           ((and (##eq? _g268796_ 'results:)
                                                 (##eq? _g268787_
                                                        absent-value))
                                            (_g268793_
                                             (##cdr _g268797_)
                                             _g268784_
                                             _g268785_
                                             _g268786_
                                             (##car _g268797_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g268789_
                                                     _g268788_
                                                     _g268791_))))
                                   (if _g268795_
                                       (begin
                                         (##set-cdr! _g268795_ '())
                                         (##apply gxc#make-::declared-value-type__%
                                                  #f
                                                  _g268784_
                                                  _g268785_
                                                  _g268786_
                                                  _g268787_
                                                  _g268791_))
                                       (gxc#make-::declared-value-type__%
                                        #f
                                        _g268784_
                                        _g268785_
                                        _g268786_
                                        _g268787_)))))
                            ((or (##eq? (##car _g268794_) '#!key)
                                 (##eq? (##car _g268794_) '#!rest))
                             (##apply keyword-dispatch
                                      _g268789_
                                      _g268788_
                                      _g268791_))
                            (else (_g268792_ (##cdr _g268794_) _g268794_))))
                    (##apply gxc#make-::declared-value-type__%
                             _g268789_
                             (symbolic-table-ref
                              _g268789_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g268789_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g268789_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g268789_
                              'results:
                              absent-value)
                             (if (##eq? _g268791_ '#!missing-argument)
                                 _g268790_
                                 (##cons _g268791_ _g268790_)))))))
      _g268788_))
  (define gxc#make-::declared-value-type
    (lambda _%$%args268491268547%_
      (gxc#make-::declared-value-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args268491268547%_)))
  (define gxc#__::declared-value-type-sources-set!
    (lambda (_%$obj268461%_ _%sources268462%_)
      (let* ((_%$obj268471%_ _%$obj268461%_)
             (_%sources268476%_ _%sources268462%_))
        (##unchecked-structure-set!
         _%$obj268471%_
         _%sources268476%_
         '1
         '#f
         '#f))))
  (define gxc#::declared-value-type-sources-set!
    (lambda (_%$obj268431%_ _%sources268433%_)
      (let* ((_%$obj268446%_
              (let ((_%val268443%_ _%$obj268431%_))
                (if (##structure-direct-instance-of?
                     _%val268443%_
                     'gxc#::declared-value-type::t)
                    _%val268443%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/contract
                         'contract:
                         '(::declared-value-type? val)
                         'value:
                         _%val268443%_))
                      '#!void))))
             (_%sources268451%_
              (let ((_g268758_ _%sources268433%_))
                (if (##structure-direct-instance-of? _g268758_ 'HashTable::t)
                    _g268758_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g268758_))))))
        (gxc#__::declared-value-type-sources-set!
         _%$obj268446%_
         _%sources268451%_))))
  (define gxc#::declared-value-type-bind-methods!
    (let ((__tmp268798
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#ref
                gxc#declared-value-ref%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#call
                gxc#declared-value-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#begin-annotation
                gxc#declared-value-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#if
                gxc#declared-value-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#let-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::declared-value-type::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call __seal-class! gxc#::declared-value-type::t)))))
      (##fast-call make-atomic-promise __tmp268798)))
  (define gxc#__query-declared-type__%
    (lambda (_%@@keywords268351%_
             _%$%sources268345268352%_
             _%$%seen268346268353%_
             _%$%lookup268347268354%_
             _%$%results268348268355%_
             _%stx268356%_)
      (let* ((_%sources268358%_
              (if (eq? _%$%sources268345268352%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources268345268352%_))
             (_%seen268360%_
              (if (eq? _%$%seen268346268353%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'seen:))
                  _%$%seen268346268353%_))
             (_%lookup268362%_
              (if (eq? _%$%lookup268347268354%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'lookup:))
                  _%$%lookup268347268354%_))
             (_%results268364%_
              (if (eq? _%$%results268348268355%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'results:))
                  _%$%results268348268355%_))
             (_%sources268377%_ _%sources268358%_))
        (force gxc#::declared-value-type-bind-methods!)
        (let* ((_%self268412%_
                (let* ((_%sources268389%_ _%sources268377%_)
                       (_%seen268392%_ _%seen268360%_)
                       (_%lookup268395%_ _%lookup268362%_)
                       (_%results268398%_ _%results268364%_)
                       (_%sources268402%_ _%sources268389%_))
                  (gxc#__make-::declared-value-type__%
                   '#f
                   _%sources268402%_
                   _%seen268392%_
                   _%lookup268395%_
                   _%results268398%_)))
               (__tmp268799
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self268412%_
                     _%stx268356%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp268799
           gxc#current-compile-method
           _%self268412%_)))))
  (define gxc#__query-declared-type__@
    (letrec ((_g268804_
              (lambda (_g268805_
                       #!optional
                       (_g268807_ '#!missing-argument)
                       #!rest
                       _g268806_)
                (if (##vector? _g268805_)
                    (let _g268808_ ((_g268810_ _g268807_) (_g268811_ #f))
                      (cond ((##not (##pair? _g268810_))
                             (##apply gxc#__query-declared-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g268807_))
                            ((##keyword? (##car _g268810_))
                             (let _g268809_ ((_g268810_ _g268810_)
                                             (_g268800_ absent-value)
                                             (_g268801_ absent-value)
                                             (_g268802_ absent-value)
                                             (_g268803_ absent-value))
                               (if (##pair? _g268810_)
                                   (let ((_g268812_ (##car _g268810_))
                                         (_g268813_ (##cdr _g268810_)))
                                     (cond ((##not (##pair? _g268813_))
                                            (##apply keyword-dispatch
                                                     _g268805_
                                                     _g268804_
                                                     _g268807_))
                                           ((and (##eq? _g268812_ 'sources:)
                                                 (##eq? _g268800_
                                                        absent-value))
                                            (_g268809_
                                             (##cdr _g268813_)
                                             (##car _g268813_)
                                             _g268801_
                                             _g268802_
                                             _g268803_))
                                           ((and (##eq? _g268812_ 'seen:)
                                                 (##eq? _g268801_
                                                        absent-value))
                                            (_g268809_
                                             (##cdr _g268813_)
                                             _g268800_
                                             (##car _g268813_)
                                             _g268802_
                                             _g268803_))
                                           ((and (##eq? _g268812_ 'lookup:)
                                                 (##eq? _g268802_
                                                        absent-value))
                                            (_g268809_
                                             (##cdr _g268813_)
                                             _g268800_
                                             _g268801_
                                             (##car _g268813_)
                                             _g268803_))
                                           ((and (##eq? _g268812_ 'results:)
                                                 (##eq? _g268803_
                                                        absent-value))
                                            (_g268809_
                                             (##cdr _g268813_)
                                             _g268800_
                                             _g268801_
                                             _g268802_
                                             (##car _g268813_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g268805_
                                                     _g268804_
                                                     _g268807_))))
                                   (if _g268811_
                                       (begin
                                         (##set-cdr! _g268811_ '())
                                         (##apply gxc#__query-declared-type__%
                                                  #f
                                                  _g268800_
                                                  _g268801_
                                                  _g268802_
                                                  _g268803_
                                                  _g268807_))
                                       (gxc#__query-declared-type__%
                                        #f
                                        _g268800_
                                        _g268801_
                                        _g268802_
                                        _g268803_)))))
                            ((or (##eq? (##car _g268810_) '#!key)
                                 (##eq? (##car _g268810_) '#!rest))
                             (##apply keyword-dispatch
                                      _g268805_
                                      _g268804_
                                      _g268807_))
                            (else (_g268808_ (##cdr _g268810_) _g268810_))))
                    (##apply gxc#__query-declared-type__%
                             _g268805_
                             (symbolic-table-ref
                              _g268805_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g268805_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g268805_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g268805_
                              'results:
                              absent-value)
                             (if (##eq? _g268807_ '#!missing-argument)
                                 _g268806_
                                 (##cons _g268807_ _g268806_)))))))
      _g268804_))
  (define gxc#__query-declared-type
    (lambda _%$%args268349268427%_
      (gxc#__query-declared-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args268349268427%_)))
  (define gxc#query-declared-type__%
    (lambda (_%@@keywords268292%_
             _%$%sources268286268293%_
             _%$%seen268287268294%_
             _%$%lookup268288268295%_
             _%$%results268289268296%_
             _%stx268297%_)
      (let* ((_%sources268300%_
              (if (eq? _%$%sources268286268293%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources268286268293%_))
             (_%seen268302%_
              (if (eq? _%$%seen268287268294%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'seen:))
                  _%$%seen268287268294%_))
             (_%lookup268304%_
              (if (eq? _%$%lookup268288268295%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'lookup:))
                  _%$%lookup268288268295%_))
             (_%results268306%_
              (if (eq? _%$%results268289268296%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'results:))
                  _%$%results268289268296%_))
             (_%sources268319%_
              (let ((_g268759_ _%sources268300%_))
                (if (##structure-direct-instance-of? _g268759_ 'HashTable::t)
                    _g268759_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g268759_))))))
        (gxc#__query-declared-type__%
         '#f
         _%sources268319%_
         _%seen268302%_
         _%lookup268304%_
         _%results268306%_
         _%stx268297%_))))
  (define gxc#query-declared-type__@
    (letrec ((_g268818_
              (lambda (_g268819_
                       #!optional
                       (_g268821_ '#!missing-argument)
                       #!rest
                       _g268820_)
                (if (##vector? _g268819_)
                    (let _g268822_ ((_g268824_ _g268821_) (_g268825_ #f))
                      (cond ((##not (##pair? _g268824_))
                             (##apply gxc#query-declared-type__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g268821_))
                            ((##keyword? (##car _g268824_))
                             (let _g268823_ ((_g268824_ _g268824_)
                                             (_g268814_ absent-value)
                                             (_g268815_ absent-value)
                                             (_g268816_ absent-value)
                                             (_g268817_ absent-value))
                               (if (##pair? _g268824_)
                                   (let ((_g268826_ (##car _g268824_))
                                         (_g268827_ (##cdr _g268824_)))
                                     (cond ((##not (##pair? _g268827_))
                                            (##apply keyword-dispatch
                                                     _g268819_
                                                     _g268818_
                                                     _g268821_))
                                           ((and (##eq? _g268826_ 'sources:)
                                                 (##eq? _g268814_
                                                        absent-value))
                                            (_g268823_
                                             (##cdr _g268827_)
                                             (##car _g268827_)
                                             _g268815_
                                             _g268816_
                                             _g268817_))
                                           ((and (##eq? _g268826_ 'seen:)
                                                 (##eq? _g268815_
                                                        absent-value))
                                            (_g268823_
                                             (##cdr _g268827_)
                                             _g268814_
                                             (##car _g268827_)
                                             _g268816_
                                             _g268817_))
                                           ((and (##eq? _g268826_ 'lookup:)
                                                 (##eq? _g268816_
                                                        absent-value))
                                            (_g268823_
                                             (##cdr _g268827_)
                                             _g268814_
                                             _g268815_
                                             (##car _g268827_)
                                             _g268817_))
                                           ((and (##eq? _g268826_ 'results:)
                                                 (##eq? _g268817_
                                                        absent-value))
                                            (_g268823_
                                             (##cdr _g268827_)
                                             _g268814_
                                             _g268815_
                                             _g268816_
                                             (##car _g268827_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g268819_
                                                     _g268818_
                                                     _g268821_))))
                                   (if _g268825_
                                       (begin
                                         (##set-cdr! _g268825_ '())
                                         (##apply gxc#query-declared-type__%
                                                  #f
                                                  _g268814_
                                                  _g268815_
                                                  _g268816_
                                                  _g268817_
                                                  _g268821_))
                                       (gxc#query-declared-type__%
                                        #f
                                        _g268814_
                                        _g268815_
                                        _g268816_
                                        _g268817_)))))
                            ((or (##eq? (##car _g268824_) '#!key)
                                 (##eq? (##car _g268824_) '#!rest))
                             (##apply keyword-dispatch
                                      _g268819_
                                      _g268818_
                                      _g268821_))
                            (else (_g268822_ (##cdr _g268824_) _g268824_))))
                    (##apply gxc#query-declared-type__%
                             _g268819_
                             (symbolic-table-ref
                              _g268819_
                              'sources:
                              absent-value)
                             (symbolic-table-ref _g268819_ 'seen: absent-value)
                             (symbolic-table-ref
                              _g268819_
                              'lookup:
                              absent-value)
                             (symbolic-table-ref
                              _g268819_
                              'results:
                              absent-value)
                             (if (##eq? _g268821_ '#!missing-argument)
                                 _g268820_
                                 (##cons _g268821_ _g268820_)))))))
      _g268818_))
  (define gxc#query-declared-type
    (lambda _%$%args268290268341%_
      (gxc#query-declared-type__@
       '#(seen: #f #f sources: #f lookup: #f #f results:)
       _%$%args268290268341%_)))
  (define gxc#declared-value-if%
    (lambda (_%self268185%_ _%stx268186%_)
      (let* ((_%$%g268188268208%_
              (lambda (_%$%g268189268205%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g268189268205%_))))
             (_%$%g268187268282%_
              (lambda (_%$%g268189268211%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g268189268211%_))
                    (let ((_%$%e268192268213%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g268189268211%_))))
                      (let ((_%$%hd268193268216%_ (##car _%$%e268192268213%_))
                            (_%$%tl268194268218%_ (##cdr _%$%e268192268213%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl268194268218%_))
                            (let ((_%$%e268195268221%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl268194268218%_))))
                              (let ((_%$%hd268196268224%_
                                     (##car _%$%e268195268221%_))
                                    (_%$%tl268197268226%_
                                     (##cdr _%$%e268195268221%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl268197268226%_))
                                    (let ((_%$%e268198268229%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl268197268226%_))))
                                      (let ((_%$%hd268199268232%_
                                             (##car _%$%e268198268229%_))
                                            (_%$%tl268200268234%_
                                             (##cdr _%$%e268198268229%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl268200268234%_))
                                            (let ((_%$%e268201268237%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl268200268234%_))))
                                              (let ((_%$%hd268202268240%_
                                                     (##car _%$%e268201268237%_))
                                                    (_%$%tl268203268242%_
                                                     (##cdr _%$%e268201268237%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl268203268242%_))
                                                    (let ((_%$%left268262268264%_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#compile-e__1
                                                              _%self268185%_
                                                              _%$%hd268199268232%_))))
                                                      (if _%$%left268262268264%_
                                                          (let* ((_%left268266%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%left268262268264%_)
                         (_%$%right268267268269%_
                          (let ()
                            (##fast-call
                             gxc#compile-e__1
                             _%self268185%_
                             _%$%hd268202268240%_))))
                    (if _%$%right268267268269%_
                        (let ((_%right268271%_ _%$%right268267268269%_))
                          (if (or (eq? _%left268266%_ _%right268271%_)
                                  (let ((_%$%same?268276268278%_
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%left268266%_
                                            ':same-type?))))
                                    (and _%$%same?268276268278%_
                                         (let ((_%same?268280%_
                                                _%$%same?268276268278%_))
                                           (declare (not safe))
                                           (_%same?268280%_
                                            _%left268266%_
                                            _%right268271%_)))))
                              _%left268266%_
                              '#f))
                        '#f))
                  '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g268188268208%_
                                                       _%$%g268189268211%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g268188268208%_
                                               _%$%g268189268211%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g268188268208%_
                                       _%$%g268189268211%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g268188268208%_ _%$%g268189268211%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g268188268208%_ _%$%g268189268211%_))))))
        (declare (not safe))
        (_%$%g268187268282%_ _%stx268186%_))))
  (define gxc#__declared-value-ref%
    (lambda (_%self268029%_ _%stx268030%_)
      (let* ((_%self268039%_ _%self268029%_)
             (_%$%g268051268064%_
              (lambda (_%$%g268052268061%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g268052268061%_))))
             (_%$%g268050268182%_
              (lambda (_%$%g268052268067%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g268052268067%_))
                    (let ((_%$%e268054268069%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g268052268067%_))))
                      (let ((_%$%hd268055268072%_ (##car _%$%e268054268069%_))
                            (_%$%tl268056268074%_ (##cdr _%$%e268054268069%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl268056268074%_))
                            (let ((_%$%e268057268077%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl268056268074%_))))
                              (let ((_%$%hd268058268080%_
                                     (##car _%$%e268057268077%_))
                                    (_%$%tl268059268082%_
                                     (##cdr _%$%e268057268077%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl268059268082%_))
                                    (let ((_%$%binding268096268098%_
                                           (let ()
                                             (##fast-call
                                              gxc#compile-resolve-identifier
                                              _%$%hd268058268080%_))))
                                      (if _%$%binding268096268098%_
                                          (let ((_%binding268102%_
                                                 _%$%binding268096268098%_))
                                            (if (##structure-instance-of?
                                                 _%binding268102%_
                                                 'gx#runtime-binding::t)
                                                (let ((_%$e268105%_
                                                       (##unchecked-structure-ref
                                                        _%binding268102%_
                                                        '5
                                                        '#f
                                                        '#f)))
                                                  (if _%$e268105%_
                                                      _%$e268105%_
                                                      (let ((_%$%name268107268109%_
                                                             (let ()
                                                               (##fast-call
                                                                gxc#identifier-symbol
                                                                _%$%hd268058268080%_))))
                                                        (if _%$%name268107268109%_
                                                            (let* ((_%name268111%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%$%name268107268109%_)
                           (_%$%rhs268112268148%_
                            (let* ((_%h268122%_
                                    (##unchecked-structure-ref
                                     _%self268039%_
                                     '1
                                     '#f
                                     '#f))
                                   (_%key268125%_ _%name268111%_)
                                   (_%key268146%_
                                    (let ((_%owner268138%_ _%h268122%_)
                                          (_%candidate268140%_ _%key268125%_))
                                      _%candidate268140%_)))
                              (##fast-call
                               __hash-get
                               _%h268122%_
                               _%key268146%_))))
                      (if _%$%rhs268112268148%_
                          (let ((_%rhs268151%_ _%$%rhs268112268148%_))
                            (if (memq _%name268111%_
                                      (##unchecked-structure-ref
                                       _%self268039%_
                                       '2
                                       '#f
                                       '#f))
                                '#f
                                (let* ((_%stx268155%_ _%rhs268151%_)
                                       (_%sources268158%_
                                        (##unchecked-structure-ref
                                         _%self268039%_
                                         '1
                                         '#f
                                         '#f))
                                       (_%seen268161%_
                                        (cons _%name268111%_
                                              (##unchecked-structure-ref
                                               _%self268039%_
                                               '2
                                               '#f
                                               '#f)))
                                       (_%lookup268164%_
                                        (##unchecked-structure-ref
                                         _%self268039%_
                                         '3
                                         '#f
                                         '#f))
                                       (_%results268167%_
                                        (##unchecked-structure-ref
                                         _%self268039%_
                                         '4
                                         '#f
                                         '#f))
                                       (_%sources268171%_ _%sources268158%_))
                                  (gxc#__query-declared-type__%
                                   '#f
                                   _%sources268171%_
                                   _%seen268161%_
                                   _%lookup268164%_
                                   _%results268167%_
                                   _%stx268155%_))))
                          '#f))
                    '#f))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                '#f))
                                          '#f))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g268051268064%_
                                       _%$%g268052268067%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g268051268064%_ _%$%g268052268067%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g268051268064%_ _%$%g268052268067%_))))))
        (declare (not safe))
        (_%$%g268050268182%_ _%stx268030%_))))
  (define gxc#declared-value-ref%
    (lambda (_%self268007%_ _%stx268008%_)
      (let ((_%self268017%_ _%self268007%_))
        (gxc#__declared-value-ref% _%self268017%_ _%stx268008%_))))
  (define gxc#__declared-value-call%
    (lambda (_%self267837%_ _%stx267838%_)
      (let* ((_%self267847%_ _%self267837%_)
             (_%$e267859%_
              (##unchecked-structure-ref _%self267847%_ '4 '#f '#f)))
        (if _%$e267859%_
            (let ((_%results267862%_ _%$e267859%_))
              (if (let* ((_%h267872%_ _%results267862%_)
                         (_%key267875%_ _%stx267838%_))
                    (if (##structure-instance-of?
                         _%h267872%_
                         'Table::template::t)
                        (let ((_%key267896%_
                               (let ((_%owner267888%_ _%h267872%_)
                                     (_%candidate267890%_ _%key267875%_))
                                 ((let* ((_%obj267893%_ _%owner267888%_)
                                         (__method268760
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%obj267893%_
                                             '|[:0:]#Table::check-argument-0|))))
                                    (if __method268760
                                        (let ()
                                          (declare (not safe))
                                          (__method268760 _%obj267893%_))
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (error '"Missing method"
                                                   _%obj267893%_
                                                   '|[:0:]#Table::check-argument-0|))
                                          '#!void)))
                                  _%candidate267890%_))))
                          (##fast-call __hash-key? _%h267872%_ _%key267896%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/contract
                             'contract:
                             '(Table::template? h)
                             'value:
                             _%h267872%_))
                          '#!void)))
                  (let* ((_%h267903%_ _%results267862%_)
                         (_%key267906%_ _%stx267838%_))
                    (if (##structure-instance-of?
                         _%h267903%_
                         'Table::template::t)
                        (let ((_%key267927%_
                               (let ((_%owner267919%_ _%h267903%_)
                                     (_%candidate267921%_ _%key267906%_))
                                 ((let* ((_%obj267924%_ _%owner267919%_)
                                         (__method268763
                                          (let ()
                                            (##fast-call
                                             method-ref
                                             _%obj267924%_
                                             '|[:0:]#Table::check-argument-0|))))
                                    (if __method268763
                                        (let ()
                                          (declare (not safe))
                                          (__method268763 _%obj267924%_))
                                        (begin
                                          (let ()
                                            (declare (not safe))
                                            (error '"Missing method"
                                                   _%obj267924%_
                                                   '|[:0:]#Table::check-argument-0|))
                                          '#!void)))
                                  _%candidate267921%_))))
                          (##fast-call __hash-get _%h267903%_ _%key267927%_))
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/contract
                             'contract:
                             '(Table::template? h)
                             'value:
                             _%h267903%_))
                          '#!void)))
                  (let ((_%type267943%_
                         (let* ((_%self267929%_ _%self267847%_)
                                (_%stx267932%_ _%stx267838%_)
                                (_%self267936%_ _%self267929%_))
                           (gxc#__query-declared-call-result
                            _%self267936%_
                            _%stx267932%_))))
                    (let* ((_%h267951%_ _%results267862%_)
                           (_%key267954%_ _%stx267838%_)
                           (_%value267957%_ _%type267943%_))
                      (if (##structure-instance-of?
                           _%h267951%_
                           'Table::template::t)
                          (let* ((_%key267979%_
                                  (let ((_%owner267971%_ _%h267951%_)
                                        (_%candidate267973%_ _%key267954%_))
                                    ((let* ((_%obj267976%_ _%owner267971%_)
                                            (__method268761
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%obj267976%_
                                                '|[:0:]#Table::check-argument-0|))))
                                       (if __method268761
                                           (let ()
                                             (declare (not safe))
                                             (__method268761 _%obj267976%_))
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (error '"Missing method"
                                                      _%obj267976%_
                                                      '|[:0:]#Table::check-argument-0|))
                                             '#!void)))
                                     _%candidate267973%_)))
                                 (_%value267989%_
                                  (let ((_%owner267981%_ _%h267951%_)
                                        (_%candidate267983%_ _%value267957%_))
                                    ((let* ((_%obj267986%_ _%owner267981%_)
                                            (__method268762
                                             (let ()
                                               (##fast-call
                                                method-ref
                                                _%obj267986%_
                                                '|[:0:]#Table::check-argument-1|))))
                                       (if __method268762
                                           (let ()
                                             (declare (not safe))
                                             (__method268762 _%obj267986%_))
                                           (begin
                                             (let ()
                                               (declare (not safe))
                                               (error '"Missing method"
                                                      _%obj267986%_
                                                      '|[:0:]#Table::check-argument-1|))
                                             '#!void)))
                                     _%candidate267983%_))))
                            (##fast-call
                             __hash-put!
                             _%h267951%_
                             _%key267979%_
                             _%value267989%_))
                          (begin
                            (let ()
                              (declare (not safe))
                              (raise-contract-violation-error
                               '"contract violation"
                               'context:
                               'gerbil/compiler/contract
                               'contract:
                               '(Table::template? h)
                               'value:
                               _%h267951%_))
                            '#!void)))
                    _%type267943%_)))
            (let* ((_%self267992%_ _%self267847%_)
                   (_%stx267995%_ _%stx267838%_)
                   (_%self267999%_ _%self267992%_))
              (gxc#__query-declared-call-result
               _%self267999%_
               _%stx267995%_))))))
  (define gxc#declared-value-call%
    (lambda (_%self267815%_ _%stx267816%_)
      (let ((_%self267825%_ _%self267815%_))
        (gxc#__declared-value-call% _%self267825%_ _%stx267816%_))))
  (define gxc#__query-declared-call-result
    (lambda (_%self267564%_ _%stx267565%_)
      (let* ((_%self267574%_ _%self267564%_)
             (_%__stx268643268644%_ _%stx267565%_)
             (_%$%g267587267616%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx268643268644%_)))))
        (let ((_%__kont268645268646%_
               (lambda (_%$%g267589267682%_ _%$%g267590267683%_)
                 (if (let ()
                       (##fast-call gxc#mutable-binding? _%$%g267590267683%_))
                     '#f
                     (let ((_%$e267717%_
                            (let ((_%$%guard267704267713%_
                                   ((##unchecked-structure-ref
                                     _%self267574%_
                                     '3
                                     '#f
                                     '#f)
                                    _%stx267565%_
                                    _%$%g267590267683%_
                                    (let ((__tmp268828
                                           (lambda (_%$%g267705267708%_
                                                    _%$%g267706267710%_)
                                             (cons _%$%g267705267708%_
                                                   _%$%g267706267710%_))))
                                      (##fast-call
                                       foldr__0
                                       __tmp268828
                                       '()
                                       _%$%g267589267682%_))
                                    (##unchecked-structure-ref
                                     _%self267574%_
                                     '1
                                     '#f
                                     '#f)
                                    (##unchecked-structure-ref
                                     _%self267574%_
                                     '2
                                     '#f
                                     '#f))))
                              (if _%$%guard267704267713%_
                                  (let ((_%guard267715%_
                                         _%$%guard267704267713%_))
                                    (if (car _%guard267715%_)
                                        '#f
                                        (cadr _%guard267715%_)))
                                  '#f))))
                       (if _%$e267717%_
                           _%$e267717%_
                           (let ((_%$%proc267719267721%_
                                  (let ((__tmp268829
                                         (cons (let ()
                                                 (##fast-call
                                                  gx#datum->syntax__0
                                                  '#f
                                                  '%#ref))
                                               (cons _%$%g267590267683%_
                                                     '()))))
                                    (##fast-call
                                     gxc#compile-e__1
                                     _%self267574%_
                                     __tmp268829))))
                             (if _%$%proc267719267721%_
                                 (let* ((_%proc267723%_ _%$%proc267719267721%_)
                                        (_%$%result267724267726%_
                                         (let ()
                                           (##fast-call
                                            method-ref
                                            _%proc267723%_
                                            ':declared-call-result))))
                                   (if _%$%result267724267726%_
                                       (let ((_%result267728%_
                                              _%$%result267724267726%_))
                                         (letrec ((_%operand267731%_
                                                   (lambda (_%arg267744%_)
                                                     (let* ((_%__stx268617268618%_
                                                             _%arg267744%_)
                                                            (_%$%g267747267760%_
                                                             (lambda ()
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (declare (not safe))
                         (gx#raise-syntax-error
                          '#f
                          '"Bad syntax; invalid match target"
                          _%__stx268617268618%_)))))
               (let ((_%__kont268619268620%_
                      (lambda (_%$%g267749267788%_) _%$%g267749267788%_))
                     (_%__kont268621268622%_ (lambda () _%arg267744%_)))
                 (let ((_%__match268640268641%_
                        (lambda (_%$%e267750267772%_
                                 _%$%hd267751267775%_
                                 _%$%tl267752267777%_
                                 _%$%e267753267780%_
                                 _%$%hd267754267783%_
                                 _%$%tl267755267785%_)
                          (let ((_%$%g267749267788%_ _%$%hd267754267783%_))
                            (if (keyword?
                                 (let ()
                                   (##fast-call gx#stx-e _%$%g267749267788%_)))
                                (_%__kont268619268620%_ _%$%g267749267788%_)
                                (_%__kont268621268622%_))))))
                   (if (let ()
                         (##fast-call gx#stx-pair? _%__stx268617268618%_))
                       (let ((_%$%e267750267772%_
                              (let ()
                                (##fast-call gx#stx-e _%__stx268617268618%_))))
                         (let ((_%$%tl267752267777%_
                                (##cdr _%$%e267750267772%_))
                               (_%$%hd267751267775%_
                                (##car _%$%e267750267772%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd267751267775%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#quote
                                      _%$%hd267751267775%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl267752267777%_))
                                       (let ((_%$%e267753267780%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl267752267777%_))))
                                         (let ((_%$%tl267755267785%_
                                                (##cdr _%$%e267753267780%_))
                                               (_%$%hd267754267783%_
                                                (##car _%$%e267753267780%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl267755267785%_))
                                               (_%__match268640268641%_
                                                _%$%e267750267772%_
                                                _%$%hd267751267775%_
                                                _%$%tl267752267777%_
                                                _%$%e267753267780%_
                                                _%$%hd267754267783%_
                                                _%$%tl267755267785%_)
                                               (_%__kont268621268622%_))))
                                       (_%__kont268621268622%_))
                                   (_%__kont268621268622%_))
                               (_%__kont268621268622%_))))
                       (_%__kont268621268622%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ((__tmp268831
                                                  (map _%operand267731%_
                                                       (let ((__tmp268832
                                                              (lambda (_%$%g267732267735%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%g267733267737%_)
                        (cons _%$%g267732267735%_ _%$%g267733267737%_))))
                 (##fast-call foldr__0 __tmp268832 '() _%$%g267589267682%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (__tmp268830
                                                  (lambda (_%$%g267739267741%_)
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self267574%_
                                                       _%$%g267739267741%_)))))
                                             (declare (not safe))
                                             (_%result267728%_
                                              _%proc267723%_
                                              _%stx267565%_
                                              __tmp268831
                                              __tmp268830))))
                                       '#f))
                                 '#f)))))))
              (_%__kont268649268650%_ (lambda () '#f)))
          (let ((_%__match268688268689%_
                 (lambda (_%$%e267591267628%_
                          _%$%hd267592267631%_
                          _%$%tl267593267633%_
                          _%$%e267594267636%_
                          _%$%hd267595267639%_
                          _%$%tl267596267641%_
                          _%$%e267597267644%_
                          _%$%hd267598267647%_
                          _%$%tl267599267649%_
                          _%$%e267600267652%_
                          _%$%hd267601267655%_
                          _%$%tl267602267657%_
                          _%__splice268647268648%_
                          _%$%target267603267660%_
                          _%$%tl267605267662%_)
                   (letrec ((_%$%loop267606267665%_
                             (lambda (_%$%hd267604267668%_
                                      _%$%args267610267670%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd267604267668%_))
                                   (let ((_%$%e267607267672%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd267604267668%_))))
                                     (let ((_%$%lp-tl267609267677%_
                                            (##cdr _%$%e267607267672%_))
                                           (_%$%lp-hd267608267675%_
                                            (##car _%$%e267607267672%_)))
                                       (let ((__tmp268833
                                              (cons _%$%lp-hd267608267675%_
                                                    _%$%args267610267670%_)))
                                         (declare (not safe))
                                         (_%$%loop267606267665%_
                                          _%$%lp-tl267609267677%_
                                          __tmp268833))))
                                   (let ((_%$%args267611267680%_
                                          (reverse _%$%args267610267670%_)))
                                     (_%__kont268645268646%_
                                      _%$%args267611267680%_
                                      _%$%hd267601267655%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop267606267665%_
                        _%$%target267603267660%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx268643268644%_))
                (let ((_%$%e267591267628%_
                       (let () (##fast-call gx#stx-e _%__stx268643268644%_))))
                  (let ((_%$%tl267593267633%_ (##cdr _%$%e267591267628%_))
                        (_%$%hd267592267631%_ (##car _%$%e267591267628%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl267593267633%_))
                        (let ((_%$%e267594267636%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl267593267633%_))))
                          (let ((_%$%tl267596267641%_
                                 (##cdr _%$%e267594267636%_))
                                (_%$%hd267595267639%_
                                 (##car _%$%e267594267636%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd267595267639%_))
                                (let ((_%$%e267597267644%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd267595267639%_))))
                                  (let ((_%$%tl267599267649%_
                                         (##cdr _%$%e267597267644%_))
                                        (_%$%hd267598267647%_
                                         (##car _%$%e267597267644%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd267598267647%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd267598267647%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl267599267649%_))
                                                (let ((_%$%e267600267652%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl267599267649%_))))
                                                  (let ((_%$%tl267602267657%_
                                                         (##cdr _%$%e267600267652%_))
                                                        (_%$%hd267601267655%_
                                                         (##car _%$%e267600267652%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl267602267657%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair/null?
                                                               _%$%tl267596267641%_))
                                                            (let ((_%__splice268647268648%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call
                              gx#syntax-split-splice->vector
                              _%$%tl267596267641%_
                              '0))))
                      (let ((_%$%tl267605267662%_
                             (##vector-ref _%__splice268647268648%_ '1))
                            (_%$%target267603267660%_
                             (##vector-ref _%__splice268647268648%_ '0)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl267605267662%_))
                            (_%__match268688268689%_
                             _%$%e267591267628%_
                             _%$%hd267592267631%_
                             _%$%tl267593267633%_
                             _%$%e267594267636%_
                             _%$%hd267595267639%_
                             _%$%tl267596267641%_
                             _%$%e267597267644%_
                             _%$%hd267598267647%_
                             _%$%tl267599267649%_
                             _%$%e267600267652%_
                             _%$%hd267601267655%_
                             _%$%tl267602267657%_
                             _%__splice268647268648%_
                             _%$%target267603267660%_
                             _%$%tl267605267662%_)
                            (_%__kont268649268650%_))))
                    (_%__kont268649268650%_))
                (_%__kont268649268650%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont268649268650%_))
                                            (_%__kont268649268650%_))
                                        (_%__kont268649268650%_))))
                                (_%__kont268649268650%_))))
                        (_%__kont268649268650%_))))
                (_%__kont268649268650%_)))))))
  (define gxc#query-declared-call-result
    (lambda (_%self267542%_ _%stx267543%_)
      (let ((_%self267552%_ _%self267542%_))
        (gxc#__query-declared-call-result _%self267552%_ _%stx267543%_))))
  (define gxc#declared-value-annotation%
    (lambda (_%self267393%_ _%stx267394%_)
      (let* ((_%__stx268691268692%_ _%stx267394%_)
             (_%$%g267397267430%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx268691268692%_)))))
        (let ((_%__kont268693268694%_
               (lambda (_%$%g267399267518%_ _%$%g267400267519%_)
                 (let ((_%meta267537%_
                        (let () (##fast-call gx#stx-e _%$%g267400267519%_))))
                   (if (let () (##fast-call object? _%meta267537%_))
                       (if (let ()
                             (##fast-call method-ref _%meta267537%_ ':type))
                           _%meta267537%_
                           '#f)
                       '#f))))
              (_%__kont268695268696%_
               (lambda (_%$%g267416267459%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self267393%_
                    _%$%g267416267459%_)))))
          (let ((_%__match268746268747%_
                 (lambda (_%$%e267417267435%_
                          _%$%hd267418267438%_
                          _%$%tl267419267440%_
                          _%$%e267420267443%_
                          _%$%hd267421267446%_
                          _%$%tl267422267448%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl267422267448%_))
                       (let ((_%$%e267423267451%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl267422267448%_))))
                         (let ((_%$%tl267425267456%_
                                (##cdr _%$%e267423267451%_))
                               (_%$%hd267424267454%_
                                (##car _%$%e267423267451%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl267425267456%_))
                               (_%__kont268695268696%_ _%$%hd267424267454%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g267397267430%_)))))
                       (let () (declare (not safe)) (_%$%g267397267430%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx268691268692%_))
                (let ((_%$%e267401267478%_
                       (let () (##fast-call gx#stx-e _%__stx268691268692%_))))
                  (let ((_%$%tl267403267483%_ (##cdr _%$%e267401267478%_))
                        (_%$%hd267402267481%_ (##car _%$%e267401267478%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl267403267483%_))
                        (let ((_%$%e267404267486%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl267403267483%_))))
                          (let ((_%$%tl267406267491%_
                                 (##cdr _%$%e267404267486%_))
                                (_%$%hd267405267489%_
                                 (##car _%$%e267404267486%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd267405267489%_))
                                (let ((_%$%e267407267494%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd267405267489%_))))
                                  (let ((_%$%tl267409267499%_
                                         (##cdr _%$%e267407267494%_))
                                        (_%$%hd267408267497%_
                                         (##car _%$%e267407267494%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd267408267497%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd267408267497%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl267409267499%_))
                                                (let ((_%$%e267410267502%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl267409267499%_))))
                                                  (let ((_%$%tl267412267507%_
                                                         (##cdr _%$%e267410267502%_))
                                                        (_%$%hd267411267505%_
                                                         (##car _%$%e267410267502%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl267412267507%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl267406267491%_))
                                                            (let ((_%$%e267413267510%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl267406267491%_))))
                      (let ((_%$%tl267415267515%_ (##cdr _%$%e267413267510%_))
                            (_%$%hd267414267513%_ (##car _%$%e267413267510%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl267415267515%_))
                            (_%__kont268693268694%_
                             _%$%hd267414267513%_
                             _%$%hd267411267505%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g267397267430%_)))))
                    (let () (declare (not safe)) (_%$%g267397267430%_)))
                (_%__match268746268747%_
                 _%$%e267401267478%_
                 _%$%hd267402267481%_
                 _%$%tl267403267483%_
                 _%$%e267404267486%_
                 _%$%hd267405267489%_
                 _%$%tl267406267491%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match268746268747%_
                                                 _%$%e267401267478%_
                                                 _%$%hd267402267481%_
                                                 _%$%tl267403267483%_
                                                 _%$%e267404267486%_
                                                 _%$%hd267405267489%_
                                                 _%$%tl267406267491%_))
                                            (_%__match268746268747%_
                                             _%$%e267401267478%_
                                             _%$%hd267402267481%_
                                             _%$%tl267403267483%_
                                             _%$%e267404267486%_
                                             _%$%hd267405267489%_
                                             _%$%tl267406267491%_))
                                        (_%__match268746268747%_
                                         _%$%e267401267478%_
                                         _%$%hd267402267481%_
                                         _%$%tl267403267483%_
                                         _%$%e267404267486%_
                                         _%$%hd267405267489%_
                                         _%$%tl267406267491%_))))
                                (_%__match268746268747%_
                                 _%$%e267401267478%_
                                 _%$%hd267402267481%_
                                 _%$%tl267403267483%_
                                 _%$%e267404267486%_
                                 _%$%hd267405267489%_
                                 _%$%tl267406267491%_))))
                        (let () (declare (not safe)) (_%$%g267397267430%_)))))
                (let () (declare (not safe)) (_%$%g267397267430%_))))))))
  (define gxc#component-guard
    (lambda (_%contract267382%_
             _%meta267383%_
             _%receiver267384%_
             _%field267385%_
             _%value267386%_)
      (let ((_%$%guard267387267389%_
             (_%contract267382%_ _%meta267383%_ _%field267385%_)))
        (if _%$%guard267387267389%_
            (let ((_%guard267391%_ _%$%guard267387267389%_))
              (cons (if (pair? _%value267386%_)
                        (cons (##car _%value267386%_)
                              (cons _%receiver267384%_
                                    (cons _%meta267383%_ '())))
                        '#f)
                    _%guard267391%_))
            '#f))))
  (define gxc#::component-guards::t
    (let ((__tmp268834 (list gxc#::basic-xform::t)))
      (##fast-call
       make-class-type
       'gxc#::component-guards::t
       '::component-guards
       __tmp268834
       '(guards)
       '()
       '#f)))
  (define gxc#::component-guards?
    (let () (##fast-call __make-class-predicate gxc#::component-guards::t)))
  (define gxc#::component-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::component-guards::t
       'guards)))
  (define gxc#::component-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::component-guards::t
       'guards)))
  (define gxc#&::component-guards-guards
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::component-guards::t
       'guards)))
  (define gxc#&::component-guards-unchecked-guards-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::component-guards::t
       'guards)))
  (define gxc#__make-::component-guards__%
    (lambda (_%@@keywords267343%_ _%$%guards267340267344%_)
      (let* ((_%guards267347%_
              (if (eq? _%$%guards267340267344%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards267340267344%_))
             (_%guards267357%_ _%guards267347%_))
        (##structure gxc#::component-guards::t _%guards267357%_))))
  (define gxc#__make-::component-guards__@
    (letrec ((_g268836_
              (lambda (_g268837_
                       #!optional
                       (_g268839_ '#!missing-argument)
                       #!rest
                       _g268838_)
                (if (##vector? _g268837_)
                    (let _g268840_ ((_g268842_ _g268839_) (_g268843_ #f))
                      (cond ((##not (##pair? _g268842_))
                             (##apply gxc#__make-::component-guards__%
                                      #f
                                      absent-value
                                      _g268839_))
                            ((##keyword? (##car _g268842_))
                             (let _g268841_ ((_g268842_ _g268842_)
                                             (_g268835_ absent-value))
                               (if (##pair? _g268842_)
                                   (let ((_g268844_ (##car _g268842_))
                                         (_g268845_ (##cdr _g268842_)))
                                     (cond ((##not (##pair? _g268845_))
                                            (##apply keyword-dispatch
                                                     _g268837_
                                                     _g268836_
                                                     _g268839_))
                                           ((and (##eq? _g268844_ 'guards:)
                                                 (##eq? _g268835_
                                                        absent-value))
                                            (_g268841_
                                             (##cdr _g268845_)
                                             (##car _g268845_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g268837_
                                                     _g268836_
                                                     _g268839_))))
                                   (if _g268843_
                                       (begin
                                         (##set-cdr! _g268843_ '())
                                         (##apply gxc#__make-::component-guards__%
                                                  #f
                                                  _g268835_
                                                  _g268839_))
                                       (gxc#__make-::component-guards__%
                                        #f
                                        _g268835_)))))
                            ((or (##eq? (##car _g268842_) '#!key)
                                 (##eq? (##car _g268842_) '#!rest))
                             (##apply keyword-dispatch
                                      _g268837_
                                      _g268836_
                                      _g268839_))
                            (else (_g268840_ (##cdr _g268842_) _g268842_))))
                    (##apply gxc#__make-::component-guards__%
                             _g268837_
                             (symbolic-table-ref
                              _g268837_
                              'guards:
                              absent-value)
                             (if (##eq? _g268839_ '#!missing-argument)
                                 _g268838_
                                 (##cons _g268839_ _g268838_)))))))
      _g268836_))
  (define gxc#__make-::component-guards
    (lambda _%$%args267341267379%_
      (gxc#__make-::component-guards__@ '#(guards:) _%$%args267341267379%_)))
  (define gxc#make-::component-guards__%
    (lambda (_%@@keywords267300%_ _%$%guards267297267301%_)
      (let* ((_%guards267304%_
              (if (eq? _%$%guards267297267301%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards267297267301%_))
             (_%guards267314%_
              (let ((_g268765_ _%guards267304%_))
                (if (##structure-direct-instance-of? _g268765_ 'HashTable::t)
                    _g268765_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g268765_))))))
        (gxc#__make-::component-guards__% '#f _%guards267314%_))))
  (define gxc#make-::component-guards__@
    (letrec ((_g268847_
              (lambda (_g268848_
                       #!optional
                       (_g268850_ '#!missing-argument)
                       #!rest
                       _g268849_)
                (if (##vector? _g268848_)
                    (let _g268851_ ((_g268853_ _g268850_) (_g268854_ #f))
                      (cond ((##not (##pair? _g268853_))
                             (##apply gxc#make-::component-guards__%
                                      #f
                                      absent-value
                                      _g268850_))
                            ((##keyword? (##car _g268853_))
                             (let _g268852_ ((_g268853_ _g268853_)
                                             (_g268846_ absent-value))
                               (if (##pair? _g268853_)
                                   (let ((_g268855_ (##car _g268853_))
                                         (_g268856_ (##cdr _g268853_)))
                                     (cond ((##not (##pair? _g268856_))
                                            (##apply keyword-dispatch
                                                     _g268848_
                                                     _g268847_
                                                     _g268850_))
                                           ((and (##eq? _g268855_ 'guards:)
                                                 (##eq? _g268846_
                                                        absent-value))
                                            (_g268852_
                                             (##cdr _g268856_)
                                             (##car _g268856_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g268848_
                                                     _g268847_
                                                     _g268850_))))
                                   (if _g268854_
                                       (begin
                                         (##set-cdr! _g268854_ '())
                                         (##apply gxc#make-::component-guards__%
                                                  #f
                                                  _g268846_
                                                  _g268850_))
                                       (gxc#make-::component-guards__%
                                        #f
                                        _g268846_)))))
                            ((or (##eq? (##car _g268853_) '#!key)
                                 (##eq? (##car _g268853_) '#!rest))
                             (##apply keyword-dispatch
                                      _g268848_
                                      _g268847_
                                      _g268850_))
                            (else (_g268851_ (##cdr _g268853_) _g268853_))))
                    (##apply gxc#make-::component-guards__%
                             _g268848_
                             (symbolic-table-ref
                              _g268848_
                              'guards:
                              absent-value)
                             (if (##eq? _g268850_ '#!missing-argument)
                                 _g268849_
                                 (##cons _g268850_ _g268849_)))))))
      _g268847_))
  (define gxc#make-::component-guards
    (lambda _%$%args267298267336%_
      (gxc#make-::component-guards__@ '#(guards:) _%$%args267298267336%_)))
  (define gxc#__::component-guards-guards-set!
    (lambda (_%$obj267271%_ _%guards267272%_)
      (let* ((_%$obj267281%_ _%$obj267271%_)
             (_%guards267286%_ _%guards267272%_))
        (##fast-call
         unchecked-slot-set!
         _%$obj267281%_
         'guards
         _%guards267286%_))))
  (define gxc#::component-guards-guards-set!
    (lambda (_%$obj267241%_ _%guards267243%_)
      (let* ((_%$obj267256%_
              (let ((_%val267253%_ _%$obj267241%_))
                (if (let ()
                      (##fast-call
                       class-instance?
                       gxc#::component-guards::t
                       _%val267253%_))
                    _%val267253%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/contract
                         'contract:
                         '(::component-guards? val)
                         'value:
                         _%val267253%_))
                      '#!void))))
             (_%guards267261%_
              (let ((_g268766_ _%guards267243%_))
                (if (##structure-direct-instance-of? _g268766_ 'HashTable::t)
                    _g268766_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g268766_))))))
        (gxc#__::component-guards-guards-set!
         _%$obj267256%_
         _%guards267261%_))))
  (define gxc#::component-guards-bind-methods!
    (let ((__tmp268857
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::component-guards::t
                '%#call
                gxc#guard-component-call%))
             (let () (##fast-call __seal-class! gxc#::component-guards::t)))))
      (##fast-call make-atomic-promise __tmp268857)))
  (define gxc#__apply-component-guards__%
    (lambda (_%@@keywords267185%_ _%$%guards267182267186%_ _%stx267187%_)
      (let* ((_%guards267189%_
              (if (eq? _%$%guards267182267186%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards267182267186%_))
             (_%guards267199%_ _%guards267189%_))
        (force gxc#::component-guards-bind-methods!)
        (let* ((_%self267222%_
                (let* ((_%guards267211%_ _%guards267199%_)
                       (_%guards267215%_ _%guards267211%_))
                  (gxc#__make-::component-guards__% '#f _%guards267215%_)))
               (__tmp268858
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self267222%_
                     _%stx267187%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp268858
           gxc#current-compile-method
           _%self267222%_)))))
  (define gxc#__apply-component-guards__@
    (letrec ((_g268860_
              (lambda (_g268861_
                       #!optional
                       (_g268863_ '#!missing-argument)
                       #!rest
                       _g268862_)
                (if (##vector? _g268861_)
                    (let _g268864_ ((_g268866_ _g268863_) (_g268867_ #f))
                      (cond ((##not (##pair? _g268866_))
                             (##apply gxc#__apply-component-guards__%
                                      #f
                                      absent-value
                                      _g268863_))
                            ((##keyword? (##car _g268866_))
                             (let _g268865_ ((_g268866_ _g268866_)
                                             (_g268859_ absent-value))
                               (if (##pair? _g268866_)
                                   (let ((_g268868_ (##car _g268866_))
                                         (_g268869_ (##cdr _g268866_)))
                                     (cond ((##not (##pair? _g268869_))
                                            (##apply keyword-dispatch
                                                     _g268861_
                                                     _g268860_
                                                     _g268863_))
                                           ((and (##eq? _g268868_ 'guards:)
                                                 (##eq? _g268859_
                                                        absent-value))
                                            (_g268865_
                                             (##cdr _g268869_)
                                             (##car _g268869_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g268861_
                                                     _g268860_
                                                     _g268863_))))
                                   (if _g268867_
                                       (begin
                                         (##set-cdr! _g268867_ '())
                                         (##apply gxc#__apply-component-guards__%
                                                  #f
                                                  _g268859_
                                                  _g268863_))
                                       (gxc#__apply-component-guards__%
                                        #f
                                        _g268859_)))))
                            ((or (##eq? (##car _g268866_) '#!key)
                                 (##eq? (##car _g268866_) '#!rest))
                             (##apply keyword-dispatch
                                      _g268861_
                                      _g268860_
                                      _g268863_))
                            (else (_g268864_ (##cdr _g268866_) _g268866_))))
                    (##apply gxc#__apply-component-guards__%
                             _g268861_
                             (symbolic-table-ref
                              _g268861_
                              'guards:
                              absent-value)
                             (if (##eq? _g268863_ '#!missing-argument)
                                 _g268862_
                                 (##cons _g268863_ _g268862_)))))))
      _g268860_))
  (define gxc#__apply-component-guards
    (lambda _%$%args267183267237%_
      (gxc#__apply-component-guards__@ '#(guards:) _%$%args267183267237%_)))
  (define gxc#apply-component-guards__%
    (lambda (_%@@keywords267141%_ _%$%guards267138267142%_ _%stx267143%_)
      (let* ((_%guards267146%_
              (if (eq? _%$%guards267138267142%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'guards:))
                  _%$%guards267138267142%_))
             (_%guards267156%_
              (let ((_g268767_ _%guards267146%_))
                (if (##structure-direct-instance-of? _g268767_ 'HashTable::t)
                    _g268767_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g268767_))))))
        (gxc#__apply-component-guards__% '#f _%guards267156%_ _%stx267143%_))))
  (define gxc#apply-component-guards__@
    (letrec ((_g268871_
              (lambda (_g268872_
                       #!optional
                       (_g268874_ '#!missing-argument)
                       #!rest
                       _g268873_)
                (if (##vector? _g268872_)
                    (let _g268875_ ((_g268877_ _g268874_) (_g268878_ #f))
                      (cond ((##not (##pair? _g268877_))
                             (##apply gxc#apply-component-guards__%
                                      #f
                                      absent-value
                                      _g268874_))
                            ((##keyword? (##car _g268877_))
                             (let _g268876_ ((_g268877_ _g268877_)
                                             (_g268870_ absent-value))
                               (if (##pair? _g268877_)
                                   (let ((_g268879_ (##car _g268877_))
                                         (_g268880_ (##cdr _g268877_)))
                                     (cond ((##not (##pair? _g268880_))
                                            (##apply keyword-dispatch
                                                     _g268872_
                                                     _g268871_
                                                     _g268874_))
                                           ((and (##eq? _g268879_ 'guards:)
                                                 (##eq? _g268870_
                                                        absent-value))
                                            (_g268876_
                                             (##cdr _g268880_)
                                             (##car _g268880_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g268872_
                                                     _g268871_
                                                     _g268874_))))
                                   (if _g268878_
                                       (begin
                                         (##set-cdr! _g268878_ '())
                                         (##apply gxc#apply-component-guards__%
                                                  #f
                                                  _g268870_
                                                  _g268874_))
                                       (gxc#apply-component-guards__%
                                        #f
                                        _g268870_)))))
                            ((or (##eq? (##car _g268877_) '#!key)
                                 (##eq? (##car _g268877_) '#!rest))
                             (##apply keyword-dispatch
                                      _g268872_
                                      _g268871_
                                      _g268874_))
                            (else (_g268875_ (##cdr _g268877_) _g268877_))))
                    (##apply gxc#apply-component-guards__%
                             _g268872_
                             (symbolic-table-ref
                              _g268872_
                              'guards:
                              absent-value)
                             (if (##eq? _g268874_ '#!missing-argument)
                                 _g268873_
                                 (##cons _g268874_ _g268873_)))))))
      _g268871_))
  (define gxc#apply-component-guards
    (lambda _%$%args267139267178%_
      (gxc#apply-component-guards__@ '#(guards:) _%$%args267139267178%_)))
  (define gxc#apply-value-check
    (lambda (_%expand-check267056%_ _%expr267057%_)
      (let* ((_%$%g267059267079%_
              (lambda (_%$%g267060267076%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g267060267076%_))))
             (_%$%g267058267134%_
              (lambda (_%$%g267060267082%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g267060267082%_))
                    (let ((_%$%e267063267084%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g267060267082%_))))
                      (let ((_%$%hd267064267087%_ (##car _%$%e267063267084%_))
                            (_%$%tl267065267089%_ (##cdr _%$%e267063267084%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd267064267087%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#lambda
                                   _%$%hd267064267087%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl267065267089%_))
                                    (let ((_%$%e267066267092%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl267065267089%_))))
                                      (let ((_%$%hd267067267095%_
                                             (##car _%$%e267066267092%_))
                                            (_%$%tl267068267097%_
                                             (##cdr _%$%e267066267092%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%hd267067267095%_))
                                            (let ((_%$%e267069267100%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%hd267067267095%_))))
                                              (let ((_%$%hd267070267103%_
                                                     (##car _%$%e267069267100%_))
                                                    (_%$%tl267071267105%_
                                                     (##cdr _%$%e267069267100%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl267071267105%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl267068267097%_))
                                                        (let ((_%$%e267072267108%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl267068267097%_))))
                  (let ((_%$%hd267073267111%_ (##car _%$%e267072267108%_))
                        (_%$%tl267074267113%_ (##cdr _%$%e267072267108%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl267074267113%_))
                        (cons '%#let-values
                              (cons (cons (cons (cons _%$%hd267070267103%_ '())
                                                (cons _%expr267057%_ '()))
                                          '())
                                    (cons _%$%hd267073267111%_ '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g267059267079%_ _%$%g267060267082%_)))))
                (let ()
                  (declare (not safe))
                  (_%$%g267059267079%_ _%$%g267060267082%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g267059267079%_
                                                       _%$%g267060267082%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g267059267079%_
                                               _%$%g267060267082%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g267059267079%_
                                       _%$%g267060267082%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%g267059267079%_ _%$%g267060267082%_)))
                            (let ()
                              (declare (not safe))
                              (_%$%g267059267079%_ _%$%g267060267082%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g267059267079%_ _%$%g267060267082%_)))))
             (__tmp268881 (_%expand-check267056%_)))
        (declare (not safe))
        (_%$%g267058267134%_ __tmp268881))))
  (define gxc#__guard-component-call%
    (lambda (_%self266788%_ _%stx266789%_)
      (let* ((_%self266798%_ _%self266788%_)
             (_%$e266842%_
              (let* ((_%h266816%_
                      (let ()
                        (##fast-call
                         unchecked-slot-ref
                         _%self266798%_
                         'guards)))
                     (_%key266819%_ _%stx266789%_)
                     (_%key266840%_
                      (let ((_%owner266832%_ _%h266816%_)
                            (_%candidate266834%_ _%key266819%_))
                        _%candidate266834%_)))
                (##fast-call __hash-get _%h266816%_ _%key266840%_))))
        (if _%$e266842%_
            (let* ((_%guard266846%_ _%$e266842%_)
                   (_%$%guard266848266857%_ _%guard266846%_)
                   (_%$%E266850266860%_
                    (lambda ()
                      (let ()
                        (declare (not safe))
                        (error '"No clause matching"
                               _%$%guard266848266857%_
                               '([store meta . expand-check])))
                      '#!void))
                   (_%$%K266851267036%_
                    (lambda (_%expand-check266863%_
                             _%meta266864%_
                             _%store266865%_)
                      (letrec ((_%check266867%_
                                (lambda (_%expr267034%_)
                                  (gxc#apply-value-check
                                   _%expand-check266863%_
                                   _%expr267034%_))))
                        (let* ((_%$%g266869266892%_
                                (lambda (_%$%g266870266889%_)
                                  (let ()
                                    (declare (not safe))
                                    (gx#raise-syntax-error
                                     '#f
                                     '"Bad syntax; invalid match target"
                                     _%$%g266870266889%_))))
                               (_%$%g266868267031%_
                                (lambda (_%$%g266870266895%_)
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%g266870266895%_))
                                      (let ((_%$%e266873266897%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%g266870266895%_))))
                                        (let ((_%$%hd266874266900%_
                                               (##car _%$%e266873266897%_))
                                              (_%$%tl266875266902%_
                                               (##cdr _%$%e266873266897%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl266875266902%_))
                                              (let ((_%$%e266876266905%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl266875266902%_))))
                                                (let ((_%$%hd266877266908%_
                                                       (##car _%$%e266876266905%_))
                                                      (_%$%tl266878266910%_
                                                       (##cdr _%$%e266876266905%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair/null?
                                                         _%$%tl266878266910%_))
                                                      (let ((_g268882_
                                                             (let ()
                                                               (##fast-call
                                                                gx#syntax-split-splice
                                                                _%$%tl266878266910%_
                                                                '0))))
                                                        (begin
                                                          #!void
                                                          (let ((_%$%target266879266913%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##values-ref _g268882_ 0))
                        (_%$%tl266881266915%_ (##values-ref _g268882_ 1)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl266881266915%_))
                        (letrec ((_%$%loop266882266918%_
                                  (lambda (_%$%hd266880266921%_
                                           _%$%arg266886266923%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd266880266921%_))
                                        (let ((_%$%e266883266925%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd266880266921%_))))
                                          (let ((_%$%lp-hd266884266928%_
                                                 (##car _%$%e266883266925%_))
                                                (_%$%lp-tl266885266930%_
                                                 (##cdr _%$%e266883266925%_)))
                                            (let ((__tmp268883
                                                   (cons _%$%lp-hd266884266928%_
                                                         _%$%arg266886266923%_)))
                                              (declare (not safe))
                                              (_%$%loop266882266918%_
                                               _%$%lp-tl266885266930%_
                                               __tmp268883))))
                                        (let* ((_%$%arg266887266933%_
                                                (reverse _%$%arg266886266923%_))
                                               (_%args266967%_
                                                (map (lambda (_%$%g266955266957%_)
                                                       (let ()
                                                         (##fast-call
                                                          gxc#compile-e__1
                                                          _%self266798%_
                                                          _%$%g266955266957%_)))
                                                     (let ((__tmp268884
                                                            (lambda (_%$%g266959266962%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%$%g266960266964%_)
                      (cons _%$%g266959266962%_ _%$%g266960266964%_))))
               (##fast-call foldr__0 __tmp268884 '() _%$%arg266887266933%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp268885
                                                (if _%store266865%_
                                                    (let* ((_%$%store266968266979%_
                                                            _%store266865%_)
                                                           (_%$%E266970266982%_
                                                            (lambda ()
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (error '"No clause matching"
                               _%$%store266968266979%_
                               '([value receiver owner])))
                      '#!void))
                   (_%$%K266971267007%_
                    (lambda (_%owner266985%_
                             _%receiver266986%_
                             _%value266987%_)
                      (let* ((_%ids266991%_
                              (map (lambda (_%_266989%_)
                                     (let ()
                                       (##fast-call
                                        gxc#generate-runtime-temporary__0)))
                                   _%args266967%_))
                             (_%refs266995%_
                              (map (lambda (_%id266993%_)
                                     (cons '%#ref (cons _%id266993%_ '())))
                                   _%ids266991%_))
                             (_%indices266997%_
                              (##iota (length _%args266967%_))))
                        (cons '%#begin-annotation
                              (cons (cons '@component-write
                                          (cons _%receiver266986%_
                                                (cons _%owner266985%_ '())))
                                    (cons (cons '%#let-values
                                                (cons (map (lambda (_%id267000%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%arg267001%_
                            _%i267002%_)
                     (cons (cons _%id267000%_ '())
                           (cons (if (= _%i267002%_ _%value266987%_)
                                     (cons '%#begin-annotation
                                           (cons (cons '@checked-cast
                                                       (cons _%meta266864%_
                                                             '()))
                                                 (cons _%arg267001%_ '())))
                                     _%arg267001%_)
                                 '())))
                   _%ids266991%_
                   _%args266967%_
                   _%indices266997%_)
              (cons (cons '%#call
                          (cons _%$%hd266877266908%_
                                (map (lambda (_%ref267004%_ _%i267005%_)
                                       (if (= _%i267005%_ _%value266987%_)
                                           (let ()
                                             (declare (not safe))
                                             (_%check266867%_ _%ref267004%_))
                                           _%ref267004%_))
                                     _%refs266995%_
                                     _%indices266997%_)))
                    '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '())))))))
              (if (pair? _%$%store266968266979%_)
                  (let ((_%$%hd266972267010%_ (##car _%$%store266968266979%_))
                        (_%$%tl266973267012%_ (##cdr _%$%store266968266979%_)))
                    (let ((_%value267015%_ _%$%hd266972267010%_))
                      (if (pair? _%$%tl266973267012%_)
                          (let ((_%$%hd266974267017%_
                                 (##car _%$%tl266973267012%_))
                                (_%$%tl266975267019%_
                                 (##cdr _%$%tl266973267012%_)))
                            (let ((_%receiver267022%_ _%$%hd266974267017%_))
                              (if (pair? _%$%tl266975267019%_)
                                  (let ((_%$%hd266976267024%_
                                         (##car _%$%tl266975267019%_))
                                        (_%$%tl266977267026%_
                                         (##cdr _%$%tl266975267019%_)))
                                    (let ((_%owner267029%_
                                           _%$%hd266976267024%_))
                                      (if (null? _%$%tl266977267026%_)
                                          (let ()
                                            (declare (not safe))
                                            (_%$%K266971267007%_
                                             _%owner267029%_
                                             _%receiver267022%_
                                             _%value267015%_))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%E266970266982%_)))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%E266970266982%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%E266970266982%_)))))
                  (let () (declare (not safe)) (_%$%E266970266982%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons '%#begin-annotation
                                                          (cons (cons '@component-read
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%meta266864%_ '()))
                        (cons (let ((__tmp268886
                                     (cons '%#call
                                           (cons _%$%hd266877266908%_
                                                 _%args266967%_))))
                                (declare (not safe))
                                (_%check266867%_ __tmp268886))
                              '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          (##fast-call
                                           gxc#xform-wrap-source
                                           __tmp268885
                                           _%stx266789%_))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop266882266918%_
                             _%$%target266879266913%_
                             '())))
                        (let ()
                          (declare (not safe))
                          (_%$%g266869266892%_ _%$%g266870266895%_))))))
              (let ()
                (declare (not safe))
                (_%$%g266869266892%_ _%$%g266870266895%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g266869266892%_
                                                 _%$%g266870266895%_)))))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%g266869266892%_
                                         _%$%g266870266895%_))))))
                          (declare (not safe))
                          (_%$%g266868267031%_ _%stx266789%_))))))
              (if (pair? _%$%guard266848266857%_)
                  (let ((_%$%hd266852267039%_ (##car _%$%guard266848266857%_))
                        (_%$%tl266853267041%_ (##cdr _%$%guard266848266857%_)))
                    (let ((_%store267044%_ _%$%hd266852267039%_))
                      (if (pair? _%$%tl266853267041%_)
                          (let ((_%$%hd266854267046%_
                                 (##car _%$%tl266853267041%_))
                                (_%$%tl266855267048%_
                                 (##cdr _%$%tl266853267041%_)))
                            (let* ((_%meta267051%_ _%$%hd266854267046%_)
                                   (_%expand-check267053%_
                                    _%$%tl266855267048%_))
                              (declare (not safe))
                              (_%$%K266851267036%_
                               _%expand-check267053%_
                               _%meta267051%_
                               _%store267044%_)))
                          (let ()
                            (declare (not safe))
                            (_%$%E266850266860%_)))))
                  (let () (declare (not safe)) (_%$%E266850266860%_))))
            (let ()
              (declare (not safe))
              (gxc#xform-call% _%self266798%_ _%stx266789%_))))))
  (define gxc#guard-component-call%
    (lambda (_%self266766%_ _%stx266767%_)
      (let ((_%self266776%_ _%self266766%_))
        (gxc#__guard-component-call% _%self266776%_ _%stx266767%_)))))
