(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define CastError::t
    (let ((__tmp208602 (list Error::t)))
      (##fast-call
       make-class-type
       'CastError::t
       'CastError
       __tmp208602
       '()
       '()
       ':init!)))
  (define CastError?
    (let () (##fast-call __make-class-predicate CastError::t)))
  (define make-CastError
    (lambda _%$args208582%_
      (##apply make-instance CastError::t _%$args208582%_)))
  (define CastError-continuation
    (let ()
      (##fast-call __make-class-slot-accessor CastError::t 'continuation)))
  (define CastError-message
    (let () (##fast-call __make-class-slot-accessor CastError::t 'message)))
  (define CastError-irritants
    (let () (##fast-call __make-class-slot-accessor CastError::t 'irritants)))
  (define CastError-where
    (let () (##fast-call __make-class-slot-accessor CastError::t 'where)))
  (define CastError-continuation-set!
    (let ()
      (##fast-call __make-class-slot-mutator CastError::t 'continuation)))
  (define CastError-message-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'message)))
  (define CastError-irritants-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'irritants)))
  (define CastError-where-set!
    (let () (##fast-call __make-class-slot-mutator CastError::t 'where)))
  (define &CastError-continuation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'continuation)))
  (define &CastError-message
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'message)))
  (define &CastError-irritants
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       CastError::t
       'irritants)))
  (define &CastError-where
    (let ()
      (##fast-call __make-class-slot-unchecked-accessor CastError::t 'where)))
  (define &CastError-continuation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       CastError::t
       'continuation)))
  (define &CastError-message-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator CastError::t 'message)))
  (define &CastError-irritants-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       CastError::t
       'irritants)))
  (define &CastError-where-set!
    (let ()
      (##fast-call __make-class-slot-unchecked-mutator CastError::t 'where)))
  (define CastError:::init! Error:::init!)
  (let ()
    (##fast-call bind-method!__% CastError::t ':init! CastError:::init! '#f))
  (define raise-cast-error
    (lambda (_%where208456%_ _%message208457%_ . _%irritants208458%_)
      (let ((__tmp208603
             (let ((__obj208595 (##structure CastError::t '#f '#f '#f '#f)))
               (let ()
                 (declare (not safe))
                 (CastError:::init!
                  __obj208595
                  _%message208457%_
                  'where:
                  _%where208456%_
                  'irritants:
                  _%irritants208458%_))
               __obj208595)))
        (##fast-call raise __tmp208603))))
  (define interface-cast-error? CastError?)
  (define interface-instance::t
    (let ((__tmp208605 (list))
          (__tmp208604 (cons (cons 'struct: '#t) '((print: object)))))
      (##fast-call
       make-class-type
       'interface-instance::t
       'interface-instance
       __tmp208605
       '(object)
       __tmp208604
       '#f)))
  (define interface-instance?
    (let () (##fast-call __make-class-predicate interface-instance::t)))
  (define make-interface-instance
    (lambda _%$args208453%_
      (##apply make-instance interface-instance::t _%$args208453%_)))
  (define interface-instance-object
    (let ()
      (##fast-call __make-class-slot-accessor interface-instance::t 'object)))
  (define interface-instance-object-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-instance::t 'object)))
  (define &interface-instance-object
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-instance::t
       'object)))
  (define &interface-instance-object-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-instance::t
       'object)))
  (define interface-descriptor::t
    (let ((__tmp208607 (list))
          (__tmp208606
           (cons (cons 'struct: '#t)
                 (cons (cons 'final: '#t) '((print: type index))))))
      (##fast-call
       make-class-type
       'interface-descriptor::t
       'interface-descriptor
       __tmp208607
       '(type methods index)
       __tmp208606
       ':init!)))
  (define interface-descriptor?
    (let () (##fast-call __make-class-predicate interface-descriptor::t)))
  (define make-interface-descriptor
    (lambda _%$args208450%_
      (##apply make-instance interface-descriptor::t _%$args208450%_)))
  (define interface-descriptor-type
    (let ()
      (##fast-call __make-class-slot-accessor interface-descriptor::t 'type)))
  (define interface-descriptor-methods
    (let ()
      (##fast-call
       __make-class-slot-accessor
       interface-descriptor::t
       'methods)))
  (define interface-descriptor-index
    (let ()
      (##fast-call __make-class-slot-accessor interface-descriptor::t 'index)))
  (define interface-descriptor-type-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-descriptor::t 'type)))
  (define interface-descriptor-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       interface-descriptor::t
       'methods)))
  (define interface-descriptor-unchecked-index-set!
    (let ()
      (##fast-call __make-class-slot-mutator interface-descriptor::t 'index)))
  (define &interface-descriptor-type
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'type)))
  (define &interface-descriptor-methods
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'methods)))
  (define &interface-descriptor-index
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       interface-descriptor::t
       'index)))
  (define &interface-descriptor-type-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'type)))
  (define &interface-descriptor-methods-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'methods)))
  (define &interface-descriptor-unchecked-index-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       interface-descriptor::t
       'index)))
  (define __interface-descriptor-index-set!
    (lambda (_%$obj208425%_ _%index208426%_)
      (let* ((_%$obj208435%_ _%$obj208425%_) (_%index208440%_ _%index208426%_))
        (##unchecked-structure-set!
         _%$obj208435%_
         _%index208440%_
         '3
         '#f
         '#f))))
  (define interface-descriptor-index-set!
    (lambda (_%$obj208392%_ _%index208394%_)
      (let* ((_%$obj208407%_
              (let ((_%val208404%_ _%$obj208392%_))
                (if (##structure-direct-instance-of?
                     _%val208404%_
                     'interface-descriptor::t)
                    _%val208404%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/interface
                         'contract:
                         '(interface-descriptor? val)
                         'value:
                         _%val208404%_))
                      '#!void))))
             (_%index208415%_
              (let ((_%val208412%_ _%index208394%_))
                (if (fixnum? _%val208412%_)
                    _%val208412%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/runtime/interface
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val208412%_))
                      '#!void)))))
        (__interface-descriptor-index-set! _%$obj208407%_ _%index208415%_))))
  (define __next-interface-index (let ((_%val208389%_ '0)) _%val208389%_))
  (define __next-interface-index-lock (vector '0 '#f))
  (define __get-next-interface-index
    (lambda ()
      (let ()
        (declare (not interrupts-enabled))
        (let _%again208362%_ ((_%spin208365%_ '0))
          (if (##fx= (##vector-cas! __next-interface-index-lock '0 '1 '0) '0)
              (##vector-set! __next-interface-index-lock '1 (current-thread))
              (if (##fx< _%spin208365%_ '10)
                  (let ()
                    (##thread-yield!)
                    (let ((__tmp208608 (##fx+ _%spin208365%_ '1)))
                      (declare (not safe))
                      (_%again208362%_ __tmp208608)))
                  (let ((_%owner208371%_
                         (##vector-ref __next-interface-index-lock '1)))
                    (if (eq? _%owner208371%_ (macro-current-thread))
                        (##thread-deadlock-action!)
                        (if (macro-thread-end-condvar _%owner208371%_)
                            (let ()
                              (##thread-yield!)
                              (let ()
                                (declare (not safe))
                                (_%again208362%_ '0)))
                            (##thread-deadlock-action!))))))))
      (let ((_%$r208384%_
             (let ((_%index208377%_ __next-interface-index))
               (set! __next-interface-index
                     (let ((_%val208381%_
                            (let ((_g208587_ _%index208377%_) (_g208588_ '1))
                              (let ((_g208589_ (##fx+? _g208587_ _g208588_)))
                                (if _g208589_
                                    _g208589_
                                    (fx+ _g208587_ _g208588_))))))
                       _%val208381%_))
               _%index208377%_)))
        (let ()
          (declare (not interrupts-enabled))
          (begin
            (##vector-set! __next-interface-index-lock '1 '#f)
            (##vector-cas! __next-interface-index-lock '0 '0 '1)))
        _%$r208384%_)))
  (define interface-descriptor:::init!
    (lambda (_%self208309%_ _%type208310%_ _%methods208311%_)
      (let ((_%self208321%_ _%self208309%_))
        (##unchecked-structure-set! _%self208321%_ _%type208310%_ '1 '#f '#f)
        (##unchecked-structure-set!
         _%self208321%_
         _%methods208311%_
         '2
         '#f
         '#f)
        (let* ((_%$obj208334%_ _%self208321%_)
               (_%index208337%_ (__get-next-interface-index))
               (_%$obj208344%_
                (let ((_%val208341%_ _%$obj208334%_)) _%val208341%_))
               (_%index208355%_
                (let ((_%val208352%_ _%index208337%_)) _%val208352%_)))
          (##unchecked-structure-set!
           _%$obj208344%_
           _%index208355%_
           '3
           '#f
           '#f)))))
  (let ()
    (##fast-call
     bind-method!__%
     interface-descriptor::t
     ':init!
     interface-descriptor:::init!
     '#f))
  (define prototype-table::t
    (let ((__tmp208610 (list))
          (__tmp208609
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'prototype-table::t
       'prototype-table
       __tmp208610
       '(lock table)
       __tmp208609
       ':init!)))
  (define prototype-table?
    (let () (##fast-call __make-class-predicate prototype-table::t)))
  (define make-prototype-table
    (lambda _%$args208184%_
      (##apply make-instance prototype-table::t _%$args208184%_)))
  (define prototype-table-lock
    (let () (##fast-call __make-class-slot-accessor prototype-table::t 'lock)))
  (define prototype-table-table
    (let ()
      (##fast-call __make-class-slot-accessor prototype-table::t 'table)))
  (define prototype-table-lock-set!
    (let () (##fast-call __make-class-slot-mutator prototype-table::t 'lock)))
  (define prototype-table-table-set!
    (let () (##fast-call __make-class-slot-mutator prototype-table::t 'table)))
  (define &prototype-table-lock
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       prototype-table::t
       'lock)))
  (define &prototype-table-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       prototype-table::t
       'table)))
  (define &prototype-table-lock-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       prototype-table::t
       'lock)))
  (define &prototype-table-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       prototype-table::t
       'table)))
  (define prototype-table:::init!
    (lambda (_%self208161%_)
      (let ((_%self208171%_ _%self208161%_))
        (##unchecked-structure-set! _%self208171%_ (vector '0 '#f) '1 '#f '#f)
        (##unchecked-structure-set!
         _%self208171%_
         (##make-vector __next-interface-index '#f)
         '2
         '#f
         '#f))))
  (let ()
    (##fast-call
     bind-method!__%
     prototype-table::t
     ':init!
     prototype-table:::init!
     '#f))
  (define ____prototype-table-get
    (lambda (_%prototable208007%_ _%descriptor208008%_)
      (let* ((_%prototable208017%_ _%prototable208007%_)
             (_%descriptor208022%_ _%descriptor208008%_))
        (declare (not safe) (not interrupts-enabled))
        (let ((_%tab208033%_
               (##unchecked-structure-ref _%prototable208017%_ '2 '#f '#f))
              (_%index208034%_
               (##unchecked-structure-ref _%descriptor208022%_ '3 '#f '#f)))
          (if (##fx< _%index208034%_ (vector-length _%tab208033%_))
              (if (##fx<= '0 _%index208034%_)
                  (##vector-ref _%tab208033%_ _%index208034%_)
                  (vector-ref _%tab208033%_ _%index208034%_))
              '#f)))))
  (define __prototype-table-get
    (lambda (_%prototable207982%_ _%descriptor207983%_)
      (let* ((_%prototable207992%_ _%prototable207982%_)
             (_%descriptor207997%_ _%descriptor207983%_))
        (____prototype-table-get _%prototable207992%_ _%descriptor207997%_))))
  (define ____prototype-table-set!
    (lambda (_%prototable207919%_ _%descriptor207920%_ _%prototype207921%_)
      (let* ((_%prototable207930%_ _%prototable207919%_)
             (_%descriptor207935%_ _%descriptor207920%_))
        (declare (not safe))
        (let ((_%lock207946%_
               (##unchecked-structure-ref _%prototable207930%_ '1 '#f '#f))
              (_%index207947%_
               (##unchecked-structure-ref _%descriptor207935%_ '3 '#f '#f)))
          (let ()
            (declare (not interrupts-enabled))
            (let _%again207954%_ ((_%spin207957%_ '0))
              (if (##fx= (##vector-cas! _%lock207946%_ '0 '1 '0) '0)
                  (##vector-set! _%lock207946%_ '1 (current-thread))
                  (if (##fx< _%spin207957%_ '10)
                      (let ()
                        (##thread-yield!)
                        (_%again207954%_ (##fx+ _%spin207957%_ '1)))
                      (let ((_%owner207963%_ (##vector-ref _%lock207946%_ '1)))
                        (if (eq? _%owner207963%_ (macro-current-thread))
                            (##thread-deadlock-action!)
                            (if (macro-thread-end-condvar _%owner207963%_)
                                (let () (##thread-yield!) (_%again207954%_ '0))
                                (##thread-deadlock-action!))))))))
          (let ((_%$r207977%_
                 (let ((_%tab207969%_
                        (##unchecked-structure-ref
                         _%prototable207930%_
                         '2
                         '#f
                         '#f)))
                   (if (##fx< _%index207947%_ (vector-length _%tab207969%_))
                       (vector-set!
                        _%tab207969%_
                        _%index207947%_
                        _%prototype207921%_)
                       (let ((_%new-size207971%_ __next-interface-index))
                         (if (##fx< _%index207947%_ _%new-size207971%_)
                             (let ((_%new-tab207975%_
                                    (##make-vector _%new-size207971%_ '#f)))
                               (subvector-move!
                                _%tab207969%_
                                '0
                                (vector-length _%tab207969%_)
                                _%new-tab207975%_
                                '0)
                               (if (##fx<= '0 _%index207947%_)
                                   (begin
                                     (##vector-set!
                                      _%new-tab207975%_
                                      _%index207947%_
                                      _%prototype207921%_)
                                     '#!void)
                                   (vector-set!
                                    _%new-tab207975%_
                                    _%index207947%_
                                    _%prototype207921%_))
                               (##unchecked-structure-set!
                                _%prototable207930%_
                                _%new-tab207975%_
                                '2
                                '#f
                                '#f))
                             (error '"interface index out of range"
                                    'interface:
                                    _%descriptor207935%_
                                    'index:
                                    _%index207947%_
                                    'max-index:
                                    _%new-size207971%_)))))))
            (let ()
              (declare (not interrupts-enabled))
              (begin
                (##vector-set! _%lock207946%_ '1 '#f)
                (##vector-cas! _%lock207946%_ '0 '0 '1)))
            _%$r207977%_)))))
  (define __prototype-table-set!
    (lambda (_%prototable207893%_ _%descriptor207894%_ _%prototype207895%_)
      (let* ((_%prototable207904%_ _%prototable207893%_)
             (_%descriptor207909%_ _%descriptor207894%_))
        (____prototype-table-set!
         _%prototable207904%_
         _%descriptor207909%_
         _%prototype207895%_))))
  (define interface-subclass?
    (lambda (_%klass207886%_)
      (let ((_%$%super207887207889%_ (##type-super _%klass207886%_)))
        (if _%$%super207887207889%_
            (let ((_%super207891%_ _%$%super207887207889%_))
              (##fast-call __substruct? _%super207891%_ interface-instance::t))
            '#f))))
  (define class-type-interface-table
    (lambda (_%klass207874%_)
      (let ((_%$e207876%_
             (##unchecked-structure-ref _%klass207874%_ '13 '#f '#f)))
        (if _%$e207876%_
            _%$e207876%_
            (let ((_%tab207880%_
                   (let ((__obj208599
                          (##structure prototype-table::t '#f '#f)))
                     (prototype-table:::init! __obj208599)
                     __obj208599)))
              (##unchecked-structure-set!
               _%klass207874%_
               _%tab207880%_
               '13
               '#f
               '#f)
              _%tab207880%_)))))
  (define create-prototype
    (lambda (_%descriptor207574%_ _%klass207575%_ _%obj-klass207576%_)
      (let ((_%method-table207592%_
             (let* ((_%klass207578%_ _%obj-klass207576%_)
                    (_%klass207585%_
                     (let ((_%val207582%_ _%klass207578%_))
                       (if (##structure-instance-of? _%val207582%_ 'class)
                           _%val207582%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/interface
                                'contract:
                                '(class-type? val)
                                'value:
                                _%val207582%_))
                             '#!void)))))
               (##fast-call __specialize-class _%klass207585%_))))
        (let _%loop207595%_ ((_%count207598%_ '0)
                             (_%rest207600%_
                              (##unchecked-structure-ref
                               _%descriptor207574%_
                               '2
                               '#f
                               '#f))
                             (_%methods207602%_ '()))
          (let* ((_%count207614%_ _%count207598%_)
                 (_%$%rest207625207633%_ _%rest207600%_)
                 (_%$%else207627207740%_
                  (lambda ()
                    (let ((_%prototype207641%_
                           (let ((__obj208600
                                  (##make-structure
                                   _%klass207575%_
                                   (##fx+ _%count207614%_ '2))))
                             (let ()
                               (##fast-call __object-fill! __obj208600 '#f))
                             __obj208600)))
                      (let _%loop207649%_ ((_%off207651%_
                                            (##fx+ _%count207614%_ '1))
                                           (_%rest207653%_ _%methods207602%_))
                        (let* ((_%off207663%_ _%off207651%_)
                               (_%$%rest207674207682%_ _%rest207653%_)
                               (_%$%else207676207721%_
                                (lambda ()
                                  (let ((_%tab207690%_
                                         (class-type-interface-table
                                          _%obj-klass207576%_)))
                                    (let* ((_%prototable207693%_ _%tab207690%_)
                                           (_%descriptor207696%_
                                            _%descriptor207574%_)
                                           (_%prototype207699%_
                                            _%prototype207641%_)
                                           (_%prototable207703%_
                                            _%prototable207693%_)
                                           (_%descriptor207715%_
                                            _%descriptor207696%_))
                                      (____prototype-table-set!
                                       _%prototable207703%_
                                       _%descriptor207715%_
                                       _%prototype207699%_))
                                    _%prototype207641%_)))
                               (_%$%K207678207728%_
                                (lambda (_%rest207724%_ _%method207725%_)
                                  (##unchecked-structure-set!
                                   _%prototype207641%_
                                   _%method207725%_
                                   _%off207663%_
                                   _%klass207575%_
                                   '#f)
                                  (let ((__tmp208611 (##fx- _%off207663%_ '1)))
                                    (declare (not safe))
                                    (_%loop207649%_
                                     __tmp208611
                                     _%rest207724%_)))))
                          (if (pair? _%$%rest207674207682%_)
                              (let ((_%$%hd207679207731%_
                                     (##car _%$%rest207674207682%_))
                                    (_%$%tl207680207733%_
                                     (##cdr _%$%rest207674207682%_)))
                                (let* ((_%method207736%_ _%$%hd207679207731%_)
                                       (_%rest207738%_ _%$%tl207680207733%_))
                                  (declare (not safe))
                                  (_%$%K207678207728%_
                                   _%rest207738%_
                                   _%method207736%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else207676207721%_))))))))
                 (_%$%K207629207862%_
                  (lambda (_%rest207743%_ _%method-spec207744%_)
                    (if (pair? _%method-spec207744%_)
                        (let _%loop-inner207748%_ ((_%methods-rest207751%_
                                                    _%method-spec207744%_))
                          (let* ((_%$%methods-rest207753207761%_
                                  _%methods-rest207751%_)
                                 (_%$%else207755207803%_
                                  (lambda ()
                                    (let ((_%tab207769%_
                                           (class-type-interface-table
                                            _%obj-klass207576%_)))
                                      (let* ((_%prototable207771%_
                                              _%tab207769%_)
                                             (_%descriptor207774%_
                                              _%descriptor207574%_)
                                             (_%prototype207777%_ '#!void)
                                             (_%prototable207781%_
                                              _%prototable207771%_)
                                             (_%descriptor207797%_
                                              _%descriptor207774%_))
                                        (____prototype-table-set!
                                         _%prototable207781%_
                                         _%descriptor207797%_
                                         _%prototype207777%_))
                                      (let ()
                                        (raise-cast-error
                                         'create-prototype
                                         '"cannot create interface prototype; missing method"
                                         'interface:
                                         _%descriptor207574%_
                                         'class:
                                         _%obj-klass207576%_
                                         'method:
                                         _%method-spec207744%_)
                                        '#!void))))
                                 (_%$%K207757207816%_
                                  (lambda (_%methods-rest207806%_
                                           _%method-name207807%_)
                                    (let ((_%$e207810%_
                                           (let ()
                                             (##fast-call
                                              symbolic-table-ref
                                              _%method-table207592%_
                                              _%method-name207807%_
                                              '#f))))
                                      (if _%$e207810%_
                                          (let ((_%method207813%_
                                                 _%$e207810%_))
                                            (let ((__tmp208613
                                                   (##fx+ _%count207614%_ '1))
                                                  (__tmp208612
                                                   (cons _%method207813%_
                                                         _%methods207602%_)))
                                              (declare (not safe))
                                              (_%loop207595%_
                                               __tmp208613
                                               _%rest207743%_
                                               __tmp208612)))
                                          (let ()
                                            (declare (not safe))
                                            (_%loop-inner207748%_
                                             _%methods-rest207806%_)))))))
                            (if (pair? _%$%methods-rest207753207761%_)
                                (let ((_%$%hd207758207819%_
                                       (##car _%$%methods-rest207753207761%_))
                                      (_%$%tl207759207821%_
                                       (##cdr _%$%methods-rest207753207761%_)))
                                  (let* ((_%method-name207824%_
                                          _%$%hd207758207819%_)
                                         (_%methods-rest207826%_
                                          _%$%tl207759207821%_))
                                    (declare (not safe))
                                    (_%$%K207757207816%_
                                     _%methods-rest207826%_
                                     _%method-name207824%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else207755207803%_)))))
                        (let ((_%$e207828%_
                               (let ()
                                 (##fast-call
                                  symbolic-table-ref
                                  _%method-table207592%_
                                  _%method-spec207744%_
                                  '#f))))
                          (if _%$e207828%_
                              (let ((_%method207831%_ _%$e207828%_))
                                (let ((__tmp208615 (##fx+ _%count207614%_ '1))
                                      (__tmp208614
                                       (cons _%method207831%_
                                             _%methods207602%_)))
                                  (declare (not safe))
                                  (_%loop207595%_
                                   __tmp208615
                                   _%rest207743%_
                                   __tmp208614)))
                              (let ((_%tab207834%_
                                     (class-type-interface-table
                                      _%obj-klass207576%_)))
                                (let* ((_%prototable207836%_ _%tab207834%_)
                                       (_%descriptor207839%_
                                        _%descriptor207574%_)
                                       (_%prototype207842%_ '#!void)
                                       (_%prototable207846%_
                                        _%prototable207836%_)
                                       (_%descriptor207856%_
                                        _%descriptor207839%_))
                                  (____prototype-table-set!
                                   _%prototable207846%_
                                   _%descriptor207856%_
                                   _%prototype207842%_))
                                (let ()
                                  (raise-cast-error
                                   'create-prototype
                                   '"cannot create interface prototype; missing method"
                                   'interface:
                                   _%descriptor207574%_
                                   'class:
                                   _%obj-klass207576%_
                                   'method:
                                   _%method-spec207744%_)
                                  '#!void))))))))
            (if (pair? _%$%rest207625207633%_)
                (let ((_%$%hd207630207865%_ (##car _%$%rest207625207633%_))
                      (_%$%tl207631207867%_ (##cdr _%$%rest207625207633%_)))
                  (let* ((_%method-spec207870%_ _%$%hd207630207865%_)
                         (_%rest207872%_ _%$%tl207631207867%_))
                    (declare (not safe))
                    (_%$%K207629207862%_
                     _%rest207872%_
                     _%method-spec207870%_)))
                (let () (declare (not safe)) (_%$%else207627207740%_))))))))
  (define try-create-prototype
    (lambda (_%descriptor207274%_ _%klass207275%_ _%obj-klass207276%_)
      (let ((_%method-table207292%_
             (let* ((_%klass207278%_ _%obj-klass207276%_)
                    (_%klass207285%_
                     (let ((_%val207282%_ _%klass207278%_))
                       (if (##structure-instance-of? _%val207282%_ 'class)
                           _%val207282%_
                           (begin
                             (let ()
                               (declare (not safe))
                               (raise-contract-violation-error
                                '"contract violation"
                                'context:
                                'gerbil/runtime/interface
                                'contract:
                                '(class-type? val)
                                'value:
                                _%val207282%_))
                             '#!void)))))
               (##fast-call __specialize-class _%klass207285%_))))
        (let _%loop207295%_ ((_%count207298%_ '0)
                             (_%rest207300%_
                              (##unchecked-structure-ref
                               _%descriptor207274%_
                               '2
                               '#f
                               '#f))
                             (_%methods207302%_ '()))
          (let* ((_%count207314%_ _%count207298%_)
                 (_%$%rest207325207333%_ _%rest207300%_)
                 (_%$%else207327207440%_
                  (lambda ()
                    (let ((_%prototype207341%_
                           (let ((__obj208601
                                  (##make-structure
                                   _%klass207275%_
                                   (##fx+ _%count207314%_ '2))))
                             (let ()
                               (##fast-call __object-fill! __obj208601 '#f))
                             __obj208601)))
                      (let _%loop207349%_ ((_%off207351%_
                                            (##fx+ _%count207314%_ '1))
                                           (_%rest207353%_ _%methods207302%_))
                        (let* ((_%off207363%_ _%off207351%_)
                               (_%$%rest207374207382%_ _%rest207353%_)
                               (_%$%else207376207421%_
                                (lambda ()
                                  (let ((_%tab207390%_
                                         (class-type-interface-table
                                          _%obj-klass207276%_)))
                                    (let* ((_%prototable207393%_ _%tab207390%_)
                                           (_%descriptor207396%_
                                            _%descriptor207274%_)
                                           (_%prototype207399%_
                                            _%prototype207341%_)
                                           (_%prototable207403%_
                                            _%prototable207393%_)
                                           (_%descriptor207415%_
                                            _%descriptor207396%_))
                                      (____prototype-table-set!
                                       _%prototable207403%_
                                       _%descriptor207415%_
                                       _%prototype207399%_))
                                    _%prototype207341%_)))
                               (_%$%K207378207428%_
                                (lambda (_%rest207424%_ _%method207425%_)
                                  (##unchecked-structure-set!
                                   _%prototype207341%_
                                   _%method207425%_
                                   _%off207363%_
                                   _%klass207275%_
                                   '#f)
                                  (let ((__tmp208616 (##fx- _%off207363%_ '1)))
                                    (declare (not safe))
                                    (_%loop207349%_
                                     __tmp208616
                                     _%rest207424%_)))))
                          (if (pair? _%$%rest207374207382%_)
                              (let ((_%$%hd207379207431%_
                                     (##car _%$%rest207374207382%_))
                                    (_%$%tl207380207433%_
                                     (##cdr _%$%rest207374207382%_)))
                                (let* ((_%method207436%_ _%$%hd207379207431%_)
                                       (_%rest207438%_ _%$%tl207380207433%_))
                                  (declare (not safe))
                                  (_%$%K207378207428%_
                                   _%rest207438%_
                                   _%method207436%_)))
                              (let ()
                                (declare (not safe))
                                (_%$%else207376207421%_))))))))
                 (_%$%K207329207562%_
                  (lambda (_%rest207443%_ _%method-spec207444%_)
                    (if (pair? _%method-spec207444%_)
                        (let _%loop-inner207448%_ ((_%methods-rest207451%_
                                                    _%method-spec207444%_))
                          (let* ((_%$%methods-rest207453207461%_
                                  _%methods-rest207451%_)
                                 (_%$%else207455207503%_
                                  (lambda ()
                                    (let ((_%tab207469%_
                                           (class-type-interface-table
                                            _%obj-klass207276%_)))
                                      (let* ((_%prototable207471%_
                                              _%tab207469%_)
                                             (_%descriptor207474%_
                                              _%descriptor207274%_)
                                             (_%prototype207477%_ '#!void)
                                             (_%prototable207481%_
                                              _%prototable207471%_)
                                             (_%descriptor207497%_
                                              _%descriptor207474%_))
                                        (____prototype-table-set!
                                         _%prototable207481%_
                                         _%descriptor207497%_
                                         _%prototype207477%_))
                                      '#f)))
                                 (_%$%K207457207516%_
                                  (lambda (_%methods-rest207506%_
                                           _%method-name207507%_)
                                    (let ((_%$e207510%_
                                           (let ()
                                             (##fast-call
                                              symbolic-table-ref
                                              _%method-table207292%_
                                              _%method-name207507%_
                                              '#f))))
                                      (if _%$e207510%_
                                          (let ((_%method207513%_
                                                 _%$e207510%_))
                                            (let ((__tmp208618
                                                   (##fx+ _%count207314%_ '1))
                                                  (__tmp208617
                                                   (cons _%method207513%_
                                                         _%methods207302%_)))
                                              (declare (not safe))
                                              (_%loop207295%_
                                               __tmp208618
                                               _%rest207443%_
                                               __tmp208617)))
                                          (let ()
                                            (declare (not safe))
                                            (_%loop-inner207448%_
                                             _%methods-rest207506%_)))))))
                            (if (pair? _%$%methods-rest207453207461%_)
                                (let ((_%$%hd207458207519%_
                                       (##car _%$%methods-rest207453207461%_))
                                      (_%$%tl207459207521%_
                                       (##cdr _%$%methods-rest207453207461%_)))
                                  (let* ((_%method-name207524%_
                                          _%$%hd207458207519%_)
                                         (_%methods-rest207526%_
                                          _%$%tl207459207521%_))
                                    (declare (not safe))
                                    (_%$%K207457207516%_
                                     _%methods-rest207526%_
                                     _%method-name207524%_)))
                                (let ()
                                  (declare (not safe))
                                  (_%$%else207455207503%_)))))
                        (let ((_%$e207528%_
                               (let ()
                                 (##fast-call
                                  symbolic-table-ref
                                  _%method-table207292%_
                                  _%method-spec207444%_
                                  '#f))))
                          (if _%$e207528%_
                              (let ((_%method207531%_ _%$e207528%_))
                                (let ((__tmp208620 (##fx+ _%count207314%_ '1))
                                      (__tmp208619
                                       (cons _%method207531%_
                                             _%methods207302%_)))
                                  (declare (not safe))
                                  (_%loop207295%_
                                   __tmp208620
                                   _%rest207443%_
                                   __tmp208619)))
                              (let ((_%tab207534%_
                                     (class-type-interface-table
                                      _%obj-klass207276%_)))
                                (let* ((_%prototable207536%_ _%tab207534%_)
                                       (_%descriptor207539%_
                                        _%descriptor207274%_)
                                       (_%prototype207542%_ '#!void)
                                       (_%prototable207546%_
                                        _%prototable207536%_)
                                       (_%descriptor207556%_
                                        _%descriptor207539%_))
                                  (____prototype-table-set!
                                   _%prototable207546%_
                                   _%descriptor207556%_
                                   _%prototype207542%_))
                                '#f)))))))
            (if (pair? _%$%rest207325207333%_)
                (let ((_%$%hd207330207565%_ (##car _%$%rest207325207333%_))
                      (_%$%tl207331207567%_ (##cdr _%$%rest207325207333%_)))
                  (let* ((_%method-spec207570%_ _%$%hd207330207565%_)
                         (_%rest207572%_ _%$%tl207331207567%_))
                    (declare (not safe))
                    (_%$%K207329207562%_
                     _%rest207572%_
                     _%method-spec207570%_)))
                (let () (declare (not safe)) (_%$%else207327207440%_))))))))
  (define cast
    (lambda (_%descriptor207270%_ _%obj207271%_)
      (declare (not interrupts-enabled))
      (if (##structure-direct-instance-of?
           _%obj207271%_
           (##type-id
            (##unchecked-structure-ref _%descriptor207270%_ '1 '#f '#f)))
          _%obj207271%_
          (cast-adapt _%descriptor207270%_ _%obj207271%_))))
  (define __cast-to
    (lambda (_%exemplar207241%_ _%obj207242%_)
      (let* ((_%exemplar207251%_ _%exemplar207241%_)
             (_%klass207263%_
              (let () (##fast-call class-of _%exemplar207251%_)))
             (_%descriptor207267%_
              (let ((__tmp208621
                     (##unchecked-structure-ref _%klass207263%_ '9 '#f '#f)))
                (##fast-call agetq__0 'interface-descriptor: __tmp208621))))
        (if (and (##structure-direct-instance-of?
                  _%descriptor207267%_
                  'interface-descriptor::t)
                 (eq? (##unchecked-structure-ref
                       _%descriptor207267%_
                       '1
                       '#f
                       '#f)
                      _%klass207263%_))
            (let ()
              (declare (not safe))
              (cast _%descriptor207267%_ _%obj207242%_))
            (raise-cast-error
             'cast-to
             '"expected a concrete interface instance"
             'exemplar:
             _%exemplar207251%_)))))
  (define cast-to
    (lambda (_%exemplar207216%_ _%obj207217%_)
      (let ((_%exemplar207229%_
             (let ((_%val207226%_ _%exemplar207216%_))
               (if (##structure-instance-of?
                    _%val207226%_
                    'interface-instance::t)
                   _%val207226%_
                   (begin
                     (let ()
                       (declare (not safe))
                       (raise-contract-violation-error
                        '"contract violation"
                        'context:
                        '"\"gerbil/runtime/interface.ss\"@223.16-223.24"
                        'contract:
                        '(interface-instance? val)
                        'value:
                        _%val207226%_))
                     '#!void)))))
        (__cast-to _%exemplar207229%_ _%obj207217%_))))
  (define cast-adapt
    (lambda (_%descriptor207050%_ _%obj207051%_)
      (declare (not interrupts-enabled))
      (let ((_%klass207054%_
             (##unchecked-structure-ref _%descriptor207050%_ '1 '#f '#f))
            (_%obj-klass207055%_
             (let () (##fast-call class-of _%obj207051%_))))
        (if (let* ((_%klass207060%_ _%klass207054%_)
                   (_%val207073%_
                    (let ((_%klass207067%_
                           (let ((_%val207064%_ _%klass207060%_))
                             (if (##structure-instance-of?
                                  _%val207064%_
                                  'class)
                                 _%val207064%_
                                 (begin
                                   (let ()
                                     (declare (not safe))
                                     (raise-contract-violation-error
                                      '"contract violation"
                                      'context:
                                      'gerbil/runtime/interface
                                      'contract:
                                      '(class-type? val)
                                      'value:
                                      _%val207064%_))
                                   '#!void)))))
                      (##fx= (##fxand (##type-flags _%klass207067%_)
                                      type-flag-concrete)
                             '0))))
              _%val207073%_)
            (if (let* ((_%klass207076%_ _%klass207054%_)
                       (_%obj207079%_ _%obj207051%_)
                       (_%klass207086%_
                        (let ((_%val207083%_ _%klass207076%_))
                          (if (##structure-instance-of? _%val207083%_ 'class)
                              _%val207083%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/runtime/interface
                                   'contract:
                                   '(class-type? val)
                                   'value:
                                   _%val207083%_))
                                '#!void)))))
                  (##fast-call
                   __struct-instance?
                   _%klass207086%_
                   _%obj207079%_))
                _%obj207051%_
                (raise-cast-error
                 'cast
                 '"expected an instance of the abstract interface"
                 _%klass207054%_
                 _%obj207051%_))
            (if (##structure-instance-of? _%obj207051%_ 'interface-instance::t)
                (let _%loop-interface207094%_ ((_%iface-klass207097%_
                                                _%obj-klass207055%_))
                  (if _%iface-klass207097%_
                      (let* ((_%tab207100%_
                              (class-type-interface-table
                               _%iface-klass207097%_))
                             (_%$e207124%_
                              (let* ((_%prototable207103%_ _%tab207100%_)
                                     (_%descriptor207106%_
                                      _%descriptor207050%_)
                                     (_%prototable207110%_
                                      _%prototable207103%_)
                                     (_%descriptor207120%_
                                      _%descriptor207106%_))
                                (____prototype-table-get
                                 _%prototable207110%_
                                 _%descriptor207120%_))))
                        (if _%$e207124%_
                            (let ((_%prototype207127%_ _%$e207124%_))
                              (if (eq? _%prototype207127%_ '#!void)
                                  (let ((__tmp208622
                                         (##type-super _%iface-klass207097%_)))
                                    (declare (not safe))
                                    (_%loop-interface207094%_ __tmp208622))
                                  (let ((_%instance207137%_
                                         (##structure-copy
                                          (let ((_%$e207134%_
                                                 _%prototype207127%_))
                                            (if _%$e207134%_
                                                _%$e207134%_
                                                (create-prototype
                                                 _%descriptor207050%_
                                                 (##unchecked-structure-ref
                                                  _%descriptor207050%_
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (let ()
                                                   (##fast-call
                                                    class-of
                                                    _%obj207051%_))))))))
                                    (##unchecked-structure-set!
                                     _%instance207137%_
                                     _%obj207051%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance207137%_)))
                            (let ((_%$e207139%_
                                   (try-create-prototype
                                    _%descriptor207050%_
                                    _%klass207054%_
                                    _%iface-klass207097%_)))
                              (if _%$e207139%_
                                  (let* ((_%prototype207142%_ _%$e207139%_)
                                         (_%instance207151%_
                                          (##structure-copy
                                           (let ((_%$e207148%_
                                                  _%prototype207142%_))
                                             (if _%$e207148%_
                                                 _%$e207148%_
                                                 (create-prototype
                                                  _%descriptor207050%_
                                                  (##unchecked-structure-ref
                                                   _%descriptor207050%_
                                                   '1
                                                   '#f
                                                   '#f)
                                                  (let ()
                                                    (##fast-call
                                                     class-of
                                                     _%obj207051%_))))))))
                                    (##unchecked-structure-set!
                                     _%instance207151%_
                                     _%obj207051%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance207151%_)
                                  (let ((__tmp208623
                                         (##type-super _%iface-klass207097%_)))
                                    (declare (not safe))
                                    (_%loop-interface207094%_ __tmp208623))))))
                      (let ((_%inner207154%_
                             (##unchecked-structure-ref
                              _%obj207051%_
                              '1
                              '#f
                              '#f)))
                        (if (##structure-direct-instance-of?
                             _%inner207154%_
                             (##type-id
                              (##unchecked-structure-ref
                               _%descriptor207050%_
                               '1
                               '#f
                               '#f)))
                            _%inner207154%_
                            (cast-adapt
                             _%descriptor207050%_
                             _%inner207154%_)))))
                (let* ((_%tab207157%_
                        (class-type-interface-table _%obj-klass207055%_))
                       (_%$e207178%_
                        (let* ((_%prototable207159%_ _%tab207157%_)
                               (_%descriptor207162%_ _%descriptor207050%_)
                               (_%prototable207166%_ _%prototable207159%_)
                               (_%descriptor207174%_ _%descriptor207162%_))
                          (____prototype-table-get
                           _%prototable207166%_
                           _%descriptor207174%_))))
                  (if _%$e207178%_
                      (let* ((_%prototype207181%_ _%$e207178%_)
                             (_%prototype207184%_
                              (if (eq? _%prototype207181%_ '#!void)
                                  '#f
                                  _%prototype207181%_))
                             (_%instance207190%_
                              (##structure-copy
                               (let ((_%$e207187%_ _%prototype207184%_))
                                 (if _%$e207187%_
                                     _%$e207187%_
                                     (create-prototype
                                      _%descriptor207050%_
                                      (##unchecked-structure-ref
                                       _%descriptor207050%_
                                       '1
                                       '#f
                                       '#f)
                                      (let ()
                                        (##fast-call
                                         class-of
                                         _%obj207051%_))))))))
                        (##unchecked-structure-set!
                         _%instance207190%_
                         _%obj207051%_
                         '1
                         '#f
                         'cast)
                        _%instance207190%_)
                      (let ((_%$e207192%_
                             (create-prototype
                              _%descriptor207050%_
                              _%klass207054%_
                              _%obj-klass207055%_)))
                        (if _%$e207192%_
                            (let* ((_%prototype207195%_ _%$e207192%_)
                                   (_%instance207204%_
                                    (##structure-copy
                                     (let ((_%$e207201%_ _%prototype207195%_))
                                       (if _%$e207201%_
                                           _%$e207201%_
                                           (create-prototype
                                            _%descriptor207050%_
                                            (##unchecked-structure-ref
                                             _%descriptor207050%_
                                             '1
                                             '#f
                                             '#f)
                                            (let ()
                                              (##fast-call
                                               class-of
                                               _%obj207051%_))))))))
                              (##unchecked-structure-set!
                               _%instance207204%_
                               _%obj207051%_
                               '1
                               '#f
                               'cast)
                              _%instance207204%_)
                            (let ((_%instance207214%_
                                   (##structure-copy
                                    (let ((_%$e207211%_ '#f))
                                      (if _%$e207211%_
                                          _%$e207211%_
                                          (create-prototype
                                           _%descriptor207050%_
                                           (##unchecked-structure-ref
                                            _%descriptor207050%_
                                            '1
                                            '#f
                                            '#f)
                                           (let ()
                                             (##fast-call
                                              class-of
                                              _%obj207051%_))))))))
                              (##unchecked-structure-set!
                               _%instance207214%_
                               _%obj207051%_
                               '1
                               '#f
                               'cast)
                              _%instance207214%_))))))))))
  (define try-cast
    (lambda (_%descriptor206892%_ _%obj206893%_)
      (declare (not interrupts-enabled))
      (let ((_%klass206896%_
             (##unchecked-structure-ref _%descriptor206892%_ '1 '#f '#f)))
        (if (##structure-direct-instance-of?
             _%obj206893%_
             (##type-id _%klass206896%_))
            _%obj206893%_
            (if (let* ((_%klass206899%_ _%klass206896%_)
                       (_%val206915%_
                        (let ((_%klass206906%_
                               (let ((_%val206903%_ _%klass206899%_))
                                 (if (##structure-instance-of?
                                      _%val206903%_
                                      'class)
                                     _%val206903%_
                                     (begin
                                       (let ()
                                         (declare (not safe))
                                         (raise-contract-violation-error
                                          '"contract violation"
                                          'context:
                                          'gerbil/runtime/interface
                                          'contract:
                                          '(class-type? val)
                                          'value:
                                          _%val206903%_))
                                       '#!void)))))
                          (##fx= (##fxand (##type-flags _%klass206906%_)
                                          type-flag-concrete)
                                 '0))))
                  _%val206915%_)
                (if (let* ((_%klass206919%_ _%klass206896%_)
                           (_%obj206922%_ _%obj206893%_)
                           (_%klass206929%_
                            (let ((_%val206926%_ _%klass206919%_))
                              (if (##structure-instance-of?
                                   _%val206926%_
                                   'class)
                                  _%val206926%_
                                  (begin
                                    (let ()
                                      (declare (not safe))
                                      (raise-contract-violation-error
                                       '"contract violation"
                                       'context:
                                       'gerbil/runtime/interface
                                       'contract:
                                       '(class-type? val)
                                       'value:
                                       _%val206926%_))
                                    '#!void)))))
                      (##fast-call
                       __struct-instance?
                       _%klass206929%_
                       _%obj206922%_))
                    _%obj206893%_
                    '#f)
                (let ((_%obj-klass206938%_
                       (let () (##fast-call class-of _%obj206893%_))))
                  (if (##structure-instance-of?
                       _%obj206893%_
                       'interface-instance::t)
                      (let _%loop-interface206943%_ ((_%iface-klass206946%_
                                                      _%obj-klass206938%_))
                        (if _%iface-klass206946%_
                            (let* ((_%tab206949%_
                                    (class-type-interface-table
                                     _%iface-klass206946%_))
                                   (_%$e206973%_
                                    (let* ((_%prototable206952%_ _%tab206949%_)
                                           (_%descriptor206955%_
                                            _%descriptor206892%_)
                                           (_%prototable206959%_
                                            _%prototable206952%_)
                                           (_%descriptor206969%_
                                            _%descriptor206955%_))
                                      (____prototype-table-get
                                       _%prototable206959%_
                                       _%descriptor206969%_))))
                              (if _%$e206973%_
                                  (let ((_%prototype206976%_ _%$e206973%_))
                                    (if (eq? _%prototype206976%_ '#!void)
                                        (let ((__tmp208624
                                               (##type-super
                                                _%iface-klass206946%_)))
                                          (declare (not safe))
                                          (_%loop-interface206943%_
                                           __tmp208624))
                                        (if _%prototype206976%_
                                            (let ((_%instance206983%_
                                                   (##structure-copy
                                                    _%prototype206976%_)))
                                              (##unchecked-structure-set!
                                               _%instance206983%_
                                               _%obj206893%_
                                               '1
                                               '#f
                                               'cast)
                                              _%instance206983%_)
                                            '#f)))
                                  (let ((_%$e206985%_
                                         (try-create-prototype
                                          _%descriptor206892%_
                                          _%klass206896%_
                                          _%iface-klass206946%_)))
                                    (if _%$e206985%_
                                        (let ((_%prototype206988%_
                                               _%$e206985%_))
                                          (if _%prototype206988%_
                                              (let ((_%instance206994%_
                                                     (##structure-copy
                                                      _%prototype206988%_)))
                                                (##unchecked-structure-set!
                                                 _%instance206994%_
                                                 _%obj206893%_
                                                 '1
                                                 '#f
                                                 'cast)
                                                _%instance206994%_)
                                              '#f))
                                        (let ((__tmp208625
                                               (##type-super
                                                _%iface-klass206946%_)))
                                          (declare (not safe))
                                          (_%loop-interface206943%_
                                           __tmp208625))))))
                            (let ((_%inner206997%_
                                   (##unchecked-structure-ref
                                    _%obj206893%_
                                    '1
                                    '#f
                                    '#f)))
                              (try-cast
                               _%descriptor206892%_
                               _%inner206997%_))))
                      (let* ((_%tab207000%_
                              (class-type-interface-table _%obj-klass206938%_))
                             (_%$e207021%_
                              (let* ((_%prototable207002%_ _%tab207000%_)
                                     (_%descriptor207005%_
                                      _%descriptor206892%_)
                                     (_%prototable207009%_
                                      _%prototable207002%_)
                                     (_%descriptor207017%_
                                      _%descriptor207005%_))
                                (____prototype-table-get
                                 _%prototable207009%_
                                 _%descriptor207017%_))))
                        (if _%$e207021%_
                            (let* ((_%prototype207024%_ _%$e207021%_)
                                   (_%prototype207027%_
                                    (if (eq? _%prototype207024%_ '#!void)
                                        '#f
                                        _%prototype207024%_)))
                              (if _%prototype207027%_
                                  (let ((_%instance207030%_
                                         (##structure-copy
                                          _%prototype207027%_)))
                                    (##unchecked-structure-set!
                                     _%instance207030%_
                                     _%obj206893%_
                                     '1
                                     '#f
                                     'cast)
                                    _%instance207030%_)
                                  '#f))
                            (let ((_%$e207032%_
                                   (try-create-prototype
                                    _%descriptor206892%_
                                    _%klass206896%_
                                    _%obj-klass206938%_)))
                              (if _%$e207032%_
                                  (let ((_%prototype207035%_ _%$e207032%_))
                                    (if _%prototype207035%_
                                        (let ((_%instance207041%_
                                               (##structure-copy
                                                _%prototype207035%_)))
                                          (##unchecked-structure-set!
                                           _%instance207041%_
                                           _%obj206893%_
                                           '1
                                           '#f
                                           'cast)
                                          _%instance207041%_)
                                        '#f))
                                  '#f)))))))))))
  (define satisfies?
    (lambda (_%descriptor206765%_ _%obj206767%_)
      (let* ((_%klass206770%_
              (##unchecked-structure-ref _%descriptor206765%_ '1 '#f '#f))
             (_%klass-id206773%_ (##type-id _%klass206770%_)))
        (let _%loop206777%_ ((_%obj206780%_ _%obj206767%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass206783%_
                 (let () (##fast-call class-of _%obj206780%_))))
            (if (##eq? _%klass-id206773%_ (##type-id _%obj-klass206783%_))
                '#t
                (if (##structure-instance-of?
                     _%obj206780%_
                     'interface-instance::t)
                    (let _%loop-interface206797%_ ((_%iface-klass206800%_
                                                    _%obj-klass206783%_))
                      (if _%iface-klass206800%_
                          (let* ((_%tab206803%_
                                  (class-type-interface-table
                                   _%iface-klass206800%_))
                                 (_%$e206827%_
                                  (let* ((_%prototable206806%_ _%tab206803%_)
                                         (_%descriptor206809%_
                                          _%descriptor206765%_)
                                         (_%prototable206813%_
                                          _%prototable206806%_)
                                         (_%descriptor206823%_
                                          _%descriptor206809%_))
                                    (____prototype-table-get
                                     _%prototable206813%_
                                     _%descriptor206823%_))))
                            (if _%$e206827%_
                                (let ((_%prototype206830%_ _%$e206827%_))
                                  (if (eq? _%prototype206830%_ '#!void)
                                      (let ((__tmp208626
                                             (##type-super
                                              _%iface-klass206800%_)))
                                        (declare (not safe))
                                        (_%loop-interface206797%_ __tmp208626))
                                      (if _%prototype206830%_ '#t '#f)))
                                (let ((_%$e206837%_
                                       (try-create-prototype
                                        _%descriptor206765%_
                                        _%klass206770%_
                                        _%iface-klass206800%_)))
                                  (if _%$e206837%_
                                      (let ((_%prototype206840%_ _%$e206837%_))
                                        (if _%prototype206840%_ '#t '#f))
                                      (let ((__tmp208627
                                             (##type-super
                                              _%iface-klass206800%_)))
                                        (declare (not safe))
                                        (_%loop-interface206797%_
                                         __tmp208627))))))
                          (let ((__tmp208628
                                 (##unchecked-structure-ref
                                  _%obj206780%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop206777%_ __tmp208628))))
                    (let* ((_%tab206848%_
                            (class-type-interface-table _%obj-klass206783%_))
                           (_%$e206869%_
                            (let* ((_%prototable206850%_ _%tab206848%_)
                                   (_%descriptor206853%_ _%descriptor206765%_)
                                   (_%prototable206857%_ _%prototable206850%_)
                                   (_%descriptor206865%_ _%descriptor206853%_))
                              (____prototype-table-get
                               _%prototable206857%_
                               _%descriptor206865%_))))
                      (if _%$e206869%_
                          (let* ((_%prototype206872%_ _%$e206869%_)
                                 (_%prototype206875%_
                                  (if (eq? _%prototype206872%_ '#!void)
                                      '#f
                                      _%prototype206872%_)))
                            (if _%prototype206875%_ '#t '#f))
                          (let ((_%$e206878%_
                                 (try-create-prototype
                                  _%descriptor206765%_
                                  _%klass206770%_
                                  _%obj-klass206783%_)))
                            (if _%$e206878%_
                                (let ((_%prototype206881%_ _%$e206878%_))
                                  (if _%prototype206881%_ '#t '#f))
                                '#f)))))))))))
  (define __with-prototype
    (lambda (_%descriptor206600%_
             _%obj206601%_
             _%with-prototype+receiver206602%_
             _%with-receiver206603%_)
      (let* ((_%descriptor206612%_ _%descriptor206600%_)
             (_%with-prototype+receiver206617%_
              _%with-prototype+receiver206602%_)
             (_%with-receiver206620%_ _%with-receiver206603%_)
             (_%klass206630%_
              (##unchecked-structure-ref _%descriptor206612%_ '1 '#f '#f))
             (_%klass-id206633%_ (##type-id _%klass206630%_)))
        (let _%loop206637%_ ((_%obj206640%_ _%obj206601%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass206643%_
                 (let () (##fast-call class-of _%obj206640%_))))
            (if (##eq? _%klass-id206633%_ (##type-id _%obj-klass206643%_))
                (let ()
                  (declare (not safe))
                  (_%with-receiver206620%_ _%obj206640%_))
                (if (##structure-instance-of?
                     _%obj206640%_
                     'interface-instance::t)
                    (let _%loop-interface206655%_ ((_%iface-klass206658%_
                                                    _%obj-klass206643%_))
                      (if _%iface-klass206658%_
                          (let* ((_%tab206661%_
                                  (class-type-interface-table
                                   _%iface-klass206658%_))
                                 (_%$e206685%_
                                  (let* ((_%prototable206664%_ _%tab206661%_)
                                         (_%descriptor206667%_
                                          _%descriptor206612%_)
                                         (_%prototable206671%_
                                          _%prototable206664%_)
                                         (_%descriptor206681%_
                                          _%descriptor206667%_))
                                    (____prototype-table-get
                                     _%prototable206671%_
                                     _%descriptor206681%_))))
                            (if _%$e206685%_
                                (let ((_%prototype206688%_ _%$e206685%_))
                                  (if (eq? _%prototype206688%_ '#!void)
                                      (let ((__tmp208629
                                             (##type-super
                                              _%iface-klass206658%_)))
                                        (declare (not safe))
                                        (_%loop-interface206655%_ __tmp208629))
                                      (let ((__tmp208630
                                             (let ((_%$e206695%_
                                                    _%prototype206688%_))
                                               (if _%$e206695%_
                                                   _%$e206695%_
                                                   (create-prototype
                                                    _%descriptor206612%_
                                                    (##unchecked-structure-ref
                                                     _%descriptor206612%_
                                                     '1
                                                     '#f
                                                     '#f)
                                                    (let ()
                                                      (##fast-call
                                                       class-of
                                                       _%obj206640%_)))))))
                                        (declare (not safe))
                                        (_%with-prototype+receiver206617%_
                                         _%descriptor206612%_
                                         __tmp208630
                                         _%obj206640%_))))
                                (let ((_%$e206698%_
                                       (try-create-prototype
                                        _%descriptor206612%_
                                        _%klass206630%_
                                        _%iface-klass206658%_)))
                                  (if _%$e206698%_
                                      (let* ((_%prototype206701%_ _%$e206698%_)
                                             (__tmp208631
                                              (let ((_%$e206707%_
                                                     _%prototype206701%_))
                                                (if _%$e206707%_
                                                    _%$e206707%_
                                                    (create-prototype
                                                     _%descriptor206612%_
                                                     (##unchecked-structure-ref
                                                      _%descriptor206612%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     (let ()
                                                       (##fast-call
                                                        class-of
                                                        _%obj206640%_)))))))
                                        (declare (not safe))
                                        (_%with-prototype+receiver206617%_
                                         _%descriptor206612%_
                                         __tmp208631
                                         _%obj206640%_))
                                      (let ((__tmp208632
                                             (##type-super
                                              _%iface-klass206658%_)))
                                        (declare (not safe))
                                        (_%loop-interface206655%_
                                         __tmp208632))))))
                          (let ((__tmp208633
                                 (##unchecked-structure-ref
                                  _%obj206640%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop206637%_ __tmp208633))))
                    (let* ((_%tab206712%_
                            (class-type-interface-table _%obj-klass206643%_))
                           (_%$e206733%_
                            (let* ((_%prototable206714%_ _%tab206712%_)
                                   (_%descriptor206717%_ _%descriptor206612%_)
                                   (_%prototable206721%_ _%prototable206714%_)
                                   (_%descriptor206729%_ _%descriptor206717%_))
                              (____prototype-table-get
                               _%prototable206721%_
                               _%descriptor206729%_))))
                      (if _%$e206733%_
                          (let* ((_%prototype206736%_ _%$e206733%_)
                                 (_%prototype206739%_
                                  (if (eq? _%prototype206736%_ '#!void)
                                      '#f
                                      _%prototype206736%_))
                                 (__tmp208634
                                  (let ((_%$e206742%_ _%prototype206739%_))
                                    (if _%$e206742%_
                                        _%$e206742%_
                                        (create-prototype
                                         _%descriptor206612%_
                                         (##unchecked-structure-ref
                                          _%descriptor206612%_
                                          '1
                                          '#f
                                          '#f)
                                         (let ()
                                           (##fast-call
                                            class-of
                                            _%obj206640%_)))))))
                            (declare (not safe))
                            (_%with-prototype+receiver206617%_
                             _%descriptor206612%_
                             __tmp208634
                             _%obj206640%_))
                          (let ((_%$e206745%_
                                 (create-prototype
                                  _%descriptor206612%_
                                  _%klass206630%_
                                  _%obj-klass206643%_)))
                            (if _%$e206745%_
                                (let* ((_%prototype206748%_ _%$e206745%_)
                                       (__tmp208635
                                        (let ((_%$e206754%_
                                               _%prototype206748%_))
                                          (if _%$e206754%_
                                              _%$e206754%_
                                              (create-prototype
                                               _%descriptor206612%_
                                               (##unchecked-structure-ref
                                                _%descriptor206612%_
                                                '1
                                                '#f
                                                '#f)
                                               (let ()
                                                 (##fast-call
                                                  class-of
                                                  _%obj206640%_)))))))
                                  (declare (not safe))
                                  (_%with-prototype+receiver206617%_
                                   _%descriptor206612%_
                                   __tmp208635
                                   _%obj206640%_))
                                (let ((__tmp208636
                                       (let ((_%$e206762%_ '#f))
                                         (if _%$e206762%_
                                             _%$e206762%_
                                             (create-prototype
                                              _%descriptor206612%_
                                              (##unchecked-structure-ref
                                               _%descriptor206612%_
                                               '1
                                               '#f
                                               '#f)
                                              (let ()
                                                (##fast-call
                                                 class-of
                                                 _%obj206640%_)))))))
                                  (declare (not safe))
                                  (_%with-prototype+receiver206617%_
                                   _%descriptor206612%_
                                   __tmp208636
                                   _%obj206640%_)))))))))))))
  (define with-prototype
    (lambda (_%descriptor206561%_
             _%obj206562%_
             _%with-prototype+receiver206563%_
             _%with-receiver206564%_)
      (let* ((_%descriptor206576%_
              (let ((_%val206573%_ _%descriptor206561%_))
                (if (##structure-direct-instance-of?
                     _%val206573%_
                     'interface-descriptor::t)
                    _%val206573%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/interface.ss\"@270.23-270.33"
                         'contract:
                         '(interface-descriptor? val)
                         'value:
                         _%val206573%_))
                      '#!void))))
             (_%with-prototype+receiver206584%_
              (let ((_%val206581%_ _%with-prototype+receiver206563%_))
                (if (procedure? _%val206581%_)
                    _%val206581%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/interface.ss\"@271.9-271.32"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val206581%_))
                      '#!void))))
             (_%with-receiver206590%_
              (let ((_%val206587%_ _%with-receiver206564%_))
                (if (procedure? _%val206587%_)
                    _%val206587%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/runtime/interface.ss\"@272.9-272.22"
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val206587%_))
                      '#!void)))))
        (__with-prototype
         _%descriptor206576%_
         _%obj206562%_
         _%with-prototype+receiver206584%_
         _%with-receiver206590%_))))
  (define resolve-interface-prototype
    (lambda (_%descriptor206419%_ _%obj206421%_)
      (let* ((_%klass206424%_
              (##unchecked-structure-ref _%descriptor206419%_ '1 '#f '#f))
             (_%klass-id206427%_ (##type-id _%klass206424%_)))
        (let _%loop206431%_ ((_%obj206434%_ _%obj206421%_))
          (declare (not interrupts-enabled))
          (let ((_%obj-klass206437%_
                 (let () (##fast-call class-of _%obj206434%_))))
            (if (##eq? _%klass-id206427%_ (##type-id _%obj-klass206437%_))
                (values _%obj206434%_
                        (##unchecked-structure-ref _%obj206434%_ '1 '#f '#f))
                (if (##structure-instance-of?
                     _%obj206434%_
                     'interface-instance::t)
                    (let _%loop-interface206451%_ ((_%iface-klass206454%_
                                                    _%obj-klass206437%_))
                      (if _%iface-klass206454%_
                          (let* ((_%tab206457%_
                                  (class-type-interface-table
                                   _%iface-klass206454%_))
                                 (_%$e206481%_
                                  (let* ((_%prototable206460%_ _%tab206457%_)
                                         (_%descriptor206463%_
                                          _%descriptor206419%_)
                                         (_%prototable206467%_
                                          _%prototable206460%_)
                                         (_%descriptor206477%_
                                          _%descriptor206463%_))
                                    (____prototype-table-get
                                     _%prototable206467%_
                                     _%descriptor206477%_))))
                            (if _%$e206481%_
                                (let ((_%prototype206484%_ _%$e206481%_))
                                  (if (eq? _%prototype206484%_ '#!void)
                                      (let ((__tmp208637
                                             (##type-super
                                              _%iface-klass206454%_)))
                                        (declare (not safe))
                                        (_%loop-interface206451%_ __tmp208637))
                                      (values (let ((_%$e206491%_
                                                     _%prototype206484%_))
                                                (if _%$e206491%_
                                                    _%$e206491%_
                                                    (create-prototype
                                                     _%descriptor206419%_
                                                     (##unchecked-structure-ref
                                                      _%descriptor206419%_
                                                      '1
                                                      '#f
                                                      '#f)
                                                     (let ()
                                                       (##fast-call
                                                        class-of
                                                        _%obj206434%_)))))
                                              _%obj206434%_)))
                                (let ((_%$e206494%_
                                       (try-create-prototype
                                        _%descriptor206419%_
                                        _%klass206424%_
                                        _%iface-klass206454%_)))
                                  (if _%$e206494%_
                                      (let ((_%prototype206497%_ _%$e206494%_))
                                        (values (let ((_%$e206503%_
                                                       _%prototype206497%_))
                                                  (if _%$e206503%_
                                                      _%$e206503%_
                                                      (create-prototype
                                                       _%descriptor206419%_
                                                       (##unchecked-structure-ref
                                                        _%descriptor206419%_
                                                        '1
                                                        '#f
                                                        '#f)
                                                       (let ()
                                                         (##fast-call
                                                          class-of
                                                          _%obj206434%_)))))
                                                _%obj206434%_))
                                      (let ((__tmp208638
                                             (##type-super
                                              _%iface-klass206454%_)))
                                        (declare (not safe))
                                        (_%loop-interface206451%_
                                         __tmp208638))))))
                          (let ((__tmp208639
                                 (##unchecked-structure-ref
                                  _%obj206434%_
                                  '1
                                  '#f
                                  '#f)))
                            (declare (not safe))
                            (_%loop206431%_ __tmp208639))))
                    (let* ((_%tab206508%_
                            (class-type-interface-table _%obj-klass206437%_))
                           (_%$e206529%_
                            (let* ((_%prototable206510%_ _%tab206508%_)
                                   (_%descriptor206513%_ _%descriptor206419%_)
                                   (_%prototable206517%_ _%prototable206510%_)
                                   (_%descriptor206525%_ _%descriptor206513%_))
                              (____prototype-table-get
                               _%prototable206517%_
                               _%descriptor206525%_))))
                      (if _%$e206529%_
                          (let* ((_%prototype206532%_ _%$e206529%_)
                                 (_%prototype206535%_
                                  (if (eq? _%prototype206532%_ '#!void)
                                      '#f
                                      _%prototype206532%_)))
                            (values (let ((_%$e206538%_ _%prototype206535%_))
                                      (if _%$e206538%_
                                          _%$e206538%_
                                          (create-prototype
                                           _%descriptor206419%_
                                           (##unchecked-structure-ref
                                            _%descriptor206419%_
                                            '1
                                            '#f
                                            '#f)
                                           (let ()
                                             (##fast-call
                                              class-of
                                              _%obj206434%_)))))
                                    _%obj206434%_))
                          (let ((_%$e206541%_
                                 (create-prototype
                                  _%descriptor206419%_
                                  _%klass206424%_
                                  _%obj-klass206437%_)))
                            (if _%$e206541%_
                                (let ((_%prototype206544%_ _%$e206541%_))
                                  (values (let ((_%$e206550%_
                                                 _%prototype206544%_))
                                            (if _%$e206550%_
                                                _%$e206550%_
                                                (create-prototype
                                                 _%descriptor206419%_
                                                 (##unchecked-structure-ref
                                                  _%descriptor206419%_
                                                  '1
                                                  '#f
                                                  '#f)
                                                 (let ()
                                                   (##fast-call
                                                    class-of
                                                    _%obj206434%_)))))
                                          _%obj206434%_))
                                (values (let ((_%$e206558%_ '#f))
                                          (if _%$e206558%_
                                              _%$e206558%_
                                              (create-prototype
                                               _%descriptor206419%_
                                               (##unchecked-structure-ref
                                                _%descriptor206419%_
                                                '1
                                                '#f
                                                '#f)
                                               (let ()
                                                 (##fast-call
                                                  class-of
                                                  _%obj206434%_)))))
                                        _%obj206434%_)))))))))))))
