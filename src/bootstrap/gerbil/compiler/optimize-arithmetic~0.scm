(declare (block) (standard-bindings) (extended-bindings))
(begin
  (define gxc#arithmetic-entry::t
    (let ((__tmp422417 (list))
          (__tmp422416
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-entry::t
       'arithmetic-entry
       __tmp422417
       '(operator minimum maximum domain direct guarded result obligation)
       __tmp422416
       '#f)))
  (define gxc#arithmetic-entry?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-entry::t)))
  (define gxc#arithmetic-entry-operator
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#arithmetic-entry-minimum
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#arithmetic-entry-maximum
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#arithmetic-entry-domain
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#arithmetic-entry-direct
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#arithmetic-entry-guarded
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#arithmetic-entry-result
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#arithmetic-entry-obligation
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#arithmetic-entry-unchecked-operator-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#arithmetic-entry-unchecked-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#arithmetic-entry-unchecked-maximum-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#arithmetic-entry-unchecked-domain-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'domain)))
  (define gxc#arithmetic-entry-unchecked-direct-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'direct)))
  (define gxc#arithmetic-entry-unchecked-guarded-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#arithmetic-entry-unchecked-result-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-entry::t 'result)))
  (define gxc#arithmetic-entry-unchecked-obligation-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#&arithmetic-entry-operator
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#&arithmetic-entry-minimum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#&arithmetic-entry-maximum
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#&arithmetic-entry-domain
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#&arithmetic-entry-direct
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#&arithmetic-entry-guarded
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#&arithmetic-entry-result
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#&arithmetic-entry-obligation
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#&arithmetic-entry-unchecked-operator-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'operator)))
  (define gxc#&arithmetic-entry-unchecked-minimum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'minimum)))
  (define gxc#&arithmetic-entry-unchecked-maximum-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'maximum)))
  (define gxc#&arithmetic-entry-unchecked-domain-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'domain)))
  (define gxc#&arithmetic-entry-unchecked-direct-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'direct)))
  (define gxc#&arithmetic-entry-unchecked-guarded-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'guarded)))
  (define gxc#&arithmetic-entry-unchecked-result-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'result)))
  (define gxc#&arithmetic-entry-unchecked-obligation-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-entry::t
       'obligation)))
  (define gxc#__make-arithmetic-entry
    (lambda (_%operator421717%_
             _%minimum421718%_
             _%maximum421719%_
             _%domain421720%_
             _%direct421721%_
             _%guarded421722%_
             _%result421723%_
             _%obligation421724%_)
      (let* ((_%operator421733%_ _%operator421717%_)
             (_%minimum421738%_ _%minimum421718%_)
             (_%maximum421741%_ _%maximum421719%_)
             (_%domain421744%_ _%domain421720%_)
             (_%direct421747%_ _%direct421721%_)
             (_%guarded421750%_ _%guarded421722%_)
             (_%result421753%_ _%result421723%_)
             (_%obligation421756%_ _%obligation421724%_))
        (##structure
         gxc#arithmetic-entry::t
         _%operator421733%_
         _%minimum421738%_
         _%maximum421741%_
         _%domain421744%_
         _%direct421747%_
         _%guarded421750%_
         _%result421753%_
         _%obligation421756%_))))
  (define gxc#make-arithmetic-entry
    (lambda (_%operator421629%_
             _%minimum421630%_
             _%maximum421631%_
             _%domain421632%_
             _%direct421633%_
             _%guarded421634%_
             _%result421635%_
             _%obligation421636%_)
      (let* ((_%operator421648%_
              (let ((_%val421645%_ _%operator421629%_))
                (if (symbol? _%val421645%_)
                    _%val421645%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val421645%_))
                      '#!void))))
             (_%minimum421656%_
              (let ((_%val421653%_ _%minimum421630%_))
                (if (fixnum? _%val421653%_)
                    _%val421653%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val421653%_))
                      '#!void))))
             (_%maximum421667%_
              (let ((_%val421659%_ _%maximum421631%_))
                (if (or (not _%val421659%_) (fixnum? _%val421659%_))
                    _%val421659%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val421659%_))
                      '#!void))))
             (_%domain421673%_
              (let ((_%val421670%_ _%domain421632%_))
                (if (symbol? _%val421670%_)
                    _%val421670%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val421670%_))
                      '#!void))))
             (_%direct421679%_
              (let ((_%val421676%_ _%direct421633%_))
                (if (symbol? _%val421676%_)
                    _%val421676%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val421676%_))
                      '#!void))))
             (_%guarded421690%_
              (let ((_%val421682%_ _%guarded421634%_))
                (if (or (not _%val421682%_) (symbol? _%val421682%_))
                    _%val421682%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val421682%_))
                      '#!void))))
             (_%result421696%_
              (let ((_%val421693%_ _%result421635%_))
                (if (symbol? _%val421693%_)
                    _%val421693%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val421693%_))
                      '#!void))))
             (_%obligation421707%_
              (let ((_%val421699%_ _%obligation421636%_))
                (if (or (not _%val421699%_) (symbol? _%val421699%_))
                    _%val421699%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val421699%_))
                      '#!void)))))
        (gxc#__make-arithmetic-entry
         _%operator421648%_
         _%minimum421656%_
         _%maximum421667%_
         _%domain421673%_
         _%direct421679%_
         _%guarded421690%_
         _%result421696%_
         _%obligation421707%_))))
  (define gxc#__arithmetic-entry-operator-set!
    (lambda (_%$obj421604%_ _%operator421605%_)
      (let* ((_%$obj421614%_ _%$obj421604%_)
             (_%operator421619%_ _%operator421605%_))
        (##unchecked-structure-set!
         _%$obj421614%_
         _%operator421619%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-entry-operator-set!
    (lambda (_%$obj421572%_ _%operator421573%_)
      (let* ((_%$obj421586%_
              (let ((_%val421583%_ _%$obj421572%_))
                (if (##structure-direct-instance-of?
                     _%val421583%_
                     'gxc#arithmetic-entry::t)
                    _%val421583%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val421583%_))
                      '#!void))))
             (_%operator421594%_
              (let ((_%val421591%_ _%operator421573%_))
                (if (symbol? _%val421591%_)
                    _%val421591%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val421591%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-operator-set!
         _%$obj421586%_
         _%operator421594%_))))
  (define gxc#__arithmetic-entry-minimum-set!
    (lambda (_%$obj421547%_ _%minimum421548%_)
      (let* ((_%$obj421557%_ _%$obj421547%_)
             (_%minimum421562%_ _%minimum421548%_))
        (##unchecked-structure-set!
         _%$obj421557%_
         _%minimum421562%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-entry-minimum-set!
    (lambda (_%$obj421515%_ _%minimum421516%_)
      (let* ((_%$obj421529%_
              (let ((_%val421526%_ _%$obj421515%_))
                (if (##structure-direct-instance-of?
                     _%val421526%_
                     'gxc#arithmetic-entry::t)
                    _%val421526%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val421526%_))
                      '#!void))))
             (_%minimum421537%_
              (let ((_%val421534%_ _%minimum421516%_))
                (if (fixnum? _%val421534%_)
                    _%val421534%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(fixnum? val)
                         'value:
                         _%val421534%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-minimum-set!
         _%$obj421529%_
         _%minimum421537%_))))
  (define gxc#__arithmetic-entry-maximum-set!
    (lambda (_%$obj421490%_ _%maximum421491%_)
      (let* ((_%$obj421500%_ _%$obj421490%_)
             (_%maximum421505%_ _%maximum421491%_))
        (##unchecked-structure-set!
         _%$obj421500%_
         _%maximum421505%_
         '3
         '#f
         '#f))))
  (define gxc#arithmetic-entry-maximum-set!
    (lambda (_%$obj421453%_ _%maximum421454%_)
      (let* ((_%$obj421467%_
              (let ((_%val421464%_ _%$obj421453%_))
                (if (##structure-direct-instance-of?
                     _%val421464%_
                     'gxc#arithmetic-entry::t)
                    _%val421464%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val421464%_))
                      '#!void))))
             (_%maximum421480%_
              (let ((_%val421472%_ _%maximum421454%_))
                (if (or (not _%val421472%_) (fixnum? _%val421472%_))
                    _%val421472%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (fixnum? val))) val)
                         'value:
                         _%val421472%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-maximum-set!
         _%$obj421467%_
         _%maximum421480%_))))
  (define gxc#__arithmetic-entry-domain-set!
    (lambda (_%$obj421428%_ _%domain421429%_)
      (let* ((_%$obj421438%_ _%$obj421428%_)
             (_%domain421443%_ _%domain421429%_))
        (##unchecked-structure-set!
         _%$obj421438%_
         _%domain421443%_
         '4
         '#f
         '#f))))
  (define gxc#arithmetic-entry-domain-set!
    (lambda (_%$obj421396%_ _%domain421397%_)
      (let* ((_%$obj421410%_
              (let ((_%val421407%_ _%$obj421396%_))
                (if (##structure-direct-instance-of?
                     _%val421407%_
                     'gxc#arithmetic-entry::t)
                    _%val421407%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val421407%_))
                      '#!void))))
             (_%domain421418%_
              (let ((_%val421415%_ _%domain421397%_))
                (if (symbol? _%val421415%_)
                    _%val421415%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val421415%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-domain-set! _%$obj421410%_ _%domain421418%_))))
  (define gxc#__arithmetic-entry-direct-set!
    (lambda (_%$obj421371%_ _%direct421372%_)
      (let* ((_%$obj421381%_ _%$obj421371%_)
             (_%direct421386%_ _%direct421372%_))
        (##unchecked-structure-set!
         _%$obj421381%_
         _%direct421386%_
         '5
         '#f
         '#f))))
  (define gxc#arithmetic-entry-direct-set!
    (lambda (_%$obj421339%_ _%direct421340%_)
      (let* ((_%$obj421353%_
              (let ((_%val421350%_ _%$obj421339%_))
                (if (##structure-direct-instance-of?
                     _%val421350%_
                     'gxc#arithmetic-entry::t)
                    _%val421350%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val421350%_))
                      '#!void))))
             (_%direct421361%_
              (let ((_%val421358%_ _%direct421340%_))
                (if (symbol? _%val421358%_)
                    _%val421358%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val421358%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-direct-set! _%$obj421353%_ _%direct421361%_))))
  (define gxc#__arithmetic-entry-guarded-set!
    (lambda (_%$obj421314%_ _%guarded421315%_)
      (let* ((_%$obj421324%_ _%$obj421314%_)
             (_%guarded421329%_ _%guarded421315%_))
        (##unchecked-structure-set!
         _%$obj421324%_
         _%guarded421329%_
         '6
         '#f
         '#f))))
  (define gxc#arithmetic-entry-guarded-set!
    (lambda (_%$obj421277%_ _%guarded421278%_)
      (let* ((_%$obj421291%_
              (let ((_%val421288%_ _%$obj421277%_))
                (if (##structure-direct-instance-of?
                     _%val421288%_
                     'gxc#arithmetic-entry::t)
                    _%val421288%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val421288%_))
                      '#!void))))
             (_%guarded421304%_
              (let ((_%val421296%_ _%guarded421278%_))
                (if (or (not _%val421296%_) (symbol? _%val421296%_))
                    _%val421296%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val421296%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-guarded-set!
         _%$obj421291%_
         _%guarded421304%_))))
  (define gxc#__arithmetic-entry-result-set!
    (lambda (_%$obj421252%_ _%result421253%_)
      (let* ((_%$obj421262%_ _%$obj421252%_)
             (_%result421267%_ _%result421253%_))
        (##unchecked-structure-set!
         _%$obj421262%_
         _%result421267%_
         '7
         '#f
         '#f))))
  (define gxc#arithmetic-entry-result-set!
    (lambda (_%$obj421220%_ _%result421221%_)
      (let* ((_%$obj421234%_
              (let ((_%val421231%_ _%$obj421220%_))
                (if (##structure-direct-instance-of?
                     _%val421231%_
                     'gxc#arithmetic-entry::t)
                    _%val421231%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val421231%_))
                      '#!void))))
             (_%result421242%_
              (let ((_%val421239%_ _%result421221%_))
                (if (symbol? _%val421239%_)
                    _%val421239%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(symbol? val)
                         'value:
                         _%val421239%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-result-set! _%$obj421234%_ _%result421242%_))))
  (define gxc#__arithmetic-entry-obligation-set!
    (lambda (_%$obj421195%_ _%obligation421196%_)
      (let* ((_%$obj421205%_ _%$obj421195%_)
             (_%obligation421210%_ _%obligation421196%_))
        (##unchecked-structure-set!
         _%$obj421205%_
         _%obligation421210%_
         '8
         '#f
         '#f))))
  (define gxc#arithmetic-entry-obligation-set!
    (lambda (_%$obj421157%_ _%obligation421159%_)
      (let* ((_%$obj421172%_
              (let ((_%val421169%_ _%$obj421157%_))
                (if (##structure-direct-instance-of?
                     _%val421169%_
                     'gxc#arithmetic-entry::t)
                    _%val421169%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-entry? val)
                         'value:
                         _%val421169%_))
                      '#!void))))
             (_%obligation421185%_
              (let ((_%val421177%_ _%obligation421159%_))
                (if (or (not _%val421177%_) (symbol? _%val421177%_))
                    _%val421177%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (symbol? val))) val)
                         'value:
                         _%val421177%_))
                      '#!void)))))
        (gxc#__arithmetic-entry-obligation-set!
         _%$obj421172%_
         _%obligation421185%_))))
  (define gxc#arithmetic-table::t
    (let ((__tmp422419 (list))
          (__tmp422418
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-table::t
       'arithmetic-table
       __tmp422419
       '(calls results domains sums equalities)
       __tmp422418
       '#f)))
  (define gxc#arithmetic-table?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-table::t)))
  (define gxc#arithmetic-table-calls
    (let ()
      (##fast-call __make-class-slot-accessor gxc#arithmetic-table::t 'calls)))
  (define gxc#arithmetic-table-results
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-table::t
       'results)))
  (define gxc#arithmetic-table-domains
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#arithmetic-table-sums
    (let ()
      (##fast-call __make-class-slot-accessor gxc#arithmetic-table::t 'sums)))
  (define gxc#arithmetic-table-equalities
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-table::t
       'equalities)))
  (define gxc#arithmetic-table-unchecked-calls-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-table::t 'calls)))
  (define gxc#arithmetic-table-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-table::t
       'results)))
  (define gxc#arithmetic-table-domains-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#arithmetic-table-sums-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-table::t 'sums)))
  (define gxc#arithmetic-table-equalities-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-table::t
       'equalities)))
  (define gxc#&arithmetic-table-calls
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'calls)))
  (define gxc#&arithmetic-table-results
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'results)))
  (define gxc#&arithmetic-table-domains
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#&arithmetic-table-sums
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'sums)))
  (define gxc#&arithmetic-table-equalities
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-table::t
       'equalities)))
  (define gxc#&arithmetic-table-unchecked-calls-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'calls)))
  (define gxc#&arithmetic-table-unchecked-results-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'results)))
  (define gxc#&arithmetic-table-domains-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'domains)))
  (define gxc#&arithmetic-table-sums-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'sums)))
  (define gxc#&arithmetic-table-equalities-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-table::t
       'equalities)))
  (define gxc#__make-arithmetic-table
    (lambda (_%calls421129%_
             _%results421130%_
             _%domains421131%_
             _%sums421132%_
             _%equalities421133%_)
      (let* ((_%calls421142%_ _%calls421129%_)
             (_%results421147%_ _%results421130%_))
        (##structure
         gxc#arithmetic-table::t
         _%calls421142%_
         _%results421147%_
         _%domains421131%_
         _%sums421132%_
         _%equalities421133%_))))
  (define gxc#make-arithmetic-table
    (lambda (_%calls421098%_
             _%results421099%_
             _%domains421100%_
             _%sums421102%_
             _%equalities421104%_)
      (let* ((_%calls421114%_
              (let ((_g422401_ _%calls421098%_))
                (if (##structure-direct-instance-of? _g422401_ 'HashTable::t)
                    _g422401_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g422401_)))))
             (_%results421119%_
              (let ((_g422402_ _%results421099%_))
                (if (##structure-direct-instance-of? _g422402_ 'HashTable::t)
                    _g422402_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g422402_))))))
        (gxc#__make-arithmetic-table
         _%calls421114%_
         _%results421119%_
         _%domains421100%_
         _%sums421102%_
         _%equalities421104%_))))
  (define gxc#__arithmetic-table-calls-set!
    (lambda (_%$obj421073%_ _%calls421074%_)
      (let* ((_%$obj421083%_ _%$obj421073%_) (_%calls421088%_ _%calls421074%_))
        (##unchecked-structure-set!
         _%$obj421083%_
         _%calls421088%_
         '1
         '#f
         '#f))))
  (define gxc#arithmetic-table-calls-set!
    (lambda (_%$obj421044%_ _%calls421045%_)
      (let* ((_%$obj421058%_
              (let ((_%val421055%_ _%$obj421044%_))
                (if (##structure-direct-instance-of?
                     _%val421055%_
                     'gxc#arithmetic-table::t)
                    _%val421055%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val421055%_))
                      '#!void))))
             (_%calls421063%_
              (let ((_g422403_ _%calls421045%_))
                (if (##structure-direct-instance-of? _g422403_ 'HashTable::t)
                    _g422403_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g422403_))))))
        (gxc#__arithmetic-table-calls-set! _%$obj421058%_ _%calls421063%_))))
  (define gxc#__arithmetic-table-results-set!
    (lambda (_%$obj421019%_ _%results421020%_)
      (let* ((_%$obj421029%_ _%$obj421019%_)
             (_%results421034%_ _%results421020%_))
        (##unchecked-structure-set!
         _%$obj421029%_
         _%results421034%_
         '2
         '#f
         '#f))))
  (define gxc#arithmetic-table-results-set!
    (lambda (_%$obj420989%_ _%results420991%_)
      (let* ((_%$obj421004%_
              (let ((_%val421001%_ _%$obj420989%_))
                (if (##structure-direct-instance-of?
                     _%val421001%_
                     'gxc#arithmetic-table::t)
                    _%val421001%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val421001%_))
                      '#!void))))
             (_%results421009%_
              (let ((_g422404_ _%results420991%_))
                (if (##structure-direct-instance-of? _g422404_ 'HashTable::t)
                    _g422404_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g422404_))))))
        (gxc#__arithmetic-table-results-set!
         _%$obj421004%_
         _%results421009%_))))
  (define gxc#arithmetic-loop::t
    (let ((__tmp422421 (list))
          (__tmp422420
           (cons (cons 'struct: '#t) (cons (cons 'final: '#t) '()))))
      (##fast-call
       make-class-type
       'gxc#arithmetic-loop::t
       'arithmetic-loop
       __tmp422421
       '(id assertions)
       __tmp422420
       '#f)))
  (define gxc#arithmetic-loop?
    (let () (##fast-call __make-class-predicate gxc#arithmetic-loop::t)))
  (define gxc#make-arithmetic-loop
    (lambda _%$args420986%_
      (##apply make-instance gxc#arithmetic-loop::t _%$args420986%_)))
  (define gxc#arithmetic-loop-id
    (let ()
      (##fast-call __make-class-slot-accessor gxc#arithmetic-loop::t 'id)))
  (define gxc#arithmetic-loop-assertions
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#arithmetic-loop-id-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#arithmetic-loop::t 'id)))
  (define gxc#arithmetic-loop-assertions-set!
    (let ()
      (##fast-call
       __make-class-slot-mutator
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#&arithmetic-loop-id
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-loop::t
       'id)))
  (define gxc#&arithmetic-loop-assertions
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#&arithmetic-loop-id-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-loop::t
       'id)))
  (define gxc#&arithmetic-loop-assertions-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#arithmetic-loop::t
       'assertions)))
  (define gxc#::arithmetic::t
    (let ((__tmp422423 (list gxc#::basic-xform::t))
          (__tmp422422 (cons (cons 'final: '#t) '())))
      (##fast-call
       make-class-type
       'gxc#::arithmetic::t
       '::arithmetic
       __tmp422423
       '(table rules predicates sources facts loops)
       __tmp422422
       '#f)))
  (define gxc#::arithmetic?
    (let () (##fast-call __make-class-predicate gxc#::arithmetic::t)))
  (define gxc#::arithmetic-table
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'table)))
  (define gxc#::arithmetic-rules
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'rules)))
  (define gxc#::arithmetic-predicates
    (let ()
      (##fast-call
       __make-class-slot-accessor
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#::arithmetic-sources
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'sources)))
  (define gxc#::arithmetic-facts
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'facts)))
  (define gxc#::arithmetic-loops
    (let ()
      (##fast-call __make-class-slot-accessor gxc#::arithmetic::t 'loops)))
  (define gxc#::arithmetic-unchecked-table-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'table)))
  (define gxc#::arithmetic-unchecked-rules-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'rules)))
  (define gxc#::arithmetic-unchecked-predicates-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'predicates)))
  (define gxc#::arithmetic-unchecked-sources-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'sources)))
  (define gxc#::arithmetic-facts-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'facts)))
  (define gxc#::arithmetic-loops-set!
    (let ()
      (##fast-call __make-class-slot-mutator gxc#::arithmetic::t 'loops)))
  (define gxc#&::arithmetic-table
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'table)))
  (define gxc#&::arithmetic-rules
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'rules)))
  (define gxc#&::arithmetic-predicates
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#&::arithmetic-sources
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'sources)))
  (define gxc#&::arithmetic-facts
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'facts)))
  (define gxc#&::arithmetic-loops
    (let ()
      (##fast-call
       __make-class-slot-unchecked-accessor
       gxc#::arithmetic::t
       'loops)))
  (define gxc#&::arithmetic-unchecked-table-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'table)))
  (define gxc#&::arithmetic-unchecked-rules-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'rules)))
  (define gxc#&::arithmetic-unchecked-predicates-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'predicates)))
  (define gxc#&::arithmetic-unchecked-sources-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'sources)))
  (define gxc#&::arithmetic-facts-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'facts)))
  (define gxc#&::arithmetic-loops-set!
    (let ()
      (##fast-call
       __make-class-slot-unchecked-mutator
       gxc#::arithmetic::t
       'loops)))
  (define gxc#__make-::arithmetic__%
    (lambda (_%@@keywords420913%_
             _%$%table420905420914%_
             _%$%rules420906420916%_
             _%$%predicates420907420918%_
             _%$%sources420908420920%_
             _%$%facts420909420922%_
             _%$%loops420910420924%_)
      (let* ((_%table420927%_
              (if (eq? _%$%table420905420914%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table420905420914%_))
             (_%rules420929%_
              (if (eq? _%$%rules420906420916%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules420906420916%_))
             (_%predicates420931%_
              (if (eq? _%$%predicates420907420918%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates420907420918%_))
             (_%sources420933%_
              (if (eq? _%$%sources420908420920%_ absent-value)
                  '#f
                  _%$%sources420908420920%_))
             (_%facts420935%_
              (if (eq? _%$%facts420909420922%_ absent-value)
                  '()
                  _%$%facts420909420922%_))
             (_%loops420937%_
              (if (eq? _%$%loops420910420924%_ absent-value)
                  '()
                  _%$%loops420910420924%_))
             (_%table420952%_ _%table420927%_)
             (_%rules420957%_ _%rules420929%_)
             (_%predicates420960%_ _%predicates420931%_)
             (_%sources420963%_ _%sources420933%_))
        (##structure
         gxc#::arithmetic::t
         _%table420952%_
         _%rules420957%_
         _%predicates420960%_
         _%sources420963%_
         _%facts420935%_
         _%loops420937%_))))
  (define gxc#__make-::arithmetic__@
    (letrec ((_g422430_
              (lambda (_g422431_
                       #!optional
                       (_g422433_ '#!missing-argument)
                       #!rest
                       _g422432_)
                (if (##vector? _g422431_)
                    (let _g422434_ ((_g422436_ _g422433_) (_g422437_ #f))
                      (cond ((##not (##pair? _g422436_))
                             (##apply gxc#__make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g422433_))
                            ((##keyword? (##car _g422436_))
                             (let _g422435_ ((_g422436_ _g422436_)
                                             (_g422424_ absent-value)
                                             (_g422425_ absent-value)
                                             (_g422426_ absent-value)
                                             (_g422427_ absent-value)
                                             (_g422428_ absent-value)
                                             (_g422429_ absent-value))
                               (if (##pair? _g422436_)
                                   (let ((_g422438_ (##car _g422436_))
                                         (_g422439_ (##cdr _g422436_)))
                                     (cond ((##not (##pair? _g422439_))
                                            (##apply keyword-dispatch
                                                     _g422431_
                                                     _g422430_
                                                     _g422433_))
                                           ((and (##eq? _g422438_ 'table:)
                                                 (##eq? _g422424_
                                                        absent-value))
                                            (_g422435_
                                             (##cdr _g422439_)
                                             (##car _g422439_)
                                             _g422425_
                                             _g422426_
                                             _g422427_
                                             _g422428_
                                             _g422429_))
                                           ((and (##eq? _g422438_ 'rules:)
                                                 (##eq? _g422425_
                                                        absent-value))
                                            (_g422435_
                                             (##cdr _g422439_)
                                             _g422424_
                                             (##car _g422439_)
                                             _g422426_
                                             _g422427_
                                             _g422428_
                                             _g422429_))
                                           ((and (##eq? _g422438_ 'predicates:)
                                                 (##eq? _g422426_
                                                        absent-value))
                                            (_g422435_
                                             (##cdr _g422439_)
                                             _g422424_
                                             _g422425_
                                             (##car _g422439_)
                                             _g422427_
                                             _g422428_
                                             _g422429_))
                                           ((and (##eq? _g422438_ 'sources:)
                                                 (##eq? _g422427_
                                                        absent-value))
                                            (_g422435_
                                             (##cdr _g422439_)
                                             _g422424_
                                             _g422425_
                                             _g422426_
                                             (##car _g422439_)
                                             _g422428_
                                             _g422429_))
                                           ((and (##eq? _g422438_ 'facts:)
                                                 (##eq? _g422428_
                                                        absent-value))
                                            (_g422435_
                                             (##cdr _g422439_)
                                             _g422424_
                                             _g422425_
                                             _g422426_
                                             _g422427_
                                             (##car _g422439_)
                                             _g422429_))
                                           ((and (##eq? _g422438_ 'loops:)
                                                 (##eq? _g422429_
                                                        absent-value))
                                            (_g422435_
                                             (##cdr _g422439_)
                                             _g422424_
                                             _g422425_
                                             _g422426_
                                             _g422427_
                                             _g422428_
                                             (##car _g422439_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g422431_
                                                     _g422430_
                                                     _g422433_))))
                                   (if _g422437_
                                       (begin
                                         (##set-cdr! _g422437_ '())
                                         (##apply gxc#__make-::arithmetic__%
                                                  #f
                                                  _g422424_
                                                  _g422425_
                                                  _g422426_
                                                  _g422427_
                                                  _g422428_
                                                  _g422429_
                                                  _g422433_))
                                       (gxc#__make-::arithmetic__%
                                        #f
                                        _g422424_
                                        _g422425_
                                        _g422426_
                                        _g422427_
                                        _g422428_
                                        _g422429_)))))
                            ((or (##eq? (##car _g422436_) '#!key)
                                 (##eq? (##car _g422436_) '#!rest))
                             (##apply keyword-dispatch
                                      _g422431_
                                      _g422430_
                                      _g422433_))
                            (else (_g422434_ (##cdr _g422436_) _g422436_))))
                    (##apply gxc#__make-::arithmetic__%
                             _g422431_
                             (symbolic-table-ref
                              _g422431_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g422431_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g422431_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g422431_
                              'sources:
                              absent-value)
                             (symbolic-table-ref
                              _g422431_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g422431_
                              'loops:
                              absent-value)
                             (if (##eq? _g422433_ '#!missing-argument)
                                 _g422432_
                                 (##cons _g422433_ _g422432_)))))))
      _g422430_))
  (define gxc#__make-::arithmetic
    (lambda _%$%args420911420983%_
      (gxc#__make-::arithmetic__@
       '#(loops: table: facts: sources: rules: predicates:)
       _%$%args420911420983%_)))
  (define gxc#make-::arithmetic__%
    (lambda (_%@@keywords420815%_
             _%$%table420807420816%_
             _%$%rules420808420818%_
             _%$%predicates420809420820%_
             _%$%sources420810420822%_
             _%$%facts420811420824%_
             _%$%loops420812420826%_)
      (let* ((_%table420829%_
              (if (eq? _%$%table420807420816%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table420807420816%_))
             (_%rules420831%_
              (if (eq? _%$%rules420808420818%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules420808420818%_))
             (_%predicates420833%_
              (if (eq? _%$%predicates420809420820%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates420809420820%_))
             (_%sources420835%_
              (if (eq? _%$%sources420810420822%_ absent-value)
                  '#f
                  _%$%sources420810420822%_))
             (_%facts420837%_
              (if (eq? _%$%facts420811420824%_ absent-value)
                  '()
                  _%$%facts420811420824%_))
             (_%loops420840%_
              (if (eq? _%$%loops420812420826%_ absent-value)
                  '()
                  _%$%loops420812420826%_))
             (_%table420859%_
              (let ((_%val420856%_ _%table420829%_))
                (if (##structure-direct-instance-of?
                     _%val420856%_
                     'gxc#arithmetic-table::t)
                    _%val420856%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val420856%_))
                      '#!void))))
             (_%rules420864%_
              (let ((_g422407_ _%rules420831%_))
                (if (##structure-direct-instance-of? _g422407_ 'HashTable::t)
                    _g422407_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g422407_)))))
             (_%predicates420870%_
              (let ((_%val420867%_ _%predicates420833%_))
                (if (procedure? _%val420867%_)
                    _%val420867%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val420867%_))
                      '#!void))))
             (_%sources420881%_
              (let ((_%val420873%_ _%sources420835%_))
                (if (or (not _%val420873%_)
                        (##structure-direct-instance-of?
                         _%val420873%_
                         'HashTable::t))
                    _%val420873%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         'value:
                         _%val420873%_))
                      '#!void)))))
        (gxc#__make-::arithmetic__%
         '#f
         _%table420859%_
         _%rules420864%_
         _%predicates420870%_
         _%sources420881%_
         _%facts420837%_
         _%loops420840%_))))
  (define gxc#make-::arithmetic__@
    (letrec ((_g422446_
              (lambda (_g422447_
                       #!optional
                       (_g422449_ '#!missing-argument)
                       #!rest
                       _g422448_)
                (if (##vector? _g422447_)
                    (let _g422450_ ((_g422452_ _g422449_) (_g422453_ #f))
                      (cond ((##not (##pair? _g422452_))
                             (##apply gxc#make-::arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g422449_))
                            ((##keyword? (##car _g422452_))
                             (let _g422451_ ((_g422452_ _g422452_)
                                             (_g422440_ absent-value)
                                             (_g422441_ absent-value)
                                             (_g422442_ absent-value)
                                             (_g422443_ absent-value)
                                             (_g422444_ absent-value)
                                             (_g422445_ absent-value))
                               (if (##pair? _g422452_)
                                   (let ((_g422454_ (##car _g422452_))
                                         (_g422455_ (##cdr _g422452_)))
                                     (cond ((##not (##pair? _g422455_))
                                            (##apply keyword-dispatch
                                                     _g422447_
                                                     _g422446_
                                                     _g422449_))
                                           ((and (##eq? _g422454_ 'table:)
                                                 (##eq? _g422440_
                                                        absent-value))
                                            (_g422451_
                                             (##cdr _g422455_)
                                             (##car _g422455_)
                                             _g422441_
                                             _g422442_
                                             _g422443_
                                             _g422444_
                                             _g422445_))
                                           ((and (##eq? _g422454_ 'rules:)
                                                 (##eq? _g422441_
                                                        absent-value))
                                            (_g422451_
                                             (##cdr _g422455_)
                                             _g422440_
                                             (##car _g422455_)
                                             _g422442_
                                             _g422443_
                                             _g422444_
                                             _g422445_))
                                           ((and (##eq? _g422454_ 'predicates:)
                                                 (##eq? _g422442_
                                                        absent-value))
                                            (_g422451_
                                             (##cdr _g422455_)
                                             _g422440_
                                             _g422441_
                                             (##car _g422455_)
                                             _g422443_
                                             _g422444_
                                             _g422445_))
                                           ((and (##eq? _g422454_ 'sources:)
                                                 (##eq? _g422443_
                                                        absent-value))
                                            (_g422451_
                                             (##cdr _g422455_)
                                             _g422440_
                                             _g422441_
                                             _g422442_
                                             (##car _g422455_)
                                             _g422444_
                                             _g422445_))
                                           ((and (##eq? _g422454_ 'facts:)
                                                 (##eq? _g422444_
                                                        absent-value))
                                            (_g422451_
                                             (##cdr _g422455_)
                                             _g422440_
                                             _g422441_
                                             _g422442_
                                             _g422443_
                                             (##car _g422455_)
                                             _g422445_))
                                           ((and (##eq? _g422454_ 'loops:)
                                                 (##eq? _g422445_
                                                        absent-value))
                                            (_g422451_
                                             (##cdr _g422455_)
                                             _g422440_
                                             _g422441_
                                             _g422442_
                                             _g422443_
                                             _g422444_
                                             (##car _g422455_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g422447_
                                                     _g422446_
                                                     _g422449_))))
                                   (if _g422453_
                                       (begin
                                         (##set-cdr! _g422453_ '())
                                         (##apply gxc#make-::arithmetic__%
                                                  #f
                                                  _g422440_
                                                  _g422441_
                                                  _g422442_
                                                  _g422443_
                                                  _g422444_
                                                  _g422445_
                                                  _g422449_))
                                       (gxc#make-::arithmetic__%
                                        #f
                                        _g422440_
                                        _g422441_
                                        _g422442_
                                        _g422443_
                                        _g422444_
                                        _g422445_)))))
                            ((or (##eq? (##car _g422452_) '#!key)
                                 (##eq? (##car _g422452_) '#!rest))
                             (##apply keyword-dispatch
                                      _g422447_
                                      _g422446_
                                      _g422449_))
                            (else (_g422450_ (##cdr _g422452_) _g422452_))))
                    (##apply gxc#make-::arithmetic__%
                             _g422447_
                             (symbolic-table-ref
                              _g422447_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g422447_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g422447_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g422447_
                              'sources:
                              absent-value)
                             (symbolic-table-ref
                              _g422447_
                              'facts:
                              absent-value)
                             (symbolic-table-ref
                              _g422447_
                              'loops:
                              absent-value)
                             (if (##eq? _g422449_ '#!missing-argument)
                                 _g422448_
                                 (##cons _g422449_ _g422448_)))))))
      _g422446_))
  (define gxc#make-::arithmetic
    (lambda _%$%args420813420901%_
      (gxc#make-::arithmetic__@
       '#(loops: table: facts: sources: rules: predicates:)
       _%$%args420813420901%_)))
  (define gxc#__::arithmetic-table-set!
    (lambda (_%$obj420781%_ _%table420782%_)
      (let* ((_%$obj420791%_ _%$obj420781%_) (_%table420796%_ _%table420782%_))
        (##unchecked-structure-set!
         _%$obj420791%_
         _%table420796%_
         '1
         '#f
         '#f))))
  (define gxc#::arithmetic-table-set!
    (lambda (_%$obj420749%_ _%table420750%_)
      (let* ((_%$obj420763%_
              (let ((_%val420760%_ _%$obj420749%_))
                (if (##structure-direct-instance-of?
                     _%val420760%_
                     'gxc#::arithmetic::t)
                    _%val420760%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(::arithmetic? val)
                         'value:
                         _%val420760%_))
                      '#!void))))
             (_%table420771%_
              (let ((_%val420768%_ _%table420750%_))
                (if (##structure-direct-instance-of?
                     _%val420768%_
                     'gxc#arithmetic-table::t)
                    _%val420768%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val420768%_))
                      '#!void)))))
        (gxc#__::arithmetic-table-set! _%$obj420763%_ _%table420771%_))))
  (define gxc#__::arithmetic-rules-set!
    (lambda (_%$obj420724%_ _%rules420725%_)
      (let* ((_%$obj420734%_ _%$obj420724%_) (_%rules420739%_ _%rules420725%_))
        (##unchecked-structure-set!
         _%$obj420734%_
         _%rules420739%_
         '2
         '#f
         '#f))))
  (define gxc#::arithmetic-rules-set!
    (lambda (_%$obj420695%_ _%rules420696%_)
      (let* ((_%$obj420709%_
              (let ((_%val420706%_ _%$obj420695%_))
                (if (##structure-direct-instance-of?
                     _%val420706%_
                     'gxc#::arithmetic::t)
                    _%val420706%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(::arithmetic? val)
                         'value:
                         _%val420706%_))
                      '#!void))))
             (_%rules420714%_
              (let ((_g422408_ _%rules420696%_))
                (if (##structure-direct-instance-of? _g422408_ 'HashTable::t)
                    _g422408_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g422408_))))))
        (gxc#__::arithmetic-rules-set! _%$obj420709%_ _%rules420714%_))))
  (define gxc#__::arithmetic-predicates-set!
    (lambda (_%$obj420670%_ _%predicates420671%_)
      (let* ((_%$obj420680%_ _%$obj420670%_)
             (_%predicates420685%_ _%predicates420671%_))
        (##unchecked-structure-set!
         _%$obj420680%_
         _%predicates420685%_
         '3
         '#f
         '#f))))
  (define gxc#::arithmetic-predicates-set!
    (lambda (_%$obj420638%_ _%predicates420639%_)
      (let* ((_%$obj420652%_
              (let ((_%val420649%_ _%$obj420638%_))
                (if (##structure-direct-instance-of?
                     _%val420649%_
                     'gxc#::arithmetic::t)
                    _%val420649%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(::arithmetic? val)
                         'value:
                         _%val420649%_))
                      '#!void))))
             (_%predicates420660%_
              (let ((_%val420657%_ _%predicates420639%_))
                (if (procedure? _%val420657%_)
                    _%val420657%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val420657%_))
                      '#!void)))))
        (gxc#__::arithmetic-predicates-set!
         _%$obj420652%_
         _%predicates420660%_))))
  (define gxc#__::arithmetic-sources-set!
    (lambda (_%$obj420613%_ _%sources420614%_)
      (let* ((_%$obj420623%_ _%$obj420613%_)
             (_%sources420628%_ _%sources420614%_))
        (##unchecked-structure-set!
         _%$obj420623%_
         _%sources420628%_
         '4
         '#f
         '#f))))
  (define gxc#::arithmetic-sources-set!
    (lambda (_%$obj420575%_ _%sources420577%_)
      (let* ((_%$obj420590%_
              (let ((_%val420587%_ _%$obj420575%_))
                (if (##structure-direct-instance-of?
                     _%val420587%_
                     'gxc#::arithmetic::t)
                    _%val420587%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(::arithmetic? val)
                         'value:
                         _%val420587%_))
                      '#!void))))
             (_%sources420603%_
              (let ((_%val420595%_ _%sources420577%_))
                (if (or (not _%val420595%_)
                        (##structure-direct-instance-of?
                         _%val420595%_
                         'HashTable::t))
                    _%val420595%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         'value:
                         _%val420595%_))
                      '#!void)))))
        (gxc#__::arithmetic-sources-set! _%$obj420590%_ _%sources420603%_))))
  (define gxc#::arithmetic-bind-methods!
    (let ((__tmp422456
           (lambda ()
             (force gxc#::basic-xform-bind-methods!)
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#if
                gxc#arithmetic-if%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#call
                gxc#arithmetic-call%))
             (let ()
               (##fast-call
                bind-method!__0
                gxc#::arithmetic::t
                '%#begin-annotation
                gxc#arithmetic-annotation%))
             (let () (##fast-call __seal-class! gxc#::arithmetic::t)))))
      (##fast-call make-atomic-promise __tmp422456)))
  (define gxc#__apply-arithmetic__%
    (lambda (_%@@keywords420455%_
             _%$%table420449420456%_
             _%$%rules420450420457%_
             _%$%predicates420451420458%_
             _%$%sources420452420459%_
             _%stx420460%_)
      (let* ((_%table420462%_
              (if (eq? _%$%table420449420456%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table420449420456%_))
             (_%rules420464%_
              (if (eq? _%$%rules420450420457%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules420450420457%_))
             (_%predicates420466%_
              (if (eq? _%$%predicates420451420458%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates420451420458%_))
             (_%sources420468%_
              (if (eq? _%$%sources420452420459%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources420452420459%_))
             (_%table420481%_ _%table420462%_)
             (_%rules420486%_ _%rules420464%_)
             (_%predicates420489%_ _%predicates420466%_)
             (_%sources420492%_ _%sources420468%_))
        (force gxc#::arithmetic-bind-methods!)
        (let* ((_%self420556%_
                (let* ((_%table420502%_ _%table420481%_)
                       (_%rules420505%_ _%rules420486%_)
                       (_%predicates420508%_ _%predicates420489%_)
                       (_%sources420511%_ _%sources420492%_)
                       (_%facts420514%_ '())
                       (_%loops420517%_ '())
                       (_%table420524%_
                        (let ((_%val420521%_ _%table420502%_)) _%val420521%_))
                       (_%rules420535%_ _%rules420505%_)
                       (_%predicates420541%_
                        (let ((_%val420538%_ _%predicates420508%_))
                          _%val420538%_))
                       (_%sources420552%_ _%sources420511%_))
                  (gxc#__make-::arithmetic__%
                   '#f
                   _%table420524%_
                   _%rules420535%_
                   _%predicates420541%_
                   _%sources420552%_
                   _%facts420514%_
                   _%loops420517%_)))
               (__tmp422457
                (lambda ()
                  (let ()
                    (##fast-call
                     gxc#compile-e__1
                     _%self420556%_
                     _%stx420460%_)))))
          (##fast-call
           call-with-parameters__1
           __tmp422457
           gxc#current-compile-method
           _%self420556%_)))))
  (define gxc#__apply-arithmetic__@
    (letrec ((_g422462_
              (lambda (_g422463_
                       #!optional
                       (_g422465_ '#!missing-argument)
                       #!rest
                       _g422464_)
                (if (##vector? _g422463_)
                    (let _g422466_ ((_g422468_ _g422465_) (_g422469_ #f))
                      (cond ((##not (##pair? _g422468_))
                             (##apply gxc#__apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g422465_))
                            ((##keyword? (##car _g422468_))
                             (let _g422467_ ((_g422468_ _g422468_)
                                             (_g422458_ absent-value)
                                             (_g422459_ absent-value)
                                             (_g422460_ absent-value)
                                             (_g422461_ absent-value))
                               (if (##pair? _g422468_)
                                   (let ((_g422470_ (##car _g422468_))
                                         (_g422471_ (##cdr _g422468_)))
                                     (cond ((##not (##pair? _g422471_))
                                            (##apply keyword-dispatch
                                                     _g422463_
                                                     _g422462_
                                                     _g422465_))
                                           ((and (##eq? _g422470_ 'table:)
                                                 (##eq? _g422458_
                                                        absent-value))
                                            (_g422467_
                                             (##cdr _g422471_)
                                             (##car _g422471_)
                                             _g422459_
                                             _g422460_
                                             _g422461_))
                                           ((and (##eq? _g422470_ 'rules:)
                                                 (##eq? _g422459_
                                                        absent-value))
                                            (_g422467_
                                             (##cdr _g422471_)
                                             _g422458_
                                             (##car _g422471_)
                                             _g422460_
                                             _g422461_))
                                           ((and (##eq? _g422470_ 'predicates:)
                                                 (##eq? _g422460_
                                                        absent-value))
                                            (_g422467_
                                             (##cdr _g422471_)
                                             _g422458_
                                             _g422459_
                                             (##car _g422471_)
                                             _g422461_))
                                           ((and (##eq? _g422470_ 'sources:)
                                                 (##eq? _g422461_
                                                        absent-value))
                                            (_g422467_
                                             (##cdr _g422471_)
                                             _g422458_
                                             _g422459_
                                             _g422460_
                                             (##car _g422471_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g422463_
                                                     _g422462_
                                                     _g422465_))))
                                   (if _g422469_
                                       (begin
                                         (##set-cdr! _g422469_ '())
                                         (##apply gxc#__apply-arithmetic__%
                                                  #f
                                                  _g422458_
                                                  _g422459_
                                                  _g422460_
                                                  _g422461_
                                                  _g422465_))
                                       (gxc#__apply-arithmetic__%
                                        #f
                                        _g422458_
                                        _g422459_
                                        _g422460_
                                        _g422461_)))))
                            ((or (##eq? (##car _g422468_) '#!key)
                                 (##eq? (##car _g422468_) '#!rest))
                             (##apply keyword-dispatch
                                      _g422463_
                                      _g422462_
                                      _g422465_))
                            (else (_g422466_ (##cdr _g422468_) _g422468_))))
                    (##apply gxc#__apply-arithmetic__%
                             _g422463_
                             (symbolic-table-ref
                              _g422463_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g422463_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g422463_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g422463_
                              'sources:
                              absent-value)
                             (if (##eq? _g422465_ '#!missing-argument)
                                 _g422464_
                                 (##cons _g422465_ _g422464_)))))))
      _g422462_))
  (define gxc#__apply-arithmetic
    (lambda _%$%args420453420571%_
      (gxc#__apply-arithmetic__@
       '#(#f table: #f sources: rules: predicates:)
       _%$%args420453420571%_)))
  (define gxc#apply-arithmetic__%
    (lambda (_%@@keywords420373%_
             _%$%table420367420374%_
             _%$%rules420368420375%_
             _%$%predicates420369420376%_
             _%$%sources420370420377%_
             _%stx420378%_)
      (let* ((_%table420381%_
              (if (eq? _%$%table420367420374%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'table:))
                  _%$%table420367420374%_))
             (_%rules420383%_
              (if (eq? _%$%rules420368420375%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'rules:))
                  _%$%rules420368420375%_))
             (_%predicates420385%_
              (if (eq? _%$%predicates420369420376%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'predicates:))
                  _%$%predicates420369420376%_))
             (_%sources420387%_
              (if (eq? _%$%sources420370420377%_ absent-value)
                  (let ()
                    (declare (not safe))
                    (error '"Missing required keyword argument" 'sources:))
                  _%$%sources420370420377%_))
             (_%table420403%_
              (let ((_%val420400%_ _%table420381%_))
                (if (##structure-direct-instance-of?
                     _%val420400%_
                     'gxc#arithmetic-table::t)
                    _%val420400%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-arithmetic.ss\"@36.45-36.50"
                         'contract:
                         '(arithmetic-table? val)
                         'value:
                         _%val420400%_))
                      '#!void))))
             (_%rules420408%_
              (let ((_g422409_ _%rules420383%_))
                (if (##structure-direct-instance-of? _g422409_ 'HashTable::t)
                    _g422409_
                    (let ()
                      (##fast-call
                       cast-adapt
                       HashTable::interface
                       _g422409_)))))
             (_%predicates420414%_
              (let ((_%val420411%_ _%predicates420385%_))
                (if (procedure? _%val420411%_)
                    _%val420411%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         'gerbil/compiler/optimize-arithmetic
                         'contract:
                         '(procedure? val)
                         'value:
                         _%val420411%_))
                      '#!void))))
             (_%sources420425%_
              (let ((_%val420417%_ _%sources420387%_))
                (if (or (not _%val420417%_)
                        (##structure-direct-instance-of?
                         _%val420417%_
                         'HashTable::t))
                    _%val420417%_
                    (begin
                      (let ()
                        (declare (not safe))
                        (raise-contract-violation-error
                         '"contract violation"
                         'context:
                         '"\"gerbil/compiler/optimize-arithmetic.ss\"@36.96-36.103"
                         'contract:
                         '((lambda (val) (or (not val) (HashTable? val))) val)
                         'value:
                         _%val420417%_))
                      '#!void)))))
        (gxc#__apply-arithmetic__%
         '#f
         _%table420403%_
         _%rules420408%_
         _%predicates420414%_
         _%sources420425%_
         _%stx420378%_))))
  (define gxc#apply-arithmetic__@
    (letrec ((_g422476_
              (lambda (_g422477_
                       #!optional
                       (_g422479_ '#!missing-argument)
                       #!rest
                       _g422478_)
                (if (##vector? _g422477_)
                    (let _g422480_ ((_g422482_ _g422479_) (_g422483_ #f))
                      (cond ((##not (##pair? _g422482_))
                             (##apply gxc#apply-arithmetic__%
                                      #f
                                      absent-value
                                      absent-value
                                      absent-value
                                      absent-value
                                      _g422479_))
                            ((##keyword? (##car _g422482_))
                             (let _g422481_ ((_g422482_ _g422482_)
                                             (_g422472_ absent-value)
                                             (_g422473_ absent-value)
                                             (_g422474_ absent-value)
                                             (_g422475_ absent-value))
                               (if (##pair? _g422482_)
                                   (let ((_g422484_ (##car _g422482_))
                                         (_g422485_ (##cdr _g422482_)))
                                     (cond ((##not (##pair? _g422485_))
                                            (##apply keyword-dispatch
                                                     _g422477_
                                                     _g422476_
                                                     _g422479_))
                                           ((and (##eq? _g422484_ 'table:)
                                                 (##eq? _g422472_
                                                        absent-value))
                                            (_g422481_
                                             (##cdr _g422485_)
                                             (##car _g422485_)
                                             _g422473_
                                             _g422474_
                                             _g422475_))
                                           ((and (##eq? _g422484_ 'rules:)
                                                 (##eq? _g422473_
                                                        absent-value))
                                            (_g422481_
                                             (##cdr _g422485_)
                                             _g422472_
                                             (##car _g422485_)
                                             _g422474_
                                             _g422475_))
                                           ((and (##eq? _g422484_ 'predicates:)
                                                 (##eq? _g422474_
                                                        absent-value))
                                            (_g422481_
                                             (##cdr _g422485_)
                                             _g422472_
                                             _g422473_
                                             (##car _g422485_)
                                             _g422475_))
                                           ((and (##eq? _g422484_ 'sources:)
                                                 (##eq? _g422475_
                                                        absent-value))
                                            (_g422481_
                                             (##cdr _g422485_)
                                             _g422472_
                                             _g422473_
                                             _g422474_
                                             (##car _g422485_)))
                                           (else
                                            (##apply keyword-dispatch
                                                     _g422477_
                                                     _g422476_
                                                     _g422479_))))
                                   (if _g422483_
                                       (begin
                                         (##set-cdr! _g422483_ '())
                                         (##apply gxc#apply-arithmetic__%
                                                  #f
                                                  _g422472_
                                                  _g422473_
                                                  _g422474_
                                                  _g422475_
                                                  _g422479_))
                                       (gxc#apply-arithmetic__%
                                        #f
                                        _g422472_
                                        _g422473_
                                        _g422474_
                                        _g422475_)))))
                            ((or (##eq? (##car _g422482_) '#!key)
                                 (##eq? (##car _g422482_) '#!rest))
                             (##apply keyword-dispatch
                                      _g422477_
                                      _g422476_
                                      _g422479_))
                            (else (_g422480_ (##cdr _g422482_) _g422482_))))
                    (##apply gxc#apply-arithmetic__%
                             _g422477_
                             (symbolic-table-ref
                              _g422477_
                              'table:
                              absent-value)
                             (symbolic-table-ref
                              _g422477_
                              'rules:
                              absent-value)
                             (symbolic-table-ref
                              _g422477_
                              'predicates:
                              absent-value)
                             (symbolic-table-ref
                              _g422477_
                              'sources:
                              absent-value)
                             (if (##eq? _g422479_ '#!missing-argument)
                                 _g422478_
                                 (##cons _g422479_ _g422478_)))))))
      _g422476_))
  (define gxc#apply-arithmetic
    (lambda _%$%args420371420445%_
      (gxc#apply-arithmetic__@
       '#(#f table: #f sources: rules: predicates:)
       _%$%args420371420445%_)))
  (define gxc#__make-arithmetic-context__%
    (lambda (_%rules419534%_ _%predicates419535%_ _%sources419536%_)
      (let ((_%rules419545%_ _%rules419534%_))
        (letrec* ((_%sums419557%_
                   (let* ((_%rules420344%_ _%rules419545%_)
                          (_%rules420348%_ _%rules420344%_))
                     (##fast-call gxc#__loop-index-sums _%rules420348%_)))
                  (_%equalities419560%_
                   (let ((__tmp422487
                          (lambda (_%rule420249%_)
                            (let* ((_%$%rule420250420266%_ _%rule420249%_)
                                   (_%$%else420252420274%_ (lambda () '#f))
                                   (_%$%K420254420279%_
                                    (lambda (_%op420277%_) _%op420277%_)))
                              (if (pair? _%$%rule420250420266%_)
                                  (let ((_%$%tl420256420282%_
                                         (##cdr _%$%rule420250420266%_)))
                                    (if (pair? _%$%tl420256420282%_)
                                        (let ((_%$%hd420257420285%_
                                               (##car _%$%tl420256420282%_))
                                              (_%$%tl420258420287%_
                                               (##cdr _%$%tl420256420282%_)))
                                          (if (pair? _%$%hd420257420285%_)
                                              (let ((_%$%hd420261420290%_
                                                     (##car _%$%hd420257420285%_))
                                                    (_%$%tl420262420292%_
                                                     (##cdr _%$%hd420257420285%_)))
                                                (if (##eq? _%$%hd420261420290%_
                                                           'index-equality)
                                                    (if (pair? _%$%tl420262420292%_)
                                                        (let ((_%$%hd420263420295%_
                                                               (##car _%$%tl420262420292%_))
                                                              (_%$%tl420264420297%_
                                                               (##cdr _%$%tl420262420292%_)))
                                                          (let ((_%op420300%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%hd420263420295%_))
                    (if (null? _%$%tl420264420297%_)
                        (if (pair? _%$%tl420258420287%_)
                            (let ((_%$%hd420259420302%_
                                   (##car _%$%tl420258420287%_))
                                  (_%$%tl420260420304%_
                                   (##cdr _%$%tl420258420287%_)))
                              (if (null? _%$%hd420259420302%_)
                                  (if (null? _%$%tl420260420304%_)
                                      (let ()
                                        (declare (not safe))
                                        (_%$%K420254420279%_ _%op420300%_))
                                      (let ()
                                        (declare (not safe))
                                        (_%$%else420252420274%_)))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else420252420274%_))))
                            (let ()
                              (declare (not safe))
                              (_%$%else420252420274%_)))
                        (let ()
                          (declare (not safe))
                          (_%$%else420252420274%_)))))
                (let () (declare (not safe)) (_%$%else420252420274%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%else420252420274%_))))
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else420252420274%_))))
                                        (let ()
                                          (declare (not safe))
                                          (_%$%else420252420274%_))))
                                  (let ()
                                    (declare (not safe))
                                    (_%$%else420252420274%_))))))
                         (__tmp422486
                          (let* ((_%h420314%_ _%rules419545%_)
                                 (_%key420317%_ 'index-equality)
                                 (_%default420320%_ '())
                                 (_%key420342%_
                                  (let ((_%owner420334%_ _%h420314%_)
                                        (_%candidate420336%_ _%key420317%_))
                                    _%candidate420336%_)))
                            (##fast-call
                             __hash-ref__case1
                             _%h420314%_
                             _%key420342%_
                             _%default420320%_))))
                     (##fast-call filter-map__0 __tmp422487 __tmp422486))))
          (let ((_%calls419562%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%results419563%_
                 (let () (declare (not safe)) (make-hash-table-eq)))
                (_%domains419564%_ '()))
            (for-each
             (lambda (_%rule419566%_)
               (let* ((_%$%rule419567419597%_ _%rule419566%_)
                      (_%$%else419569419605%_ (lambda () '#!void))
                      (_%$%K419571419830%_
                       (lambda (_%obligation419608%_
                                _%result419609%_
                                _%guarded419610%_
                                _%direct419611%_
                                _%domain419612%_
                                _%maximum419613%_
                                _%minimum419614%_
                                _%name419615%_)
                         (let* ((_%h419630%_ _%calls419562%_)
                                (_%key419633%_ _%name419615%_)
                                (_%update419742%_
                                 (lambda (_%$%g419635419637%_)
                                   (cons (let* ((_%operator419640%_
                                                 _%name419615%_)
                                                (_%minimum419643%_
                                                 _%minimum419614%_)
                                                (_%maximum419646%_
                                                 _%maximum419613%_)
                                                (_%domain419649%_
                                                 _%domain419612%_)
                                                (_%direct419652%_
                                                 _%direct419611%_)
                                                (_%guarded419655%_
                                                 _%guarded419610%_)
                                                (_%result419658%_
                                                 _%result419609%_)
                                                (_%obligation419661%_
                                                 _%obligation419608%_)
                                                (_%operator419668%_
                                                 (let ((_%val419665%_
                                                        _%operator419640%_))
                                                   (if (symbol? _%val419665%_)
                                                       _%val419665%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (raise-contract-violation-error
                                                            '"contract violation"
                                                            'context:
                                                            'gerbil/compiler/optimize-arithmetic
                                                            'contract:
                                                            '(symbol? val)
                                                            'value:
                                                            _%val419665%_))
                                                         '#!void))))
                                                (_%minimum419687%_
                                                 (let ((_%val419684%_
                                                        _%minimum419643%_))
                                                   (if (fixnum? _%val419684%_)
                                                       _%val419684%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (raise-contract-violation-error
                                                            '"contract violation"
                                                            'context:
                                                            'gerbil/compiler/optimize-arithmetic
                                                            'contract:
                                                            '(fixnum? val)
                                                            'value:
                                                            _%val419684%_))
                                                         '#!void))))
                                                (_%maximum419698%_
                                                 (let ((_%val419690%_
                                                        _%maximum419646%_))
                                                   (if (or (not _%val419690%_)
                                                           (fixnum? _%val419690%_))
                                                       _%val419690%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (raise-contract-violation-error
                                                            '"contract violation"
                                                            'context:
                                                            'gerbil/compiler/optimize-arithmetic
                                                            'contract:
                                                            '((lambda (val)
                                                                (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (fixnum? val)))
                      val)
                    'value:
                    _%val419690%_))
                 '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%domain419704%_
                                                 (let ((_%val419701%_
                                                        _%domain419649%_))
                                                   (if (symbol? _%val419701%_)
                                                       _%val419701%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (raise-contract-violation-error
                                                            '"contract violation"
                                                            'context:
                                                            'gerbil/compiler/optimize-arithmetic
                                                            'contract:
                                                            '(symbol? val)
                                                            'value:
                                                            _%val419701%_))
                                                         '#!void))))
                                                (_%direct419710%_
                                                 (let ((_%val419707%_
                                                        _%direct419652%_))
                                                   (if (symbol? _%val419707%_)
                                                       _%val419707%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (raise-contract-violation-error
                                                            '"contract violation"
                                                            'context:
                                                            'gerbil/compiler/optimize-arithmetic
                                                            'contract:
                                                            '(symbol? val)
                                                            'value:
                                                            _%val419707%_))
                                                         '#!void))))
                                                (_%guarded419721%_
                                                 (let ((_%val419713%_
                                                        _%guarded419655%_))
                                                   (if (or (not _%val419713%_)
                                                           (symbol? _%val419713%_))
                                                       _%val419713%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (raise-contract-violation-error
                                                            '"contract violation"
                                                            'context:
                                                            'gerbil/compiler/optimize-arithmetic
                                                            'contract:
                                                            '((lambda (val)
                                                                (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (symbol? val)))
                      val)
                    'value:
                    _%val419713%_))
                 '#!void))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%result419727%_
                                                 (let ((_%val419724%_
                                                        _%result419658%_))
                                                   (if (symbol? _%val419724%_)
                                                       _%val419724%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (raise-contract-violation-error
                                                            '"contract violation"
                                                            'context:
                                                            'gerbil/compiler/optimize-arithmetic
                                                            'contract:
                                                            '(symbol? val)
                                                            'value:
                                                            _%val419724%_))
                                                         '#!void))))
                                                (_%obligation419738%_
                                                 (let ((_%val419730%_
                                                        _%obligation419661%_))
                                                   (if (or (not _%val419730%_)
                                                           (symbol? _%val419730%_))
                                                       _%val419730%_
                                                       (begin
                                                         (let ()
                                                           (declare (not safe))
                                                           (raise-contract-violation-error
                                                            '"contract violation"
                                                            'context:
                                                            'gerbil/compiler/optimize-arithmetic
                                                            'contract:
                                                            '((lambda (val)
                                                                (or (not val)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (symbol? val)))
                      val)
                    'value:
                    _%val419730%_))
                 '#!void)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                           (gxc#__make-arithmetic-entry
                                            _%operator419668%_
                                            _%minimum419687%_
                                            _%maximum419698%_
                                            _%domain419704%_
                                            _%direct419710%_
                                            _%guarded419721%_
                                            _%result419727%_
                                            _%obligation419738%_))
                                         _%$%g419635419637%_)))
                                (_%default419745%_ '())
                                (_%key419767%_
                                 (let ((_%owner419759%_ _%h419630%_)
                                       (_%candidate419761%_ _%key419633%_))
                                   _%candidate419761%_))
                                (_%update419783%_
                                 (let ((_%owner419769%_ _%h419630%_)
                                       (_%candidate419771%_ _%update419742%_))
                                   _%candidate419771%_)))
                           (##fast-call
                            __hash-update!__case1
                            _%h419630%_
                            _%key419767%_
                            _%update419783%_
                            _%default419745%_))
                         (let* ((_%h419790%_ _%results419563%_)
                                (_%key419793%_ _%direct419611%_)
                                (_%value419796%_ _%result419609%_)
                                (_%key419818%_
                                 (let ((_%owner419810%_ _%h419790%_)
                                       (_%candidate419812%_ _%key419793%_))
                                   _%candidate419812%_))
                                (_%value419828%_
                                 (let ((_%owner419820%_ _%h419790%_)
                                       (_%candidate419822%_ _%value419796%_))
                                   _%candidate419822%_)))
                           (##fast-call
                            __hash-put!
                            _%h419790%_
                            _%key419818%_
                            _%value419828%_))
                         (if (memq _%domain419612%_ _%domains419564%_)
                             '#!void
                             (set! _%domains419564%_
                                   (cons _%domain419612%_
                                         _%domains419564%_))))))
                 (if (pair? _%$%rule419567419597%_)
                     (let ((_%$%tl419573419833%_
                            (##cdr _%$%rule419567419597%_)))
                       (if (pair? _%$%tl419573419833%_)
                           (let ((_%$%hd419574419836%_
                                  (##car _%$%tl419573419833%_))
                                 (_%$%tl419575419838%_
                                  (##cdr _%$%tl419573419833%_)))
                             (if (pair? _%$%hd419574419836%_)
                                 (let ((_%$%hd419578419841%_
                                        (##car _%$%hd419574419836%_))
                                       (_%$%tl419579419843%_
                                        (##cdr _%$%hd419574419836%_)))
                                   (if (##eq? _%$%hd419578419841%_
                                              'arithmetic-operation)
                                       (if (pair? _%$%tl419579419843%_)
                                           (let ((_%$%hd419580419846%_
                                                  (##car _%$%tl419579419843%_))
                                                 (_%$%tl419581419848%_
                                                  (##cdr _%$%tl419579419843%_)))
                                             (let ((_%name419851%_
                                                    _%$%hd419580419846%_))
                                               (if (pair? _%$%tl419581419848%_)
                                                   (let ((_%$%hd419582419853%_
                                                          (##car _%$%tl419581419848%_))
                                                         (_%$%tl419583419855%_
                                                          (##cdr _%$%tl419581419848%_)))
                                                     (let ((_%minimum419858%_
                                                            _%$%hd419582419853%_))
                                                       (if (pair? _%$%tl419583419855%_)
                                                           (let ((_%$%hd419584419860%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl419583419855%_))
                         (_%$%tl419585419862%_ (##cdr _%$%tl419583419855%_)))
                     (let ((_%maximum419865%_ _%$%hd419584419860%_))
                       (if (pair? _%$%tl419585419862%_)
                           (let ((_%$%hd419586419867%_
                                  (##car _%$%tl419585419862%_))
                                 (_%$%tl419587419869%_
                                  (##cdr _%$%tl419585419862%_)))
                             (let ((_%domain419872%_ _%$%hd419586419867%_))
                               (if (pair? _%$%tl419587419869%_)
                                   (let ((_%$%hd419588419874%_
                                          (##car _%$%tl419587419869%_))
                                         (_%$%tl419589419876%_
                                          (##cdr _%$%tl419587419869%_)))
                                     (let ((_%direct419879%_
                                            _%$%hd419588419874%_))
                                       (if (pair? _%$%tl419589419876%_)
                                           (let ((_%$%hd419590419881%_
                                                  (##car _%$%tl419589419876%_))
                                                 (_%$%tl419591419883%_
                                                  (##cdr _%$%tl419589419876%_)))
                                             (let ((_%guarded419886%_
                                                    _%$%hd419590419881%_))
                                               (if (pair? _%$%tl419591419883%_)
                                                   (let ((_%$%hd419592419888%_
                                                          (##car _%$%tl419591419883%_))
                                                         (_%$%tl419593419890%_
                                                          (##cdr _%$%tl419591419883%_)))
                                                     (let ((_%result419893%_
                                                            _%$%hd419592419888%_))
                                                       (if (pair? _%$%tl419593419890%_)
                                                           (let ((_%$%hd419594419895%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl419593419890%_))
                         (_%$%tl419595419897%_ (##cdr _%$%tl419593419890%_)))
                     (let ((_%obligation419900%_ _%$%hd419594419895%_))
                       (if (null? _%$%tl419595419897%_)
                           (if (pair? _%$%tl419575419838%_)
                               (let ((_%$%hd419576419902%_
                                      (##car _%$%tl419575419838%_))
                                     (_%$%tl419577419904%_
                                      (##cdr _%$%tl419575419838%_)))
                                 (if (null? _%$%hd419576419902%_)
                                     (if (null? _%$%tl419577419904%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K419571419830%_
                                            _%obligation419900%_
                                            _%result419893%_
                                            _%guarded419886%_
                                            _%direct419879%_
                                            _%domain419872%_
                                            _%maximum419865%_
                                            _%minimum419858%_
                                            _%name419851%_))
                                         '#!void)
                                     '#!void))
                               '#!void)
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)))
                                   '#!void)))
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h419914%_ _%rules419545%_)
                    (_%key419917%_ 'arithmetic-operation)
                    (_%default419920%_ '())
                    (_%key419942%_
                     (let ((_%owner419934%_ _%h419914%_)
                           (_%candidate419936%_ _%key419917%_))
                       _%candidate419936%_)))
               (##fast-call
                __hash-ref__case1
                _%h419914%_
                _%key419942%_
                _%default419920%_)))
            (for-each
             (lambda (_%rule419944%_)
               (let* ((_%$%rule419945419965%_ _%rule419944%_)
                      (_%$%else419947419973%_ (lambda () '#!void))
                      (_%$%K419949420088%_
                       (lambda (_%domain419976%_
                                _%operator419977%_
                                _%variant419978%_)
                         (for-each
                          (lambda (_%entry419980%_)
                            (if (eq? _%domain419976%_
                                     (##direct-structure-ref
                                      _%entry419980%_
                                      '4
                                      gxc#arithmetic-entry::t
                                      '#f))
                                (let* ((_%h419995%_ _%calls419562%_)
                                       (_%key419998%_ _%variant419978%_)
                                       (_%update420005%_
                                        (lambda (_%$%g420000420002%_)
                                          (cons _%entry419980%_
                                                _%$%g420000420002%_)))
                                       (_%default420008%_ '())
                                       (_%key420033%_
                                        (let ((_%owner420025%_ _%h419995%_)
                                              (_%candidate420027%_
                                               _%key419998%_))
                                          _%candidate420027%_))
                                       (_%update420049%_
                                        (let ((_%owner420035%_ _%h419995%_)
                                              (_%candidate420037%_
                                               _%update420005%_))
                                          _%candidate420037%_)))
                                  (##fast-call
                                   __hash-update!__case1
                                   _%h419995%_
                                   _%key420033%_
                                   _%update420049%_
                                   _%default420008%_))
                                '#!void))
                          (let* ((_%h420058%_ _%calls419562%_)
                                 (_%key420061%_ _%operator419977%_)
                                 (_%default420064%_ '())
                                 (_%key420086%_
                                  (let ((_%owner420078%_ _%h420058%_)
                                        (_%candidate420080%_ _%key420061%_))
                                    _%candidate420080%_)))
                            (##fast-call
                             __hash-ref__case1
                             _%h420058%_
                             _%key420086%_
                             _%default420064%_))))))
                 (if (pair? _%$%rule419945419965%_)
                     (let ((_%$%tl419951420091%_
                            (##cdr _%$%rule419945419965%_)))
                       (if (pair? _%$%tl419951420091%_)
                           (let ((_%$%hd419952420094%_
                                  (##car _%$%tl419951420091%_))
                                 (_%$%tl419953420096%_
                                  (##cdr _%$%tl419951420091%_)))
                             (if (pair? _%$%hd419952420094%_)
                                 (let ((_%$%hd419956420099%_
                                        (##car _%$%hd419952420094%_))
                                       (_%$%tl419957420101%_
                                        (##cdr _%$%hd419952420094%_)))
                                   (if (##eq? _%$%hd419956420099%_
                                              'arithmetic-variant)
                                       (if (pair? _%$%tl419957420101%_)
                                           (let ((_%$%hd419958420104%_
                                                  (##car _%$%tl419957420101%_))
                                                 (_%$%tl419959420106%_
                                                  (##cdr _%$%tl419957420101%_)))
                                             (let ((_%variant420109%_
                                                    _%$%hd419958420104%_))
                                               (if (pair? _%$%tl419959420106%_)
                                                   (let ((_%$%hd419960420111%_
                                                          (##car _%$%tl419959420106%_))
                                                         (_%$%tl419961420113%_
                                                          (##cdr _%$%tl419959420106%_)))
                                                     (let ((_%operator420116%_
                                                            _%$%hd419960420111%_))
                                                       (if (pair? _%$%tl419961420113%_)
                                                           (let ((_%$%hd419962420118%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##car _%$%tl419961420113%_))
                         (_%$%tl419963420120%_ (##cdr _%$%tl419961420113%_)))
                     (let ((_%domain420123%_ _%$%hd419962420118%_))
                       (if (null? _%$%tl419963420120%_)
                           (if (pair? _%$%tl419953420096%_)
                               (let ((_%$%hd419954420125%_
                                      (##car _%$%tl419953420096%_))
                                     (_%$%tl419955420127%_
                                      (##cdr _%$%tl419953420096%_)))
                                 (if (null? _%$%hd419954420125%_)
                                     (if (null? _%$%tl419955420127%_)
                                         (let ()
                                           (declare (not safe))
                                           (_%$%K419949420088%_
                                            _%domain420123%_
                                            _%operator420116%_
                                            _%variant420109%_))
                                         '#!void)
                                     '#!void))
                               '#!void)
                           '#!void)))
                   '#!void)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   '#!void)))
                                           '#!void)
                                       '#!void))
                                 '#!void))
                           '#!void))
                     '#!void)))
             (let* ((_%h420137%_ _%rules419545%_)
                    (_%key420140%_ 'arithmetic-variant)
                    (_%default420143%_ '())
                    (_%key420165%_
                     (let ((_%owner420157%_ _%h420137%_)
                           (_%candidate420159%_ _%key420140%_))
                       _%candidate420159%_)))
               (##fast-call
                __hash-ref__case1
                _%h420137%_
                _%key420165%_
                _%default420143%_)))
            (if (pair? _%domains419564%_)
                (let* ((_%table420196%_
                        (let* ((_%calls420167%_ _%calls419562%_)
                               (_%results420170%_ _%results419563%_)
                               (_%domains420173%_ _%domains419564%_)
                               (_%sums420176%_ _%sums419557%_)
                               (_%equalities420179%_ _%equalities419560%_)
                               (_%calls420183%_ _%calls420167%_)
                               (_%results420192%_ _%results420170%_))
                          (gxc#__make-arithmetic-table
                           _%calls420183%_
                           _%results420192%_
                           _%domains420173%_
                           _%sums420176%_
                           _%equalities420179%_)))
                       (_%rules420199%_ _%rules419545%_)
                       (_%predicates420202%_ _%predicates419535%_)
                       (_%sources420205%_ _%sources419536%_)
                       (_%facts420208%_ '())
                       (_%loops420211%_ '())
                       (_%table420218%_
                        (let ((_%val420215%_ _%table420196%_)) _%val420215%_))
                       (_%rules420228%_ _%rules420199%_)
                       (_%predicates420234%_
                        (let ((_%val420231%_ _%predicates420202%_))
                          (if (procedure? _%val420231%_)
                              _%val420231%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/compiler/optimize-arithmetic
                                   'contract:
                                   '(procedure? val)
                                   'value:
                                   _%val420231%_))
                                '#!void))))
                       (_%sources420245%_
                        (let ((_%val420237%_ _%sources420205%_))
                          (if (or (not _%val420237%_)
                                  (##structure-direct-instance-of?
                                   _%val420237%_
                                   'HashTable::t))
                              _%val420237%_
                              (begin
                                (let ()
                                  (declare (not safe))
                                  (raise-contract-violation-error
                                   '"contract violation"
                                   'context:
                                   'gerbil/compiler/optimize-arithmetic
                                   'contract:
                                   '((lambda (val)
                                       (or (not val) (HashTable? val)))
                                     val)
                                   'value:
                                   _%val420237%_))
                                '#!void)))))
                  (gxc#__make-::arithmetic__%
                   '#f
                   _%table420218%_
                   _%rules420228%_
                   _%predicates420234%_
                   _%sources420245%_
                   _%facts420208%_
                   _%loops420211%_))
                '#f))))))
  (define gxc#__make-arithmetic-context__0
    (lambda (_%rules420357%_ _%predicates420358%_)
      (let ((_%sources420360%_ '#f))
        (gxc#__make-arithmetic-context__%
         _%rules420357%_
         _%predicates420358%_
         _%sources420360%_))))
  (define gxc#__make-arithmetic-context
    (lambda (_g422488_ _g422489_ #!optional (_g422490_ '#!missing-argument))
      (cond ((##eq? _g422490_ '#!missing-argument)
             (gxc#__make-arithmetic-context__0 _g422488_ _g422489_))
            (else
             (gxc#__make-arithmetic-context__%
              _g422488_
              _g422489_
              _g422490_)))))
  (define gxc#make-arithmetic-context__%
    (lambda (_%rules419498%_ _%predicates419499%_ _%sources419500%_)
      (let ((_%rules419509%_
             (let ((_g422410_ _%rules419498%_))
               (if (##structure-direct-instance-of? _g422410_ 'HashTable::t)
                   _g422410_
                   (let ()
                     (##fast-call
                      cast-adapt
                      HashTable::interface
                      _g422410_))))))
        (gxc#__make-arithmetic-context__%
         _%rules419509%_
         _%predicates419499%_
         _%sources419500%_))))
  (define gxc#make-arithmetic-context__0
    (lambda (_%rules419524%_ _%predicates419525%_)
      (let ((_%sources419527%_ '#f))
        (gxc#make-arithmetic-context__%
         _%rules419524%_
         _%predicates419525%_
         _%sources419527%_))))
  (define gxc#make-arithmetic-context
    (lambda (_g422491_ _g422492_ #!optional (_g422493_ '#!missing-argument))
      (cond ((##eq? _g422493_ '#!missing-argument)
             (gxc#make-arithmetic-context__0 _g422491_ _g422492_))
            (else
             (gxc#make-arithmetic-context__% _g422491_ _g422492_ _g422493_)))))
  (define gxc#optimize-arithmetic__%
    (lambda (_%stx419408%_ _%rules419409%_ _%predicates419410%_ _%pass419411%_)
      (if _%pass419411%_
          (let* ((_%stx419413%_ _%stx419408%_)
                 (_%table419416%_
                  (##direct-structure-ref
                   _%pass419411%_
                   '1
                   gxc#::arithmetic::t
                   '#f))
                 (_%rules419419%_ _%rules419409%_)
                 (_%predicates419422%_ _%predicates419410%_)
                 (_%sources419425%_
                  (##direct-structure-ref
                   _%pass419411%_
                   '4
                   gxc#::arithmetic::t
                   '#f))
                 (_%table419432%_
                  (let ((_%val419429%_ _%table419416%_)) _%val419429%_))
                 (_%rules419442%_
                  (let ((_g422411_ _%rules419419%_))
                    (if (##structure-direct-instance-of?
                         _g422411_
                         'HashTable::t)
                        _g422411_
                        (let ()
                          (##fast-call
                           cast-adapt
                           HashTable::interface
                           _g422411_)))))
                 (_%predicates419448%_
                  (let ((_%val419445%_ _%predicates419422%_))
                    (if (procedure? _%val419445%_)
                        _%val419445%_
                        (begin
                          (let ()
                            (declare (not safe))
                            (raise-contract-violation-error
                             '"contract violation"
                             'context:
                             'gerbil/compiler/optimize-arithmetic
                             'contract:
                             '(procedure? val)
                             'value:
                             _%val419445%_))
                          '#!void))))
                 (_%sources419459%_ _%sources419425%_))
            (gxc#__apply-arithmetic__%
             '#f
             _%table419432%_
             _%rules419442%_
             _%predicates419448%_
             _%sources419459%_
             _%stx419413%_))
          _%stx419408%_)))
  (define gxc#optimize-arithmetic__0
    (lambda (_%stx419466%_ _%rules419467%_ _%predicates419468%_)
      (let ((_%pass419490%_
             (let* ((_%rules419470%_ _%rules419467%_)
                    (_%predicates419473%_ _%predicates419468%_)
                    (_%sources419476%_ '#f)
                    (_%rules419480%_
                     (let ((_g422412_ _%rules419470%_))
                       (if (##structure-direct-instance-of?
                            _g422412_
                            'HashTable::t)
                           _g422412_
                           (let ()
                             (##fast-call
                              cast-adapt
                              HashTable::interface
                              _g422412_))))))
               (gxc#__make-arithmetic-context__%
                _%rules419480%_
                _%predicates419473%_
                _%sources419476%_))))
        (gxc#optimize-arithmetic__%
         _%stx419466%_
         _%rules419467%_
         _%predicates419468%_
         _%pass419490%_))))
  (define gxc#optimize-arithmetic
    (lambda (_g422494_
             _g422495_
             _g422496_
             #!optional
             (_g422497_ '#!missing-argument))
      (cond ((##eq? _g422497_ '#!missing-argument)
             (gxc#optimize-arithmetic__0 _g422494_ _g422495_ _g422496_))
            (else
             (gxc#optimize-arithmetic__%
              _g422494_
              _g422495_
              _g422496_
              _g422497_)))))
  (define gxc#arithmetic-class
    (lambda (_%type419405%_)
      (if (##structure-instance-of? _%type419405%_ 'gxc#!class::t)
          (##unchecked-structure-ref _%type419405%_ '1 '#f '#f)
          '#f)))
  (define gxc#__arithmetic-domain
    (lambda (_%self419253%_ _%expr419254%_)
      (let* ((_%self419263%_ _%self419253%_)
             (_%$e419391%_
              (let* ((_%__stx421792421793%_ _%expr419254%_)
                     (_%$%g419276419295%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx421792421793%_)))))
                (let ((_%__kont421794421795%_
                       (lambda (_%$%g419278419339%_)
                         (let* ((_%h419362%_
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self419263%_
                                   '1
                                   '#f
                                   '#f)
                                  '2
                                  '#f
                                  '#f))
                                (_%key419365%_
                                 (let ()
                                   (##fast-call
                                    gxc#identifier-symbol
                                    _%$%g419278419339%_)))
                                (_%key419386%_
                                 (let ((_%owner419378%_ _%h419362%_)
                                       (_%candidate419380%_ _%key419365%_))
                                   _%candidate419380%_)))
                           (##fast-call
                            __hash-get
                            _%h419362%_
                            _%key419386%_))))
                      (_%__kont421796421797%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx421792421793%_))
                      (let ((_%$%e419279419307%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx421792421793%_))))
                        (let ((_%$%tl419281419312%_
                               (##cdr _%$%e419279419307%_))
                              (_%$%hd419280419310%_
                               (##car _%$%e419279419307%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd419280419310%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd419280419310%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl419281419312%_))
                                      (let ((_%$%e419282419315%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl419281419312%_))))
                                        (let ((_%$%tl419284419320%_
                                               (##cdr _%$%e419282419315%_))
                                              (_%$%hd419283419318%_
                                               (##car _%$%e419282419315%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd419283419318%_))
                                              (let ((_%$%e419285419323%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd419283419318%_))))
                                                (let ((_%$%tl419287419328%_
                                                       (##cdr _%$%e419285419323%_))
                                                      (_%$%hd419286419326%_
                                                       (##car _%$%e419285419323%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd419286419326%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd419286419326%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl419287419328%_))
                      (let ((_%$%e419288419331%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl419287419328%_))))
                        (let ((_%$%tl419290419336%_
                               (##cdr _%$%e419288419331%_))
                              (_%$%hd419289419334%_
                               (##car _%$%e419288419331%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl419290419336%_))
                              (_%__kont421794421795%_ _%$%hd419289419334%_)
                              (_%__kont421796421797%_))))
                      (_%__kont421796421797%_))
                  (_%__kont421796421797%_))
              (_%__kont421796421797%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont421796421797%_))))
                                      (_%__kont421796421797%_))
                                  (_%__kont421796421797%_))
                              (_%__kont421796421797%_))))
                      (_%__kont421796421797%_))))))
        (if _%$e419391%_
            _%$e419391%_
            (let ((_%nominal419394%_
                   (gxc#arithmetic-class
                    (let ()
                      (##fast-call
                       gxc#apply-basic-expression-type
                       _%expr419254%_)))))
              (if (memq _%nominal419394%_
                        (##unchecked-structure-ref
                         (##unchecked-structure-ref _%self419263%_ '1 '#f '#f)
                         '3
                         '#f
                         '#f))
                  _%nominal419394%_
                  (let ((_%$%term419395419397%_
                         (let ()
                           (##fast-call gxc#proof-operand _%expr419254%_))))
                    (if _%$%term419395419397%_
                        (let ((_%term419399%_ _%$%term419395419397%_))
                          (let ((__tmp422499
                                 (lambda (_%domain419401%_)
                                   (if (let ((__tmp422501
                                              (lambda (_%p419403%_)
                                                (equal? (##unchecked-structure-ref
                                                         _%p419403%_
                                                         '1
                                                         '#f
                                                         '#f)
                                                        (cons _%domain419401%_
                                                              (cons _%term419399%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                             (__tmp422500
                                              (##unchecked-structure-ref
                                               _%self419263%_
                                               '5
                                               '#f
                                               '#f)))
                                         (##fast-call
                                          find
                                          __tmp422501
                                          __tmp422500))
                                       _%domain419401%_
                                       '#f)))
                                (__tmp422498
                                 (##unchecked-structure-ref
                                  (##unchecked-structure-ref
                                   _%self419263%_
                                   '1
                                   '#f
                                   '#f)
                                  '3
                                  '#f
                                  '#f)))
                            (##fast-call ormap__0 __tmp422499 __tmp422498)))
                        '#f))))))))
  (define gxc#arithmetic-domain
    (lambda (_%self419231%_ _%expr419232%_)
      (let ((_%self419241%_ _%self419231%_))
        (gxc#__arithmetic-domain _%self419241%_ _%expr419232%_))))
  (define gxc#observe-arithmetic-operands
    (lambda (_%terms419221%_ _%domains419222%_ _%test419223%_ _%facts419224%_)
      (let ((__tmp422502
             (lambda (_%term419226%_ _%out419227%_)
               (let ((_%domain419229%_
                      (gxc#arithmetic-class
                       (if (symbol? _%term419226%_)
                           (let ()
                             (##fast-call
                              gxc#optimizer-resolve-type
                              _%term419226%_))
                           (let ((__tmp422503
                                  (cons '%#quote (cons _%term419226%_ '()))))
                             (##fast-call
                              gxc#apply-basic-expression-type
                              __tmp422503))))))
                 (if (memq _%domain419229%_ _%domains419222%_)
                     (let ((__tmp422504
                            (cons _%domain419229%_ (cons _%term419226%_ '()))))
                       (##fast-call
                        gxc#observe
                        __tmp422504
                        _%test419223%_
                        _%out419227%_))
                     _%out419227%_)))))
        (##fast-call foldl__0 __tmp422502 _%facts419224%_ _%terms419221%_))))
  (define gxc#__computed-bound-facts
    (lambda (_%self418806%_ _%test418807%_ _%edge418808%_ _%facts418809%_)
      (let ((_%self418818%_ _%self418806%_))
        (letrec ((_%bound418830%_
                  (lambda (_%op419183%_
                           _%ref419184%_
                           _%expr419185%_
                           _%left?419186%_)
                    (let ((_%$%name419187419189%_
                           (let ()
                             (##fast-call gxc#proof-reference _%ref419184%_))))
                      (if _%$%name419187419189%_
                          (let* ((_%name419191%_ _%$%name419187419189%_)
                                 (_%$%domain419192419211%_
                                  (let* ((_%self419194%_ _%self418818%_)
                                         (_%expr419197%_ _%expr419185%_)
                                         (_%self419201%_ _%self419194%_))
                                    (gxc#__arithmetic-domain
                                     _%self419201%_
                                     _%expr419197%_))))
                            (if _%$%domain419192419211%_
                                (let* ((_%domain419213%_
                                        _%$%domain419192419211%_)
                                       (_%$%value419214419216%_ (##gensym)))
                                  (if _%$%value419214419216%_
                                      (let ((_%value419218%_
                                             _%$%value419214419216%_))
                                        (let ((__tmp422507
                                               (cons _%edge418808%_
                                                     (cons _%op419183%_
                                                           (cons (if _%left?419186%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%name419191%_
                             _%value419218%_)
                         (cons (if _%left?419186%_
                                   _%value419218%_
                                   _%name419191%_)
                               '())))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (__tmp422505
                                               (let ((__tmp422506
                                                      (cons _%domain419213%_
                                                            (cons _%value419218%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                 (##fast-call
                                                  gxc#observe
                                                  __tmp422506
                                                  _%test418807%_
                                                  _%facts418809%_))))
                                          (##fast-call
                                           gxc#observe
                                           __tmp422507
                                           _%test418807%_
                                           __tmp422505)))
                                      '#f))
                                '#f))
                          '#f)))))
          (let* ((_%__stx421928421929%_ _%test418807%_)
                 (_%$%g418833418860%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx421928421929%_)))))
            (let ((_%__kont421930421931%_
                   (lambda (_%$%g418835418920%_
                            _%$%g418836418921%_
                            _%$%g418837418922%_)
                     (let ((_%$%name418945418947%_
                            (let ()
                              (##fast-call
                               gxc#proof-operator
                               _%$%g418837418922%_))))
                       (if _%$%name418945418947%_
                           (let* ((_%name418949%_ _%$%name418945418947%_)
                                  (_%$%_418950418986%_
                                   (let* ((_%h418960%_
                                           (##unchecked-structure-ref
                                            (##unchecked-structure-ref
                                             _%self418818%_
                                             '1
                                             '#f
                                             '#f)
                                            '1
                                            '#f
                                            '#f))
                                          (_%key418963%_ _%name418949%_)
                                          (_%key418984%_
                                           (let ((_%owner418976%_ _%h418960%_)
                                                 (_%candidate418978%_
                                                  _%key418963%_))
                                             _%candidate418978%_)))
                                     (##fast-call
                                      __hash-get
                                      _%h418960%_
                                      _%key418984%_))))
                             (if _%$%_418950418986%_
                                 (let* ((_%_418989%_ _%$%_418950418986%_)
                                        (_%__stx421834421835%_
                                         (cons _%$%g418836418921%_
                                               (cons _%$%g418835418920%_ '())))
                                        (_%$%g418995419036%_
                                         (lambda ()
                                           (let ()
                                             (declare (not safe))
                                             (gx#raise-syntax-error
                                              '#f
                                              '"Bad syntax; invalid match target"
                                              _%__stx421834421835%_)))))
                                   (let ((_%__kont421836421837%_
                                          (lambda (_%$%g418997419158%_
                                                   _%$%g418998419159%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound418830%_
                                               _%name418949%_
                                               _%$%g418998419159%_
                                               _%$%g418835418920%_
                                               '#t))))
                                         (_%__kont421838421839%_
                                          (lambda (_%$%g419014419094%_
                                                   _%$%g419015419095%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%bound418830%_
                                               _%name418949%_
                                               _%$%g419014419094%_
                                               _%$%g418836418921%_
                                               '#f))))
                                         (_%__kont421840421841%_
                                          (lambda (_%$%g419031419041%_) '#f)))
                                     (let ((_%__match421897421898%_
                                            (lambda (_%$%e419016419054%_
                                                     _%$%hd419017419057%_
                                                     _%$%tl419018419059%_
                                                     _%$%e419019419062%_
                                                     _%$%hd419020419065%_
                                                     _%$%tl419021419067%_)
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-eq?
                                                     '%#call
                                                     _%$%hd419020419065%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-pair?
                                                         _%$%tl419018419059%_))
                                                      (let ((_%$%e419022419070%_
                                                             (let ()
                                                               (##fast-call
                                                                gx#stx-e
                                                                _%$%tl419018419059%_))))
                                                        (let ((_%$%tl419024419075%_
                                                               (##cdr _%$%e419022419070%_))
                                                              (_%$%hd419023419073%_
                                                               (##car _%$%e419022419070%_)))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%hd419023419073%_))
                      (let ((_%$%e419025419078%_
                             (let ()
                               (##fast-call gx#stx-e _%$%hd419023419073%_))))
                        (let ((_%$%tl419027419083%_
                               (##cdr _%$%e419025419078%_))
                              (_%$%hd419026419081%_
                               (##car _%$%e419025419078%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd419026419081%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#ref
                                     _%$%hd419026419081%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl419027419083%_))
                                      (let ((_%$%e419028419086%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl419027419083%_))))
                                        (let ((_%$%tl419030419091%_
                                               (##cdr _%$%e419028419086%_))
                                              (_%$%hd419029419089%_
                                               (##car _%$%e419028419086%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl419030419091%_))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl419024419075%_))
                                                  (_%__kont421838421839%_
                                                   _%$%hd419029419089%_
                                                   _%$%tl419021419067%_)
                                                  (_%__kont421840421841%_
                                                   _%__stx421834421835%_))
                                              (_%__kont421840421841%_
                                               _%__stx421834421835%_))))
                                      (_%__kont421840421841%_
                                       _%__stx421834421835%_))
                                  (_%__kont421840421841%_
                                   _%__stx421834421835%_))
                              (_%__kont421840421841%_ _%__stx421834421835%_))))
                      (_%__kont421840421841%_ _%__stx421834421835%_))))
              (_%__kont421840421841%_ _%__stx421834421835%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont421840421841%_
                                                   _%__stx421834421835%_)))))
                                       (if (let ()
                                             (##fast-call
                                              gx#stx-pair?
                                              _%__stx421834421835%_))
                                           (let ((_%$%e418999419118%_
                                                  (let ()
                                                    (##fast-call
                                                     gx#stx-e
                                                     _%__stx421834421835%_))))
                                             (let ((_%$%tl419001419123%_
                                                    (##cdr _%$%e418999419118%_))
                                                   (_%$%hd419000419121%_
                                                    (##car _%$%e418999419118%_)))
                                               (if (let ()
                                                     (##fast-call
                                                      gx#stx-pair?
                                                      _%$%hd419000419121%_))
                                                   (let ((_%$%e419002419126%_
                                                          (let ()
                                                            (##fast-call
                                                             gx#stx-e
                                                             _%$%hd419000419121%_))))
                                                     (let ((_%$%tl419004419131%_
                                                            (##cdr _%$%e419002419126%_))
                                                           (_%$%hd419003419129%_
                                                            (##car _%$%e419002419126%_)))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#identifier?
                                                              _%$%hd419003419129%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-eq? '%#ref _%$%hd419003419129%_))
                       (if (let ()
                             (##fast-call gx#stx-pair? _%$%tl419004419131%_))
                           (let ((_%$%e419005419134%_
                                  (let ()
                                    (##fast-call
                                     gx#stx-e
                                     _%$%tl419004419131%_))))
                             (let ((_%$%tl419007419139%_
                                    (##cdr _%$%e419005419134%_))
                                   (_%$%hd419006419137%_
                                    (##car _%$%e419005419134%_)))
                               (if (let ()
                                     (##fast-call
                                      gx#stx-null?
                                      _%$%tl419007419139%_))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-pair?
                                          _%$%tl419001419123%_))
                                       (let ((_%$%e419008419142%_
                                              (let ()
                                                (##fast-call
                                                 gx#stx-e
                                                 _%$%tl419001419123%_))))
                                         (let ((_%$%tl419010419147%_
                                                (##cdr _%$%e419008419142%_))
                                               (_%$%hd419009419145%_
                                                (##car _%$%e419008419142%_)))
                                           (if (let ()
                                                 (##fast-call
                                                  gx#stx-pair?
                                                  _%$%hd419009419145%_))
                                               (let ((_%$%e419011419150%_
                                                      (let ()
                                                        (##fast-call
                                                         gx#stx-e
                                                         _%$%hd419009419145%_))))
                                                 (let ((_%$%tl419013419155%_
                                                        (##cdr _%$%e419011419150%_))
                                                       (_%$%hd419012419153%_
                                                        (##car _%$%e419011419150%_)))
                                                   (if (let ()
                                                         (##fast-call
                                                          gx#identifier?
                                                          _%$%hd419012419153%_))
                                                       (if (let ()
                                                             (##fast-call
                                                              gx#stx-eq?
                                                              '%#call
                                                              _%$%hd419012419153%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-null? _%$%tl419010419147%_))
                       (_%__kont421836421837%_
                        _%$%tl419013419155%_
                        _%$%hd419006419137%_)
                       (_%__kont421840421841%_ _%__stx421834421835%_))
                   (_%__kont421840421841%_ _%__stx421834421835%_))
               (_%__kont421840421841%_ _%__stx421834421835%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (_%__kont421840421841%_
                                                _%__stx421834421835%_))))
                                       (_%__kont421840421841%_
                                        _%__stx421834421835%_))
                                   (_%__kont421840421841%_
                                    _%__stx421834421835%_))))
                           (_%__kont421840421841%_ _%__stx421834421835%_))
                       (_%__match421897421898%_
                        _%$%e418999419118%_
                        _%$%hd419000419121%_
                        _%$%tl419001419123%_
                        _%$%e419002419126%_
                        _%$%hd419003419129%_
                        _%$%tl419004419131%_))
                   (_%__kont421840421841%_ _%__stx421834421835%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (_%__kont421840421841%_
                                                    _%__stx421834421835%_))))
                                           (_%__kont421840421841%_
                                            _%__stx421834421835%_)))))
                                 '#f))
                           '#f))))
                  (_%__kont421932421933%_ (lambda () '#f)))
              (if (let () (##fast-call gx#stx-pair? _%__stx421928421929%_))
                  (let ((_%$%e418838418872%_
                         (let ()
                           (##fast-call gx#stx-e _%__stx421928421929%_))))
                    (let ((_%$%tl418840418877%_ (##cdr _%$%e418838418872%_))
                          (_%$%hd418839418875%_ (##car _%$%e418838418872%_)))
                      (if (let ()
                            (##fast-call gx#identifier? _%$%hd418839418875%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-eq?
                                 '%#call
                                 _%$%hd418839418875%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-pair?
                                     _%$%tl418840418877%_))
                                  (let ((_%$%e418841418880%_
                                         (let ()
                                           (##fast-call
                                            gx#stx-e
                                            _%$%tl418840418877%_))))
                                    (let ((_%$%tl418843418885%_
                                           (##cdr _%$%e418841418880%_))
                                          (_%$%hd418842418883%_
                                           (##car _%$%e418841418880%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%hd418842418883%_))
                                          (let ((_%$%e418844418888%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%hd418842418883%_))))
                                            (let ((_%$%tl418846418893%_
                                                   (##cdr _%$%e418844418888%_))
                                                  (_%$%hd418845418891%_
                                                   (##car _%$%e418844418888%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#identifier?
                                                     _%$%hd418845418891%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-eq?
                                                         '%#ref
                                                         _%$%hd418845418891%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-pair?
                                                             _%$%tl418846418893%_))
                                                          (let ((_%$%e418847418896%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call gx#stx-e _%$%tl418846418893%_))))
                    (let ((_%$%tl418849418901%_ (##cdr _%$%e418847418896%_))
                          (_%$%hd418848418899%_ (##car _%$%e418847418896%_)))
                      (if (let ()
                            (##fast-call gx#stx-null? _%$%tl418849418901%_))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%tl418843418885%_))
                              (let ((_%$%e418850418904%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%tl418843418885%_))))
                                (let ((_%$%tl418852418909%_
                                       (##cdr _%$%e418850418904%_))
                                      (_%$%hd418851418907%_
                                       (##car _%$%e418850418904%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl418852418909%_))
                                      (let ((_%$%e418853418912%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl418852418909%_))))
                                        (let ((_%$%tl418855418917%_
                                               (##cdr _%$%e418853418912%_))
                                              (_%$%hd418854418915%_
                                               (##car _%$%e418853418912%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-null?
                                                 _%$%tl418855418917%_))
                                              (_%__kont421930421931%_
                                               _%$%hd418854418915%_
                                               _%$%hd418851418907%_
                                               _%$%hd418848418899%_)
                                              (_%__kont421932421933%_))))
                                      (_%__kont421932421933%_))))
                              (_%__kont421932421933%_))
                          (_%__kont421932421933%_))))
                  (_%__kont421932421933%_))
              (_%__kont421932421933%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont421932421933%_))))
                                          (_%__kont421932421933%_))))
                                  (_%__kont421932421933%_))
                              (_%__kont421932421933%_))
                          (_%__kont421932421933%_))))
                  (_%__kont421932421933%_))))))))
  (define gxc#computed-bound-facts
    (lambda (_%self418782%_ _%test418783%_ _%edge418784%_ _%facts418785%_)
      (let ((_%self418794%_ _%self418782%_))
        (gxc#__computed-bound-facts
         _%self418794%_
         _%test418783%_
         _%edge418784%_
         _%facts418785%_))))
  (define gxc#__arithmetic-true-facts
    (lambda (_%self418725%_ _%test418726%_ _%facts418727%_)
      (let ((_%self418736%_ _%self418725%_))
        (let ((_%domains418748%_
               (##unchecked-structure-ref
                (##unchecked-structure-ref _%self418736%_ '1 '#f '#f)
                '3
                '#f
                '#f))
              (_%atoms418751%_
               (let ((__tmp422508
                      (##unchecked-structure-ref _%self418736%_ '3 '#f '#f)))
                 (##fast-call
                  gxc#observed-conjuncts
                  _%test418726%_
                  __tmp422508
                  '#f
                  identity))))
          (for-each
           (lambda (_%atom418753%_)
             (if (let () (##fast-call ormap__0 pair? _%atom418753%_))
                 '#!void
                 (begin
                   (set! _%facts418727%_
                         (gxc#observe-arithmetic-operands
                          (cdr _%atom418753%_)
                          _%domains418748%_
                          _%test418726%_
                          (let ((__tmp422509 (cons 'true _%atom418753%_)))
                            (##fast-call
                             gxc#observe
                             __tmp422509
                             _%test418726%_
                             _%facts418727%_))))
                   (if (##fx= (length _%atom418753%_) '2)
                       (let ((_%domain418755%_
                              (gxc#arithmetic-class
                               (let ((__tmp422510 (car _%atom418753%_)))
                                 (##fast-call
                                  gxc#nominal-predicate-class
                                  __tmp422510)))))
                         (if (memq _%domain418755%_ _%domains418748%_)
                             (set! _%facts418727%_
                                   (let ((__tmp422511
                                          (cons _%domain418755%_
                                                (cons (cadr _%atom418753%_)
                                                      '()))))
                                     (##fast-call
                                      gxc#observe
                                      __tmp422511
                                      _%test418726%_
                                      _%facts418727%_)))
                             '#!void))
                       '#!void))))
           _%atoms418751%_)
          (let ((_%$e418779%_
                 (if (null? _%atoms418751%_)
                     (let* ((_%self418757%_ _%self418736%_)
                            (_%test418760%_ _%test418726%_)
                            (_%edge418763%_ 'true)
                            (_%facts418766%_ _%facts418727%_)
                            (_%self418770%_ _%self418757%_))
                       (gxc#__computed-bound-facts
                        _%self418770%_
                        _%test418760%_
                        _%edge418763%_
                        _%facts418766%_))
                     '#f)))
            (if _%$e418779%_ _%$e418779%_ _%facts418727%_))))))
  (define gxc#arithmetic-true-facts
    (lambda (_%self418702%_ _%test418703%_ _%facts418704%_)
      (let ((_%self418713%_ _%self418702%_))
        (gxc#__arithmetic-true-facts
         _%self418713%_
         _%test418703%_
         _%facts418704%_))))
  (define gxc#__arithmetic-false-facts
    (lambda (_%self418567%_ _%test418568%_ _%facts418569%_)
      (let* ((_%self418578%_ _%self418567%_)
             (_%$e418699%_
              (let* ((_%$%g418589418601%_
                      (let () (##fast-call gxc#proof-call__0 _%test418568%_)))
                     (_%$%else418591418635%_
                      (lambda ()
                        (let* ((_%self418609%_ _%self418578%_)
                               (_%test418612%_ _%test418568%_)
                               (_%edge418615%_ 'false)
                               (_%facts418618%_ _%facts418569%_)
                               (_%self418622%_ _%self418609%_))
                          (gxc#__computed-bound-facts
                           _%self418622%_
                           _%test418612%_
                           _%edge418615%_
                           _%facts418618%_))))
                     (_%$%K418593418675%_
                      (lambda (_%y418638%_ _%x418639%_ _%op418640%_)
                        (if (let* ((_%h418649%_
                                    (##unchecked-structure-ref
                                     (##unchecked-structure-ref
                                      _%self418578%_
                                      '1
                                      '#f
                                      '#f)
                                     '1
                                     '#f
                                     '#f))
                                   (_%key418652%_ _%op418640%_)
                                   (_%key418673%_
                                    (let ((_%owner418665%_ _%h418649%_)
                                          (_%candidate418667%_ _%key418652%_))
                                      _%candidate418667%_)))
                              (##fast-call
                               __hash-get
                               _%h418649%_
                               _%key418673%_))
                            (gxc#observe-arithmetic-operands
                             (cons _%x418639%_ (cons _%y418638%_ '()))
                             (##unchecked-structure-ref
                              (##unchecked-structure-ref
                               _%self418578%_
                               '1
                               '#f
                               '#f)
                              '3
                              '#f
                              '#f)
                             _%test418568%_
                             (let ((__tmp422512
                                    (cons 'false
                                          (cons _%op418640%_
                                                (cons _%x418639%_
                                                      (cons _%y418638%_
                                                            '()))))))
                               (##fast-call
                                gxc#observe
                                __tmp422512
                                _%test418568%_
                                _%facts418569%_)))
                            '#f))))
                (if (pair? _%$%g418589418601%_)
                    (let ((_%$%hd418594418678%_ (##car _%$%g418589418601%_))
                          (_%$%tl418595418680%_ (##cdr _%$%g418589418601%_)))
                      (let ((_%op418683%_ _%$%hd418594418678%_))
                        (if (pair? _%$%tl418595418680%_)
                            (let ((_%$%hd418596418685%_
                                   (##car _%$%tl418595418680%_))
                                  (_%$%tl418597418687%_
                                   (##cdr _%$%tl418595418680%_)))
                              (let ((_%x418690%_ _%$%hd418596418685%_))
                                (if (pair? _%$%tl418597418687%_)
                                    (let ((_%$%hd418598418692%_
                                           (##car _%$%tl418597418687%_))
                                          (_%$%tl418599418694%_
                                           (##cdr _%$%tl418597418687%_)))
                                      (let ((_%y418697%_ _%$%hd418598418692%_))
                                        (if (null? _%$%tl418599418694%_)
                                            (let ()
                                              (declare (not safe))
                                              (_%$%K418593418675%_
                                               _%y418697%_
                                               _%x418690%_
                                               _%op418683%_))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%else418591418635%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else418591418635%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%else418591418635%_)))))
                    (let () (declare (not safe)) (_%$%else418591418635%_))))))
        (if _%$e418699%_ _%$e418699%_ _%facts418569%_))))
  (define gxc#arithmetic-false-facts
    (lambda (_%self418544%_ _%test418545%_ _%facts418546%_)
      (let ((_%self418555%_ _%self418544%_))
        (gxc#__arithmetic-false-facts
         _%self418555%_
         _%test418545%_
         _%facts418546%_))))
  (define gxc#__arithmetic-false-context
    (lambda (_%self418497%_ _%test418498%_)
      (let* ((_%self418507%_ _%self418497%_)
             (_%facts418538%_
              (let* ((_%self418519%_ _%self418507%_)
                     (_%test418522%_ _%test418498%_)
                     (_%facts418525%_
                      (##unchecked-structure-ref _%self418507%_ '5 '#f '#f))
                     (_%self418529%_ _%self418519%_))
                (gxc#__arithmetic-false-facts
                 _%self418529%_
                 _%test418522%_
                 _%facts418525%_))))
        (if (eq? _%facts418538%_
                 (##unchecked-structure-ref _%self418507%_ '5 '#f '#f))
            _%self418507%_
            (let ((_%other418540%_
                   (let () (##fast-call __struct-copy _%self418507%_))))
              (##unchecked-structure-set!
               _%other418540%_
               _%facts418538%_
               '5
               '#f
               '#f)
              _%other418540%_)))))
  (define gxc#arithmetic-false-context
    (lambda (_%self418475%_ _%test418476%_)
      (let ((_%self418485%_ _%self418475%_))
        (gxc#__arithmetic-false-context _%self418485%_ _%test418476%_))))
  (define gxc#__arithmetic-if%
    (lambda (_%self418329%_ _%stx418330%_)
      (let* ((_%self418339%_ _%self418329%_)
             (_%$%g418351418372%_
              (lambda (_%$%g418352418369%_)
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%$%g418352418369%_))))
             (_%$%g418350418472%_
              (lambda (_%$%g418352418375%_)
                (if (let () (##fast-call gx#stx-pair? _%$%g418352418375%_))
                    (let ((_%$%e418356418377%_
                           (let ()
                             (##fast-call gx#stx-e _%$%g418352418375%_))))
                      (let ((_%$%hd418357418380%_ (##car _%$%e418356418377%_))
                            (_%$%tl418358418382%_ (##cdr _%$%e418356418377%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl418358418382%_))
                            (let ((_%$%e418359418385%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl418358418382%_))))
                              (let ((_%$%hd418360418388%_
                                     (##car _%$%e418359418385%_))
                                    (_%$%tl418361418390%_
                                     (##cdr _%$%e418359418385%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl418361418390%_))
                                    (let ((_%$%e418362418393%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl418361418390%_))))
                                      (let ((_%$%hd418363418396%_
                                             (##car _%$%e418362418393%_))
                                            (_%$%tl418364418398%_
                                             (##cdr _%$%e418362418393%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl418364418398%_))
                                            (let ((_%$%e418365418401%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl418364418398%_))))
                                              (let ((_%$%hd418366418404%_
                                                     (##car _%$%e418365418401%_))
                                                    (_%$%tl418367418406%_
                                                     (##cdr _%$%e418365418401%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl418367418406%_))
                                                    (let ((_g422513_
                                                           (let ()
                                                             (##fast-call
                                                              gxc#expression-path-types
                                                              _%$%hd418360418388%_))))
                                                      (begin
                                                        #!void
                                                        (let ((_%yes-path418429%_
                                                               (##values-ref
                                                                _g422513_
                                                                0))
                                                              (_%no-path418430%_
                                                               (##values-ref
                                                                _g422513_
                                                                1)))
                                                          (let ((_%then418432%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let () (##fast-call __struct-copy _%self418339%_))))
                    (##unchecked-structure-set!
                     _%then418432%_
                     (let* ((_%self418437%_ _%self418339%_)
                            (_%test418440%_ _%$%hd418360418388%_)
                            (_%facts418443%_
                             (##unchecked-structure-ref
                              _%self418339%_
                              '5
                              '#f
                              '#f))
                            (_%self418447%_ _%self418437%_))
                       (gxc#__arithmetic-true-facts
                        _%self418447%_
                        _%test418440%_
                        _%facts418443%_))
                     '5
                     '#f
                     '#f)
                    (let ((__tmp422514
                           (cons '%#if
                                 (cons (let ()
                                         (##fast-call
                                          gxc#compile-e__1
                                          _%self418339%_
                                          _%$%hd418360418388%_))
                                       (cons (let ((__tmp422515
                                                    (lambda ()
                                                      (let ()
                                                        (##fast-call
                                                         gxc#compile-e__1
                                                         _%then418432%_
                                                         _%$%hd418363418396%_)))))
                                               (##fast-call
                                                call-with-parameters__1
                                                __tmp422515
                                                gxc#current-compile-path-type
                                                _%yes-path418429%_))
                                             (cons (let ((__tmp422516
                                                          (lambda ()
                                                            (let ((__tmp422517
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let* ((_%self418457%_ _%self418339%_)
                                  (_%test418460%_ _%$%hd418360418388%_)
                                  (_%self418464%_ _%self418457%_))
                             (gxc#__arithmetic-false-context
                              _%self418464%_
                              _%test418460%_))))
                      (##fast-call
                       gxc#compile-e__1
                       __tmp422517
                       _%$%hd418366418404%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     (##fast-call
                                                      call-with-parameters__1
                                                      __tmp422516
                                                      gxc#current-compile-path-type
                                                      _%no-path418430%_))
                                                   '()))))))
                      (##fast-call
                       gxc#xform-wrap-source
                       __tmp422514
                       _%stx418330%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (let ()
                                                      (declare (not safe))
                                                      (_%$%g418351418372%_
                                                       _%$%g418352418375%_)))))
                                            (let ()
                                              (declare (not safe))
                                              (_%$%g418351418372%_
                                               _%$%g418352418375%_)))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%g418351418372%_
                                       _%$%g418352418375%_)))))
                            (let ()
                              (declare (not safe))
                              (_%$%g418351418372%_ _%$%g418352418375%_)))))
                    (let ()
                      (declare (not safe))
                      (_%$%g418351418372%_ _%$%g418352418375%_))))))
        (declare (not safe))
        (_%$%g418350418472%_ _%stx418330%_))))
  (define gxc#arithmetic-if%
    (lambda (_%self418307%_ _%stx418308%_)
      (let ((_%self418317%_ _%self418307%_))
        (gxc#__arithmetic-if% _%self418317%_ _%stx418308%_))))
  (define gxc#__proved-binary-result?
    (lambda (_%self418274%_
             _%entry418275%_
             _%x418276%_
             _%y418277%_
             _%stx418278%_
             _%facts418279%_)
      (let* ((_%self418288%_ _%self418274%_)
             (_%bounds418300%_
              (let ()
                (declare (not safe))
                (gxc#current-compile-fixnum-bounds)))
             (_%facts418302%_
              (let ((__tmp422520
                     (cons 'target-fixnum-range
                           (cons (car _%bounds418300%_)
                                 (cons (cdr _%bounds418300%_) '()))))
                    (__tmp422518
                     (let ((__tmp422519
                            (cons 'binary-operands
                                  (cons _%x418276%_ (cons _%y418277%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp422519
                        _%stx418278%_
                        _%facts418279%_))))
                (##fast-call
                 gxc#observe
                 __tmp422520
                 _%stx418278%_
                 __tmp422518))))
        (for-each
         (lambda (_%term418305%_)
           (set! _%facts418302%_
                 (let ((__tmp422521
                        (cons (##direct-structure-ref
                               _%entry418275%_
                               '4
                               gxc#arithmetic-entry::t
                               '#f)
                              (cons _%term418305%_ '()))))
                   (##fast-call
                    gxc#observe
                    __tmp422521
                    _%stx418278%_
                    _%facts418302%_)))
           (if (exact-integer? _%term418305%_)
               (set! _%facts418302%_
                     (let ((__tmp422522
                            (cons 'at-most
                                  (cons _%term418305%_
                                        (cons _%term418305%_ '())))))
                       (##fast-call
                        gxc#observe
                        __tmp422522
                        _%stx418278%_
                        _%facts418302%_)))
               '#!void))
         (cons _%x418276%_ (cons _%y418277%_ '())))
        (eq? (##direct-structure-ref
              (let ((__tmp422524
                     (##unchecked-structure-ref _%self418288%_ '2 '#f '#f))
                    (__tmp422523
                     (cons (##direct-structure-ref
                            _%entry418275%_
                            '8
                            gxc#arithmetic-entry::t
                            '#f)
                           (cons _%x418276%_ (cons _%y418277%_ '())))))
                (##fast-call
                 gxc#inference-query__0
                 __tmp422524
                 _%facts418302%_
                 __tmp422523))
              '1
              gxc#inference-answer::t
              '#f)
             'proven))))
  (define gxc#proved-binary-result?
    (lambda (_%self418248%_
             _%entry418249%_
             _%x418250%_
             _%y418251%_
             _%stx418252%_
             _%facts418253%_)
      (let ((_%self418262%_ _%self418248%_))
        (gxc#__proved-binary-result?
         _%self418262%_
         _%entry418249%_
         _%x418250%_
         _%y418251%_
         _%stx418252%_
         _%facts418253%_))))
  (define gxc#__arithmetic-accepts?
    (lambda (_%entry418223%_ _%count418224%_)
      (let ((_%entry418233%_ _%entry418223%_))
        (if (fx>= _%count418224%_
                  (##unchecked-structure-ref _%entry418233%_ '2 '#f '#f))
            (let ((_%$e418245%_
                   (not (##unchecked-structure-ref
                         _%entry418233%_
                         '3
                         '#f
                         '#f))))
              (if _%$e418245%_
                  _%$e418245%_
                  (fx<= _%count418224%_
                        (##unchecked-structure-ref
                         _%entry418233%_
                         '3
                         '#f
                         '#f))))
            '#f))))
  (define gxc#arithmetic-accepts?
    (lambda (_%entry418201%_ _%count418202%_)
      (let ((_%entry418211%_ _%entry418201%_))
        (gxc#__arithmetic-accepts? _%entry418211%_ _%count418202%_))))
  (define gxc#arithmetic-proof-lowerer
    (lambda (_%pass417988%_)
      (if _%pass417988%_
          (let ((_%calls417990%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass417988%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes417993%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%name417995%_
                     _%expr417996%_
                     _%args417997%_
                     _%facts417998%_)
              (let ((_%$%entries417999418033%_
                     (let* ((_%h418007%_ _%calls417990%_)
                            (_%key418010%_ _%name417995%_)
                            (_%key418031%_
                             (let ((_%owner418023%_ _%h418007%_)
                                   (_%candidate418025%_ _%key418010%_))
                               _%candidate418025%_)))
                       (##fast-call __hash-get _%h418007%_ _%key418031%_))))
                (if _%$%entries417999418033%_
                    (let* ((_%entries418036%_ _%$%entries417999418033%_)
                           (_%$%_418038418040%_
                            (##fx= (length _%args417997%_) '2)))
                      (if _%$%_418038418040%_
                          (let* ((_%_418042%_ _%$%_418038418040%_)
                                 (_%$%entry418043418083%_
                                  (let ((__tmp422525
                                         (lambda (_%entry418045%_)
                                           (let ((_%entry418056%_
                                                  _%entry418045%_))
                                             (if (##unchecked-structure-ref
                                                  _%entry418056%_
                                                  '8
                                                  '#f
                                                  '#f)
                                                 (if (##unchecked-structure-ref
                                                      _%entry418056%_
                                                      '6
                                                      '#f
                                                      '#f)
                                                     '#f
                                                     (let* ((_%entry418068%_
                                                             _%entry418056%_)
                                                            (_%count418071%_
                                                             '2)
                                                            (_%entry418075%_
                                                             _%entry418068%_))
                                                       (gxc#__arithmetic-accepts?
                                                        _%entry418075%_
                                                        _%count418071%_)))
                                                 '#f)))))
                                    (##fast-call
                                     find
                                     __tmp422525
                                     _%entries418036%_))))
                            (if _%$%entry418043418083%_
                                (let* ((_%entry418085%_
                                        _%$%entry418043418083%_)
                                       (_%$%call418086418088%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-call__%
                                           _%expr417996%_
                                           _%facts417998%_))))
                                  (if _%$%call418086418088%_
                                      (let* ((_%call418090%_
                                              _%$%call418086418088%_)
                                             (_%$%domain418091418093%_
                                              (##direct-structure-ref
                                               _%entry418085%_
                                               '4
                                               gxc#arithmetic-entry::t
                                               '#f)))
                                        (if _%$%domain418091418093%_
                                            (let* ((_%domain418100%_
                                                    _%$%domain418091418093%_)
                                                   (_%$%_418102418121%_
                                                    (let ((__tmp422526
                                                           (lambda (_%arg418104%_)
                                                             (eq? _%domain418100%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (let* ((_%self418106%_ _%pass417988%_)
                                 (_%expr418109%_ _%arg418104%_)
                                 (_%self418113%_ _%self418106%_))
                            (gxc#__arithmetic-domain
                             _%self418113%_
                             _%expr418109%_))))))
              (##fast-call andmap__0 __tmp422526 _%args417997%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (if _%$%_418102418121%_
                                                  (let* ((_%_418123%_
                                                          _%$%_418102418121%_)
                                                         (_%$%_418124418158%_
                                                          (let* ((_%self418126%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          _%pass417988%_)
                         (_%entry418129%_ _%entry418085%_)
                         (_%x418132%_ (cadr _%call418090%_))
                         (_%y418135%_ (caddr _%call418090%_))
                         (_%stx418138%_ _%expr417996%_)
                         (_%facts418141%_ _%facts417998%_)
                         (_%self418145%_ _%self418126%_))
                    (gxc#__proved-binary-result?
                     _%self418145%_
                     _%entry418129%_
                     _%x418132%_
                     _%y418135%_
                     _%stx418138%_
                     _%facts418141%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (if _%$%_418124418158%_
                                                        (let ((_%_418160%_
                                                               _%$%_418124418158%_))
                                                          (let ((_%raw418163%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (let ((__tmp422527
                                (cons '%#call
                                      (cons (cons '%#ref
                                                  (cons (##direct-structure-ref
                                                         _%entry418085%_
                                                         '5
                                                         gxc#arithmetic-entry::t
                                                         '#f)
                                                        '()))
                                            _%args417997%_))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp422527
                            _%expr417996%_)))
                        (_%result418164%_
                         (##direct-structure-ref
                          _%entry418085%_
                          '7
                          gxc#arithmetic-entry::t
                          '#f)))
                    (cons _%raw418163%_
                          (if (eq? _%result418164%_
                                   (gxc#arithmetic-class
                                    (let ()
                                      (##fast-call
                                       gxc#apply-basic-expression-type
                                       _%expr417996%_))))
                              '#f
                              (let* ((_%h418175%_ _%classes417993%_)
                                     (_%key418178%_ _%result418164%_)
                                     (_%key418199%_
                                      (let ((_%owner418191%_ _%h418175%_)
                                            (_%candidate418193%_
                                             _%key418178%_))
                                        _%candidate418193%_)))
                                (##fast-call
                                 __hash-get
                                 _%h418175%_
                                 _%key418199%_))))))
                '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '#f))
                                            '#f))
                                      '#f))
                                '#f))
                          '#f))
                    '#f))))
          '#f)))
  (define gxc#__arithmetic-fold-steps
    (lambda (_%self417892%_
             _%stx417893%_
             _%entry417894%_
             _%operands417895%_
             _%asserted417896%_)
      (let* ((_%self417905%_ _%self417892%_) (_%entry417910%_ _%entry417894%_))
        (let _%loop417920%_ ((_%left417922%_
                              (let ((_%$e417985%_
                                     (let ((__tmp422533
                                            (car _%operands417895%_)))
                                       (##fast-call
                                        gxc#proof-operand
                                        __tmp422533))))
                                (if _%$e417985%_ _%$e417985%_ (##gensym))))
                             (_%rest417923%_ (cdr _%operands417895%_))
                             (_%steps417924%_ '()))
          (let* ((_%right417929%_
                  (let ((_%$e417926%_
                         (let ((__tmp422528 (car _%rest417923%_)))
                           (##fast-call gxc#proof-operand __tmp422528))))
                    (if _%$e417926%_ _%$e417926%_ (##gensym))))
                 (_%last?417931%_ (null? (cdr _%rest417923%_)))
                 (_%direct?417972%_
                  (let ((_%$e417933%_
                         (if _%last?417931%_
                             (if (##unchecked-structure-ref
                                  _%entry417910%_
                                  '6
                                  '#f
                                  '#f)
                                 (eq? _%asserted417896%_
                                      (##unchecked-structure-ref
                                       _%entry417910%_
                                       '7
                                       '#f
                                       '#f))
                                 '#f)
                             '#f)))
                    (if _%$e417933%_
                        _%$e417933%_
                        (let* ((_%self417936%_ _%self417905%_)
                               (_%entry417939%_ _%entry417910%_)
                               (_%x417942%_ _%left417922%_)
                               (_%y417945%_ _%right417929%_)
                               (_%stx417948%_ _%stx417893%_)
                               (_%facts417951%_
                                (##unchecked-structure-ref
                                 _%self417905%_
                                 '5
                                 '#f
                                 '#f))
                               (_%self417955%_ _%self417936%_))
                          (gxc#__proved-binary-result?
                           _%self417955%_
                           _%entry417939%_
                           _%x417942%_
                           _%y417945%_
                           _%stx417948%_
                           _%facts417951%_)))))
                 (_%op417974%_
                  (if _%direct?417972%_
                      (##unchecked-structure-ref _%entry417910%_ '5 '#f '#f)
                      (##unchecked-structure-ref _%entry417910%_ '6 '#f '#f))))
            (if _%op417974%_
                (if _%last?417931%_
                    (reverse (cons _%op417974%_ _%steps417924%_))
                    (let ((_%literal417977%_
                           (let ((__tmp422529
                                  (##unchecked-structure-ref
                                   _%entry417910%_
                                   '1
                                   '#f
                                   '#f)))
                             (##fast-call
                              gxc#inference-integer-result
                              __tmp422529
                              _%left417922%_
                              _%right417929%_))))
                      (if (or (not _%literal417977%_)
                              (let ()
                                (##fast-call
                                 gxc#compile-target-fixnum?
                                 _%literal417977%_)))
                          (let ((__tmp422532
                                 (let ((_%$e417982%_ _%literal417977%_))
                                   (if _%$e417982%_ _%$e417982%_ (##gensym))))
                                (__tmp422531 (cdr _%rest417923%_))
                                (__tmp422530
                                 (cons _%op417974%_ _%steps417924%_)))
                            (declare (not safe))
                            (_%loop417920%_
                             __tmp422532
                             __tmp422531
                             __tmp422530))
                          '#f)))
                '#f))))))
  (define gxc#arithmetic-fold-steps
    (lambda (_%self417864%_
             _%stx417865%_
             _%entry417866%_
             _%operands417867%_
             _%asserted417868%_)
      (let* ((_%self417877%_ _%self417864%_) (_%entry417882%_ _%entry417866%_))
        (gxc#__arithmetic-fold-steps
         _%self417877%_
         _%stx417865%_
         _%entry417882%_
         _%operands417867%_
         _%asserted417868%_))))
  (define gxc#__emit-arithmetic-fold
    (lambda (_%id417805%_ _%operands417806%_ _%steps417807%_ _%entry417808%_)
      (let ((_%entry417817%_ _%entry417808%_))
        (letrec ((_%fold417829%_
                  (lambda (_%left417850%_ _%rest417851%_ _%steps417852%_)
                    (let ((_%call417854%_
                           (cons '%#call
                                 (cons (cons '%#ref
                                             (cons (car _%steps417852%_) '()))
                                       (cons _%left417850%_
                                             (cons (car _%rest417851%_)
                                                   '()))))))
                      (if (null? (cdr _%steps417852%_))
                          _%call417854%_
                          (if (eq? (car _%steps417852%_)
                                   (##unchecked-structure-ref
                                    _%entry417817%_
                                    '5
                                    '#f
                                    '#f))
                              (let ((__tmp422535 (cdr _%rest417851%_))
                                    (__tmp422534 (cdr _%steps417852%_)))
                                (declare (not safe))
                                (_%fold417829%_
                                 _%call417854%_
                                 __tmp422535
                                 __tmp422534))
                              (let* ((_%value417859%_
                                      (let ()
                                        (##fast-call
                                         gxc#generate-runtime-temporary__0)))
                                     (_%ref417861%_
                                      (cons '%#ref
                                            (cons _%value417859%_ '()))))
                                (cons '%#let-values
                                      (cons (cons (cons (cons _%value417859%_
                                                              '())
                                                        (cons _%call417854%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#if
                                                        (cons _%ref417861%_
                                                              (cons (let ((__tmp422537
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                                   (cdr _%rest417851%_))
                                  (__tmp422536 (cdr _%steps417852%_)))
                              (declare (not safe))
                              (_%fold417829%_
                               _%ref417861%_
                               __tmp422537
                               __tmp422536))
                            (cons (cons '%#quote (cons '#f '())) '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  '()))))))))))
          (if (and (null? (cdr _%steps417807%_))
                   (eq? (car _%steps417807%_)
                        (##unchecked-structure-ref
                         _%entry417817%_
                         '5
                         '#f
                         '#f)))
              (cons '%#call
                    (cons (cons '%#ref
                                (cons (##unchecked-structure-ref
                                       _%entry417817%_
                                       '5
                                       '#f
                                       '#f)
                                      '()))
                          _%operands417806%_))
              (let* ((_%ids417833%_
                      (map (lambda (_%_417831%_)
                             (let ()
                               (##fast-call
                                gxc#generate-runtime-temporary__0)))
                           _%operands417806%_))
                     (_%refs417837%_
                      (map (lambda (_%id417835%_)
                             (cons '%#ref (cons _%id417835%_ '())))
                           _%ids417833%_))
                     (_%fast417839%_
                      (let ((__tmp422539 (car _%refs417837%_))
                            (__tmp422538 (cdr _%refs417837%_)))
                        (declare (not safe))
                        (_%fold417829%_
                         __tmp422539
                         __tmp422538
                         _%steps417807%_))))
                (cons '%#let-values
                      (cons (map (lambda (_%id417842%_ _%expr417843%_)
                                   (cons (cons _%id417842%_ '())
                                         (cons _%expr417843%_ '())))
                                 _%ids417833%_
                                 _%operands417806%_)
                            (cons (if (memq (##unchecked-structure-ref
                                             _%entry417817%_
                                             '6
                                             '#f
                                             '#f)
                                            _%steps417807%_)
                                      (let* ((_%value417845%_
                                              (let ()
                                                (##fast-call
                                                 gxc#generate-runtime-temporary__0)))
                                             (_%ref417847%_
                                              (cons '%#ref
                                                    (cons _%value417845%_
                                                          '()))))
                                        (cons '%#let-values
                                              (cons (cons (cons (cons _%value417845%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              '())
                        (cons _%fast417839%_ '()))
                  '())
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (cons (cons '%#if
                                                                (cons _%ref417847%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              (cons _%ref417847%_
                                    (cons (cons '%#call
                                                (cons (cons '%#ref
                                                            (cons _%id417805%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          '()))
              _%refs417837%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                          '()))))
                  '()))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      _%fast417839%_)
                                  '())))))))))
  (define gxc#emit-arithmetic-fold
    (lambda (_%id417781%_ _%operands417782%_ _%steps417783%_ _%entry417784%_)
      (let ((_%entry417793%_ _%entry417784%_))
        (gxc#__emit-arithmetic-fold
         _%id417781%_
         _%operands417782%_
         _%steps417783%_
         _%entry417793%_))))
  (define gxc#select-arithmetic
    (lambda (_%self417659%_
             _%stx417660%_
             _%id417661%_
             _%args417662%_
             _%entries417663%_
             _%asserted417664%_
             _%domain-of417665%_
             _%use417666%_)
      (let ((_%$%count417667417669%_ (length _%args417662%_)))
        (if _%$%count417667417669%_
            (let* ((_%count417671%_ _%$%count417667417669%_)
                   (_%$%_417672417674%_ (pair? _%args417662%_)))
              (if _%$%_417672417674%_
                  (let* ((_%_417676%_ _%$%_417672417674%_)
                         (_%$%domain417677417679%_
                          (_%domain-of417665%_ (car _%args417662%_))))
                    (if _%$%domain417677417679%_
                        (let* ((_%domain417681%_ _%$%domain417677417679%_)
                               (_%$%entry417682417727%_
                                (let ((__tmp422540
                                       (lambda (_%entry417684%_)
                                         (let ((_%entry417700%_
                                                _%entry417684%_))
                                           (if (eq? _%domain417681%_
                                                    (##unchecked-structure-ref
                                                     _%entry417700%_
                                                     '4
                                                     '#f
                                                     '#f))
                                               (let* ((_%entry417712%_
                                                       _%entry417700%_)
                                                      (_%count417715%_
                                                       _%count417671%_)
                                                      (_%entry417719%_
                                                       _%entry417712%_))
                                                 (gxc#__arithmetic-accepts?
                                                  _%entry417719%_
                                                  _%count417715%_))
                                               '#f)))))
                                  (##fast-call
                                   find
                                   __tmp422540
                                   _%entries417663%_))))
                          (if _%$%entry417682417727%_
                              (let* ((_%entry417729%_ _%$%entry417682417727%_)
                                     (_%$%_417730417734%_
                                      (let ((__tmp422542
                                             (lambda (_%arg417732%_)
                                               (eq? _%domain417681%_
                                                    (_%domain-of417665%_
                                                     _%arg417732%_))))
                                            (__tmp422541 (cdr _%args417662%_)))
                                        (##fast-call
                                         andmap__0
                                         __tmp422542
                                         __tmp422541))))
                                (if _%$%_417730417734%_
                                    (let* ((_%_417736%_ _%$%_417730417734%_)
                                           (_%entry417739%_ _%entry417729%_))
                                      (if (##unchecked-structure-ref
                                           _%entry417739%_
                                           '8
                                           '#f
                                           '#f)
                                          (let ((_%$%steps417746417777%_
                                                 (let* ((_%self417748%_
                                                         _%self417659%_)
                                                        (_%stx417751%_
                                                         _%stx417660%_)
                                                        (_%entry417754%_
                                                         _%entry417739%_)
                                                        (_%operands417757%_
                                                         _%args417662%_)
                                                        (_%asserted417760%_
                                                         (if (eq? (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            (##fast-call gxc#proof-operator _%id417661%_))
                          (##unchecked-structure-ref
                           _%entry417739%_
                           '1
                           '#f
                           '#f))
                     _%asserted417664%_
                     '#f))
                (_%self417764%_ _%self417748%_)
                (_%entry417773%_ _%entry417754%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (gxc#__arithmetic-fold-steps
                                                    _%self417764%_
                                                    _%stx417751%_
                                                    _%entry417773%_
                                                    _%operands417757%_
                                                    _%asserted417760%_))))
                                            (if _%$%steps417746417777%_
                                                (let ((_%steps417779%_
                                                       _%$%steps417746417777%_))
                                                  (_%use417666%_
                                                   _%entry417739%_
                                                   _%steps417779%_))
                                                '#f))
                                          (_%use417666%_ _%entry417739%_ '#f)))
                                    '#f))
                              '#f))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#__arithmetic-result-domain
    (lambda (_%entry417637%_ _%steps417638%_)
      (let ((_%entry417647%_ _%entry417637%_))
        (if (and _%steps417638%_
                 (memq (##unchecked-structure-ref _%entry417647%_ '6 '#f '#f)
                       _%steps417638%_))
            'guarded
            (##unchecked-structure-ref _%entry417647%_ '7 '#f '#f)))))
  (define gxc#arithmetic-result-domain
    (lambda (_%entry417615%_ _%steps417616%_)
      (let ((_%entry417625%_ _%entry417615%_))
        (gxc#__arithmetic-result-domain _%entry417625%_ _%steps417616%_))))
  (define gxc#arithmetic-result-refiner
    (lambda (_%pass417484%_)
      (if _%pass417484%_
          (let ((_%calls417486%_
                 (##unchecked-structure-ref
                  (##direct-structure-ref
                   _%pass417484%_
                   '1
                   gxc#::arithmetic::t
                   '#f)
                  '1
                  '#f
                  '#f))
                (_%classes417489%_
                 (##structure-ref
                  (let ()
                    (declare (not safe))
                    (gxc#current-compile-optimizer-info))
                  '5
                  gxc#optimizer-info::t
                  '#f)))
            (lambda (_%stx417491%_
                     _%id417492%_
                     _%args417493%_
                     _%declared417494%_)
              (let ((_%$%entries417495417529%_
                     (let* ((_%h417503%_ _%calls417486%_)
                            (_%key417506%_
                             (let ()
                               (##fast-call
                                gxc#identifier-symbol
                                _%id417492%_)))
                            (_%key417527%_
                             (let ((_%owner417519%_ _%h417503%_)
                                   (_%candidate417521%_ _%key417506%_))
                               _%candidate417521%_)))
                       (##fast-call __hash-get _%h417503%_ _%key417527%_))))
                (if _%$%entries417495417529%_
                    (let* ((_%entries417532%_ _%$%entries417495417529%_)
                           (_%$%domain417534417536%_
                            (gxc#arithmetic-class _%declared417494%_)))
                      (if _%$%domain417534417536%_
                          (let* ((_%domain417538%_ _%$%domain417534417536%_)
                                 (_%$%_417539417541%_
                                  (not (eq? _%domain417538%_
                                            (##direct-structure-ref
                                             (car _%entries417532%_)
                                             '7
                                             gxc#arithmetic-entry::t
                                             '#f)))))
                            (if _%$%_417539417541%_
                                (let* ((_%_417543%_ _%$%_417539417541%_)
                                       (_%$%_417544417546%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%id417492%_))))
                                  (if _%$%_417544417546%_
                                      (let* ((_%_417548%_ _%$%_417544417546%_)
                                             (_%$%result417549417576%_
                                              (gxc#select-arithmetic
                                               _%pass417484%_
                                               _%stx417491%_
                                               _%id417492%_
                                               _%args417493%_
                                               _%entries417532%_
                                               '#f
                                               (lambda (_%$%g417550417552%_)
                                                 (let* ((_%self417555%_
                                                         _%pass417484%_)
                                                        (_%expr417558%_
                                                         _%$%g417550417552%_)
                                                        (_%self417562%_
                                                         _%self417555%_))
                                                   (gxc#__arithmetic-domain
                                                    _%self417562%_
                                                    _%expr417558%_)))
                                               gxc#arithmetic-result-domain)))
                                        (if _%$%result417549417576%_
                                            (let ((_%result417578%_
                                                   _%$%result417549417576%_))
                                              (if (eq? _%result417578%_
                                                       'guarded)
                                                  '#f
                                                  (let* ((_%h417589%_
                                                          _%classes417489%_)
                                                         (_%key417592%_
                                                          _%result417578%_)
                                                         (_%key417613%_
                                                          (let ((_%owner417605%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%h417589%_)
                        (_%candidate417607%_ _%key417592%_))
                    _%candidate417607%_)))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (##fast-call
                                                     __hash-get
                                                     _%h417589%_
                                                     _%key417613%_))))
                                            '#f))
                                      '#f))
                                '#f))
                          '#f))
                    '#f))))
          '#f)))
  (define gxc#lower-arithmetic
    (lambda (_%self417402%_
             _%stx417403%_
             _%id417404%_
             _%args417405%_
             _%entries417406%_
             _%asserted417407%_)
      (let* ((_%args417413%_
              (map (lambda (_%$%g417408417410%_)
                     (let ()
                       (##fast-call
                        gxc#compile-e__1
                        _%self417402%_
                        _%$%g417408417410%_)))
                   _%args417405%_))
             (__tmp422543
              (let ((_%$e417481%_
                     (gxc#select-arithmetic
                      _%self417402%_
                      _%stx417403%_
                      _%id417404%_
                      _%args417413%_
                      _%entries417406%_
                      _%asserted417407%_
                      (lambda (_%$%g417414417416%_)
                        (let* ((_%self417419%_ _%self417402%_)
                               (_%expr417422%_ _%$%g417414417416%_)
                               (_%self417426%_ _%self417419%_))
                          (gxc#__arithmetic-domain
                           _%self417426%_
                           _%expr417422%_)))
                      (lambda (_%entry417436%_ _%steps417437%_)
                        (let ((_%entry417446%_ _%entry417436%_))
                          (if _%steps417437%_
                              (let* ((_%id417458%_ _%id417404%_)
                                     (_%operands417461%_ _%args417413%_)
                                     (_%steps417464%_ _%steps417437%_)
                                     (_%entry417467%_ _%entry417446%_)
                                     (_%entry417471%_ _%entry417467%_))
                                (gxc#__emit-arithmetic-fold
                                 _%id417458%_
                                 _%operands417461%_
                                 _%steps417464%_
                                 _%entry417471%_))
                              (cons '%#call
                                    (cons (cons '%#ref
                                                (cons (##unchecked-structure-ref
                                                       _%entry417446%_
                                                       '5
                                                       '#f
                                                       '#f)
                                                      '()))
                                          _%args417413%_))))))))
                (if _%$e417481%_
                    _%$e417481%_
                    (cons '%#call
                          (cons (cons '%#ref (cons _%id417404%_ '()))
                                _%args417413%_))))))
        (##fast-call gxc#xform-wrap-source __tmp422543 _%stx417403%_))))
  (define gxc#__arithmetic-source-domain
    (lambda (_%self417210%_ _%expr417211%_ _%asserted417212%_)
      (let* ((_%self417221%_ _%self417210%_)
             (_%domain417382%_
              (let* ((_%__stx421984421985%_ _%expr417211%_)
                     (_%$%g417234417254%_
                      (lambda ()
                        (let ()
                          (declare (not safe))
                          (gx#raise-syntax-error
                           '#f
                           '"Bad syntax; invalid match target"
                           _%__stx421984421985%_)))))
                (let ((_%__kont421986421987%_
                       (lambda (_%$%g417236417298%_ _%$%g417237417299%_)
                         (let ((_%$%entries417316417350%_
                                (let* ((_%h417324%_
                                        (##unchecked-structure-ref
                                         (##unchecked-structure-ref
                                          _%self417221%_
                                          '1
                                          '#f
                                          '#f)
                                         '1
                                         '#f
                                         '#f))
                                       (_%key417327%_
                                        (let ()
                                          (##fast-call
                                           gxc#proof-operator
                                           _%$%g417237417299%_)))
                                       (_%key417348%_
                                        (let ((_%owner417340%_ _%h417324%_)
                                              (_%candidate417342%_
                                               _%key417327%_))
                                          _%candidate417342%_)))
                                  (##fast-call
                                   __hash-get
                                   _%h417324%_
                                   _%key417348%_))))
                           (if _%$%entries417316417350%_
                               (let ((_%entries417353%_
                                      _%$%entries417316417350%_))
                                 (gxc#select-arithmetic
                                  _%self417221%_
                                  _%expr417211%_
                                  _%$%g417237417299%_
                                  _%$%g417236417298%_
                                  _%entries417353%_
                                  _%asserted417212%_
                                  (lambda (_%$%g417355417357%_)
                                    (let* ((_%self417360%_ _%self417221%_)
                                           (_%expr417363%_ _%$%g417355417357%_)
                                           (_%asserted417366%_ '#f)
                                           (_%self417370%_ _%self417360%_))
                                      (gxc#__arithmetic-source-domain
                                       _%self417370%_
                                       _%expr417363%_
                                       _%asserted417366%_)))
                                  gxc#arithmetic-result-domain))
                               '#f))))
                      (_%__kont421988421989%_ (lambda () '#f)))
                  (if (let () (##fast-call gx#stx-pair? _%__stx421984421985%_))
                      (let ((_%$%e417238417266%_
                             (let ()
                               (##fast-call gx#stx-e _%__stx421984421985%_))))
                        (let ((_%$%tl417240417271%_
                               (##cdr _%$%e417238417266%_))
                              (_%$%hd417239417269%_
                               (##car _%$%e417238417266%_)))
                          (if (let ()
                                (##fast-call
                                 gx#identifier?
                                 _%$%hd417239417269%_))
                              (if (let ()
                                    (##fast-call
                                     gx#stx-eq?
                                     '%#call
                                     _%$%hd417239417269%_))
                                  (if (let ()
                                        (##fast-call
                                         gx#stx-pair?
                                         _%$%tl417240417271%_))
                                      (let ((_%$%e417241417274%_
                                             (let ()
                                               (##fast-call
                                                gx#stx-e
                                                _%$%tl417240417271%_))))
                                        (let ((_%$%tl417243417279%_
                                               (##cdr _%$%e417241417274%_))
                                              (_%$%hd417242417277%_
                                               (##car _%$%e417241417274%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd417242417277%_))
                                              (let ((_%$%e417244417282%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd417242417277%_))))
                                                (let ((_%$%tl417246417287%_
                                                       (##cdr _%$%e417244417282%_))
                                                      (_%$%hd417245417285%_
                                                       (##car _%$%e417244417282%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#identifier?
                                                         _%$%hd417245417285%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-eq?
                                                             '%#ref
                                                             _%$%hd417245417285%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl417246417287%_))
                      (let ((_%$%e417247417290%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl417246417287%_))))
                        (let ((_%$%tl417249417295%_
                               (##cdr _%$%e417247417290%_))
                              (_%$%hd417248417293%_
                               (##car _%$%e417247417290%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl417249417295%_))
                              (_%__kont421986421987%_
                               _%$%tl417243417279%_
                               _%$%hd417248417293%_)
                              (_%__kont421988421989%_))))
                      (_%__kont421988421989%_))
                  (_%__kont421988421989%_))
              (_%__kont421988421989%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont421988421989%_))))
                                      (_%__kont421988421989%_))
                                  (_%__kont421988421989%_))
                              (_%__kont421988421989%_))))
                      (_%__kont421988421989%_))))))
        (if (or (not _%domain417382%_) (eq? _%domain417382%_ 'guarded))
            (let* ((_%self417387%_ _%self417221%_)
                   (_%expr417390%_ _%expr417211%_)
                   (_%self417394%_ _%self417387%_))
              (gxc#__arithmetic-domain _%self417394%_ _%expr417390%_))
            _%domain417382%_))))
  (define gxc#arithmetic-source-domain
    (lambda (_%self417187%_ _%expr417188%_ _%asserted417189%_)
      (let ((_%self417198%_ _%self417187%_))
        (gxc#__arithmetic-source-domain
         _%self417198%_
         _%expr417188%_
         _%asserted417189%_))))
  (define gxc#__arithmetic-expression
    (lambda (_%self416996%_ _%stx416997%_ _%asserted416998%_)
      (let* ((_%self417007%_ _%self416996%_)
             (_%__stx422026422027%_ _%stx416997%_)
             (_%$%g417020417049%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx422026422027%_)))))
        (let ((_%__kont422028422029%_
               (lambda (_%$%g417022417115%_ _%$%g417023417116%_)
                 (let ((_%$%entries417137417171%_
                        (let* ((_%h417145%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self417007%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key417148%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g417023417116%_)))
                               (_%key417169%_
                                (let ((_%owner417161%_ _%h417145%_)
                                      (_%candidate417163%_ _%key417148%_))
                                  _%candidate417163%_)))
                          (##fast-call __hash-get _%h417145%_ _%key417169%_))))
                   (if _%$%entries417137417171%_
                       (let ((_%entries417174%_ _%$%entries417137417171%_))
                         (gxc#lower-arithmetic
                          _%self417007%_
                          _%stx416997%_
                          _%$%g417023417116%_
                          (let ((__tmp422544
                                 (lambda (_%$%g417176417179%_
                                          _%$%g417177417181%_)
                                   (cons _%$%g417176417179%_
                                         _%$%g417177417181%_))))
                            (##fast-call
                             foldr__0
                             __tmp422544
                             '()
                             _%$%g417022417115%_))
                          _%entries417174%_
                          _%asserted416998%_))
                       '#f))))
              (_%__kont422032422033%_ (lambda () '#f)))
          (let ((_%__match422075422076%_
                 (lambda (_%$%e417024417061%_
                          _%$%hd417025417064%_
                          _%$%tl417026417066%_
                          _%$%e417027417069%_
                          _%$%hd417028417072%_
                          _%$%tl417029417074%_
                          _%$%e417030417077%_
                          _%$%hd417031417080%_
                          _%$%tl417032417082%_
                          _%$%e417033417085%_
                          _%$%hd417034417088%_
                          _%$%tl417035417090%_
                          _%__splice422030422031%_
                          _%$%target417036417093%_
                          _%$%tl417038417095%_)
                   (letrec ((_%$%loop417039417098%_
                             (lambda (_%$%hd417037417101%_
                                      _%$%arg417043417103%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd417037417101%_))
                                   (let ((_%$%e417040417105%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd417037417101%_))))
                                     (let ((_%$%lp-tl417042417110%_
                                            (##cdr _%$%e417040417105%_))
                                           (_%$%lp-hd417041417108%_
                                            (##car _%$%e417040417105%_)))
                                       (let ((__tmp422545
                                              (cons _%$%lp-hd417041417108%_
                                                    _%$%arg417043417103%_)))
                                         (declare (not safe))
                                         (_%$%loop417039417098%_
                                          _%$%lp-tl417042417110%_
                                          __tmp422545))))
                                   (let ((_%$%arg417044417113%_
                                          (reverse _%$%arg417043417103%_)))
                                     (_%__kont422028422029%_
                                      _%$%arg417044417113%_
                                      _%$%hd417034417088%_))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop417039417098%_
                        _%$%target417036417093%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx422026422027%_))
                (let ((_%$%e417024417061%_
                       (let () (##fast-call gx#stx-e _%__stx422026422027%_))))
                  (let ((_%$%tl417026417066%_ (##cdr _%$%e417024417061%_))
                        (_%$%hd417025417064%_ (##car _%$%e417024417061%_)))
                    (if (let ()
                          (##fast-call gx#identifier? _%$%hd417025417064%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#call
                               _%$%hd417025417064%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl417026417066%_))
                                (let ((_%$%e417027417069%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl417026417066%_))))
                                  (let ((_%$%tl417029417074%_
                                         (##cdr _%$%e417027417069%_))
                                        (_%$%hd417028417072%_
                                         (##car _%$%e417027417069%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd417028417072%_))
                                        (let ((_%$%e417030417077%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd417028417072%_))))
                                          (let ((_%$%tl417032417082%_
                                                 (##cdr _%$%e417030417077%_))
                                                (_%$%hd417031417080%_
                                                 (##car _%$%e417030417077%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#identifier?
                                                   _%$%hd417031417080%_))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-eq?
                                                       '%#ref
                                                       _%$%hd417031417080%_))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl417032417082%_))
                                                        (let ((_%$%e417033417085%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl417032417082%_))))
                  (let ((_%$%tl417035417090%_ (##cdr _%$%e417033417085%_))
                        (_%$%hd417034417088%_ (##car _%$%e417033417085%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl417035417090%_))
                        (if (let ()
                              (##fast-call
                               gx#stx-pair/null?
                               _%$%tl417029417074%_))
                            (let ((_%__splice422030422031%_
                                   (let ()
                                     (##fast-call
                                      gx#syntax-split-splice->vector
                                      _%$%tl417029417074%_
                                      '0))))
                              (let ((_%$%tl417038417095%_
                                     (##vector-ref
                                      _%__splice422030422031%_
                                      '1))
                                    (_%$%target417036417093%_
                                     (##vector-ref
                                      _%__splice422030422031%_
                                      '0)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl417038417095%_))
                                    (_%__match422075422076%_
                                     _%$%e417024417061%_
                                     _%$%hd417025417064%_
                                     _%$%tl417026417066%_
                                     _%$%e417027417069%_
                                     _%$%hd417028417072%_
                                     _%$%tl417029417074%_
                                     _%$%e417030417077%_
                                     _%$%hd417031417080%_
                                     _%$%tl417032417082%_
                                     _%$%e417033417085%_
                                     _%$%hd417034417088%_
                                     _%$%tl417035417090%_
                                     _%__splice422030422031%_
                                     _%$%target417036417093%_
                                     _%$%tl417038417095%_)
                                    (_%__kont422032422033%_))))
                            (_%__kont422032422033%_))
                        (_%__kont422032422033%_))))
                (_%__kont422032422033%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont422032422033%_))
                                                (_%__kont422032422033%_))))
                                        (_%__kont422032422033%_))))
                                (_%__kont422032422033%_))
                            (_%__kont422032422033%_))
                        (_%__kont422032422033%_))))
                (_%__kont422032422033%_)))))))
  (define gxc#arithmetic-expression
    (lambda (_%self416973%_ _%stx416974%_ _%asserted416975%_)
      (let ((_%self416984%_ _%self416973%_))
        (gxc#__arithmetic-expression
         _%self416984%_
         _%stx416974%_
         _%asserted416975%_))))
  (define gxc#__arithmetic-annotation%
    (lambda (_%self416714%_ _%stx416715%_)
      (let* ((_%self416724%_ _%self416714%_)
             (_%__stx422078422079%_ _%stx416715%_)
             (_%$%g416737416782%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx422078422079%_)))))
        (let ((_%__kont422080422081%_
               (lambda (_%$%g416739416888%_
                        _%$%g416740416889%_
                        _%$%g416741416890%_)
                 (let ((_%entries416955%_
                        (let* ((_%h416929%_
                                (##unchecked-structure-ref
                                 (##unchecked-structure-ref
                                  _%self416724%_
                                  '1
                                  '#f
                                  '#f)
                                 '1
                                 '#f
                                 '#f))
                               (_%key416932%_
                                (let ()
                                  (##fast-call
                                   gxc#proof-operator
                                   _%$%g416740416889%_)))
                               (_%key416953%_
                                (let ((_%owner416945%_ _%h416929%_)
                                      (_%candidate416947%_ _%key416932%_))
                                  _%candidate416947%_)))
                          (##fast-call __hash-get _%h416929%_ _%key416953%_))))
                   (if _%entries416955%_
                       (let* ((_%asserted416958%_
                               (gxc#arithmetic-class
                                (let ((__tmp422546
                                       (cons (let ()
                                               (##fast-call
                                                gx#datum->syntax__0
                                                '#f
                                                '@type))
                                             (cons _%$%g416741416890%_ '()))))
                                  (##fast-call
                                   gxc#basic-expression-type-annotation-typedecl
                                   _%stx416715%_
                                   __tmp422546))))
                              (_%value416967%_
                               (gxc#lower-arithmetic
                                _%self416724%_
                                (let ()
                                  (##fast-call
                                   gx#stx-list-ref
                                   _%stx416715%_
                                   '2))
                                _%$%g416740416889%_
                                (let ((__tmp422547
                                       (lambda (_%$%g416959416962%_
                                                _%$%g416960416964%_)
                                         (cons _%$%g416959416962%_
                                               _%$%g416960416964%_))))
                                  (##fast-call
                                   foldr__0
                                   __tmp422547
                                   '()
                                   _%$%g416739416888%_))
                                _%entries416955%_
                                _%asserted416958%_))
                              (__tmp422548
                               (cons '%#begin-annotation
                                     (cons (cons (let ()
                                                   (##fast-call
                                                    gx#datum->syntax__0
                                                    '#f
                                                    '@type))
                                                 (cons _%$%g416741416890%_
                                                       '()))
                                           (cons _%value416967%_ '())))))
                         (##fast-call
                          gxc#xform-wrap-source
                          __tmp422548
                          _%stx416715%_))
                       (let ()
                         (##fast-call
                          gxc#xform-begin-annotation%
                          _%self416724%_
                          _%stx416715%_))))))
              (_%__kont422084422085%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-begin-annotation%
                    _%self416724%_
                    _%stx416715%_)))))
          (let ((_%__match422163422164%_
                 (lambda (_%$%e416742416794%_
                          _%$%hd416743416797%_
                          _%$%tl416744416799%_
                          _%$%e416745416802%_
                          _%$%hd416746416805%_
                          _%$%tl416747416807%_
                          _%$%e416748416810%_
                          _%$%hd416749416813%_
                          _%$%tl416750416815%_
                          _%$%e416751416818%_
                          _%$%hd416752416821%_
                          _%$%tl416753416823%_
                          _%$%e416754416826%_
                          _%$%hd416755416829%_
                          _%$%tl416756416831%_
                          _%$%e416757416834%_
                          _%$%hd416758416837%_
                          _%$%tl416759416839%_
                          _%$%e416760416842%_
                          _%$%hd416761416845%_
                          _%$%tl416762416847%_
                          _%$%e416763416850%_
                          _%$%hd416764416853%_
                          _%$%tl416765416855%_
                          _%$%e416766416858%_
                          _%$%hd416767416861%_
                          _%$%tl416768416863%_
                          _%__splice422082422083%_
                          _%$%target416769416866%_
                          _%$%tl416771416868%_)
                   (letrec ((_%$%loop416772416871%_
                             (lambda (_%$%hd416770416874%_
                                      _%$%arg416776416876%_)
                               (if (let ()
                                     (##fast-call
                                      gx#stx-pair?
                                      _%$%hd416770416874%_))
                                   (let ((_%$%e416773416878%_
                                          (let ()
                                            (##fast-call
                                             gx#stx-e
                                             _%$%hd416770416874%_))))
                                     (let ((_%$%lp-tl416775416883%_
                                            (##cdr _%$%e416773416878%_))
                                           (_%$%lp-hd416774416881%_
                                            (##car _%$%e416773416878%_)))
                                       (let ((__tmp422549
                                              (cons _%$%lp-hd416774416881%_
                                                    _%$%arg416776416876%_)))
                                         (declare (not safe))
                                         (_%$%loop416772416871%_
                                          _%$%lp-tl416775416883%_
                                          __tmp422549))))
                                   (let ((_%$%arg416777416886%_
                                          (reverse _%$%arg416776416876%_)))
                                     (if (let ()
                                           (##fast-call
                                            gx#stx-null?
                                            _%$%tl416756416831%_))
                                         (_%__kont422080422081%_
                                          _%$%arg416777416886%_
                                          _%$%hd416767416861%_
                                          _%$%hd416752416821%_)
                                         (_%__kont422084422085%_)))))))
                     (let ()
                       (declare (not safe))
                       (_%$%loop416772416871%_
                        _%$%target416769416866%_
                        '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx422078422079%_))
                (let ((_%$%e416742416794%_
                       (let () (##fast-call gx#stx-e _%__stx422078422079%_))))
                  (let ((_%$%tl416744416799%_ (##cdr _%$%e416742416794%_))
                        (_%$%hd416743416797%_ (##car _%$%e416742416794%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl416744416799%_))
                        (let ((_%$%e416745416802%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl416744416799%_))))
                          (let ((_%$%tl416747416807%_
                                 (##cdr _%$%e416745416802%_))
                                (_%$%hd416746416805%_
                                 (##car _%$%e416745416802%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd416746416805%_))
                                (let ((_%$%e416748416810%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd416746416805%_))))
                                  (let ((_%$%tl416750416815%_
                                         (##cdr _%$%e416748416810%_))
                                        (_%$%hd416749416813%_
                                         (##car _%$%e416748416810%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd416749416813%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '@type
                                               _%$%hd416749416813%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl416750416815%_))
                                                (let ((_%$%e416751416818%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl416750416815%_))))
                                                  (let ((_%$%tl416753416823%_
                                                         (##cdr _%$%e416751416818%_))
                                                        (_%$%hd416752416821%_
                                                         (##car _%$%e416751416818%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-null?
                                                           _%$%tl416753416823%_))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#stx-pair?
                                                               _%$%tl416747416807%_))
                                                            (let ((_%$%e416754416826%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (let ()
                             (##fast-call gx#stx-e _%$%tl416747416807%_))))
                      (let ((_%$%tl416756416831%_ (##cdr _%$%e416754416826%_))
                            (_%$%hd416755416829%_ (##car _%$%e416754416826%_)))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%hd416755416829%_))
                            (let ((_%$%e416757416834%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%hd416755416829%_))))
                              (let ((_%$%tl416759416839%_
                                     (##cdr _%$%e416757416834%_))
                                    (_%$%hd416758416837%_
                                     (##car _%$%e416757416834%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#identifier?
                                       _%$%hd416758416837%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-eq?
                                           '%#call
                                           _%$%hd416758416837%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416759416839%_))
                                            (let ((_%$%e416760416842%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416759416839%_))))
                                              (let ((_%$%tl416762416847%_
                                                     (##cdr _%$%e416760416842%_))
                                                    (_%$%hd416761416845%_
                                                     (##car _%$%e416760416842%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd416761416845%_))
                                                    (let ((_%$%e416763416850%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd416761416845%_))))
                                                      (let ((_%$%tl416765416855%_
                                                             (##cdr _%$%e416763416850%_))
                                                            (_%$%hd416764416853%_
                                                             (##car _%$%e416763416850%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd416764416853%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call gx#stx-eq? '%#ref _%$%hd416764416853%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl416765416855%_))
                            (let ((_%$%e416766416858%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl416765416855%_))))
                              (let ((_%$%tl416768416863%_
                                     (##cdr _%$%e416766416858%_))
                                    (_%$%hd416767416861%_
                                     (##car _%$%e416766416858%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl416768416863%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl416762416847%_))
                                        (let ((_%__splice422082422083%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl416762416847%_
                                                  '0))))
                                          (let ((_%$%tl416771416868%_
                                                 (##vector-ref
                                                  _%__splice422082422083%_
                                                  '1))
                                                (_%$%target416769416866%_
                                                 (##vector-ref
                                                  _%__splice422082422083%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl416771416868%_))
                                                (_%__match422163422164%_
                                                 _%$%e416742416794%_
                                                 _%$%hd416743416797%_
                                                 _%$%tl416744416799%_
                                                 _%$%e416745416802%_
                                                 _%$%hd416746416805%_
                                                 _%$%tl416747416807%_
                                                 _%$%e416748416810%_
                                                 _%$%hd416749416813%_
                                                 _%$%tl416750416815%_
                                                 _%$%e416751416818%_
                                                 _%$%hd416752416821%_
                                                 _%$%tl416753416823%_
                                                 _%$%e416754416826%_
                                                 _%$%hd416755416829%_
                                                 _%$%tl416756416831%_
                                                 _%$%e416757416834%_
                                                 _%$%hd416758416837%_
                                                 _%$%tl416759416839%_
                                                 _%$%e416760416842%_
                                                 _%$%hd416761416845%_
                                                 _%$%tl416762416847%_
                                                 _%$%e416763416850%_
                                                 _%$%hd416764416853%_
                                                 _%$%tl416765416855%_
                                                 _%$%e416766416858%_
                                                 _%$%hd416767416861%_
                                                 _%$%tl416768416863%_
                                                 _%__splice422082422083%_
                                                 _%$%target416769416866%_
                                                 _%$%tl416771416868%_)
                                                (_%__kont422084422085%_))))
                                        (_%__kont422084422085%_))
                                    (_%__kont422084422085%_))))
                            (_%__kont422084422085%_))
                        (_%__kont422084422085%_))
                    (_%__kont422084422085%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont422084422085%_))))
                                            (_%__kont422084422085%_))
                                        (_%__kont422084422085%_))
                                    (_%__kont422084422085%_))))
                            (_%__kont422084422085%_))))
                    (_%__kont422084422085%_))
                (_%__kont422084422085%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont422084422085%_))
                                            (_%__kont422084422085%_))
                                        (_%__kont422084422085%_))))
                                (_%__kont422084422085%_))))
                        (_%__kont422084422085%_))))
                (_%__kont422084422085%_)))))))
  (define gxc#arithmetic-annotation%
    (lambda (_%self416692%_ _%stx416693%_)
      (let ((_%self416702%_ _%self416692%_))
        (gxc#__arithmetic-annotation% _%self416702%_ _%stx416693%_))))
  (define gxc#__loop-for
    (lambda (_%self416668%_ _%id416669%_)
      (let ((_%self416678%_ _%self416668%_))
        (if (pair? (##unchecked-structure-ref _%self416678%_ '6 '#f '#f))
            (let ((__tmp422551
                   (lambda (_%loop416690%_)
                     (let ((__tmp422552
                            (##unchecked-structure-ref
                             _%loop416690%_
                             '1
                             '#f
                             '#f)))
                       (##fast-call
                        gxc#compile-free-identifier=?
                        __tmp422552
                        _%id416669%_))))
                  (__tmp422550
                   (##unchecked-structure-ref _%self416678%_ '6 '#f '#f)))
              (##fast-call find __tmp422551 __tmp422550))
            '#f))))
  (define gxc#loop-for
    (lambda (_%self416646%_ _%id416647%_)
      (let ((_%self416656%_ _%self416646%_))
        (gxc#__loop-for _%self416656%_ _%id416647%_))))
  (define gxc#arithmetic-loop-args
    (lambda (_%self416616%_ _%args416617%_ _%assertions416618%_)
      (map (lambda (_%arg416620%_ _%asserted416621%_)
             (let ((_%$e416643%_
                    (if _%asserted416621%_
                        (let* ((_%self416623%_ _%self416616%_)
                               (_%stx416626%_ _%arg416620%_)
                               (_%asserted416629%_ _%asserted416621%_)
                               (_%self416633%_ _%self416623%_))
                          (gxc#__arithmetic-expression
                           _%self416633%_
                           _%stx416626%_
                           _%asserted416629%_))
                        '#f)))
               (if _%$e416643%_
                   _%$e416643%_
                   (let ()
                     (##fast-call
                      gxc#compile-e__1
                      _%self416616%_
                      _%arg416620%_)))))
           _%args416617%_
           _%assertions416618%_)))
  (define gxc#asserted-formal-domain
    (lambda (_%id416595%_)
      (let ((_%$%binding416596416598%_
             (let ()
               (##fast-call gxc#compile-resolve-identifier _%id416595%_))))
        (if _%$%binding416596416598%_
            (let* ((_%binding416602%_ _%$%binding416596416598%_)
                   (_%$%_416604416606%_
                    (let ((__tmp422553
                           (##unchecked-structure-ref
                            _%binding416602%_
                            '4
                            '#f
                            '#f)))
                      (##fast-call pgetq__0 'asserted-input: __tmp422553))))
              (if _%$%_416604416606%_
                  (let* ((_%_416608%_ _%$%_416604416606%_)
                         (_%$%type416609416611%_
                          (##structure-ref
                           _%binding416602%_
                           '5
                           gx#runtime-binding::t
                           '#f)))
                    (if _%$%type416609416611%_
                        (let ((_%type416613%_ _%$%type416609416611%_))
                          (gxc#arithmetic-class
                           (let ()
                             (##fast-call
                              gxc#optimizer-admit-type
                              _%id416595%_
                              _%type416613%_))))
                        '#f))
                  '#f))
            '#f))))
  (define gxc#arithmetic-loop-facts
    (lambda (_%stx416586%_
             _%formals416587%_
             _%candidates416588%_
             _%facts416589%_)
      (let ((__tmp422554
             (lambda (_%id416591%_ _%type416592%_ _%facts416593%_)
               (if _%type416592%_
                   (let ((__tmp422555
                          (cons _%type416592%_
                                (cons (let ()
                                        (##fast-call
                                         gxc#identifier-symbol
                                         _%id416591%_))
                                      '()))))
                     (##fast-call
                      gxc#observe
                      __tmp422555
                      _%stx416586%_
                      _%facts416593%_))
                   _%facts416593%_))))
        (##fast-call
         foldl__1
         __tmp422554
         _%facts416589%_
         _%formals416587%_
         _%candidates416588%_))))
  (define gxc#__arithmetic-constant
    (lambda (_%self416464%_ _%term416465%_)
      (let ((_%self416474%_ _%self416464%_))
        (if (exact-integer? _%term416465%_)
            _%term416465%_
            (if (and (symbol? _%term416465%_)
                     (##unchecked-structure-ref _%self416474%_ '4 '#f '#f))
                (let ((_%$%rhs416487416522%_
                       (let* ((_%h416496%_
                               (##unchecked-structure-ref
                                _%self416474%_
                                '4
                                '#f
                                '#f))
                              (_%key416499%_ _%term416465%_))
                         (if (##structure-instance-of?
                              _%h416496%_
                              'Table::template::t)
                             (let ((_%key416520%_
                                    (let ((_%owner416512%_ _%h416496%_)
                                          (_%candidate416514%_ _%key416499%_))
                                      ((let* ((_%obj416517%_ _%owner416512%_)
                                              (__method422413
                                               (let ()
                                                 (##fast-call
                                                  method-ref
                                                  _%obj416517%_
                                                  '|[:0:]#Table::check-argument-0|))))
                                         (if __method422413
                                             (let ()
                                               (declare (not safe))
                                               (__method422413 _%obj416517%_))
                                             (begin
                                               (let ()
                                                 (declare (not safe))
                                                 (error '"Missing method"
                                                        _%obj416517%_
                                                        '|[:0:]#Table::check-argument-0|))
                                               '#!void)))
                                       _%candidate416514%_))))
                               (##fast-call
                                __hash-get
                                _%h416496%_
                                _%key416520%_))
                             (begin
                               (let ()
                                 (declare (not safe))
                                 (raise-contract-violation-error
                                  '"contract violation"
                                  'context:
                                  'gerbil/compiler/optimize-arithmetic
                                  'contract:
                                  '(Table::template? h)
                                  'value:
                                  _%h416496%_))
                               '#!void)))))
                  (if _%$%rhs416487416522%_
                      (let* ((_%rhs416524%_ _%$%rhs416487416522%_)
                             (_%__stx422166422167%_ _%rhs416524%_)
                             (_%$%g416527416540%_
                              (lambda ()
                                (let ()
                                  (declare (not safe))
                                  (gx#raise-syntax-error
                                   '#f
                                   '"Bad syntax; invalid match target"
                                   _%__stx422166422167%_)))))
                        (let ((_%__kont422168422169%_
                               (lambda (_%$%g416529416568%_)
                                 (if (exact-integer?
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%$%g416529416568%_)))
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%g416529416568%_))
                                     '#f)))
                              (_%__kont422170422171%_ (lambda () '#f)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%__stx422166422167%_))
                              (let ((_%$%e416530416552%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%__stx422166422167%_))))
                                (let ((_%$%tl416532416557%_
                                       (##cdr _%$%e416530416552%_))
                                      (_%$%hd416531416555%_
                                       (##car _%$%e416530416552%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd416531416555%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#quote
                                             _%$%hd416531416555%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl416532416557%_))
                                              (let ((_%$%e416533416560%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl416532416557%_))))
                                                (let ((_%$%tl416535416565%_
                                                       (##cdr _%$%e416533416560%_))
                                                      (_%$%hd416534416563%_
                                                       (##car _%$%e416533416560%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl416535416565%_))
                                                      (_%__kont422168422169%_
                                                       _%$%hd416534416563%_)
                                                      (_%__kont422170422171%_))))
                                              (_%__kont422170422171%_))
                                          (_%__kont422170422171%_))
                                      (_%__kont422170422171%_))))
                              (_%__kont422170422171%_))))
                      '#f))
                '#f)))))
  (define gxc#arithmetic-constant
    (lambda (_%self416442%_ _%term416443%_)
      (let ((_%self416452%_ _%self416442%_))
        (gxc#__arithmetic-constant _%self416452%_ _%term416443%_))))
  (define gxc#loop-counter-aliases
    (lambda (_%formals416035%_ _%body416036%_)
      (letrec* ((_%aliases416038%_
                 (let () (declare (not safe)) (make-hash-table-eq))))
        (for-each
         (lambda (_%id416042%_)
           (let* ((_%h416050%_ _%aliases416038%_)
                  (_%key416053%_
                   (let () (##fast-call gxc#identifier-symbol _%id416042%_)))
                  (_%value416056%_
                   (let () (##fast-call gxc#identifier-symbol _%id416042%_)))
                  (_%key416078%_
                   (let ((_%owner416070%_ _%h416050%_)
                         (_%candidate416072%_ _%key416053%_))
                     _%candidate416072%_))
                  (_%value416088%_
                   (let ((_%owner416080%_ _%h416050%_)
                         (_%candidate416082%_ _%value416056%_))
                     _%candidate416082%_)))
             (##fast-call
              __hash-put!
              _%h416050%_
              _%key416078%_
              _%value416088%_)))
         _%formals416035%_)
        (let _%walk416090%_ ((_%expr416092%_ _%body416036%_))
          (let* ((_%__stx422208422209%_ _%expr416092%_)
                 (_%$%g416096416141%_
                  (lambda ()
                    (let ()
                      (declare (not safe))
                      (gx#raise-syntax-error
                       '#f
                       '"Bad syntax; invalid match target"
                       _%__stx422208422209%_)))))
            (let ((_%__kont422210422211%_
                   (lambda (_%$%g416098416426%_)
                     (let ()
                       (declare (not safe))
                       (_%walk416090%_ _%$%g416098416426%_))))
                  (_%__kont422212422213%_
                   (lambda (_%$%g416108416217%_
                            _%$%g416109416218%_
                            _%$%g416110416219%_)
                     (let ()
                       (declare (not safe))
                       (_%walk416090%_ _%$%g416108416217%_))))
                  (_%__kont422216422217%_ (lambda () '#!void)))
              (let* ((_%__match422265422266%_
                      (lambda (_%$%e416111416153%_
                               _%$%hd416112416156%_
                               _%$%tl416113416158%_
                               _%$%e416114416161%_
                               _%$%hd416115416164%_
                               _%$%tl416116416166%_
                               _%__splice422214422215%_
                               _%$%target416117416169%_
                               _%$%tl416119416171%_)
                        (letrec ((_%$%loop416120416174%_
                                  (lambda (_%$%hd416118416177%_
                                           _%$%rhs416124416179%_
                                           _%$%hd416125416180%_)
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair?
                                           _%$%hd416118416177%_))
                                        (let ((_%$%e416121416182%_
                                               (let ()
                                                 (##fast-call
                                                  gx#stx-e
                                                  _%$%hd416118416177%_))))
                                          (let ((_%$%lp-tl416123416187%_
                                                 (##cdr _%$%e416121416182%_))
                                                (_%$%lp-hd416122416185%_
                                                 (##car _%$%e416121416182%_)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%lp-hd416122416185%_))
                                                (let ((_%$%e416128416190%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%lp-hd416122416185%_))))
                                                  (let ((_%$%tl416130416195%_
                                                         (##cdr _%$%e416128416190%_))
                                                        (_%$%hd416129416193%_
                                                         (##car _%$%e416128416190%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%tl416130416195%_))
                                                        (let ((_%$%e416131416198%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%tl416130416195%_))))
                  (let ((_%$%tl416133416203%_ (##cdr _%$%e416131416198%_))
                        (_%$%hd416132416201%_ (##car _%$%e416131416198%_)))
                    (if (let ()
                          (##fast-call gx#stx-null? _%$%tl416133416203%_))
                        (let ((__tmp422557
                               (cons _%$%hd416132416201%_
                                     _%$%rhs416124416179%_))
                              (__tmp422556
                               (cons _%$%hd416129416193%_
                                     _%$%hd416125416180%_)))
                          (declare (not safe))
                          (_%$%loop416120416174%_
                           _%$%lp-tl416123416187%_
                           __tmp422557
                           __tmp422556))
                        (_%__kont422216422217%_))))
                (_%__kont422216422217%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont422216422217%_))))
                                        (let ((_%$%hd416127416207%_
                                               (reverse _%$%hd416125416180%_))
                                              (_%$%rhs416126416206%_
                                               (reverse _%$%rhs416124416179%_)))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl416116416166%_))
                                              (let ((_%$%e416134416209%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl416116416166%_))))
                                                (let ((_%$%tl416136416214%_
                                                       (##cdr _%$%e416134416209%_))
                                                      (_%$%hd416135416212%_
                                                       (##car _%$%e416134416209%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl416136416214%_))
                                                      (let ((_%$%g416108416217%_
                                                             _%$%hd416135416212%_)
                                                            (_%$%g416109416218%_
                                                             _%$%rhs416126416206%_)
                                                            (_%$%g416110416219%_
                                                             _%$%hd416127416207%_))
                                                        (if (for-each
                                                             (lambda (_%hd416241%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                              _%rhs416242%_)
                       (let* ((_%__stx422192422193%_ _%hd416241%_)
                              (_%$%g416245416255%_
                               (lambda ()
                                 (let ()
                                   (declare (not safe))
                                   (gx#raise-syntax-error
                                    '#f
                                    '"Bad syntax; invalid match target"
                                    _%__stx422192422193%_)))))
                         (let ((_%__kont422194422195%_
                                (lambda (_%$%g416247416275%_)
                                  (if (and (let ()
                                             (##fast-call
                                              gx#identifier?
                                              _%$%g416247416275%_))
                                           (not (let ()
                                                  (##fast-call
                                                   gxc#mutable-binding?
                                                   _%$%g416247416275%_))))
                                      (let ((_%$%src416286416288%_
                                             (let ()
                                               (##fast-call
                                                gxc#proof-result-reference
                                                _%rhs416242%_))))
                                        (and _%$%src416286416288%_
                                             (let* ((_%src416290%_
                                                     _%$%src416286416288%_)
                                                    (_%$%orig416291416327%_
                                                     (let* ((_%h416301%_
                                                             _%aliases416038%_)
                                                            (_%key416304%_
                                                             _%src416290%_)
                                                            (_%key416325%_
                                                             (let ((_%owner416317%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                            _%h416301%_)
                           (_%candidate416319%_ _%key416304%_))
                       _%candidate416319%_)))
               (##fast-call __hash-get _%h416301%_ _%key416325%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                               (and _%$%orig416291416327%_
                                                    (let* ((_%orig416329%_
                                                            _%$%orig416291416327%_)
                                                           (_%h416340%_
                                                            _%aliases416038%_)
                                                           (_%key416343%_
                                                            (let ()
                                                              (##fast-call
                                                               gxc#identifier-symbol
                                                               _%$%g416247416275%_)))
                                                           (_%value416346%_
                                                            _%orig416329%_)
                                                           (_%key416368%_
                                                            (let ((_%owner416360%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           _%h416340%_)
                          (_%candidate416362%_ _%key416343%_))
                      _%candidate416362%_))
                   (_%value416378%_
                    (let ((_%owner416370%_ _%h416340%_)
                          (_%candidate416372%_ _%value416346%_))
                      _%candidate416372%_)))
              (##fast-call
               __hash-put!
               _%h416340%_
               _%key416368%_
               _%value416378%_))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                      '#!void)))
                               (_%__kont422196422197%_ (lambda () '#!void)))
                           (if (let ()
                                 (##fast-call
                                  gx#stx-pair?
                                  _%__stx422192422193%_))
                               (let ((_%$%e416248416267%_
                                      (let ()
                                        (##fast-call
                                         gx#stx-e
                                         _%__stx422192422193%_))))
                                 (let ((_%$%tl416250416272%_
                                        (##cdr _%$%e416248416267%_))
                                       (_%$%hd416249416270%_
                                        (##car _%$%e416248416267%_)))
                                   (if (let ()
                                         (##fast-call
                                          gx#stx-null?
                                          _%$%tl416250416272%_))
                                       (_%__kont422194422195%_
                                        _%$%hd416249416270%_)
                                       (_%__kont422196422197%_))))
                               (_%__kont422196422197%_)))))
                     (let ((__tmp422558
                            (lambda (_%$%g416382416385%_ _%$%g416383416387%_)
                              (cons _%$%g416382416385%_ _%$%g416383416387%_))))
                       (##fast-call
                        foldr__0
                        __tmp422558
                        '()
                        _%$%g416110416219%_))
                     (let ((__tmp422559
                            (lambda (_%$%g416389416392%_ _%$%g416390416394%_)
                              (cons _%$%g416389416392%_ _%$%g416390416394%_))))
                       (##fast-call
                        foldr__0
                        __tmp422559
                        '()
                        _%$%g416109416218%_)))
                    (_%__kont422212422213%_
                     _%$%g416108416217%_
                     _%$%g416109416218%_
                     _%$%g416110416219%_)
                    (_%__kont422216422217%_)))
              (_%__kont422216422217%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont422216422217%_)))))))
                          (let ()
                            (declare (not safe))
                            (_%$%loop416120416174%_
                             _%$%target416117416169%_
                             '()
                             '())))))
                     (_%__match422249422250%_
                      (lambda (_%$%e416111416153%_
                               _%$%hd416112416156%_
                               _%$%tl416113416158%_)
                        (if (let ()
                              (##fast-call
                               gx#stx-eq?
                               '%#let-values
                               _%$%hd416112416156%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%tl416113416158%_))
                                (let ((_%$%e416114416161%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%tl416113416158%_))))
                                  (let ((_%$%tl416116416166%_
                                         (##cdr _%$%e416114416161%_))
                                        (_%$%hd416115416164%_
                                         (##car _%$%e416114416161%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%hd416115416164%_))
                                        (let ((_%__splice422214422215%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%hd416115416164%_
                                                  '0))))
                                          (let ((_%$%tl416119416171%_
                                                 (##vector-ref
                                                  _%__splice422214422215%_
                                                  '1))
                                                (_%$%target416117416169%_
                                                 (##vector-ref
                                                  _%__splice422214422215%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl416119416171%_))
                                                (_%__match422265422266%_
                                                 _%$%e416111416153%_
                                                 _%$%hd416112416156%_
                                                 _%$%tl416113416158%_
                                                 _%$%e416114416161%_
                                                 _%$%hd416115416164%_
                                                 _%$%tl416116416166%_
                                                 _%__splice422214422215%_
                                                 _%$%target416117416169%_
                                                 _%$%tl416119416171%_)
                                                (_%__kont422216422217%_))))
                                        (_%__kont422216422217%_))))
                                (_%__kont422216422217%_))
                            (_%__kont422216422217%_)))))
                (if (let () (##fast-call gx#stx-pair? _%__stx422208422209%_))
                    (let ((_%$%e416099416402%_
                           (let ()
                             (##fast-call gx#stx-e _%__stx422208422209%_))))
                      (let ((_%$%tl416101416407%_ (##cdr _%$%e416099416402%_))
                            (_%$%hd416100416405%_ (##car _%$%e416099416402%_)))
                        (if (let ()
                              (##fast-call
                               gx#identifier?
                               _%$%hd416100416405%_))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-eq?
                                   '%#begin-annotation
                                   _%$%hd416100416405%_))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%tl416101416407%_))
                                    (let ((_%$%e416102416410%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%tl416101416407%_))))
                                      (let ((_%$%tl416104416415%_
                                             (##cdr _%$%e416102416410%_))
                                            (_%$%hd416103416413%_
                                             (##car _%$%e416102416410%_)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl416104416415%_))
                                            (let ((_%$%e416105416418%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl416104416415%_))))
                                              (let ((_%$%tl416107416423%_
                                                     (##cdr _%$%e416105416418%_))
                                                    (_%$%hd416106416421%_
                                                     (##car _%$%e416105416418%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-null?
                                                       _%$%tl416107416423%_))
                                                    (_%__kont422210422211%_
                                                     _%$%hd416106416421%_)
                                                    (_%__kont422216422217%_))))
                                            (_%__kont422216422217%_))))
                                    (_%__kont422216422217%_))
                                (_%__match422249422250%_
                                 _%$%e416099416402%_
                                 _%$%hd416100416405%_
                                 _%$%tl416101416407%_))
                            (_%__kont422216422217%_))))
                    (_%__kont422216422217%_))))))
        _%aliases416038%_)))
  (define gxc#__eq-exit-loop-bounds
    (lambda (_%self415771%_
             _%stx415772%_
             _%formals415773%_
             _%init415774%_
             _%edges415775%_
             _%body415776%_)
      (let ((_%self415785%_ _%self415771%_))
        (letrec* ((_%aliases415797%_ '#f)
                  (_%same-counter?415798%_
                   (lambda (_%i415996%_ _%x415997%_)
                     (let ((_%$e415999%_ (eq? _%x415997%_ _%i415996%_)))
                       (if _%$e415999%_
                           _%$e415999%_
                           (if (symbol? _%x415997%_)
                               (begin
                                 (if _%aliases415797%_
                                     '#!void
                                     (set! _%aliases415797%_
                                           (gxc#loop-counter-aliases
                                            _%formals415773%_
                                            _%body415776%_)))
                                 (eq? (let* ((_%h416009%_ _%aliases415797%_)
                                             (_%key416012%_ _%x415997%_))
                                        (if (##structure-instance-of?
                                             _%h416009%_
                                             'Table::template::t)
                                            (let ((_%key416033%_
                                                   (let ((_%owner416025%_
                                                          _%h416009%_)
                                                         (_%candidate416027%_
                                                          _%key416012%_))
                                                     ((let* ((_%obj416030%_
                                                              _%owner416025%_)
                                                             (__method422414
                                                              (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         method-ref
                         _%obj416030%_
                         '|[:0:]#Table::check-argument-0|))))
                (if __method422414
                    (let ()
                      (declare (not safe))
                      (__method422414 _%obj416030%_))
                    (begin
                      (let ()
                        (declare (not safe))
                        (error '"Missing method"
                               _%obj416030%_
                               '|[:0:]#Table::check-argument-0|))
                      '#!void)))
              _%candidate416027%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (##fast-call
                                               __hash-get
                                               _%h416009%_
                                               _%key416033%_))
                                            (begin
                                              (let ()
                                                (declare (not safe))
                                                (raise-contract-violation-error
                                                 '"contract violation"
                                                 'context:
                                                 'gerbil/compiler/optimize-arithmetic
                                                 'contract:
                                                 '(Table::template? h)
                                                 'value:
                                                 _%h416009%_))
                                              '#!void)))
                                      _%i415996%_))
                               '#f)))))
                  (_%unit-increment?415799%_
                   (lambda (_%i415940%_ _%arg415941%_)
                     (let* ((_%$%g415942415954%_
                             (let ()
                               (##fast-call gxc#proof-call__0 _%arg415941%_)))
                            (_%$%else415944415962%_ (lambda () '#f))
                            (_%$%K415946415972%_
                             (lambda (_%y415965%_ _%x415966%_ _%op415967%_)
                               (if (memq _%op415967%_
                                         (##unchecked-structure-ref
                                          (##unchecked-structure-ref
                                           _%self415785%_
                                           '1
                                           '#f
                                           '#f)
                                          '4
                                          '#f
                                          '#f))
                                   (let ((_%$e415969%_
                                          (if (eqv? _%y415965%_ '1)
                                              (let ()
                                                (declare (not safe))
                                                (_%same-counter?415798%_
                                                 _%i415940%_
                                                 _%x415966%_))
                                              '#f)))
                                     (if _%$e415969%_
                                         _%$e415969%_
                                         (if (eqv? _%x415966%_ '1)
                                             (let ()
                                               (declare (not safe))
                                               (_%same-counter?415798%_
                                                _%i415940%_
                                                _%y415965%_))
                                             '#f)))
                                   '#f))))
                       (if (pair? _%$%g415942415954%_)
                           (let ((_%$%hd415947415975%_
                                  (##car _%$%g415942415954%_))
                                 (_%$%tl415948415977%_
                                  (##cdr _%$%g415942415954%_)))
                             (let ((_%op415980%_ _%$%hd415947415975%_))
                               (if (pair? _%$%tl415948415977%_)
                                   (let ((_%$%hd415949415982%_
                                          (##car _%$%tl415948415977%_))
                                         (_%$%tl415950415984%_
                                          (##cdr _%$%tl415948415977%_)))
                                     (let ((_%x415987%_ _%$%hd415949415982%_))
                                       (if (pair? _%$%tl415950415984%_)
                                           (let ((_%$%hd415951415989%_
                                                  (##car _%$%tl415950415984%_))
                                                 (_%$%tl415952415991%_
                                                  (##cdr _%$%tl415950415984%_)))
                                             (let ((_%y415994%_
                                                    _%$%hd415951415989%_))
                                               (if (null? _%$%tl415952415991%_)
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%K415946415972%_
                                                      _%y415994%_
                                                      _%x415987%_
                                                      _%op415980%_))
                                                   (let ()
                                                     (declare (not safe))
                                                     (_%$%else415944415962%_)))))
                                           (let ()
                                             (declare (not safe))
                                             (_%$%else415944415962%_)))))
                                   (let ()
                                     (declare (not safe))
                                     (_%$%else415944415962%_)))))
                           (let ()
                             (declare (not safe))
                             (_%$%else415944415962%_))))))
                  (_%eq-guard-bound415800%_
                   (lambda (_%i415875%_ _%edge-facts415876%_)
                     (let ((__tmp422560
                            (lambda (_%p415878%_)
                              (let* ((_%$%g415879415893%_
                                      (##direct-structure-ref
                                       _%p415878%_
                                       '1
                                       gxc#inference-proof::t
                                       '#f))
                                     (_%$%else415881415901%_ (lambda () '#f))
                                     (_%$%K415883415911%_
                                      (lambda (_%b415904%_
                                               _%a415905%_
                                               _%op415906%_)
                                        (if (memq _%op415906%_
                                                  (##unchecked-structure-ref
                                                   (##unchecked-structure-ref
                                                    _%self415785%_
                                                    '1
                                                    '#f
                                                    '#f)
                                                   '5
                                                   '#f
                                                   '#f))
                                            (if (let ()
                                                  (declare (not safe))
                                                  (_%same-counter?415798%_
                                                   _%i415875%_
                                                   _%a415905%_))
                                                (cons _%a415905%_ _%b415904%_)
                                                (if (let ()
                                                      (declare (not safe))
                                                      (_%same-counter?415798%_
                                                       _%i415875%_
                                                       _%b415904%_))
                                                    (cons _%b415904%_
                                                          _%a415905%_)
                                                    '#f))
                                            '#f))))
                                (if (pair? _%$%g415879415893%_)
                                    (let ((_%$%hd415884415914%_
                                           (##car _%$%g415879415893%_))
                                          (_%$%tl415885415916%_
                                           (##cdr _%$%g415879415893%_)))
                                      (if (##eq? _%$%hd415884415914%_ 'false)
                                          (if (pair? _%$%tl415885415916%_)
                                              (let ((_%$%hd415886415919%_
                                                     (##car _%$%tl415885415916%_))
                                                    (_%$%tl415887415921%_
                                                     (##cdr _%$%tl415885415916%_)))
                                                (let ((_%op415924%_
                                                       _%$%hd415886415919%_))
                                                  (if (pair? _%$%tl415887415921%_)
                                                      (let ((_%$%hd415888415926%_
                                                             (##car _%$%tl415887415921%_))
                                                            (_%$%tl415889415928%_
                                                             (##cdr _%$%tl415887415921%_)))
                                                        (let ((_%a415931%_
                                                               _%$%hd415888415926%_))
                                                          (if (pair? _%$%tl415889415928%_)
                                                              (let ((_%$%hd415890415933%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             (##car _%$%tl415889415928%_))
                            (_%$%tl415891415935%_
                             (##cdr _%$%tl415889415928%_)))
                        (let ((_%b415938%_ _%$%hd415890415933%_))
                          (if (null? _%$%tl415891415935%_)
                              (let ()
                                (declare (not safe))
                                (_%$%K415883415911%_
                                 _%b415938%_
                                 _%a415931%_
                                 _%op415924%_))
                              (let ()
                                (declare (not safe))
                                (_%$%else415881415901%_)))))
                      (let () (declare (not safe)) (_%$%else415881415901%_)))))
              (let () (declare (not safe)) (_%$%else415881415901%_)))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (let ()
                                                (declare (not safe))
                                                (_%$%else415881415901%_)))
                                          (let ()
                                            (declare (not safe))
                                            (_%$%else415881415901%_))))
                                    (let ()
                                      (declare (not safe))
                                      (_%$%else415881415901%_)))))))
                       (##fast-call
                        ormap__0
                        __tmp422560
                        _%edge-facts415876%_)))))
          (if (pair? _%edges415775%_)
              (if (let ((__tmp422561
                         (lambda (_%e415802%_)
                           (##fx= (length (car _%e415802%_))
                                  (length _%formals415773%_)))))
                    (##fast-call andmap__0 __tmp422561 _%edges415775%_))
                  (let ((__tmp422563
                         (lambda (_%formal415804%_
                                  _%seed415805%_
                                  _%idx415806%_
                                  _%extra415807%_)
                           (let* ((_%s415826%_
                                   (if (let ()
                                         (##fast-call
                                          gxc#proof-reference
                                          _%formal415804%_))
                                       (let* ((_%self415809%_ _%self415785%_)
                                              (_%term415812%_
                                               (let ()
                                                 (##fast-call
                                                  gxc#proof-operand
                                                  _%seed415805%_)))
                                              (_%self415816%_ _%self415809%_))
                                         (gxc#__arithmetic-constant
                                          _%self415816%_
                                          _%term415812%_))
                                       '#f))
                                  (_%i415828%_
                                   (let ()
                                     (##fast-call
                                      gxc#identifier-symbol
                                      _%formal415804%_))))
                             (if (and _%s415826%_
                                      (let ()
                                        (##fast-call
                                         gxc#compile-target-fixnum?
                                         _%s415826%_))
                                      (let ((__tmp422564
                                             (lambda (_%e415831%_)
                                               (let ((__tmp422565
                                                      (list-ref
                                                       (car _%e415831%_)
                                                       _%idx415806%_)))
                                                 (declare (not safe))
                                                 (_%unit-increment?415799%_
                                                  _%i415828%_
                                                  __tmp422565)))))
                                        (##fast-call
                                         andmap__0
                                         __tmp422564
                                         _%edges415775%_)))
                                 (let ((_%matches415866%_
                                        (map (lambda (_%e415833%_)
                                               (let ((_%$%pair415834415836%_
                                                      (let ((__tmp422566
                                                             (cdr _%e415833%_)))
                                                        (declare (not safe))
                                                        (_%eq-guard-bound415800%_
                                                         _%i415828%_
                                                         __tmp422566))))
                                                 (if _%$%pair415834415836%_
                                                     (let* ((_%pair415838%_
                                                             _%$%pair415834415836%_)
                                                            (_%$%kv415839415861%_
                                                             (let* ((_%self415841%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                             _%self415785%_)
                            (_%term415844%_ (##cdr _%pair415838%_))
                            (_%self415848%_ _%self415841%_))
                       (gxc#__arithmetic-constant
                        _%self415848%_
                        _%term415844%_))))
               (if _%$%kv415839415861%_
                   (let ((_%kv415863%_ _%$%kv415839415861%_))
                     (if (let ()
                           (##fast-call
                            gxc#compile-target-fixnum?
                            _%kv415863%_))
                         (if (<= _%s415826%_ _%kv415863%_)
                             (list (##car _%pair415838%_)
                                   (##cdr _%pair415838%_)
                                   _%kv415863%_)
                             '#f)
                         '#f))
                   '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                     '#f)))
                                             _%edges415775%_)))
                                   (if (and (let ()
                                              (##fast-call
                                               andmap__0
                                               identity
                                               _%matches415866%_))
                                            (let ((_%kv0415868%_
                                                   (caddr (car _%matches415866%_))))
                                              (let ((__tmp422568
                                                     (lambda (_%m415870%_)
                                                       (= (caddr _%m415870%_)
                                                          _%kv0415868%_)))
                                                    (__tmp422567
                                                     (cdr _%matches415866%_)))
                                                (##fast-call
                                                 andmap__0
                                                 __tmp422568
                                                 __tmp422567))))
                                       (let ((__tmp422569
                                              (lambda (_%m415872%_
                                                       _%acc415873%_)
                                                (let ((__tmp422572
                                                       (cons 'at-most
                                                             (cons (car _%m415872%_)
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                           (cons (cadr _%m415872%_) '()))))
              (__tmp422570
               (let ((__tmp422571
                      (cons 'fixnum (cons (cadr _%m415872%_) '()))))
                 (##fast-call
                  gxc#observe
                  __tmp422571
                  _%stx415772%_
                  _%acc415873%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (##fast-call
                                                   gxc#observe
                                                   __tmp422572
                                                   _%stx415772%_
                                                   __tmp422570)))))
                                         (##fast-call
                                          foldl__0
                                          __tmp422569
                                          _%extra415807%_
                                          _%matches415866%_))
                                       _%extra415807%_))
                                 _%extra415807%_))))
                        (__tmp422562 (##iota (length _%formals415773%_))))
                    (declare (not safe))
                    (foldl__2
                     __tmp422563
                     '()
                     _%formals415773%_
                     _%init415774%_
                     __tmp422562))
                  '#f)
              '#f)))))
  (define gxc#eq-exit-loop-bounds
    (lambda (_%self415745%_
             _%stx415746%_
             _%formals415747%_
             _%init415748%_
             _%edges415749%_
             _%body415750%_)
      (let ((_%self415759%_ _%self415745%_))
        (gxc#__eq-exit-loop-bounds
         _%self415759%_
         _%stx415746%_
         _%formals415747%_
         _%init415748%_
         _%edges415749%_
         _%body415750%_))))
  (define gxc#__infer-arithmetic-loop-facts
    (lambda (_%self415484%_
             _%stx415485%_
             _%id415486%_
             _%formals415487%_
             _%assertions415488%_
             _%init415489%_
             _%body415490%_)
      (let ((_%self415499%_ _%self415484%_))
        (let ((_%initial415530%_
               (map (lambda (_%id415511%_ _%arg415512%_)
                      (if (let ()
                            (##fast-call gxc#proof-reference _%id415511%_))
                          (let* ((_%self415514%_ _%self415499%_)
                                 (_%expr415517%_ _%arg415512%_)
                                 (_%self415521%_ _%self415514%_))
                            (gxc#__arithmetic-domain
                             _%self415521%_
                             _%expr415517%_))
                          '#f))
                    _%formals415487%_
                    _%init415489%_))
              (_%edges415531%_ '()))
          (letrec ((_%record415533%_
                    (lambda (_%args415699%_ _%tests415700%_)
                      (let ((_%facts415743%_
                             (let ((__tmp422573
                                    (lambda (_%entry415702%_ _%facts415703%_)
                                      (if (car _%entry415702%_)
                                          (let* ((_%self415705%_
                                                  _%self415499%_)
                                                 (_%test415708%_
                                                  (cdr _%entry415702%_))
                                                 (_%facts415711%_
                                                  _%facts415703%_)
                                                 (_%self415715%_
                                                  _%self415705%_))
                                            (gxc#__arithmetic-true-facts
                                             _%self415715%_
                                             _%test415708%_
                                             _%facts415711%_))
                                          (let* ((_%self415725%_
                                                  _%self415499%_)
                                                 (_%test415728%_
                                                  (cdr _%entry415702%_))
                                                 (_%facts415731%_
                                                  _%facts415703%_)
                                                 (_%self415735%_
                                                  _%self415725%_))
                                            (gxc#__arithmetic-false-facts
                                             _%self415735%_
                                             _%test415728%_
                                             _%facts415731%_))))))
                               (##fast-call
                                foldl__0
                                __tmp422573
                                '()
                                _%tests415700%_))))
                        (set! _%edges415531%_
                              (cons (cons _%args415699%_ _%facts415743%_)
                                    _%edges415531%_))))))
            (if (or (not (let ()
                           (##fast-call ormap__0 identity _%initial415530%_)))
                    (let* ((_%stx415538%_ _%body415490%_)
                           (_%id415541%_ _%id415486%_)
                           (_%record415544%_ _%record415533%_)
                           (_%record415551%_
                            (let ((_%val415548%_ _%record415544%_))
                              _%val415548%_)))
                      (##fast-call
                       gxc#__find-loop-uses__%
                       '#f
                       _%id415541%_
                       _%record415551%_
                       _%stx415538%_)))
                (##unchecked-structure-ref _%self415499%_ '5 '#f '#f)
                (let* ((_%related415562%_
                        (if (pair? (cdr _%formals415487%_))
                            (if (let ()
                                  (##fast-call
                                   ormap__0
                                   gxc#mutable-binding?
                                   _%formals415487%_))
                                '#f
                                (let ((__tmp422575 (map car _%edges415531%_))
                                      (__tmp422574
                                       (##unchecked-structure-ref
                                        (##unchecked-structure-ref
                                         _%self415499%_
                                         '1
                                         '#f
                                         '#f)
                                        '4
                                        '#f
                                        '#f)))
                                  (##fast-call
                                   gxc#loop-index-relations
                                   _%formals415487%_
                                   _%init415489%_
                                   __tmp422575
                                   __tmp422574
                                   gxc#proof-operand
                                   gxc#proof-call)))
                            '#f))
                       (_%eq-bounds415595%_
                        (let* ((_%self415564%_ _%self415499%_)
                               (_%stx415567%_ _%stx415485%_)
                               (_%formals415570%_ _%formals415487%_)
                               (_%init415573%_ _%init415489%_)
                               (_%edges415576%_ _%edges415531%_)
                               (_%body415579%_ _%body415490%_)
                               (_%self415583%_ _%self415564%_))
                          (gxc#__eq-exit-loop-bounds
                           _%self415583%_
                           _%stx415567%_
                           _%formals415570%_
                           _%init415573%_
                           _%edges415576%_
                           _%body415579%_)))
                       (_%entry415597%_
                        (if _%related415562%_
                            (append _%related415562%_
                                    (##unchecked-structure-ref
                                     _%self415499%_
                                     '5
                                     '#f
                                     '#f))
                            (##unchecked-structure-ref
                             _%self415499%_
                             '5
                             '#f
                             '#f)))
                       (_%entry415599%_
                        (if (pair? _%eq-bounds415595%_)
                            (append _%eq-bounds415595%_ _%entry415597%_)
                            _%entry415597%_)))
                  (let _%retry415602%_ ((_%candidates415604%_
                                         _%initial415530%_))
                    (let* ((_%facts415606%_
                            (gxc#arithmetic-loop-facts
                             _%stx415485%_
                             _%formals415487%_
                             _%candidates415604%_
                             _%entry415599%_))
                           (_%kept415647%_
                            (let ((__tmp422576
                                   (lambda (_%edge415608%_ _%kept415609%_)
                                     (let ((_%at-edge415611%_
                                            (let ()
                                              (##fast-call
                                               __struct-copy
                                               _%self415499%_))))
                                       (##unchecked-structure-set!
                                        _%at-edge415611%_
                                        (append (cdr _%edge415608%_)
                                                _%facts415606%_)
                                        '5
                                        '#f
                                        '#f)
                                       (if (##fx= (length (car _%edge415608%_))
                                                  (length _%formals415487%_))
                                           (map (lambda (_%type415622%_
                                                         _%arg415623%_
                                                         _%asserted415624%_)
                                                  (if _%type415622%_
                                                      (if (eq? _%type415622%_
                                                               (let* ((_%self415626%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                               _%at-edge415611%_)
                              (_%expr415629%_ _%arg415623%_)
                              (_%asserted415632%_ _%asserted415624%_)
                              (_%self415636%_ _%self415626%_))
                         (gxc#__arithmetic-source-domain
                          _%self415636%_
                          _%expr415629%_
                          _%asserted415632%_)))
                  _%type415622%_
                  '#f)
              '#f))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                _%kept415609%_
                                                (car _%edge415608%_)
                                                _%assertions415488%_)
                                           (map (lambda (_%_415645%_) '#f)
                                                _%kept415609%_))))))
                              (##fast-call
                               foldl__0
                               __tmp422576
                               _%candidates415604%_
                               _%edges415531%_))))
                      (if (equal? _%candidates415604%_ _%kept415647%_)
                          (let ()
                            (let ((_%classes415651%_
                                   (##structure-ref
                                    (let ()
                                      (declare (not safe))
                                      (gxc#current-compile-optimizer-info))
                                    '5
                                    gxc#optimizer-info::t
                                    '#f)))
                              (for-each
                               (lambda (_%formal415657%_ _%domain415658%_)
                                 (let ((_%$%type415659415693%_
                                        (if _%domain415658%_
                                            (let* ((_%h415667%_
                                                    _%classes415651%_)
                                                   (_%key415670%_
                                                    _%domain415658%_)
                                                   (_%key415691%_
                                                    (let ((_%owner415683%_
                                                           _%h415667%_)
                                                          (_%candidate415685%_
                                                           _%key415670%_))
                                                      _%candidate415685%_)))
                                              (##fast-call
                                               __hash-get
                                               _%h415667%_
                                               _%key415691%_))
                                            '#f)))
                                   (if _%$%type415659415693%_
                                       (let* ((_%type415695%_
                                               _%$%type415659415693%_)
                                              (__tmp422577
                                               (let ()
                                                 (##fast-call
                                                  gxc#identifier-symbol
                                                  _%formal415657%_))))
                                         (##fast-call
                                          gxc#optimizer-declare-type!__%
                                          __tmp422577
                                          _%type415695%_
                                          '#t))
                                       '#f)))
                               _%formals415487%_
                               _%kept415647%_))
                            _%facts415606%_)
                          (if (let ()
                                (##fast-call ormap__0 identity _%kept415647%_))
                              (let ()
                                (declare (not safe))
                                (_%retry415602%_ _%kept415647%_))
                              _%entry415599%_)))))))))))
  (define gxc#infer-arithmetic-loop-facts
    (lambda (_%self415457%_
             _%stx415458%_
             _%id415459%_
             _%formals415460%_
             _%assertions415461%_
             _%init415462%_
             _%body415463%_)
      (let ((_%self415472%_ _%self415457%_))
        (gxc#__infer-arithmetic-loop-facts
         _%self415472%_
         _%stx415458%_
         _%id415459%_
         _%formals415460%_
         _%assertions415461%_
         _%init415462%_
         _%body415463%_))))
  (define gxc#__arithmetic-named-let
    (lambda (_%self415376%_
             _%stx415377%_
             _%operator415378%_
             _%lambda-expr415379%_
             _%id415380%_
             _%formals415381%_
             _%body415382%_
             _%init415383%_)
      (let* ((_%self415392%_ _%self415376%_)
             (_%assertions415404%_
              (map gxc#asserted-formal-domain _%formals415381%_))
             (_%init415406%_
              (gxc#arithmetic-loop-args
               _%self415392%_
               _%init415383%_
               _%assertions415404%_))
             (_%inner415408%_
              (let () (##fast-call __struct-copy _%self415392%_))))
        (let ((__tmp422580
               (lambda ()
                 (##unchecked-structure-set!
                  _%inner415408%_
                  (let* ((_%self415416%_ _%self415392%_)
                         (_%stx415419%_ _%stx415377%_)
                         (_%id415422%_ _%id415380%_)
                         (_%formals415425%_ _%formals415381%_)
                         (_%assertions415428%_ _%assertions415404%_)
                         (_%init415431%_ _%init415406%_)
                         (_%body415434%_ _%body415382%_)
                         (_%self415438%_ _%self415416%_))
                    (gxc#__infer-arithmetic-loop-facts
                     _%self415438%_
                     _%stx415419%_
                     _%id415422%_
                     _%formals415425%_
                     _%assertions415428%_
                     _%init415431%_
                     _%body415434%_))
                  '5
                  '#f
                  '#f)
                 (##unchecked-structure-set!
                  _%inner415408%_
                  (cons (##structure
                         gxc#arithmetic-loop::t
                         _%id415380%_
                         _%assertions415404%_)
                        (##unchecked-structure-ref _%self415392%_ '6 '#f '#f))
                  '6
                  '#f
                  '#f)
                 (let* ((_%proc415452%_
                         (let ((__tmp422581
                                (cons '%#lambda
                                      (cons _%formals415381%_
                                            (cons (let ()
                                                    (##fast-call
                                                     gxc#compile-e__1
                                                     _%inner415408%_
                                                     _%body415382%_))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp422581
                            _%lambda-expr415379%_)))
                        (_%entry415454%_
                         (let ((__tmp422582
                                (cons '%#letrec-values
                                      (cons (cons (cons (cons _%id415380%_ '())
                                                        (cons _%proc415452%_
                                                              '()))
                                                  '())
                                            (cons (cons '%#ref
                                                        (cons _%id415380%_
                                                              '()))
                                                  '())))))
                           (##fast-call
                            gxc#xform-wrap-source
                            __tmp422582
                            _%operator415378%_)))
                        (__tmp422583
                         (cons '%#call (cons _%entry415454%_ _%init415406%_))))
                   (##fast-call
                    gxc#xform-wrap-source
                    __tmp422583
                    _%stx415377%_))))
              (__tmp422578
               (let ((__tmp422579 (cons _%id415380%_ _%formals415381%_)))
                 (##fast-call gxc#xform-let-locals __tmp422579))))
          (##fast-call
           call-with-parameters__1
           __tmp422580
           gxc#current-compile-local-env
           __tmp422578)))))
  (define gxc#arithmetic-named-let
    (lambda (_%self415348%_
             _%stx415349%_
             _%operator415350%_
             _%lambda-expr415351%_
             _%id415352%_
             _%formals415353%_
             _%body415354%_
             _%init415355%_)
      (let ((_%self415364%_ _%self415348%_))
        (gxc#__arithmetic-named-let
         _%self415364%_
         _%stx415349%_
         _%operator415350%_
         _%lambda-expr415351%_
         _%id415352%_
         _%formals415353%_
         _%body415354%_
         _%init415355%_))))
  (define gxc#arithmetic-call%
    (lambda (_%self414803%_ _%stx414804%_)
      (let* ((_%__stx422268422269%_ _%stx414804%_)
             (_%$%g414808414902%_
              (lambda ()
                (let ()
                  (declare (not safe))
                  (gx#raise-syntax-error
                   '#f
                   '"Bad syntax; invalid match target"
                   _%__stx422268422269%_)))))
        (let ((_%__kont422270422271%_
               (lambda (_%$%g414810415213%_
                        _%$%g414811415214%_
                        _%$%g414812415215%_
                        _%$%g414813415216%_
                        _%$%g414814415217%_)
                 (let* ((_%self415285%_ _%self414803%_)
                        (_%stx415288%_ _%stx414804%_)
                        (_%operator415291%_
                         (let ()
                           (##fast-call gx#stx-list-ref _%stx414804%_ '1)))
                        (_%lambda-expr415301%_
                         (cons (let ()
                                 (##fast-call
                                  gx#datum->syntax__0
                                  '#f
                                  '%#lambda))
                               (cons (let ((__tmp422584
                                            (lambda (_%$%g415293415296%_
                                                     _%$%g415294415298%_)
                                              (cons _%$%g415293415296%_
                                                    _%$%g415294415298%_))))
                                       (##fast-call
                                        foldr__0
                                        __tmp422584
                                        '()
                                        _%$%g414813415216%_))
                                     (cons _%$%g414812415215%_ '()))))
                        (_%id415304%_ _%$%g414814415217%_)
                        (_%formals415314%_
                         (let ((__tmp422585
                                (lambda (_%$%g415306415309%_
                                         _%$%g415307415311%_)
                                  (cons _%$%g415306415309%_
                                        _%$%g415307415311%_))))
                           (##fast-call
                            foldr__0
                            __tmp422585
                            '()
                            _%$%g414813415216%_)))
                        (_%body415317%_ _%$%g414812415215%_)
                        (_%init415327%_
                         (let ((__tmp422586
                                (lambda (_%$%g415319415322%_
                                         _%$%g415320415324%_)
                                  (cons _%$%g415319415322%_
                                        _%$%g415320415324%_))))
                           (##fast-call
                            foldr__0
                            __tmp422586
                            '()
                            _%$%g414810415213%_)))
                        (_%self415331%_ _%self415285%_))
                   (gxc#__arithmetic-named-let
                    _%self415331%_
                    _%stx415288%_
                    _%operator415291%_
                    _%lambda-expr415301%_
                    _%id415304%_
                    _%formals415314%_
                    _%body415317%_
                    _%init415327%_))))
              (_%__kont422276422277%_
               (lambda (_%$%g414875414968%_ _%$%g414876414969%_)
                 (let ((_%$e415006%_
                        (let* ((_%self414991%_ _%self414803%_)
                               (_%id414994%_ _%$%g414876414969%_)
                               (_%self414998%_ _%self414991%_))
                          (gxc#__loop-for _%self414998%_ _%id414994%_))))
                   (if _%$e415006%_
                       (let* ((_%loop415009%_ _%$e415006%_)
                              (_%assertions415011%_
                               (##direct-structure-ref
                                _%loop415009%_
                                '2
                                gxc#arithmetic-loop::t
                                '#f)))
                         (if (##fx= (##length _%assertions415011%_)
                                    (length (let ((__tmp422587
                                                   (lambda (_%$%g415015415018%_
                                                            _%$%g415016415020%_)
                                                     (cons _%$%g415015415018%_
                                                           _%$%g415016415020%_))))
                                              (##fast-call
                                               foldr__0
                                               __tmp422587
                                               '()
                                               _%$%g414875414968%_))))
                             (let ((__tmp422588
                                    (cons '%#call
                                          (cons (cons (let ()
                                                        (##fast-call
                                                         gx#datum->syntax__0
                                                         '#f
                                                         '%#ref))
                                                      (cons _%$%g414876414969%_
                                                            '()))
                                                (gxc#arithmetic-loop-args
                                                 _%self414803%_
                                                 (let ((__tmp422589
                                                        (lambda (_%$%g415022415025%_
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         _%$%g415023415027%_)
                  (cons _%$%g415022415025%_ _%$%g415023415027%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                   (##fast-call
                                                    foldr__0
                                                    __tmp422589
                                                    '()
                                                    _%$%g414875414968%_))
                                                 _%assertions415011%_)))))
                               (##fast-call
                                gxc#xform-wrap-source
                                __tmp422588
                                _%stx414804%_))
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self414803%_
                                _%stx414804%_))))
                       (let ((_%$e415048%_
                              (let* ((_%self415030%_ _%self414803%_)
                                     (_%stx415033%_ _%stx414804%_)
                                     (_%asserted415036%_ '#f)
                                     (_%self415040%_ _%self415030%_))
                                (gxc#__arithmetic-expression
                                 _%self415040%_
                                 _%stx415033%_
                                 _%asserted415036%_))))
                         (if _%$e415048%_
                             _%$e415048%_
                             (let ()
                               (##fast-call
                                gxc#xform-operands
                                _%self414803%_
                                _%stx414804%_))))))))
              (_%__kont422280422281%_
               (lambda ()
                 (let ()
                   (##fast-call
                    gxc#xform-operands
                    _%self414803%_
                    _%stx414804%_)))))
          (let* ((_%__match422397422398%_
                  (lambda (_%$%e414877414914%_
                           _%$%hd414878414917%_
                           _%$%tl414879414919%_
                           _%$%e414880414922%_
                           _%$%hd414881414925%_
                           _%$%tl414882414927%_
                           _%$%e414883414930%_
                           _%$%hd414884414933%_
                           _%$%tl414885414935%_
                           _%$%e414886414938%_
                           _%$%hd414887414941%_
                           _%$%tl414888414943%_
                           _%__splice422278422279%_
                           _%$%target414889414946%_
                           _%$%tl414891414948%_)
                    (letrec ((_%$%loop414892414951%_
                              (lambda (_%$%hd414890414954%_
                                       _%$%arg414896414956%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd414890414954%_))
                                    (let ((_%$%e414893414958%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd414890414954%_))))
                                      (let ((_%$%lp-tl414895414963%_
                                             (##cdr _%$%e414893414958%_))
                                            (_%$%lp-hd414894414961%_
                                             (##car _%$%e414893414958%_)))
                                        (let ((__tmp422590
                                               (cons _%$%lp-hd414894414961%_
                                                     _%$%arg414896414956%_)))
                                          (declare (not safe))
                                          (_%$%loop414892414951%_
                                           _%$%lp-tl414895414963%_
                                           __tmp422590))))
                                    (let ((_%$%arg414897414966%_
                                           (reverse _%$%arg414896414956%_)))
                                      (_%__kont422276422277%_
                                       _%$%arg414897414966%_
                                       _%$%hd414887414941%_))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop414892414951%_
                         _%$%target414889414946%_
                         '())))))
                 (_%__match422379422380%_
                  (lambda (_%$%e414877414914%_
                           _%$%hd414878414917%_
                           _%$%tl414879414919%_
                           _%$%e414880414922%_
                           _%$%hd414881414925%_
                           _%$%tl414882414927%_
                           _%$%e414883414930%_
                           _%$%hd414884414933%_
                           _%$%tl414885414935%_)
                    (if (let ()
                          (##fast-call gx#stx-eq? '%#ref _%$%hd414884414933%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl414885414935%_))
                            (let ((_%$%e414886414938%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl414885414935%_))))
                              (let ((_%$%tl414888414943%_
                                     (##cdr _%$%e414886414938%_))
                                    (_%$%hd414887414941%_
                                     (##car _%$%e414886414938%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-null?
                                       _%$%tl414888414943%_))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-pair/null?
                                           _%$%tl414882414927%_))
                                        (let ((_%__splice422278422279%_
                                               (let ()
                                                 (##fast-call
                                                  gx#syntax-split-splice->vector
                                                  _%$%tl414882414927%_
                                                  '0))))
                                          (let ((_%$%tl414891414948%_
                                                 (##vector-ref
                                                  _%__splice422278422279%_
                                                  '1))
                                                (_%$%target414889414946%_
                                                 (##vector-ref
                                                  _%__splice422278422279%_
                                                  '0)))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-null?
                                                   _%$%tl414891414948%_))
                                                (_%__match422397422398%_
                                                 _%$%e414877414914%_
                                                 _%$%hd414878414917%_
                                                 _%$%tl414879414919%_
                                                 _%$%e414880414922%_
                                                 _%$%hd414881414925%_
                                                 _%$%tl414882414927%_
                                                 _%$%e414883414930%_
                                                 _%$%hd414884414933%_
                                                 _%$%tl414885414935%_
                                                 _%$%e414886414938%_
                                                 _%$%hd414887414941%_
                                                 _%$%tl414888414943%_
                                                 _%__splice422278422279%_
                                                 _%$%target414889414946%_
                                                 _%$%tl414891414948%_)
                                                (_%__kont422280422281%_))))
                                        (_%__kont422280422281%_))
                                    (_%__kont422280422281%_))))
                            (_%__kont422280422281%_))
                        (_%__kont422280422281%_))))
                 (_%__match422359422360%_
                  (lambda (_%$%e414815415057%_
                           _%$%hd414816415060%_
                           _%$%tl414817415062%_
                           _%$%e414818415065%_
                           _%$%hd414819415068%_
                           _%$%tl414820415070%_
                           _%$%e414821415073%_
                           _%$%hd414822415076%_
                           _%$%tl414823415078%_
                           _%$%e414824415081%_
                           _%$%hd414825415084%_
                           _%$%tl414826415086%_
                           _%$%e414827415089%_
                           _%$%hd414828415092%_
                           _%$%tl414829415094%_
                           _%$%e414830415097%_
                           _%$%hd414831415100%_
                           _%$%tl414832415102%_
                           _%$%e414833415105%_
                           _%$%hd414834415108%_
                           _%$%tl414835415110%_
                           _%$%e414836415113%_
                           _%$%hd414837415116%_
                           _%$%tl414838415118%_
                           _%$%e414839415121%_
                           _%$%hd414840415124%_
                           _%$%tl414841415126%_
                           _%$%e414842415129%_
                           _%$%hd414843415132%_
                           _%$%tl414844415134%_
                           _%__splice422272422273%_
                           _%$%target414845415137%_
                           _%$%tl414847415139%_)
                    (letrec ((_%$%loop414848415142%_
                              (lambda (_%$%hd414846415145%_
                                       _%$%formal414852415147%_)
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair?
                                       _%$%hd414846415145%_))
                                    (let ((_%$%e414849415149%_
                                           (let ()
                                             (##fast-call
                                              gx#stx-e
                                              _%$%hd414846415145%_))))
                                      (let ((_%$%lp-tl414851415154%_
                                             (##cdr _%$%e414849415149%_))
                                            (_%$%lp-hd414850415152%_
                                             (##car _%$%e414849415149%_)))
                                        (let ((__tmp422591
                                               (cons _%$%lp-hd414850415152%_
                                                     _%$%formal414852415147%_)))
                                          (declare (not safe))
                                          (_%$%loop414848415142%_
                                           _%$%lp-tl414851415154%_
                                           __tmp422591))))
                                    (let ((_%$%formal414853415157%_
                                           (reverse _%$%formal414852415147%_)))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-pair?
                                             _%$%tl414844415134%_))
                                          (let ((_%$%e414854415159%_
                                                 (let ()
                                                   (##fast-call
                                                    gx#stx-e
                                                    _%$%tl414844415134%_))))
                                            (let ((_%$%tl414856415164%_
                                                   (##cdr _%$%e414854415159%_))
                                                  (_%$%hd414855415162%_
                                                   (##car _%$%e414854415159%_)))
                                              (if (let ()
                                                    (##fast-call
                                                     gx#stx-null?
                                                     _%$%tl414856415164%_))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl414838415118%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl414829415094%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair?
                         _%$%tl414826415086%_))
                      (let ((_%$%e414857415167%_
                             (let ()
                               (##fast-call gx#stx-e _%$%tl414826415086%_))))
                        (let ((_%$%tl414859415172%_
                               (##cdr _%$%e414857415167%_))
                              (_%$%hd414858415170%_
                               (##car _%$%e414857415167%_)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-pair?
                                 _%$%hd414858415170%_))
                              (let ((_%$%e414860415175%_
                                     (let ()
                                       (##fast-call
                                        gx#stx-e
                                        _%$%hd414858415170%_))))
                                (let ((_%$%tl414862415180%_
                                       (##cdr _%$%e414860415175%_))
                                      (_%$%hd414861415178%_
                                       (##car _%$%e414860415175%_)))
                                  (if (let ()
                                        (##fast-call
                                         gx#identifier?
                                         _%$%hd414861415178%_))
                                      (if (let ()
                                            (##fast-call
                                             gx#stx-eq?
                                             '%#ref
                                             _%$%hd414861415178%_))
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%tl414862415180%_))
                                              (let ((_%$%e414863415183%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%tl414862415180%_))))
                                                (let ((_%$%tl414865415188%_
                                                       (##cdr _%$%e414863415183%_))
                                                      (_%$%hd414864415186%_
                                                       (##car _%$%e414863415183%_)))
                                                  (if (let ()
                                                        (##fast-call
                                                         gx#stx-null?
                                                         _%$%tl414865415188%_))
                                                      (if (let ()
                                                            (##fast-call
                                                             gx#stx-null?
                                                             _%$%tl414859415172%_))
                                                          (if (let ()
                                                                (##fast-call
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         gx#stx-pair/null?
                         _%$%tl414820415070%_))
                      (let ((_%__splice422274422275%_
                             (let ()
                               (##fast-call
                                gx#syntax-split-splice->vector
                                _%$%tl414820415070%_
                                '0))))
                        (let ((_%$%tl414868415193%_
                               (##vector-ref _%__splice422274422275%_ '1))
                              (_%$%target414866415191%_
                               (##vector-ref _%__splice422274422275%_ '0)))
                          (if (let ()
                                (##fast-call
                                 gx#stx-null?
                                 _%$%tl414868415193%_))
                              (letrec ((_%$%loop414869415196%_
                                        (lambda (_%$%hd414867415199%_
                                                 _%$%init414873415201%_)
                                          (if (let ()
                                                (##fast-call
                                                 gx#stx-pair?
                                                 _%$%hd414867415199%_))
                                              (let ((_%$%e414870415203%_
                                                     (let ()
                                                       (##fast-call
                                                        gx#stx-e
                                                        _%$%hd414867415199%_))))
                                                (let ((_%$%lp-tl414872415208%_
                                                       (##cdr _%$%e414870415203%_))
                                                      (_%$%lp-hd414871415206%_
                                                       (##car _%$%e414870415203%_)))
                                                  (let ((__tmp422592
                                                         (cons _%$%lp-hd414871415206%_
                                                               _%$%init414873415201%_)))
                                                    (declare (not safe))
                                                    (_%$%loop414869415196%_
                                                     _%$%lp-tl414872415208%_
                                                     __tmp422592))))
                                              (let ((_%$%init414874415211%_
                                                     (reverse _%$%init414873415201%_)))
                                                (let ((_%$%g414810415213%_
                                                       _%$%init414874415211%_)
                                                      (_%$%g414811415214%_
                                                       _%$%hd414864415186%_)
                                                      (_%$%g414812415215%_
                                                       _%$%hd414855415162%_)
                                                      (_%$%g414813415216%_
                                                       _%$%formal414853415157%_)
                                                      (_%$%g414814415217%_
                                                       _%$%hd414834415108%_))
                                                  (if (and (let ()
                                                             (##fast-call
                                                              gxc#compile-free-identifier=?
                                                              _%$%g414814415217%_
                                                              _%$%g414811415214%_))
                                                           (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call
                          gxc#mutable-binding?
                          _%$%g414814415217%_))
                       '#f
                       (and (let ((__tmp422593
                                   (let ((__tmp422594
                                          (lambda (_%$%g415263415266%_
                                                   _%$%g415264415268%_)
                                            (cons _%$%g415263415266%_
                                                  _%$%g415264415268%_))))
                                     (##fast-call
                                      foldr__0
                                      __tmp422594
                                      '()
                                      _%$%g414813415216%_))))
                              (##fast-call
                               andmap__0
                               gx#identifier?
                               __tmp422593))
                            (##fx= (length (let ((__tmp422595
                                                  (lambda (_%$%g415270415273%_
                                                           _%$%g415271415275%_)
                                                    (cons _%$%g415270415273%_
                                                          _%$%g415271415275%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp422595
                                              '()
                                              _%$%g414813415216%_)))
                                   (length (let ((__tmp422596
                                                  (lambda (_%$%g415277415280%_
                                                           _%$%g415278415282%_)
                                                    (cons _%$%g415277415280%_
                                                          _%$%g415278415282%_))))
                                             (##fast-call
                                              foldr__0
                                              __tmp422596
                                              '()
                                              _%$%g414810415213%_)))))))
              (_%__kont422270422271%_
               _%$%g414810415213%_
               _%$%g414811415214%_
               _%$%g414812415215%_
               _%$%g414813415216%_
               _%$%g414814415217%_)
              (_%__kont422280422281%_))))))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                (let ()
                                  (declare (not safe))
                                  (_%$%loop414869415196%_
                                   _%$%target414866415191%_
                                   '())))
                              (_%__kont422280422281%_))))
                      (_%__kont422280422281%_))
                  (_%__kont422280422281%_))
              (_%__kont422280422281%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                              (_%__kont422280422281%_))
                                          (_%__kont422280422281%_))
                                      (_%__kont422280422281%_))))
                              (_%__kont422280422281%_))))
                      (_%__kont422280422281%_))
                  (_%__kont422280422281%_))
              (_%__kont422280422281%_))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                  (_%__kont422280422281%_))))
                                          (_%__kont422280422281%_)))))))
                      (let ()
                        (declare (not safe))
                        (_%$%loop414848415142%_
                         _%$%target414845415137%_
                         '()))))))
            (if (let () (##fast-call gx#stx-pair? _%__stx422268422269%_))
                (let ((_%$%e414815415057%_
                       (let () (##fast-call gx#stx-e _%__stx422268422269%_))))
                  (let ((_%$%tl414817415062%_ (##cdr _%$%e414815415057%_))
                        (_%$%hd414816415060%_ (##car _%$%e414815415057%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%tl414817415062%_))
                        (let ((_%$%e414818415065%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%tl414817415062%_))))
                          (let ((_%$%tl414820415070%_
                                 (##cdr _%$%e414818415065%_))
                                (_%$%hd414819415068%_
                                 (##car _%$%e414818415065%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd414819415068%_))
                                (let ((_%$%e414821415073%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd414819415068%_))))
                                  (let ((_%$%tl414823415078%_
                                         (##cdr _%$%e414821415073%_))
                                        (_%$%hd414822415076%_
                                         (##car _%$%e414821415073%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#identifier?
                                           _%$%hd414822415076%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-eq?
                                               '%#letrec-values
                                               _%$%hd414822415076%_))
                                            (if (let ()
                                                  (##fast-call
                                                   gx#stx-pair?
                                                   _%$%tl414823415078%_))
                                                (let ((_%$%e414824415081%_
                                                       (let ()
                                                         (##fast-call
                                                          gx#stx-e
                                                          _%$%tl414823415078%_))))
                                                  (let ((_%$%tl414826415086%_
                                                         (##cdr _%$%e414824415081%_))
                                                        (_%$%hd414825415084%_
                                                         (##car _%$%e414824415081%_)))
                                                    (if (let ()
                                                          (##fast-call
                                                           gx#stx-pair?
                                                           _%$%hd414825415084%_))
                                                        (let ((_%$%e414827415089%_
                                                               (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                         (##fast-call gx#stx-e _%$%hd414825415084%_))))
                  (let ((_%$%tl414829415094%_ (##cdr _%$%e414827415089%_))
                        (_%$%hd414828415092%_ (##car _%$%e414827415089%_)))
                    (if (let ()
                          (##fast-call gx#stx-pair? _%$%hd414828415092%_))
                        (let ((_%$%e414830415097%_
                               (let ()
                                 (##fast-call gx#stx-e _%$%hd414828415092%_))))
                          (let ((_%$%tl414832415102%_
                                 (##cdr _%$%e414830415097%_))
                                (_%$%hd414831415100%_
                                 (##car _%$%e414830415097%_)))
                            (if (let ()
                                  (##fast-call
                                   gx#stx-pair?
                                   _%$%hd414831415100%_))
                                (let ((_%$%e414833415105%_
                                       (let ()
                                         (##fast-call
                                          gx#stx-e
                                          _%$%hd414831415100%_))))
                                  (let ((_%$%tl414835415110%_
                                         (##cdr _%$%e414833415105%_))
                                        (_%$%hd414834415108%_
                                         (##car _%$%e414833415105%_)))
                                    (if (let ()
                                          (##fast-call
                                           gx#stx-null?
                                           _%$%tl414835415110%_))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-pair?
                                               _%$%tl414832415102%_))
                                            (let ((_%$%e414836415113%_
                                                   (let ()
                                                     (##fast-call
                                                      gx#stx-e
                                                      _%$%tl414832415102%_))))
                                              (let ((_%$%tl414838415118%_
                                                     (##cdr _%$%e414836415113%_))
                                                    (_%$%hd414837415116%_
                                                     (##car _%$%e414836415113%_)))
                                                (if (let ()
                                                      (##fast-call
                                                       gx#stx-pair?
                                                       _%$%hd414837415116%_))
                                                    (let ((_%$%e414839415121%_
                                                           (let ()
                                                             (##fast-call
                                                              gx#stx-e
                                                              _%$%hd414837415116%_))))
                                                      (let ((_%$%tl414841415126%_
                                                             (##cdr _%$%e414839415121%_))
                                                            (_%$%hd414840415124%_
                                                             (##car _%$%e414839415121%_)))
                                                        (if (let ()
                                                              (##fast-call
                                                               gx#identifier?
                                                               _%$%hd414840415124%_))
                                                            (if (let ()
;;<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                          (##fast-call
                           gx#stx-eq?
                           '%#lambda
                           _%$%hd414840415124%_))
                        (if (let ()
                              (##fast-call gx#stx-pair? _%$%tl414841415126%_))
                            (let ((_%$%e414842415129%_
                                   (let ()
                                     (##fast-call
                                      gx#stx-e
                                      _%$%tl414841415126%_))))
                              (let ((_%$%tl414844415134%_
                                     (##cdr _%$%e414842415129%_))
                                    (_%$%hd414843415132%_
                                     (##car _%$%e414842415129%_)))
                                (if (let ()
                                      (##fast-call
                                       gx#stx-pair/null?
                                       _%$%hd414843415132%_))
                                    (let ((_%__splice422272422273%_
                                           (let ()
                                             (##fast-call
                                              gx#syntax-split-splice->vector
                                              _%$%hd414843415132%_
                                              '0))))
                                      (let ((_%$%tl414847415139%_
                                             (##vector-ref
                                              _%__splice422272422273%_
                                              '1))
                                            (_%$%target414845415137%_
                                             (##vector-ref
                                              _%__splice422272422273%_
                                              '0)))
                                        (if (let ()
                                              (##fast-call
                                               gx#stx-null?
                                               _%$%tl414847415139%_))
                                            (_%__match422359422360%_
                                             _%$%e414815415057%_
                                             _%$%hd414816415060%_
                                             _%$%tl414817415062%_
                                             _%$%e414818415065%_
                                             _%$%hd414819415068%_
                                             _%$%tl414820415070%_
                                             _%$%e414821415073%_
                                             _%$%hd414822415076%_
                                             _%$%tl414823415078%_
                                             _%$%e414824415081%_
                                             _%$%hd414825415084%_
                                             _%$%tl414826415086%_
                                             _%$%e414827415089%_
                                             _%$%hd414828415092%_
                                             _%$%tl414829415094%_
                                             _%$%e414830415097%_
                                             _%$%hd414831415100%_
                                             _%$%tl414832415102%_
                                             _%$%e414833415105%_
                                             _%$%hd414834415108%_
                                             _%$%tl414835415110%_
                                             _%$%e414836415113%_
                                             _%$%hd414837415116%_
                                             _%$%tl414838415118%_
                                             _%$%e414839415121%_
                                             _%$%hd414840415124%_
                                             _%$%tl414841415126%_
                                             _%$%e414842415129%_
                                             _%$%hd414843415132%_
                                             _%$%tl414844415134%_
                                             _%__splice422272422273%_
                                             _%$%target414845415137%_
                                             _%$%tl414847415139%_)
                                            (_%__kont422280422281%_))))
                                    (_%__kont422280422281%_))))
                            (_%__kont422280422281%_))
                        (_%__kont422280422281%_))
                    (_%__kont422280422281%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                    (_%__kont422280422281%_))))
                                            (_%__kont422280422281%_))
                                        (_%__kont422280422281%_))))
                                (_%__kont422280422281%_))))
                        (_%__kont422280422281%_))))
                (_%__kont422280422281%_))))
;;>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                                                (_%__kont422280422281%_))
                                            (_%__match422379422380%_
                                             _%$%e414815415057%_
                                             _%$%hd414816415060%_
                                             _%$%tl414817415062%_
                                             _%$%e414818415065%_
                                             _%$%hd414819415068%_
                                             _%$%tl414820415070%_
                                             _%$%e414821415073%_
                                             _%$%hd414822415076%_
                                             _%$%tl414823415078%_))
                                        (_%__kont422280422281%_))))
                                (_%__kont422280422281%_))))
                        (_%__kont422280422281%_))))
                (_%__kont422280422281%_))))))))
