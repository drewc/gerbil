(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#::generate-method-specializers::t
    (let ((__tmp351155 (list gxc#::identity::t))
          (__tmp351154 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::generate-method-specializers::t
       '::generate-method-specializers
       __tmp351155
       '()
       __tmp351154
       '#f)))
  (define gxc#::generate-method-specializers?
    (let ()
      (##fast-call
       __make-class-predicate
       gxc#::generate-method-specializers::t)))
  (define gxc#make-::generate-method-specializers
    (lambda _%$args349856%_
      (##apply make-instance
               gxc#::generate-method-specializers::t
               _%$args349856%_)))
  (define gxc#::generate-method-specializers-bind-methods!
    (let ((__tmp351156
           (lambda ()
             (force gxc#::identity-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#begin-syntax
                gxc#xform-begin-syntax%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#module
                gxc#xform-module%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::generate-method-specializers::t
                '%#define-values
                gxc#generate-method-specializers-define-values%))
             (let ()
               (##fast-call
                __seal-class!
                gxc#::generate-method-specializers::t)))))
      (##fast-call make-atomic-promise __tmp351156)))
  (define gxc#apply-generate-method-specializers
    (lambda (_%stx349846%_)
      (force gxc#::generate-method-specializers-bind-methods!)
      (let* ((_%self349849%_
              (let ((__obj351134
                     (##structure gxc#::generate-method-specializers::t)))
                __obj351134))
             (__tmp351157
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self349849%_
                   _%stx349846%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp351157
         gxc#current-compile-method
         _%self349849%_))))
  (define gxc#::extract-receiver::t
    (let ((__tmp351159 (list gxc#::false::t))
          (__tmp351158 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::extract-receiver::t
       '::extract-receiver
       __tmp351159
       '()
       __tmp351158
       '#f)))
  (define gxc#::extract-receiver?
    (let () (##fast-call __make-class-predicate gxc#::extract-receiver::t)))
  (define gxc#make-::extract-receiver
    (lambda _%$args349843%_
      (##apply make-instance gxc#::extract-receiver::t _%$args349843%_)))
  (define gxc#::extract-receiver-bind-methods!
    (let ((__tmp351160
           (lambda ()
             (force gxc#::false-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#begin
                gxc#apply-last-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#begin-annotation
                gxc#extract-receiver-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#let-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#letrec-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#letrec*-values
                gxc#apply-body-last-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::extract-receiver::t
                '%#if
                gxc#extract-receiver-if%))
             (let () (##fast-call __seal-class! gxc#::extract-receiver::t)))))
      (##fast-call make-atomic-promise __tmp351160)))
  (define gxc#apply-extract-receiver
    (lambda (_%stx349833%_)
      (force gxc#::extract-receiver-bind-methods!)
      (let* ((_%self349836%_
              (let ((__obj351136 (##structure gxc#::extract-receiver::t)))
                __obj351136))
             (__tmp351161
              (lambda ()
                (let ()
                  (##fast-call
                   gxc#compile-e__1
                   _%self349836%_
                   _%stx349833%_)))))
        (##fast-call
         call-with-parameters__1
         __tmp351161
         gxc#current-compile-method
         _%self349836%_))))
  (define gxc#::collect-object-refs::t
    (let ((__tmp351163 (list gxc#::void::t))
          (__tmp351162 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::collect-object-refs::t
       '::collect-object-refs
       __tmp351163
       '(receiver methods slots)
       __tmp351162
       '#f)))
  (define gxc#::collect-object-refs?
    (let () (##fast-call __make-class-predicate gxc#::collect-object-refs::t)))
  (define gxc#::collect-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#::collect-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#::collect-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#::collect-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#::collect-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#::collect-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#&::collect-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#&::collect-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#&::collect-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#&::collect-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'receiver)))
  (define gxc#&::collect-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'methods)))
  (define gxc#&::collect-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::collect-object-refs::t
       'slots)))
  (define gxc#__make-::collect-object-refs__%
    (lambda (_%@@keywords349781%_
             _%$%receiver349776349782%_
             _%$%methods349777349784%_
             _%$%slots349778349786%_)
      (let* ((_%receiver349789%_
              (if (eq? _%$%receiver349776349782%_ absent-value)
                  '#f
                  _%$%receiver349776349782%_))
             (_%methods349791%_
              (if (eq? _%$%methods349777349784%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods349777349784%_))
             (_%slots349793%_
              (if (eq? _%$%slots349778349786%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots349778349786%_))
             (_%methods349805%_ _%methods349791%_)
             (_%slots349810%_ _%slots349793%_))
        (##structure
         gxc#::collect-object-refs::t
         _%receiver349789%_
         _%methods349805%_
         _%slots349810%_))))
  (define gxc#__make-::collect-object-refs__@
    (letrec ((_g351167_
              (lambda (_g351168_
                       #!optional
                       (_g351170_ '#!missing-argument)
                       #!rest
                       _g351169_)
                (if (##vector? _g351168_)
                    (let _g351171_ ((_g351173_ _g351170_) (_g351174_ #f))
                      (cond ((##not (##pair? _g351173_))
                             (##apply gxc#__make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g351170_))
                            ((##keyword? (##car _g351173_))
                             (let _g351172_ ((_g351173_ _g351173_)
                                             (_g351164_ absent-value)
                                             (_g351165_ absent-value)
                                             (_g351166_ absent-value))
                               (if (##pair? _g351173_)
                                   (let ((_g351175_ (##car _g351173_))
                                         (_g351176_ (##cdr _g351173_)))
                                     (cond ((##not (##pair? _g351176_))
                                            (##apply keyword-dispatch
                                                     _g351168_
                                                     _g351167_
                                                     _g351170_))
                                           ((and (##eq? _g351175_ 'receiver:)
                                                 (##eq? _g351164_
                                                        absent-value))
                                            (_g351172_
                                             (##cdr _g351176_)
                                             (##car _g351176_)
                                             _g351165_
                                             _g351166_))
                                           ((and (##eq? _g351175_ 'methods:)
                                                 (##eq? _g351165_
                                                        absent-value))
                                            (_g351172_
                                             (##cdr _g351176_)
                                             _g351164_
                                             (##car _g351176_)
                                             _g351166_))
                                           ((and (##eq? _g351175_ 'slots:)
                                                 (##eq? _g351166_
                                                        absent-value))
                                            (_g351172_
                                             (##cdr _g351176_)
                                             _g351164_
                                             _g351165_
                                             (##car _g351176_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g351168_
                                                     _g351167_
                                                     _g351170_))))
                                   (if _g351174_
                                       (begin
                                         (##set-cdr! _g351174_ '())
                                         (##apply gxc#__make-::collect-object-refs__%
                                                  #f
                                                  _g351164_
                                                  _g351165_
                                                  _g351166_
                                                  _g351170_))
                                       (gxc#__make-::collect-object-refs__%
                                        #f
                                        _g351164_
                                        _g351165_
                                        _g351166_)))))
                            ((or (##eq? (##car _g351173_) '#!key)
                                 (##eq? (##car _g351173_) '#!rest))
                             (##apply keyword-dispatch
                                      _g351168_
                                      _g351167_
                                      _g351170_))
                            (else (_g351171_ (##cdr _g351173_) _g351173_))))
                    (##apply gxc#__make-::collect-object-refs__%
                             _g351168_
                             (symbolic-table-ref
                              _g351168_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g351168_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g351168_
                              'slots:
                              absent-value)
                             (if (##eq? _g351170_ '#!missing-argument)
                                 _g351169_
                                 (##cons _g351170_ _g351169_)))))))
      _g351167_))
  (define gxc#__make-::collect-object-refs
    (lambda _%$%args349779349830%_
      (gxc#__make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args349779349830%_)))
  (define gxc#make-::collect-object-refs__%
    (lambda (_%@@keywords349722%_
             _%$%receiver349717349723%_
             _%$%methods349718349725%_
             _%$%slots349719349727%_)
      (let* ((_%receiver349730%_
              (if (eq? _%$%receiver349717349723%_ absent-value)
                  '#f
                  _%$%receiver349717349723%_))
             (_%methods349733%_
              (if (eq? _%$%methods349718349725%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods349718349725%_))
             (_%slots349735%_
              (if (eq? _%$%slots349719349727%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots349719349727%_))
             (_%methods349747%_
              (let ((_g351138_ _%methods349733%_))
                (if (##structure-direct-instance-of? _g351138_ 'HashTable::t)
                    _g351138_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351138_)))))
             (_%slots349752%_
              (let ((_g351139_ _%slots349735%_))
                (if (##structure-direct-instance-of? _g351139_ 'HashTable::t)
                    _g351139_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351139_))))))
        (gxc#__make-::collect-object-refs__%
         '#f
         _%receiver349730%_
         _%methods349747%_
         _%slots349752%_))))
  (define gxc#make-::collect-object-refs__@
    (letrec ((_g351180_
              (lambda (_g351181_
                       #!optional
                       (_g351183_ '#!missing-argument)
                       #!rest
                       _g351182_)
                (if (##vector? _g351181_)
                    (let _g351184_ ((_g351186_ _g351183_) (_g351187_ #f))
                      (cond ((##not (##pair? _g351186_))
                             (##apply gxc#make-::collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g351183_))
                            ((##keyword? (##car _g351186_))
                             (let _g351185_ ((_g351186_ _g351186_)
                                             (_g351177_ absent-value)
                                             (_g351178_ absent-value)
                                             (_g351179_ absent-value))
                               (if (##pair? _g351186_)
                                   (let ((_g351188_ (##car _g351186_))
                                         (_g351189_ (##cdr _g351186_)))
                                     (cond ((##not (##pair? _g351189_))
                                            (##apply keyword-dispatch
                                                     _g351181_
                                                     _g351180_
                                                     _g351183_))
                                           ((and (##eq? _g351188_ 'receiver:)
                                                 (##eq? _g351177_
                                                        absent-value))
                                            (_g351185_
                                             (##cdr _g351189_)
                                             (##car _g351189_)
                                             _g351178_
                                             _g351179_))
                                           ((and (##eq? _g351188_ 'methods:)
                                                 (##eq? _g351178_
                                                        absent-value))
                                            (_g351185_
                                             (##cdr _g351189_)
                                             _g351177_
                                             (##car _g351189_)
                                             _g351179_))
                                           ((and (##eq? _g351188_ 'slots:)
                                                 (##eq? _g351179_
                                                        absent-value))
                                            (_g351185_
                                             (##cdr _g351189_)
                                             _g351177_
                                             _g351178_
                                             (##car _g351189_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g351181_
                                                     _g351180_
                                                     _g351183_))))
                                   (if _g351187_
                                       (begin
                                         (##set-cdr! _g351187_ '())
                                         (##apply gxc#make-::collect-object-refs__%
                                                  #f
                                                  _g351177_
                                                  _g351178_
                                                  _g351179_
                                                  _g351183_))
                                       (gxc#make-::collect-object-refs__%
                                        #f
                                        _g351177_
                                        _g351178_
                                        _g351179_)))))
                            ((or (##eq? (##car _g351186_) '#!key)
                                 (##eq? (##car _g351186_) '#!rest))
                             (##apply keyword-dispatch
                                      _g351181_
                                      _g351180_
                                      _g351183_))
                            (else (_g351184_ (##cdr _g351186_) _g351186_))))
                    (##apply gxc#make-::collect-object-refs__%
                             _g351181_
                             (symbolic-table-ref
                              _g351181_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g351181_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g351181_
                              'slots:
                              absent-value)
                             (if (##eq? _g351183_ '#!missing-argument)
                                 _g351182_
                                 (##cons _g351183_ _g351182_)))))))
      _g351180_))
  (define gxc#make-::collect-object-refs
    (lambda _%$%args349720349772%_
      (gxc#make-::collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args349720349772%_)))
  (define gxc#__::collect-object-refs-methods-set!
    (lambda (_%$obj349691%_ _%methods349692%_)
      (let* ((_%$obj349701%_ _%$obj349691%_)
             (_%methods349706%_ _%methods349692%_))
        (##unchecked-structure-set!
         _%$obj349701%_
         _%methods349706%_
         '2
         '#f
         '#f))))
  (define gxc#::collect-object-refs-methods-set!
    (lambda (_%$obj349662%_ _%methods349663%_)
      (let* ((_%$obj349676%_
              (let ((_%val349673%_ _%$obj349662%_))
                (if (##structure-direct-instance-of?
                     _%val349673%_
                     'gxc#::collect-object-refs::t)
                    _%val349673%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::collect-object-refs? val)
                         'value:
                         _%val349673%_))
                      '#!void))))
             (_%methods349681%_
              (let ((_g351140_ _%methods349663%_))
                (if (##structure-direct-instance-of? _g351140_ 'HashTable::t)
                    _g351140_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351140_))))))
        (gxc#__::collect-object-refs-methods-set!
         _%$obj349676%_
         _%methods349681%_))))
  (define gxc#__::collect-object-refs-slots-set!
    (lambda (_%$obj349637%_ _%slots349638%_)
      (let* ((_%$obj349647%_ _%$obj349637%_) (_%slots349652%_ _%slots349638%_))
        (##unchecked-structure-set!
         _%$obj349647%_
         _%slots349652%_
         '3
         '#f
         '#f))))
  (define gxc#::collect-object-refs-slots-set!
    (lambda (_%$obj349607%_ _%slots349609%_)
      (let* ((_%$obj349622%_
              (let ((_%val349619%_ _%$obj349607%_))
                (if (##structure-direct-instance-of?
                     _%val349619%_
                     'gxc#::collect-object-refs::t)
                    _%val349619%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::collect-object-refs? val)
                         'value:
                         _%val349619%_))
                      '#!void))))
             (_%slots349627%_
              (let ((_g351141_ _%slots349609%_))
                (if (##structure-direct-instance-of? _g351141_ 'HashTable::t)
                    _g351141_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351141_))))))
        (gxc#__::collect-object-refs-slots-set!
         _%$obj349622%_
         _%slots349627%_))))
  (define gxc#::collect-object-refs-bind-methods!
    (let ((__tmp351190
           (lambda ()
             (force gxc#::void-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#begin
                gxc#apply-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#begin-annotation
                gxc#apply-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#lambda
                gxc#apply-body-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#case-lambda
                gxc#apply-body-case-lambda%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#let-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#letrec-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#letrec*-values
                gxc#apply-body-let-values%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#call
                gxc#collect-object-refs-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#if
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#set!
                gxc#apply-body-setq%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-direct-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-direct-set!
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-unchecked-ref
                gxc#apply-operands))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::collect-object-refs::t
                '%#struct-unchecked-set!
                gxc#apply-operands))
             (let ()
               (##fast-call __seal-class! gxc#::collect-object-refs::t)))))
      (##fast-call make-atomic-promise __tmp351190)))
  (define gxc#__apply-collect-object-refs__%
    (lambda (_%@@keywords349529%_
             _%$%receiver349524349530%_
             _%$%methods349525349531%_
             _%$%slots349526349532%_
             _%stx349533%_)
      (let* ((_%receiver349535%_
              (if (eq? _%$%receiver349524349530%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver349524349530%_))
             (_%methods349537%_
              (if (eq? _%$%methods349525349531%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods349525349531%_))
             (_%slots349539%_
              (if (eq? _%$%slots349526349532%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots349526349532%_))
             (_%methods349551%_ _%methods349537%_)
             (_%slots349556%_ _%slots349539%_))
        (force gxc#::collect-object-refs-bind-methods!)
        (let* ((_%self349588%_
                (let* ((_%receiver349566%_ _%receiver349535%_)
                       (_%methods349569%_ _%methods349551%_)
                       (_%slots349572%_ _%slots349556%_)
                       (_%methods349576%_ _%methods349569%_)
                       (_%slots349584%_ _%slots349572%_))
                  (gxc#__make-::collect-object-refs__%
                   '#f
                   _%receiver349566%_
                   _%methods349576%_
                   _%slots349584%_)))
               (__tmp351191
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self349588%_
                     _%stx349533%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp351191
           gxc#current-compile-method
           _%self349588%_)))))
  (define gxc#__apply-collect-object-refs__@
    (letrec ((_g351195_
              (lambda (_g351196_
                       #!optional
                       (_g351198_ '#!missing-argument)
                       #!rest
                       _g351197_)
                (if (##vector? _g351196_)
                    (let _g351199_ ((_g351201_ _g351198_) (_g351202_ #f))
                      (cond ((##not (##pair? _g351201_))
                             (##apply gxc#__apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g351198_))
                            ((##keyword? (##car _g351201_))
                             (let _g351200_ ((_g351201_ _g351201_)
                                             (_g351192_ absent-value)
                                             (_g351193_ absent-value)
                                             (_g351194_ absent-value))
                               (if (##pair? _g351201_)
                                   (let ((_g351203_ (##car _g351201_))
                                         (_g351204_ (##cdr _g351201_)))
                                     (cond ((##not (##pair? _g351204_))
                                            (##apply keyword-dispatch
                                                     _g351196_
                                                     _g351195_
                                                     _g351198_))
                                           ((and (##eq? _g351203_ 'receiver:)
                                                 (##eq? _g351192_
                                                        absent-value))
                                            (_g351200_
                                             (##cdr _g351204_)
                                             (##car _g351204_)
                                             _g351193_
                                             _g351194_))
                                           ((and (##eq? _g351203_ 'methods:)
                                                 (##eq? _g351193_
                                                        absent-value))
                                            (_g351200_
                                             (##cdr _g351204_)
                                             _g351192_
                                             (##car _g351204_)
                                             _g351194_))
                                           ((and (##eq? _g351203_ 'slots:)
                                                 (##eq? _g351194_
                                                        absent-value))
                                            (_g351200_
                                             (##cdr _g351204_)
                                             _g351192_
                                             _g351193_
                                             (##car _g351204_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g351196_
                                                     _g351195_
                                                     _g351198_))))
                                   (if _g351202_
                                       (begin
                                         (##set-cdr! _g351202_ '())
                                         (##apply gxc#__apply-collect-object-refs__%
                                                  #f
                                                  _g351192_
                                                  _g351193_
                                                  _g351194_
                                                  _g351198_))
                                       (gxc#__apply-collect-object-refs__%
                                        #f
                                        _g351192_
                                        _g351193_
                                        _g351194_)))))
                            ((or (##eq? (##car _g351201_) '#!key)
                                 (##eq? (##car _g351201_) '#!rest))
                             (##apply keyword-dispatch
                                      _g351196_
                                      _g351195_
                                      _g351198_))
                            (else (_g351199_ (##cdr _g351201_) _g351201_))))
                    (##apply gxc#__apply-collect-object-refs__%
                             _g351196_
                             (symbolic-table-ref
                              _g351196_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g351196_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g351196_
                              'slots:
                              absent-value)
                             (if (##eq? _g351198_ '#!missing-argument)
                                 _g351197_
                                 (##cons _g351198_ _g351197_)))))))
      _g351195_))
  (define gxc#__apply-collect-object-refs
    (lambda _%$%args349527349603%_
      (gxc#__apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args349527349603%_)))
  (define gxc#apply-collect-object-refs__%
    (lambda (_%@@keywords349472%_
             _%$%receiver349467349473%_
             _%$%methods349468349474%_
             _%$%slots349469349475%_
             _%stx349476%_)
      (let* ((_%receiver349479%_
              (if (eq? _%$%receiver349467349473%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver349467349473%_))
             (_%methods349481%_
              (if (eq? _%$%methods349468349474%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods349468349474%_))
             (_%slots349483%_
              (if (eq? _%$%slots349469349475%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots349469349475%_))
             (_%methods349495%_
              (let ((_g351142_ _%methods349481%_))
                (if (##structure-direct-instance-of? _g351142_ 'HashTable::t)
                    _g351142_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351142_)))))
             (_%slots349500%_
              (let ((_g351143_ _%slots349483%_))
                (if (##structure-direct-instance-of? _g351143_ 'HashTable::t)
                    _g351143_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351143_))))))
        (gxc#__apply-collect-object-refs__%
         '#f
         _%receiver349479%_
         _%methods349495%_
         _%slots349500%_
         _%stx349476%_))))
  (define gxc#apply-collect-object-refs__@
    (letrec ((_g351208_
              (lambda (_g351209_
                       #!optional
                       (_g351211_ '#!missing-argument)
                       #!rest
                       _g351210_)
                (if (##vector? _g351209_)
                    (let _g351212_ ((_g351214_ _g351211_) (_g351215_ #f))
                      (cond ((##not (##pair? _g351214_))
                             (##apply gxc#apply-collect-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g351211_))
                            ((##keyword? (##car _g351214_))
                             (let _g351213_ ((_g351214_ _g351214_)
                                             (_g351205_ absent-value)
                                             (_g351206_ absent-value)
                                             (_g351207_ absent-value))
                               (if (##pair? _g351214_)
                                   (let ((_g351216_ (##car _g351214_))
                                         (_g351217_ (##cdr _g351214_)))
                                     (cond ((##not (##pair? _g351217_))
                                            (##apply keyword-dispatch
                                                     _g351209_
                                                     _g351208_
                                                     _g351211_))
                                           ((and (##eq? _g351216_ 'receiver:)
                                                 (##eq? _g351205_
                                                        absent-value))
                                            (_g351213_
                                             (##cdr _g351217_)
                                             (##car _g351217_)
                                             _g351206_
                                             _g351207_))
                                           ((and (##eq? _g351216_ 'methods:)
                                                 (##eq? _g351206_
                                                        absent-value))
                                            (_g351213_
                                             (##cdr _g351217_)
                                             _g351205_
                                             (##car _g351217_)
                                             _g351207_))
                                           ((and (##eq? _g351216_ 'slots:)
                                                 (##eq? _g351207_
                                                        absent-value))
                                            (_g351213_
                                             (##cdr _g351217_)
                                             _g351205_
                                             _g351206_
                                             (##car _g351217_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g351209_
                                                     _g351208_
                                                     _g351211_))))
                                   (if _g351215_
                                       (begin
                                         (##set-cdr! _g351215_ '())
                                         (##apply gxc#apply-collect-object-refs__%
                                                  #f
                                                  _g351205_
                                                  _g351206_
                                                  _g351207_
                                                  _g351211_))
                                       (gxc#apply-collect-object-refs__%
                                        #f
                                        _g351205_
                                        _g351206_
                                        _g351207_)))))
                            ((or (##eq? (##car _g351214_) '#!key)
                                 (##eq? (##car _g351214_) '#!rest))
                             (##apply keyword-dispatch
                                      _g351209_
                                      _g351208_
                                      _g351211_))
                            (else (_g351212_ (##cdr _g351214_) _g351214_))))
                    (##apply gxc#apply-collect-object-refs__%
                             _g351209_
                             (symbolic-table-ref
                              _g351209_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g351209_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g351209_
                              'slots:
                              absent-value)
                             (if (##eq? _g351211_ '#!missing-argument)
                                 _g351210_
                                 (##cons _g351211_ _g351210_)))))))
      _g351208_))
  (define gxc#apply-collect-object-refs
    (lambda _%$%args349470349520%_
      (gxc#apply-collect-object-refs__@
       '#(receiver: slots: methods:)
       _%$%args349470349520%_)))
  (define gxc#::subst-object-refs::t
    (let ((__tmp351219 (list gxc#::basic-xform-expression::t))
          (__tmp351218 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::subst-object-refs::t
       '::subst-object-refs
       __tmp351219
       '(receiver klass methods slots classes)
       __tmp351218
       '#f)))
  (define gxc#::subst-object-refs?
    (let () (##fast-call __make-class-predicate gxc#::subst-object-refs::t)))
  (define gxc#::subst-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#::subst-object-refs-klass
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#::subst-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#::subst-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#::subst-object-refs-classes
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#::subst-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#::subst-object-refs-klass-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#::subst-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#::subst-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#::subst-object-refs-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#&::subst-object-refs-receiver
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#&::subst-object-refs-klass
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#&::subst-object-refs-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#&::subst-object-refs-slots
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#&::subst-object-refs-classes
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#&::subst-object-refs-receiver-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'receiver)))
  (define gxc#&::subst-object-refs-klass-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'klass)))
  (define gxc#&::subst-object-refs-unchecked-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'methods)))
  (define gxc#&::subst-object-refs-unchecked-slots-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'slots)))
  (define gxc#&::subst-object-refs-unchecked-classes-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::subst-object-refs::t
       'classes)))
  (define gxc#__make-::subst-object-refs__%
    (lambda (_%@@keywords349401%_
             _%$%receiver349394349402%_
             _%$%klass349395349404%_
             _%$%methods349396349406%_
             _%$%slots349397349408%_
             _%$%classes349398349410%_)
      (let* ((_%receiver349413%_
              (if (eq? _%$%receiver349394349402%_ absent-value)
                  '#f
                  _%$%receiver349394349402%_))
             (_%klass349415%_
              (if (eq? _%$%klass349395349404%_ absent-value)
                  '#f
                  _%$%klass349395349404%_))
             (_%methods349417%_
              (if (eq? _%$%methods349396349406%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods349396349406%_))
             (_%slots349419%_
              (if (eq? _%$%slots349397349408%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots349397349408%_))
             (_%classes349421%_
              (if (eq? _%$%classes349398349410%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes349398349410%_))
             (_%methods349435%_ _%methods349417%_)
             (_%slots349440%_ _%slots349419%_)
             (_%classes349443%_ _%classes349421%_))
        (##structure
         gxc#::subst-object-refs::t
         _%receiver349413%_
         _%klass349415%_
         _%methods349435%_
         _%slots349440%_
         _%classes349443%_))))
  (define gxc#__make-::subst-object-refs__@
    (letrec ((_g351225_
              (lambda (_g351226_
                       #!optional
                       (_g351228_ '#!missing-argument)
                       #!rest
                       _g351227_)
                (if (##vector? _g351226_)
                    (let _g351229_ ((_g351231_ _g351228_) (_g351232_ #f))
                      (cond ((##not (##pair? _g351231_))
                             (##apply gxc#__make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g351228_))
                            ((##keyword? (##car _g351231_))
                             (let _g351230_ ((_g351231_ _g351231_)
                                             (_g351220_ absent-value)
                                             (_g351221_ absent-value)
                                             (_g351222_ absent-value)
                                             (_g351223_ absent-value)
                                             (_g351224_ absent-value))
                               (if (##pair? _g351231_)
                                   (let ((_g351233_ (##car _g351231_))
                                         (_g351234_ (##cdr _g351231_)))
                                     (cond ((##not (##pair? _g351234_))
                                            (##apply keyword-dispatch
                                                     _g351226_
                                                     _g351225_
                                                     _g351228_))
                                           ((and (##eq? _g351233_ 'receiver:)
                                                 (##eq? _g351220_
                                                        absent-value))
                                            (_g351230_
                                             (##cdr _g351234_)
                                             (##car _g351234_)
                                             _g351221_
                                             _g351222_
                                             _g351223_
                                             _g351224_))
                                           ((and (##eq? _g351233_ 'klass:)
                                                 (##eq? _g351221_
                                                        absent-value))
                                            (_g351230_
                                             (##cdr _g351234_)
                                             _g351220_
                                             (##car _g351234_)
                                             _g351222_
                                             _g351223_
                                             _g351224_))
                                           ((and (##eq? _g351233_ 'methods:)
                                                 (##eq? _g351222_
                                                        absent-value))
                                            (_g351230_
                                             (##cdr _g351234_)
                                             _g351220_
                                             _g351221_
                                             (##car _g351234_)
                                             _g351223_
                                             _g351224_))
                                           ((and (##eq? _g351233_ 'slots:)
                                                 (##eq? _g351223_
                                                        absent-value))
                                            (_g351230_
                                             (##cdr _g351234_)
                                             _g351220_
                                             _g351221_
                                             _g351222_
                                             (##car _g351234_)
                                             _g351224_))
                                           ((and (##eq? _g351233_ 'classes:)
                                                 (##eq? _g351224_
                                                        absent-value))
                                            (_g351230_
                                             (##cdr _g351234_)
                                             _g351220_
                                             _g351221_
                                             _g351222_
                                             _g351223_
                                             (##car _g351234_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g351226_
                                                     _g351225_
                                                     _g351228_))))
                                   (if _g351232_
                                       (begin
                                         (##set-cdr! _g351232_ '())
                                         (##apply gxc#__make-::subst-object-refs__%
                                                  #f
                                                  _g351220_
                                                  _g351221_
                                                  _g351222_
                                                  _g351223_
                                                  _g351224_
                                                  _g351228_))
                                       (gxc#__make-::subst-object-refs__%
                                        #f
                                        _g351220_
                                        _g351221_
                                        _g351222_
                                        _g351223_
                                        _g351224_)))))
                            ((or (##eq? (##car _g351231_) '#!key)
                                 (##eq? (##car _g351231_) '#!rest))
                             (##apply keyword-dispatch
                                      _g351226_
                                      _g351225_
                                      _g351228_))
                            (else (_g351229_ (##cdr _g351231_) _g351231_))))
                    (##apply gxc#__make-::subst-object-refs__%
                             _g351226_
                             (symbolic-table-ref
                              _g351226_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g351226_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g351226_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g351226_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g351226_
                              'classes:
                              absent-value)
                             (if (##eq? _g351228_ '#!missing-argument)
                                 _g351227_
                                 (##cons _g351228_ _g351227_)))))))
      _g351225_))
  (define gxc#__make-::subst-object-refs
    (lambda _%$%args349399349463%_
      (gxc#__make-::subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args349399349463%_)))
  (define gxc#make-::subst-object-refs__%
    (lambda (_%@@keywords349326%_
             _%$%receiver349319349327%_
             _%$%klass349320349329%_
             _%$%methods349321349331%_
             _%$%slots349322349333%_
             _%$%classes349323349335%_)
      (let* ((_%receiver349338%_
              (if (eq? _%$%receiver349319349327%_ absent-value)
                  '#f
                  _%$%receiver349319349327%_))
             (_%klass349341%_
              (if (eq? _%$%klass349320349329%_ absent-value)
                  '#f
                  _%$%klass349320349329%_))
             (_%methods349344%_
              (if (eq? _%$%methods349321349331%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods349321349331%_))
             (_%slots349346%_
              (if (eq? _%$%slots349322349333%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots349322349333%_))
             (_%classes349348%_
              (if (eq? _%$%classes349323349335%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes349323349335%_))
             (_%methods349362%_
              (let ((_g351145_ _%methods349344%_))
                (if (##structure-direct-instance-of? _g351145_ 'HashTable::t)
                    _g351145_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351145_)))))
             (_%slots349367%_
              (let ((_g351146_ _%slots349346%_))
                (if (##structure-direct-instance-of? _g351146_ 'HashTable::t)
                    _g351146_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351146_)))))
             (_%classes349370%_
              (let ((_g351147_ _%classes349348%_))
                (if (##structure-direct-instance-of? _g351147_ 'HashTable::t)
                    _g351147_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351147_))))))
        (gxc#__make-::subst-object-refs__%
         '#f
         _%receiver349338%_
         _%klass349341%_
         _%methods349362%_
         _%slots349367%_
         _%classes349370%_))))
  (define gxc#make-::subst-object-refs__@
    (letrec ((_g351240_
              (lambda (_g351241_
                       #!optional
                       (_g351243_ '#!missing-argument)
                       #!rest
                       _g351242_)
                (if (##vector? _g351241_)
                    (let _g351244_ ((_g351246_ _g351243_) (_g351247_ #f))
                      (cond ((##not (##pair? _g351246_))
                             (##apply gxc#make-::subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g351243_))
                            ((##keyword? (##car _g351246_))
                             (let _g351245_ ((_g351246_ _g351246_)
                                             (_g351235_ absent-value)
                                             (_g351236_ absent-value)
                                             (_g351237_ absent-value)
                                             (_g351238_ absent-value)
                                             (_g351239_ absent-value))
                               (if (##pair? _g351246_)
                                   (let ((_g351248_ (##car _g351246_))
                                         (_g351249_ (##cdr _g351246_)))
                                     (cond ((##not (##pair? _g351249_))
                                            (##apply keyword-dispatch
                                                     _g351241_
                                                     _g351240_
                                                     _g351243_))
                                           ((and (##eq? _g351248_ 'receiver:)
                                                 (##eq? _g351235_
                                                        absent-value))
                                            (_g351245_
                                             (##cdr _g351249_)
                                             (##car _g351249_)
                                             _g351236_
                                             _g351237_
                                             _g351238_
                                             _g351239_))
                                           ((and (##eq? _g351248_ 'klass:)
                                                 (##eq? _g351236_
                                                        absent-value))
                                            (_g351245_
                                             (##cdr _g351249_)
                                             _g351235_
                                             (##car _g351249_)
                                             _g351237_
                                             _g351238_
                                             _g351239_))
                                           ((and (##eq? _g351248_ 'methods:)
                                                 (##eq? _g351237_
                                                        absent-value))
                                            (_g351245_
                                             (##cdr _g351249_)
                                             _g351235_
                                             _g351236_
                                             (##car _g351249_)
                                             _g351238_
                                             _g351239_))
                                           ((and (##eq? _g351248_ 'slots:)
                                                 (##eq? _g351238_
                                                        absent-value))
                                            (_g351245_
                                             (##cdr _g351249_)
                                             _g351235_
                                             _g351236_
                                             _g351237_
                                             (##car _g351249_)
                                             _g351239_))
                                           ((and (##eq? _g351248_ 'classes:)
                                                 (##eq? _g351239_
                                                        absent-value))
                                            (_g351245_
                                             (##cdr _g351249_)
                                             _g351235_
                                             _g351236_
                                             _g351237_
                                             _g351238_
                                             (##car _g351249_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g351241_
                                                     _g351240_
                                                     _g351243_))))
                                   (if _g351247_
                                       (begin
                                         (##set-cdr! _g351247_ '())
                                         (##apply gxc#make-::subst-object-refs__%
                                                  #f
                                                  _g351235_
                                                  _g351236_
                                                  _g351237_
                                                  _g351238_
                                                  _g351239_
                                                  _g351243_))
                                       (gxc#make-::subst-object-refs__%
                                        #f
                                        _g351235_
                                        _g351236_
                                        _g351237_
                                        _g351238_
                                        _g351239_)))))
                            ((or (##eq? (##car _g351246_) '#!key)
                                 (##eq? (##car _g351246_) '#!rest))
                             (##apply keyword-dispatch
                                      _g351241_
                                      _g351240_
                                      _g351243_))
                            (else (_g351244_ (##cdr _g351246_) _g351246_))))
                    (##apply gxc#make-::subst-object-refs__%
                             _g351241_
                             (symbolic-table-ref
                              _g351241_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g351241_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g351241_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g351241_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g351241_
                              'classes:
                              absent-value)
                             (if (##eq? _g351243_ '#!missing-argument)
                                 _g351242_
                                 (##cons _g351243_ _g351242_)))))))
      _g351240_))
  (define gxc#make-::subst-object-refs
    (lambda _%$%args349324349390%_
      (gxc#make-::subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args349324349390%_)))
  (define gxc#__::subst-object-refs-methods-set!
    (lambda (_%$obj349293%_ _%methods349294%_)
      (let* ((_%$obj349303%_ _%$obj349293%_)
             (_%methods349308%_ _%methods349294%_))
        (##unchecked-structure-set!
         _%$obj349303%_
         _%methods349308%_
         '3
         '#f
         '#f))))
  (define gxc#::subst-object-refs-methods-set!
    (lambda (_%$obj349264%_ _%methods349265%_)
      (let* ((_%$obj349278%_
              (let ((_%val349275%_ _%$obj349264%_))
                (if (##structure-direct-instance-of?
                     _%val349275%_
                     'gxc#::subst-object-refs::t)
                    _%val349275%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::subst-object-refs? val)
                         'value:
                         _%val349275%_))
                      '#!void))))
             (_%methods349283%_
              (let ((_g351148_ _%methods349265%_))
                (if (##structure-direct-instance-of? _g351148_ 'HashTable::t)
                    _g351148_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351148_))))))
        (gxc#__::subst-object-refs-methods-set!
         _%$obj349278%_
         _%methods349283%_))))
  (define gxc#__::subst-object-refs-slots-set!
    (lambda (_%$obj349239%_ _%slots349240%_)
      (let* ((_%$obj349249%_ _%$obj349239%_) (_%slots349254%_ _%slots349240%_))
        (##unchecked-structure-set!
         _%$obj349249%_
         _%slots349254%_
         '4
         '#f
         '#f))))
  (define gxc#::subst-object-refs-slots-set!
    (lambda (_%$obj349210%_ _%slots349211%_)
      (let* ((_%$obj349224%_
              (let ((_%val349221%_ _%$obj349210%_))
                (if (##structure-direct-instance-of?
                     _%val349221%_
                     'gxc#::subst-object-refs::t)
                    _%val349221%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::subst-object-refs? val)
                         'value:
                         _%val349221%_))
                      '#!void))))
             (_%slots349229%_
              (let ((_g351149_ _%slots349211%_))
                (if (##structure-direct-instance-of? _g351149_ 'HashTable::t)
                    _g351149_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351149_))))))
        (gxc#__::subst-object-refs-slots-set!
         _%$obj349224%_
         _%slots349229%_))))
  (define gxc#__::subst-object-refs-classes-set!
    (lambda (_%$obj349185%_ _%classes349186%_)
      (let* ((_%$obj349195%_ _%$obj349185%_)
             (_%classes349200%_ _%classes349186%_))
        (##unchecked-structure-set!
         _%$obj349195%_
         _%classes349200%_
         '5
         '#f
         '#f))))
  (define gxc#::subst-object-refs-classes-set!
    (lambda (_%$obj349155%_ _%classes349157%_)
      (let* ((_%$obj349170%_
              (let ((_%val349167%_ _%$obj349155%_))
                (if (##structure-direct-instance-of?
                     _%val349167%_
                     'gxc#::subst-object-refs::t)
                    _%val349167%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-spec
                         'contract:
                         '(::subst-object-refs? val)
                         'value:
                         _%val349167%_))
                      '#!void))))
             (_%classes349175%_
              (let ((_g351150_ _%classes349157%_))
                (if (##structure-direct-instance-of? _g351150_ 'HashTable::t)
                    _g351150_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351150_))))))
        (gxc#__::subst-object-refs-classes-set!
         _%$obj349170%_
         _%classes349175%_))))
  (define gxc#::subst-object-refs-bind-methods!
    (let ((__tmp351250
           (lambda ()
             (force gxc#::basic-xform-expression-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::subst-object-refs::t
                '%#begin
                gxc#xform-begin%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::subst-object-refs::t
                '%#begin-annotation
                gxc#subst-object-refs-begin-annotation%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::subst-object-refs::t
                '%#call
                gxc#subst-object-refs-call%))
             (let () (##fast-call __seal-class! gxc#::subst-object-refs::t)))))
      (##fast-call make-atomic-promise __tmp351250)))
  (define gxc#__apply-subst-object-refs__%
    (lambda (_%@@keywords349055%_
             _%$%receiver349048349056%_
             _%$%klass349049349057%_
             _%$%methods349050349058%_
             _%$%slots349051349059%_
             _%$%classes349052349060%_
             _%stx349061%_)
      (let* ((_%receiver349063%_
              (if (eq? _%$%receiver349048349056%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver349048349056%_))
             (_%klass349065%_
              (if (eq? _%$%klass349049349057%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass349049349057%_))
             (_%methods349067%_
              (if (eq? _%$%methods349050349058%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods349050349058%_))
             (_%slots349069%_
              (if (eq? _%$%slots349051349059%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots349051349059%_))
             (_%classes349071%_
              (if (eq? _%$%classes349052349060%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes349052349060%_))
             (_%methods349085%_ _%methods349067%_)
             (_%slots349090%_ _%slots349069%_)
             (_%classes349093%_ _%classes349071%_))
        (force gxc#::subst-object-refs-bind-methods!)
        (let* ((_%self349136%_
                (let* ((_%receiver349103%_ _%receiver349063%_)
                       (_%klass349106%_ _%klass349065%_)
                       (_%methods349109%_ _%methods349085%_)
                       (_%slots349112%_ _%slots349090%_)
                       (_%classes349115%_ _%classes349093%_)
                       (_%methods349119%_ _%methods349109%_)
                       (_%slots349129%_ _%slots349112%_)
                       (_%classes349132%_ _%classes349115%_))
                  (gxc#__make-::subst-object-refs__%
                   '#f
                   _%receiver349103%_
                   _%klass349106%_
                   _%methods349119%_
                   _%slots349129%_
                   _%classes349132%_)))
               (__tmp351251
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self349136%_
                     _%stx349061%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp351251
           gxc#current-compile-method
           _%self349136%_)))))
  (define gxc#__apply-subst-object-refs__@
    (letrec ((_g351257_
              (lambda (_g351258_
                       #!optional
                       (_g351260_ '#!missing-argument)
                       #!rest
                       _g351259_)
                (if (##vector? _g351258_)
                    (let _g351261_ ((_g351263_ _g351260_) (_g351264_ #f))
                      (cond ((##not (##pair? _g351263_))
                             (##apply gxc#__apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g351260_))
                            ((##keyword? (##car _g351263_))
                             (let _g351262_ ((_g351263_ _g351263_)
                                             (_g351252_ absent-value)
                                             (_g351253_ absent-value)
                                             (_g351254_ absent-value)
                                             (_g351255_ absent-value)
                                             (_g351256_ absent-value))
                               (if (##pair? _g351263_)
                                   (let ((_g351265_ (##car _g351263_))
                                         (_g351266_ (##cdr _g351263_)))
                                     (cond ((##not (##pair? _g351266_))
                                            (##apply keyword-dispatch
                                                     _g351258_
                                                     _g351257_
                                                     _g351260_))
                                           ((and (##eq? _g351265_ 'receiver:)
                                                 (##eq? _g351252_
                                                        absent-value))
                                            (_g351262_
                                             (##cdr _g351266_)
                                             (##car _g351266_)
                                             _g351253_
                                             _g351254_
                                             _g351255_
                                             _g351256_))
                                           ((and (##eq? _g351265_ 'klass:)
                                                 (##eq? _g351253_
                                                        absent-value))
                                            (_g351262_
                                             (##cdr _g351266_)
                                             _g351252_
                                             (##car _g351266_)
                                             _g351254_
                                             _g351255_
                                             _g351256_))
                                           ((and (##eq? _g351265_ 'methods:)
                                                 (##eq? _g351254_
                                                        absent-value))
                                            (_g351262_
                                             (##cdr _g351266_)
                                             _g351252_
                                             _g351253_
                                             (##car _g351266_)
                                             _g351255_
                                             _g351256_))
                                           ((and (##eq? _g351265_ 'slots:)
                                                 (##eq? _g351255_
                                                        absent-value))
                                            (_g351262_
                                             (##cdr _g351266_)
                                             _g351252_
                                             _g351253_
                                             _g351254_
                                             (##car _g351266_)
                                             _g351256_))
                                           ((and (##eq? _g351265_ 'classes:)
                                                 (##eq? _g351256_
                                                        absent-value))
                                            (_g351262_
                                             (##cdr _g351266_)
                                             _g351252_
                                             _g351253_
                                             _g351254_
                                             _g351255_
                                             (##car _g351266_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g351258_
                                                     _g351257_
                                                     _g351260_))))
                                   (if _g351264_
                                       (begin
                                         (##set-cdr! _g351264_ '())
                                         (##apply gxc#__apply-subst-object-refs__%
                                                  #f
                                                  _g351252_
                                                  _g351253_
                                                  _g351254_
                                                  _g351255_
                                                  _g351256_
                                                  _g351260_))
                                       (gxc#__apply-subst-object-refs__%
                                        #f
                                        _g351252_
                                        _g351253_
                                        _g351254_
                                        _g351255_
                                        _g351256_)))))
                            ((or (##eq? (##car _g351263_) '#!key)
                                 (##eq? (##car _g351263_) '#!rest))
                             (##apply keyword-dispatch
                                      _g351258_
                                      _g351257_
                                      _g351260_))
                            (else (_g351261_ (##cdr _g351263_) _g351263_))))
                    (##apply gxc#__apply-subst-object-refs__%
                             _g351258_
                             (symbolic-table-ref
                              _g351258_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g351258_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g351258_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g351258_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g351258_
                              'classes:
                              absent-value)
                             (if (##eq? _g351260_ '#!missing-argument)
                                 _g351259_
                                 (##cons _g351260_ _g351259_)))))))
      _g351257_))
  (define gxc#__apply-subst-object-refs
    (lambda _%$%args349053349151%_
      (gxc#__apply-subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args349053349151%_)))
  (define gxc#apply-subst-object-refs__%
    (lambda (_%@@keywords348985%_
             _%$%receiver348978348986%_
             _%$%klass348979348987%_
             _%$%methods348980348988%_
             _%$%slots348981348989%_
             _%$%classes348982348990%_
             _%stx348991%_)
      (let* ((_%receiver348994%_
              (if (eq? _%$%receiver348978348986%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'receiver:))
                  _%$%receiver348978348986%_))
             (_%klass348996%_
              (if (eq? _%$%klass348979348987%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'klass:))
                  _%$%klass348979348987%_))
             (_%methods348998%_
              (if (eq? _%$%methods348980348988%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'methods:))
                  _%$%methods348980348988%_))
             (_%slots349000%_
              (if (eq? _%$%slots348981348989%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'slots:))
                  _%$%slots348981348989%_))
             (_%classes349002%_
              (if (eq? _%$%classes348982348990%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'classes:))
                  _%$%classes348982348990%_))
             (_%methods349016%_
              (let ((_g351151_ _%methods348998%_))
                (if (##structure-direct-instance-of? _g351151_ 'HashTable::t)
                    _g351151_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351151_)))))
             (_%slots349021%_
              (let ((_g351152_ _%slots349000%_))
                (if (##structure-direct-instance-of? _g351152_ 'HashTable::t)
                    _g351152_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351152_)))))
             (_%classes349024%_
              (let ((_g351153_ _%classes349002%_))
                (if (##structure-direct-instance-of? _g351153_ 'HashTable::t)
                    _g351153_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g351153_))))))
        (gxc#__apply-subst-object-refs__%
         '#f
         _%receiver348994%_
         _%klass348996%_
         _%methods349016%_
         _%slots349021%_
         _%classes349024%_
         _%stx348991%_))))
  (define gxc#apply-subst-object-refs__@
    (letrec ((_g351272_
              (lambda (_g351273_
                       #!optional
                       (_g351275_ '#!missing-argument)
                       #!rest
                       _g351274_)
                (if (##vector? _g351273_)
                    (let _g351276_ ((_g351278_ _g351275_) (_g351279_ #f))
                      (cond ((##not (##pair? _g351278_))
                             (##apply gxc#apply-subst-object-refs__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g351275_))
                            ((##keyword? (##car _g351278_))
                             (let _g351277_ ((_g351278_ _g351278_)
                                             (_g351267_ absent-value)
                                             (_g351268_ absent-value)
                                             (_g351269_ absent-value)
                                             (_g351270_ absent-value)
                                             (_g351271_ absent-value))
                               (if (##pair? _g351278_)
                                   (let ((_g351280_ (##car _g351278_))
                                         (_g351281_ (##cdr _g351278_)))
                                     (cond ((##not (##pair? _g351281_))
                                            (##apply keyword-dispatch
                                                     _g351273_
                                                     _g351272_
                                                     _g351275_))
                                           ((and (##eq? _g351280_ 'receiver:)
                                                 (##eq? _g351267_
                                                        absent-value))
                                            (_g351277_
                                             (##cdr _g351281_)
                                             (##car _g351281_)
                                             _g351268_
                                             _g351269_
                                             _g351270_
                                             _g351271_))
                                           ((and (##eq? _g351280_ 'klass:)
                                                 (##eq? _g351268_
                                                        absent-value))
                                            (_g351277_
                                             (##cdr _g351281_)
                                             _g351267_
                                             (##car _g351281_)
                                             _g351269_
                                             _g351270_
                                             _g351271_))
                                           ((and (##eq? _g351280_ 'methods:)
                                                 (##eq? _g351269_
                                                        absent-value))
                                            (_g351277_
                                             (##cdr _g351281_)
                                             _g351267_
                                             _g351268_
                                             (##car _g351281_)
                                             _g351270_
                                             _g351271_))
                                           ((and (##eq? _g351280_ 'slots:)
                                                 (##eq? _g351270_
                                                        absent-value))
                                            (_g351277_
                                             (##cdr _g351281_)
                                             _g351267_
                                             _g351268_
                                             _g351269_
                                             (##car _g351281_)
                                             _g351271_))
                                           ((and (##eq? _g351280_ 'classes:)
                                                 (##eq? _g351271_
                                                        absent-value))
                                            (_g351277_
                                             (##cdr _g351281_)
                                             _g351267_
                                             _g351268_
                                             _g351269_
                                             _g351270_
                                             (##car _g351281_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g351273_
                                                     _g351272_
                                                     _g351275_))))
                                   (if _g351279_
                                       (begin
                                         (##set-cdr! _g351279_ '())
                                         (##apply gxc#apply-subst-object-refs__%
                                                  #f
                                                  _g351267_
                                                  _g351268_
                                                  _g351269_
                                                  _g351270_
                                                  _g351271_
                                                  _g351275_))
                                       (gxc#apply-subst-object-refs__%
                                        #f
                                        _g351267_
                                        _g351268_
                                        _g351269_
                                        _g351270_
                                        _g351271_)))))
                            ((or (##eq? (##car _g351278_) '#!key)
                                 (##eq? (##car _g351278_) '#!rest))
                             (##apply keyword-dispatch
                                      _g351273_
                                      _g351272_
                                      _g351275_))
                            (else (_g351276_ (##cdr _g351278_) _g351278_))))
                    (##apply gxc#apply-subst-object-refs__%
                             _g351273_
                             (symbolic-table-ref
                              _g351273_
                              'receiver:
                              absent-value)
                             (symbolic-table-ref
                              _g351273_
                              'klass:
                              absent-value)
                             (symbolic-table-ref
                              _g351273_
                              'methods:
                              absent-value)
                             (symbolic-table-ref
                              _g351273_
                              'slots:
                              absent-value)
                             (symbolic-table-ref
                              _g351273_
                              'classes:
                              absent-value)
                             (if (##eq? _g351275_ '#!missing-argument)
                                 _g351274_
                                 (##cons _g351275_ _g351274_)))))))
      _g351272_))
  (define gxc#apply-subst-object-refs
    (lambda _%$%args348983349044%_
      (gxc#apply-subst-object-refs__@
       '#(#f
          #f
          #f
          #f
          classes:
          #f
          receiver:
          #f
          #f
          #f
          slots:
          methods:
          #f
          #f
          klass:)
       _%$%args348983349044%_)))
  (define gxc#generate-method-specializers-define-values%
    (lambda (_%self345099%_ _%stx345100%_)
      (letrec ((_%rich-lambda-body345102%_
                (lambda (_%expr348904%_)
                  (let* ((_%__stx349868349869%_ _%expr348904%_)
                         (_%$%g348907348923%_
                          (lambda ()
                            (let ()
                              (declare (not safe))
                              (gx#raise-syntax-error
                               '#f
                               '"Bad syntax; invalid match target"
                               _%__stx349868349869%_)))))
                    (let ((_%__kont349870349871%_
                           (lambda (_%$%g348909348959%_) _%$%g348909348959%_))
                          (_%__kont349872349873%_ (lambda () '#f)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%__stx349868349869%_))
                          (let ((_%$%e348910348935%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%__stx349868349869%_))))
                            (let ((_%$%tl348912348940%_
                                   (##cdr _%$%e348910348935%_))
                                  (_%$%hd348911348938%_
                                   (##car _%$%e348910348935%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#identifier?
                                     _%$%hd348911348938%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-eq?
                                         '%#begin-annotation
                                         _%$%hd348911348938%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl348912348940%_))
                                          (let ((_%$%e348913348943%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl348912348940%_))))
                                            (let ((_%$%tl348915348948%_
                                                   (##cdr _%$%e348913348943%_))
                                                  (_%$%hd348914348946%_
                                                   (##car _%$%e348913348943%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd348914348946%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '@rich-lambda
                                                         _%$%hd348914348946%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl348915348948%_))
                                                          (let ((_%$%e348916348951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl348915348948%_))))
                    (let ((_%$%tl348918348956%_ (##cdr _%$%e348916348951%_))
                          (_%$%hd348917348954%_ (##car _%$%e348916348951%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl348918348956%_))
                          (_%__kont349870349871%_ _%$%hd348917348954%_)
                          (_%__kont349872349873%_))))
                  (_%__kont349872349873%_))
              (_%__kont349872349873%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont349872349873%_))))
                                          (_%__kont349872349873%_))
                                      (_%__kont349872349873%_))
                                  (_%__kont349872349873%_))))
                          (_%__kont349872349873%_))))))
               (_%wrap-rich-lambda345103%_
                (lambda (_%expr348902%_)
                  (let ((__tmp351282
                         (cons '%#begin-annotation
                               (cons '@rich-lambda
                                     (cons _%expr348902%_ '())))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp351282
                     _%stx345100%_))))
               (_%generate-method-bind345104%_
                (lambda (_%$klass348895%_
                         _%$method-table348896%_
                         _%id348897%_
                         _%$id348898%_)
                  (let ((_%$tmp348900%_
                         (let ((__tmp351283 (##gensym '__method)))
                           (##fast-call make-symbol__0 __tmp351283))))
                    (cons (cons _%$id348898%_ '())
                          (cons (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons 'make-promise '()))
                                            (cons (cons '%#lambda
                                                        (cons '()
                                                              (cons (cons '%#let-values
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons (cons (cons (cons _%$tmp348900%_ '())
                                                    (cons (cons '%#call
                                                                (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    (cons 'symbolic-table-ref '()))
                              (cons (cons '%#ref
                                          (cons _%$method-table348896%_ '()))
                                    (cons (cons '%#quote
                                                (cons _%id348897%_ '()))
                                          (cons (cons '%#quote (cons '#f '()))
                                                '())))))
                  '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())
                                        (cons (cons '%#if
                                                    (cons (cons '%#ref
                                                                (cons _%$tmp348900%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  (cons (cons '%#ref (cons _%$tmp348900%_ '()))
                        (cons (cons '%#call
                                    (cons (cons '%#ref (cons 'error '()))
                                          (cons (cons '%#quote
                                                      (cons '"Missing method"
                                                            '()))
                                                (cons (cons '%#quote
                                                            (cons _%id348897%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                              '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '())))
                            '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))
               (_%generate-slot-bind345105%_
                (lambda (_%$klass348889%_ _%id348890%_ _%$id348891%_)
                  (let ((_%$tmp348893%_
                         (let ((__tmp351284 (##gensym '__slot)))
                           (##fast-call make-symbol__0 __tmp351284))))
                    (cons (cons _%$id348891%_ '())
                          (cons (cons '%#let-values
                                      (cons (cons (cons (cons _%$tmp348893%_
                                                              '())
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'class-slot-offset '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass348889%_ '()))
                                        (cons (cons '%#quote
                                                    (cons _%id348890%_ '()))
                                              '()))))
                      '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())
                                            (cons (cons '%#if
                                                        (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons _%$tmp348893%_ '()))
                      (cons (cons '%#ref (cons _%$tmp348893%_ '()))
                            (cons (cons '%#call
                                        (cons (cons '%#ref (cons 'error '()))
                                              (cons (cons '%#quote
                                                          (cons '"Unknown slot"
                                                                '()))
                                                    (cons (cons '%#quote
                                                                (cons _%id348890%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '()))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '())))
                                '())))))
               (_%generate-specializer-def345106%_
                (lambda (_%id348885%_
                         _%specializer-id348886%_
                         _%specializer-impl348887%_)
                  (let ((__tmp351285
                         (cons '%#begin
                               (cons _%stx345100%_
                                     (cons (let ((__tmp351286
                                                  (cons '%#define-values
                                                        (cons (cons _%specializer-id348886%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())
                      (cons _%specializer-impl348887%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (##fast-call
                                              gxc#xform-wrap-source
                                              __tmp351286
                                              _%stx345100%_))
                                           (cons (let ((__tmp351287
                                                        (cons '%#call
                                                              (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                  (cons 'bind-specializer! '()))
                            (cons (cons '%#ref (cons _%id348885%_ '()))
                                  (cons (cons '%#ref
                                              (cons _%specializer-id348886%_
                                                    '()))
                                        '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp351287
                                                    _%stx345100%_))
                                                 '()))))))
                    (##fast-call
                     gxc#xform-wrap-source
                     __tmp351285
                     _%stx345100%_)))))
        (let* ((_%__stx349990349991%_ _%stx345100%_)
               (_%$%g345109345129%_
                (lambda ()
                  (let ()
                    (declare (not safe))
                    (gx#raise-syntax-error
                     '#f
                     '"Bad syntax; invalid match target"
                     _%__stx349990349991%_)))))
          (let ((_%__kont349992349993%_
                 (lambda (_%$%g345111345173%_ _%$%g345112345174%_)
                   (let ((_%rich-body345193%_
                          (let ()
                            (declare (not safe))
                            (_%rich-lambda-body345102%_ _%$%g345111345173%_)))
                         (_%method-calls345194%_
                          (let ()
                            (declare (not safe))
                            (make-hash-table-eq 'seed: '0)))
                         (_%slot-refs345195%_
                          (let ()
                            (declare (not safe))
                            (make-hash-table-eq 'seed: '0)))
                         (_%required-classes345196%_
                          (let ()
                            (declare (not safe))
                            (make-hash-table-eq 'seed: '0))))
                     (letrec ((_%specialize-body345198%_
                               (lambda (_%body348836%_
                                        _%receiver348837%_
                                        _%klass348838%_)
                                 (map (lambda (_%$%g348839348841%_)
                                        (let* ((_%stx348844%_
                                                _%$%g348839348841%_)
                                               (_%receiver348847%_
                                                _%receiver348837%_)
                                               (_%klass348850%_
                                                _%klass348838%_)
                                               (_%methods348853%_
                                                _%method-calls345194%_)
                                               (_%slots348856%_
                                                _%slot-refs345195%_)
                                               (_%classes348859%_
                                                _%required-classes345196%_)
                                               (_%methods348863%_
                                                _%methods348853%_)
                                               (_%slots348875%_
                                                _%slots348856%_)
                                               (_%classes348878%_
                                                _%classes348859%_))
                                          (gxc#__apply-subst-object-refs__%
                                           '#f
                                           _%receiver348847%_
                                           _%klass348850%_
                                           _%methods348863%_
                                           _%slots348875%_
                                           _%classes348878%_
                                           _%stx348844%_)))
                                      _%body348836%_)))
                              (_%generate-specializer-impl345199%_
                               (lambda (_%$klass348807%_
                                        _%$method-table348808%_
                                        _%methods-bind348809%_
                                        _%slots-bind348810%_
                                        _%impl348811%_)
                                 (let* ((_%body348834%_
                                         (let ((__tmp351290
                                                (lambda (_%owner348813%_
                                                         _%next348814%_)
                                                  (cons '%#if
                                                        (cons (cons '%#call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (cons (cons '%#ref (cons 'subclass? '()))
                                  (cons (cons '%#ref
                                              (cons _%$klass348807%_ '()))
                                        (cons (cons '%#ref
                                                    (cons _%owner348813%_ '()))
                                              '()))))
                      (cons _%next348814%_
                            (cons (cons '%#ref (cons _%$%g345112345174%_ '()))
                                  '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp351289
                                                (cons '%#let-values
                                                      (cons (append _%methods-bind348809%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%slots-bind348810%_)
                    (cons _%impl348811%_ '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (__tmp351288
                                                (let ((_%h348822%_
                                                       _%required-classes345196%_))
                                                  (##fast-call
                                                   __hash-keys
                                                   _%h348822%_))))
                                           (##fast-call
                                            foldr__0
                                            __tmp351290
                                            __tmp351289
                                            __tmp351288)))
                                        (__tmp351291
                                         (cons '%#lambda
                                               (cons (cons _%$klass348807%_
                                                           (cons _%$method-table348808%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons _%body348834%_
                                                           '())))))
                                   (##fast-call
                                    gxc#xform-wrap-source
                                    __tmp351291
                                    _%stx345100%_))))
                              (_%no-specializer?345200%_
                               (lambda ()
                                 (if (##fxzero?
                                      (let ((_%h348778%_
                                             _%method-calls345194%_))
                                        (##fast-call
                                         __hash-length
                                         _%h348778%_)))
                                     (##fxzero?
                                      (let ((_%h348795%_ _%slot-refs345195%_))
                                        (##fast-call
                                         __hash-length
                                         _%h348795%_)))
                                     '#f))))
                       (if (let ()
                             (##fast-call
                              gxc#lambda-expr?
                              _%$%g345111345173%_))
                           (let* ((_%__stx349904349905%_ _%$%g345111345173%_)
                                  (_%$%g345584345602%_
                                   (lambda ()
                                     (let ()
                                       (declare (not safe))
                                       (gx#raise-syntax-error
                                        '#f
                                        '"Bad syntax; invalid match target"
                                        _%__stx349904349905%_)))))
                             (let ((_%__kont349906349907%_
                                    (lambda (_%$%g345586345638%_
                                             _%$%g345587345639%_
                                             _%$%g345588345640%_)
                                      (let ((_%receiver345660%_
                                             (let ((_%$e345657%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%g345586345638%_))))
                                               (if _%$e345657%_
                                                   _%$e345657%_
                                                   _%$%g345588345640%_))))
                                        (for-each
                                         (lambda (_%$%g345661345663%_)
                                           (let* ((_%stx345666%_
                                                   _%$%g345661345663%_)
                                                  (_%receiver345669%_
                                                   _%receiver345660%_)
                                                  (_%methods345672%_
                                                   _%method-calls345194%_)
                                                  (_%slots345675%_
                                                   _%slot-refs345195%_)
                                                  (_%methods345679%_
                                                   _%methods345672%_)
                                                  (_%slots345690%_
                                                   _%slots345675%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver345669%_
                                              _%methods345679%_
                                              _%slots345690%_
                                              _%stx345666%_)))
                                         _%$%g345586345638%_)
                                        (if (let ()
                                              (declare (not safe))
                                              (_%no-specializer?345200%_))
                                            _%stx345100%_
                                            (let* ((_%specializer-id345700%_
                                                    (let* ((_%id345694%_
                                                            (let ((__tmp351292
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%g345112345174%_))))
                      (declare (not safe))
                      (make-symbol__1 __tmp351292 '"::specialize")))
                   (_%specializer-id345697%_
                    (let ((__tmp351293
                           (let () (##fast-call gx#stx-source _%stx345100%_))))
                      (##fast-call
                       gx#core-quote-syntax__1
                       _%id345694%_
                       __tmp351293))))
              (let ()
                (##fast-call
                 gxc#compile-bind-runtime!
                 _%specializer-id345697%_))
              _%specializer-id345697%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%$klass345702%_
                                                    (let ((__tmp351294
                                                           (##gensym
                                                            '__klass)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp351294)))
                                                   (_%$method-table345704%_
                                                    (let ((__tmp351295
                                                           (##gensym
                                                            '__method-table)))
                                                      (##fast-call
                                                       make-symbol__0
                                                       __tmp351295)))
                                                   (_%methods345726%_
                                                    (let ((_%h345714%_
                                                           _%method-calls345194%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h345714%_)))
                                                   (_%$methods345730%_
                                                    (map (lambda (_%id345728%_)
                                                           (let ((__tmp351296
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id345728%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp351296)))
                 _%methods345726%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_345787%_
                                                    (for-each
                                                     (lambda (_%$%g345731345734%_
                                                              _%$%g345732345736%_)
                                                       (let* ((_%h345747%_
                                                               _%method-calls345194%_)
                                                              (_%key345750%_
                                                               _%$%g345731345734%_)
                                                              (_%value345753%_
                                                               _%$%g345732345736%_)
                                                              (_%key345775%_
                                                               (let ((_%owner345767%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h345747%_)
                             (_%candidate345769%_ _%key345750%_))
                         _%candidate345769%_))
                      (_%value345785%_
                       (let ((_%owner345777%_ _%h345747%_)
                             (_%candidate345779%_ _%value345753%_))
                         _%candidate345779%_)))
                 (##fast-call
                  __hash-put!
                  _%h345747%_
                  _%key345775%_
                  _%value345785%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%methods345726%_
                                                     _%$methods345730%_))
                                                   (_%methods-bind345798%_
                                                    (map (lambda (_%$%g345790345793%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g345791345795%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-method-bind345104%_
                      _%$klass345702%_
                      _%$method-table345704%_
                      _%$%g345790345793%_
                      _%$%g345791345795%_)))
                 _%methods345726%_
                 _%$methods345730%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%slots345818%_
                                                    (let ((_%h345806%_
                                                           _%slot-refs345195%_))
                                                      (##fast-call
                                                       __hash-keys
                                                       _%h345806%_)))
                                                   (_%$slots345822%_
                                                    (map (lambda (_%id345820%_)
                                                           (let ((__tmp351297
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (gensym _%id345820%_)))
                     (declare (not safe))
                     (make-symbol__1 '"__" __tmp351297)))
                 _%slots345818%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%_345879%_
                                                    (for-each
                                                     (lambda (_%$%g345823345826%_
                                                              _%$%g345824345828%_)
                                                       (let* ((_%h345839%_
                                                               _%slot-refs345195%_)
                                                              (_%key345842%_
                                                               _%$%g345823345826%_)
                                                              (_%value345845%_
                                                               _%$%g345824345828%_)
                                                              (_%key345867%_
                                                               (let ((_%owner345859%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%h345839%_)
                             (_%candidate345861%_ _%key345842%_))
                         _%candidate345861%_))
                      (_%value345877%_
                       (let ((_%owner345869%_ _%h345839%_)
                             (_%candidate345871%_ _%value345845%_))
                         _%candidate345871%_)))
                 (##fast-call
                  __hash-put!
                  _%h345839%_
                  _%key345867%_
                  _%value345877%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     _%slots345818%_
                                                     _%$slots345822%_))
                                                   (_%slots-bind345889%_
                                                    (map (lambda (_%$%g345881345884%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g345882345886%_)
                   (let ()
                     (declare (not safe))
                     (_%generate-slot-bind345105%_
                      _%$klass345702%_
                      _%$%g345881345884%_
                      _%$%g345882345886%_)))
                 _%slots345818%_
                 _%$slots345822%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-body345891%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%specialize-body345198%_
                                                       _%$%g345586345638%_
                                                       _%receiver345660%_
                                                       _%$klass345702%_)))
                                                   (_%specializer-impl345893%_
                                                    (let ((__tmp351298
                                                           (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (cons _%$%g345588345640%_ _%$%g345587345639%_)
                               _%specializer-body345891%_))))
              (##fast-call gxc#xform-wrap-source __tmp351298 _%stx345100%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%specializer-impl345895%_
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%generate-specializer-impl345199%_
                                                       _%$klass345702%_
                                                       _%$method-table345704%_
                                                       _%methods-bind345798%_
                                                       _%slots-bind345889%_
                                                       _%specializer-impl345893%_))))
                                              (let ((__tmp351300
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g345112345174%_)))
                                                    (__tmp351299
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%specializer-id345700%_))))
                                                (declare (not safe))
                                                (gxc#verbose
                                                 '"generate method specializer "
                                                 __tmp351300
                                                 '" => "
                                                 __tmp351299))
                                              (let ()
                                                (declare (not safe))
                                                (_%generate-specializer-def345106%_
                                                 _%$%g345112345174%_
                                                 _%specializer-id345700%_
                                                 _%specializer-impl345895%_)))))))
                                   (_%__kont349908349909%_
                                    (lambda () _%stx345100%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%__stx349904349905%_))
                                   (let ((_%$%e345589345614%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%__stx349904349905%_))))
                                     (let ((_%$%tl345591345619%_
                                            (##cdr _%$%e345589345614%_))
                                           (_%$%hd345590345617%_
                                            (##car _%$%e345589345614%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%tl345591345619%_))
                                           (let ((_%$%e345592345622%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%tl345591345619%_))))
                                             (let ((_%$%tl345594345627%_
                                                    (##cdr _%$%e345592345622%_))
                                                   (_%$%hd345593345625%_
                                                    (##car _%$%e345592345622%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd345593345625%_))
                                                   (let ((_%$%e345595345630%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd345593345625%_))))
                                                     (let ((_%$%tl345597345635%_
                                                            (##cdr _%$%e345595345630%_))
                                                           (_%$%hd345596345633%_
                                                            (##car _%$%e345595345630%_)))
                                                       (_%__kont349906349907%_
                                                        _%$%tl345594345627%_
                                                        _%$%tl345597345635%_
                                                        _%$%hd345596345633%_)))
                                                   (_%__kont349908349909%_))))
                                           (_%__kont349908349909%_))))
                                   (_%__kont349908349909%_))))
                           (if (let ()
                                 (##fast-call
                                  gxc#case-lambda-expr?
                                  _%$%g345111345173%_))
                               (let* ((_%$%g345902345921%_
                                       (lambda (_%$%g345903345918%_)
                                         (let ()
                                           (declare (not safe))
                                           (gx#raise-syntax-error
                                            '#f
                                            '"Bad syntax; invalid match target"
                                            _%$%g345903345918%_))))
                                      (_%$%g345901346367%_
                                       (lambda (_%$%g345903345924%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%g345903345924%_))
                                             (let ((_%$%e345905345926%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g345903345924%_))))
                                               (let ((_%$%hd345906345929%_
                                                      (##car _%$%e345905345926%_))
                                                     (_%$%tl345907345931%_
                                                      (##cdr _%$%e345905345926%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair/null?
                                                        _%$%tl345907345931%_))
                                                     (let ((_g351301_
                                                            (let ()
                                                              (##fast-call
                                                               gx#syntax-split-splice
                                                               _%$%tl345907345931%_
                                                               '0))))
                                                       (begin
                                                         #!void
                                                         (let ((_%$%target345908345934%_
                                                                (##values-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _g351301_
                         0))
                       (_%$%tl345910345936%_ (##values-ref _g351301_ 1)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl345910345936%_))
                       (letrec ((_%$%loop345911345939%_
                                 (lambda (_%$%hd345909345942%_
                                          _%$%clause345915345944%_)
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd345909345942%_))
                                       (let ((_%$%e345912345946%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd345909345942%_))))
                                         (let ((_%$%lp-hd345913345949%_
                                                (##car _%$%e345912345946%_))
                                               (_%$%lp-tl345914345951%_
                                                (##cdr _%$%e345912345946%_)))
                                           (let ((__tmp351302
                                                  (cons _%$%lp-hd345913345949%_
                                                        _%$%clause345915345944%_)))
                                             (declare (not safe))
                                             (_%$%loop345911345939%_
                                              _%$%lp-tl345914345951%_
                                              __tmp351302))))
                                       (let ((_%$%clause345916345954%_
                                              (reverse _%$%clause345915345944%_)))
                                         (for-each
                                          (lambda (_%clause345970%_)
                                            (let* ((_%__stx349930349931%_
                                                    _%clause345970%_)
                                                   (_%$%g345973345988%_
                                                    (lambda ()
                                                      (let ()
                                                        (declare (not safe))
                                                        (gx#raise-syntax-error
                                                         '#f
                                                         '"Bad syntax; invalid match target"
                                                         _%__stx349930349931%_)))))
                                              (let ((_%__kont349932349933%_
                                                     (lambda (_%$%g345975346016%_
                                                              _%$%g345976346017%_
                                                              _%$%g345977346018%_)
                                                       (let ((_%receiver346037%_
                                                              (let ((_%$e346034%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (gxc#apply-extract-receiver
                              (cons (let ()
                                      (##fast-call
                                       gx#datum->syntax__0
                                       '#f
                                       '%#begin))
                                    _%$%g345975346016%_))))
                        (if _%$e346034%_ _%$e346034%_ _%$%g345977346018%_))))
                 (for-each
                  (lambda (_%$%g346038346040%_)
                    (let* ((_%stx346043%_ _%$%g346038346040%_)
                           (_%receiver346046%_ _%receiver346037%_)
                           (_%methods346049%_ _%method-calls345194%_)
                           (_%slots346052%_ _%slot-refs345195%_)
                           (_%methods346056%_ _%methods346049%_)
                           (_%slots346067%_ _%slots346052%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver346046%_
                       _%methods346056%_
                       _%slots346067%_
                       _%stx346043%_)))
                  _%$%g345975346016%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont349934349935%_
                                                     (lambda () '#!void)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%__stx349930349931%_))
                                                    (let ((_%$%e345978346000%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%__stx349930349931%_))))
                                                      (let ((_%$%tl345980346005%_
                                                             (##cdr _%$%e345978346000%_))
                                                            (_%$%hd345979346003%_
                                                             (##car _%$%e345978346000%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%hd345979346003%_))
                                                            (let ((_%$%e345981346008%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%hd345979346003%_))))
                      (let ((_%$%tl345983346013%_ (##cdr _%$%e345981346008%_))
                            (_%$%hd345982346011%_ (##car _%$%e345981346008%_)))
                        (let ()
                          (declare (not safe))
                          (_%__kont349932349933%_
                           _%$%tl345980346005%_
                           _%$%tl345983346013%_
                           _%$%hd345982346011%_))))
                    '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    '#!void))))
                                          (let ((__tmp351303
                                                 (lambda (_%$%g346073346076%_
                                                          _%$%g346074346078%_)
                                                   (cons _%$%g346073346076%_
                                                         _%$%g346074346078%_))))
                                            (##fast-call
                                             foldr__0
                                             __tmp351303
                                             '()
                                             _%$%clause345916345954%_)))
                                         (if (let ()
                                               (declare (not safe))
                                               (_%no-specializer?345200%_))
                                             _%stx345100%_
                                             (let* ((_%specializer-id346087%_
                                                     (let* ((_%id346081%_
                                                             (let ((__tmp351304
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%g345112345174%_))))
                       (declare (not safe))
                       (make-symbol__1 __tmp351304 '"::specialize")))
                    (_%specializer-id346084%_
                     (let ((__tmp351305
                            (let ()
                              (##fast-call gx#stx-source _%stx345100%_))))
                       (##fast-call
                        gx#core-quote-syntax__1
                        _%id346081%_
                        __tmp351305))))
               (let ()
                 (##fast-call
                  gxc#compile-bind-runtime!
                  _%specializer-id346084%_))
               _%specializer-id346084%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%$klass346089%_
                                                     (let ((__tmp351306
                                                            (##gensym
                                                             '__klass)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp351306)))
                                                    (_%$method-table346091%_
                                                     (let ((__tmp351307
                                                            (##gensym
                                                             '__method-table)))
                                                       (##fast-call
                                                        make-symbol__0
                                                        __tmp351307)))
                                                    (_%methods346113%_
                                                     (let ((_%h346101%_
                                                            _%method-calls345194%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h346101%_)))
                                                    (_%$methods346117%_
                                                     (map (lambda (_%id346115%_)
                                                            (let ((__tmp351308
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id346115%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp351308)))
                  _%methods346113%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_346174%_
                                                     (for-each
                                                      (lambda (_%$%g346118346121%_
                                                               _%$%g346119346123%_)
                                                        (let* ((_%h346134%_
                                                                _%method-calls345194%_)
                                                               (_%key346137%_
                                                                _%$%g346118346121%_)
                                                               (_%value346140%_
                                                                _%$%g346119346123%_)
                                                               (_%key346162%_
                                                                (let ((_%owner346154%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h346134%_)
                              (_%candidate346156%_ _%key346137%_))
                          _%candidate346156%_))
                       (_%value346172%_
                        (let ((_%owner346164%_ _%h346134%_)
                              (_%candidate346166%_ _%value346140%_))
                          _%candidate346166%_)))
                  (##fast-call
                   __hash-put!
                   _%h346134%_
                   _%key346162%_
                   _%value346172%_)))
              _%methods346113%_
              _%$methods346117%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%methods-bind346185%_
                                                     (map (lambda (_%$%g346177346180%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g346178346182%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-method-bind345104%_
                       _%$klass346089%_
                       _%$method-table346091%_
                       _%$%g346177346180%_
                       _%$%g346178346182%_)))
                  _%methods346113%_
                  _%$methods346117%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots346205%_
                                                     (let ((_%h346193%_
                                                            _%slot-refs345195%_))
                                                       (##fast-call
                                                        __hash-keys
                                                        _%h346193%_)))
                                                    (_%$slots346209%_
                                                     (map (lambda (_%id346207%_)
                                                            (let ((__tmp351309
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (gensym _%id346207%_)))
                      (declare (not safe))
                      (make-symbol__1 '"__" __tmp351309)))
                  _%slots346205%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%_346266%_
                                                     (for-each
                                                      (lambda (_%$%g346210346213%_
                                                               _%$%g346211346215%_)
                                                        (let* ((_%h346226%_
                                                                _%slot-refs345195%_)
                                                               (_%key346229%_
                                                                _%$%g346210346213%_)
                                                               (_%value346232%_
                                                                _%$%g346211346215%_)
                                                               (_%key346254%_
                                                                (let ((_%owner346246%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%h346226%_)
                              (_%candidate346248%_ _%key346229%_))
                          _%candidate346248%_))
                       (_%value346264%_
                        (let ((_%owner346256%_ _%h346226%_)
                              (_%candidate346258%_ _%value346232%_))
                          _%candidate346258%_)))
                  (##fast-call
                   __hash-put!
                   _%h346226%_
                   _%key346254%_
                   _%value346264%_)))
              _%slots346205%_
              _%$slots346209%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%slots-bind346276%_
                                                     (map (lambda (_%$%g346268346271%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%$%g346269346273%_)
                    (let ()
                      (declare (not safe))
                      (_%generate-slot-bind345105%_
                       _%$klass346089%_
                       _%$%g346268346271%_
                       _%$%g346269346273%_)))
                  _%slots346205%_
                  _%$slots346209%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-clauses346360%_
                                                     (map (lambda (_%clause346278%_)
                                                            (let* ((_%__stx349950349951%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%clause346278%_)
                           (_%$%g346281346296%_
                            (lambda ()
                              (let ()
                                (declare (not safe))
                                (gx#raise-syntax-error
                                 '#f
                                 '"Bad syntax; invalid match target"
                                 _%__stx349950349951%_)))))
                      (let ((_%__kont349952349953%_
                             (lambda (_%$%g346283346324%_
                                      _%$%g346284346325%_
                                      _%$%g346285346326%_)
                               (let* ((_%receiver346345%_
                                       (let ((_%$e346342%_
                                              (gxc#apply-extract-receiver
                                               (cons (let ()
                                                       (##fast-call
                                                        gx#datum->syntax__0
                                                        '#f
                                                        '%#begin))
                                                     _%$%g346283346324%_))))
                                         (if _%$e346342%_
                                             _%$e346342%_
                                             _%$%g346285346326%_)))
                                      (_%body346347%_
                                       (let ()
                                         (declare (not safe))
                                         (_%specialize-body345198%_
                                          _%$%g346283346324%_
                                          _%receiver346345%_
                                          _%$klass346089%_))))
                                 (cons (cons _%$%g346285346326%_
                                             _%$%g346284346325%_)
                                       _%body346347%_))))
                            (_%__kont349954349955%_
                             (lambda () _%clause346278%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%__stx349950349951%_))
                            (let ((_%$%e346286346308%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%__stx349950349951%_))))
                              (let ((_%$%tl346288346313%_
                                     (##cdr _%$%e346286346308%_))
                                    (_%$%hd346287346311%_
                                     (##car _%$%e346286346308%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd346287346311%_))
                                    (let ((_%$%e346289346316%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd346287346311%_))))
                                      (let ((_%$%tl346291346321%_
                                             (##cdr _%$%e346289346316%_))
                                            (_%$%hd346290346319%_
                                             (##car _%$%e346289346316%_)))
                                        (let ()
                                          (declare (not safe))
                                          (_%__kont349952349953%_
                                           _%$%tl346288346313%_
                                           _%$%tl346291346321%_
                                           _%$%hd346290346319%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%__kont349954349955%_)))))
                            (let ()
                              (declare (not safe))
                              (_%__kont349954349955%_))))))
                  (let ((__tmp351310
                         (lambda (_%$%g346352346355%_ _%$%g346353346357%_)
                           (cons _%$%g346352346355%_ _%$%g346353346357%_))))
                    (##fast-call
                     foldr__0
                     __tmp351310
                     '()
                     _%$%clause345916345954%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl346362%_
                                                     (let ((__tmp351311
                                                            (cons '%#case-lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%specializer-clauses346360%_)))
               (##fast-call gxc#xform-wrap-source __tmp351311 _%stx345100%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%specializer-impl346364%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%generate-specializer-impl345199%_
                                                        _%$klass346089%_
                                                        _%$method-table346091%_
                                                        _%methods-bind346185%_
                                                        _%slots-bind346276%_
                                                        _%specializer-impl346362%_))))
                                               (let ((__tmp351313
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g345112345174%_)))
                                                     (__tmp351312
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%specializer-id346087%_))))
                                                 (declare (not safe))
                                                 (gxc#verbose
                                                  '"generate method specializer "
                                                  __tmp351313
                                                  '" => "
                                                  __tmp351312))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%generate-specializer-def345106%_
                                                  _%$%g345112345174%_
                                                  _%specializer-id346087%_
                                                  _%specializer-impl346364%_)))))))))
                         (let ()
                           (declare (not safe))
                           (_%$%loop345911345939%_
                            _%$%target345908345934%_
                            '())))
                       (let ()
                         (declare (not safe))
                         (_%$%g345902345921%_ _%$%g345903345924%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g345902345921%_
                                                        _%$%g345903345924%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g345902345921%_
                                                _%$%g345903345924%_))))))
                                 (declare (not safe))
                                 (_%$%g345901346367%_ _%$%g345111345173%_))
                               (if (and _%rich-body345193%_
                                        (let ()
                                          (##fast-call
                                           gxc#opt-lambda-expr?
                                           _%rich-body345193%_)))
                                   (let* ((_%$%g346371346401%_
                                           (lambda (_%$%g346372346398%_)
                                             (let ()
                                               (declare (not safe))
                                               (gx#raise-syntax-error
                                                '#f
                                                '"Bad syntax; invalid match target"
                                                _%$%g346372346398%_))))
                                          (_%$%g346370347202%_
                                           (lambda (_%$%g346372346404%_)
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%g346372346404%_))
                                                 (let ((_%$%e346376346406%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%g346372346404%_))))
                                                   (let ((_%$%hd346377346409%_
                                                          (##car _%$%e346376346406%_))
                                                         (_%$%tl346378346411%_
                                                          (##cdr _%$%e346376346406%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%tl346378346411%_))
                                                         (let ((_%$%e346379346414%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%tl346378346411%_))))
                   (let ((_%$%hd346380346417%_ (##car _%$%e346379346414%_))
                         (_%$%tl346381346419%_ (##cdr _%$%e346379346414%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd346380346417%_))
                         (let ((_%$%e346382346422%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd346380346417%_))))
                           (let ((_%$%hd346383346425%_
                                  (##car _%$%e346382346422%_))
                                 (_%$%tl346384346427%_
                                  (##cdr _%$%e346382346422%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd346383346425%_))
                                 (let ((_%$%e346385346430%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd346383346425%_))))
                                   (let ((_%$%hd346386346433%_
                                          (##car _%$%e346385346430%_))
                                         (_%$%tl346387346435%_
                                          (##cdr _%$%e346385346430%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd346386346433%_))
                                         (let ((_%$%e346388346438%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd346386346433%_))))
                                           (let ((_%$%hd346389346441%_
                                                  (##car _%$%e346388346438%_))
                                                 (_%$%tl346390346443%_
                                                  (##cdr _%$%e346388346438%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl346390346443%_))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%tl346387346435%_))
                                                     (let ((_%$%e346391346446%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%tl346387346435%_))))
                                                       (let ((_%$%hd346392346449%_
                                                              (##car _%$%e346391346446%_))
                                                             (_%$%tl346393346451%_
                                                              (##cdr _%$%e346391346446%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl346393346451%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-null? _%$%tl346384346427%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl346381346419%_))
                             (let ((_%$%e346394346454%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl346381346419%_))))
                               (let ((_%$%hd346395346457%_
                                      (##car _%$%e346394346454%_))
                                     (_%$%tl346396346459%_
                                      (##cdr _%$%e346394346454%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl346396346459%_))
                                     (let ()
                                       (let* ((_%$%g346488346506%_
                                               (lambda (_%$%g346489346503%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g346489346503%_))))
                                              (_%$%g346487346590%_
                                               (lambda (_%$%g346489346509%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g346489346509%_))
                                                     (let ((_%$%e346493346511%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g346489346509%_))))
                                                       (let ((_%$%hd346494346514%_
                                                              (##car _%$%e346493346511%_))
                                                             (_%$%tl346495346516%_
                                                              (##cdr _%$%e346493346511%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl346495346516%_))
                                                             (let ((_%$%e346496346519%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl346495346516%_))))
                       (let ((_%$%hd346497346522%_ (##car _%$%e346496346519%_))
                             (_%$%tl346498346524%_
                              (##cdr _%$%e346496346519%_)))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%hd346497346522%_))
                             (let ((_%$%e346499346527%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%hd346497346522%_))))
                               (let ((_%$%hd346500346530%_
                                      (##car _%$%e346499346527%_))
                                     (_%$%tl346501346532%_
                                      (##cdr _%$%e346499346527%_)))
                                 (let ((_%receiver346556%_
                                        (let ((_%$e346553%_
                                               (gxc#apply-extract-receiver
                                                (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#begin))
                                                      _%$%tl346498346524%_))))
                                          (if _%$e346553%_
                                              _%$e346553%_
                                              _%$%hd346500346530%_))))
                                   (for-each
                                    (lambda (_%$%g346557346559%_)
                                      (let* ((_%stx346562%_
                                              _%$%g346557346559%_)
                                             (_%receiver346565%_
                                              _%receiver346556%_)
                                             (_%methods346568%_
                                              _%method-calls345194%_)
                                             (_%slots346571%_
                                              _%slot-refs345195%_)
                                             (_%methods346575%_
                                              _%methods346568%_)
                                             (_%slots346586%_ _%slots346571%_))
                                        (gxc#__apply-collect-object-refs__%
                                         '#f
                                         _%receiver346565%_
                                         _%methods346575%_
                                         _%slots346586%_
                                         _%stx346562%_)))
                                    _%$%tl346498346524%_))))
                             (let ()
                               (declare (not safe))
                               (_%$%g346488346506%_ _%$%g346489346509%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g346488346506%_ _%$%g346489346509%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g346488346506%_
                                                        _%$%g346489346509%_))))))
                                         (declare (not safe))
                                         (_%$%g346487346590%_
                                          _%$%hd346392346449%_))
                                       (let* ((_%$%g346593346612%_
                                               (lambda (_%$%g346594346609%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g346594346609%_))))
                                              (_%$%g346592346762%_
                                               (lambda (_%$%g346594346615%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g346594346615%_))
                                                     (let ((_%$%e346596346617%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g346594346615%_))))
                                                       (let ((_%$%hd346597346620%_
                                                              (##car _%$%e346596346617%_))
                                                             (_%$%tl346598346622%_
                                                              (##cdr _%$%e346596346617%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair/null?
                                                                _%$%tl346598346622%_))
                                                             (let ((_g351314_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call
                               gx#syntax-split-splice
                               _%$%tl346598346622%_
                               '0))))
                       (begin
                         #!void
                         (let ((_%$%target346599346625%_
                                (##values-ref _g351314_ 0))
                               (_%$%tl346601346627%_
                                (##values-ref _g351314_ 1)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl346601346627%_))
                               (letrec ((_%$%loop346602346630%_
                                         (lambda (_%$%hd346600346633%_
                                                  _%$%clause346606346635%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd346600346633%_))
                                               (let ((_%$%e346603346637%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd346600346633%_))))
                                                 (let ((_%$%lp-hd346604346640%_
                                                        (##car _%$%e346603346637%_))
                                                       (_%$%lp-tl346605346642%_
                                                        (##cdr _%$%e346603346637%_)))
                                                   (let ((__tmp351315
                                                          (cons _%$%lp-hd346604346640%_
                                                                _%$%clause346606346635%_)))
                                                     (declare (not safe))
                                                     (_%$%loop346602346630%_
                                                      _%$%lp-tl346605346642%_
                                                      __tmp351315))))
                                               (let ((_%$%clause346607346645%_
                                                      (reverse _%$%clause346606346635%_)))
                                                 (for-each
                                                  (lambda (_%clause346660%_)
                                                    (let* ((_%$%g346662346677%_
                                                            (lambda (_%$%g346663346674%_)
                                                              (let ()
                                                                (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (not safe))
                        (gx#raise-syntax-error
                         '#f
                         '"Bad syntax; invalid match target"
                         _%$%g346663346674%_))))
                   (_%$%g346661346752%_
                    (lambda (_%$%g346663346680%_)
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%g346663346680%_))
                          (let ((_%$%e346667346682%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%g346663346680%_))))
                            (let ((_%$%hd346668346685%_
                                   (##car _%$%e346667346682%_))
                                  (_%$%tl346669346687%_
                                   (##cdr _%$%e346667346682%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd346668346685%_))
                                  (let ((_%$%e346670346690%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd346668346685%_))))
                                    (let ((_%$%hd346671346693%_
                                           (##car _%$%e346670346690%_))
                                          (_%$%tl346672346695%_
                                           (##cdr _%$%e346670346690%_)))
                                      (let ((_%receiver346718%_
                                             (let ((_%$e346715%_
                                                    (gxc#apply-extract-receiver
                                                     (cons (let ()
                                                             (##fast-call
                                                              gx#datum->syntax__0
                                                              '#f
                                                              '%#begin))
                                                           _%$%tl346669346687%_))))
                                               (if _%$e346715%_
                                                   _%$e346715%_
                                                   _%$%hd346671346693%_))))
                                        (for-each
                                         (lambda (_%$%g346719346721%_)
                                           (let* ((_%stx346724%_
                                                   _%$%g346719346721%_)
                                                  (_%receiver346727%_
                                                   _%receiver346718%_)
                                                  (_%methods346730%_
                                                   _%method-calls345194%_)
                                                  (_%slots346733%_
                                                   _%slot-refs345195%_)
                                                  (_%methods346737%_
                                                   _%methods346730%_)
                                                  (_%slots346748%_
                                                   _%slots346733%_))
                                             (gxc#__apply-collect-object-refs__%
                                              '#f
                                              _%receiver346727%_
                                              _%methods346737%_
                                              _%slots346748%_
                                              _%stx346724%_)))
                                         _%$%tl346669346687%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%g346662346677%_
                                     _%$%g346663346680%_)))))
                          (let ()
                            (declare (not safe))
                            (_%$%g346662346677%_ _%$%g346663346680%_))))))
              (declare (not safe))
              (_%$%g346661346752%_ _%clause346660%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (let ((__tmp351316
                                                         (lambda (_%$%g346754346757%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%$%g346755346759%_)
                   (cons _%$%g346754346757%_ _%$%g346755346759%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     foldr__0
                                                     __tmp351316
                                                     '()
                                                     _%$%clause346607346645%_))))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%loop346602346630%_
                                    _%$%target346599346625%_
                                    '())))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g346593346612%_ _%$%g346594346615%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%g346593346612%_ _%$%g346594346615%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g346593346612%_
                                                        _%$%g346594346615%_))))))
                                         (declare (not safe))
                                         (_%$%g346592346762%_
                                          _%$%hd346395346457%_))
                                       (if (let ()
                                             (declare (not safe))
                                             (_%no-specializer?345200%_))
                                           _%stx345100%_
                                           (let* ((_%specializer-id346771%_
                                                   (let* ((_%id346765%_
                                                           (let ((__tmp351317
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let () (##fast-call gx#stx-e _%$%g345112345174%_))))
                     (declare (not safe))
                     (make-symbol__1 __tmp351317 '"::specialize")))
                  (_%specializer-id346768%_
                   (let ((__tmp351318
                          (let () (##fast-call gx#stx-source _%stx345100%_))))
                     (##fast-call
                      gx#core-quote-syntax__1
                      _%id346765%_
                      __tmp351318))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (##fast-call
                                                        gxc#compile-bind-runtime!
                                                        _%specializer-id346768%_))
                                                     _%specializer-id346768%_))
                                                  (_%$klass346773%_
                                                   (let ((__tmp351319
                                                          (##gensym '__klass)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp351319)))
                                                  (_%$method-table346775%_
                                                   (let ((__tmp351320
                                                          (##gensym
                                                           '__method-table)))
                                                     (##fast-call
                                                      make-symbol__0
                                                      __tmp351320)))
                                                  (_%methods346797%_
                                                   (let ((_%h346785%_
                                                          _%method-calls345194%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h346785%_)))
                                                  (_%$methods346801%_
                                                   (map (lambda (_%id346799%_)
                                                          (let ((__tmp351321
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id346799%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp351321)))
                _%methods346797%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_346858%_
                                                   (for-each
                                                    (lambda (_%$%g346802346805%_
                                                             _%$%g346803346807%_)
                                                      (let* ((_%h346818%_
                                                              _%method-calls345194%_)
                                                             (_%key346821%_
                                                              _%$%g346802346805%_)
                                                             (_%value346824%_
                                                              _%$%g346803346807%_)
                                                             (_%key346846%_
                                                              (let ((_%owner346838%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h346818%_)
                            (_%candidate346840%_ _%key346821%_))
                        _%candidate346840%_))
                     (_%value346856%_
                      (let ((_%owner346848%_ _%h346818%_)
                            (_%candidate346850%_ _%value346824%_))
                        _%candidate346850%_)))
                (##fast-call
                 __hash-put!
                 _%h346818%_
                 _%key346846%_
                 _%value346856%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%methods346797%_
                                                    _%$methods346801%_))
                                                  (_%methods-bind346869%_
                                                   (map (lambda (_%$%g346861346864%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g346862346866%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-method-bind345104%_
                     _%$klass346773%_
                     _%$method-table346775%_
                     _%$%g346861346864%_
                     _%$%g346862346866%_)))
                _%methods346797%_
                _%$methods346801%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%slots346889%_
                                                   (let ((_%h346877%_
                                                          _%slot-refs345195%_))
                                                     (##fast-call
                                                      __hash-keys
                                                      _%h346877%_)))
                                                  (_%$slots346893%_
                                                   (map (lambda (_%id346891%_)
                                                          (let ((__tmp351322
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gensym _%id346891%_)))
                    (declare (not safe))
                    (make-symbol__1 '"__" __tmp351322)))
                _%slots346889%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%_346950%_
                                                   (for-each
                                                    (lambda (_%$%g346894346897%_
                                                             _%$%g346895346899%_)
                                                      (let* ((_%h346910%_
                                                              _%slot-refs345195%_)
                                                             (_%key346913%_
                                                              _%$%g346894346897%_)
                                                             (_%value346916%_
                                                              _%$%g346895346899%_)
                                                             (_%key346938%_
                                                              (let ((_%owner346930%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%h346910%_)
                            (_%candidate346932%_ _%key346913%_))
                        _%candidate346932%_))
                     (_%value346948%_
                      (let ((_%owner346940%_ _%h346910%_)
                            (_%candidate346942%_ _%value346916%_))
                        _%candidate346942%_)))
                (##fast-call
                 __hash-put!
                 _%h346910%_
                 _%key346938%_
                 _%value346948%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    _%slots346889%_
                                                    _%$slots346893%_))
                                                  (_%slots-bind346960%_
                                                   (map (lambda (_%$%g346952346955%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g346953346957%_)
                  (let ()
                    (declare (not safe))
                    (_%generate-slot-bind345105%_
                     _%$klass346773%_
                     _%$%g346952346955%_
                     _%$%g346953346957%_)))
                _%slots346889%_
                _%$slots346893%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%specializer-lambda-expr347038%_
                                                   (let* ((_%$%g346962346980%_
                                                           (lambda (_%$%g346963346977%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g346963346977%_))))
                  (_%$%g346961347035%_
                   (lambda (_%$%g346963346983%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g346963346983%_))
                         (let ((_%$%e346967346985%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g346963346983%_))))
                           (let ((_%$%hd346968346988%_
                                  (##car _%$%e346967346985%_))
                                 (_%$%tl346969346990%_
                                  (##cdr _%$%e346967346985%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl346969346990%_))
                                 (let ((_%$%e346970346993%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl346969346990%_))))
                                   (let ((_%$%hd346971346996%_
                                          (##car _%$%e346970346993%_))
                                         (_%$%tl346972346998%_
                                          (##cdr _%$%e346970346993%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%hd346971346996%_))
                                         (let ((_%$%e346973347001%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%hd346971346996%_))))
                                           (let ((_%$%hd346974347004%_
                                                  (##car _%$%e346973347001%_))
                                                 (_%$%tl346975347006%_
                                                  (##cdr _%$%e346973347001%_)))
                                             (let* ((_%receiver347030%_
                                                     (let ((_%$e347027%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%tl346972346998%_))))
               (if _%$e347027%_ _%$e347027%_ _%$%hd346974347004%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body347032%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body345198%_
                                                        _%$%tl346972346998%_
                                                        _%receiver347030%_
                                                        _%$klass346773%_)))
                                                    (__tmp351323
                                                     (cons '%#lambda
                                                           (cons (cons _%$%hd346974347004%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%$%tl346975347006%_)
                         _%body347032%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (##fast-call
                                                gxc#xform-wrap-source
                                                __tmp351323
                                                _%$%hd346392346449%_))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g346962346980%_
                                            _%$%g346963346983%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g346962346980%_
                                    _%$%g346963346983%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g346962346980%_ _%$%g346963346983%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g346961347035%_
                                                      _%$%hd346392346449%_)))
                                                  (_%specializer-case-lambda-expr347195%_
                                                   (let* ((_%$%g347040347059%_
                                                           (lambda (_%$%g347041347056%_)
                                                             (let ()
                                                               (declare
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (not safe))
                       (gx#raise-syntax-error
                        '#f
                        '"Bad syntax; invalid match target"
                        _%$%g347041347056%_))))
                  (_%$%g347039347192%_
                   (lambda (_%$%g347041347062%_)
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%g347041347062%_))
                         (let ((_%$%e347043347064%_
                                (let ()
                                  (##fast-call gx#stx-e _%$%g347041347062%_))))
                           (let ((_%$%hd347044347067%_
                                  (##car _%$%e347043347064%_))
                                 (_%$%tl347045347069%_
                                  (##cdr _%$%e347043347064%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair/null?
                                    _%$%tl347045347069%_))
                                 (let ((_g351324_
                                        (let ()
                                          (##fast-call
                                           gx#syntax-split-splice
                                           _%$%tl347045347069%_
                                           '0))))
                                   (begin
                                     #!void
                                     (let ((_%$%target347046347072%_
                                            (##values-ref _g351324_ 0))
                                           (_%$%tl347048347074%_
                                            (##values-ref _g351324_ 1)))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-null?
                                              _%$%tl347048347074%_))
                                           (letrec ((_%$%loop347049347077%_
                                                     (lambda (_%$%hd347047347080%_
                                                              _%$%clause347053347082%_)
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%hd347047347080%_))
                                                           (let ((_%$%e347050347084%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%hd347047347080%_))))
                     (let ((_%$%lp-hd347051347087%_
                            (##car _%$%e347050347084%_))
                           (_%$%lp-tl347052347089%_
                            (##cdr _%$%e347050347084%_)))
                       (let ((__tmp351325
                              (cons _%$%lp-hd347051347087%_
                                    _%$%clause347053347082%_)))
                         (declare (not safe))
                         (_%$%loop347049347077%_
                          _%$%lp-tl347052347089%_
                          __tmp351325))))
                   (let* ((_%$%clause347054347092%_
                           (reverse _%$%clause347053347082%_))
                          (_%clauses347190%_
                           (map (lambda (_%clause347108%_)
                                  (let* ((_%__stx349970349971%_
                                          _%clause347108%_)
                                         (_%$%g347111347126%_
                                          (lambda ()
                                            (let ()
                                              (declare (not safe))
                                              (gx#raise-syntax-error
                                               '#f
                                               '"Bad syntax; invalid match target"
                                               _%__stx349970349971%_)))))
                                    (let ((_%__kont349972349973%_
                                           (lambda (_%$%g347113347154%_
                                                    _%$%g347114347155%_
                                                    _%$%g347115347156%_)
                                             (let* ((_%receiver347175%_
                                                     (let ((_%$e347172%_
                                                            (gxc#apply-extract-receiver
                                                             (cons (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##fast-call gx#datum->syntax__0 '#f '%#begin))
                           _%$%g347113347154%_))))
               (if _%$e347172%_ _%$e347172%_ _%$%g347115347156%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%body347177%_
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%specialize-body345198%_
                                                        _%$%g347113347154%_
                                                        _%receiver347175%_
                                                        _%$klass346773%_))))
                                               (cons (cons _%$%g347115347156%_
                                                           _%$%g347114347155%_)
                                                     _%body347177%_))))
                                          (_%__kont349974349975%_
                                           (lambda () _%clause347108%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%__stx349970349971%_))
                                          (let ((_%$%e347116347138%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%__stx349970349971%_))))
                                            (let ((_%$%tl347118347143%_
                                                   (##cdr _%$%e347116347138%_))
                                                  (_%$%hd347117347141%_
                                                   (##car _%$%e347116347138%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-pair?
                                                     _%$%hd347117347141%_))
                                                  (let ((_%$%e347119347146%_
                                                         (let ()
                                                           (##fast-call
                                                            gx#stx-e
                                                            _%$%hd347117347141%_))))
                                                    (let ((_%$%tl347121347151%_
                                                           (##cdr _%$%e347119347146%_))
                                                          (_%$%hd347120347149%_
                                                           (##car _%$%e347119347146%_)))
                                                      (let ()
                                                        (declare (not safe))
                                                        (_%__kont349972349973%_
                                                         _%$%tl347118347143%_
                                                         _%$%tl347121347151%_
                                                         _%$%hd347120347149%_))))
                                                  (let ()
                                                    (declare (not safe))
                                                    (_%__kont349974349975%_)))))
                                          (let ()
                                            (declare (not safe))
                                            (_%__kont349974349975%_))))))
                                (let ((__tmp351326
                                       (lambda (_%$%g347182347185%_
                                                _%$%g347183347187%_)
                                         (cons _%$%g347182347185%_
                                               _%$%g347183347187%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp351326
                                   '()
                                   _%$%clause347054347092%_))))
                          (__tmp351327
                           (cons '%#case-lambda _%clauses347190%_)))
                     (##fast-call
                      gxc#xform-wrap-source
                      __tmp351327
                      _%$%hd346395346457%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (let ()
                                               (declare (not safe))
                                               (_%$%loop347049347077%_
                                                _%$%target347046347072%_
                                                '())))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g347040347059%_
                                              _%$%g347041347062%_))))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g347040347059%_
                                    _%$%g347041347062%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g347040347059%_ _%$%g347041347062%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (declare (not safe))
                                                     (_%$%g347039347192%_
                                                      _%$%hd346395346457%_)))
                                                  (_%specializer-impl347197%_
                                                   (let ((__tmp351328
                                                          (cons '%#let-values
                                                                (cons (cons (cons (cons _%$%hd346389346441%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                                '())
                                          (cons _%specializer-lambda-expr347038%_
                                                '()))
                                    '())
                              (cons _%specializer-case-lambda-expr347195%_
                                    '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      gxc#xform-wrap-source
                                                      __tmp351328
                                                      _%stx345100%_)))
                                                  (_%specializer-impl347199%_
                                                   (let ((__tmp351329
                                                          (let ()
                                                            (declare
                                                              (not safe))
                                                            (_%wrap-rich-lambda345103%_
                                                             _%specializer-impl347197%_))))
                                                     (declare (not safe))
                                                     (_%generate-specializer-impl345199%_
                                                      _%$klass346773%_
                                                      _%$method-table346775%_
                                                      _%methods-bind346869%_
                                                      _%slots-bind346960%_
                                                      __tmp351329))))
                                             (let ((__tmp351331
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%g345112345174%_)))
                                                   (__tmp351330
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%specializer-id346771%_))))
                                               (declare (not safe))
                                               (gxc#verbose
                                                '"generate method specializer "
                                                __tmp351331
                                                '" => "
                                                __tmp351330))
                                             (let ()
                                               (declare (not safe))
                                               (_%generate-specializer-def345106%_
                                                _%$%g345112345174%_
                                                _%specializer-id346771%_
                                                _%specializer-impl347199%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g346371346401%_
                                        _%$%g346372346404%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g346371346401%_ _%$%g346372346404%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g346371346401%_ _%$%g346372346404%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g346371346401%_ _%$%g346372346404%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g346371346401%_
                                                        _%$%g346372346404%_)))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g346371346401%_
                                                    _%$%g346372346404%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g346371346401%_
                                            _%$%g346372346404%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g346371346401%_
                                    _%$%g346372346404%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g346371346401%_ _%$%g346372346404%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g346371346401%_ _%$%g346372346404%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g346371346401%_
                                                    _%$%g346372346404%_))))))
                                     (declare (not safe))
                                     (_%$%g346370347202%_ _%rich-body345193%_))
                                   (if (and _%rich-body345193%_
                                            (let ()
                                              (##fast-call
                                               gxc#kw-lambda-expr?
                                               _%rich-body345193%_)))
                                       (let* ((_%$%g347206347259%_
                                               (lambda (_%$%g347207347256%_)
                                                 (let ()
                                                   (declare (not safe))
                                                   (gx#raise-syntax-error
                                                    '#f
                                                    '"Bad syntax; invalid match target"
                                                    _%$%g347207347256%_))))
                                              (_%$%g347205348767%_
                                               (lambda (_%$%g347207347262%_)
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%g347207347262%_))
                                                     (let ((_%$%e347213347264%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%g347207347262%_))))
                                                       (let ((_%$%hd347214347267%_
                                                              (##car _%$%e347213347264%_))
                                                             (_%$%tl347215347269%_
                                                              (##cdr _%$%e347213347264%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#identifier?
                                                                _%$%hd347214347267%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call
                            gx#stx-eq?
                            '%#let-values
                            _%$%hd347214347267%_))
                         (if (let ()
                               (##fast-call gx#stx-pair? _%$%tl347215347269%_))
                             (let ((_%$%e347216347272%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%tl347215347269%_))))
                               (let ((_%$%hd347217347275%_
                                      (##car _%$%e347216347272%_))
                                     (_%$%tl347218347277%_
                                      (##cdr _%$%e347216347272%_)))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-pair?
                                        _%$%hd347217347275%_))
                                     (let ((_%$%e347219347280%_
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%hd347217347275%_))))
                                       (let ((_%$%hd347220347283%_
                                              (##car _%$%e347219347280%_))
                                             (_%$%tl347221347285%_
                                              (##cdr _%$%e347219347280%_)))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd347220347283%_))
                                             (let ((_%$%e347222347288%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd347220347283%_))))
                                               (let ((_%$%hd347223347291%_
                                                      (##car _%$%e347222347288%_))
                                                     (_%$%tl347224347293%_
                                                      (##cdr _%$%e347222347288%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-pair?
                                                        _%$%hd347223347291%_))
                                                     (let ((_%$%e347225347296%_
                                                            (let ()
                                                              (##fast-call
                                                               gx#stx-e
                                                               _%$%hd347223347291%_))))
                                                       (let ((_%$%hd347226347299%_
                                                              (##car _%$%e347225347296%_))
                                                             (_%$%tl347227347301%_
                                                              (##cdr _%$%e347225347296%_)))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-null?
                                                                _%$%tl347227347301%_))
                                                             (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (##fast-call gx#stx-pair? _%$%tl347224347293%_))
                         (let ((_%$%e347228347304%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%tl347224347293%_))))
                           (let ((_%$%hd347229347307%_
                                  (##car _%$%e347228347304%_))
                                 (_%$%tl347230347309%_
                                  (##cdr _%$%e347228347304%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd347229347307%_))
                                 (let ((_%$%e347231347312%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd347229347307%_))))
                                   (let ((_%$%hd347232347315%_
                                          (##car _%$%e347231347312%_))
                                         (_%$%tl347233347317%_
                                          (##cdr _%$%e347231347312%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#identifier?
                                            _%$%hd347232347315%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-eq?
                                                '%#let-values
                                                _%$%hd347232347315%_))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-pair?
                                                    _%$%tl347233347317%_))
                                                 (let ((_%$%e347234347320%_
                                                        (let ()
                                                          (##fast-call
                                                           gx#stx-e
                                                           _%$%tl347233347317%_))))
                                                   (let ((_%$%hd347235347323%_
                                                          (##car _%$%e347234347320%_))
                                                         (_%$%tl347236347325%_
                                                          (##cdr _%$%e347234347320%_)))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd347235347323%_))
                                                         (let ((_%$%e347237347328%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd347235347323%_))))
                   (let ((_%$%hd347238347331%_ (##car _%$%e347237347328%_))
                         (_%$%tl347239347333%_ (##cdr _%$%e347237347328%_)))
                     (if (let ()
                           (##fast-call gx#stx-pair? _%$%hd347238347331%_))
                         (let ((_%$%e347240347336%_
                                (let ()
                                  (##fast-call
                                   gx#stx-e
                                   _%$%hd347238347331%_))))
                           (let ((_%$%hd347241347339%_
                                  (##car _%$%e347240347336%_))
                                 (_%$%tl347242347341%_
                                  (##cdr _%$%e347240347336%_)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%hd347241347339%_))
                                 (let ((_%$%e347243347344%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%hd347241347339%_))))
                                   (let ((_%$%hd347244347347%_
                                          (##car _%$%e347243347344%_))
                                         (_%$%tl347245347349%_
                                          (##cdr _%$%e347243347344%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl347245347349%_))
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%tl347242347341%_))
                                             (let ((_%$%e347246347352%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%tl347242347341%_))))
                                               (let ((_%$%hd347247347355%_
                                                      (##car _%$%e347246347352%_))
                                                     (_%$%tl347248347357%_
                                                      (##cdr _%$%e347246347352%_)))
                                                 (if (let ()
                                                       (##fast-call
                                                        gx#stx-null?
                                                        _%$%tl347248347357%_))
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-null?
                                                            _%$%tl347239347333%_))
                                                         (if (let ()
                                                               (##fast-call
                                                                gx#stx-pair?
                                                                _%$%tl347236347325%_))
                                                             (let ((_%$%e347249347360%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (let ()
                              (##fast-call gx#stx-e _%$%tl347236347325%_))))
                       (let ((_%$%hd347250347363%_ (##car _%$%e347249347360%_))
                             (_%$%tl347251347365%_
                              (##cdr _%$%e347249347360%_)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl347251347365%_))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-null?
                                    _%$%tl347230347309%_))
                                 (if (let ()
                                       (##fast-call
                                        gx#stx-null?
                                        _%$%tl347221347285%_))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-pair?
                                            _%$%tl347218347277%_))
                                         (let ((_%$%e347252347368%_
                                                (let ()
                                                  (##fast-call
                                                   gx#stx-e
                                                   _%$%tl347218347277%_))))
                                           (let ((_%$%hd347253347371%_
                                                  (##car _%$%e347252347368%_))
                                                 (_%$%tl347254347373%_
                                                  (##cdr _%$%e347252347368%_)))
                                             (if (let ()
                                                   (##fast-call
                                                    gx#stx-null?
                                                    _%$%tl347254347373%_))
                                                 (let* ((_%$%g347420347482%_
                                                         (lambda (_%$%g347421347479%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g347421347479%_))))
                                                        (_%$%g347419348764%_
                                                         (lambda (_%$%g347421347485%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g347421347485%_))
                       (let ((_%$%e347427347487%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g347421347485%_))))
                         (let ((_%$%hd347428347490%_
                                (##car _%$%e347427347487%_))
                               (_%$%tl347429347492%_
                                (##cdr _%$%e347427347487%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#identifier?
                                  _%$%hd347428347490%_))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-eq?
                                      '%#lambda
                                      _%$%hd347428347490%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl347429347492%_))
                                       (let ((_%$%e347430347495%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl347429347492%_))))
                                         (let ((_%$%hd347431347498%_
                                                (##car _%$%e347430347495%_))
                                               (_%$%tl347432347500%_
                                                (##cdr _%$%e347430347495%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl347432347500%_))
                                               (let ((_%$%e347433347503%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl347432347500%_))))
                                                 (let ((_%$%hd347434347506%_
                                                        (##car _%$%e347433347503%_))
                                                       (_%$%tl347435347508%_
                                                        (##cdr _%$%e347433347503%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%hd347434347506%_))
                                                       (let ((_%$%e347436347511%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%hd347434347506%_))))
                 (let ((_%$%hd347437347514%_ (##car _%$%e347436347511%_))
                       (_%$%tl347438347516%_ (##cdr _%$%e347436347511%_)))
                   (if (let ()
                         (##fast-call gx#identifier? _%$%hd347437347514%_))
                       (if (let ()
                             (##fast-call
                              gx#stx-eq?
                              '%#call
                              _%$%hd347437347514%_))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl347438347516%_))
                               (let ((_%$%e347439347519%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl347438347516%_))))
                                 (let ((_%$%hd347440347522%_
                                        (##car _%$%e347439347519%_))
                                       (_%$%tl347441347524%_
                                        (##cdr _%$%e347439347519%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd347440347522%_))
                                       (let ((_%$%e347442347527%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd347440347522%_))))
                                         (let ((_%$%hd347443347530%_
                                                (##car _%$%e347442347527%_))
                                               (_%$%tl347444347532%_
                                                (##cdr _%$%e347442347527%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#identifier?
                                                  _%$%hd347443347530%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-eq?
                                                      '%#ref
                                                      _%$%hd347443347530%_))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl347444347532%_))
                                                       (let ((_%$%e347445347535%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl347444347532%_))))
                 (let ((_%$%hd347446347538%_ (##car _%$%e347445347535%_))
                       (_%$%tl347447347540%_ (##cdr _%$%e347445347535%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl347447347540%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl347441347524%_))
                           (let ((_%$%e347448347543%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl347441347524%_))))
                             (let ((_%$%hd347449347546%_
                                    (##car _%$%e347448347543%_))
                                   (_%$%tl347450347548%_
                                    (##cdr _%$%e347448347543%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd347449347546%_))
                                   (let ((_%$%e347451347551%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd347449347546%_))))
                                     (let ((_%$%hd347452347554%_
                                            (##car _%$%e347451347551%_))
                                           (_%$%tl347453347556%_
                                            (##cdr _%$%e347451347551%_)))
                                       (if (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%hd347452347554%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-eq?
                                                  '%#ref
                                                  _%$%hd347452347554%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl347453347556%_))
                                                   (let ((_%$%e347454347559%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl347453347556%_))))
                                                     (let ((_%$%hd347455347562%_
                                                            (##car _%$%e347454347559%_))
                                                           (_%$%tl347456347564%_
                                                            (##cdr _%$%e347454347559%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl347456347564%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%tl347450347548%_))
                       (let ((_%$%e347457347567%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl347450347548%_))))
                         (let ((_%$%hd347458347570%_
                                (##car _%$%e347457347567%_))
                               (_%$%tl347459347572%_
                                (##cdr _%$%e347457347567%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd347458347570%_))
                               (let ((_%$%e347460347575%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd347458347570%_))))
                                 (let ((_%$%hd347461347578%_
                                        (##car _%$%e347460347575%_))
                                       (_%$%tl347462347580%_
                                        (##cdr _%$%e347460347575%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#identifier?
                                          _%$%hd347461347578%_))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-eq?
                                              '%#ref
                                              _%$%hd347461347578%_))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%tl347462347580%_))
                                               (let ((_%$%e347463347583%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%tl347462347580%_))))
                                                 (let ((_%$%hd347464347586%_
                                                        (##car _%$%e347463347583%_))
                                                       (_%$%tl347465347588%_
                                                        (##cdr _%$%e347463347583%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-null?
                                                          _%$%tl347465347588%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl347459347572%_))
                                                           (if (fx>= (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               (##fast-call
                                gx#stx-length
                                _%$%tl347459347572%_))
                             '1)
                       (let ((_g351332_
                              (let ()
                                (##fast-call
                                 gx#syntax-split-splice
                                 _%$%tl347459347572%_
                                 '1))))
                         (begin
                           #!void
                           (let ((_%$%target347466347591%_
                                  (##values-ref _g351332_ 0))
                                 (_%$%tl347468347593%_
                                  (##values-ref _g351332_ 1)))
                             (if (let ()
                                   (##fast-call
                                    gx#stx-pair?
                                    _%$%tl347468347593%_))
                                 (let ((_%$%e347475347596%_
                                        (let ()
                                          (##fast-call
                                           gx#stx-e
                                           _%$%tl347468347593%_))))
                                   (let ((_%$%hd347476347599%_
                                          (##car _%$%e347475347596%_))
                                         (_%$%tl347477347601%_
                                          (##cdr _%$%e347475347596%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl347477347601%_))
                                         (letrec ((_%$%loop347469347604%_
                                                   (lambda (_%$%hd347467347607%_
                                                            _%$%kw-ref347473347609%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd347467347607%_))
                                                         (let ((_%$%e347470347611%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd347467347607%_))))
                   (let ((_%$%lp-hd347471347614%_ (##car _%$%e347470347611%_))
                         (_%$%lp-tl347472347616%_ (##cdr _%$%e347470347611%_)))
                     (let ((__tmp351333
                            (cons _%$%lp-hd347471347614%_
                                  _%$%kw-ref347473347609%_)))
                       (declare (not safe))
                       (_%$%loop347469347604%_
                        _%$%lp-tl347472347616%_
                        __tmp351333))))
                 (let ((_%$%kw-ref347474347619%_
                        (reverse _%$%kw-ref347473347609%_)))
                   (if (let () (##fast-call gx#stx-null? _%$%tl347435347508%_))
                       (let* ((_%kw-count347676%_
                               (length (let ((__tmp351334
                                              (lambda (_%$%g347668347671%_
                                                       _%$%g347669347673%_)
                                                (cons _%$%g347668347671%_
                                                      _%$%g347669347673%_))))
                                         (##fast-call
                                          foldr__0
                                          __tmp351334
                                          '()
                                          _%$%kw-ref347474347619%_))))
                              (_%self-index347678%_
                               (fx+ _%kw-count347676%_ '1))
                              (_%rich-main347680%_
                               (let ()
                                 (declare (not safe))
                                 (_%rich-lambda-body345102%_
                                  _%$%hd347247347355%_))))
                         (if (let ()
                               (##fast-call
                                gxc#lambda-expr?
                                _%$%hd347247347355%_))
                             (let* ((_%$%g347684347698%_
                                     (lambda (_%$%g347685347695%_)
                                       (let ()
                                         (declare (not safe))
                                         (gx#raise-syntax-error
                                          '#f
                                          '"Bad syntax; invalid match target"
                                          _%$%g347685347695%_))))
                                    (_%$%g347683347984%_
                                     (lambda (_%$%g347685347701%_)
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%$%g347685347701%_))
                                           (let ((_%$%e347688347703%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g347685347701%_))))
                                             (let ((_%$%hd347689347706%_
                                                    (##car _%$%e347688347703%_))
                                                   (_%$%tl347690347708%_
                                                    (##cdr _%$%e347688347703%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl347690347708%_))
                                                   (let ((_%$%e347691347711%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl347690347708%_))))
                                                     (let ((_%$%hd347692347714%_
                                                            (##car _%$%e347691347711%_))
                                                           (_%$%tl347693347716%_
                                                            (##cdr _%$%e347691347711%_)))
                                                       (let* ((_%self347738%_
                                                               (list-ref
                                                                _%$%hd347692347714%_
                                                                _%self-index347678%_))
                                                              (_%receiver347743%_
                                                               (let ((_%$e347740%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (gxc#apply-extract-receiver
                               (cons (let ()
                                       (##fast-call
                                        gx#datum->syntax__0
                                        '#f
                                        '%#begin))
                                     _%$%tl347693347716%_))))
                         (if _%$e347740%_ _%$e347740%_ _%self347738%_))))
                 (for-each
                  (lambda (_%$%g347745347747%_)
                    (let* ((_%stx347750%_ _%$%g347745347747%_)
                           (_%receiver347753%_ _%receiver347743%_)
                           (_%methods347756%_ _%method-calls345194%_)
                           (_%slots347759%_ _%slot-refs345195%_)
                           (_%methods347763%_ _%methods347756%_)
                           (_%slots347776%_ _%slots347759%_))
                      (gxc#__apply-collect-object-refs__%
                       '#f
                       _%receiver347753%_
                       _%methods347763%_
                       _%slots347776%_
                       _%stx347750%_)))
                  _%$%tl347693347716%_)
                 (if (let () (declare (not safe)) (_%no-specializer?345200%_))
                     _%stx345100%_
                     (let* ((_%specializer-id347786%_
                             (let* ((_%id347780%_
                                     (let ((__tmp351335
                                            (let ()
                                              (##fast-call
                                               gx#stx-e
                                               _%$%g345112345174%_))))
                                       (declare (not safe))
                                       (make-symbol__1
                                        __tmp351335
                                        '"::specialize")))
                                    (_%specializer-id347783%_
                                     (let ((__tmp351336
                                            (let ()
                                              (##fast-call
                                               gx#stx-source
                                               _%stx345100%_))))
                                       (##fast-call
                                        gx#core-quote-syntax__1
                                        _%id347780%_
                                        __tmp351336))))
                               (let ()
                                 (##fast-call
                                  gxc#compile-bind-runtime!
                                  _%specializer-id347783%_))
                               _%specializer-id347783%_))
                            (_%$klass347788%_
                             (let ((__tmp351337 (##gensym '__klass)))
                               (##fast-call make-symbol__0 __tmp351337)))
                            (_%$method-table347790%_
                             (let ((__tmp351338 (##gensym '__method-table)))
                               (##fast-call make-symbol__0 __tmp351338)))
                            (_%methods347812%_
                             (let ((_%h347800%_ _%method-calls345194%_))
                               (##fast-call __hash-keys _%h347800%_)))
                            (_%$methods347816%_
                             (map (lambda (_%id347814%_)
                                    (let ((__tmp351339 (gensym _%id347814%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp351339)))
                                  _%methods347812%_))
                            (_%_347873%_
                             (for-each
                              (lambda (_%$%g347817347820%_ _%$%g347818347822%_)
                                (let* ((_%h347833%_ _%method-calls345194%_)
                                       (_%key347836%_ _%$%g347817347820%_)
                                       (_%value347839%_ _%$%g347818347822%_)
                                       (_%key347861%_
                                        (let ((_%owner347853%_ _%h347833%_)
                                              (_%candidate347855%_
                                               _%key347836%_))
                                          _%candidate347855%_))
                                       (_%value347871%_
                                        (let ((_%owner347863%_ _%h347833%_)
                                              (_%candidate347865%_
                                               _%value347839%_))
                                          _%candidate347865%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h347833%_
                                   _%key347861%_
                                   _%value347871%_)))
                              _%methods347812%_
                              _%$methods347816%_))
                            (_%methods-bind347884%_
                             (map (lambda (_%$%g347876347879%_
                                           _%$%g347877347881%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-method-bind345104%_
                                       _%$klass347788%_
                                       _%$method-table347790%_
                                       _%$%g347876347879%_
                                       _%$%g347877347881%_)))
                                  _%methods347812%_
                                  _%$methods347816%_))
                            (_%slots347904%_
                             (let ((_%h347892%_ _%slot-refs345195%_))
                               (##fast-call __hash-keys _%h347892%_)))
                            (_%$slots347908%_
                             (map (lambda (_%id347906%_)
                                    (let ((__tmp351340 (gensym _%id347906%_)))
                                      (declare (not safe))
                                      (make-symbol__1 '"__" __tmp351340)))
                                  _%slots347904%_))
                            (_%_347965%_
                             (for-each
                              (lambda (_%$%g347909347912%_ _%$%g347910347914%_)
                                (let* ((_%h347925%_ _%slot-refs345195%_)
                                       (_%key347928%_ _%$%g347909347912%_)
                                       (_%value347931%_ _%$%g347910347914%_)
                                       (_%key347953%_
                                        (let ((_%owner347945%_ _%h347925%_)
                                              (_%candidate347947%_
                                               _%key347928%_))
                                          _%candidate347947%_))
                                       (_%value347963%_
                                        (let ((_%owner347955%_ _%h347925%_)
                                              (_%candidate347957%_
                                               _%value347931%_))
                                          _%candidate347957%_)))
                                  (##fast-call
                                   __hash-put!
                                   _%h347925%_
                                   _%key347953%_
                                   _%value347963%_)))
                              _%slots347904%_
                              _%$slots347908%_))
                            (_%slots-bind347975%_
                             (map (lambda (_%$%g347967347970%_
                                           _%$%g347968347972%_)
                                    (let ()
                                      (declare (not safe))
                                      (_%generate-slot-bind345105%_
                                       _%$klass347788%_
                                       _%$%g347967347970%_
                                       _%$%g347968347972%_)))
                                  _%slots347904%_
                                  _%$slots347908%_))
                            (_%specializer-impl347979%_
                             (let* ((_%specializer-body347977%_
                                     (let ()
                                       (declare (not safe))
                                       (_%specialize-body345198%_
                                        _%$%tl347693347716%_
                                        _%receiver347743%_
                                        _%$klass347788%_)))
                                    (__tmp351341
                                     (cons '%#let-values
                                           (cons (cons (cons (cons _%$%hd347226347299%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           '())
                     (cons (cons '%#let-values
                                 (cons (cons (cons (cons _%$%hd347244347347%_
                                                         '())
                                                   (cons (let ((__tmp351342
                                                                (cons '%#lambda
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%$%hd347692347714%_
                                    _%specializer-body347977%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp351342
                    _%$%hd347247347355%_))
                 '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             '())
                                       (cons _%$%hd347250347363%_ '())))
                           '()))
               '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (cons _%$%hd347253347371%_
                                                       '())))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp351341
                                _%stx345100%_)))
                            (_%specializer-impl347981%_
                             (let ((__tmp351343
                                    (let ()
                                      (declare (not safe))
                                      (_%wrap-rich-lambda345103%_
                                       _%specializer-impl347979%_))))
                               (declare (not safe))
                               (_%generate-specializer-impl345199%_
                                _%$klass347788%_
                                _%$method-table347790%_
                                _%methods-bind347884%_
                                _%slots-bind347975%_
                                __tmp351343))))
                       (let ((__tmp351345
                              (let ()
                                (##fast-call gx#stx-e _%$%g345112345174%_)))
                             (__tmp351344
                              (let ()
                                (##fast-call
                                 gx#stx-e
                                 _%specializer-id347786%_))))
                         (declare (not safe))
                         (gxc#verbose
                          '"generate method specializer "
                          __tmp351345
                          '" => "
                          __tmp351344))
                       (let ()
                         (declare (not safe))
                         (_%generate-specializer-def345106%_
                          _%$%g345112345174%_
                          _%specializer-id347786%_
                          _%specializer-impl347981%_)))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g347684347698%_
                                                      _%$%g347685347701%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g347684347698%_
                                              _%$%g347685347701%_))))))
                               (declare (not safe))
                               (_%$%g347683347984%_ _%$%hd347247347355%_))
                             (if (and _%rich-main347680%_
                                      (let ()
                                        (##fast-call
                                         gxc#opt-lambda-expr?
                                         _%rich-main347680%_)))
                                 (let* ((_%$%g347988348018%_
                                         (lambda (_%$%g347989348015%_)
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%$%g347989348015%_))))
                                        (_%$%g347987348760%_
                                         (lambda (_%$%g347989348021%_)
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%g347989348021%_))
                                               (let ((_%$%e347993348023%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%g347989348021%_))))
                                                 (let ((_%$%hd347994348026%_
                                                        (##car _%$%e347993348023%_))
                                                       (_%$%tl347995348028%_
                                                        (##cdr _%$%e347993348023%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#stx-pair?
                                                          _%$%tl347995348028%_))
                                                       (let ((_%$%e347996348031%_
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-e
                         _%$%tl347995348028%_))))
                 (let ((_%$%hd347997348034%_ (##car _%$%e347996348031%_))
                       (_%$%tl347998348036%_ (##cdr _%$%e347996348031%_)))
                   (if (let () (##fast-call gx#stx-pair? _%$%hd347997348034%_))
                       (let ((_%$%e347999348039%_
                              (let ()
                                (##fast-call gx#stx-e _%$%hd347997348034%_))))
                         (let ((_%$%hd348000348042%_
                                (##car _%$%e347999348039%_))
                               (_%$%tl348001348044%_
                                (##cdr _%$%e347999348039%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%hd348000348042%_))
                               (let ((_%$%e348002348047%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%hd348000348042%_))))
                                 (let ((_%$%hd348003348050%_
                                        (##car _%$%e348002348047%_))
                                       (_%$%tl348004348052%_
                                        (##cdr _%$%e348002348047%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%hd348003348050%_))
                                       (let ((_%$%e348005348055%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%hd348003348050%_))))
                                         (let ((_%$%hd348006348058%_
                                                (##car _%$%e348005348055%_))
                                               (_%$%tl348007348060%_
                                                (##cdr _%$%e348005348055%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-null?
                                                  _%$%tl348007348060%_))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%tl348004348052%_))
                                                   (let ((_%$%e348008348063%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%tl348004348052%_))))
                                                     (let ((_%$%hd348009348066%_
                                                            (##car _%$%e348008348063%_))
                                                           (_%$%tl348010348068%_
                                                            (##cdr _%$%e348008348063%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-null?
                                                              _%$%tl348010348068%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl348001348044%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl347998348036%_))
                           (let ((_%$%e348011348071%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl347998348036%_))))
                             (let ((_%$%hd348012348074%_
                                    (##car _%$%e348011348071%_))
                                   (_%$%tl348013348076%_
                                    (##cdr _%$%e348011348071%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl348013348076%_))
                                   (let ()
                                     (let* ((_%$%g348105348119%_
                                             (lambda (_%$%g348106348116%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g348106348116%_))))
                                            (_%$%g348104348196%_
                                             (lambda (_%$%g348106348122%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g348106348122%_))
                                                   (let ((_%$%e348109348124%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g348106348122%_))))
                                                     (let ((_%$%hd348110348127%_
                                                            (##car _%$%e348109348124%_))
                                                           (_%$%tl348111348129%_
                                                            (##cdr _%$%e348109348124%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair?
                                                              _%$%tl348111348129%_))
                                                           (let ((_%$%e348112348132%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call gx#stx-e _%$%tl348111348129%_))))
                     (let ((_%$%hd348113348135%_ (##car _%$%e348112348132%_))
                           (_%$%tl348114348137%_ (##cdr _%$%e348112348132%_)))
                       (let* ((_%self348154%_
                               (list-ref
                                _%$%hd348113348135%_
                                _%self-index347678%_))
                              (_%receiver348159%_
                               (let ((_%$e348156%_
                                      (gxc#apply-extract-receiver
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '%#begin))
                                             _%$%tl348114348137%_))))
                                 (if _%$e348156%_
                                     _%$e348156%_
                                     _%self348154%_))))
                         (for-each
                          (lambda (_%$%g348161348163%_)
                            (let* ((_%stx348166%_ _%$%g348161348163%_)
                                   (_%receiver348169%_ _%receiver348159%_)
                                   (_%methods348172%_ _%method-calls345194%_)
                                   (_%slots348175%_ _%slot-refs345195%_)
                                   (_%methods348179%_ _%methods348172%_)
                                   (_%slots348192%_ _%slots348175%_))
                              (gxc#__apply-collect-object-refs__%
                               '#f
                               _%receiver348169%_
                               _%methods348179%_
                               _%slots348192%_
                               _%stx348166%_)))
                          _%$%tl348114348137%_))))
                   (let ()
                     (declare (not safe))
                     (_%$%g348105348119%_ _%$%g348106348122%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g348105348119%_
                                                      _%$%g348106348122%_))))))
                                       (declare (not safe))
                                       (_%$%g348104348196%_
                                        _%$%hd348009348066%_))
                                     (let* ((_%$%g348199348218%_
                                             (lambda (_%$%g348200348215%_)
                                               (let ()
                                                 (declare (not safe))
                                                 (gx#raise-syntax-error
                                                  '#f
                                                  '"Bad syntax; invalid match target"
                                                  _%$%g348200348215%_))))
                                            (_%$%g348198348357%_
                                             (lambda (_%$%g348200348221%_)
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%g348200348221%_))
                                                   (let ((_%$%e348202348223%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%g348200348221%_))))
                                                     (let ((_%$%hd348203348226%_
                                                            (##car _%$%e348202348223%_))
                                                           (_%$%tl348204348228%_
                                                            (##cdr _%$%e348202348223%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-pair/null?
                                                              _%$%tl348204348228%_))
                                                           (let ((_g351346_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let ()
                            (##fast-call
                             gx#syntax-split-splice
                             _%$%tl348204348228%_
                             '0))))
                     (begin
                       #!void
                       (let ((_%$%target348205348231%_
                              (##values-ref _g351346_ 0))
                             (_%$%tl348207348233%_ (##values-ref _g351346_ 1)))
                         (if (let ()
                               (##fast-call gx#stx-null? _%$%tl348207348233%_))
                             (letrec ((_%$%loop348208348236%_
                                       (lambda (_%$%hd348206348239%_
                                                _%$%clause348212348241%_)
                                         (if (let ()
                                               (##fast-call
                                                gx#stx-pair?
                                                _%$%hd348206348239%_))
                                             (let ((_%$%e348209348243%_
                                                    (let ()
                                                      (##fast-call
                                                       gx#stx-e
                                                       _%$%hd348206348239%_))))
                                               (let ((_%$%lp-hd348210348246%_
                                                      (##car _%$%e348209348243%_))
                                                     (_%$%lp-tl348211348248%_
                                                      (##cdr _%$%e348209348243%_)))
                                                 (let ((__tmp351347
                                                        (cons _%$%lp-hd348210348246%_
                                                              _%$%clause348212348241%_)))
                                                   (declare (not safe))
                                                   (_%$%loop348208348236%_
                                                    _%$%lp-tl348211348248%_
                                                    __tmp351347))))
                                             (let ((_%$%clause348213348251%_
                                                    (reverse _%$%clause348212348241%_)))
                                               (for-each
                                                (lambda (_%clause348266%_)
                                                  (let* ((_%$%g348268348279%_
                                                          (lambda (_%$%g348269348276%_)
                                                            (let ()
                                                              (declare
                                                                (not safe))
                                                              (gx#raise-syntax-error
                                                               '#f
                                                               '"Bad syntax; invalid match target"
                                                               _%$%g348269348276%_))))
                                                         (_%$%g348267348347%_
                                                          (lambda (_%$%g348269348282%_)
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%g348269348282%_))
                        (let ((_%$%e348272348284%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%g348269348282%_))))
                          (let ((_%$%hd348273348287%_
                                 (##car _%$%e348272348284%_))
                                (_%$%tl348274348289%_
                                 (##cdr _%$%e348272348284%_)))
                            (let* ((_%self348305%_
                                    (list-ref
                                     _%$%hd348273348287%_
                                     _%self-index347678%_))
                                   (_%receiver348310%_
                                    (let ((_%$e348307%_
                                           (gxc#apply-extract-receiver
                                            (cons (let ()
                                                    (##fast-call
                                                     gx#datum->syntax__0
                                                     '#f
                                                     '%#begin))
                                                  _%$%tl348274348289%_))))
                                      (if _%$e348307%_
                                          _%$e348307%_
                                          _%self348305%_))))
                              (for-each
                               (lambda (_%$%g348312348314%_)
                                 (let* ((_%stx348317%_ _%$%g348312348314%_)
                                        (_%receiver348320%_ _%receiver348310%_)
                                        (_%methods348323%_
                                         _%method-calls345194%_)
                                        (_%slots348326%_ _%slot-refs345195%_)
                                        (_%methods348330%_ _%methods348323%_)
                                        (_%slots348343%_ _%slots348326%_))
                                   (gxc#__apply-collect-object-refs__%
                                    '#f
                                    _%receiver348320%_
                                    _%methods348330%_
                                    _%slots348343%_
                                    _%stx348317%_)))
                               _%$%tl348274348289%_))))
                        (let ()
                          (declare (not safe))
                          (_%$%g348268348279%_ _%$%g348269348282%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (declare (not safe))
                                                    (_%$%g348267348347%_
                                                     _%clause348266%_)))
                                                (let ((__tmp351348
                                                       (lambda (_%$%g348349348352%_
                                                                _%$%g348350348354%_)
                                                         (cons _%$%g348349348352%_
                                                               _%$%g348350348354%_))))
                                                  (##fast-call
                                                   foldr__0
                                                   __tmp351348
                                                   '()
                                                   _%$%clause348213348251%_))))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%loop348208348236%_
                                  _%$%target348205348231%_
                                  '())))
                             (let ()
                               (declare (not safe))
                               (_%$%g348199348218%_ _%$%g348200348221%_))))))
                   (let ()
                     (declare (not safe))
                     (_%$%g348199348218%_ _%$%g348200348221%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g348199348218%_
                                                      _%$%g348200348221%_))))))
                                       (declare (not safe))
                                       (_%$%g348198348357%_
                                        _%$%hd348012348074%_))
                                     (if (let ()
                                           (declare (not safe))
                                           (_%no-specializer?345200%_))
                                         _%stx345100%_
                                         (let* ((_%specializer-id348366%_
                                                 (let* ((_%id348360%_
                                                         (let ((__tmp351349
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%g345112345174%_))))
                   (declare (not safe))
                   (make-symbol__1 __tmp351349 '"::specialize")))
                (_%specializer-id348363%_
                 (let ((__tmp351350
                        (let () (##fast-call gx#stx-source _%stx345100%_))))
                   (##fast-call
                    gx#core-quote-syntax__1
                    _%id348360%_
                    __tmp351350))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (##fast-call
                                                      gxc#compile-bind-runtime!
                                                      _%specializer-id348363%_))
                                                   _%specializer-id348363%_))
                                                (_%$klass348368%_
                                                 (let ((__tmp351351
                                                        (##gensym '__klass)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp351351)))
                                                (_%$method-table348370%_
                                                 (let ((__tmp351352
                                                        (##gensym
                                                         '__method-table)))
                                                   (##fast-call
                                                    make-symbol__0
                                                    __tmp351352)))
                                                (_%methods348392%_
                                                 (let ((_%h348380%_
                                                        _%method-calls345194%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h348380%_)))
                                                (_%$methods348396%_
                                                 (map (lambda (_%id348394%_)
                                                        (let ((__tmp351353
                                                               (gensym _%id348394%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp351353)))
                                                      _%methods348392%_))
                                                (_%_348453%_
                                                 (for-each
                                                  (lambda (_%$%g348397348400%_
                                                           _%$%g348398348402%_)
                                                    (let* ((_%h348413%_
                                                            _%method-calls345194%_)
                                                           (_%key348416%_
                                                            _%$%g348397348400%_)
                                                           (_%value348419%_
                                                            _%$%g348398348402%_)
                                                           (_%key348441%_
                                                            (let ((_%owner348433%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h348413%_)
                          (_%candidate348435%_ _%key348416%_))
                      _%candidate348435%_))
                   (_%value348451%_
                    (let ((_%owner348443%_ _%h348413%_)
                          (_%candidate348445%_ _%value348419%_))
                      _%candidate348445%_)))
              (##fast-call
               __hash-put!
               _%h348413%_
               _%key348441%_
               _%value348451%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%methods348392%_
                                                  _%$methods348396%_))
                                                (_%methods-bind348464%_
                                                 (map (lambda (_%$%g348456348459%_
                                                               _%$%g348457348461%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-method-bind345104%_
                                                           _%$klass348368%_
                                                           _%$method-table348370%_
                                                           _%$%g348456348459%_
                                                           _%$%g348457348461%_)))
                                                      _%methods348392%_
                                                      _%$methods348396%_))
                                                (_%slots348484%_
                                                 (let ((_%h348472%_
                                                        _%slot-refs345195%_))
                                                   (##fast-call
                                                    __hash-keys
                                                    _%h348472%_)))
                                                (_%$slots348488%_
                                                 (map (lambda (_%id348486%_)
                                                        (let ((__tmp351354
                                                               (gensym _%id348486%_)))
                                                          (declare (not safe))
                                                          (make-symbol__1
                                                           '"__"
                                                           __tmp351354)))
                                                      _%slots348484%_))
                                                (_%_348545%_
                                                 (for-each
                                                  (lambda (_%$%g348489348492%_
                                                           _%$%g348490348494%_)
                                                    (let* ((_%h348505%_
                                                            _%slot-refs345195%_)
                                                           (_%key348508%_
                                                            _%$%g348489348492%_)
                                                           (_%value348511%_
                                                            _%$%g348490348494%_)
                                                           (_%key348533%_
                                                            (let ((_%owner348525%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h348505%_)
                          (_%candidate348527%_ _%key348508%_))
                      _%candidate348527%_))
                   (_%value348543%_
                    (let ((_%owner348535%_ _%h348505%_)
                          (_%candidate348537%_ _%value348511%_))
                      _%candidate348537%_)))
              (##fast-call
               __hash-put!
               _%h348505%_
               _%key348533%_
               _%value348543%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  _%slots348484%_
                                                  _%$slots348488%_))
                                                (_%slots-bind348555%_
                                                 (map (lambda (_%$%g348547348550%_
                                                               _%$%g348548348552%_)
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%generate-slot-bind345105%_
                                                           _%$klass348368%_
                                                           _%$%g348547348550%_
                                                           _%$%g348548348552%_)))
                                                      _%slots348484%_
                                                      _%$slots348488%_))
                                                (_%specializer-lambda-expr348619%_
                                                 (let* ((_%$%g348557348571%_
                                                         (lambda (_%$%g348558348568%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g348558348568%_))))
                                                        (_%$%g348556348616%_
                                                         (lambda (_%$%g348558348574%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g348558348574%_))
                       (let ((_%$%e348561348576%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g348558348574%_))))
                         (let ((_%$%hd348562348579%_
                                (##car _%$%e348561348576%_))
                               (_%$%tl348563348581%_
                                (##cdr _%$%e348561348576%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%$%tl348563348581%_))
                               (let ((_%$%e348564348584%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%tl348563348581%_))))
                                 (let ((_%$%hd348565348587%_
                                        (##car _%$%e348564348584%_))
                                       (_%$%tl348566348589%_
                                        (##cdr _%$%e348564348584%_)))
                                   (let* ((_%self348606%_
                                           (list-ref
                                            _%$%hd348565348587%_
                                            _%self-index347678%_))
                                          (_%receiver348611%_
                                           (let ((_%$e348608%_
                                                  (gxc#apply-extract-receiver
                                                   (cons (let ()
                                                           (##fast-call
                                                            gx#datum->syntax__0
                                                            '#f
                                                            '%#begin))
                                                         _%$%tl348566348589%_))))
                                             (if _%$e348608%_
                                                 _%$e348608%_
                                                 _%self348606%_)))
                                          (_%body348613%_
                                           (let ()
                                             (declare (not safe))
                                             (_%specialize-body345198%_
                                              _%$%tl348566348589%_
                                              _%receiver348611%_
                                              _%$klass348368%_)))
                                          (__tmp351355
                                           (cons '%#lambda
                                                 (cons _%$%hd348565348587%_
                                                       _%body348613%_))))
                                     (##fast-call
                                      gxc#xform-wrap-source
                                      __tmp351355
                                      _%$%hd348009348066%_))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g348557348571%_ _%$%g348558348574%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g348557348571%_ _%$%g348558348574%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g348556348616%_
                                                    _%$%hd348009348066%_)))
                                                (_%specializer-case-lambda-expr348753%_
                                                 (let* ((_%$%g348621348640%_
                                                         (lambda (_%$%g348622348637%_)
                                                           (let ()
                                                             (declare
                                                               (not safe))
                                                             (gx#raise-syntax-error
                                                              '#f
                                                              '"Bad syntax; invalid match target"
                                                              _%$%g348622348637%_))))
                                                        (_%$%g348620348750%_
                                                         (lambda (_%$%g348622348643%_)
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-pair? _%$%g348622348643%_))
                       (let ((_%$%e348624348645%_
                              (let ()
                                (##fast-call gx#stx-e _%$%g348622348643%_))))
                         (let ((_%$%hd348625348648%_
                                (##car _%$%e348624348645%_))
                               (_%$%tl348626348650%_
                                (##cdr _%$%e348624348645%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair/null?
                                  _%$%tl348626348650%_))
                               (let ((_g351356_
                                      (let ()
                                        (##fast-call
                                         gx#syntax-split-splice
                                         _%$%tl348626348650%_
                                         '0))))
                                 (begin
                                   #!void
                                   (let ((_%$%target348627348653%_
                                          (##values-ref _g351356_ 0))
                                         (_%$%tl348629348655%_
                                          (##values-ref _g351356_ 1)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl348629348655%_))
                                         (letrec ((_%$%loop348630348658%_
                                                   (lambda (_%$%hd348628348661%_
                                                            _%$%clause348634348663%_)
                                                     (if (let ()
                                                           (##fast-call
                                                            gx#stx-pair?
                                                            _%$%hd348628348661%_))
                                                         (let ((_%$%e348631348665%_
                                                                (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-e _%$%hd348628348661%_))))
                   (let ((_%$%lp-hd348632348668%_ (##car _%$%e348631348665%_))
                         (_%$%lp-tl348633348670%_ (##cdr _%$%e348631348665%_)))
                     (let ((__tmp351357
                            (cons _%$%lp-hd348632348668%_
                                  _%$%clause348634348663%_)))
                       (declare (not safe))
                       (_%$%loop348630348658%_
                        _%$%lp-tl348633348670%_
                        __tmp351357))))
                 (let* ((_%$%clause348635348673%_
                         (reverse _%$%clause348634348663%_))
                        (_%clauses348748%_
                         (map (lambda (_%clause348689%_)
                                (let* ((_%$%g348691348702%_
                                        (lambda (_%$%g348692348699%_)
                                          (let ()
                                            (declare (not safe))
                                            (gx#raise-syntax-error
                                             '#f
                                             '"Bad syntax; invalid match target"
                                             _%$%g348692348699%_))))
                                       (_%$%g348690348738%_
                                        (lambda (_%$%g348692348705%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%g348692348705%_))
                                              (let ((_%$%e348695348707%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%g348692348705%_))))
                                                (let ((_%$%hd348696348710%_
                                                       (##car _%$%e348695348707%_))
                                                      (_%$%tl348697348712%_
                                                       (##cdr _%$%e348695348707%_)))
                                                  (let* ((_%self348728%_
                                                          (list-ref
                                                           _%$%hd348696348710%_
                                                           _%self-index347678%_))
                                                         (_%receiver348733%_
                                                          (let ((_%$e348730%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (gxc#apply-extract-receiver
                          (cons (let ()
                                  (##fast-call
                                   gx#datum->syntax__0
                                   '#f
                                   '%#begin))
                                _%$%tl348697348712%_))))
                    (if _%$e348730%_ _%$e348730%_ _%self348728%_)))
                 (_%body348735%_
                  (let ()
                    (declare (not safe))
                    (_%specialize-body345198%_
                     _%$%tl348697348712%_
                     _%receiver348733%_
                     _%$klass348368%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons _%$%hd348696348710%_
                                                          _%body348735%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%g348691348702%_
                                                 _%$%g348692348705%_))))))
                                  (declare (not safe))
                                  (_%$%g348690348738%_ _%clause348689%_)))
                              (let ((__tmp351358
                                     (lambda (_%$%g348740348743%_
                                              _%$%g348741348745%_)
                                       (cons _%$%g348740348743%_
                                             _%$%g348741348745%_))))
                                (##fast-call
                                 foldr__0
                                 __tmp351358
                                 '()
                                 _%$%clause348635348673%_))))
                        (__tmp351359 (cons '%#case-lambda _%clauses348748%_)))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp351359
                    _%$%hd348012348074%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop348630348658%_
                                              _%$%target348627348653%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g348621348640%_
                                            _%$%g348622348643%_))))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g348621348640%_ _%$%g348622348643%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g348621348640%_ _%$%g348622348643%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g348620348750%_
                                                    _%$%hd348012348074%_)))
                                                (_%specializer-impl348755%_
                                                 (let ((__tmp351360
                                                        (cons '%#let-values
                                                              (cons (cons (cons (cons _%$%hd347226347299%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                              '())
                                        (cons (cons '%#let-values
                                                    (cons (cons (cons (cons _%$%hd347244347347%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                    '())
                              (cons (let ((__tmp351361
                                           (cons '%#let-values
                                                 (cons (cons (cons (cons _%$%hd348006348058%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                 '())
                           (cons _%specializer-lambda-expr348619%_ '()))
                     '())
               (cons _%specializer-case-lambda-expr348753%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      (declare (not safe))
                                      (_%wrap-rich-lambda345103%_ __tmp351361))
                                    '()))
                        '())
                  (cons _%$%hd347250347363%_ '())))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              '()))
                                  '())
                            (cons _%$%hd347253347371%_ '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    gxc#xform-wrap-source
                                                    __tmp351360
                                                    _%stx345100%_)))
                                                (_%specializer-impl348757%_
                                                 (let ((__tmp351362
                                                        (let ()
                                                          (declare (not safe))
                                                          (_%wrap-rich-lambda345103%_
                                                           _%specializer-impl348755%_))))
                                                   (declare (not safe))
                                                   (_%generate-specializer-impl345199%_
                                                    _%$klass348368%_
                                                    _%$method-table348370%_
                                                    _%methods-bind348464%_
                                                    _%slots-bind348555%_
                                                    __tmp351362))))
                                           (let ((__tmp351364
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%$%g345112345174%_)))
                                                 (__tmp351363
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%specializer-id348366%_))))
                                             (declare (not safe))
                                             (gxc#verbose
                                              '"generate method specializer "
                                              __tmp351364
                                              '" => "
                                              __tmp351363))
                                           (let ()
                                             (declare (not safe))
                                             (_%generate-specializer-def345106%_
                                              _%$%g345112345174%_
                                              _%specializer-id348366%_
                                              _%specializer-impl348757%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g347988348018%_
                                      _%$%g347989348021%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g347988348018%_ _%$%g347989348021%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g347988348018%_ _%$%g347989348021%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g347988348018%_ _%$%g347989348021%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g347988348018%_
                                                      _%$%g347989348021%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g347988348018%_
                                                  _%$%g347989348021%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g347988348018%_
                                          _%$%g347989348021%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g347988348018%_ _%$%g347989348021%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g347988348018%_ _%$%g347989348021%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g347988348018%_ _%$%g347989348021%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g347988348018%_
                                                  _%$%g347989348021%_))))))
                                   (declare (not safe))
                                   (_%$%g347987348760%_ _%rich-main347680%_))
                                 _%stx345100%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g347420347482%_ _%$%g347421347485%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (let ()
                                             (declare (not safe))
                                             (_%$%loop347469347604%_
                                              _%$%target347466347591%_
                                              '())))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g347420347482%_
                                            _%$%g347421347485%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g347420347482%_
                                    _%$%g347421347485%_))))))
                       (let ()
                         (declare (not safe))
                         (_%$%g347420347482%_ _%$%g347421347485%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g347420347482%_ _%$%g347421347485%_)))
               (let ()
                 (declare (not safe))
                 (_%$%g347420347482%_ _%$%g347421347485%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g347420347482%_
                                                  _%$%g347421347485%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g347420347482%_
                                              _%$%g347421347485%_)))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g347420347482%_
                                          _%$%g347421347485%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g347420347482%_ _%$%g347421347485%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g347420347482%_ _%$%g347421347485%_)))
                   (let ()
                     (declare (not safe))
                     (_%$%g347420347482%_ _%$%g347421347485%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g347420347482%_
                                                      _%$%g347421347485%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g347420347482%_
                                                  _%$%g347421347485%_)))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%g347420347482%_
                                              _%$%g347421347485%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g347420347482%_
                                      _%$%g347421347485%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%g347420347482%_ _%$%g347421347485%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g347420347482%_ _%$%g347421347485%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g347420347482%_ _%$%g347421347485%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%g347420347482%_
                                                      _%$%g347421347485%_)))
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g347420347482%_
                                                  _%$%g347421347485%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g347420347482%_
                                          _%$%g347421347485%_)))))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g347420347482%_ _%$%g347421347485%_)))
                           (let ()
                             (declare (not safe))
                             (_%$%g347420347482%_ _%$%g347421347485%_)))
                       (let ()
                         (declare (not safe))
                         (_%$%g347420347482%_ _%$%g347421347485%_)))))
               (let ()
                 (declare (not safe))
                 (_%$%g347420347482%_ _%$%g347421347485%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (let ()
                                                 (declare (not safe))
                                                 (_%$%g347420347482%_
                                                  _%$%g347421347485%_)))))
                                       (let ()
                                         (declare (not safe))
                                         (_%$%g347420347482%_
                                          _%$%g347421347485%_)))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%g347420347482%_
                                      _%$%g347421347485%_)))
                               (let ()
                                 (declare (not safe))
                                 (_%$%g347420347482%_ _%$%g347421347485%_)))))
                       (let ()
                         (declare (not safe))
                         (_%$%g347420347482%_ _%$%g347421347485%_)))))
                (__tmp351365
                 (let ()
                   (##fast-call gxc#keyword-entry-body _%$%hd347250347363%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (declare (not safe))
                                                   (_%$%g347419348764%_
                                                    __tmp351365))
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g347206347259%_
                                                    _%$%g347207347262%_)))))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g347206347259%_
                                            _%$%g347207347262%_)))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g347206347259%_
                                        _%$%g347207347262%_)))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g347206347259%_ _%$%g347207347262%_)))
                             (let ()
                               (declare (not safe))
                               (_%$%g347206347259%_ _%$%g347207347262%_)))))
                     (let ()
                       (declare (not safe))
                       (_%$%g347206347259%_ _%$%g347207347262%_)))
                 (let ()
                   (declare (not safe))
                   (_%$%g347206347259%_ _%$%g347207347262%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g347206347259%_
                                                        _%$%g347207347262%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g347206347259%_
                                                _%$%g347207347262%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g347206347259%_
                                            _%$%g347207347262%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g347206347259%_
                                    _%$%g347207347262%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g347206347259%_ _%$%g347207347262%_)))))
                 (let ()
                   (declare (not safe))
                   (_%$%g347206347259%_ _%$%g347207347262%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (let ()
                                                   (declare (not safe))
                                                   (_%$%g347206347259%_
                                                    _%$%g347207347262%_)))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g347206347259%_
                                                _%$%g347207347262%_)))
                                         (let ()
                                           (declare (not safe))
                                           (_%$%g347206347259%_
                                            _%$%g347207347262%_)))))
                                 (let ()
                                   (declare (not safe))
                                   (_%$%g347206347259%_
                                    _%$%g347207347262%_)))))
                         (let ()
                           (declare (not safe))
                           (_%$%g347206347259%_ _%$%g347207347262%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g347206347259%_ _%$%g347207347262%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g347206347259%_
                                                        _%$%g347207347262%_)))))
                                             (let ()
                                               (declare (not safe))
                                               (_%$%g347206347259%_
                                                _%$%g347207347262%_)))))
                                     (let ()
                                       (declare (not safe))
                                       (_%$%g347206347259%_
                                        _%$%g347207347262%_)))))
                             (let ()
                               (declare (not safe))
                               (_%$%g347206347259%_ _%$%g347207347262%_)))
                         (let ()
                           (declare (not safe))
                           (_%$%g347206347259%_ _%$%g347207347262%_)))
                     (let ()
                       (declare (not safe))
                       (_%$%g347206347259%_ _%$%g347207347262%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (let ()
                                                       (declare (not safe))
                                                       (_%$%g347206347259%_
                                                        _%$%g347207347262%_))))))
                                         (declare (not safe))
                                         (_%$%g347205348767%_
                                          _%rich-body345193%_))
                                       _%stx345100%_))))))))
                (_%__kont349994349995%_ (lambda () _%stx345100%_)))
            (let ((_%__match350023350024%_
                   (lambda (_%$%e345113345141%_
                            _%$%hd345114345144%_
                            _%$%tl345115345146%_
                            _%$%e345116345149%_
                            _%$%hd345117345152%_
                            _%$%tl345118345154%_
                            _%$%e345119345157%_
                            _%$%hd345120345160%_
                            _%$%tl345121345162%_
                            _%$%e345122345165%_
                            _%$%hd345123345168%_
                            _%$%tl345124345170%_)
                     (let ((_%$%g345111345173%_ _%$%hd345123345168%_)
                           (_%$%g345112345174%_ _%$%hd345120345160%_))
                       (if (let ((__tmp351366
                                  (let ()
                                    (##fast-call
                                     gxc#identifier-symbol
                                     _%$%g345112345174%_))))
                             (##fast-call
                              gxc#optimizer-top-level-method?
                              __tmp351366))
                           (_%__kont349992349993%_
                            _%$%g345111345173%_
                            _%$%g345112345174%_)
                           (_%__kont349994349995%_))))))
              (if (let () (##fast-call gx#stx-pair? _%__stx349990349991%_))
                  (let ((_%$%e345113345141%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx349990349991%_))))
                    (let ((_%$%tl345115345146%_ (##cdr _%$%e345113345141%_))
                          (_%$%hd345114345144%_ (##car _%$%e345113345141%_)))
                      (if (let ()
                            (##fast-call gx#stx-pair? _%$%tl345115345146%_))
                          (let ((_%$%e345116345149%_
                                 (let ()
                                   (##fast-call
                                    gx#stx-e
                                    _%$%tl345115345146%_))))
                            (let ((_%$%tl345118345154%_
                                   (##cdr _%$%e345116345149%_))
                                  (_%$%hd345117345152%_
                                   (##car _%$%e345116345149%_)))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%hd345117345152%_))
                                  (let ((_%$%e345119345157%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%hd345117345152%_))))
                                    (let ((_%$%tl345121345162%_
                                           (##cdr _%$%e345119345157%_))
                                          (_%$%hd345120345160%_
                                           (##car _%$%e345119345157%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-null?
                                             _%$%tl345121345162%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl345118345154%_))
                                              (let ((_%$%e345122345165%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl345118345154%_))))
                                                (let ((_%$%tl345124345170%_
                                                       (##cdr _%$%e345122345165%_))
                                                      (_%$%hd345123345168%_
                                                       (##car _%$%e345122345165%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl345124345170%_))
                                                      (_%__match350023350024%_
                                                       _%$%e345113345141%_
                                                       _%$%hd345114345144%_
                                                       _%$%tl345115345146%_
                                                       _%$%e345116345149%_
                                                       _%$%hd345117345152%_
                                                       _%$%tl345118345154%_
                                                       _%$%e345119345157%_
                                                       _%$%hd345120345160%_
                                                       _%$%tl345121345162%_
                                                       _%$%e345122345165%_
                                                       _%$%hd345123345168%_
                                                       _%$%tl345124345170%_)
                                                      (_%__kont349994349995%_))))
                                              (_%__kont349994349995%_))
                                          (_%__kont349994349995%_))))
                                  (_%__kont349994349995%_))))
                          (_%__kont349994349995%_))))
                  (_%__kont349994349995%_))))))))
  (define gxc#extract-receiver-begin-annotation%
    (lambda (_%self344952%_ _%stx344953%_)
      (let* ((_%__stx350026350027%_ _%stx344953%_)
             (_%$%g344956344989%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx350026350027%_)))))
        (let ((_%__kont350028350029%_
               (lambda (_%$%g344958345079%_) _%$%g344958345079%_))
              (_%__kont350030350031%_
               (lambda (_%$%g344974345018%_ _%$%g344975345019%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self344952%_
                    _%$%g344974345018%_)))))
          (let ((_%__match350081350082%_
                 (lambda (_%$%e344976344994%_
                          _%$%hd344977344997%_
                          _%$%tl344978344999%_
                          _%$%e344979345002%_
                          _%$%hd344980345005%_
                          _%$%tl344981345007%_)
                   (if (let () (##fast-call gx#stx-pair? _%$%tl344981345007%_))
                       (let ((_%$%e344982345010%_
                              (let ()
                                (##fast-call gx#stx-e _%$%tl344981345007%_))))
                         (let ((_%$%tl344984345015%_
                                (##cdr _%$%e344982345010%_))
                               (_%$%hd344983345013%_
                                (##car _%$%e344982345010%_)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-null?
                                  _%$%tl344984345015%_))
                               (_%__kont350030350031%_
                                _%$%hd344983345013%_
                                _%$%hd344980345005%_)
                               (let ()
                                 (declare (not safe))
                                 (_%$%g344956344989%_)))))
                       (let () (declare (not safe)) (_%$%g344956344989%_))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx350026350027%_))
                (let ((_%$%e344959345039%_
                       (let () (##fast-call gx#stx-e _%__stx350026350027%_))))
                  (let ((_%$%tl344961345044%_ (##cdr _%$%e344959345039%_))
                        (_%$%hd344960345042%_ (##car _%$%e344959345039%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl344961345044%_))
                        (let ((_%$%e344962345047%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl344961345044%_))))
                          (let ((_%$%tl344964345052%_
                                 (##cdr _%$%e344962345047%_))
                                (_%$%hd344963345050%_
                                 (##car _%$%e344962345047%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd344963345050%_))
                                (let ((_%$%e344965345055%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd344963345050%_))))
                                  (let ((_%$%tl344967345060%_
                                         (##cdr _%$%e344965345055%_))
                                        (_%$%hd344966345058%_
                                         (##car _%$%e344965345055%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd344966345058%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@receiver
                                               _%$%hd344966345058%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl344967345060%_))
                                                (let ((_%$%e344968345063%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl344967345060%_))))
                                                  (let ((_%$%tl344970345068%_
                                                         (##cdr _%$%e344968345063%_))
                                                        (_%$%hd344969345066%_
                                                         (##car _%$%e344968345063%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl344970345068%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl344964345052%_))
                                                            (let ((_%$%e344971345071%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl344964345052%_))))
                      (let ((_%$%tl344973345076%_ (##cdr _%$%e344971345071%_))
                            (_%$%hd344972345074%_ (##car _%$%e344971345071%_)))
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl344973345076%_))
                            (_%__kont350028350029%_ _%$%hd344969345066%_)
                            (let ()
                              (declare (not safe))
                              (_%$%g344956344989%_)))))
                    (let () (declare (not safe)) (_%$%g344956344989%_)))
                (_%__match350081350082%_
                 _%$%e344959345039%_
                 _%$%hd344960345042%_
                 _%$%tl344961345044%_
                 _%$%e344962345047%_
                 _%$%hd344963345050%_
                 _%$%tl344964345052%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__match350081350082%_
                                                 _%$%e344959345039%_
                                                 _%$%hd344960345042%_
                                                 _%$%tl344961345044%_
                                                 _%$%e344962345047%_
                                                 _%$%hd344963345050%_
                                                 _%$%tl344964345052%_))
                                            (_%__match350081350082%_
                                             _%$%e344959345039%_
                                             _%$%hd344960345042%_
                                             _%$%tl344961345044%_
                                             _%$%e344962345047%_
                                             _%$%hd344963345050%_
                                             _%$%tl344964345052%_))
                                        (_%__match350081350082%_
                                         _%$%e344959345039%_
                                         _%$%hd344960345042%_
                                         _%$%tl344961345044%_
                                         _%$%e344962345047%_
                                         _%$%hd344963345050%_
                                         _%$%tl344964345052%_))))
                                (_%__match350081350082%_
                                 _%$%e344959345039%_
                                 _%$%hd344960345042%_
                                 _%$%tl344961345044%_
                                 _%$%e344962345047%_
                                 _%$%hd344963345050%_
                                 _%$%tl344964345052%_))))
                        (let () (declare (not safe)) (_%$%g344956344989%_)))))
                (let () (declare (not safe)) (_%$%g344956344989%_))))))))
  (define gxc#extract-receiver-if%
    (lambda (_%self344868%_ _%stx344869%_)
      (let* ((_%$%g344871344892%_
              (lambda (_%$%g344872344889%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g344872344889%_))))
             (_%$%g344870344949%_
              (lambda (_%$%g344872344895%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g344872344895%_))
                    (let ((_%$%e344876344897%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g344872344895%_))))
                      (let ((_%$%hd344877344900%_ (##car _%$%e344876344897%_))
                            (_%$%tl344878344902%_ (##cdr _%$%e344876344897%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl344878344902%_))
                            (let ((_%$%e344879344905%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl344878344902%_))))
                              (let ((_%$%hd344880344908%_
                                     (##car _%$%e344879344905%_))
                                    (_%$%tl344881344910%_
                                     (##cdr _%$%e344879344905%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl344881344910%_))
                                    (let ((_%$%e344882344913%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl344881344910%_))))
                                      (let ((_%$%hd344883344916%_
                                             (##car _%$%e344882344913%_))
                                            (_%$%tl344884344918%_
                                             (##cdr _%$%e344882344913%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl344884344918%_))
                                            (let ((_%$%e344885344921%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl344884344918%_))))
                                              (let ((_%$%hd344886344924%_
                                                     (##car _%$%e344885344921%_))
                                                    (_%$%tl344887344926%_
                                                     (##cdr _%$%e344885344921%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl344887344926%_))
                                                    (let ()
                                                      (##fast-call
                                                       gxc#compile-e__1
                                                       _%self344868%_
                                                       _%$%hd344883344916%_))
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g344871344892%_
                                                       _%$%g344872344895%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g344871344892%_
                                               _%$%g344872344895%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g344871344892%_
                                       _%$%g344872344895%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g344871344892%_ _%$%g344872344895%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g344871344892%_ _%$%g344872344895%_))))))
        (declare (not safe))
        (_%$%g344870344949%_ _%stx344869%_))))
  (define gxc#__collect-object-refs-call%
    (lambda (_%self343530%_ _%stx343531%_)
      (let* ((_%self343540%_ _%self343530%_)
             (_%__stx350092350093%_ _%stx343531%_)
             (_%$%g343558343780%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx350092350093%_)))))
        (let ((_%__kont350094350095%_
               (lambda (_%$%g343560344771%_
                        _%$%g343561344772%_
                        _%$%g343562344773%_
                        _%$%g343563344774%_)
                 (let* ((_%h344814%_
                         (##unchecked-structure-ref _%self343540%_ '2 '#f '#f))
                        (_%key344817%_
                         (let () (##fast-call gx#stx-e _%$%g343561344772%_)))
                        (_%value344820%_ '#t)
                        (_%key344842%_
                         (let ((_%owner344834%_ _%h344814%_)
                               (_%candidate344836%_ _%key344817%_))
                           _%candidate344836%_))
                        (_%value344852%_
                         (let ((_%owner344844%_ _%h344814%_)
                               (_%candidate344846%_ _%value344820%_))
                           _%candidate344846%_)))
                   (##fast-call
                    __hash-put!
                    _%h344814%_
                    _%key344842%_
                    _%value344852%_))
                 (for-each
                  (lambda (_%$%g344853344855%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self343540%_
                       _%$%g344853344855%_)))
                  (let ((__tmp351367
                         (lambda (_%$%g344857344860%_ _%$%g344858344862%_)
                           (cons _%$%g344857344860%_ _%$%g344858344862%_))))
                    (##fast-call
                     foldr__0
                     __tmp351367
                     '()
                     _%$%g343560344771%_)))))
              (_%__kont350098350099%_
               (lambda (_%$%g343603344562%_
                        _%$%g343604344563%_
                        _%$%g343605344564%_
                        _%$%g343606344565%_
                        _%$%g343607344566%_)
                 (let* ((_%h344613%_
                         (##unchecked-structure-ref _%self343540%_ '2 '#f '#f))
                        (_%key344616%_
                         (let () (##fast-call gx#stx-e _%$%g343604344563%_)))
                        (_%value344619%_ '#t)
                        (_%key344641%_
                         (let ((_%owner344633%_ _%h344613%_)
                               (_%candidate344635%_ _%key344616%_))
                           _%candidate344635%_))
                        (_%value344651%_
                         (let ((_%owner344643%_ _%h344613%_)
                               (_%candidate344645%_ _%value344619%_))
                           _%candidate344645%_)))
                   (##fast-call
                    __hash-put!
                    _%h344613%_
                    _%key344641%_
                    _%value344651%_))
                 (for-each
                  (lambda (_%$%g344652344654%_)
                    (let ()
                      (##fast-call
                       gxc#compile-e__1
                       _%self343540%_
                       _%$%g344652344654%_)))
                  (let ((__tmp351368
                         (lambda (_%$%g344656344659%_ _%$%g344657344661%_)
                           (cons _%$%g344656344659%_ _%$%g344657344661%_))))
                    (##fast-call
                     foldr__0
                     __tmp351368
                     '()
                     _%$%g343603344562%_)))))
              (_%__kont350102350103%_
               (lambda (_%$%g343656344351%_
                        _%$%g343657344352%_
                        _%$%g343658344353%_)
                 (let* ((_%h344391%_
                         (##unchecked-structure-ref _%self343540%_ '3 '#f '#f))
                        (_%key344394%_
                         (let () (##fast-call gx#stx-e _%$%g343656344351%_)))
                        (_%value344397%_ '#t)
                        (_%key344419%_
                         (let ((_%owner344411%_ _%h344391%_)
                               (_%candidate344413%_ _%key344394%_))
                           _%candidate344413%_))
                        (_%value344429%_
                         (let ((_%owner344421%_ _%h344391%_)
                               (_%candidate344423%_ _%value344397%_))
                           _%candidate344423%_)))
                   (##fast-call
                    __hash-put!
                    _%h344391%_
                    _%key344419%_
                    _%value344429%_))))
              (_%__kont350104350105%_
               (lambda (_%$%g343689344182%_
                        _%$%g343690344183%_
                        _%$%g343691344184%_
                        _%$%g343692344185%_)
                 (let* ((_%h344226%_
                         (##unchecked-structure-ref _%self343540%_ '3 '#f '#f))
                        (_%key344229%_
                         (let () (##fast-call gx#stx-e _%$%g343690344183%_)))
                        (_%value344232%_ '#t)
                        (_%key344254%_
                         (let ((_%owner344246%_ _%h344226%_)
                               (_%candidate344248%_ _%key344229%_))
                           _%candidate344248%_))
                        (_%value344264%_
                         (let ((_%owner344256%_ _%h344226%_)
                               (_%candidate344258%_ _%value344232%_))
                           _%candidate344258%_)))
                   (##fast-call
                    __hash-put!
                    _%h344226%_
                    _%key344254%_
                    _%value344264%_))
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self343540%_
                    _%$%g343689344182%_))))
              (_%__kont350106350107%_
               (lambda (_%$%g343726344006%_ _%$%g343727344007%_)
                 (let* ((_%accessor344029%_
                         (let ((__tmp351369
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g343727344007%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp351369)))
                        (_%klass344031%_
                         (let ((__tmp351370
                                (##structure-ref
                                 _%accessor344029%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx343531%_
                            __tmp351370)))
                        (_%slot344036%_
                         (##structure-ref
                          _%accessor344029%_
                          '3
                          gxc#!accessor::t
                          '#f)))
                   (if (if (##structure-ref
                            _%accessor344029%_
                            '4
                            gxc#!accessor::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass344031%_
                                  _%slot344036%_))
                               (##unchecked-structure-ref
                                _%klass344031%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h344049%_
                               (##unchecked-structure-ref
                                _%self343540%_
                                '3
                                '#f
                                '#f))
                              (_%key344052%_
                               (##structure-ref
                                _%accessor344029%_
                                '3
                                gxc#!accessor::t
                                '#f))
                              (_%value344055%_ '#t)
                              (_%key344077%_
                               (let ((_%owner344069%_ _%h344049%_)
                                     (_%candidate344071%_ _%key344052%_))
                                 _%candidate344071%_))
                              (_%value344087%_
                               (let ((_%owner344079%_ _%h344049%_)
                                     (_%candidate344081%_ _%value344055%_))
                                 _%candidate344081%_)))
                         (##fast-call
                          __hash-put!
                          _%h344049%_
                          _%key344077%_
                          _%value344087%_))))))
              (_%__kont350108350109%_
               (lambda (_%$%g343749343856%_
                        _%$%g343750343857%_
                        _%$%g343751343858%_)
                 (let* ((_%mutator343885%_
                         (let ((__tmp351371
                                (let ()
                                  (##fast-call
                                   gxc#identifier-symbol
                                   _%$%g343751343858%_))))
                           (##fast-call
                            gxc#optimizer-resolve-type
                            __tmp351371)))
                        (_%klass343887%_
                         (let ((__tmp351372
                                (##structure-ref
                                 _%mutator343885%_
                                 '1
                                 gxc#!type::t
                                 '#f)))
                           (##fast-call
                            gxc#optimizer-resolve-class
                            _%stx343531%_
                            __tmp351372)))
                        (_%slot343892%_
                         (##structure-ref
                          _%mutator343885%_
                          '3
                          gxc#!mutator::t
                          '#f)))
                   (if (if (##structure-ref
                            _%mutator343885%_
                            '4
                            gxc#!mutator::t
                            '#f)
                           '#f
                           (or (let ()
                                 (##fast-call
                                  gxc#!class-struct-slot?
                                  _%klass343887%_
                                  _%slot343892%_))
                               (##unchecked-structure-ref
                                _%klass343887%_
                                '8
                                '#f
                                '#f)))
                       '#!void
                       (let* ((_%h343905%_
                               (##unchecked-structure-ref
                                _%self343540%_
                                '3
                                '#f
                                '#f))
                              (_%key343908%_ _%slot343892%_)
                              (_%value343911%_ '#t)
                              (_%key343933%_
                               (let ((_%owner343925%_ _%h343905%_)
                                     (_%candidate343927%_ _%key343908%_))
                                 _%candidate343927%_))
                              (_%value343943%_
                               (let ((_%owner343935%_ _%h343905%_)
                                     (_%candidate343937%_ _%value343911%_))
                                 _%candidate343937%_)))
                         (##fast-call
                          __hash-put!
                          _%h343905%_
                          _%key343933%_
                          _%value343943%_)))
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self343540%_
                      _%$%g343749343856%_)))))
              (_%__kont350110350111%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#apply-operands
                    _%self343540%_
                    _%stx343531%_)))))
          (let* ((_%__match350591350592%_
                  (lambda (_%$%e343752343792%_
                           _%$%hd343753343795%_
                           _%$%tl343754343797%_
                           _%$%e343755343800%_
                           _%$%hd343756343803%_
                           _%$%tl343757343805%_
                           _%$%e343758343808%_
                           _%$%hd343759343811%_
                           _%$%tl343760343813%_
                           _%$%e343761343816%_
                           _%$%hd343762343819%_
                           _%$%tl343763343821%_
                           _%$%e343764343824%_
                           _%$%hd343765343827%_
                           _%$%tl343766343829%_
                           _%$%e343767343832%_
                           _%$%hd343768343835%_
                           _%$%tl343769343837%_
                           _%$%e343770343840%_
                           _%$%hd343771343843%_
                           _%$%tl343772343845%_
                           _%$%e343773343848%_
                           _%$%hd343774343851%_
                           _%$%tl343775343853%_)
                    (let ((_%$%g343749343856%_ _%$%hd343774343851%_)
                          (_%$%g343750343857%_ _%$%hd343771343843%_)
                          (_%$%g343751343858%_ _%$%hd343762343819%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp351373
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g343751343858%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp351373))
                                'gxc#!mutator::t)
                               (let ((__tmp351374
                                      (##unchecked-structure-ref
                                       _%self343540%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g343750343857%_
                                  __tmp351374)))
                          (_%__kont350108350109%_
                           _%$%g343749343856%_
                           _%$%g343750343857%_
                           _%$%g343751343858%_)
                          (_%__kont350110350111%_)))))
                 (_%__match350589350590%_
                  (lambda (_%$%e343752343792%_
                           _%$%hd343753343795%_
                           _%$%tl343754343797%_
                           _%$%e343755343800%_
                           _%$%hd343756343803%_
                           _%$%tl343757343805%_
                           _%$%e343758343808%_
                           _%$%hd343759343811%_
                           _%$%tl343760343813%_
                           _%$%e343761343816%_
                           _%$%hd343762343819%_
                           _%$%tl343763343821%_
                           _%$%e343764343824%_
                           _%$%hd343765343827%_
                           _%$%tl343766343829%_
                           _%$%e343767343832%_
                           _%$%hd343768343835%_
                           _%$%tl343769343837%_
                           _%$%e343770343840%_
                           _%$%hd343771343843%_
                           _%$%tl343772343845%_
                           _%$%e343773343848%_
                           _%$%hd343774343851%_
                           _%$%tl343775343853%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl343775343853%_))
                        (_%__match350591350592%_
                         _%$%e343752343792%_
                         _%$%hd343753343795%_
                         _%$%tl343754343797%_
                         _%$%e343755343800%_
                         _%$%hd343756343803%_
                         _%$%tl343757343805%_
                         _%$%e343758343808%_
                         _%$%hd343759343811%_
                         _%$%tl343760343813%_
                         _%$%e343761343816%_
                         _%$%hd343762343819%_
                         _%$%tl343763343821%_
                         _%$%e343764343824%_
                         _%$%hd343765343827%_
                         _%$%tl343766343829%_
                         _%$%e343767343832%_
                         _%$%hd343768343835%_
                         _%$%tl343769343837%_
                         _%$%e343770343840%_
                         _%$%hd343771343843%_
                         _%$%tl343772343845%_
                         _%$%e343773343848%_
                         _%$%hd343774343851%_
                         _%$%tl343775343853%_)
                        (_%__kont350110350111%_))))
                 (_%__match350583350584%_
                  (lambda (_%$%e343752343792%_
                           _%$%hd343753343795%_
                           _%$%tl343754343797%_
                           _%$%e343755343800%_
                           _%$%hd343756343803%_
                           _%$%tl343757343805%_
                           _%$%e343758343808%_
                           _%$%hd343759343811%_
                           _%$%tl343760343813%_
                           _%$%e343761343816%_
                           _%$%hd343762343819%_
                           _%$%tl343763343821%_
                           _%$%e343764343824%_
                           _%$%hd343765343827%_
                           _%$%tl343766343829%_
                           _%$%e343767343832%_
                           _%$%hd343768343835%_
                           _%$%tl343769343837%_
                           _%$%e343770343840%_
                           _%$%hd343771343843%_
                           _%$%tl343772343845%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl343766343829%_))
                        (let ((_%$%e343773343848%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl343766343829%_))))
                          (let ((_%$%tl343775343853%_
                                 (##cdr _%$%e343773343848%_))
                                (_%$%hd343774343851%_
                                 (##car _%$%e343773343848%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl343775343853%_))
                                (_%__match350591350592%_
                                 _%$%e343752343792%_
                                 _%$%hd343753343795%_
                                 _%$%tl343754343797%_
                                 _%$%e343755343800%_
                                 _%$%hd343756343803%_
                                 _%$%tl343757343805%_
                                 _%$%e343758343808%_
                                 _%$%hd343759343811%_
                                 _%$%tl343760343813%_
                                 _%$%e343761343816%_
                                 _%$%hd343762343819%_
                                 _%$%tl343763343821%_
                                 _%$%e343764343824%_
                                 _%$%hd343765343827%_
                                 _%$%tl343766343829%_
                                 _%$%e343767343832%_
                                 _%$%hd343768343835%_
                                 _%$%tl343769343837%_
                                 _%$%e343770343840%_
                                 _%$%hd343771343843%_
                                 _%$%tl343772343845%_
                                 _%$%e343773343848%_
                                 _%$%hd343774343851%_
                                 _%$%tl343775343853%_)
                                (_%__kont350110350111%_))))
                        (_%__kont350110350111%_))))
                 (_%__match350529350530%_
                  (lambda (_%$%e343728343950%_
                           _%$%hd343729343953%_
                           _%$%tl343730343955%_
                           _%$%e343731343958%_
                           _%$%hd343732343961%_
                           _%$%tl343733343963%_
                           _%$%e343734343966%_
                           _%$%hd343735343969%_
                           _%$%tl343736343971%_
                           _%$%e343737343974%_
                           _%$%hd343738343977%_
                           _%$%tl343739343979%_
                           _%$%e343740343982%_
                           _%$%hd343741343985%_
                           _%$%tl343742343987%_
                           _%$%e343743343990%_
                           _%$%hd343744343993%_
                           _%$%tl343745343995%_
                           _%$%e343746343998%_
                           _%$%hd343747344001%_
                           _%$%tl343748344003%_)
                    (let ((_%$%g343726344006%_ _%$%hd343747344001%_)
                          (_%$%g343727344007%_ _%$%hd343738343977%_))
                      (if (and (##structure-instance-of?
                                (let ((__tmp351375
                                       (let ()
                                         (##fast-call
                                          gxc#identifier-symbol
                                          _%$%g343727344007%_))))
                                  (##fast-call
                                   gxc#optimizer-resolve-type
                                   __tmp351375))
                                'gxc#!accessor::t)
                               (let ((__tmp351376
                                      (##unchecked-structure-ref
                                       _%self343540%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g343726344006%_
                                  __tmp351376)))
                          (_%__kont350106350107%_
                           _%$%g343726344006%_
                           _%$%g343727344007%_)
                          (_%__kont350110350111%_)))))
                 (_%__match350527350528%_
                  (lambda (_%$%e343728343950%_
                           _%$%hd343729343953%_
                           _%$%tl343730343955%_
                           _%$%e343731343958%_
                           _%$%hd343732343961%_
                           _%$%tl343733343963%_
                           _%$%e343734343966%_
                           _%$%hd343735343969%_
                           _%$%tl343736343971%_
                           _%$%e343737343974%_
                           _%$%hd343738343977%_
                           _%$%tl343739343979%_
                           _%$%e343740343982%_
                           _%$%hd343741343985%_
                           _%$%tl343742343987%_
                           _%$%e343743343990%_
                           _%$%hd343744343993%_
                           _%$%tl343745343995%_
                           _%$%e343746343998%_
                           _%$%hd343747344001%_
                           _%$%tl343748344003%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl343742343987%_))
                        (_%__match350529350530%_
                         _%$%e343728343950%_
                         _%$%hd343729343953%_
                         _%$%tl343730343955%_
                         _%$%e343731343958%_
                         _%$%hd343732343961%_
                         _%$%tl343733343963%_
                         _%$%e343734343966%_
                         _%$%hd343735343969%_
                         _%$%tl343736343971%_
                         _%$%e343737343974%_
                         _%$%hd343738343977%_
                         _%$%tl343739343979%_
                         _%$%e343740343982%_
                         _%$%hd343741343985%_
                         _%$%tl343742343987%_
                         _%$%e343743343990%_
                         _%$%hd343744343993%_
                         _%$%tl343745343995%_
                         _%$%e343746343998%_
                         _%$%hd343747344001%_
                         _%$%tl343748344003%_)
                        (_%__match350583350584%_
                         _%$%e343728343950%_
                         _%$%hd343729343953%_
                         _%$%tl343730343955%_
                         _%$%e343731343958%_
                         _%$%hd343732343961%_
                         _%$%tl343733343963%_
                         _%$%e343734343966%_
                         _%$%hd343735343969%_
                         _%$%tl343736343971%_
                         _%$%e343737343974%_
                         _%$%hd343738343977%_
                         _%$%tl343739343979%_
                         _%$%e343740343982%_
                         _%$%hd343741343985%_
                         _%$%tl343742343987%_
                         _%$%e343743343990%_
                         _%$%hd343744343993%_
                         _%$%tl343745343995%_
                         _%$%e343746343998%_
                         _%$%hd343747344001%_
                         _%$%tl343748344003%_))))
                 (_%__match350473350474%_
                  (lambda (_%$%e343693344094%_
                           _%$%hd343694344097%_
                           _%$%tl343695344099%_
                           _%$%e343696344102%_
                           _%$%hd343697344105%_
                           _%$%tl343698344107%_
                           _%$%e343699344110%_
                           _%$%hd343700344113%_
                           _%$%tl343701344115%_
                           _%$%e343702344118%_
                           _%$%hd343703344121%_
                           _%$%tl343704344123%_
                           _%$%e343705344126%_
                           _%$%hd343706344129%_
                           _%$%tl343707344131%_
                           _%$%e343708344134%_
                           _%$%hd343709344137%_
                           _%$%tl343710344139%_
                           _%$%e343711344142%_
                           _%$%hd343712344145%_
                           _%$%tl343713344147%_
                           _%$%e343714344150%_
                           _%$%hd343715344153%_
                           _%$%tl343716344155%_
                           _%$%e343717344158%_
                           _%$%hd343718344161%_
                           _%$%tl343719344163%_
                           _%$%e343720344166%_
                           _%$%hd343721344169%_
                           _%$%tl343722344171%_
                           _%$%e343723344174%_
                           _%$%hd343724344177%_
                           _%$%tl343725344179%_)
                    (let ((_%$%g343689344182%_ _%$%hd343724344177%_)
                          (_%$%g343690344183%_ _%$%hd343721344169%_)
                          (_%$%g343691344184%_ _%$%hd343712344145%_)
                          (_%$%g343692344185%_ _%$%hd343703344121%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g343692344185%_
                                      'slot-set!))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g343692344185%_
                                      'unchecked-slot-set!)))
                               (let ((__tmp351377
                                      (##unchecked-structure-ref
                                       _%self343540%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g343691344184%_
                                  __tmp351377)))
                          (_%__kont350104350105%_
                           _%$%g343689344182%_
                           _%$%g343690344183%_
                           _%$%g343691344184%_
                           _%$%g343692344185%_)
                          (_%__kont350110350111%_)))))
                 (_%__match350465350466%_
                  (lambda (_%$%e343693344094%_
                           _%$%hd343694344097%_
                           _%$%tl343695344099%_
                           _%$%e343696344102%_
                           _%$%hd343697344105%_
                           _%$%tl343698344107%_
                           _%$%e343699344110%_
                           _%$%hd343700344113%_
                           _%$%tl343701344115%_
                           _%$%e343702344118%_
                           _%$%hd343703344121%_
                           _%$%tl343704344123%_
                           _%$%e343705344126%_
                           _%$%hd343706344129%_
                           _%$%tl343707344131%_
                           _%$%e343708344134%_
                           _%$%hd343709344137%_
                           _%$%tl343710344139%_
                           _%$%e343711344142%_
                           _%$%hd343712344145%_
                           _%$%tl343713344147%_
                           _%$%e343714344150%_
                           _%$%hd343715344153%_
                           _%$%tl343716344155%_
                           _%$%e343717344158%_
                           _%$%hd343718344161%_
                           _%$%tl343719344163%_
                           _%$%e343720344166%_
                           _%$%hd343721344169%_
                           _%$%tl343722344171%_)
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl343716344155%_))
                        (let ((_%$%e343723344174%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl343716344155%_))))
                          (let ((_%$%tl343725344179%_
                                 (##cdr _%$%e343723344174%_))
                                (_%$%hd343724344177%_
                                 (##car _%$%e343723344174%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl343725344179%_))
                                (_%__match350473350474%_
                                 _%$%e343693344094%_
                                 _%$%hd343694344097%_
                                 _%$%tl343695344099%_
                                 _%$%e343696344102%_
                                 _%$%hd343697344105%_
                                 _%$%tl343698344107%_
                                 _%$%e343699344110%_
                                 _%$%hd343700344113%_
                                 _%$%tl343701344115%_
                                 _%$%e343702344118%_
                                 _%$%hd343703344121%_
                                 _%$%tl343704344123%_
                                 _%$%e343705344126%_
                                 _%$%hd343706344129%_
                                 _%$%tl343707344131%_
                                 _%$%e343708344134%_
                                 _%$%hd343709344137%_
                                 _%$%tl343710344139%_
                                 _%$%e343711344142%_
                                 _%$%hd343712344145%_
                                 _%$%tl343713344147%_
                                 _%$%e343714344150%_
                                 _%$%hd343715344153%_
                                 _%$%tl343716344155%_
                                 _%$%e343717344158%_
                                 _%$%hd343718344161%_
                                 _%$%tl343719344163%_
                                 _%$%e343720344166%_
                                 _%$%hd343721344169%_
                                 _%$%tl343722344171%_
                                 _%$%e343723344174%_
                                 _%$%hd343724344177%_
                                 _%$%tl343725344179%_)
                                (_%__kont350110350111%_))))
                        (_%__match350589350590%_
                         _%$%e343693344094%_
                         _%$%hd343694344097%_
                         _%$%tl343695344099%_
                         _%$%e343696344102%_
                         _%$%hd343697344105%_
                         _%$%tl343698344107%_
                         _%$%e343699344110%_
                         _%$%hd343700344113%_
                         _%$%tl343701344115%_
                         _%$%e343702344118%_
                         _%$%hd343703344121%_
                         _%$%tl343704344123%_
                         _%$%e343705344126%_
                         _%$%hd343706344129%_
                         _%$%tl343707344131%_
                         _%$%e343708344134%_
                         _%$%hd343709344137%_
                         _%$%tl343710344139%_
                         _%$%e343711344142%_
                         _%$%hd343712344145%_
                         _%$%tl343713344147%_
                         _%$%e343714344150%_
                         _%$%hd343715344153%_
                         _%$%tl343716344155%_))))
                 (_%__match350387350388%_
                  (lambda (_%$%e343659344271%_
                           _%$%hd343660344274%_
                           _%$%tl343661344276%_
                           _%$%e343662344279%_
                           _%$%hd343663344282%_
                           _%$%tl343664344284%_
                           _%$%e343665344287%_
                           _%$%hd343666344290%_
                           _%$%tl343667344292%_
                           _%$%e343668344295%_
                           _%$%hd343669344298%_
                           _%$%tl343670344300%_
                           _%$%e343671344303%_
                           _%$%hd343672344306%_
                           _%$%tl343673344308%_
                           _%$%e343674344311%_
                           _%$%hd343675344314%_
                           _%$%tl343676344316%_
                           _%$%e343677344319%_
                           _%$%hd343678344322%_
                           _%$%tl343679344324%_
                           _%$%e343680344327%_
                           _%$%hd343681344330%_
                           _%$%tl343682344332%_
                           _%$%e343683344335%_
                           _%$%hd343684344338%_
                           _%$%tl343685344340%_
                           _%$%e343686344343%_
                           _%$%hd343687344346%_
                           _%$%tl343688344348%_)
                    (let ((_%$%g343656344351%_ _%$%hd343687344346%_)
                          (_%$%g343657344352%_ _%$%hd343678344322%_)
                          (_%$%g343658344353%_ _%$%hd343669344298%_))
                      (if (and (or (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g343658344353%_
                                      'slot-ref))
                                   (let ()
                                     (##fast-call
                                      gxc#runtime-identifier=?
                                      _%$%g343658344353%_
                                      'unchecked-slot-ref)))
                               (let ((__tmp351378
                                      (##unchecked-structure-ref
                                       _%self343540%_
                                       '1
                                       '#f
                                       '#f)))
                                 (##fast-call
                                  gxc#compile-free-identifier=?
                                  _%$%g343657344352%_
                                  __tmp351378)))
                          (_%__kont350102350103%_
                           _%$%g343656344351%_
                           _%$%g343657344352%_
                           _%$%g343658344353%_)
                          (_%__match350591350592%_
                           _%$%e343659344271%_
                           _%$%hd343660344274%_
                           _%$%tl343661344276%_
                           _%$%e343662344279%_
                           _%$%hd343663344282%_
                           _%$%tl343664344284%_
                           _%$%e343665344287%_
                           _%$%hd343666344290%_
                           _%$%tl343667344292%_
                           _%$%e343668344295%_
                           _%$%hd343669344298%_
                           _%$%tl343670344300%_
                           _%$%e343671344303%_
                           _%$%hd343672344306%_
                           _%$%tl343673344308%_
                           _%$%e343674344311%_
                           _%$%hd343675344314%_
                           _%$%tl343676344316%_
                           _%$%e343677344319%_
                           _%$%hd343678344322%_
                           _%$%tl343679344324%_
                           _%$%e343680344327%_
                           _%$%hd343681344330%_
                           _%$%tl343682344332%_)))))
                 (_%__match350385350386%_
                  (lambda (_%$%e343659344271%_
                           _%$%hd343660344274%_
                           _%$%tl343661344276%_
                           _%$%e343662344279%_
                           _%$%hd343663344282%_
                           _%$%tl343664344284%_
                           _%$%e343665344287%_
                           _%$%hd343666344290%_
                           _%$%tl343667344292%_
                           _%$%e343668344295%_
                           _%$%hd343669344298%_
                           _%$%tl343670344300%_
                           _%$%e343671344303%_
                           _%$%hd343672344306%_
                           _%$%tl343673344308%_
                           _%$%e343674344311%_
                           _%$%hd343675344314%_
                           _%$%tl343676344316%_
                           _%$%e343677344319%_
                           _%$%hd343678344322%_
                           _%$%tl343679344324%_
                           _%$%e343680344327%_
                           _%$%hd343681344330%_
                           _%$%tl343682344332%_
                           _%$%e343683344335%_
                           _%$%hd343684344338%_
                           _%$%tl343685344340%_
                           _%$%e343686344343%_
                           _%$%hd343687344346%_
                           _%$%tl343688344348%_)
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl343682344332%_))
                        (_%__match350387350388%_
                         _%$%e343659344271%_
                         _%$%hd343660344274%_
                         _%$%tl343661344276%_
                         _%$%e343662344279%_
                         _%$%hd343663344282%_
                         _%$%tl343664344284%_
                         _%$%e343665344287%_
                         _%$%hd343666344290%_
                         _%$%tl343667344292%_
                         _%$%e343668344295%_
                         _%$%hd343669344298%_
                         _%$%tl343670344300%_
                         _%$%e343671344303%_
                         _%$%hd343672344306%_
                         _%$%tl343673344308%_
                         _%$%e343674344311%_
                         _%$%hd343675344314%_
                         _%$%tl343676344316%_
                         _%$%e343677344319%_
                         _%$%hd343678344322%_
                         _%$%tl343679344324%_
                         _%$%e343680344327%_
                         _%$%hd343681344330%_
                         _%$%tl343682344332%_
                         _%$%e343683344335%_
                         _%$%hd343684344338%_
                         _%$%tl343685344340%_
                         _%$%e343686344343%_
                         _%$%hd343687344346%_
                         _%$%tl343688344348%_)
                        (_%__match350465350466%_
                         _%$%e343659344271%_
                         _%$%hd343660344274%_
                         _%$%tl343661344276%_
                         _%$%e343662344279%_
                         _%$%hd343663344282%_
                         _%$%tl343664344284%_
                         _%$%e343665344287%_
                         _%$%hd343666344290%_
                         _%$%tl343667344292%_
                         _%$%e343668344295%_
                         _%$%hd343669344298%_
                         _%$%tl343670344300%_
                         _%$%e343671344303%_
                         _%$%hd343672344306%_
                         _%$%tl343673344308%_
                         _%$%e343674344311%_
                         _%$%hd343675344314%_
                         _%$%tl343676344316%_
                         _%$%e343677344319%_
                         _%$%hd343678344322%_
                         _%$%tl343679344324%_
                         _%$%e343680344327%_
                         _%$%hd343681344330%_
                         _%$%tl343682344332%_
                         _%$%e343683344335%_
                         _%$%hd343684344338%_
                         _%$%tl343685344340%_
                         _%$%e343686344343%_
                         _%$%hd343687344346%_
                         _%$%tl343688344348%_))))
                 (_%__match350375350376%_
                  (lambda (_%$%e343659344271%_
                           _%$%hd343660344274%_
                           _%$%tl343661344276%_
                           _%$%e343662344279%_
                           _%$%hd343663344282%_
                           _%$%tl343664344284%_
                           _%$%e343665344287%_
                           _%$%hd343666344290%_
                           _%$%tl343667344292%_
                           _%$%e343668344295%_
                           _%$%hd343669344298%_
                           _%$%tl343670344300%_
                           _%$%e343671344303%_
                           _%$%hd343672344306%_
                           _%$%tl343673344308%_
                           _%$%e343674344311%_
                           _%$%hd343675344314%_
                           _%$%tl343676344316%_
                           _%$%e343677344319%_
                           _%$%hd343678344322%_
                           _%$%tl343679344324%_
                           _%$%e343680344327%_
                           _%$%hd343681344330%_
                           _%$%tl343682344332%_
                           _%$%e343683344335%_
                           _%$%hd343684344338%_
                           _%$%tl343685344340%_)
                    (if (let ()
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd343684344338%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl343685344340%_))
                            (let ((_%$%e343686344343%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl343685344340%_))))
                              (let ((_%$%tl343688344348%_
                                     (##cdr _%$%e343686344343%_))
                                    (_%$%hd343687344346%_
                                     (##car _%$%e343686344343%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl343688344348%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl343682344332%_))
                                        (_%__match350387350388%_
                                         _%$%e343659344271%_
                                         _%$%hd343660344274%_
                                         _%$%tl343661344276%_
                                         _%$%e343662344279%_
                                         _%$%hd343663344282%_
                                         _%$%tl343664344284%_
                                         _%$%e343665344287%_
                                         _%$%hd343666344290%_
                                         _%$%tl343667344292%_
                                         _%$%e343668344295%_
                                         _%$%hd343669344298%_
                                         _%$%tl343670344300%_
                                         _%$%e343671344303%_
                                         _%$%hd343672344306%_
                                         _%$%tl343673344308%_
                                         _%$%e343674344311%_
                                         _%$%hd343675344314%_
                                         _%$%tl343676344316%_
                                         _%$%e343677344319%_
                                         _%$%hd343678344322%_
                                         _%$%tl343679344324%_
                                         _%$%e343680344327%_
                                         _%$%hd343681344330%_
                                         _%$%tl343682344332%_
                                         _%$%e343683344335%_
                                         _%$%hd343684344338%_
                                         _%$%tl343685344340%_
                                         _%$%e343686344343%_
                                         _%$%hd343687344346%_
                                         _%$%tl343688344348%_)
                                        (_%__match350465350466%_
                                         _%$%e343659344271%_
                                         _%$%hd343660344274%_
                                         _%$%tl343661344276%_
                                         _%$%e343662344279%_
                                         _%$%hd343663344282%_
                                         _%$%tl343664344284%_
                                         _%$%e343665344287%_
                                         _%$%hd343666344290%_
                                         _%$%tl343667344292%_
                                         _%$%e343668344295%_
                                         _%$%hd343669344298%_
                                         _%$%tl343670344300%_
                                         _%$%e343671344303%_
                                         _%$%hd343672344306%_
                                         _%$%tl343673344308%_
                                         _%$%e343674344311%_
                                         _%$%hd343675344314%_
                                         _%$%tl343676344316%_
                                         _%$%e343677344319%_
                                         _%$%hd343678344322%_
                                         _%$%tl343679344324%_
                                         _%$%e343680344327%_
                                         _%$%hd343681344330%_
                                         _%$%tl343682344332%_
                                         _%$%e343683344335%_
                                         _%$%hd343684344338%_
                                         _%$%tl343685344340%_
                                         _%$%e343686344343%_
                                         _%$%hd343687344346%_
                                         _%$%tl343688344348%_))
                                    (_%__match350589350590%_
                                     _%$%e343659344271%_
                                     _%$%hd343660344274%_
                                     _%$%tl343661344276%_
                                     _%$%e343662344279%_
                                     _%$%hd343663344282%_
                                     _%$%tl343664344284%_
                                     _%$%e343665344287%_
                                     _%$%hd343666344290%_
                                     _%$%tl343667344292%_
                                     _%$%e343668344295%_
                                     _%$%hd343669344298%_
                                     _%$%tl343670344300%_
                                     _%$%e343671344303%_
                                     _%$%hd343672344306%_
                                     _%$%tl343673344308%_
                                     _%$%e343674344311%_
                                     _%$%hd343675344314%_
                                     _%$%tl343676344316%_
                                     _%$%e343677344319%_
                                     _%$%hd343678344322%_
                                     _%$%tl343679344324%_
                                     _%$%e343680344327%_
                                     _%$%hd343681344330%_
                                     _%$%tl343682344332%_))))
                            (_%__match350589350590%_
                             _%$%e343659344271%_
                             _%$%hd343660344274%_
                             _%$%tl343661344276%_
                             _%$%e343662344279%_
                             _%$%hd343663344282%_
                             _%$%tl343664344284%_
                             _%$%e343665344287%_
                             _%$%hd343666344290%_
                             _%$%tl343667344292%_
                             _%$%e343668344295%_
                             _%$%hd343669344298%_
                             _%$%tl343670344300%_
                             _%$%e343671344303%_
                             _%$%hd343672344306%_
                             _%$%tl343673344308%_
                             _%$%e343674344311%_
                             _%$%hd343675344314%_
                             _%$%tl343676344316%_
                             _%$%e343677344319%_
                             _%$%hd343678344322%_
                             _%$%tl343679344324%_
                             _%$%e343680344327%_
                             _%$%hd343681344330%_
                             _%$%tl343682344332%_))
                        (_%__match350589350590%_
                         _%$%e343659344271%_
                         _%$%hd343660344274%_
                         _%$%tl343661344276%_
                         _%$%e343662344279%_
                         _%$%hd343663344282%_
                         _%$%tl343664344284%_
                         _%$%e343665344287%_
                         _%$%hd343666344290%_
                         _%$%tl343667344292%_
                         _%$%e343668344295%_
                         _%$%hd343669344298%_
                         _%$%tl343670344300%_
                         _%$%e343671344303%_
                         _%$%hd343672344306%_
                         _%$%tl343673344308%_
                         _%$%e343674344311%_
                         _%$%hd343675344314%_
                         _%$%tl343676344316%_
                         _%$%e343677344319%_
                         _%$%hd343678344322%_
                         _%$%tl343679344324%_
                         _%$%e343680344327%_
                         _%$%hd343681344330%_
                         _%$%tl343682344332%_))))
                 (_%__match350307350308%_
                  (lambda (_%$%e343608344436%_
                           _%$%hd343609344439%_
                           _%$%tl343610344441%_
                           _%$%e343611344444%_
                           _%$%hd343612344447%_
                           _%$%tl343613344449%_
                           _%$%e343614344452%_
                           _%$%hd343615344455%_
                           _%$%tl343616344457%_
                           _%$%e343617344460%_
                           _%$%hd343618344463%_
                           _%$%tl343619344465%_
                           _%$%e343620344468%_
                           _%$%hd343621344471%_
                           _%$%tl343622344473%_
                           _%$%e343623344476%_
                           _%$%hd343624344479%_
                           _%$%tl343625344481%_
                           _%$%e343626344484%_
                           _%$%hd343627344487%_
                           _%$%tl343628344489%_
                           _%$%e343629344492%_
                           _%$%hd343630344495%_
                           _%$%tl343631344497%_
                           _%$%e343632344500%_
                           _%$%hd343633344503%_
                           _%$%tl343634344505%_
                           _%$%e343635344508%_
                           _%$%hd343636344511%_
                           _%$%tl343637344513%_
                           _%$%e343638344516%_
                           _%$%hd343639344519%_
                           _%$%tl343640344521%_
                           _%$%e343641344524%_
                           _%$%hd343642344527%_
                           _%$%tl343643344529%_
                           _%$%e343644344532%_
                           _%$%hd343645344535%_
                           _%$%tl343646344537%_
                           _%__splice350100350101%_
                           _%$%target343647344540%_
                           _%$%tl343649344542%_)
                    (letrec ((_%$%loop343650344545%_
                              (lambda (_%$%hd343648344548%_
                                       _%$%args343654344550%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd343648344548%_))
                                    (let ((_%$%e343651344552%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd343648344548%_))))
                                      (let ((_%$%lp-tl343653344557%_
                                             (##cdr _%$%e343651344552%_))
                                            (_%$%lp-hd343652344555%_
                                             (##car _%$%e343651344552%_)))
                                        (let ((__tmp351379
                                               (cons _%$%lp-hd343652344555%_
                                                     _%$%args343654344550%_)))
                                          (declare (not safe))
                                          (_%$%loop343650344545%_
                                           _%$%lp-tl343653344557%_
                                           __tmp351379))))
                                    (let ((_%$%args343655344560%_
                                           (reverse _%$%args343654344550%_)))
                                      (let ((_%$%g343603344562%_
                                             _%$%args343655344560%_)
                                            (_%$%g343604344563%_
                                             _%$%hd343645344535%_)
                                            (_%$%g343605344564%_
                                             _%$%hd343636344511%_)
                                            (_%$%g343606344565%_
                                             _%$%hd343627344487%_)
                                            (_%$%g343607344566%_
                                             _%$%hd343618344463%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g343607344566%_
                                                    'apply))
                                                 (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g343606344565%_
                                                    'call-method))
                                                 (let ((__tmp351380
                                                        (##unchecked-structure-ref
                                                         _%self343540%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g343605344564%_
                                                    __tmp351380)))
                                            (_%__kont350098350099%_
                                             _%$%g343603344562%_
                                             _%$%g343604344563%_
                                             _%$%g343605344564%_
                                             _%$%g343606344565%_
                                             _%$%g343607344566%_)
                                            (_%__kont350110350111%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop343650344545%_
                         _%$%target343647344540%_
                         '())))))
                 (_%__match350265350266%_
                  (lambda (_%$%e343608344436%_
                           _%$%hd343609344439%_
                           _%$%tl343610344441%_
                           _%$%e343611344444%_
                           _%$%hd343612344447%_
                           _%$%tl343613344449%_
                           _%$%e343614344452%_
                           _%$%hd343615344455%_
                           _%$%tl343616344457%_
                           _%$%e343617344460%_
                           _%$%hd343618344463%_
                           _%$%tl343619344465%_
                           _%$%e343620344468%_
                           _%$%hd343621344471%_
                           _%$%tl343622344473%_
                           _%$%e343623344476%_
                           _%$%hd343624344479%_
                           _%$%tl343625344481%_
                           _%$%e343626344484%_
                           _%$%hd343627344487%_
                           _%$%tl343628344489%_
                           _%$%e343629344492%_
                           _%$%hd343630344495%_
                           _%$%tl343631344497%_
                           _%$%e343632344500%_
                           _%$%hd343633344503%_
                           _%$%tl343634344505%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd343633344503%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl343634344505%_))
                            (let ((_%$%e343635344508%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl343634344505%_))))
                              (let ((_%$%tl343637344513%_
                                     (##cdr _%$%e343635344508%_))
                                    (_%$%hd343636344511%_
                                     (##car _%$%e343635344508%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl343637344513%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl343631344497%_))
                                        (let ((_%$%e343638344516%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl343631344497%_))))
                                          (let ((_%$%tl343640344521%_
                                                 (##cdr _%$%e343638344516%_))
                                                (_%$%hd343639344519%_
                                                 (##car _%$%e343638344516%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%hd343639344519%_))
                                                (let ((_%$%e343641344524%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%hd343639344519%_))))
                                                  (let ((_%$%tl343643344529%_
                                                         (##cdr _%$%e343641344524%_))
                                                        (_%$%hd343642344527%_
                                                         (##car _%$%e343641344524%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#identifier?
                                                           _%$%hd343642344527%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-eq?
                                                               '%#quote
                                                               _%$%hd343642344527%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl343643344529%_))
                        (let ((_%$%e343644344532%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl343643344529%_))))
                          (let ((_%$%tl343646344537%_
                                 (##cdr _%$%e343644344532%_))
                                (_%$%hd343645344535%_
                                 (##car _%$%e343644344532%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-null?
                                   _%$%tl343646344537%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%tl343640344521%_))
                                    (let ((_%__splice350100350101%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%tl343640344521%_
                                              '0))))
                                      (let ((_%$%tl343649344542%_
                                             (##vector-ref
                                              _%__splice350100350101%_
                                              '1))
                                            (_%$%target343647344540%_
                                             (##vector-ref
                                              _%__splice350100350101%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl343649344542%_))
                                            (_%__match350307350308%_
                                             _%$%e343608344436%_
                                             _%$%hd343609344439%_
                                             _%$%tl343610344441%_
                                             _%$%e343611344444%_
                                             _%$%hd343612344447%_
                                             _%$%tl343613344449%_
                                             _%$%e343614344452%_
                                             _%$%hd343615344455%_
                                             _%$%tl343616344457%_
                                             _%$%e343617344460%_
                                             _%$%hd343618344463%_
                                             _%$%tl343619344465%_
                                             _%$%e343620344468%_
                                             _%$%hd343621344471%_
                                             _%$%tl343622344473%_
                                             _%$%e343623344476%_
                                             _%$%hd343624344479%_
                                             _%$%tl343625344481%_
                                             _%$%e343626344484%_
                                             _%$%hd343627344487%_
                                             _%$%tl343628344489%_
                                             _%$%e343629344492%_
                                             _%$%hd343630344495%_
                                             _%$%tl343631344497%_
                                             _%$%e343632344500%_
                                             _%$%hd343633344503%_
                                             _%$%tl343634344505%_
                                             _%$%e343635344508%_
                                             _%$%hd343636344511%_
                                             _%$%tl343637344513%_
                                             _%$%e343638344516%_
                                             _%$%hd343639344519%_
                                             _%$%tl343640344521%_
                                             _%$%e343641344524%_
                                             _%$%hd343642344527%_
                                             _%$%tl343643344529%_
                                             _%$%e343644344532%_
                                             _%$%hd343645344535%_
                                             _%$%tl343646344537%_
                                             _%__splice350100350101%_
                                             _%$%target343647344540%_
                                             _%$%tl343649344542%_)
                                            (_%__kont350110350111%_))))
                                    (_%__kont350110350111%_))
                                (_%__kont350110350111%_))))
                        (_%__kont350110350111%_))
                    (_%__kont350110350111%_))
                (_%__kont350110350111%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont350110350111%_))))
                                        (_%__match350589350590%_
                                         _%$%e343608344436%_
                                         _%$%hd343609344439%_
                                         _%$%tl343610344441%_
                                         _%$%e343611344444%_
                                         _%$%hd343612344447%_
                                         _%$%tl343613344449%_
                                         _%$%e343614344452%_
                                         _%$%hd343615344455%_
                                         _%$%tl343616344457%_
                                         _%$%e343617344460%_
                                         _%$%hd343618344463%_
                                         _%$%tl343619344465%_
                                         _%$%e343620344468%_
                                         _%$%hd343621344471%_
                                         _%$%tl343622344473%_
                                         _%$%e343623344476%_
                                         _%$%hd343624344479%_
                                         _%$%tl343625344481%_
                                         _%$%e343626344484%_
                                         _%$%hd343627344487%_
                                         _%$%tl343628344489%_
                                         _%$%e343629344492%_
                                         _%$%hd343630344495%_
                                         _%$%tl343631344497%_))
                                    (_%__match350589350590%_
                                     _%$%e343608344436%_
                                     _%$%hd343609344439%_
                                     _%$%tl343610344441%_
                                     _%$%e343611344444%_
                                     _%$%hd343612344447%_
                                     _%$%tl343613344449%_
                                     _%$%e343614344452%_
                                     _%$%hd343615344455%_
                                     _%$%tl343616344457%_
                                     _%$%e343617344460%_
                                     _%$%hd343618344463%_
                                     _%$%tl343619344465%_
                                     _%$%e343620344468%_
                                     _%$%hd343621344471%_
                                     _%$%tl343622344473%_
                                     _%$%e343623344476%_
                                     _%$%hd343624344479%_
                                     _%$%tl343625344481%_
                                     _%$%e343626344484%_
                                     _%$%hd343627344487%_
                                     _%$%tl343628344489%_
                                     _%$%e343629344492%_
                                     _%$%hd343630344495%_
                                     _%$%tl343631344497%_))))
                            (_%__match350589350590%_
                             _%$%e343608344436%_
                             _%$%hd343609344439%_
                             _%$%tl343610344441%_
                             _%$%e343611344444%_
                             _%$%hd343612344447%_
                             _%$%tl343613344449%_
                             _%$%e343614344452%_
                             _%$%hd343615344455%_
                             _%$%tl343616344457%_
                             _%$%e343617344460%_
                             _%$%hd343618344463%_
                             _%$%tl343619344465%_
                             _%$%e343620344468%_
                             _%$%hd343621344471%_
                             _%$%tl343622344473%_
                             _%$%e343623344476%_
                             _%$%hd343624344479%_
                             _%$%tl343625344481%_
                             _%$%e343626344484%_
                             _%$%hd343627344487%_
                             _%$%tl343628344489%_
                             _%$%e343629344492%_
                             _%$%hd343630344495%_
                             _%$%tl343631344497%_))
                        (_%__match350375350376%_
                         _%$%e343608344436%_
                         _%$%hd343609344439%_
                         _%$%tl343610344441%_
                         _%$%e343611344444%_
                         _%$%hd343612344447%_
                         _%$%tl343613344449%_
                         _%$%e343614344452%_
                         _%$%hd343615344455%_
                         _%$%tl343616344457%_
                         _%$%e343617344460%_
                         _%$%hd343618344463%_
                         _%$%tl343619344465%_
                         _%$%e343620344468%_
                         _%$%hd343621344471%_
                         _%$%tl343622344473%_
                         _%$%e343623344476%_
                         _%$%hd343624344479%_
                         _%$%tl343625344481%_
                         _%$%e343626344484%_
                         _%$%hd343627344487%_
                         _%$%tl343628344489%_
                         _%$%e343629344492%_
                         _%$%hd343630344495%_
                         _%$%tl343631344497%_
                         _%$%e343632344500%_
                         _%$%hd343633344503%_
                         _%$%tl343634344505%_))))
                 (_%__match350197350198%_
                  (lambda (_%$%e343564344669%_
                           _%$%hd343565344672%_
                           _%$%tl343566344674%_
                           _%$%e343567344677%_
                           _%$%hd343568344680%_
                           _%$%tl343569344682%_
                           _%$%e343570344685%_
                           _%$%hd343571344688%_
                           _%$%tl343572344690%_
                           _%$%e343573344693%_
                           _%$%hd343574344696%_
                           _%$%tl343575344698%_
                           _%$%e343576344701%_
                           _%$%hd343577344704%_
                           _%$%tl343578344706%_
                           _%$%e343579344709%_
                           _%$%hd343580344712%_
                           _%$%tl343581344714%_
                           _%$%e343582344717%_
                           _%$%hd343583344720%_
                           _%$%tl343584344722%_
                           _%$%e343585344725%_
                           _%$%hd343586344728%_
                           _%$%tl343587344730%_
                           _%$%e343588344733%_
                           _%$%hd343589344736%_
                           _%$%tl343590344738%_
                           _%$%e343591344741%_
                           _%$%hd343592344744%_
                           _%$%tl343593344746%_
                           _%__splice350096350097%_
                           _%$%target343594344749%_
                           _%$%tl343596344751%_)
                    (letrec ((_%$%loop343597344754%_
                              (lambda (_%$%hd343595344757%_
                                       _%$%args343601344759%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd343595344757%_))
                                    (let ((_%$%e343598344761%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd343595344757%_))))
                                      (let ((_%$%lp-tl343600344766%_
                                             (##cdr _%$%e343598344761%_))
                                            (_%$%lp-hd343599344764%_
                                             (##car _%$%e343598344761%_)))
                                        (let ((__tmp351381
                                               (cons _%$%lp-hd343599344764%_
                                                     _%$%args343601344759%_)))
                                          (declare (not safe))
                                          (_%$%loop343597344754%_
                                           _%$%lp-tl343600344766%_
                                           __tmp351381))))
                                    (let ((_%$%args343602344769%_
                                           (reverse _%$%args343601344759%_)))
                                      (let ((_%$%g343560344771%_
                                             _%$%args343602344769%_)
                                            (_%$%g343561344772%_
                                             _%$%hd343592344744%_)
                                            (_%$%g343562344773%_
                                             _%$%hd343583344720%_)
                                            (_%$%g343563344774%_
                                             _%$%hd343574344696%_))
                                        (if (and (let ()
                                                   (##fast-call
                                                    gxc#runtime-identifier=?
                                                    _%$%g343563344774%_
                                                    'call-method))
                                                 (let ((__tmp351382
                                                        (##unchecked-structure-ref
                                                         _%self343540%_
                                                         '1
                                                         '#f
                                                         '#f)))
                                                   (##fast-call
                                                    gxc#compile-free-identifier=?
                                                    _%$%g343562344773%_
                                                    __tmp351382)))
                                            (_%__kont350094350095%_
                                             _%$%g343560344771%_
                                             _%$%g343561344772%_
                                             _%$%g343562344773%_
                                             _%$%g343563344774%_)
                                            (_%__match350385350386%_
                                             _%$%e343564344669%_
                                             _%$%hd343565344672%_
                                             _%$%tl343566344674%_
                                             _%$%e343567344677%_
                                             _%$%hd343568344680%_
                                             _%$%tl343569344682%_
                                             _%$%e343570344685%_
                                             _%$%hd343571344688%_
                                             _%$%tl343572344690%_
                                             _%$%e343573344693%_
                                             _%$%hd343574344696%_
                                             _%$%tl343575344698%_
                                             _%$%e343576344701%_
                                             _%$%hd343577344704%_
                                             _%$%tl343578344706%_
                                             _%$%e343579344709%_
                                             _%$%hd343580344712%_
                                             _%$%tl343581344714%_
                                             _%$%e343582344717%_
                                             _%$%hd343583344720%_
                                             _%$%tl343584344722%_
                                             _%$%e343585344725%_
                                             _%$%hd343586344728%_
                                             _%$%tl343587344730%_
                                             _%$%e343588344733%_
                                             _%$%hd343589344736%_
                                             _%$%tl343590344738%_
                                             _%$%e343591344741%_
                                             _%$%hd343592344744%_
                                             _%$%tl343593344746%_))))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop343597344754%_
                         _%$%target343594344749%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx350092350093%_))
                (let ((_%$%e343564344669%_
                       (let () (##fast-call gx#stx-e _%__stx350092350093%_))))
                  (let ((_%$%tl343566344674%_ (##cdr _%$%e343564344669%_))
                        (_%$%hd343565344672%_ (##car _%$%e343564344669%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl343566344674%_))
                        (let ((_%$%e343567344677%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl343566344674%_))))
                          (let ((_%$%tl343569344682%_
                                 (##cdr _%$%e343567344677%_))
                                (_%$%hd343568344680%_
                                 (##car _%$%e343567344677%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd343568344680%_))
                                (let ((_%$%e343570344685%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd343568344680%_))))
                                  (let ((_%$%tl343572344690%_
                                         (##cdr _%$%e343570344685%_))
                                        (_%$%hd343571344688%_
                                         (##car _%$%e343570344685%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd343571344688%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd343571344688%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl343572344690%_))
                                                (let ((_%$%e343573344693%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl343572344690%_))))
                                                  (let ((_%$%tl343575344698%_
                                                         (##cdr _%$%e343573344693%_))
                                                        (_%$%hd343574344696%_
                                                         (##car _%$%e343573344693%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl343575344698%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl343569344682%_))
                                                            (let ((_%$%e343576344701%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl343569344682%_))))
                      (let ((_%$%tl343578344706%_ (##cdr _%$%e343576344701%_))
                            (_%$%hd343577344704%_ (##car _%$%e343576344701%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd343577344704%_))
                            (let ((_%$%e343579344709%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd343577344704%_))))
                              (let ((_%$%tl343581344714%_
                                     (##cdr _%$%e343579344709%_))
                                    (_%$%hd343580344712%_
                                     (##car _%$%e343579344709%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd343580344712%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#ref
                                           _%$%hd343580344712%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl343581344714%_))
                                            (let ((_%$%e343582344717%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl343581344714%_))))
                                              (let ((_%$%tl343584344722%_
                                                     (##cdr _%$%e343582344717%_))
                                                    (_%$%hd343583344720%_
                                                     (##car _%$%e343582344717%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl343584344722%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl343578344706%_))
                                                        (let ((_%$%e343585344725%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl343578344706%_))))
                  (let ((_%$%tl343587344730%_ (##cdr _%$%e343585344725%_))
                        (_%$%hd343586344728%_ (##car _%$%e343585344725%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd343586344728%_))
                        (let ((_%$%e343588344733%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd343586344728%_))))
                          (let ((_%$%tl343590344738%_
                                 (##cdr _%$%e343588344733%_))
                                (_%$%hd343589344736%_
                                 (##car _%$%e343588344733%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#identifier?
                                   _%$%hd343589344736%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-eq?
                                       '%#quote
                                       _%$%hd343589344736%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%tl343590344738%_))
                                        (let ((_%$%e343591344741%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%tl343590344738%_))))
                                          (let ((_%$%tl343593344746%_
                                                 (##cdr _%$%e343591344741%_))
                                                (_%$%hd343592344744%_
                                                 (##car _%$%e343591344741%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl343593344746%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair/null?
                                                       _%$%tl343587344730%_))
                                                    (let ((_%__splice350096350097%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#syntax-split-splice->vector
                                                              _%$%tl343587344730%_
                                                              '0))))
                                                      (let ((_%$%tl343596344751%_
                                                             (##vector-ref
                                                              _%__splice350096350097%_
                                                              '1))
                                                            (_%$%target343594344749%_
                                                             (##vector-ref
                                                              _%__splice350096350097%_
                                                              '0)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl343596344751%_))
                                                            (_%__match350197350198%_
                                                             _%$%e343564344669%_
                                                             _%$%hd343565344672%_
                                                             _%$%tl343566344674%_
                                                             _%$%e343567344677%_
                                                             _%$%hd343568344680%_
                                                             _%$%tl343569344682%_
                                                             _%$%e343570344685%_
                                                             _%$%hd343571344688%_
                                                             _%$%tl343572344690%_
                                                             _%$%e343573344693%_
                                                             _%$%hd343574344696%_
                                                             _%$%tl343575344698%_
                                                             _%$%e343576344701%_
                                                             _%$%hd343577344704%_
                                                             _%$%tl343578344706%_
                                                             _%$%e343579344709%_
                                                             _%$%hd343580344712%_
                                                             _%$%tl343581344714%_
                                                             _%$%e343582344717%_
                                                             _%$%hd343583344720%_
                                                             _%$%tl343584344722%_
                                                             _%$%e343585344725%_
                                                             _%$%hd343586344728%_
                                                             _%$%tl343587344730%_
                                                             _%$%e343588344733%_
                                                             _%$%hd343589344736%_
                                                             _%$%tl343590344738%_
                                                             _%$%e343591344741%_
                                                             _%$%hd343592344744%_
                                                             _%$%tl343593344746%_
                                                             _%__splice350096350097%_
                                                             _%$%target343594344749%_
                                                             _%$%tl343596344751%_)
                                                            (_%__match350385350386%_
                                                             _%$%e343564344669%_
                                                             _%$%hd343565344672%_
                                                             _%$%tl343566344674%_
                                                             _%$%e343567344677%_
                                                             _%$%hd343568344680%_
                                                             _%$%tl343569344682%_
                                                             _%$%e343570344685%_
                                                             _%$%hd343571344688%_
                                                             _%$%tl343572344690%_
                                                             _%$%e343573344693%_
                                                             _%$%hd343574344696%_
                                                             _%$%tl343575344698%_
                                                             _%$%e343576344701%_
                                                             _%$%hd343577344704%_
                                                             _%$%tl343578344706%_
                                                             _%$%e343579344709%_
                                                             _%$%hd343580344712%_
                                                             _%$%tl343581344714%_
                                                             _%$%e343582344717%_
                                                             _%$%hd343583344720%_
                                                             _%$%tl343584344722%_
                                                             _%$%e343585344725%_
                                                             _%$%hd343586344728%_
                                                             _%$%tl343587344730%_
                                                             _%$%e343588344733%_
                                                             _%$%hd343589344736%_
                                                             _%$%tl343590344738%_
                                                             _%$%e343591344741%_
                                                             _%$%hd343592344744%_
                                                             _%$%tl343593344746%_))))
                                                    (_%__match350385350386%_
                                                     _%$%e343564344669%_
                                                     _%$%hd343565344672%_
                                                     _%$%tl343566344674%_
                                                     _%$%e343567344677%_
                                                     _%$%hd343568344680%_
                                                     _%$%tl343569344682%_
                                                     _%$%e343570344685%_
                                                     _%$%hd343571344688%_
                                                     _%$%tl343572344690%_
                                                     _%$%e343573344693%_
                                                     _%$%hd343574344696%_
                                                     _%$%tl343575344698%_
                                                     _%$%e343576344701%_
                                                     _%$%hd343577344704%_
                                                     _%$%tl343578344706%_
                                                     _%$%e343579344709%_
                                                     _%$%hd343580344712%_
                                                     _%$%tl343581344714%_
                                                     _%$%e343582344717%_
                                                     _%$%hd343583344720%_
                                                     _%$%tl343584344722%_
                                                     _%$%e343585344725%_
                                                     _%$%hd343586344728%_
                                                     _%$%tl343587344730%_
                                                     _%$%e343588344733%_
                                                     _%$%hd343589344736%_
                                                     _%$%tl343590344738%_
                                                     _%$%e343591344741%_
                                                     _%$%hd343592344744%_
                                                     _%$%tl343593344746%_))
                                                (_%__match350589350590%_
                                                 _%$%e343564344669%_
                                                 _%$%hd343565344672%_
                                                 _%$%tl343566344674%_
                                                 _%$%e343567344677%_
                                                 _%$%hd343568344680%_
                                                 _%$%tl343569344682%_
                                                 _%$%e343570344685%_
                                                 _%$%hd343571344688%_
                                                 _%$%tl343572344690%_
                                                 _%$%e343573344693%_
                                                 _%$%hd343574344696%_
                                                 _%$%tl343575344698%_
                                                 _%$%e343576344701%_
                                                 _%$%hd343577344704%_
                                                 _%$%tl343578344706%_
                                                 _%$%e343579344709%_
                                                 _%$%hd343580344712%_
                                                 _%$%tl343581344714%_
                                                 _%$%e343582344717%_
                                                 _%$%hd343583344720%_
                                                 _%$%tl343584344722%_
                                                 _%$%e343585344725%_
                                                 _%$%hd343586344728%_
                                                 _%$%tl343587344730%_))))
                                        (_%__match350589350590%_
                                         _%$%e343564344669%_
                                         _%$%hd343565344672%_
                                         _%$%tl343566344674%_
                                         _%$%e343567344677%_
                                         _%$%hd343568344680%_
                                         _%$%tl343569344682%_
                                         _%$%e343570344685%_
                                         _%$%hd343571344688%_
                                         _%$%tl343572344690%_
                                         _%$%e343573344693%_
                                         _%$%hd343574344696%_
                                         _%$%tl343575344698%_
                                         _%$%e343576344701%_
                                         _%$%hd343577344704%_
                                         _%$%tl343578344706%_
                                         _%$%e343579344709%_
                                         _%$%hd343580344712%_
                                         _%$%tl343581344714%_
                                         _%$%e343582344717%_
                                         _%$%hd343583344720%_
                                         _%$%tl343584344722%_
                                         _%$%e343585344725%_
                                         _%$%hd343586344728%_
                                         _%$%tl343587344730%_))
                                    (_%__match350265350266%_
                                     _%$%e343564344669%_
                                     _%$%hd343565344672%_
                                     _%$%tl343566344674%_
                                     _%$%e343567344677%_
                                     _%$%hd343568344680%_
                                     _%$%tl343569344682%_
                                     _%$%e343570344685%_
                                     _%$%hd343571344688%_
                                     _%$%tl343572344690%_
                                     _%$%e343573344693%_
                                     _%$%hd343574344696%_
                                     _%$%tl343575344698%_
                                     _%$%e343576344701%_
                                     _%$%hd343577344704%_
                                     _%$%tl343578344706%_
                                     _%$%e343579344709%_
                                     _%$%hd343580344712%_
                                     _%$%tl343581344714%_
                                     _%$%e343582344717%_
                                     _%$%hd343583344720%_
                                     _%$%tl343584344722%_
                                     _%$%e343585344725%_
                                     _%$%hd343586344728%_
                                     _%$%tl343587344730%_
                                     _%$%e343588344733%_
                                     _%$%hd343589344736%_
                                     _%$%tl343590344738%_))
                                (_%__match350589350590%_
                                 _%$%e343564344669%_
                                 _%$%hd343565344672%_
                                 _%$%tl343566344674%_
                                 _%$%e343567344677%_
                                 _%$%hd343568344680%_
                                 _%$%tl343569344682%_
                                 _%$%e343570344685%_
                                 _%$%hd343571344688%_
                                 _%$%tl343572344690%_
                                 _%$%e343573344693%_
                                 _%$%hd343574344696%_
                                 _%$%tl343575344698%_
                                 _%$%e343576344701%_
                                 _%$%hd343577344704%_
                                 _%$%tl343578344706%_
                                 _%$%e343579344709%_
                                 _%$%hd343580344712%_
                                 _%$%tl343581344714%_
                                 _%$%e343582344717%_
                                 _%$%hd343583344720%_
                                 _%$%tl343584344722%_
                                 _%$%e343585344725%_
                                 _%$%hd343586344728%_
                                 _%$%tl343587344730%_))))
                        (_%__match350589350590%_
                         _%$%e343564344669%_
                         _%$%hd343565344672%_
                         _%$%tl343566344674%_
                         _%$%e343567344677%_
                         _%$%hd343568344680%_
                         _%$%tl343569344682%_
                         _%$%e343570344685%_
                         _%$%hd343571344688%_
                         _%$%tl343572344690%_
                         _%$%e343573344693%_
                         _%$%hd343574344696%_
                         _%$%tl343575344698%_
                         _%$%e343576344701%_
                         _%$%hd343577344704%_
                         _%$%tl343578344706%_
                         _%$%e343579344709%_
                         _%$%hd343580344712%_
                         _%$%tl343581344714%_
                         _%$%e343582344717%_
                         _%$%hd343583344720%_
                         _%$%tl343584344722%_
                         _%$%e343585344725%_
                         _%$%hd343586344728%_
                         _%$%tl343587344730%_))))
                (_%__match350527350528%_
                 _%$%e343564344669%_
                 _%$%hd343565344672%_
                 _%$%tl343566344674%_
                 _%$%e343567344677%_
                 _%$%hd343568344680%_
                 _%$%tl343569344682%_
                 _%$%e343570344685%_
                 _%$%hd343571344688%_
                 _%$%tl343572344690%_
                 _%$%e343573344693%_
                 _%$%hd343574344696%_
                 _%$%tl343575344698%_
                 _%$%e343576344701%_
                 _%$%hd343577344704%_
                 _%$%tl343578344706%_
                 _%$%e343579344709%_
                 _%$%hd343580344712%_
                 _%$%tl343581344714%_
                 _%$%e343582344717%_
                 _%$%hd343583344720%_
                 _%$%tl343584344722%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont350110350111%_))))
                                            (_%__kont350110350111%_))
                                        (_%__kont350110350111%_))
                                    (_%__kont350110350111%_))))
                            (_%__kont350110350111%_))))
                    (_%__kont350110350111%_))
                (_%__kont350110350111%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont350110350111%_))
                                            (_%__kont350110350111%_))
                                        (_%__kont350110350111%_))))
                                (_%__kont350110350111%_))))
                        (_%__kont350110350111%_))))
                (_%__kont350110350111%_)))))))
  (define gxc#collect-object-refs-call%
    (lambda (_%self343508%_ _%stx343509%_)
      (let ((_%self343518%_ _%self343508%_))
        (gxc#__collect-object-refs-call% _%self343518%_ _%stx343509%_))))
  (define gxc#subst-object-refs-begin-annotation%
    (lambda (_%self343421%_ _%stx343422%_)
      (let* ((_%__stx350594350595%_ _%stx343422%_)
             (_%$%g343425343444%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx350594350595%_)))))
        (let ((_%__kont350596350597%_
               (lambda (_%$%g343427343488%_)
                 (let ()
                   (##fast-call
                    gxc#compile-e__1
                    _%self343421%_
                    _%$%g343427343488%_))))
              (_%__kont350598350599%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self343421%_
                    _%stx343422%_)))))
          (if (let () (##fast-call gx#stx-pair? _%__stx350594350595%_))
              (let ((_%$%e343428343456%_
                     (let () (##fast-call gx#stx-e _%__stx350594350595%_))))
                (let ((_%$%tl343430343461%_ (##cdr _%$%e343428343456%_))
                      (_%$%hd343429343459%_ (##car _%$%e343428343456%_)))
                  (if (let () (##fast-call gx#stx-pair? _%$%tl343430343461%_))
                      (let ((_%$%e343431343464%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl343430343461%_))))
                        (let ((_%$%tl343433343469%_
                               (##cdr _%$%e343431343464%_))
                              (_%$%hd343432343467%_
                               (##car _%$%e343431343464%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd343432343467%_))
                              (let ((_%$%e343434343472%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd343432343467%_))))
                                (let ((_%$%tl343436343477%_
                                       (##cdr _%$%e343434343472%_))
                                      (_%$%hd343435343475%_
                                       (##car _%$%e343434343472%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd343435343475%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '@initializer
                                             _%$%hd343435343475%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl343433343469%_))
                                              (let ((_%$%e343437343480%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl343433343469%_))))
                                                (let ((_%$%tl343439343485%_
                                                       (##cdr _%$%e343437343480%_))
                                                      (_%$%hd343438343483%_
                                                       (##car _%$%e343437343480%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl343439343485%_))
                                                      (_%__kont350596350597%_
                                                       _%$%hd343438343483%_)
                                                      (_%__kont350598350599%_))))
                                              (_%__kont350598350599%_))
                                          (_%__kont350598350599%_))
                                      (_%__kont350598350599%_))))
                              (_%__kont350598350599%_))))
                      (_%__kont350598350599%_))))
              (_%__kont350598350599%_))))))
  (define gxc#__subst-object-refs-call%
    (lambda (_%self342115%_ _%stx342116%_)
      (let ((_%self342125%_ _%self342115%_))
        (letrec ((_%field-for-slot342137%_
                  (lambda (_%slot343338%_ _%owner343339%_ _%checked?343340%_)
                    (if _%checked?343340%_
                        (let* ((_%h343348%_
                                (##unchecked-structure-ref
                                 _%self342125%_
                                 '5
                                 '#f
                                 '#f))
                               (_%key343351%_ _%owner343339%_)
                               (_%value343354%_ '#t)
                               (_%key343376%_
                                (let ((_%owner343368%_ _%h343348%_)
                                      (_%candidate343370%_ _%key343351%_))
                                  _%candidate343370%_))
                               (_%value343386%_
                                (let ((_%owner343378%_ _%h343348%_)
                                      (_%candidate343380%_ _%value343354%_))
                                  _%candidate343380%_)))
                          (##fast-call
                           __hash-put!
                           _%h343348%_
                           _%key343376%_
                           _%value343386%_))
                        '#!void)
                    (let* ((_%h343395%_
                            (##unchecked-structure-ref
                             _%self342125%_
                             '4
                             '#f
                             '#f))
                           (_%key343398%_ _%slot343338%_)
                           (_%key343419%_
                            (let ((_%owner343411%_ _%h343395%_)
                                  (_%candidate343413%_ _%key343398%_))
                              _%candidate343413%_)))
                      (##fast-call
                       __hash-ref__case0
                       _%h343395%_
                       _%key343419%_))))
                 (_%force-e342138%_
                  (lambda (_%target343336%_)
                    (cons '%#call
                          (cons (cons '%#ref (cons 'force '()))
                                (cons (cons '%#ref (cons _%target343336%_ '()))
                                      '()))))))
          (let* ((_%__stx350632350633%_ _%stx342116%_)
                 (_%$%g342146342368%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx350632350633%_)))))
            (let ((_%__kont350634350635%_
                   (lambda (_%$%g342148343247%_
                            _%$%g342149343248%_
                            _%$%g342150343249%_
                            _%$%g342151343250%_)
                     (let ((_%$method343329%_
                            (let* ((_%h343292%_
                                    (##unchecked-structure-ref
                                     _%self342125%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key343295%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g342149343248%_)))
                                   (_%key343316%_
                                    (let ((_%owner343308%_ _%h343292%_)
                                          (_%candidate343310%_ _%key343295%_))
                                      _%candidate343310%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h343292%_
                               _%key343316%_)))
                           (_%args343331%_
                            (map (lambda (_%$%g343317343319%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self342125%_
                                      _%$%g343317343319%_)))
                                 (let ((__tmp351383
                                        (lambda (_%$%g343321343324%_
                                                 _%$%g343322343326%_)
                                          (cons _%$%g343321343324%_
                                                _%$%g343322343326%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp351383
                                    '()
                                    _%$%g342148343247%_)))))
                       (let ((__tmp351384
                              (cons '%#call
                                    (cons (let ()
                                            (declare (not safe))
                                            (_%force-e342138%_
                                             _%$method343329%_))
                                          (cons (cons '%#ref
                                                      (cons (##unchecked-structure-ref
                                                             _%self342125%_
                                                             '1
                                                             '#f
                                                             '#f)
                                                            '()))
                                                _%args343331%_)))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp351384
                          _%stx342116%_)))))
                  (_%__kont350638350639%_
                   (lambda (_%$%g342191343046%_
                            _%$%g342192343047%_
                            _%$%g342193343048%_
                            _%$%g342194343049%_
                            _%$%g342195343050%_)
                     (let ((_%$method343136%_
                            (let* ((_%h343099%_
                                    (##unchecked-structure-ref
                                     _%self342125%_
                                     '3
                                     '#f
                                     '#f))
                                   (_%key343102%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g342192343047%_)))
                                   (_%key343123%_
                                    (let ((_%owner343115%_ _%h343099%_)
                                          (_%candidate343117%_ _%key343102%_))
                                      _%candidate343117%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h343099%_
                               _%key343123%_)))
                           (_%args343138%_
                            (map (lambda (_%$%g343124343126%_)
                                   (let ()
                                     (##fast-call
                                      gxc#compile-e__1
                                      _%self342125%_
                                      _%$%g343124343126%_)))
                                 (let ((__tmp351385
                                        (lambda (_%$%g343128343131%_
                                                 _%$%g343129343133%_)
                                          (cons _%$%g343128343131%_
                                                _%$%g343129343133%_))))
                                   (##fast-call
                                    foldr__0
                                    __tmp351385
                                    '()
                                    _%$%g342191343046%_)))))
                       (let ((__tmp351386
                              (cons '%#call
                                    (cons (cons '%#ref (cons 'apply '()))
                                          (cons (let ()
                                                  (declare (not safe))
                                                  (_%force-e342138%_
                                                   _%$method343136%_))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self342125%_
                           '1
                           '#f
                           '#f)
                          '()))
              _%args343138%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp351386
                          _%stx342116%_)))))
                  (_%__kont350642350643%_
                   (lambda (_%$%g342244342844%_
                            _%$%g342245342845%_
                            _%$%g342246342846%_)
                     (let* ((_%$field342912%_
                             (let* ((_%h342886%_
                                     (##unchecked-structure-ref
                                      _%self342125%_
                                      '4
                                      '#f
                                      '#f))
                                    (_%key342889%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g342244342844%_)))
                                    (_%key342910%_
                                     (let ((_%owner342902%_ _%h342886%_)
                                           (_%candidate342904%_ _%key342889%_))
                                       _%candidate342904%_)))
                               (##fast-call
                                __hash-ref__case0
                                _%h342886%_
                                _%key342910%_)))
                            (__tmp351387
                             (cons '%#struct-unchecked-ref
                                   (cons (cons '%#ref
                                               (cons (##unchecked-structure-ref
                                                      _%self342125%_
                                                      '2
                                                      '#f
                                                      '#f)
                                                     '()))
                                         (cons (cons '%#ref
                                                     (cons _%$field342912%_
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%self342125%_
                          '1
                          '#f
                          '#f)
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '()))))))
                       (##fast-call
                        gxc#xform-wrap-source
                        __tmp351387
                        _%stx342116%_))))
                  (_%__kont350644350645%_
                   (lambda (_%$%g342277342683%_
                            _%$%g342278342684%_
                            _%$%g342279342685%_
                            _%$%g342280342686%_)
                     (let ((_%$field342755%_
                            (let* ((_%h342729%_
                                    (##unchecked-structure-ref
                                     _%self342125%_
                                     '4
                                     '#f
                                     '#f))
                                   (_%key342732%_
                                    (let ()
                                      (##fast-call
                                       gx#stx-e
                                       _%$%g342278342684%_)))
                                   (_%key342753%_
                                    (let ((_%owner342745%_ _%h342729%_)
                                          (_%candidate342747%_ _%key342732%_))
                                      _%candidate342747%_)))
                              (##fast-call
                               __hash-ref__case0
                               _%h342729%_
                               _%key342753%_)))
                           (_%expr342757%_
                            (let ()
                              (##fast-call
                               gxc#compile-e__1
                               _%self342125%_
                               _%$%g342277342683%_))))
                       (let ((__tmp351388
                              (cons '%#struct-unchecked-set!
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%self342125%_
                                                       '2
                                                       '#f
                                                       '#f)
                                                      '()))
                                          (cons (cons '%#ref
                                                      (cons _%$field342755%_
                                                            '()))
                                                (cons (cons '%#ref
                                                            (cons (##unchecked-structure-ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%self342125%_
                           '1
                           '#f
                           '#f)
                          '()))
              (cons _%expr342757%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp351388
                          _%stx342116%_)))))
                  (_%__kont350646350647%_
                   (lambda (_%$%g342314342552%_ _%$%g342315342553%_)
                     (let* ((_%accessor342575%_
                             (let ((__tmp351389
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g342315342553%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp351389)))
                            (_%klass342577%_
                             (let ((__tmp351390
                                    (##structure-ref
                                     _%accessor342575%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx342116%_
                                __tmp351390)))
                            (_%slot342582%_
                             (##structure-ref
                              _%accessor342575%_
                              '3
                              gxc#!accessor::t
                              '#f)))
                       (if (if (##structure-ref
                                _%accessor342575%_
                                '4
                                gxc#!accessor::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass342577%_
                                      _%slot342582%_))
                                   (##unchecked-structure-ref
                                    _%klass342577%_
                                    '8
                                    '#f
                                    '#f)))
                           _%stx342116%_
                           (let* ((_%$field342588%_
                                   (let ((__tmp351392
                                          (##structure-ref
                                           _%accessor342575%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp351391
                                          (##structure-ref
                                           _%accessor342575%_
                                           '4
                                           gxc#!accessor::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot342137%_
                                      _%slot342582%_
                                      __tmp351392
                                      __tmp351391)))
                                  (__tmp351393
                                   (cons '%#struct-unchecked-ref
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self342125%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field342588%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self342125%_
                                '1
                                '#f
                                '#f)
                               '()))
                   '()))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp351393
                              _%stx342116%_))))))
                  (_%__kont350648350649%_
                   (lambda (_%$%g342337342444%_
                            _%$%g342338342445%_
                            _%$%g342339342446%_)
                     (let* ((_%mutator342474%_
                             (let ((__tmp351394
                                    (let ()
                                      (##fast-call
                                       gxc#identifier-symbol
                                       _%$%g342339342446%_))))
                               (##fast-call
                                gxc#optimizer-resolve-type
                                __tmp351394)))
                            (_%klass342476%_
                             (let ((__tmp351395
                                    (##structure-ref
                                     _%mutator342474%_
                                     '1
                                     gxc#!type::t
                                     '#f)))
                               (##fast-call
                                gxc#optimizer-resolve-class
                                _%stx342116%_
                                __tmp351395)))
                            (_%slot342481%_
                             (##structure-ref
                              _%mutator342474%_
                              '3
                              gxc#!mutator::t
                              '#f))
                            (_%expr342483%_
                             (let ()
                               (##fast-call
                                gxc#compile-e__1
                                _%self342125%_
                                _%$%g342337342444%_))))
                       (if (if (##structure-ref
                                _%mutator342474%_
                                '4
                                gxc#!mutator::t
                                '#f)
                               '#f
                               (or (let ()
                                     (##fast-call
                                      gxc#!class-struct-slot?
                                      _%klass342476%_
                                      _%slot342481%_))
                                   (##unchecked-structure-ref
                                    _%klass342476%_
                                    '8
                                    '#f
                                    '#f)))
                           (let ((__tmp351396
                                  (cons '%#call
                                        (cons (cons (let ()
                                                      (##fast-call
                                                       gx#datum->syntax__0
                                                       '#f
                                                       '%#ref))
                                                    (cons _%$%g342339342446%_
                                                          '()))
                                              (cons (cons (let ()
                                                            (##fast-call
                                                             gx#datum->syntax__0
                                                             '#f
                                                             '%#ref))
                                                          (cons _%$%g342338342445%_
                                                                '()))
                                                    (cons _%expr342483%_
                                                          '()))))))
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp351396
                              _%stx342116%_))
                           (let* ((_%$field342489%_
                                   (let ((__tmp351398
                                          (##structure-ref
                                           _%mutator342474%_
                                           '1
                                           gxc#!type::t
                                           '#f))
                                         (__tmp351397
                                          (##structure-ref
                                           _%mutator342474%_
                                           '4
                                           gxc#!mutator::t
                                           '#f)))
                                     (declare (not safe))
                                     (_%field-for-slot342137%_
                                      _%slot342481%_
                                      __tmp351398
                                      __tmp351397)))
                                  (__tmp351399
                                   (cons '%#struct-unchecked-set!
                                         (cons (cons '%#ref
                                                     (cons (##unchecked-structure-ref
                                                            _%self342125%_
                                                            '2
                                                            '#f
                                                            '#f)
                                                           '()))
                                               (cons (cons '%#ref
                                                           (cons _%$field342489%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         '()))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (cons (cons '%#ref
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (cons (##unchecked-structure-ref
                                _%self342125%_
                                '1
                                '#f
                                '#f)
                               '()))
                   (cons _%expr342483%_ '())))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                             (##fast-call
                              gxc#xform-wrap-source
                              __tmp351399
                              _%stx342116%_))))))
                  (_%__kont350650350651%_
                   (lambda ()
                     (let ()
                       (##fast-call
                        gxc#xform-operands
                        _%self342125%_
                        _%stx342116%_)))))
              (let* ((_%__match351131351132%_
                      (lambda (_%$%e342340342380%_
                               _%$%hd342341342383%_
                               _%$%tl342342342385%_
                               _%$%e342343342388%_
                               _%$%hd342344342391%_
                               _%$%tl342345342393%_
                               _%$%e342346342396%_
                               _%$%hd342347342399%_
                               _%$%tl342348342401%_
                               _%$%e342349342404%_
                               _%$%hd342350342407%_
                               _%$%tl342351342409%_
                               _%$%e342352342412%_
                               _%$%hd342353342415%_
                               _%$%tl342354342417%_
                               _%$%e342355342420%_
                               _%$%hd342356342423%_
                               _%$%tl342357342425%_
                               _%$%e342358342428%_
                               _%$%hd342359342431%_
                               _%$%tl342360342433%_
                               _%$%e342361342436%_
                               _%$%hd342362342439%_
                               _%$%tl342363342441%_)
                        (let ((_%$%g342337342444%_ _%$%hd342362342439%_)
                              (_%$%g342338342445%_ _%$%hd342359342431%_)
                              (_%$%g342339342446%_ _%$%hd342350342407%_))
                          (if (and (let ((__tmp351400
                                          (##unchecked-structure-ref
                                           _%self342125%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g342338342445%_
                                      __tmp351400))
                                   (##structure-instance-of?
                                    (let ((__tmp351401
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g342339342446%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp351401))
                                    'gxc#!mutator::t))
                              (_%__kont350648350649%_
                               _%$%g342337342444%_
                               _%$%g342338342445%_
                               _%$%g342339342446%_)
                              (_%__kont350650350651%_)))))
                     (_%__match351129351130%_
                      (lambda (_%$%e342340342380%_
                               _%$%hd342341342383%_
                               _%$%tl342342342385%_
                               _%$%e342343342388%_
                               _%$%hd342344342391%_
                               _%$%tl342345342393%_
                               _%$%e342346342396%_
                               _%$%hd342347342399%_
                               _%$%tl342348342401%_
                               _%$%e342349342404%_
                               _%$%hd342350342407%_
                               _%$%tl342351342409%_
                               _%$%e342352342412%_
                               _%$%hd342353342415%_
                               _%$%tl342354342417%_
                               _%$%e342355342420%_
                               _%$%hd342356342423%_
                               _%$%tl342357342425%_
                               _%$%e342358342428%_
                               _%$%hd342359342431%_
                               _%$%tl342360342433%_
                               _%$%e342361342436%_
                               _%$%hd342362342439%_
                               _%$%tl342363342441%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl342363342441%_))
                            (_%__match351131351132%_
                             _%$%e342340342380%_
                             _%$%hd342341342383%_
                             _%$%tl342342342385%_
                             _%$%e342343342388%_
                             _%$%hd342344342391%_
                             _%$%tl342345342393%_
                             _%$%e342346342396%_
                             _%$%hd342347342399%_
                             _%$%tl342348342401%_
                             _%$%e342349342404%_
                             _%$%hd342350342407%_
                             _%$%tl342351342409%_
                             _%$%e342352342412%_
                             _%$%hd342353342415%_
                             _%$%tl342354342417%_
                             _%$%e342355342420%_
                             _%$%hd342356342423%_
                             _%$%tl342357342425%_
                             _%$%e342358342428%_
                             _%$%hd342359342431%_
                             _%$%tl342360342433%_
                             _%$%e342361342436%_
                             _%$%hd342362342439%_
                             _%$%tl342363342441%_)
                            (_%__kont350650350651%_))))
                     (_%__match351123351124%_
                      (lambda (_%$%e342340342380%_
                               _%$%hd342341342383%_
                               _%$%tl342342342385%_
                               _%$%e342343342388%_
                               _%$%hd342344342391%_
                               _%$%tl342345342393%_
                               _%$%e342346342396%_
                               _%$%hd342347342399%_
                               _%$%tl342348342401%_
                               _%$%e342349342404%_
                               _%$%hd342350342407%_
                               _%$%tl342351342409%_
                               _%$%e342352342412%_
                               _%$%hd342353342415%_
                               _%$%tl342354342417%_
                               _%$%e342355342420%_
                               _%$%hd342356342423%_
                               _%$%tl342357342425%_
                               _%$%e342358342428%_
                               _%$%hd342359342431%_
                               _%$%tl342360342433%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl342354342417%_))
                            (let ((_%$%e342361342436%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl342354342417%_))))
                              (let ((_%$%tl342363342441%_
                                     (##cdr _%$%e342361342436%_))
                                    (_%$%hd342362342439%_
                                     (##car _%$%e342361342436%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl342363342441%_))
                                    (_%__match351131351132%_
                                     _%$%e342340342380%_
                                     _%$%hd342341342383%_
                                     _%$%tl342342342385%_
                                     _%$%e342343342388%_
                                     _%$%hd342344342391%_
                                     _%$%tl342345342393%_
                                     _%$%e342346342396%_
                                     _%$%hd342347342399%_
                                     _%$%tl342348342401%_
                                     _%$%e342349342404%_
                                     _%$%hd342350342407%_
                                     _%$%tl342351342409%_
                                     _%$%e342352342412%_
                                     _%$%hd342353342415%_
                                     _%$%tl342354342417%_
                                     _%$%e342355342420%_
                                     _%$%hd342356342423%_
                                     _%$%tl342357342425%_
                                     _%$%e342358342428%_
                                     _%$%hd342359342431%_
                                     _%$%tl342360342433%_
                                     _%$%e342361342436%_
                                     _%$%hd342362342439%_
                                     _%$%tl342363342441%_)
                                    (_%__kont350650350651%_))))
                            (_%__kont350650350651%_))))
                     (_%__match351069351070%_
                      (lambda (_%$%e342316342496%_
                               _%$%hd342317342499%_
                               _%$%tl342318342501%_
                               _%$%e342319342504%_
                               _%$%hd342320342507%_
                               _%$%tl342321342509%_
                               _%$%e342322342512%_
                               _%$%hd342323342515%_
                               _%$%tl342324342517%_
                               _%$%e342325342520%_
                               _%$%hd342326342523%_
                               _%$%tl342327342525%_
                               _%$%e342328342528%_
                               _%$%hd342329342531%_
                               _%$%tl342330342533%_
                               _%$%e342331342536%_
                               _%$%hd342332342539%_
                               _%$%tl342333342541%_
                               _%$%e342334342544%_
                               _%$%hd342335342547%_
                               _%$%tl342336342549%_)
                        (let ((_%$%g342314342552%_ _%$%hd342335342547%_)
                              (_%$%g342315342553%_ _%$%hd342326342523%_))
                          (if (and (let ((__tmp351402
                                          (##unchecked-structure-ref
                                           _%self342125%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g342314342552%_
                                      __tmp351402))
                                   (##structure-instance-of?
                                    (let ((__tmp351403
                                           (let ()
                                             (##fast-call
                                              gxc#identifier-symbol
                                              _%$%g342315342553%_))))
                                      (##fast-call
                                       gxc#optimizer-resolve-type
                                       __tmp351403))
                                    'gxc#!accessor::t))
                              (_%__kont350646350647%_
                               _%$%g342314342552%_
                               _%$%g342315342553%_)
                              (_%__kont350650350651%_)))))
                     (_%__match351067351068%_
                      (lambda (_%$%e342316342496%_
                               _%$%hd342317342499%_
                               _%$%tl342318342501%_
                               _%$%e342319342504%_
                               _%$%hd342320342507%_
                               _%$%tl342321342509%_
                               _%$%e342322342512%_
                               _%$%hd342323342515%_
                               _%$%tl342324342517%_
                               _%$%e342325342520%_
                               _%$%hd342326342523%_
                               _%$%tl342327342525%_
                               _%$%e342328342528%_
                               _%$%hd342329342531%_
                               _%$%tl342330342533%_
                               _%$%e342331342536%_
                               _%$%hd342332342539%_
                               _%$%tl342333342541%_
                               _%$%e342334342544%_
                               _%$%hd342335342547%_
                               _%$%tl342336342549%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl342330342533%_))
                            (_%__match351069351070%_
                             _%$%e342316342496%_
                             _%$%hd342317342499%_
                             _%$%tl342318342501%_
                             _%$%e342319342504%_
                             _%$%hd342320342507%_
                             _%$%tl342321342509%_
                             _%$%e342322342512%_
                             _%$%hd342323342515%_
                             _%$%tl342324342517%_
                             _%$%e342325342520%_
                             _%$%hd342326342523%_
                             _%$%tl342327342525%_
                             _%$%e342328342528%_
                             _%$%hd342329342531%_
                             _%$%tl342330342533%_
                             _%$%e342331342536%_
                             _%$%hd342332342539%_
                             _%$%tl342333342541%_
                             _%$%e342334342544%_
                             _%$%hd342335342547%_
                             _%$%tl342336342549%_)
                            (_%__match351123351124%_
                             _%$%e342316342496%_
                             _%$%hd342317342499%_
                             _%$%tl342318342501%_
                             _%$%e342319342504%_
                             _%$%hd342320342507%_
                             _%$%tl342321342509%_
                             _%$%e342322342512%_
                             _%$%hd342323342515%_
                             _%$%tl342324342517%_
                             _%$%e342325342520%_
                             _%$%hd342326342523%_
                             _%$%tl342327342525%_
                             _%$%e342328342528%_
                             _%$%hd342329342531%_
                             _%$%tl342330342533%_
                             _%$%e342331342536%_
                             _%$%hd342332342539%_
                             _%$%tl342333342541%_
                             _%$%e342334342544%_
                             _%$%hd342335342547%_
                             _%$%tl342336342549%_))))
                     (_%__match351013351014%_
                      (lambda (_%$%e342281342595%_
                               _%$%hd342282342598%_
                               _%$%tl342283342600%_
                               _%$%e342284342603%_
                               _%$%hd342285342606%_
                               _%$%tl342286342608%_
                               _%$%e342287342611%_
                               _%$%hd342288342614%_
                               _%$%tl342289342616%_
                               _%$%e342290342619%_
                               _%$%hd342291342622%_
                               _%$%tl342292342624%_
                               _%$%e342293342627%_
                               _%$%hd342294342630%_
                               _%$%tl342295342632%_
                               _%$%e342296342635%_
                               _%$%hd342297342638%_
                               _%$%tl342298342640%_
                               _%$%e342299342643%_
                               _%$%hd342300342646%_
                               _%$%tl342301342648%_
                               _%$%e342302342651%_
                               _%$%hd342303342654%_
                               _%$%tl342304342656%_
                               _%$%e342305342659%_
                               _%$%hd342306342662%_
                               _%$%tl342307342664%_
                               _%$%e342308342667%_
                               _%$%hd342309342670%_
                               _%$%tl342310342672%_
                               _%$%e342311342675%_
                               _%$%hd342312342678%_
                               _%$%tl342313342680%_)
                        (let ((_%$%g342277342683%_ _%$%hd342312342678%_)
                              (_%$%g342278342684%_ _%$%hd342309342670%_)
                              (_%$%g342279342685%_ _%$%hd342300342646%_)
                              (_%$%g342280342686%_ _%$%hd342291342622%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g342280342686%_
                                          'slot-set!))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g342280342686%_
                                          'unchecked-slot-set!)))
                                   (let ((__tmp351404
                                          (##unchecked-structure-ref
                                           _%self342125%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g342279342685%_
                                      __tmp351404)))
                              (_%__kont350644350645%_
                               _%$%g342277342683%_
                               _%$%g342278342684%_
                               _%$%g342279342685%_
                               _%$%g342280342686%_)
                              (_%__kont350650350651%_)))))
                     (_%__match351005351006%_
                      (lambda (_%$%e342281342595%_
                               _%$%hd342282342598%_
                               _%$%tl342283342600%_
                               _%$%e342284342603%_
                               _%$%hd342285342606%_
                               _%$%tl342286342608%_
                               _%$%e342287342611%_
                               _%$%hd342288342614%_
                               _%$%tl342289342616%_
                               _%$%e342290342619%_
                               _%$%hd342291342622%_
                               _%$%tl342292342624%_
                               _%$%e342293342627%_
                               _%$%hd342294342630%_
                               _%$%tl342295342632%_
                               _%$%e342296342635%_
                               _%$%hd342297342638%_
                               _%$%tl342298342640%_
                               _%$%e342299342643%_
                               _%$%hd342300342646%_
                               _%$%tl342301342648%_
                               _%$%e342302342651%_
                               _%$%hd342303342654%_
                               _%$%tl342304342656%_
                               _%$%e342305342659%_
                               _%$%hd342306342662%_
                               _%$%tl342307342664%_
                               _%$%e342308342667%_
                               _%$%hd342309342670%_
                               _%$%tl342310342672%_)
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl342304342656%_))
                            (let ((_%$%e342311342675%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl342304342656%_))))
                              (let ((_%$%tl342313342680%_
                                     (##cdr _%$%e342311342675%_))
                                    (_%$%hd342312342678%_
                                     (##car _%$%e342311342675%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl342313342680%_))
                                    (_%__match351013351014%_
                                     _%$%e342281342595%_
                                     _%$%hd342282342598%_
                                     _%$%tl342283342600%_
                                     _%$%e342284342603%_
                                     _%$%hd342285342606%_
                                     _%$%tl342286342608%_
                                     _%$%e342287342611%_
                                     _%$%hd342288342614%_
                                     _%$%tl342289342616%_
                                     _%$%e342290342619%_
                                     _%$%hd342291342622%_
                                     _%$%tl342292342624%_
                                     _%$%e342293342627%_
                                     _%$%hd342294342630%_
                                     _%$%tl342295342632%_
                                     _%$%e342296342635%_
                                     _%$%hd342297342638%_
                                     _%$%tl342298342640%_
                                     _%$%e342299342643%_
                                     _%$%hd342300342646%_
                                     _%$%tl342301342648%_
                                     _%$%e342302342651%_
                                     _%$%hd342303342654%_
                                     _%$%tl342304342656%_
                                     _%$%e342305342659%_
                                     _%$%hd342306342662%_
                                     _%$%tl342307342664%_
                                     _%$%e342308342667%_
                                     _%$%hd342309342670%_
                                     _%$%tl342310342672%_
                                     _%$%e342311342675%_
                                     _%$%hd342312342678%_
                                     _%$%tl342313342680%_)
                                    (_%__kont350650350651%_))))
                            (_%__match351129351130%_
                             _%$%e342281342595%_
                             _%$%hd342282342598%_
                             _%$%tl342283342600%_
                             _%$%e342284342603%_
                             _%$%hd342285342606%_
                             _%$%tl342286342608%_
                             _%$%e342287342611%_
                             _%$%hd342288342614%_
                             _%$%tl342289342616%_
                             _%$%e342290342619%_
                             _%$%hd342291342622%_
                             _%$%tl342292342624%_
                             _%$%e342293342627%_
                             _%$%hd342294342630%_
                             _%$%tl342295342632%_
                             _%$%e342296342635%_
                             _%$%hd342297342638%_
                             _%$%tl342298342640%_
                             _%$%e342299342643%_
                             _%$%hd342300342646%_
                             _%$%tl342301342648%_
                             _%$%e342302342651%_
                             _%$%hd342303342654%_
                             _%$%tl342304342656%_))))
                     (_%__match350927350928%_
                      (lambda (_%$%e342247342764%_
                               _%$%hd342248342767%_
                               _%$%tl342249342769%_
                               _%$%e342250342772%_
                               _%$%hd342251342775%_
                               _%$%tl342252342777%_
                               _%$%e342253342780%_
                               _%$%hd342254342783%_
                               _%$%tl342255342785%_
                               _%$%e342256342788%_
                               _%$%hd342257342791%_
                               _%$%tl342258342793%_
                               _%$%e342259342796%_
                               _%$%hd342260342799%_
                               _%$%tl342261342801%_
                               _%$%e342262342804%_
                               _%$%hd342263342807%_
                               _%$%tl342264342809%_
                               _%$%e342265342812%_
                               _%$%hd342266342815%_
                               _%$%tl342267342817%_
                               _%$%e342268342820%_
                               _%$%hd342269342823%_
                               _%$%tl342270342825%_
                               _%$%e342271342828%_
                               _%$%hd342272342831%_
                               _%$%tl342273342833%_
                               _%$%e342274342836%_
                               _%$%hd342275342839%_
                               _%$%tl342276342841%_)
                        (let ((_%$%g342244342844%_ _%$%hd342275342839%_)
                              (_%$%g342245342845%_ _%$%hd342266342815%_)
                              (_%$%g342246342846%_ _%$%hd342257342791%_))
                          (if (and (or (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g342246342846%_
                                          'slot-ref))
                                       (let ()
                                         (##fast-call
                                          gxc#runtime-identifier=?
                                          _%$%g342246342846%_
                                          'unchecked-slot-ref)))
                                   (let ((__tmp351405
                                          (##unchecked-structure-ref
                                           _%self342125%_
                                           '1
                                           '#f
                                           '#f)))
                                     (##fast-call
                                      gxc#compile-free-identifier=?
                                      _%$%g342245342845%_
                                      __tmp351405)))
                              (_%__kont350642350643%_
                               _%$%g342244342844%_
                               _%$%g342245342845%_
                               _%$%g342246342846%_)
                              (_%__match351131351132%_
                               _%$%e342247342764%_
                               _%$%hd342248342767%_
                               _%$%tl342249342769%_
                               _%$%e342250342772%_
                               _%$%hd342251342775%_
                               _%$%tl342252342777%_
                               _%$%e342253342780%_
                               _%$%hd342254342783%_
                               _%$%tl342255342785%_
                               _%$%e342256342788%_
                               _%$%hd342257342791%_
                               _%$%tl342258342793%_
                               _%$%e342259342796%_
                               _%$%hd342260342799%_
                               _%$%tl342261342801%_
                               _%$%e342262342804%_
                               _%$%hd342263342807%_
                               _%$%tl342264342809%_
                               _%$%e342265342812%_
                               _%$%hd342266342815%_
                               _%$%tl342267342817%_
                               _%$%e342268342820%_
                               _%$%hd342269342823%_
                               _%$%tl342270342825%_)))))
                     (_%__match350925350926%_
                      (lambda (_%$%e342247342764%_
                               _%$%hd342248342767%_
                               _%$%tl342249342769%_
                               _%$%e342250342772%_
                               _%$%hd342251342775%_
                               _%$%tl342252342777%_
                               _%$%e342253342780%_
                               _%$%hd342254342783%_
                               _%$%tl342255342785%_
                               _%$%e342256342788%_
                               _%$%hd342257342791%_
                               _%$%tl342258342793%_
                               _%$%e342259342796%_
                               _%$%hd342260342799%_
                               _%$%tl342261342801%_
                               _%$%e342262342804%_
                               _%$%hd342263342807%_
                               _%$%tl342264342809%_
                               _%$%e342265342812%_
                               _%$%hd342266342815%_
                               _%$%tl342267342817%_
                               _%$%e342268342820%_
                               _%$%hd342269342823%_
                               _%$%tl342270342825%_
                               _%$%e342271342828%_
                               _%$%hd342272342831%_
                               _%$%tl342273342833%_
                               _%$%e342274342836%_
                               _%$%hd342275342839%_
                               _%$%tl342276342841%_)
                        (if (let ()
                              (##fast-call gx#stx-null? _%$%tl342270342825%_))
                            (_%__match350927350928%_
                             _%$%e342247342764%_
                             _%$%hd342248342767%_
                             _%$%tl342249342769%_
                             _%$%e342250342772%_
                             _%$%hd342251342775%_
                             _%$%tl342252342777%_
                             _%$%e342253342780%_
                             _%$%hd342254342783%_
                             _%$%tl342255342785%_
                             _%$%e342256342788%_
                             _%$%hd342257342791%_
                             _%$%tl342258342793%_
                             _%$%e342259342796%_
                             _%$%hd342260342799%_
                             _%$%tl342261342801%_
                             _%$%e342262342804%_
                             _%$%hd342263342807%_
                             _%$%tl342264342809%_
                             _%$%e342265342812%_
                             _%$%hd342266342815%_
                             _%$%tl342267342817%_
                             _%$%e342268342820%_
                             _%$%hd342269342823%_
                             _%$%tl342270342825%_
                             _%$%e342271342828%_
                             _%$%hd342272342831%_
                             _%$%tl342273342833%_
                             _%$%e342274342836%_
                             _%$%hd342275342839%_
                             _%$%tl342276342841%_)
                            (_%__match351005351006%_
                             _%$%e342247342764%_
                             _%$%hd342248342767%_
                             _%$%tl342249342769%_
                             _%$%e342250342772%_
                             _%$%hd342251342775%_
                             _%$%tl342252342777%_
                             _%$%e342253342780%_
                             _%$%hd342254342783%_
                             _%$%tl342255342785%_
                             _%$%e342256342788%_
                             _%$%hd342257342791%_
                             _%$%tl342258342793%_
                             _%$%e342259342796%_
                             _%$%hd342260342799%_
                             _%$%tl342261342801%_
                             _%$%e342262342804%_
                             _%$%hd342263342807%_
                             _%$%tl342264342809%_
                             _%$%e342265342812%_
                             _%$%hd342266342815%_
                             _%$%tl342267342817%_
                             _%$%e342268342820%_
                             _%$%hd342269342823%_
                             _%$%tl342270342825%_
                             _%$%e342271342828%_
                             _%$%hd342272342831%_
                             _%$%tl342273342833%_
                             _%$%e342274342836%_
                             _%$%hd342275342839%_
                             _%$%tl342276342841%_))))
                     (_%__match350915350916%_
                      (lambda (_%$%e342247342764%_
                               _%$%hd342248342767%_
                               _%$%tl342249342769%_
                               _%$%e342250342772%_
                               _%$%hd342251342775%_
                               _%$%tl342252342777%_
                               _%$%e342253342780%_
                               _%$%hd342254342783%_
                               _%$%tl342255342785%_
                               _%$%e342256342788%_
                               _%$%hd342257342791%_
                               _%$%tl342258342793%_
                               _%$%e342259342796%_
                               _%$%hd342260342799%_
                               _%$%tl342261342801%_
                               _%$%e342262342804%_
                               _%$%hd342263342807%_
                               _%$%tl342264342809%_
                               _%$%e342265342812%_
                               _%$%hd342266342815%_
                               _%$%tl342267342817%_
                               _%$%e342268342820%_
                               _%$%hd342269342823%_
                               _%$%tl342270342825%_
                               _%$%e342271342828%_
                               _%$%hd342272342831%_
                               _%$%tl342273342833%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#quote
                               _%$%hd342272342831%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl342273342833%_))
                                (let ((_%$%e342274342836%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl342273342833%_))))
                                  (let ((_%$%tl342276342841%_
                                         (##cdr _%$%e342274342836%_))
                                        (_%$%hd342275342839%_
                                         (##car _%$%e342274342836%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl342276342841%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl342270342825%_))
                                            (_%__match350927350928%_
                                             _%$%e342247342764%_
                                             _%$%hd342248342767%_
                                             _%$%tl342249342769%_
                                             _%$%e342250342772%_
                                             _%$%hd342251342775%_
                                             _%$%tl342252342777%_
                                             _%$%e342253342780%_
                                             _%$%hd342254342783%_
                                             _%$%tl342255342785%_
                                             _%$%e342256342788%_
                                             _%$%hd342257342791%_
                                             _%$%tl342258342793%_
                                             _%$%e342259342796%_
                                             _%$%hd342260342799%_
                                             _%$%tl342261342801%_
                                             _%$%e342262342804%_
                                             _%$%hd342263342807%_
                                             _%$%tl342264342809%_
                                             _%$%e342265342812%_
                                             _%$%hd342266342815%_
                                             _%$%tl342267342817%_
                                             _%$%e342268342820%_
                                             _%$%hd342269342823%_
                                             _%$%tl342270342825%_
                                             _%$%e342271342828%_
                                             _%$%hd342272342831%_
                                             _%$%tl342273342833%_
                                             _%$%e342274342836%_
                                             _%$%hd342275342839%_
                                             _%$%tl342276342841%_)
                                            (_%__match351005351006%_
                                             _%$%e342247342764%_
                                             _%$%hd342248342767%_
                                             _%$%tl342249342769%_
                                             _%$%e342250342772%_
                                             _%$%hd342251342775%_
                                             _%$%tl342252342777%_
                                             _%$%e342253342780%_
                                             _%$%hd342254342783%_
                                             _%$%tl342255342785%_
                                             _%$%e342256342788%_
                                             _%$%hd342257342791%_
                                             _%$%tl342258342793%_
                                             _%$%e342259342796%_
                                             _%$%hd342260342799%_
                                             _%$%tl342261342801%_
                                             _%$%e342262342804%_
                                             _%$%hd342263342807%_
                                             _%$%tl342264342809%_
                                             _%$%e342265342812%_
                                             _%$%hd342266342815%_
                                             _%$%tl342267342817%_
                                             _%$%e342268342820%_
                                             _%$%hd342269342823%_
                                             _%$%tl342270342825%_
                                             _%$%e342271342828%_
                                             _%$%hd342272342831%_
                                             _%$%tl342273342833%_
                                             _%$%e342274342836%_
                                             _%$%hd342275342839%_
                                             _%$%tl342276342841%_))
                                        (_%__match351129351130%_
                                         _%$%e342247342764%_
                                         _%$%hd342248342767%_
                                         _%$%tl342249342769%_
                                         _%$%e342250342772%_
                                         _%$%hd342251342775%_
                                         _%$%tl342252342777%_
                                         _%$%e342253342780%_
                                         _%$%hd342254342783%_
                                         _%$%tl342255342785%_
                                         _%$%e342256342788%_
                                         _%$%hd342257342791%_
                                         _%$%tl342258342793%_
                                         _%$%e342259342796%_
                                         _%$%hd342260342799%_
                                         _%$%tl342261342801%_
                                         _%$%e342262342804%_
                                         _%$%hd342263342807%_
                                         _%$%tl342264342809%_
                                         _%$%e342265342812%_
                                         _%$%hd342266342815%_
                                         _%$%tl342267342817%_
                                         _%$%e342268342820%_
                                         _%$%hd342269342823%_
                                         _%$%tl342270342825%_))))
                                (_%__match351129351130%_
                                 _%$%e342247342764%_
                                 _%$%hd342248342767%_
                                 _%$%tl342249342769%_
                                 _%$%e342250342772%_
                                 _%$%hd342251342775%_
                                 _%$%tl342252342777%_
                                 _%$%e342253342780%_
                                 _%$%hd342254342783%_
                                 _%$%tl342255342785%_
                                 _%$%e342256342788%_
                                 _%$%hd342257342791%_
                                 _%$%tl342258342793%_
                                 _%$%e342259342796%_
                                 _%$%hd342260342799%_
                                 _%$%tl342261342801%_
                                 _%$%e342262342804%_
                                 _%$%hd342263342807%_
                                 _%$%tl342264342809%_
                                 _%$%e342265342812%_
                                 _%$%hd342266342815%_
                                 _%$%tl342267342817%_
                                 _%$%e342268342820%_
                                 _%$%hd342269342823%_
                                 _%$%tl342270342825%_))
                            (_%__match351129351130%_
                             _%$%e342247342764%_
                             _%$%hd342248342767%_
                             _%$%tl342249342769%_
                             _%$%e342250342772%_
                             _%$%hd342251342775%_
                             _%$%tl342252342777%_
                             _%$%e342253342780%_
                             _%$%hd342254342783%_
                             _%$%tl342255342785%_
                             _%$%e342256342788%_
                             _%$%hd342257342791%_
                             _%$%tl342258342793%_
                             _%$%e342259342796%_
                             _%$%hd342260342799%_
                             _%$%tl342261342801%_
                             _%$%e342262342804%_
                             _%$%hd342263342807%_
                             _%$%tl342264342809%_
                             _%$%e342265342812%_
                             _%$%hd342266342815%_
                             _%$%tl342267342817%_
                             _%$%e342268342820%_
                             _%$%hd342269342823%_
                             _%$%tl342270342825%_))))
                     (_%__match350847350848%_
                      (lambda (_%$%e342196342920%_
                               _%$%hd342197342923%_
                               _%$%tl342198342925%_
                               _%$%e342199342928%_
                               _%$%hd342200342931%_
                               _%$%tl342201342933%_
                               _%$%e342202342936%_
                               _%$%hd342203342939%_
                               _%$%tl342204342941%_
                               _%$%e342205342944%_
                               _%$%hd342206342947%_
                               _%$%tl342207342949%_
                               _%$%e342208342952%_
                               _%$%hd342209342955%_
                               _%$%tl342210342957%_
                               _%$%e342211342960%_
                               _%$%hd342212342963%_
                               _%$%tl342213342965%_
                               _%$%e342214342968%_
                               _%$%hd342215342971%_
                               _%$%tl342216342973%_
                               _%$%e342217342976%_
                               _%$%hd342218342979%_
                               _%$%tl342219342981%_
                               _%$%e342220342984%_
                               _%$%hd342221342987%_
                               _%$%tl342222342989%_
                               _%$%e342223342992%_
                               _%$%hd342224342995%_
                               _%$%tl342225342997%_
                               _%$%e342226343000%_
                               _%$%hd342227343003%_
                               _%$%tl342228343005%_
                               _%$%e342229343008%_
                               _%$%hd342230343011%_
                               _%$%tl342231343013%_
                               _%$%e342232343016%_
                               _%$%hd342233343019%_
                               _%$%tl342234343021%_
                               _%__splice350640350641%_
                               _%$%target342235343024%_
                               _%$%tl342237343026%_)
                        (letrec ((_%$%loop342238343029%_
                                  (lambda (_%$%hd342236343032%_
                                           _%$%args342242343034%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd342236343032%_))
                                        (let ((_%$%e342239343036%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd342236343032%_))))
                                          (let ((_%$%lp-tl342241343041%_
                                                 (##cdr _%$%e342239343036%_))
                                                (_%$%lp-hd342240343039%_
                                                 (##car _%$%e342239343036%_)))
                                            (let ((__tmp351406
                                                   (cons _%$%lp-hd342240343039%_
                                                         _%$%args342242343034%_)))
                                              (declare (not safe))
                                              (_%$%loop342238343029%_
                                               _%$%lp-tl342241343041%_
                                               __tmp351406))))
                                        (let ((_%$%args342243343044%_
                                               (reverse _%$%args342242343034%_)))
                                          (let ((_%$%g342191343046%_
                                                 _%$%args342243343044%_)
                                                (_%$%g342192343047%_
                                                 _%$%hd342233343019%_)
                                                (_%$%g342193343048%_
                                                 _%$%hd342224342995%_)
                                                (_%$%g342194343049%_
                                                 _%$%hd342215342971%_)
                                                (_%$%g342195343050%_
                                                 _%$%hd342206342947%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g342195343050%_
                                                        'apply))
                                                     (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g342194343049%_
                                                        'call-method))
                                                     (let ((__tmp351407
                                                            (##unchecked-structure-ref
                                                             _%self342125%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g342193343048%_
                                                        __tmp351407)))
                                                (_%__kont350638350639%_
                                                 _%$%g342191343046%_
                                                 _%$%g342192343047%_
                                                 _%$%g342193343048%_
                                                 _%$%g342194343049%_
                                                 _%$%g342195343050%_)
                                                (_%__kont350650350651%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop342238343029%_
                             _%$%target342235343024%_
                             '())))))
                     (_%__match350805350806%_
                      (lambda (_%$%e342196342920%_
                               _%$%hd342197342923%_
                               _%$%tl342198342925%_
                               _%$%e342199342928%_
                               _%$%hd342200342931%_
                               _%$%tl342201342933%_
                               _%$%e342202342936%_
                               _%$%hd342203342939%_
                               _%$%tl342204342941%_
                               _%$%e342205342944%_
                               _%$%hd342206342947%_
                               _%$%tl342207342949%_
                               _%$%e342208342952%_
                               _%$%hd342209342955%_
                               _%$%tl342210342957%_
                               _%$%e342211342960%_
                               _%$%hd342212342963%_
                               _%$%tl342213342965%_
                               _%$%e342214342968%_
                               _%$%hd342215342971%_
                               _%$%tl342216342973%_
                               _%$%e342217342976%_
                               _%$%hd342218342979%_
                               _%$%tl342219342981%_
                               _%$%e342220342984%_
                               _%$%hd342221342987%_
                               _%$%tl342222342989%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#ref
                               _%$%hd342221342987%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl342222342989%_))
                                (let ((_%$%e342223342992%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl342222342989%_))))
                                  (let ((_%$%tl342225342997%_
                                         (##cdr _%$%e342223342992%_))
                                        (_%$%hd342224342995%_
                                         (##car _%$%e342223342992%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl342225342997%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl342219342981%_))
                                            (let ((_%$%e342226343000%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl342219342981%_))))
                                              (let ((_%$%tl342228343005%_
                                                     (##cdr _%$%e342226343000%_))
                                                    (_%$%hd342227343003%_
                                                     (##car _%$%e342226343000%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd342227343003%_))
                                                    (let ((_%$%e342229343008%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd342227343003%_))))
                                                      (let ((_%$%tl342231343013%_
                                                             (##cdr _%$%e342229343008%_))
                                                            (_%$%hd342230343011%_
                                                             (##car _%$%e342229343008%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd342230343011%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#quote
                           _%$%hd342230343011%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl342231343013%_))
                            (let ((_%$%e342232343016%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl342231343013%_))))
                              (let ((_%$%tl342234343021%_
                                     (##cdr _%$%e342232343016%_))
                                    (_%$%hd342233343019%_
                                     (##car _%$%e342232343016%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl342234343021%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl342228343005%_))
                                        (let ((_%__splice350640350641%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl342228343005%_
                                                  '0))))
                                          (let ((_%$%tl342237343026%_
                                                 (##vector-ref
                                                  _%__splice350640350641%_
                                                  '1))
                                                (_%$%target342235343024%_
                                                 (##vector-ref
                                                  _%__splice350640350641%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl342237343026%_))
                                                (_%__match350847350848%_
                                                 _%$%e342196342920%_
                                                 _%$%hd342197342923%_
                                                 _%$%tl342198342925%_
                                                 _%$%e342199342928%_
                                                 _%$%hd342200342931%_
                                                 _%$%tl342201342933%_
                                                 _%$%e342202342936%_
                                                 _%$%hd342203342939%_
                                                 _%$%tl342204342941%_
                                                 _%$%e342205342944%_
                                                 _%$%hd342206342947%_
                                                 _%$%tl342207342949%_
                                                 _%$%e342208342952%_
                                                 _%$%hd342209342955%_
                                                 _%$%tl342210342957%_
                                                 _%$%e342211342960%_
                                                 _%$%hd342212342963%_
                                                 _%$%tl342213342965%_
                                                 _%$%e342214342968%_
                                                 _%$%hd342215342971%_
                                                 _%$%tl342216342973%_
                                                 _%$%e342217342976%_
                                                 _%$%hd342218342979%_
                                                 _%$%tl342219342981%_
                                                 _%$%e342220342984%_
                                                 _%$%hd342221342987%_
                                                 _%$%tl342222342989%_
                                                 _%$%e342223342992%_
                                                 _%$%hd342224342995%_
                                                 _%$%tl342225342997%_
                                                 _%$%e342226343000%_
                                                 _%$%hd342227343003%_
                                                 _%$%tl342228343005%_
                                                 _%$%e342229343008%_
                                                 _%$%hd342230343011%_
                                                 _%$%tl342231343013%_
                                                 _%$%e342232343016%_
                                                 _%$%hd342233343019%_
                                                 _%$%tl342234343021%_
                                                 _%__splice350640350641%_
                                                 _%$%target342235343024%_
                                                 _%$%tl342237343026%_)
                                                (_%__kont350650350651%_))))
                                        (_%__kont350650350651%_))
                                    (_%__kont350650350651%_))))
                            (_%__kont350650350651%_))
                        (_%__kont350650350651%_))
                    (_%__kont350650350651%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont350650350651%_))))
                                            (_%__match351129351130%_
                                             _%$%e342196342920%_
                                             _%$%hd342197342923%_
                                             _%$%tl342198342925%_
                                             _%$%e342199342928%_
                                             _%$%hd342200342931%_
                                             _%$%tl342201342933%_
                                             _%$%e342202342936%_
                                             _%$%hd342203342939%_
                                             _%$%tl342204342941%_
                                             _%$%e342205342944%_
                                             _%$%hd342206342947%_
                                             _%$%tl342207342949%_
                                             _%$%e342208342952%_
                                             _%$%hd342209342955%_
                                             _%$%tl342210342957%_
                                             _%$%e342211342960%_
                                             _%$%hd342212342963%_
                                             _%$%tl342213342965%_
                                             _%$%e342214342968%_
                                             _%$%hd342215342971%_
                                             _%$%tl342216342973%_
                                             _%$%e342217342976%_
                                             _%$%hd342218342979%_
                                             _%$%tl342219342981%_))
                                        (_%__match351129351130%_
                                         _%$%e342196342920%_
                                         _%$%hd342197342923%_
                                         _%$%tl342198342925%_
                                         _%$%e342199342928%_
                                         _%$%hd342200342931%_
                                         _%$%tl342201342933%_
                                         _%$%e342202342936%_
                                         _%$%hd342203342939%_
                                         _%$%tl342204342941%_
                                         _%$%e342205342944%_
                                         _%$%hd342206342947%_
                                         _%$%tl342207342949%_
                                         _%$%e342208342952%_
                                         _%$%hd342209342955%_
                                         _%$%tl342210342957%_
                                         _%$%e342211342960%_
                                         _%$%hd342212342963%_
                                         _%$%tl342213342965%_
                                         _%$%e342214342968%_
                                         _%$%hd342215342971%_
                                         _%$%tl342216342973%_
                                         _%$%e342217342976%_
                                         _%$%hd342218342979%_
                                         _%$%tl342219342981%_))))
                                (_%__match351129351130%_
                                 _%$%e342196342920%_
                                 _%$%hd342197342923%_
                                 _%$%tl342198342925%_
                                 _%$%e342199342928%_
                                 _%$%hd342200342931%_
                                 _%$%tl342201342933%_
                                 _%$%e342202342936%_
                                 _%$%hd342203342939%_
                                 _%$%tl342204342941%_
                                 _%$%e342205342944%_
                                 _%$%hd342206342947%_
                                 _%$%tl342207342949%_
                                 _%$%e342208342952%_
                                 _%$%hd342209342955%_
                                 _%$%tl342210342957%_
                                 _%$%e342211342960%_
                                 _%$%hd342212342963%_
                                 _%$%tl342213342965%_
                                 _%$%e342214342968%_
                                 _%$%hd342215342971%_
                                 _%$%tl342216342973%_
                                 _%$%e342217342976%_
                                 _%$%hd342218342979%_
                                 _%$%tl342219342981%_))
                            (_%__match350915350916%_
                             _%$%e342196342920%_
                             _%$%hd342197342923%_
                             _%$%tl342198342925%_
                             _%$%e342199342928%_
                             _%$%hd342200342931%_
                             _%$%tl342201342933%_
                             _%$%e342202342936%_
                             _%$%hd342203342939%_
                             _%$%tl342204342941%_
                             _%$%e342205342944%_
                             _%$%hd342206342947%_
                             _%$%tl342207342949%_
                             _%$%e342208342952%_
                             _%$%hd342209342955%_
                             _%$%tl342210342957%_
                             _%$%e342211342960%_
                             _%$%hd342212342963%_
                             _%$%tl342213342965%_
                             _%$%e342214342968%_
                             _%$%hd342215342971%_
                             _%$%tl342216342973%_
                             _%$%e342217342976%_
                             _%$%hd342218342979%_
                             _%$%tl342219342981%_
                             _%$%e342220342984%_
                             _%$%hd342221342987%_
                             _%$%tl342222342989%_))))
                     (_%__match350737350738%_
                      (lambda (_%$%e342152343145%_
                               _%$%hd342153343148%_
                               _%$%tl342154343150%_
                               _%$%e342155343153%_
                               _%$%hd342156343156%_
                               _%$%tl342157343158%_
                               _%$%e342158343161%_
                               _%$%hd342159343164%_
                               _%$%tl342160343166%_
                               _%$%e342161343169%_
                               _%$%hd342162343172%_
                               _%$%tl342163343174%_
                               _%$%e342164343177%_
                               _%$%hd342165343180%_
                               _%$%tl342166343182%_
                               _%$%e342167343185%_
                               _%$%hd342168343188%_
                               _%$%tl342169343190%_
                               _%$%e342170343193%_
                               _%$%hd342171343196%_
                               _%$%tl342172343198%_
                               _%$%e342173343201%_
                               _%$%hd342174343204%_
                               _%$%tl342175343206%_
                               _%$%e342176343209%_
                               _%$%hd342177343212%_
                               _%$%tl342178343214%_
                               _%$%e342179343217%_
                               _%$%hd342180343220%_
                               _%$%tl342181343222%_
                               _%__splice350636350637%_
                               _%$%target342182343225%_
                               _%$%tl342184343227%_)
                        (letrec ((_%$%loop342185343230%_
                                  (lambda (_%$%hd342183343233%_
                                           _%$%args342189343235%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd342183343233%_))
                                        (let ((_%$%e342186343237%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd342183343233%_))))
                                          (let ((_%$%lp-tl342188343242%_
                                                 (##cdr _%$%e342186343237%_))
                                                (_%$%lp-hd342187343240%_
                                                 (##car _%$%e342186343237%_)))
                                            (let ((__tmp351408
                                                   (cons _%$%lp-hd342187343240%_
                                                         _%$%args342189343235%_)))
                                              (declare (not safe))
                                              (_%$%loop342185343230%_
                                               _%$%lp-tl342188343242%_
                                               __tmp351408))))
                                        (let ((_%$%args342190343245%_
                                               (reverse _%$%args342189343235%_)))
                                          (let ((_%$%g342148343247%_
                                                 _%$%args342190343245%_)
                                                (_%$%g342149343248%_
                                                 _%$%hd342180343220%_)
                                                (_%$%g342150343249%_
                                                 _%$%hd342171343196%_)
                                                (_%$%g342151343250%_
                                                 _%$%hd342162343172%_))
                                            (if (and (let ()
                                                       (##fast-call
                                                        gxc#runtime-identifier=?
                                                        _%$%g342151343250%_
                                                        'call-method))
                                                     (let ((__tmp351409
                                                            (##unchecked-structure-ref
                                                             _%self342125%_
                                                             '1
                                                             '#f
                                                             '#f)))
                                                       (##fast-call
                                                        gxc#compile-free-identifier=?
                                                        _%$%g342150343249%_
                                                        __tmp351409)))
                                                (_%__kont350634350635%_
                                                 _%$%g342148343247%_
                                                 _%$%g342149343248%_
                                                 _%$%g342150343249%_
                                                 _%$%g342151343250%_)
                                                (_%__match350925350926%_
                                                 _%$%e342152343145%_
                                                 _%$%hd342153343148%_
                                                 _%$%tl342154343150%_
                                                 _%$%e342155343153%_
                                                 _%$%hd342156343156%_
                                                 _%$%tl342157343158%_
                                                 _%$%e342158343161%_
                                                 _%$%hd342159343164%_
                                                 _%$%tl342160343166%_
                                                 _%$%e342161343169%_
                                                 _%$%hd342162343172%_
                                                 _%$%tl342163343174%_
                                                 _%$%e342164343177%_
                                                 _%$%hd342165343180%_
                                                 _%$%tl342166343182%_
                                                 _%$%e342167343185%_
                                                 _%$%hd342168343188%_
                                                 _%$%tl342169343190%_
                                                 _%$%e342170343193%_
                                                 _%$%hd342171343196%_
                                                 _%$%tl342172343198%_
                                                 _%$%e342173343201%_
                                                 _%$%hd342174343204%_
                                                 _%$%tl342175343206%_
                                                 _%$%e342176343209%_
                                                 _%$%hd342177343212%_
                                                 _%$%tl342178343214%_
                                                 _%$%e342179343217%_
                                                 _%$%hd342180343220%_
                                                 _%$%tl342181343222%_))))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop342185343230%_
                             _%$%target342182343225%_
                             '()))))))
                (if (let () (##fast-call gx#stx-pair? _%__stx350632350633%_))
                    (let ((_%$%e342152343145%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx350632350633%_))))
                      (let ((_%$%tl342154343150%_ (##cdr _%$%e342152343145%_))
                            (_%$%hd342153343148%_ (##car _%$%e342152343145%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl342154343150%_))
                            (let ((_%$%e342155343153%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl342154343150%_))))
                              (let ((_%$%tl342157343158%_
                                     (##cdr _%$%e342155343153%_))
                                    (_%$%hd342156343156%_
                                     (##car _%$%e342155343153%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd342156343156%_))
                                    (let ((_%$%e342158343161%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd342156343156%_))))
                                      (let ((_%$%tl342160343166%_
                                             (##cdr _%$%e342158343161%_))
                                            (_%$%hd342159343164%_
                                             (##car _%$%e342158343161%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#identifier?
                                               _%$%hd342159343164%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-eq?
                                                   '%#ref
                                                   _%$%hd342159343164%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%tl342160343166%_))
                                                    (let ((_%$%e342161343169%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%tl342160343166%_))))
                                                      (let ((_%$%tl342163343174%_
                                                             (##cdr _%$%e342161343169%_))
                                                            (_%$%hd342162343172%_
                                                             (##car _%$%e342161343169%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-null?
                                                               _%$%tl342163343174%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-pair? _%$%tl342157343158%_))
                        (let ((_%$%e342164343177%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl342157343158%_))))
                          (let ((_%$%tl342166343182%_
                                 (##cdr _%$%e342164343177%_))
                                (_%$%hd342165343180%_
                                 (##car _%$%e342164343177%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd342165343180%_))
                                (let ((_%$%e342167343185%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd342165343180%_))))
                                  (let ((_%$%tl342169343190%_
                                         (##cdr _%$%e342167343185%_))
                                        (_%$%hd342168343188%_
                                         (##car _%$%e342167343185%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd342168343188%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#ref
                                               _%$%hd342168343188%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl342169343190%_))
                                                (let ((_%$%e342170343193%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl342169343190%_))))
                                                  (let ((_%$%tl342172343198%_
                                                         (##cdr _%$%e342170343193%_))
                                                        (_%$%hd342171343196%_
                                                         (##car _%$%e342170343193%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl342172343198%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl342166343182%_))
                                                            (let ((_%$%e342173343201%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl342166343182%_))))
                      (let ((_%$%tl342175343206%_ (##cdr _%$%e342173343201%_))
                            (_%$%hd342174343204%_ (##car _%$%e342173343201%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd342174343204%_))
                            (let ((_%$%e342176343209%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd342174343204%_))))
                              (let ((_%$%tl342178343214%_
                                     (##cdr _%$%e342176343209%_))
                                    (_%$%hd342177343212%_
                                     (##car _%$%e342176343209%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd342177343212%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#quote
                                           _%$%hd342177343212%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl342178343214%_))
                                            (let ((_%$%e342179343217%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl342178343214%_))))
                                              (let ((_%$%tl342181343222%_
                                                     (##cdr _%$%e342179343217%_))
                                                    (_%$%hd342180343220%_
                                                     (##car _%$%e342179343217%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl342181343222%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair/null?
                                                           _%$%tl342175343206%_))
                                                        (let ((_%__splice350636350637%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gx#syntax-split-splice->vector
                          _%$%tl342175343206%_
                          '0))))
                  (let ((_%$%tl342184343227%_
                         (##vector-ref _%__splice350636350637%_ '1))
                        (_%$%target342182343225%_
                         (##vector-ref _%__splice350636350637%_ '0)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl342184343227%_))
                        (_%__match350737350738%_
                         _%$%e342152343145%_
                         _%$%hd342153343148%_
                         _%$%tl342154343150%_
                         _%$%e342155343153%_
                         _%$%hd342156343156%_
                         _%$%tl342157343158%_
                         _%$%e342158343161%_
                         _%$%hd342159343164%_
                         _%$%tl342160343166%_
                         _%$%e342161343169%_
                         _%$%hd342162343172%_
                         _%$%tl342163343174%_
                         _%$%e342164343177%_
                         _%$%hd342165343180%_
                         _%$%tl342166343182%_
                         _%$%e342167343185%_
                         _%$%hd342168343188%_
                         _%$%tl342169343190%_
                         _%$%e342170343193%_
                         _%$%hd342171343196%_
                         _%$%tl342172343198%_
                         _%$%e342173343201%_
                         _%$%hd342174343204%_
                         _%$%tl342175343206%_
                         _%$%e342176343209%_
                         _%$%hd342177343212%_
                         _%$%tl342178343214%_
                         _%$%e342179343217%_
                         _%$%hd342180343220%_
                         _%$%tl342181343222%_
                         _%__splice350636350637%_
                         _%$%target342182343225%_
                         _%$%tl342184343227%_)
                        (_%__match350925350926%_
                         _%$%e342152343145%_
                         _%$%hd342153343148%_
                         _%$%tl342154343150%_
                         _%$%e342155343153%_
                         _%$%hd342156343156%_
                         _%$%tl342157343158%_
                         _%$%e342158343161%_
                         _%$%hd342159343164%_
                         _%$%tl342160343166%_
                         _%$%e342161343169%_
                         _%$%hd342162343172%_
                         _%$%tl342163343174%_
                         _%$%e342164343177%_
                         _%$%hd342165343180%_
                         _%$%tl342166343182%_
                         _%$%e342167343185%_
                         _%$%hd342168343188%_
                         _%$%tl342169343190%_
                         _%$%e342170343193%_
                         _%$%hd342171343196%_
                         _%$%tl342172343198%_
                         _%$%e342173343201%_
                         _%$%hd342174343204%_
                         _%$%tl342175343206%_
                         _%$%e342176343209%_
                         _%$%hd342177343212%_
                         _%$%tl342178343214%_
                         _%$%e342179343217%_
                         _%$%hd342180343220%_
                         _%$%tl342181343222%_))))
                (_%__match350925350926%_
                 _%$%e342152343145%_
                 _%$%hd342153343148%_
                 _%$%tl342154343150%_
                 _%$%e342155343153%_
                 _%$%hd342156343156%_
                 _%$%tl342157343158%_
                 _%$%e342158343161%_
                 _%$%hd342159343164%_
                 _%$%tl342160343166%_
                 _%$%e342161343169%_
                 _%$%hd342162343172%_
                 _%$%tl342163343174%_
                 _%$%e342164343177%_
                 _%$%hd342165343180%_
                 _%$%tl342166343182%_
                 _%$%e342167343185%_
                 _%$%hd342168343188%_
                 _%$%tl342169343190%_
                 _%$%e342170343193%_
                 _%$%hd342171343196%_
                 _%$%tl342172343198%_
                 _%$%e342173343201%_
                 _%$%hd342174343204%_
                 _%$%tl342175343206%_
                 _%$%e342176343209%_
                 _%$%hd342177343212%_
                 _%$%tl342178343214%_
                 _%$%e342179343217%_
                 _%$%hd342180343220%_
                 _%$%tl342181343222%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__match351129351130%_
                                                     _%$%e342152343145%_
                                                     _%$%hd342153343148%_
                                                     _%$%tl342154343150%_
                                                     _%$%e342155343153%_
                                                     _%$%hd342156343156%_
                                                     _%$%tl342157343158%_
                                                     _%$%e342158343161%_
                                                     _%$%hd342159343164%_
                                                     _%$%tl342160343166%_
                                                     _%$%e342161343169%_
                                                     _%$%hd342162343172%_
                                                     _%$%tl342163343174%_
                                                     _%$%e342164343177%_
                                                     _%$%hd342165343180%_
                                                     _%$%tl342166343182%_
                                                     _%$%e342167343185%_
                                                     _%$%hd342168343188%_
                                                     _%$%tl342169343190%_
                                                     _%$%e342170343193%_
                                                     _%$%hd342171343196%_
                                                     _%$%tl342172343198%_
                                                     _%$%e342173343201%_
                                                     _%$%hd342174343204%_
                                                     _%$%tl342175343206%_))))
                                            (_%__match351129351130%_
                                             _%$%e342152343145%_
                                             _%$%hd342153343148%_
                                             _%$%tl342154343150%_
                                             _%$%e342155343153%_
                                             _%$%hd342156343156%_
                                             _%$%tl342157343158%_
                                             _%$%e342158343161%_
                                             _%$%hd342159343164%_
                                             _%$%tl342160343166%_
                                             _%$%e342161343169%_
                                             _%$%hd342162343172%_
                                             _%$%tl342163343174%_
                                             _%$%e342164343177%_
                                             _%$%hd342165343180%_
                                             _%$%tl342166343182%_
                                             _%$%e342167343185%_
                                             _%$%hd342168343188%_
                                             _%$%tl342169343190%_
                                             _%$%e342170343193%_
                                             _%$%hd342171343196%_
                                             _%$%tl342172343198%_
                                             _%$%e342173343201%_
                                             _%$%hd342174343204%_
                                             _%$%tl342175343206%_))
                                        (_%__match350805350806%_
                                         _%$%e342152343145%_
                                         _%$%hd342153343148%_
                                         _%$%tl342154343150%_
                                         _%$%e342155343153%_
                                         _%$%hd342156343156%_
                                         _%$%tl342157343158%_
                                         _%$%e342158343161%_
                                         _%$%hd342159343164%_
                                         _%$%tl342160343166%_
                                         _%$%e342161343169%_
                                         _%$%hd342162343172%_
                                         _%$%tl342163343174%_
                                         _%$%e342164343177%_
                                         _%$%hd342165343180%_
                                         _%$%tl342166343182%_
                                         _%$%e342167343185%_
                                         _%$%hd342168343188%_
                                         _%$%tl342169343190%_
                                         _%$%e342170343193%_
                                         _%$%hd342171343196%_
                                         _%$%tl342172343198%_
                                         _%$%e342173343201%_
                                         _%$%hd342174343204%_
                                         _%$%tl342175343206%_
                                         _%$%e342176343209%_
                                         _%$%hd342177343212%_
                                         _%$%tl342178343214%_))
                                    (_%__match351129351130%_
                                     _%$%e342152343145%_
                                     _%$%hd342153343148%_
                                     _%$%tl342154343150%_
                                     _%$%e342155343153%_
                                     _%$%hd342156343156%_
                                     _%$%tl342157343158%_
                                     _%$%e342158343161%_
                                     _%$%hd342159343164%_
                                     _%$%tl342160343166%_
                                     _%$%e342161343169%_
                                     _%$%hd342162343172%_
                                     _%$%tl342163343174%_
                                     _%$%e342164343177%_
                                     _%$%hd342165343180%_
                                     _%$%tl342166343182%_
                                     _%$%e342167343185%_
                                     _%$%hd342168343188%_
                                     _%$%tl342169343190%_
                                     _%$%e342170343193%_
                                     _%$%hd342171343196%_
                                     _%$%tl342172343198%_
                                     _%$%e342173343201%_
                                     _%$%hd342174343204%_
                                     _%$%tl342175343206%_))))
                            (_%__match351129351130%_
                             _%$%e342152343145%_
                             _%$%hd342153343148%_
                             _%$%tl342154343150%_
                             _%$%e342155343153%_
                             _%$%hd342156343156%_
                             _%$%tl342157343158%_
                             _%$%e342158343161%_
                             _%$%hd342159343164%_
                             _%$%tl342160343166%_
                             _%$%e342161343169%_
                             _%$%hd342162343172%_
                             _%$%tl342163343174%_
                             _%$%e342164343177%_
                             _%$%hd342165343180%_
                             _%$%tl342166343182%_
                             _%$%e342167343185%_
                             _%$%hd342168343188%_
                             _%$%tl342169343190%_
                             _%$%e342170343193%_
                             _%$%hd342171343196%_
                             _%$%tl342172343198%_
                             _%$%e342173343201%_
                             _%$%hd342174343204%_
                             _%$%tl342175343206%_))))
                    (_%__match351067351068%_
                     _%$%e342152343145%_
                     _%$%hd342153343148%_
                     _%$%tl342154343150%_
                     _%$%e342155343153%_
                     _%$%hd342156343156%_
                     _%$%tl342157343158%_
                     _%$%e342158343161%_
                     _%$%hd342159343164%_
                     _%$%tl342160343166%_
                     _%$%e342161343169%_
                     _%$%hd342162343172%_
                     _%$%tl342163343174%_
                     _%$%e342164343177%_
                     _%$%hd342165343180%_
                     _%$%tl342166343182%_
                     _%$%e342167343185%_
                     _%$%hd342168343188%_
                     _%$%tl342169343190%_
                     _%$%e342170343193%_
                     _%$%hd342171343196%_
                     _%$%tl342172343198%_))
                (_%__kont350650350651%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont350650350651%_))
                                            (_%__kont350650350651%_))
                                        (_%__kont350650350651%_))))
                                (_%__kont350650350651%_))))
                        (_%__kont350650350651%_))
                    (_%__kont350650350651%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont350650350651%_))
                                                (_%__kont350650350651%_))
                                            (_%__kont350650350651%_))))
                                    (_%__kont350650350651%_))))
                            (_%__kont350650350651%_))))
                    (_%__kont350650350651%_)))))))))
  (define gxc#subst-object-refs-call%
    (lambda (_%self342093%_ _%stx342094%_)
      (let ((_%self342103%_ _%self342093%_))
        (gxc#__subst-object-refs-call% _%self342103%_ _%stx342094%_)))))
